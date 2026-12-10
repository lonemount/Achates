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

/**
 * The M5-F3a review's plant driver (not product code; no header), after review/M4-F4's Plant4. For the control and for each `java-patch`
 * entry named, in one JVM: the files that mutation/patches/<id>.patch touches are copied from the checkout into <work>/<id>/src, the
 * patch is applied there with `git apply` outside any repository (strict: no fuzz), the patched files alone are compiled against the
 * install's jars, and the patched classes are put first on a class loader of their own (the module's other classes come from its jar).
 * The control is the install as it is. The control's lifter lifts the probes first: <own ids> and <lift ids> of <classes> as two
 * documents (the bytes of the product's writer). Then, with each variant's classes, into <work>/<id>/:
 * <ul>
 *   <li>{@code lift.*} and {@code pipe-own.*}: the lift probes and the own probes through the pipeline of {@code achates fixtures}
 *       ({@code GoldenIr.extract}: {@code Lifting.document}, {@code IrWriter.write}, {@code OwnChecker.check} on the bytes,
 *       {@code LeanEmitter.emit} on the lifted document): {@code .ir.json}, {@code .manifest.json}, {@code .lean/}, or {@code .error};
 *   <li>{@code own.manifest.json}: {@code OwnChecker.check} alone on the control's own document, or {@code own.error};
 *   <li>{@code stat.manifest.json} (with {@code --statics <file>}): {@code OwnChecker.check} alone on the hand-written static-table document of
 *       tools/Statics5.java (the lifter extracts no constant before M5-T1d), or {@code stat.error};
 *   <li>{@code reread.ir.json}: the control's lift document read ({@code IrReader.read}) and written again, or {@code reread.error};
 *   <li>{@code validate.txt}: {@code IrValidator.validate} on the control's lift document, one error a line;
 *   <li>(M12-S4) where the variant's reread is an error and its validator names methods: {@code reread-rest.control.ir.json}, the
 *       control's lift document of the lift probes less the named methods, and {@code reread-rest.ir.json}, that document read by
 *       the variant and written again, or {@code reread-rest.error}. A variant that refuses the whole document for some of its
 *       methods (ir-reader-switch-key-sign-dropped under a299d3e00's patch: its validator read a key as its reader did, so swNegs's
 *       keys no longer ascended) is still read on the others, where its reader's change shows (swNeg's "-3" read as 3). Since
 *       f81188b29 (M12-S4, round 1's F1: that entry is the reader alone) the step runs for the two validator entries alone (their
 *       planted rule refuses divRead, or the array probes): the rest of the document reads as the control's, no row.
 * </ul>
 * Usage: java Plant5.java [--statics <ir.json>] <root> <lib dir> <work dir> <classes> <own ids file> <lift ids file> <id or patch file>...
 * Exit 0 when every variant ran; 1 when a patch does not apply or compile (one line `FAIL ...` each). A step that throws is a result.
 */
public final class Plant5 {
    static int fails = 0;

    public static void main(String[] args) throws Exception {
        byte[] statics = null;
        if (args.length > 1 && args[0].equals("--statics")) {
            statics = Files.readAllBytes(Path.of(args[1]));
            args = java.util.Arrays.copyOfRange(args, 2, args.length);
        }
        final byte[] stat = statics;
        Path root = Path.of(args[0]).toAbsolutePath(), lib = Path.of(args[1]).toAbsolutePath(), work = Path.of(args[2]).toAbsolutePath();
        Path classes = Path.of(args[3]).toAbsolutePath();
        List<String> ownIds = Files.readAllLines(Path.of(args[4])), liftIds = Files.readAllLines(Path.of(args[5]));
        List<Path> jars;
        try (Stream<Path> s = Files.list(lib)) {
            jars = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList();
        }
        List<String> variants = new ArrayList<>();
        variants.add("control");
        for (int i = 6; i < args.length; i++) variants.add(args[i]);
        byte[] ownBytes = null, liftBytes = null;
        // the control's classes again, kept for the lift of reread-rest's documents (the install as it is)
        URLClassLoader controlLoader = new URLClassLoader(jars.stream().map(j -> {
            try { return j.toUri().toURL(); } catch (java.net.MalformedURLException e) { throw new IllegalStateException(e); }
        }).toArray(URL[]::new), ClassLoader.getPlatformClassLoader());
        Api controlApi = new Api(controlLoader);
        for (String id : variants) {
            long t0 = System.nanoTime();
            // a catalog id, or the path of a wrong version of a patch (tools/power5.py): the variant is named by the file
            Path dir = work.resolve(id.endsWith(".patch") ? Path.of(id).getFileName().toString().replaceFirst("\\.patch$", "") : id);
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
                if (id.equals("control")) {
                    ownBytes = api.write(api.lift(classes, ownIds));
                    liftBytes = api.write(api.lift(classes, liftIds));
                    Files.write(work.resolve("own.ir.json"), ownBytes);
                    Files.write(work.resolve("lift.ir.json"), liftBytes);
                }
                final byte[] own = ownBytes, lifted = liftBytes;
                // the pipeline of `achates fixtures` (GoldenIr.extract): lift, write, check the bytes, emit the lifted document
                pipeline(dir, "lift", api, classes, liftIds);
                pipeline(dir, "pipe-own", api, classes, ownIds);
                // each module alone, on the control's bytes
                step(dir, "own.manifest.json", "own.error", () -> api.check(own));
                if (stat != null) step(dir, "stat.manifest.json", "stat.error", () -> api.check(stat));
                step(dir, "reread.ir.json", "reread.error", () -> api.write(api.read(lifted)));
                step(dir, "validate.txt", "validate.error", () -> api.validate(lifted));
                if (!id.equals("control") && Files.exists(dir.resolve("reread.error")) && Files.exists(dir.resolve("validate.txt"))) {
                    java.util.Set<String> named = new java.util.TreeSet<>();
                    for (String line : Files.readAllLines(dir.resolve("validate.txt"))) {
                        String[] parts = line.split(" ");
                        if (parts.length >= 2) named.add(parts[1]);
                    }
                    List<String> rest = liftIds.stream().filter(i -> !named.contains(i)).toList();
                    if (!rest.isEmpty() && rest.size() < liftIds.size()) {
                        byte[] restBytes = controlApi.write(controlApi.lift(classes, rest));
                        Files.write(dir.resolve("reread-rest.control.ir.json"), restBytes);
                        step(dir, "reread-rest.ir.json", "reread-rest.error", () -> api.write(api.read(restBytes)));
                    }
                }
                System.out.printf("ok   %-44s planted and run (%.1f s)%n", id, (System.nanoTime() - t0) / 1e9);
            }
        }
        controlLoader.close();
        System.out.println("plant5: " + variants.size() + " variants, " + fails + " failure(s)");
        System.exit(fails == 0 ? 0 : 1);
    }

    interface Step {
        byte[] run() throws Exception;
    }

    /** One step: its bytes in {@code ok}, or the first line of what it throws in {@code error}. */
    static void step(Path dir, String ok, String error, Step s) throws IOException {
        try {
            Files.write(dir.resolve(ok), s.run());
        } catch (Exception e) {
            Files.writeString(dir.resolve(error), thrown(e) + "\n");
        }
    }

    /**
     * GoldenIr's order for one document: {@code <name>.ir.json} (the lifted document written), {@code <name>.manifest.json} (the checker on those
     * bytes) and {@code <name>.lean/} (the emitter on the lifted document); the first step that throws ends it, in {@code <name>.error}.
     */
    static void pipeline(Path dir, String name, Api api, Path classes, List<String> ids) throws IOException {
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

    static String thrown(Throwable e) {
        while (e instanceof InvocationTargetException && e.getCause() != null) e = e.getCause();
        String m = e.getMessage() == null ? "" : e.getMessage().strip().lines().findFirst().orElse("");
        return e.getClass().getSimpleName() + ": " + m;
    }

    /** The product's entry points as the variant's class loader has them. */
    static final class Api {
        final Method classPathOf, document, write, read, validate, check, manifestBytes, emit, files;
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
            read = Class.forName("achates.ir.IrReader", true, l).getMethod("read", byte[].class);
            validate = Class.forName("achates.ir.IrValidator", true, l).getMethod("validate", byte[].class);
            check = Class.forName("achates.own.OwnChecker", true, l).getMethod("check", byte[].class);
            manifestBytes = Class.forName("achates.own.Checked", true, l).getMethod("manifestBytes");
            Method e = null;
            for (Method m : Class.forName("achates.emit.LeanEmitter", true, l).getMethods()) {
                if (m.getName().equals("emit") && m.getParameterCount() == 1) e = m;
            }
            emit = e;
            files = Class.forName("achates.emit.Emitted", true, l).getMethod("files");
        }

        Object lift(Path classes, List<String> ids) throws Exception {
            return document.invoke(null, classPathOf.invoke(null, List.of(classes)), ids, javac, false);
        }

        byte[] write(Object doc) throws Exception {
            return (byte[]) write.invoke(null, doc);
        }

        Object read(byte[] bytes) throws Exception {
            return read.invoke(null, (Object) bytes);
        }

        byte[] validate(byte[] bytes) throws Exception {
            StringBuilder sb = new StringBuilder();
            for (Object e : (List<?>) validate.invoke(null, (Object) bytes)) sb.append(e).append('\n');
            return sb.toString().getBytes(StandardCharsets.UTF_8);
        }

        byte[] check(byte[] bytes) throws Exception {
            return (byte[]) manifestBytes.invoke(check.invoke(null, (Object) bytes));
        }

        @SuppressWarnings("unchecked")
        Map<String, String> emit(Object doc) throws Exception {
            return (Map<String, String>) files.invoke(emit.invoke(null, doc));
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
