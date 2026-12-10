package review6d;

import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;

/**
 * A child JVM of tools/Probe6d.java, a planted jar on its class path: calls one public static method through a method handle (not
 * Method.invoke, which reads an exception whose stack trace kotlin's sanitizeStackTrace has cut as its own argument error) and
 * prints "returned <value>" or "threw <throwable>". Usage: Run <class> <name> <descriptor> <argument>... (null: a null reference).
 */
public final class Run {
    private Run() {}
    public static void main(String[] a) throws Exception {
        ClassLoader loader = ClassLoader.getSystemClassLoader();
        MethodType t = MethodType.fromMethodDescriptorString(a[2], loader);
        Object[] v = new Object[t.parameterCount()];
        for (int i = 0; i < v.length; i++) {
            String s = a[3 + i];
            Class<?> p = t.parameterType(i);
            v[i] = s.equals("null") ? null : p == int.class ? Integer.parseInt(s) : p == long.class ? Long.parseLong(s) : s;
        }
        try {
            Object r = MethodHandles.publicLookup().findStatic(Class.forName(a[0], false, loader), a[1], t).invokeWithArguments(v);
            System.out.println("returned " + r);
        } catch (Throwable e) {
            System.out.println("threw " + e);
        }
    }
}
