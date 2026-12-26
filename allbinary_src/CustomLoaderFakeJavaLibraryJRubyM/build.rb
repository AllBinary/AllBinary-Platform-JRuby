# JRuby build check of the generated Ruby sources of one project (template copied into every *JRubyM project).
#
# Usage: jruby --dev build.rb SourceDir LibDir LoadCheck FailOnError [DependencySourceDir...]
#
# 1. Parse: every .rb is parsed by JRuby (JRuby.parse, what jruby -c does; not JRuby.compile, whose JVM bytecode step fails on
#    very large methods such as trig tables that JRuby itself interprets); a SyntaxError fails.
#    The file is copied to LibDir (META-INF/jruby/lib of the jar) keeping the package folders (require "org/allbinary/X").
# 2. Load (LoadCheck true): every file is required in this one JRuby, with LibDir, the dependency source folders (nearest
#    first) and the runtime (last) on the load path, so the class bodies, base classes, includes and static initializers run.
# 3. References (LoadCheck true): every fully qualified constant the sources name (::Org::Allbinary::X, ::JavaRuntime::Util::Vector)
#    must resolve (an autoload must find its file and define the constant), and every ::Path::X.method( call on one must name
#    a method that constant responds to. Undefined constants and static methods in method bodies surface here even when the
#    load never runs those methods.
# 4. Static initializers (LoadCheck true, Tier 3, Ruby precedent: loading a generated file runs its class's Java static
#    initializer X.java_static_fields at the end of the file, inside the generated begin/rescue StandardError that keeps a
#    failed class uninitialized like Java). Every class that defines java_static_fields during the check is recorded and
#    the first exception its initializer raised is kept; after the load every recorded class that did not run yet runs.
#    An exception that stands for a Java exception (the converter maps Java exceptions to Ruby classes: RuntimeException
#    RuntimeError, NullPointerException NoMethodError, ArithmeticException ZeroDivisionError, ... and project exception
#    classes) is reported "JRuby static initializer a.b.X left exception E (reset)" and the build goes on like Java (the
#    class stays uninitialized). A Ruby error (undefined constant or local name, undefined method on a non nil object,
#    wrong number of arguments, a type error not caused by nil, a script error) fails the module.
#    Ends with "JRuby static initializers run: N (K left an exception)".
# Exit 1 on any failure when FailOnError is true. The file names and counts are printed for the Maven log.

require "fileutils"
require "jruby"

# Records every class/module that defines java_static_fields (generated static initializer) and the first exception of it
module JRubyBuildStaticInitializers
    CLASSES = []
    ERRORS = {}

    RECORDER = Module.new do
        def java_static_fields(*arguments)
            super
        rescue Exception => error
            JRubyBuildStaticInitializers::ERRORS[self] = error unless JRubyBuildStaticInitializers::ERRORS.key?(self)
            raise
        end
    end

    LOCATIONS = {}

    def self.added(owner)
        return if CLASSES.include?(owner)
        CLASSES << owner
        # where the generated initializer is defined (before RECORDER is prepended), for the coverage line
        location = owner.method(:java_static_fields).source_location rescue nil
        LOCATIONS[owner] = location unless location.nil?
        owner.singleton_class.prepend(RECORDER)
    end

    # JRuby integration s1 (12-25): coverage. Every "def self.java_static_fields" of the project's own sources (as copied to
    # LibDir) must belong to a recorded class that ran; a definition that never ran (file not loaded, class not recorded) fails.
    def self.coverage(lib_dir, sources)
        key = ->(file, line) { "#{File.expand_path(file).downcase}:#{line}" }
        expected = {}
        sources.each do |source|
            path = File.join(lib_dir, source)
            # JRuby integration s4: a file that did not parse is not in LibDir; its compile failure is already counted
            next unless File.file?(path)
            File.foreach(path, encoding: "UTF-8").with_index(1) do |line, number|
                expected[key.call(path, number)] = "#{source}:#{number}" if line =~ /^\s*def self\.java_static_fields\b/
            end
        end
        run = {}
        dependency = 0
        CLASSES.each do |owner|
            location = LOCATIONS[owner]
            next if location.nil?
            started = ERRORS.key?(owner) || owner.instance_variable_get(:@java_static_fields_started)
            k = key.call(location[0], location[1])
            if expected.key?(k)
                run[k] = true if started
            else
                dependency += 1
            end
        end
        missing = expected.keys.reject { |k| run.key?(k) }
        puts "JRuby static initializer coverage: #{expected.length - missing.length} of #{expected.length} own definitions run (#{dependency} dependency classes)"
        missing.map do |k|
            warn "JRuby static initializer not run: #{expected[k]}"
            "static initializer not run #{expected[k]}"
        end
    end

    def self.java_class_name(owner)
        parts = owner.name.to_s.split("::")
        return owner.inspect if parts.empty?
        (parts[0..-2].map { |part| part.sub(/Package\z/, "").downcase } + [parts[-1]]).join(".")
    end

    # Java exception name of an error, or nil when it is a Ruby error (a converter or runtime gap)
    def self.java_exception(error)
        # s5c: the runtime's Java exception classes (java/lang/JavaExceptions.rb: ::JavaRuntime::Lang::NumberFormatException ...,
        # java.lang.Error subclasses derive from ::Exception)
        runtime_class = error.class.name.to_s
        return "java.lang." + runtime_class.split("::").last if runtime_class.start_with?("JavaRuntime::Lang::")
        case error
        when NoMethodError
            receiver = begin
                error.receiver
            rescue ArgumentError
                return "java.lang.NullPointerException" # raised by the converted code (throw new NullPointerException)
            end
            receiver.nil? ? "java.lang.NullPointerException" : nil
        when NameError
            return "java.lang.ClassNotFoundException" if error.name.nil? # raised by the converted code
            # A static field (@@jfields_...) of a class whose static initializer left an exception: Java throws
            # NoClassDefFoundError there (getInstance() reads the class variable without running the initializer again)
            receiver = begin
                error.receiver
            rescue ArgumentError
                nil
            end
            failed = error.name.to_s.start_with?("@@jfields_") && ERRORS.key?(receiver)
            failed ? "java.lang.NoClassDefFoundError" : nil
        when ArgumentError
            # wrong arity, or no overload of a generated dispatcher matched (No method/constructor X takes N arguments)
            ruby = error.message =~ /\A(wrong number of arguments|No method \S+ takes|No constructor of \S+ takes)/
            ruby ? nil : "java.lang.IllegalArgumentException"
        when TypeError
            error.message =~ /\bnil\b/ ? "java.lang.NullPointerException" : nil
        when ZeroDivisionError
            "java.lang.ArithmeticException"
        when IndexError
            "java.lang.ArrayIndexOutOfBoundsException"
        when NotImplementedError
            "java.lang.UnsupportedOperationException"
        when ScriptError, SystemStackError, NoMemoryError, SecurityError, SystemExit, Interrupt, SignalException
            nil
        when StandardError
            # the converter's Ruby classes of Java exceptions (JavaAsXmlToRubyTemplates.xsl), else the project class
            { "RuntimeError" => "java.lang.RuntimeException", "IOError" => "java.io.IOException",
              "StandardError" => "java.lang.Exception" }.fetch(error.class.name.to_s) { java_class_name(error.class) }
        else
            nil
        end
    end

    # True when the error was raised inside a generated static initializer (java_static_fields) of a recorded class
    def self.from_static_initializer?(error)
        return true if ERRORS.value?(error)
        (error.backtrace || []).any? { |line| line.include?("java_static_fields") }
    end

    # Runs the recorded classes that have not run, reports each exception; returns the failures (Ruby errors)
    def self.check
        failures = []
        index = 0
        while index < CLASSES.length # running one can load and record more
            owner = CLASSES[index]
            index += 1
            next if ERRORS.key?(owner) || owner.instance_variable_get(:@java_static_fields_started)
            begin
                owner.java_static_fields
            rescue Exception
                # recorded by RECORDER
            end
        end
        CLASSES.each do |owner|
            error = ERRORS[owner]
            next if error.nil?
            name = java_class_name(owner)
            message = error.message.to_s.lines.first.to_s.strip
            java = java_exception(error)
            if java.nil?
                warn "JRuby static initializer #{name} Ruby error #{error.class}: #{message}"
                (error.backtrace || []).first(4).each { |frame| warn "    at #{frame}" }
                failures << "static initializer #{name} #{error.class}: #{message}"
            else
                puts "JRuby static initializer #{name} left exception #{java} (reset): #{error.class}: #{message}"
            end
        end
        puts "JRuby static initializers run: #{CLASSES.length} (#{ERRORS.length} left an exception)"
        failures
    end
end

module JRubyBuildStaticInitializers
    HOOK = Module.new do
        def singleton_method_added(name)
            JRubyBuildStaticInitializers.added(self) if name == :java_static_fields
            super
        end
    end
end
# JRuby defines singleton_method_added as a singleton method of BasicObject (classes inherit it, it does not call
# Module#singleton_method_added), so the hook is prepended there for classes and to Module for modules (interfaces)
BasicObject.singleton_class.prepend(JRubyBuildStaticInitializers::HOOK)
Module.prepend(JRubyBuildStaticInitializers::HOOK)

# Folder and file writes through Java NIO: JRuby's native (jnr-posix) mkdir/write fail on Windows paths over 260 characters
# (SystemCallError 20069 / ENOENT) even with LongPathsEnabled, Java's do not (deep target/classes/META-INF/jruby/lib paths).
# Reading, Dir.glob and require already work on long paths.
module JavaFiles
    def self.path(name)
        java.nio.file.Paths.get(name.to_s)
    end

    def self.mkdir_p(dir)
        java.nio.file.Files.createDirectories(path(dir))
    end

    def self.cp(source, destination)
        java.nio.file.Files.copy(path(source), path(destination), java.nio.file.StandardCopyOption::REPLACE_EXISTING)
    end

    def self.rm_rf(dir)
        root = path(dir)
        return unless java.nio.file.Files.exists(root)
        stream = java.nio.file.Files.walk(root)
        entries = stream.iterator.to_a
        stream.close
        entries.reverse_each { |entry| java.nio.file.Files.delete(entry) }
    end
end

def find_sources(source_dir)
    Dir.glob("**/*.rb", base: source_dir).sort
end

def compile_sources(source_dir, lib_dir, sources)
    failures = []
    sources.each do |source|
        path = File.join(source_dir, source)
        begin
            JRuby.parse(File.read(path, encoding: "UTF-8"), path)
            JavaFiles.mkdir_p(File.dirname(File.join(lib_dir, source)))
            JavaFiles.cp(path, File.join(lib_dir, source))
        rescue SyntaxError => error
            warn error.message
            failures << "compile #{path}"
        end
    end
    failures
end

# JRuby integration s1 (12-25): duplicate files are ranked like Java's class path. A file (require feature) that several
# dependency source folders have is loaded from the folder Java would load the class from: java-classpath-order.txt in the
# module folder (next to this build.rb; written by llmtools.jruby.JRubyJavaClasspathOrderWriter from the mvn class path of the
# Java module, keyed by that module's own artifactId) lists the Java artifactIds in class path order. A folder's module is
# the own artifactId of the pom above src/main/java (parent block removed); it matches a Java artifactId when it is that name
# + "JRuby" or + "-for-polyglotJRuby" (case insensitive). Rules:
# - the project's own sources always win (Java: target/classes first);
# - every copy ranked: the first in the Java order ("java order");
# - some copies ranked: the first ranked copy; the unranked modules are not on the Java class path, so Java never loads
#   their copy ("java order (unranked not on the Java class path)", s4, Goose s12 precedent);
# - no copy ranked, every copy in a Java module, copies differ and none is a superset: the copy with the most method names
#   ("most names (all copies off the Java class path)", s4 t5); on a tie, or when a J2SE variant exists and the most-names
#   copy is not one, no copy is picked and a require raises LoadError ("not on the Java class path", s4 t4); on a tie
#   the replace_these_stub_projects NoneOnly copy ("None - Do not use") is dropped first ("most names (NoneOnly stub
#   dropped)", s4 t6);
# - a copy with no Java counterpart (language-only module): the copy whose methods are a superset of every other copy's
#   ("language-only: superset rule"; identical copies: the first in Java order, else pom order);
# - no superset: "JRuby duplicate fallback" fails the module. A missing order file fails the module.
# An order file starting "# no Java module" lists JRuby artifactIds (explicit order of a module with no Java counterpart).
# The winners are copied to target/jruby-resolved, which is on the load path right after LibDir.
module JRubyBuildClasspathOrder
    ORDER_FILE = "java-classpath-order.txt"
    # s4 t4: features no copy of which is on this module's Java class path (feature => modules). Requiring one raises
    # LoadError (JRubyBuildBlockedRequire), so a use fails loudly like Java's NoClassDefFoundError instead of loading a copy
    # in pom order.
    BLOCKED = {}
    MOST_NAMES = "most names (all copies off the Java class path)"
    MOST_NAMES_NONE_DROPPED = "most names (NoneOnly stub dropped)"

    # s4 t6: the NoneOnly variant of replace_these_stub_projects (its Java sources say "None - Do not use")
    def self.none_only_stub?(dir, id)
        dir.tr("\\", "/").include?("/replace_these_stub_projects/") && id.to_s =~ /\ANoneOnly/
    end

    def self.artifact_id(source_dir)
        dir = source_dir.sub(%r{[/\\]src[/\\]main[/\\]java\z}, "")
        pom = File.join(dir, "pom.xml")
        return nil unless File.file?(pom)
        body = File.read(pom, encoding: "UTF-8").gsub(/<!--.*?-->/m, "").sub(%r{<parent>.*?</parent>}m, "")
        body[%r{<artifactId>\s*([^<\s]+)\s*</artifactId>}, 1]
    end

    # t8: the pom's own version (the first version after its own artifactId, before its dependency / build blocks), else the
    # parent's version, like llmtools.jruby.JRubyJavaClasspathOrderWriter.ownVersion
    def self.own_version(source_dir)
        dir = source_dir.sub(%r{[/\\]src[/\\]main[/\\]java\z}, "")
        pom = File.join(dir, "pom.xml")
        return nil unless File.file?(pom)
        full = File.read(pom, encoding: "UTF-8").gsub(/<!--.*?-->/m, "")
        parent_block = full[%r{<parent>(.*?)</parent>}m, 1].to_s
        body = full.sub(%r{<parent>.*?</parent>}m, "")
        id = body.match(%r{<artifactId>\s*([^<\s]+)\s*</artifactId>})
        unless id.nil?
            rest = body[id.end(0)..]
            stop = ["<dependencies>", "<dependencyManagement>", "<build>", "<profiles>", "<modules>", "<reporting>"].map { |block| rest.index(block) }.compact.min
            rest = rest[0...stop] unless stop.nil?
            version = rest[%r{<version>\s*([^<\s]+)\s*</version>}, 1]
            return version unless version.nil?
        end
        parent_block[%r{<version>\s*([^<\s]+)\s*</version>}, 1]
    end

    # s4 t4: the Java module of a JRuby dependency source folder, mapped like llmtools.jruby.JRubyJavaClasspathOrderWriter
    # (tree folder mapped, "JRuby" removed from the folder names below it); true when that Java module has a pom
    JAVA_TREES = { "/workingjruby/" => "/working/", "/workjruby/" => "/work/", "/working_thirdpartyjruby/" => "/working_thirdparty/",
                   "/AllBinary-Platform-Integrationjruby/" => "/AllBinary-Platform-Integration/" }

    def self.java_counterpart?(source_dir)
        dir = source_dir.tr("\\", "/").sub(%r{/src/main/java\z}, "")
        JAVA_TREES.each do |from, to|
            index = dir.index(from)
            next if index.nil?
            java = dir[0...index] + to + dir[(index + from.length)..].gsub("JRuby", "")
            return File.file?(File.join(java, "pom.xml"))
        end
        false
    end

    def self.methods_of(path)
        File.read(path, encoding: "UTF-8").scan(/^\s*def\s+((?:self\.)?[A-Za-z_]\w*[?!=]?)/).flatten.uniq
    end

    def self.resolve(module_dir, resolved_dir, sources, dependency_dirs)
        failures = []
        order_path = File.join(module_dir, ORDER_FILE)
        unless File.file?(order_path)
            warn "JRuby duplicate order file missing: #{order_path}"
            return [[], ["duplicate order file missing #{order_path}"]]
        end
        lines = File.readlines(order_path, encoding: "UTF-8").map(&:strip)
        no_java = lines.first.to_s.start_with?("# no Java module")
        # t8 (JRuby integration s5): every entry is "artifactId version" (the version Maven mediated onto the Java class path, or
        # the source folder pom's version in an explicit JRuby order). t8b (scoped, coordinator 12-26): the version decides only
        # between copies whose folders share one artifact key (microemu-midp 2.0.4 and 3.0.0 both listed, Maven mediates 2.0.4
        # onto the class path): the copies of the other version are unranked. A single folder at another version (a version
        # stand-in from the pom generator, which lists source folders by artifactId without version) keeps its name rank like t7.
        rank = {}
        entries = lines.reject { |line| line.empty? || line.start_with?("#") }
        unversioned = entries.reject { |line| line.split(/\s+/).length >= 2 }
        unless unversioned.empty?
            warn "JRuby duplicate order file entry without version: #{order_path}: #{unversioned.first(3).join(', ')}"
            return [[], ["duplicate order file entry without version #{order_path}"]]
        end
        entries.each_with_index do |line, index|
            name, version = line.split(/\s+/)
            rank[name.downcase] ||= [index, version]
        end
        ids = dependency_dirs.map { |dir| artifact_id(dir) }
        versions = dependency_dirs.map { |dir| own_version(dir) }
        rank_of = lambda do |dir_index|
            id = ids[dir_index]
            next nil if id.nil?
            entry = no_java ? rank[id.downcase] : (rank[id.downcase.sub(/-for-polyglotjruby\z/, "")] || rank[id.downcase.sub(/jruby\z/, "")])
            entry
        end
        owners = {}
        dependency_dirs.each_with_index do |dir, index|
            Dir.glob("**/*.rb", base: dir).each { |feature| (owners[feature] ||= []) << index }
        end
        own = sources.to_h { |source| [source, true] }
        picks = { "java order" => 0, "java order (unranked not on the Java class path)" => 0, "language-only: superset rule" => 0, "identical" => 0, MOST_NAMES => 0, MOST_NAMES_NONE_DROPPED => 0 }
        own_wins = 0
        differ = 0
        fallbacks = 0
        unused = 0
        version_dropped = 0
        JavaFiles.rm_rf(resolved_dir)
        owners.keys.sort.each do |feature|
            candidates = owners[feature]
            # target/jruby-dependencies is Maven's merged unpack of the dependency jars (no one module): a copy there only
            # counts when no named dependency source folder has the file
            named = candidates.reject { |index| dependency_dirs[index].include?("/jruby-dependencies/") }
            candidates = named unless named.empty?
            next if candidates.length < 2
            if own.key?(feature)
                own_wins += 1
                next
            end
            entries_of = candidates.map { |index| rank_of.call(index) }
            ranks = entries_of.map { |entry| entry && entry[0] }
            entries_of.each_with_index.group_by { |entry, at| entry && entry[0] }.each do |key, group|
                next if key.nil? || group.length < 2
                matching = group.select { |entry, at| entry[1] == versions[candidates[at]] }
                next if matching.empty?
                (group - matching).each do |entry, at|
                    ranks[at] = nil
                    version_dropped += 1
                end
            end
            ordered = candidates.each_with_index.sort_by { |index, at| [ranks[at] || Float::INFINITY, at] }.map(&:first)
            # JRuby integration s4 (Goose s12 precedent): a copy whose module is on the Java class path is the one Java loads;
            # copies of modules that are not on it (the pom's source closure also names optional dependencies of
            # dependencies) never shadow it. Only when no copy is ranked do the identical / superset rules decide.
            if ranks.any? { |rank| !rank.nil? }
                winner = ordered.first
                kind = ranks.none?(&:nil?) ? "java order" : "java order (unranked not on the Java class path)"
            else
                texts = candidates.map { |index| File.binread(File.join(dependency_dirs[index], feature)) }
                if texts.uniq.length == 1
                    winner = ordered.first
                    kind = "identical"
                else
                    members = candidates.to_h { |index| [index, methods_of(File.join(dependency_dirs[index], feature))] }
                    supersets = ordered.select { |index| candidates.all? { |other| (members[other] - members[index]).empty? } }
                    winner = supersets.first
                    kind = "language-only: superset rule"
                end
            end
            names = candidates.map { |index| ids[index] || dependency_dirs[index] }
            if winner.nil? && !no_java && candidates.all? { |index| java_counterpart?(dependency_dirs[index]) }
                # s4 t5 (sibling rule of Jython's "no superset, most names (all copies off the maven class path)"): platform
                # variants such as TsUtil (TempBase / J2MEOnly / J2SEForJ2ME / NoneOnly) are on no module's compile class
                # path; the copy with the most method names wins. JRuby runs as a J2SE desktop program: when a J2SE variant
                # (module name with J2SE) is among the copies and the most-names copy is not one, or on a tie, it blocks.
                counts = candidates.to_h { |index| [index, members[index].length] }
                top = ordered.select { |index| counts[index] == counts.values.max }
                j2se = candidates.any? { |index| ids[index].to_s =~ /J2SE/i }
                tie_kind = MOST_NAMES
                if top.length > 1
                    # s4 t6: on a tie the copy of a replace_these_stub_projects NoneOnly variant (Java source: "None - Do not
                    # use") is dropped and the rest re-picked; still a tie -> blocked below
                    kept = top.reject { |index| none_only_stub?(dependency_dirs[index], ids[index]) }
                    if kept.length < top.length && !kept.empty?
                        top = kept
                        tie_kind = MOST_NAMES_NONE_DROPPED
                    end
                end
                if top.length == 1 && (!j2se || ids[top.first].to_s =~ /J2SE/i)
                    winner = top.first
                    kind = tie_kind
                end
            end
            if winner.nil? && !no_java && candidates.all? { |index| java_counterpart?(dependency_dirs[index]) }
                # s4 t4 (t5: only on a most-names tie or a non-J2SE most-names copy): no copy ranked, every copy in a Java module (none on this module's Java class path), copies differ and
                # none is a superset: which one a program gets depends on the program's class path, not this module's. No
                # copy is picked and a require of it raises LoadError, so any use in this module's check fails loudly.
                # (Not-on-class-path is not "unused": a dependency's static initializer may need a class only the program's
                # run time class path has, e.g. LogUtil -> LogFormatUtil, which the superset rule above resolves.)
                unused += 1
                BLOCKED[feature] = candidates.map { |index| ids[index] }
                puts "JRuby duplicate not on the Java class path: #{feature} in #{names.join(' ')} (no copy picked; a require fails)"
                next
            end
            if winner.nil?
                fallbacks += 1
                warn "JRuby duplicate fallback: #{feature} in #{names.join(' ')} (no Java order and no superset copy)"
                failures << "duplicate fallback #{feature}"
                next
            end
            picks[kind] += 1
            differ += 1 if winner != candidates.first
            puts "JRuby duplicate pick: #{feature} #{ids[winner]} by #{kind} over #{(candidates - [winner]).map { |index| ids[index] }.join(' ')}"
            target = File.join(resolved_dir, feature)
            JavaFiles.mkdir_p(File.dirname(target))
            JavaFiles.cp(File.join(dependency_dirs[winner], feature), target)
        end
        puts "JRuby duplicates: #{picks.values.sum} picks (#{picks.map { |kind, count| "#{kind} #{count}" }.join(', ')}), " \
             "#{own_wins} own sources first, #{differ} differ from pom order, #{fallbacks} fallbacks, order file #{no_java ? 'explicit JRuby' : 'Java'}, " \
             "#{unused} not on the Java class path, #{version_dropped} copies of another version of a listed artifact unranked"
        [[resolved_dir], failures]
    end
end

# s4 t4: a require of a feature that is in no module of this module's Java class path fails (see BLOCKED)
module JRubyBuildBlockedRequire
    private

    def require(name)
        feature = name.to_s.tr("\\", "/").sub(/\.rb\z/, "") + ".rb"
        modules = JRubyBuildClasspathOrder::BLOCKED[feature]
        unless modules.nil?
            raise LoadError, "JRuby duplicate not on the Java class path: #{feature} (only in #{modules.join(' ')}, none on this module's Java class path)"
        end
        super
    end
end
Object.prepend(JRubyBuildBlockedRequire)

def load_sources(lib_dir, dependency_dirs, sources)
    $LOAD_PATH.unshift(*([lib_dir] + dependency_dirs))
    failures = []
    sources.each do |source|
        feature = source.delete_suffix(".rb")
        begin
            require feature
        rescue ScriptError, StandardError => error
            warn "#{feature}: #{error.class}: #{error.message.lines.first&.strip}"
            failures << "load #{feature}"
        end
    end
    failures
end

QUALIFIED = /(?<![\w:.@$])((?:::[A-Z]\w*)+)(?:\.([a-z_]\w*[?!]?))?/

# Fully qualified constant paths (and static calls on them) in the code part of each line (not comments or strings)
def references(source_dir, sources)
    found = {}
    sources.each do |source|
        File.foreach(File.join(source_dir, source), encoding: "UTF-8").with_index(1) do |line, number|
            code = line.sub(/^\s*#.*/, "").gsub(/"(?:[^"\\]|\\.)*"/, '""').gsub(/'(?:[^'\\]|\\.)*'/, "''")
            code.scan(QUALIFIED) do |path, method|
                key = [path, method]
                found[key] ||= "#{source}:#{number}"
            end
        end
    end
    found
end

# Like Ruby's scoped constant lookup (::A::B::C): a name is found in the scope or its ancestors up to Object, so an interface
# constant reached through the implementing class (::Javax::Microedition::Lcdui::List::IMPLICIT from the included Choice) resolves
# as it does at run time (JRuby integration s5; const_get(name, false) saw only the scope itself). Object.const_get("A::B")
# does not search the ancestors in JRuby 10, so each part is looked up here.
def resolve_in(scope, name)
    return scope.const_get(name, false) if scope.const_defined?(name, false)
    if scope.is_a?(Module) && !scope.equal?(Object)
        scope.ancestors.each do |ancestor|
            next if ancestor.equal?(scope)
            break if ancestor.equal?(Object)
            return ancestor.const_get(name, false) if ancestor.const_defined?(name, false)
        end
    end
    scope.const_get(name, false)
end

def resolve(path)
    path.split("::").reject(&:empty?).inject(Object) { |scope, name| resolve_in(scope, name) }
end

def check_references(source_dir, sources)
    failures = []
    references(source_dir, sources).each do |(path, method), where|
        begin
            constant = resolve(path)
            next if method.nil? || method == "new"
            unless constant.respond_to?(method, true)
                warn "#{where}: undefined method #{path}.#{method}"
                failures << "reference #{path}.#{method} (#{where})"
            end
        rescue NameError, ScriptError, StandardError => error
            # The constant exists but resolving it ran its class's static initializer (const_missing), which raised:
            # reported (and failed when it is a Ruby error) by the static initializer step, not here
            next if JRubyBuildStaticInitializers.from_static_initializer?(error)
            warn "#{where}: #{path}: #{error.class}: #{error.message.lines.first&.strip}"
            failures << "reference #{path} (#{where})"
        end
    end
    failures
end

if ARGV.length < 4
    warn "Usage: jruby build.rb SourceDir LibDir LoadCheck FailOnError [DependencySourceDir...]"
    exit 2
end

$stdout.sync = true
source_dir = File.expand_path(ARGV[0])
lib_dir = File.expand_path(ARGV[1])
load_check = ARGV[2] == "true"
fail_on_error = ARGV[3] == "true"
dependency_dirs = ARGV[4..].map { |dir| File.expand_path(dir) }.select do |dir|
    next true if File.directory?(dir)
    warn "Warning: JRuby dependency source directory does not exist: #{dir}"
    false
end

JavaFiles.rm_rf(lib_dir)
JavaFiles.mkdir_p(lib_dir)

sources = find_sources(source_dir)
failures = compile_sources(source_dir, lib_dir, sources)
puts "JRuby files parsed: #{sources.length - failures.length} of #{sources.length}"

if load_check
    module_dir = File.dirname(File.expand_path(__FILE__))
    resolved_dirs, order_failures = JRubyBuildClasspathOrder.resolve(module_dir, File.join(module_dir, "target", "jruby-resolved"), sources, dependency_dirs)
    failures += order_failures
    load_failures = load_sources(lib_dir, resolved_dirs + dependency_dirs, sources)
    puts "JRuby files loaded: #{sources.length - load_failures.length} of #{sources.length}"
    failures += load_failures
    reference_failures = check_references(source_dir, sources)
    puts "JRuby qualified references unresolved: #{reference_failures.length}"
    failures += reference_failures
    failures += JRubyBuildStaticInitializers.check
    failures += JRubyBuildStaticInitializers.coverage(lib_dir, sources)
end

unless failures.empty?
    warn "JRuby build failures: #{failures.length}"
    failures.each { |failure| warn "  #{failure}" }
    exit 1 if fail_on_error
end
puts "JRuby build check passed"
