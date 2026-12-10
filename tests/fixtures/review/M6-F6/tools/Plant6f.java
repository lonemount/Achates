import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.io.File;
import java.io.IOException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

/**
 * M6-F6's plant driver (a helper, not a fixture), after review/M4-F4's Plant4: for the control and for each `java-patch` entry named,
 * in one JVM, the patch is applied with `git apply` (strict, outside any repository) to a copy of the checkout's sources of its
 * component, the copy is compiled against the given jars, and the classes are put first in a class loader of their own.
 *
 * <p>{@code Plant6f kotlin <root> <work> <judge dir> <class path> <class-file list> <part-6 list> <id>...}: the whole of
 * frontend/kotlin/src/main/java is copied and compiled for each variant, the control included (no CLI install holds the module); the
 * loader is [variant, judge dir, class path], and tools/Judge6f.java's {@code judge(variant, files, part6)} prints its lines.
 *
 * <p>{@code Plant6f own <root> <work> <lib dir> <document list> <id>...}: the files the patch touches are copied and compiled against the
 * install's jars, which give the module's other classes (the control is the install as it is); the product's checker
 * (OwnChecker.check) judges each IR document of the list. One line per method whose manifest entry differs from the control's:
 * {@code <id>  <document>  <method>  <control>  -> <variant>  [other members: <names>]}, the status and the reasons (code, detail and
 * line) of each; a document the checker refuses is {@code NO MANIFEST: <message>}. The last line of each variant counts them.
 *
 * <p>Exit 0 when every variant ran; 1 when a patch does not apply or compile, or a variant throws (each failure is a line FAIL ...).
 */
public final class Plant6f {
    static int fails = 0;

    public static void main(String[] args) throws Exception {
        String mode = args[0];
        Path root = Path.of(args[1]).toAbsolutePath(), work = Path.of(args[2]).toAbsolutePath();
        if (mode.equals("kotlin")) kotlin(root, work, Path.of(args[3]), args[4], lines(args[5]), lines(args[6]), List.of(args).subList(7, args.length));
        else if (mode.equals("own")) own(root, work, Path.of(args[3]), lines(args[4]), List.of(args).subList(5, args.length));
        else throw new IllegalArgumentException("mode kotlin or own: " + mode);
        System.exit(fails == 0 ? 0 : 1);
    }

    static List<String> lines(String file) throws IOException {
        return Files.readAllLines(Path.of(file)).stream().filter(l -> !l.isBlank()).toList();
    }

    static void fail(String msg) {
        fails++;
        System.out.println("FAIL " + msg);
    }

    static List<String> variants(List<String> ids) {
        List<String> v = new ArrayList<>();
        v.add("control");
        v.addAll(ids);
        return v;
    }

    static void kotlin(Path root, Path work, Path judge, String cp, List<String> files, List<String> part6, List<String> ids) throws Exception {
        List<Path> jars = Stream.of(cp.split(File.pathSeparator)).map(Path::of).toList();
        String module = "frontend/kotlin/src/main/java";
        for (String id : variants(ids)) {
            Path dir = work.resolve(id), src = dir.resolve("src");
            List<String> all;
            try (Stream<Path> s = Files.walk(root.resolve(module))) {
                all = s.filter(p -> p.toString().endsWith(".java")).map(p -> root.relativize(p).toString()).sorted().toList();
            }
            Path cls = plant(root, jars, dir, id, id.equals("control") ? null : root.resolve("mutation/patches/" + id + ".patch"), all, all);
            if (cls == null) continue;
            List<URL> urls = new ArrayList<>(List.of(cls.toUri().toURL(), judge.toUri().toURL()));
            for (Path j : jars) urls.add(j.toUri().toURL());
            try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
                Class<?> j = Class.forName("Judge6f", true, loader);
                @SuppressWarnings("unchecked")
                List<String> out = (List<String>) j.getMethod("judge", String.class, List.class, List.class).invoke(null, id, files, part6);
                out.forEach(System.out::println);
            } catch (java.lang.reflect.InvocationTargetException e) {
                e.getCause().printStackTrace(System.out);
                fail(id + ": the judge throws: " + e.getCause());
            }
        }
    }

    static void own(Path root, Path work, Path lib, List<String> docs, List<String> ids) throws Exception {
        List<Path> jars;
        try (Stream<Path> s = Files.list(lib)) {
            jars = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList();
        }
        ObjectMapper json = new ObjectMapper().configure(SerializationFeature.ORDER_MAP_ENTRIES_BY_KEYS, true);
        Map<String, String> control = null;
        for (String id : variants(ids)) {
            List<URL> urls = new ArrayList<>();
            if (!id.equals("control")) {
                Path patch = root.resolve("mutation/patches/" + id + ".patch");
                List<String> touched = touched(Files.readString(patch));
                Path cls = plant(root, jars, work.resolve(id), id, patch, touched, touched);
                if (cls == null) continue;
                urls.add(cls.toUri().toURL());
            }
            for (Path j : jars) urls.add(j.toUri().toURL());
            Map<String, String> entries = new LinkedHashMap<>();
            try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
                Class<?> checker = Class.forName("achates.own.OwnChecker", true, loader);
                for (String doc : docs) {
                    byte[] bytes = Files.readAllBytes(Path.of(doc));
                    Path dp = Path.of(doc).toAbsolutePath().normalize();
                    String name = dp.startsWith(root) ? root.relativize(dp).toString() : dp.getFileName().toString();
                    try {
                        Object checked = checker.getMethod("check", byte[].class).invoke(null, (Object) bytes);
                        JsonNode m = json.readTree((byte[]) checked.getClass().getMethod("manifestBytes").invoke(checked));
                        for (JsonNode e : m.get("methods")) entries.put(name + "\t" + e.get("id").asText(), json.writeValueAsString(e));
                    } catch (java.lang.reflect.InvocationTargetException e) {
                        String msg = String.valueOf(e.getCause().getMessage()).replace('\n', ' ').replace('\t', ' ');
                        entries.put(name + "\t*", "NO MANIFEST: " + (msg.length() > 160 ? msg.substring(0, 160) : msg));
                    }
                }
            }
            if (control == null) {
                control = entries;
                System.out.println("== control: " + docs.size() + " documents, " + entries.size() + " entries");
                continue;
            }
            int differ = 0;
            TreeSet<String> keys = new TreeSet<>(control.keySet());
            keys.addAll(entries.keySet());
            for (String k : keys) {
                String c = control.getOrDefault(k, "absent"), v = entries.getOrDefault(k, "absent");
                if (c.equals(v)) continue;
                differ++;
                System.out.println(id + "\t" + k + "\t" + brief(json, c) + "\t-> " + brief(json, v) + others(json, c, v));
            }
            System.out.println("== " + id + ": " + docs.size() + " documents, " + entries.size() + " entries, " + differ + " differ from the control");
        }
    }

    static String brief(ObjectMapper json, String entry) throws IOException {
        if (!entry.startsWith("{")) return entry;
        JsonNode e = json.readTree(entry);
        StringBuilder b = new StringBuilder(e.get("status").asText());
        if (e.has("reasons")) for (JsonNode r : e.get("reasons")) {
            b.append(' ').append(r.get("code").asText());
            if (r.has("detail")) b.append(':').append(r.get("detail").asText());
            b.append('@').append(r.has("line") ? r.get("line").asText() : "");
        }
        return b.toString();
    }

    /** The members besides status and reasons whose values differ. */
    static String others(ObjectMapper json, String c, String v) throws IOException {
        if (!c.startsWith("{") || !v.startsWith("{")) return "";
        ObjectNode a = (ObjectNode) json.readTree(c), b = (ObjectNode) json.readTree(v);
        TreeSet<String> names = new TreeSet<>();
        for (Iterator<String> i = a.fieldNames(); i.hasNext(); ) names.add(i.next());
        for (Iterator<String> i = b.fieldNames(); i.hasNext(); ) names.add(i.next());
        names.remove("status");
        names.remove("reasons");
        List<String> d = new ArrayList<>();
        for (String n : names) if (!String.valueOf(a.get(n)).equals(String.valueOf(b.get(n)))) d.add(n);
        return d.isEmpty() ? "" : "\tother members: " + String.join(",", d);
    }

    static List<String> touched(String patch) {
        Matcher m = Pattern.compile("(?m)^diff --git a/(\\S+) b/\\S+$").matcher(patch);
        List<String> files = new ArrayList<>();
        while (m.find()) files.add(m.group(1));
        return files;
    }

    /** Copies {@code copy} (paths under root) into dir/src, applies the patch (none for the control), compiles {@code compile} into dir/cls. */
    static Path plant(Path root, List<Path> jars, Path dir, String id, Path patch, List<String> copy, List<String> compile) throws IOException, InterruptedException {
        Path src = dir.resolve("src"), cls = dir.resolve("cls");
        if (copy.isEmpty()) {
            fail(id + ": the patch names no file");
            return null;
        }
        for (String f : copy) {
            Path to = src.resolve(f);
            Files.createDirectories(to.getParent());
            Files.copy(root.resolve(f), to, StandardCopyOption.REPLACE_EXISTING);
        }
        if (patch != null) {
            ProcessBuilder pb = new ProcessBuilder("git", "-C", src.toString(), "apply", "-p1", patch.toString()).redirectErrorStream(true);
            pb.environment().put("GIT_CEILING_DIRECTORIES", dir.toString());
            Process p = pb.start();
            String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            if (p.waitFor() != 0) {
                fail(id + ": the patch does not apply: " + out.strip().lines().findFirst().orElse("?"));
                return null;
            }
        }
        Files.createDirectories(cls);
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        List<String> opts = new ArrayList<>(List.of("-nowarn", "-proc:none", "-d", cls.toString(), "-cp",
                String.join(File.pathSeparator, jars.stream().map(Path::toString).toList())));
        for (String f : compile) opts.add(src.resolve(f).toString());
        java.io.StringWriter err = new java.io.StringWriter();
        int rc = javac.run(null, null, new java.io.PrintStream(new java.io.OutputStream() {
            @Override public void write(int b) { err.write(b); }
        }, true), opts.toArray(String[]::new));
        if (rc != 0) {
            fail(id + ": the patched sources do not compile: " + err.toString().strip().lines().limit(3).toList());
            return null;
        }
        return cls;
    }
}
