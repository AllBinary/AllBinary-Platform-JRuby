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

    def self.added(owner)
        return if CLASSES.include?(owner)
        CLASSES << owner
        owner.singleton_class.prepend(RECORDER)
    end

    def self.java_class_name(owner)
        parts = owner.name.to_s.split("::")
        return owner.inspect if parts.empty?
        (parts[0..-2].map { |part| part.sub(/Package\z/, "").downcase } + [parts[-1]]).join(".")
    end

    # Java exception name of an error, or nil when it is a Ruby error (a converter or runtime gap)
    def self.java_exception(error)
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

def resolve(path)
    path.split("::").reject(&:empty?).inject(Object) { |scope, name| scope.const_get(name, false) }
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
    load_failures = load_sources(lib_dir, dependency_dirs, sources)
    puts "JRuby files loaded: #{sources.length - load_failures.length} of #{sources.length}"
    failures += load_failures
    reference_failures = check_references(source_dir, sources)
    puts "JRuby qualified references unresolved: #{reference_failures.length}"
    failures += reference_failures
    failures += JRubyBuildStaticInitializers.check
end

unless failures.empty?
    warn "JRuby build failures: #{failures.length}"
    failures.each { |failure| warn "  #{failure}" }
    exit 1 if fail_on_error
end
puts "JRuby build check passed"
