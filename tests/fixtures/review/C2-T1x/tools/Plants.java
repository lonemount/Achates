import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.PrintStream;
import java.io.StringWriter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.TreeMap;
import javax.tools.ToolProvider;

/**
 * Review driver for C2-T1x: runs frontend/own's GoldenDocumentsTest over a directory of IR documents on the install's
 * checker (the control) and on planted versions of it, one class loader each, in one JVM. A plant is one wrong verdict
 * of the checker (docs/ownership.md, section 7, "Mutual-block bound", and section 8, "Callees"),
 * made by one replaced text in one file of the checker; the test must fail on it.
 * (The design is review/C2-T1zc's driver; the test class, the documents' directory and the output differ.)
 *
 * Plants <own main sources> <test classes> <class path> <plants.tsv> <scratch> <documents>
 * plants.tsv: name, file under the sources, the text to find (exactly once), its replacement, what it breaks.
 */
public final class Plants {
    private static final String TEST = "achates.own.GoldenDocumentsTest";

    public static void main(String[] args) throws Exception {
        Path sources = Path.of(args[0]), tests = Path.of(args[1]), scratch = Path.of(args[4]);
        String classPath = args[2];
        System.setProperty("achates.golden.ir", Path.of(args[5]).toAbsolutePath().toString());
        int fails = 0, passes = 0;
        var said = new StringBuilder();
        TreeMap<String, String> control = run(List.of(tests), classPath, said);
        long bad = control.values().stream().filter(v -> !v.isEmpty()).count();
        String counts = said.toString().lines().filter(l -> l.startsWith("goldens: ")).findFirst().orElse("(the test printed no count)");
        if (control.isEmpty() || bad > 0) {
            System.out.println("FAIL control: " + control.size() + " tests, " + bad + " failing on the install's checker: " + first(control));
            fails++;
        } else {
            System.out.println("PASS control: GoldenDocumentsTest passes on the install's checker; " + counts);
            passes++;
        }
        for (String line : Files.readAllLines(Path.of(args[3]), StandardCharsets.UTF_8)) {
            if (line.isBlank() || line.startsWith("#")) continue;
            String[] f = line.split("\t");
            if (f.length != 5) throw new IllegalArgumentException("plants.tsv: five fields a line: " + line);
            String name = f[0], what = f[4];
            Path file = sources.resolve(f[1]);
            String text = Files.readString(file);
            int at = text.indexOf(f[2]);
            if (at < 0 || text.indexOf(f[2], at + 1) >= 0) {
                System.out.println("FAIL plant " + name + ": its text is not exactly once in " + f[1] + " (the plant no longer applies: read the checker and write it again)");
                fails++;
                continue;
            }
            Path src = scratch.resolve(name).resolve("src").resolve(f[1]), out = scratch.resolve(name).resolve("classes");
            Files.createDirectories(src.getParent());
            Files.createDirectories(out);
            Files.writeString(src, text.substring(0, at) + f[3] + text.substring(at + f[2].length()));
            var err = new StringWriter();
            int rc = ToolProvider.getSystemJavaCompiler().getTask(err, null, null,
                    List.of("-nowarn", "-proc:none", "-cp", classPath, "-d", out.toString()), null,
                    ToolProvider.getSystemJavaCompiler().getStandardFileManager(null, null, null).getJavaFileObjects(src)).call() ? 0 : 1;
            if (rc != 0) {
                System.out.println("FAIL plant " + name + ": does not compile: " + err.toString().lines().findFirst().orElse(""));
                fails++;
                continue;
            }
            TreeMap<String, String> result = run(List.of(out, tests), classPath, new StringBuilder());
            String killer = first(result);
            if (killer.isEmpty()) {
                System.out.println("FAIL plant " + name + ": GoldenDocumentsTest passes with " + what);
                fails++;
            } else {
                System.out.println("PASS plant " + name + " (" + what + "): " + killer);
                passes++;
            }
        }
        System.out.println("plants: " + passes + " PASS, " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The first failure, cut to one short line; "" when every test passed. */
    private static String first(TreeMap<String, String> result) {
        for (var e : result.entrySet()) {
            if (e.getValue().isEmpty()) continue;
            String why = e.getValue().replaceAll("\\s+", " ").replaceAll("\\(I{9,}\\)", "(I…)");
            return "fails with " + (why.length() > 230 ? why.substring(0, 230) + "…" : why);
        }
        return "";
    }

    /** The jars that no plant replaces (every jar of the class path but the checker's own), loaded once for all the runs. */
    private static URLClassLoader shared;

    /**
     * Each @Test method's name to "" (passed) or its failure, with the given directories before the class path. The checker's jar is
     * loaded again for each run, after the directories, so a plant's classes stand in the place of the jar's; the other jars are shared.
     */
    private static TreeMap<String, String> run(List<Path> first, String classPath, StringBuilder said) throws Exception {
        var urls = new ArrayList<URL>();
        var others = new ArrayList<URL>();
        for (Path p : first) urls.add(p.toUri().toURL());
        for (String p : classPath.split(":")) {
            if (p.isEmpty()) continue;
            (Path.of(p).getFileName().toString().startsWith("own-") ? urls : others).add(Path.of(p).toUri().toURL());
        }
        if (shared == null) shared = new URLClassLoader(others.toArray(URL[]::new), ClassLoader.getPlatformClassLoader());
        var result = new TreeMap<String, String>();
        Thread thread = Thread.currentThread();
        ClassLoader before = thread.getContextClassLoader();
        PrintStream stdout = System.out;
        var captured = new ByteArrayOutputStream();
        try (var loader = new URLClassLoader(urls.toArray(URL[]::new), shared)) {
            thread.setContextClassLoader(loader);
            System.setOut(new PrintStream(captured, true, StandardCharsets.UTF_8));
            Class<?> test = loader.loadClass(TEST);
            var constructor = test.getDeclaredConstructor();
            constructor.setAccessible(true);
            Method[] methods = test.getDeclaredMethods();
            Arrays.sort(methods, java.util.Comparator.comparing(Method::getName));
            for (Method m : methods) {
                boolean isTest = Arrays.stream(m.getAnnotations()).anyMatch(a -> a.annotationType().getName().equals("org.junit.jupiter.api.Test"));
                if (!isTest) continue;
                m.setAccessible(true);
                try {
                    m.invoke(constructor.newInstance());
                    result.put(m.getName(), "");
                } catch (InvocationTargetException e) {
                    result.put(m.getName(), String.valueOf(e.getCause()));
                }
            }
        } catch (IOException | ReflectiveOperationException e) {
            throw new IllegalStateException("cannot run " + TEST, e);
        } finally {
            System.setOut(stdout);
            thread.setContextClassLoader(before);
        }
        said.append(captured.toString(StandardCharsets.UTF_8));
        return result;
    }
}
