package achates.structure;

import achates.fixture.Compilers;
import achates.lift.ClassPath;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UncheckedIOException;
import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.FileObject;
import javax.tools.ForwardingJavaFileManager;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileManager;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;

/** Compiles Java source held in strings with the JDK's own {@code javac}, in process, and returns the class files. */
final class Compile {
    private Compile() {}

    /** {@code javac --release 21 -g}: lines and local variable names, as the fixture build does. */
    static Map<String, byte[]> java(String className, String source) {
        return java(className, source, "-g");
    }

    /** {@code options} replace {@code -g}; {@code --release 21} is always given. */
    static Map<String, byte[]> java(String className, String source, String... options) {
        JavaCompiler compiler = ToolProvider.getSystemJavaCompiler();
        DiagnosticCollector<JavaFileObject> diagnostics = new DiagnosticCollector<>();
        Map<String, ByteArrayOutputStream> out = new LinkedHashMap<>();
        StandardJavaFileManager standard = compiler.getStandardFileManager(diagnostics, null, null);
        JavaFileManager manager = new ForwardingJavaFileManager<>(standard) {
            @Override
            public JavaFileObject getJavaFileForOutput(Location location, String name, JavaFileObject.Kind kind, FileObject sibling) {
                return new SimpleJavaFileObject(URI.create("mem:///" + name.replace('.', '/') + kind.extension), kind) {
                    @Override
                    public OutputStream openOutputStream() {
                        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
                        out.put(name, bytes);
                        return bytes;
                    }
                };
            }
        };
        JavaFileObject file = new SimpleJavaFileObject(URI.create("mem:///" + className.replace('.', '/') + ".java"), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignoreEncodingErrors) {
                return source;
            }
        };
        List<String> args = new ArrayList<>(List.of("--release", "21"));
        args.addAll(List.of(options));
        boolean ok = compiler.getTask(null, manager, diagnostics, args, null, List.of(file)).call();
        if (!ok) {
            StringBuilder sb = new StringBuilder("javac failed:");
            for (Diagnostic<? extends JavaFileObject> d : diagnostics.getDiagnostics()) {
                sb.append('\n').append(d);
            }
            throw new IllegalStateException(sb.toString());
        }
        try {
            standard.close();
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
        Map<String, byte[]> classes = new LinkedHashMap<>();
        out.forEach((name, bytes) -> classes.put(name, bytes.toByteArray()));
        return classes;
    }

    /** A class path over compiled classes. */
    static ClassPath classPath(Map<String, byte[]> classes) {
        return ClassPath.ofClasses(classes);
    }

    /** The compilers of the fixture build that these tests run a source through (docs/fixture-format.md section 5). */
    static final List<String> COMPILERS = List.of("javac", "ecj", "kotlinc");

    /**
     * Compiles one source file with {@code compiler} ({@code javac}, {@code ecj} or {@code kotlinc}) as the fixture build does:
     * {@link Compilers#compile}, so the flags are the build's (section 5, {@code -g} or {@code kotlinc}'s own tables) and a
     * {@code kotlinc} source sees the pinned {@code kotlin-stdlib}. {@code fileName} is the name of the source file ({@code A.java},
     * {@code Shapes.kt}); the class files come back by binary name.
     */
    static Map<String, byte[]> with(String compiler, String fileName, String source) {
        Path dir = null;
        try {
            dir = Files.createTempDirectory("achates-compile-");
            Path file = dir.resolve(fileName);
            Files.writeString(file, source);
            Path out = Files.createDirectory(dir.resolve("out"));
            List<Compilers.Problem> problems = Compilers.compile(compiler, file, out);
            if (!problems.isEmpty()) {
                throw new IllegalStateException(compiler + " failed on " + fileName + ": " + problems);
            }
            Map<String, byte[]> classes = new LinkedHashMap<>();
            try (Stream<Path> walk = Files.walk(out)) {
                for (Path f : walk.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
                    String rel = out.relativize(f).toString();
                    classes.put(rel.substring(0, rel.length() - ".class".length()).replace('/', '.'), Files.readAllBytes(f));
                }
            }
            return classes;
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        } finally {
            if (dir != null) {
                try (Stream<Path> walk = Files.walk(dir)) {
                    walk.sorted(java.util.Comparator.reverseOrder()).forEach(x -> x.toFile().delete());
                } catch (IOException e) {
                    // a scratch directory that stays is not a failure of a test
                }
            }
        }
    }

    /** Java source with {@code javac}, {@code ecj} or the like: the file is {@code <simple class name>.java}. */
    static Map<String, byte[]> javaWith(String compiler, String className, String source) {
        if (compiler.equals("javac")) {
            return java(className, source);
        }
        return with(compiler, className.substring(className.lastIndexOf('.') + 1) + ".java", source);
    }

    /**
     * Where the lifter finds what {@code compiler} wrote: the classes, and for {@code kotlinc} the pinned {@code kotlin-stdlib}
     * behind them (the class path of {@code achates extract --compiler kotlinc}, section 5).
     */
    static ClassPath classPath(String compiler, Map<String, byte[]> classes) {
        if (!compiler.equals("kotlinc")) {
            return ClassPath.ofClasses(classes);
        }
        try {
            // the library is the pinned kotlin-stdlib, whose classes are platform classes (2.6): the chain keeps where a class was read from
            return ClassPath.chain(ClassPath.ofClasses(classes), ClassPath.of(List.of(Compilers.kotlinStdlib())));
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }
}
