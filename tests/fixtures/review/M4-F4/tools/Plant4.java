import java.io.IOException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

/**
 * The M4-F4 review's plant driver (not product code; no header). For the control and for each `java-patch` entry named, in one JVM:
 * the files that mutation/patches/<id>.patch touches are copied from the checkout into <work>/<id>/src, the patch is applied there with
 * `git apply` outside any repository (strict: no fuzz), the patched files alone are compiled against the install's jars, and the
 * patched classes are put first on a class path of their own (a fresh class loader: the module's other classes come from its jar).
 * Then the product's checker (`OwnChecker.check`) runs on <own ir> and writes <work>/<id>/own.manifest.json, and the product's emitter
 * (`LeanEmitter.emit`) runs on <emit ir> and writes its files under <work>/<id>/emit/. The control is the install as it is. With
 * `--statics <ir>` (since M5-T2c) the checker also runs alone on that document, tools/Statics4.java's hand-written static-table document,
 * and writes <work>/<id>/stat.manifest.json.
 *
 * <p>Usage: java Plant4.java [--statics <ir>] <root> <lib dir> <work dir> <own ir> <emit ir> <id>...
 * Exit 0 when every variant ran; 1 when a patch does not apply or compile, or a variant throws (each failure is one line `FAIL ...`).
 */
public final class Plant4 {
    static int fails = 0;

    public static void main(String[] args) throws Exception {
        byte[] stat = null;
        if (args.length > 1 && args[0].equals("--statics")) {
            stat = Files.readAllBytes(Path.of(args[1]));
            args = java.util.Arrays.copyOfRange(args, 2, args.length);
        }
        Path root = Path.of(args[0]).toAbsolutePath(), lib = Path.of(args[1]).toAbsolutePath(), work = Path.of(args[2]).toAbsolutePath();
        byte[] ownIr = Files.readAllBytes(Path.of(args[3])), emitIr = Files.readAllBytes(Path.of(args[4]));
        List<Path> jars;
        try (Stream<Path> s = Files.list(lib)) {
            jars = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList();
        }
        List<String> variants = new ArrayList<>();
        variants.add("control");
        for (int i = 5; i < args.length; i++) variants.add(args[i]);
        for (String id : variants) {
            Path dir = work.resolve(id);
            Files.createDirectories(dir);
            List<URL> urls = new ArrayList<>();
            if (!id.equals("control")) {
                Path cls = plant(root, jars, dir, id);
                if (cls == null) continue;
                urls.add(cls.toUri().toURL());
            }
            for (Path j : jars) urls.add(j.toUri().toURL());
            try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
                Class<?> checker = Class.forName("achates.own.OwnChecker", true, loader);
                Object checked = checker.getMethod("check", byte[].class).invoke(null, (Object) ownIr);
                Files.write(dir.resolve("own.manifest.json"), (byte[]) checked.getClass().getMethod("manifestBytes").invoke(checked));
                if (stat != null) {
                    Object statChecked = checker.getMethod("check", byte[].class).invoke(null, (Object) stat);
                    Files.write(dir.resolve("stat.manifest.json"), (byte[]) statChecked.getClass().getMethod("manifestBytes").invoke(statChecked));
                }
                Class<?> reader = Class.forName("achates.ir.IrReader", true, loader);
                Object doc = reader.getMethod("read", byte[].class).invoke(null, (Object) emitIr);
                Class<?> emitter = Class.forName("achates.emit.LeanEmitter", true, loader);
                Method emit = null;
                for (Method m : emitter.getMethods()) if (m.getName().equals("emit") && m.getParameterCount() == 1) emit = m;
                Object emitted = emit.invoke(null, doc);
                @SuppressWarnings("unchecked")
                Map<String, String> files = (Map<String, String>) emitted.getClass().getMethod("files").invoke(emitted);
                Path out = dir.resolve("emit");
                Files.createDirectories(out);
                for (var f : files.entrySet()) {
                    Path p = out.resolve(f.getKey());
                    Files.createDirectories(p.getParent());
                    Files.writeString(p, f.getValue(), StandardCharsets.UTF_8);
                }
                System.out.printf("ok   %-40s checked and emitted%n", id);   // no time: M5-T10b's R6 compares two runs byte for byte
            } catch (java.lang.reflect.InvocationTargetException e) {
                fail(id + ": the variant throws: " + e.getCause());
            }
        }
        System.out.println("plant4: " + (variants.size()) + " variants, " + fails + " failure(s)");
        System.exit(fails == 0 ? 0 : 1);
    }

    static void fail(String msg) {
        fails++;
        System.out.println("FAIL " + msg);
    }

    /** The patched classes of entry {@code id}, compiled into {@code dir/cls}; null (and a failure) when the patch does not apply or compile. */
    static Path plant(Path root, List<Path> jars, Path dir, String id) throws IOException, InterruptedException {
        Path patch = root.resolve("mutation/patches/" + id + ".patch");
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
        ProcessBuilder pb = new ProcessBuilder("git", "-C", src.toString(), "apply", "-p1", patch.toString()).redirectErrorStream(true);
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
