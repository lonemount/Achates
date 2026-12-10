import java.io.File;
import java.lang.reflect.Constructor;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.Arrays;

/**
 * The pinned JVM on Gen's class files. Usage: {@code java -Xverify:all -cp . Witness <dir of rv/> <dir of p/>}. Prints one line per
 * class it links (so verifies) and the values the early stores give, which a model of the delegated constructor that starts from the
 * default object would not.
 */
public final class Witness {
    public static void main(String[] a) throws Exception {
        try (URLClassLoader rv = new URLClassLoader(new URL[]{new File(a[0]).toURI().toURL(), new File(a[1]).toURI().toURL()}, null)) {
            String[] names = new File(a[0], "rv").list();
            Arrays.sort(names);
            for (String f : names) {
                String n = "rv." + f.substring(0, f.length() - ".class".length());
                Class.forName(n, true, rv);
                System.out.println("verified " + n);
            }
            for (String n : new String[]{"p.Self", "p.Chain", "p.Outer", "p.Outer$In"}) {
                Class.forName(n, true, rv);
                System.out.println("verified " + n);
            }
            System.out.println("BoxUse.len(3) = " + rv.loadClass("rv.BoxUse").getMethod("len", int.class).invoke(null, 3));
            Object j = make(rv, "rv.Jsr49", int[].class, new int[4]);
            System.out.println("Jsr49(new int[4]).a.length = " + ((int[]) field(j, "a")).length);
            Object p = make(rv, "rv.Pair", int[].class, new int[]{7});
            System.out.println("Pair(x).a == Pair(x).b: " + (field(p, "a") == field(p, "b")));
            for (String n : new String[]{"rv.A52", "rv.A49"}) {
                System.out.println(n + "(new int[2]).a.length = " + ((int[]) field(make(rv, n, int[].class, new int[2]), "a")).length);
            }
            Class<?> b = rv.loadClass("rv.B52");
            Object b0 = make(rv, "rv.B52", b, null);
            System.out.println("B52(b).r == b: " + (field(make(rv, "rv.B52", b, b0), "r") == b0));
            Class<?> s = rv.loadClass("p.Self");
            var len = s.getDeclaredMethod("len", int.class);
            len.setAccessible(true);
            System.out.println("Self.len(5) = " + len.invoke(null, 5));
        }
    }

    private static Object make(ClassLoader l, String n, Class<?> t, Object arg) throws Exception {
        Constructor<?> c = l.loadClass(n).getDeclaredConstructor(t);
        c.setAccessible(true);
        return c.newInstance(arg);
    }

    private static Object field(Object o, String f) throws Exception {
        var x = o.getClass().getDeclaredField(f);
        x.setAccessible(true);
        return x.get(o);
    }
}
