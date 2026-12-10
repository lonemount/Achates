import java.lang.reflect.Method;

/** Runs narrow.ZZ.call and narrow.ZI.call on non-0/1 ints, 20,000 times each so the JIT compiles them, and prints one line per class. */
public class Oracle {
    public static void main(String[] a) throws Exception {
        for (String cls : new String[]{"narrow.ZZ", "narrow.ZI"}) {
            Class<?> c = Class.forName(cls);
            Method call = c.getMethod("call", int.class, int.class), id = null;
            for (Method m : c.getDeclaredMethods()) if (m.getName().equals("id")) id = m;
            StringBuilder sb = new StringBuilder(cls + " id(" + (id.getParameterTypes()[0] == boolean.class ? "Z" : "I") + ")" + (id.getReturnType() == boolean.class ? "Z" : "I") + ":");
            for (int v : new int[]{0, 1, 2, 3, -1, 256, Integer.MIN_VALUE}) {
                int r = (Integer) call.invoke(null, v, 0);
                for (int i = 0; i < 20000; i++) {
                    int r2 = (Integer) call.invoke(null, v, 0);
                    if (r2 != r) throw new AssertionError(cls + ": the result for " + v + " changed from " + r + " to " + r2 + " at call " + i);
                }
                sb.append(' ').append(v).append("->").append(r);
            }
            System.out.println(sb);
        }
    }
}
