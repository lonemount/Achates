import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The M5-F3b review's plant driver (not product code; no header), after review/M5-F3a's Plant5. Compiled with javac against the install's
 * jars and run with {@code java -cp} (not source-launched: the launcher's {@code --add-modules} is a JVM input argument that constant
 * extraction refuses, L38.4). For the control and each {@code java-patch} entry named, in one JVM: the files that
 * mutation/patches/<id>.patch touches are copied into <work>/<id>/src, patched with {@code git apply} outside any repository (strict),
 * compiled alone against the install's jars and put first on a class loader of their own (the module's other classes from its jar).
 * The control is the install as it is. Then, with each variant's classes, for each group of tools/runs.txt whose variant pattern the
 * variant matches (the control runs every group), the pipeline of {@code achates fixtures} ({@code Lifting.document} over the group's
 * class directory and entries, {@code IrWriter.write}, {@code OwnChecker.check} on the bytes, {@code LeanEmitter.emit} on the lifted
 * document) into <work>/<variant>/<group>.ir.json, .manifest.json, .lean/, or .error (the stage, then the root cause's class, its
 * innermost {@code achates.} frame and its message's first line, as R1 of decision "M5-F3b-guards" prints an internal error); and,
 * with {@code --statics <ir.json>}, the checker alone on that document: stat.manifest.json or stat.error.
 *
 * Usage: java -cp <lib>/*:<this> Plant6 [--statics <ir.json>] <root> <lib dir> <work dir> <class dirs root> <runs.txt> <id or patch file>...
 * A group's class directory may be followed by {@code +stdlib}: the install's kotlin-stdlib jar is then the class path's second element
 * (M6-T3b's reviewer step, the group d4std).
 * The class dirs root holds {@code java/} (the Java and assembler probes) and one directory per CF group (tools/Gen6.java).
 * Exit 0 when every variant ran; 1 when a patch does not apply or compile (one line {@code FAIL ...} each). A step that throws is a result.
 */
public final class Plant6 {
    static int fails = 0;

    record Run(String name, String dir, List<String> entries, Pattern variants) {}

    public static void main(String[] args) throws Exception {
        byte[] statics = null;
        if (args.length > 1 && args[0].equals("--statics")) {
            statics = Files.readAllBytes(Path.of(args[1]));
            args = java.util.Arrays.copyOfRange(args, 2, args.length);
        }
        Path root = Path.of(args[0]).toAbsolutePath(), lib = Path.of(args[1]).toAbsolutePath(), work = Path.of(args[2]).toAbsolutePath();
        Path dirs = Path.of(args[3]).toAbsolutePath();
        List<Run> runs = runs(Path.of(args[4]), dirs);
        List<Path> jars;
        try (Stream<Path> s = Files.list(lib)) {
            jars = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList();
        }
        List<String> variants = new ArrayList<>();
        variants.add("control");
        for (int i = 5; i < args.length; i++) variants.add(args[i]);
        for (String id : variants) {
            long t0 = System.nanoTime();
            String name = id.endsWith(".patch") ? Path.of(id).getFileName().toString().replaceFirst("\\.patch$", "") : id;
            Path dir = work.resolve(name);
            Files.createDirectories(dir);
            List<URL> urls = new ArrayList<>();
            if (!id.equals("control")) {
                Path cls = plant(root, jars, dir, id);
                if (cls == null) continue;
                urls.add(cls.toUri().toURL());
            }
            for (Path j : jars) urls.add(j.toUri().toURL());
            try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
                Api api = new Api(loader);
                for (Run r : runs) {
                    if (id.equals("control") || r.variants().matcher(name).matches()) {
                        pipeline(dir, r.name(), api, elements(dirs, lib, r.dir()), r.entries());
                    }
                }
                if (statics != null && (id.equals("control") || name.startsWith("own-"))) {
                    final byte[] doc = statics;
                    try {
                        Files.write(dir.resolve("stat.manifest.json"), api.check(doc));
                    } catch (Exception e) {
                        Files.writeString(dir.resolve("stat.error"), "check: " + thrown(e) + "\n");
                    }
                }
                System.out.printf("ok   %-48s planted and run (%.1f s)%n", name, (System.nanoTime() - t0) / 1e9);
            }
        }
        System.out.println("plant6: " + variants.size() + " variants, " + fails + " failure(s)");
        System.exit(fails == 0 ? 0 : 1);
    }

    /**
     * tools/runs.txt: {@code <group> <class dir> <variant pattern> <entries>}, tab-separated; an entry is a method id, or
     * {@code review.C.*} for every method of C but its initializers, in the class file's order.
     */
    static List<Run> runs(Path file, Path dirs) throws IOException {
        List<Run> out = new ArrayList<>();
        for (String line : Files.readAllLines(file)) {
            if (line.isBlank() || line.startsWith("#")) continue;
            String[] f = line.split("\t");
            List<String> entries = new ArrayList<>();
            for (String e : f[3].split(",")) {
                e = e.strip();
                if (e.endsWith(".*")) {
                    String cls = e.substring(0, e.length() - 2);
                    ClassNode cn = new ClassNode();
                    new ClassReader(Files.readAllBytes(dirs.resolve(f[1].split("\\+")[0]).resolve(cls.replace('.', '/') + ".class"))).accept(cn, ClassReader.SKIP_CODE);
                    for (MethodNode m : cn.methods) {
                        if (!m.name.startsWith("<")) entries.add(cls + "#" + m.name + m.desc);
                    }
                } else entries.add(e);
            }
            out.add(new Run(f[0], f[1], entries, Pattern.compile(f[2])));
        }
        return out;
    }

    /**
     * GoldenIr's order for one document: {@code <name>.ir.json}, {@code <name>.manifest.json} (the checker on those bytes) and
     * {@code <name>.lean/} (the emitter on the lifted document); the first step that throws ends it, in {@code <name>.error}.
     */
    /**
     * A group's class path: its class directory, then, for each {@code +stdlib} after the directory's name, the install's
     * kotlin-stdlib jar (the pinned standard library, 2.6: a platform element).
     */
    static List<Path> elements(Path dirs, Path lib, String column) throws IOException {
        String[] parts = column.split("\\+");
        List<Path> out = new ArrayList<>(List.of(dirs.resolve(parts[0])));
        for (int i = 1; i < parts.length; i++) {
            if (!parts[i].equals("stdlib")) throw new IOException("runs.txt: unknown class-path element " + parts[i]);
            try (Stream<Path> s = Files.list(lib)) {
                List<Path> jars = s.filter(p -> p.getFileName().toString().matches("kotlin-stdlib-[0-9.]+\\.jar")).toList();
                if (jars.size() != 1) throw new IOException("runs.txt: the install has " + jars.size() + " kotlin-stdlib jars");
                out.add(jars.get(0));
            }
        }
        return out;
    }

    static void pipeline(Path dir, String name, Api api, List<Path> classes, List<String> ids) throws IOException {
        String stage = "lift";
        try {
            Object doc = api.lift(classes, ids);
            stage = "write";
            byte[] bytes = api.write(doc);
            Files.write(dir.resolve(name + ".ir.json"), bytes);
            stage = "check";
            Files.write(dir.resolve(name + ".manifest.json"), api.check(bytes));
            stage = "emit";
            Map<String, String> files = api.emit(doc);
            Path out = dir.resolve(name + ".lean");
            for (var f : files.entrySet()) {
                Path p = out.resolve(f.getKey());
                Files.createDirectories(p.getParent());
                Files.writeString(p, f.getValue(), StandardCharsets.UTF_8);
            }
        } catch (Exception e) {
            Files.writeString(dir.resolve(name + ".error"), stage + ": " + thrown(e) + "\n");
        }
    }

    /**
     * The thrown exception's class and message's first line; then, when the root cause is another exception, the root cause's class, its
     * innermost {@code achates.} frame and its message's first line (as R1 of decision "M5-F3b-guards" prints an internal error).
     */
    static String thrown(Throwable top) {
        String head = top.getClass().getName() + ": " + first(top.getMessage());
        Throwable e = top;
        while (e.getCause() != null && e.getCause() != e) e = e.getCause();
        if (e == top) return head + " [at " + frame(e) + "]";
        return head + " [root " + e.getClass().getName() + " at " + frame(e) + ": " + first(e.getMessage()) + "]";
    }

    static String first(String m) {
        return m == null ? "" : m.strip().lines().findFirst().orElse("");
    }

    static String frame(Throwable e) {
        for (StackTraceElement at : e.getStackTrace()) {
            if (at.getClassName().startsWith("achates.")) {
                return at.getClassName() + "." + at.getMethodName();
            }
        }
        return "none";
    }

    /** The product's entry points as the variant's class loader has them. */
    static final class Api {
        final Method classPathOf, document, write, check, manifestBytes, emit, files;
        final Object javac;

        Api(ClassLoader l) throws Exception {
            Class<?> cp = Class.forName("achates.lift.ClassPath", true, l);
            classPathOf = cp.getDeclaredMethod("of", List.class);
            classPathOf.setAccessible(true);
            Class<?> compiler = Class.forName("achates.ir.Ir$Compiler", true, l);
            javac = compiler.getMethod("valueOf", String.class).invoke(null, "javac");
            document = Class.forName("achates.cli.Lifting", true, l).getDeclaredMethod("document", cp, Collection.class, compiler, boolean.class);
            document.setAccessible(true);
            Class<?> doc = Class.forName("achates.ir.Ir$Document", true, l);
            write = Class.forName("achates.ir.IrWriter", true, l).getMethod("write", doc);
            check = Class.forName("achates.own.OwnChecker", true, l).getMethod("check", byte[].class);
            manifestBytes = Class.forName("achates.own.Checked", true, l).getMethod("manifestBytes");
            Method e = null;
            for (Method m : Class.forName("achates.emit.LeanEmitter", true, l).getMethods()) {
                if (m.getName().equals("emit") && m.getParameterCount() == 1) e = m;
            }
            emit = e;
            files = Class.forName("achates.emit.Emitted", true, l).getMethod("files");
        }

        Object lift(List<Path> classes, List<String> ids) throws Exception {
            return unwrap(() -> document.invoke(null, classPathOf.invoke(null, classes), ids, javac, false));
        }

        byte[] write(Object doc) throws Exception {
            return (byte[]) unwrap(() -> write.invoke(null, doc));
        }

        byte[] check(byte[] bytes) throws Exception {
            return (byte[]) unwrap(() -> manifestBytes.invoke(check.invoke(null, (Object) bytes)));
        }

        @SuppressWarnings("unchecked")
        Map<String, String> emit(Object doc) throws Exception {
            return (Map<String, String>) unwrap(() -> files.invoke(emit.invoke(null, doc)));
        }

        interface Call {
            Object run() throws Exception;
        }

        static Object unwrap(Call c) throws Exception {
            try {
                return c.run();
            } catch (InvocationTargetException e) {
                Throwable t = e.getCause();
                if (t instanceof Exception x) throw x;
                if (t instanceof Error x) throw new RuntimeException("an Error", x);
                throw e;
            }
        }
    }

    static void fail(String msg) {
        fails++;
        System.out.println("FAIL " + msg);
    }

    /** The patched classes of entry {@code id}, compiled into {@code dir/cls}; null (and a failure) when the patch does not apply or compile. */
    static Path plant(Path root, List<Path> jars, Path dir, String id) throws IOException, InterruptedException {
        Path patch = id.endsWith(".patch") ? Path.of(id).toAbsolutePath() : root.resolve("mutation/patches/" + id + ".patch");
        String text = Files.readString(patch);
        Matcher m = Pattern.compile("(?m)^diff --git a/(\\S+) b/\\S+$").matcher(text);
        List<String> files = new ArrayList<>();
        while (m.find()) files.add(m.group(1));
        if (files.isEmpty()) {
            fail(id + ": the patch names no file");
            return null;
        }
        Path src = dir.resolve("src"), cls = dir.resolve("cls");
        for (String f : files) {
            Path to = src.resolve(f);
            Files.createDirectories(to.getParent());
            Files.copy(root.resolve(f), to, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        }
        ProcessBuilder pb = new ProcessBuilder("git", "-C", src.toString(), "apply", "-p1", "--whitespace=nowarn", patch.toString()).redirectErrorStream(true);
        pb.environment().put("GIT_CEILING_DIRECTORIES", dir.toString());
        Process p = pb.start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (p.waitFor() != 0) {
            fail(id + ": the patch does not apply: " + out.strip().lines().findFirst().orElse("?"));
            return null;
        }
        Files.createDirectories(cls);
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        List<String> opts = new ArrayList<>(List.of("-nowarn", "-proc:none", "-d", cls.toString(), "-cp",
                String.join(java.io.File.pathSeparator, jars.stream().map(Path::toString).toList())));
        for (String f : files) opts.add(src.resolve(f).toString());
        java.io.StringWriter err = new java.io.StringWriter();
        int rc = javac.run(null, null, new java.io.PrintStream(new java.io.OutputStream() {
            @Override public void write(int b) { err.write(b); }
        }, true), opts.toArray(String[]::new));
        if (rc != 0) {
            fail(id + ": the patched files do not compile: " + err.toString().strip().lines().limit(3).toList());
            return null;
        }
        return cls;
    }
}
