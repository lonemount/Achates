// Reviewer tool for M6-G5 (not product code; no fixture marker), after review/M5-F3b's Plant6. For the control (the install as it
// is) and each plant of tools/plants.txt, in one JVM: the file a plant names is copied from <root>, changed (a text replaced exactly
// once, or the catalog's patch applied with `git apply` outside any repository), compiled alone against the install's jars and put
// first on a class loader of its own; then the product's extraction (achates.cli.Lifting.document with the closure, compiler
// assembler) lifts the given entries over the class path, and each method's record is printed as `<id> LIFTED` or
// `<id> REFUSED <code>[:<detail>]@<at> ; ...`, the control's in full and each plant's as the records that differ from the control's.
// Usage: java -cp <lib>/*:<this> Plant6g <root> <lib dir> <work dir> <plants.txt> <entries file> <class path element>...
// Exit 0 when every plant applied, compiled and ran; 1 otherwise (one `FAIL` line each).
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

public final class Plant6g {
    static int fails = 0;

    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]).toAbsolutePath(), lib = Path.of(args[1]).toAbsolutePath(), work = Path.of(args[2]).toAbsolutePath();
        List<String[]> plants = new ArrayList<>();
        for (String line : Files.readAllLines(Path.of(args[3]))) {
            if (!line.isBlank() && !line.startsWith("#")) plants.add(line.split("\t", -1));
        }
        List<String> entries = Files.readAllLines(Path.of(args[4])).stream().filter(s -> !s.isBlank()).toList();
        List<Path> classPath = new ArrayList<>();
        for (int i = 5; i < args.length; i++) classPath.add(Path.of(args[i]).toAbsolutePath());
        List<Path> jars;
        try (Stream<Path> s = Files.list(lib)) {
            jars = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList();
        }
        Map<String, String> control = null;
        List<String[]> variants = new ArrayList<>();
        variants.add(new String[] {"control"});
        variants.addAll(plants);
        for (String[] v : variants) {
            String name = v[0];
            List<URL> urls = new ArrayList<>();
            if (!name.equals("control")) {
                Path cls = plant(root, jars, work.resolve(name), v);
                if (cls == null) continue;
                urls.add(cls.toUri().toURL());
            }
            for (Path j : jars) urls.add(j.toUri().toURL());
            Map<String, String> records;
            try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
                records = lift(loader, classPath, entries);
            } catch (Exception e) {
                fail(name + ": the extraction threw " + e);
                continue;
            }
            if (control == null) {
                control = records;
                for (var r : records.entrySet()) System.out.println("control " + r.getKey() + " " + r.getValue());
                continue;
            }
            int changed = 0;
            for (var r : records.entrySet()) {
                if (!r.getValue().equals(control.get(r.getKey()))) {
                    System.out.println(name + " " + r.getKey() + " " + r.getValue());
                    changed++;
                }
            }
            for (String id : control.keySet()) {
                if (!records.containsKey(id)) {
                    System.out.println(name + " " + id + " absent");
                    changed++;
                }
            }
            if (changed == 0) System.out.println(name + " no record changed");
        }
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The records of the document that the product's extraction writes for the entries, with the closure, by id. */
    static Map<String, String> lift(ClassLoader l, List<Path> classPath, List<String> entries) throws Exception {
        Class<?> cp = Class.forName("achates.lift.ClassPath", true, l);
        Method of = cp.getDeclaredMethod("of", List.class);
        of.setAccessible(true);
        Class<?> compiler = Class.forName("achates.ir.Ir$Compiler", true, l);
        Object assembler = compiler.getMethod("valueOf", String.class).invoke(null, "assembler");
        Method document = Class.forName("achates.cli.Lifting", true, l).getDeclaredMethod("document", cp, Collection.class, compiler, boolean.class);
        document.setAccessible(true);
        Object doc;
        try {
            doc = document.invoke(null, of.invoke(null, classPath), entries, assembler, true);
        } catch (InvocationTargetException e) {
            throw e.getCause() instanceof Exception x ? x : e;
        }
        Class<?> docClass = Class.forName("achates.ir.Ir$Document", true, l);
        byte[] bytes = (byte[]) Class.forName("achates.ir.IrWriter", true, l).getMethod("write", docClass).invoke(null, doc);
        Map<String, String> out = new java.util.TreeMap<>();
        // The document's methods, read from its canonical JSON with the install's Jackson: id, and refused reasons when there are any.
        Class<?> mapperClass = Class.forName("com.fasterxml.jackson.databind.ObjectMapper", true, l);
        Object mapper = mapperClass.getConstructor().newInstance();
        Object tree = mapperClass.getMethod("readTree", byte[].class).invoke(mapper, (Object) bytes);
        Class<?> node = Class.forName("com.fasterxml.jackson.databind.JsonNode", true, l);
        Method get = node.getMethod("get", String.class), size = node.getMethod("size"), at = node.getMethod("get", int.class);
        Method text = node.getMethod("asText"), has = node.getMethod("has", String.class);
        Object methods = get.invoke(tree, "methods");
        for (int i = 0; i < (int) size.invoke(methods); i++) {
            Object m = at.invoke(methods, i);
            String id = (String) text.invoke(get.invoke(m, "id"));
            if (!(boolean) has.invoke(m, "refused")) {
                out.put(id, "LIFTED");
                continue;
            }
            Object refused = get.invoke(m, "refused");
            List<String> rs = new ArrayList<>();
            for (int k = 0; k < (int) size.invoke(refused); k++) {
                Object r = at.invoke(refused, k);
                String detail = (boolean) has.invoke(r, "detail") ? ":" + text.invoke(get.invoke(r, "detail")) : "";
                rs.add(text.invoke(get.invoke(r, "code")) + detail + "@" + ((boolean) has.invoke(r, "at") ? text.invoke(get.invoke(r, "at")) : "-"));
            }
            out.put(id, "REFUSED " + String.join(" ; ", rs));
        }
        return out;
    }

    /** The planted class files of one plant, compiled into dir/cls; null (and a failure) when it does not apply or compile. */
    static Path plant(Path root, List<Path> jars, Path dir, String[] v) throws Exception {
        Path src = dir.resolve("src"), cls = dir.resolve("cls");
        List<Path> changed = new ArrayList<>();
        if (v[1].equals("catalog")) {
            Path patch = root.resolve("mutation/patches/" + v[0] + ".patch");
            String text = Files.readString(patch);
            Matcher m = Pattern.compile("(?m)^diff --git a/(\\S+) b/\\S+$").matcher(text);
            while (m.find()) {
                Path to = src.resolve(m.group(1));
                Files.createDirectories(to.getParent());
                Files.copy(root.resolve(m.group(1)), to, StandardCopyOption.REPLACE_EXISTING);
                changed.add(to);
            }
            ProcessBuilder pb = new ProcessBuilder("git", "-C", src.toString(), "apply", "-p1", "--whitespace=nowarn", patch.toString()).redirectErrorStream(true);
            pb.environment().put("GIT_CEILING_DIRECTORIES", dir.toString());
            Process p = pb.start();
            String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            if (changed.isEmpty() || p.waitFor() != 0) {
                fail(v[0] + ": the catalog patch does not apply: " + out.strip().lines().findFirst().orElse("names no file"));
                return null;
            }
        } else {
            Path to = src.resolve(v[1]);
            Files.createDirectories(to.getParent());
            String text = Files.readString(root.resolve(v[1]));
            String old = v[2].replace("\\n", "\n"), now = v[3].replace("\\n", "\n");
            int first = text.indexOf(old);
            if (first < 0 || text.indexOf(old, first + 1) >= 0) {
                fail(v[0] + ": its text occurs " + (first < 0 ? "nowhere" : "more than once") + " in " + v[1]);
                return null;
            }
            Files.writeString(to, text.substring(0, first) + now + text.substring(first + old.length()));
            changed.add(to);
        }
        Files.createDirectories(cls);
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        List<String> opts = new ArrayList<>(List.of("-nowarn", "-proc:none", "-d", cls.toString(), "-cp",
            String.join(java.io.File.pathSeparator, jars.stream().map(Path::toString).toList())));
        for (Path c : changed) opts.add(c.toString());
        java.io.StringWriter err = new java.io.StringWriter();
        int rc = javac.run(null, null, new java.io.PrintStream(new java.io.OutputStream() {
            public void write(int b) { err.write(b); }
        }), opts.toArray(String[]::new));
        if (rc != 0) {
            fail(v[0] + ": the planted file does not compile: " + err.toString().strip().lines().findFirst().orElse("?"));
            return null;
        }
        return cls;
    }

    static void fail(String msg) {
        fails++;
        System.out.println("FAIL " + msg);
    }
}
