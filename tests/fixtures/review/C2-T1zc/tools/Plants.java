import java.io.IOException;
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
 * Review driver for C2-T1zc: runs frontend/own's FixpointBlockTest on the install's checker (the control) and on
 * planted versions of it, one class loader each, in one JVM. A plant is one sentence of docs/ownership.md,
 * section 7, "Mutual-block bound", broken in one file of the checker; the test class must fail on it.
 *
 * Plants <own main sources> <test classes> <class path> <plants.tsv> <scratch>
 * plants.tsv: name, file under the sources, the text to find (exactly once), its replacement, what it breaks.
 */
public final class Plants {
    private static final String TEST = "achates.own.FixpointBlockTest";

    public static void main(String[] args) throws Exception {
        Path sources = Path.of(args[0]), tests = Path.of(args[1]), scratch = Path.of(args[4]);
        String classPath = args[2];
        int fails = 0, passes = 0;
        TreeMap<String, String> control = run(List.of(tests), classPath);
        long bad = control.values().stream().filter(v -> !v.isEmpty()).count();
        if (control.size() < 9 || bad > 0) {
            System.out.println("FAIL control: " + control.size() + " tests, " + bad + " failing on the install's checker: " + failing(control));
            fails++;
        } else {
            System.out.println("PASS control: " + control.size() + " tests of FixpointBlockTest pass on the install's checker");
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
            TreeMap<String, String> result = run(List.of(out, tests), classPath);
            String killers = failing(result);
            if (killers.isEmpty()) {
                System.out.println("FAIL plant " + name + ": every test of FixpointBlockTest passes with " + what);
                fails++;
            } else {
                System.out.println("PASS plant " + name + " (" + what + "): fails " + killers);
                passes++;
            }
        }
        System.out.println("plants: " + passes + " PASS, " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    private static String failing(TreeMap<String, String> result) {
        var names = new ArrayList<String>();
        result.forEach((k, v) -> { if (!v.isEmpty()) names.add(k); });
        return String.join(", ", names);
    }

    /** Each @Test method's name to "" (passed) or its failure, with the given directories before the class path. */
    private static TreeMap<String, String> run(List<Path> first, String classPath) throws Exception {
        var urls = new ArrayList<URL>();
        for (Path p : first) urls.add(p.toUri().toURL());
        for (String p : classPath.split(":")) if (!p.isEmpty()) urls.add(Path.of(p).toUri().toURL());
        var result = new TreeMap<String, String>();
        Thread thread = Thread.currentThread();
        ClassLoader before = thread.getContextClassLoader();
        try (var loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
            thread.setContextClassLoader(loader);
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
            thread.setContextClassLoader(before);
        }
        return result;
    }
}
