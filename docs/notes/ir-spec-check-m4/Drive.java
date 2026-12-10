import java.lang.reflect.*;
import java.util.*;

/** M4-T1a scratch: runs the five example classes on the JVM and prints what interp.py prints for the IR. */
public class Drive {
    static String show(Object o) throws Exception {
        if (o == null) return "null";
        if (o instanceof Integer || o instanceof Long || o instanceof Boolean) return String.valueOf(o instanceof Boolean ? ((Boolean) o ? 1 : 0) : o);
        if (o.getClass().isArray()) {
            StringBuilder sb = new StringBuilder("[");
            for (int i = 0; i < Array.getLength(o); i++) sb.append(i > 0 ? "," : "").append(show(Array.get(o, i)));
            return sb.append("]").toString();
        }
        if (o.getClass().getName().startsWith("p.")) {
            StringBuilder sb = new StringBuilder("{");
            Field[] fs = o.getClass().getDeclaredFields();
            boolean first = true;
            for (Field f : fs) {
                if (Modifier.isStatic(f.getModifiers())) continue;
                f.setAccessible(true);
                Object v = f.get(o);
                int w = 0;
                if (v instanceof Boolean) v = ((Boolean) v) ? 1 : 0;
                if (v instanceof Byte) v = (int) (Byte) v;
                if (v instanceof Short) v = (int) (Short) v;
                if (v instanceof Character) v = (int) (Character) v;
                if (v != null && v.getClass().isArray()) v = "len" + Array.getLength(v);
                sb.append(first ? "" : ",").append(f.getName()).append("=").append(v);
                first = false;
            }
            return sb.append("}").toString();
        }
        return String.valueOf(o);
    }

    static void run(String tag, Callable c) {
        String r;
        try { r = show(c.call()); }
        catch (InvocationTargetException e) { r = "throws " + e.getCause().getClass().getName(); }
        catch (Exception e) { r = "driver error " + e; }
        System.out.println(tag + ": " + r);
    }
    interface Callable { Object call() throws Exception; }

    static Method m(Class<?> c, String name) {
        for (Method x : c.getDeclaredMethods()) if (x.getName().equals(name)) { x.setAccessible(true); return x; }
        throw new RuntimeException("no method " + name);
    }

    public static void main(String[] a) throws Exception {
        String which = a[0];
        Class<?> A = Class.forName("p.A");
        int[] vs = {0, 1, -1, 127, 128, 255, 300, -129, 65536, Integer.MAX_VALUE, Integer.MIN_VALUE};
        switch (which) {
            case "objects" -> {
                Constructor<?> c2 = A.getDeclaredConstructor(int.class, int.class);
                Constructor<?> c1 = A.getDeclaredConstructor(int.class);
                int[][] pairs = {{5, 3}, {5, 0}, {-7, 2}, {1, -1}};
                for (int[] p : pairs) run("new A(" + p[0] + "," + p[1] + ")", () -> c2.newInstance(p[0], p[1]));
                for (int v : new int[]{0, 9, -2}) run("new A(" + v + ")", () -> c1.newInstance(v));
                for (int v : vs) {
                    run("set(" + v + ")", () -> { Object o = c2.newInstance(1, 1); m(A, "set").invoke(o, v); return o; });
                    run("use(" + v + ")", () -> m(A, "use").invoke(c2.newInstance(3, 1), v));
                    run("make(" + v + ")", () -> m(A, "make").invoke(null, v));
                }
                run("get()", () -> m(A, "get").invoke(c2.newInstance(42, 1)));
                run("first() of n=2", () -> m(A, "first").invoke(c2.newInstance(1, 2)));
                run("first() of n=0", () -> m(A, "first").invoke(c2.newInstance(1, 0)));
            }
            case "dispatch" -> {
                Class<?> SQ = Class.forName("p.A$Sq");
                Constructor<?> c = SQ.getDeclaredConstructor(int.class);
                for (int v : vs) {
                    run("viaIface(" + v + ")", () -> m(A, "viaIface").invoke(null, v));
                    run("viaClass(new Sq(" + v + "))", () -> m(A, "viaClass").invoke(null, c.newInstance(v)));
                    run("cast(new Sq(" + v + "))", () -> m(A, "cast").invoke(null, c.newInstance(v)));
                }
                run("viaClass(null)", () -> m(A, "viaClass").invoke(null, new Object[]{null}));
                run("cast(null)", () -> m(A, "cast").invoke(null, new Object[]{null}));
            }
            case "throw" -> {
                for (int v : vs) for (String n : new String[]{"check", "app", "bare"}) run(n + "(" + v + ")", () -> m(A, n).invoke(null, v));
            }
            case "args" -> {
                for (int v : vs) {
                    run("useFlag(" + v + ")", () -> m(A, "useFlag").invoke(null, v));
                    run("useByte(" + v + ")", () -> m(A, "useByte").invoke(null, v));
                    run("viaArrays(" + (v % 5) + ")", () -> m(A, "viaArrays").invoke(null, v % 5));
                    run("mk(" + (v % 5) + ")", () -> m(A, "mk").invoke(null, v % 5));
                }
                for (boolean b : new boolean[]{false, true}) run("flag(" + b + ")", () -> m(A, "flag").invoke(null, b));
                for (byte b : new byte[]{0, 1, -1, 127, -128}) run("small(" + b + ")", () -> m(A, "small").invoke(null, b));
                run("fill", () -> { int[] x = new int[3]; m(A, "fill").invoke(null, x, 7); return x; });
                run("fill0", () -> { int[] x = new int[0]; m(A, "fill").invoke(null, x, 7); return x; });
            }
        }
    }
}
