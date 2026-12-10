// Reviewer tool for M6-G5 (not product code; no fixture marker). Runs static methods of assembled class files on the pinned JVM, in a
// fresh loader whose parent is the platform loader, so the classes of the listing (and the Kotlin standard library, for the
// Intrinsics calls) come from the given class path and nothing else: the JVM's own verdict on each call form, independent of the tool.
// Usage: java -cp <this> Jvm6g <calls file> <class path element>...
// The calls file has one call per line, `<binary class>#<name>(<descriptor>) <arg>...`; an argument is a decimal int, a decimal long
// with the suffix L, `[I<n>` (a new int[n] holding 1..n) or `null`. Each line prints `<call> -> returned <value>` or
// `<call> -> threw <class of the exception>`; a result array is printed as its elements.
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public final class Jvm6g {
    public static void main(String[] args) throws Exception {
        List<URL> urls = new ArrayList<>();
        for (int i = 1; i < args.length; i++) urls.add(Path.of(args[i]).toUri().toURL());
        try (URLClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
            for (String line : Files.readAllLines(Path.of(args[0]))) {
                if (line.isBlank() || line.startsWith("#")) continue;
                System.out.println(line + " -> " + run(loader, line.trim().split(" ")));
            }
        }
    }

    static String run(ClassLoader loader, String[] f) {
        String id = f[0];
        String cls = id.substring(0, id.indexOf('#')), name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String desc = id.substring(id.indexOf('('));
        try {
            Class<?> c = Class.forName(cls, false, loader);
            Method target = null;
            for (Method m : c.getDeclaredMethods()) {
                if (m.getName().equals(name) && descriptor(m).equals(desc)) target = m;
            }
            if (target == null) return "no such method";
            Object[] values = new Object[f.length - 1];
            for (int i = 1; i < f.length; i++) values[i - 1] = value(f[i]);
            Object r = target.invoke(null, values);
            return "returned " + (r instanceof int[] a ? Arrays.toString(a) : String.valueOf(r))
                + (values.length > 0 && values[0] instanceof int[] a0 ? " first=" + Arrays.toString(a0) : "");
        } catch (InvocationTargetException e) {
            return "threw " + e.getCause().getClass().getName();
        } catch (Throwable e) {
            return "threw " + e.getClass().getName();
        }
    }

    static Object value(String s) {
        if (s.equals("null")) return null;
        if (s.startsWith("[I")) {
            int[] a = new int[Integer.parseInt(s.substring(2))];
            for (int i = 0; i < a.length; i++) a[i] = i + 1;
            return a;
        }
        if (s.endsWith("L")) return Long.parseLong(s.substring(0, s.length() - 1));
        return Integer.parseInt(s);
    }

    static String descriptor(Method m) {
        StringBuilder b = new StringBuilder("(");
        for (Class<?> p : m.getParameterTypes()) b.append(p.descriptorString());
        return b.append(')').append(m.getReturnType().descriptorString()).toString();
    }
}
