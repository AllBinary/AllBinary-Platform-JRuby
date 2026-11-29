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
# Exit 1 on any failure when FailOnError is true. The file names and counts are printed for the Maven log.

require "fileutils"
require "jruby"

def find_sources(source_dir)
    Dir.glob("**/*.rb", base: source_dir).sort
end

def compile_sources(source_dir, lib_dir, sources)
    failures = []
    sources.each do |source|
        path = File.join(source_dir, source)
        begin
            JRuby.parse(File.read(path, encoding: "UTF-8"), path)
            FileUtils.mkdir_p(File.dirname(File.join(lib_dir, source)))
            FileUtils.cp(path, File.join(lib_dir, source))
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

FileUtils.rm_rf(lib_dir)
FileUtils.mkdir_p(lib_dir)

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
end

unless failures.empty?
    warn "JRuby build failures: #{failures.length}"
    failures.each { |failure| warn "  #{failure}" }
    exit 1 if fail_on_error
end
puts "JRuby build check passed"
