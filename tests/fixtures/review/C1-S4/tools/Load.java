// REVIEW C1-S4 (reviewer; not product code). docs/ir-spec.md L38.4 read on the JVM alone: each scenario defines only the named classes, from
// their bytes under the given directory, in one fresh loader whose parent is the platform loader (what D4 does for one D, or what a loader
// kept across two classes would hold), initializes each and reads its static final T. Prints one line per class: `<name>: ok T=[..]`
// or `<name>: <exception>: <message> <- <root cause>`. No product code is loaded.
//   java Load <dir> <scenario>...     a scenario is `spec.A` or `spec.A+spec.B` (the classes defined together, in that order)
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

public class Load {
    public static void main(String[] a) throws Exception {
        Path dir = Paths.get(a[0]);
        for (int s = 1; s < a.length; s++) {
            Map<String, byte[]> bytes = new LinkedHashMap<>();
            for (String n : a[s].split("\\+")) bytes.put(n, Files.readAllBytes(dir.resolve(n.replace('.', '/') + ".class")));
            ClassLoader l = new ClassLoader(ClassLoader.getPlatformClassLoader()) {
                @Override protected Class<?> findClass(String n) throws ClassNotFoundException {
                    byte[] b = bytes.get(n);
                    if (b == null) throw new ClassNotFoundException(n);
                    return defineClass(n, b, 0, b.length);
                }
            };
            System.out.println("== " + a[s]);
            for (String n : bytes.keySet()) {
                try {
                    Class<?> c = Class.forName(n, true, l);
                    Field f = c.getDeclaredField("T");
                    f.setAccessible(true);
                    System.out.println(n + ": ok T=" + Arrays.toString((int[]) f.get(null)));
                } catch (Throwable t) {
                    Throwable r = t;
                    while (r.getCause() != null) r = r.getCause();
                    System.out.println(n + ": " + t.getClass().getName() + ": " + t.getMessage() + (r != t ? " <- " + r : ""));
                }
            }
        }
    }
}
