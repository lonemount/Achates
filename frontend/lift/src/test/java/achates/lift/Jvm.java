package achates.lift;

import achates.ir.Ir;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.Type;

/** Runs a lifted method on the JVM and in the interpreter, over the same arguments, and compares the outcomes. */
final class Jvm {
    private Jvm() {}

    /** Edge values (the operands of D1's grids) for each type; {@code Z} is both booleans. */
    static final int[] INTS = {
        0, 1, -1, 2, -2, 3, 7, 31, 32, 33, 63, 64, 65, 127, 128, 255, 256, 32767, 32768, 65535, 65536, 0x40000000,
        Integer.MAX_VALUE - 1, Integer.MAX_VALUE, Integer.MIN_VALUE + 1, Integer.MIN_VALUE, 0x55555555, 0xAAAAAAAA
    };
    static final long[] LONGS = {
        0L, 1L, -1L, 2L, -2L, 31L, 32L, 33L, 63L, 64L, 65L, 255L, 256L, 0x7fffffffL, 0x80000000L, 0xffffffffL,
        0x100000000L, 0x100000001L, -0x100000000L, Long.MAX_VALUE - 1, Long.MAX_VALUE, Long.MIN_VALUE + 1, Long.MIN_VALUE,
        Integer.MIN_VALUE, Integer.MAX_VALUE, 0x5555555555555555L, 0xAAAAAAAAAAAAAAAAL
    };

    /** Loads the classes into a loader of their own and returns the static method of the id. */
    static Method method(Map<String, byte[]> classes, String id) {
        MethodIds.Parsed p = MethodIds.parse(id).orElseThrow();
        ClassLoader loader = new ClassLoader(Jvm.class.getClassLoader()) {
            @Override
            protected Class<?> findClass(String name) throws ClassNotFoundException {
                byte[] b = classes.get(name);
                if (b == null) {
                    throw new ClassNotFoundException(name);
                }
                return defineClass(name, b, 0, b.length);
            }
        };
        try {
            Class<?> c = loader.loadClass(p.className());
            Type[] args = Type.getArgumentTypes(p.descriptor());
            Class<?>[] types = new Class<?>[args.length];
            for (int i = 0; i < args.length; i++) {
                types[i] = switch (args[i].getSort()) {
                    case Type.INT -> int.class;
                    case Type.LONG -> long.class;
                    case Type.BOOLEAN -> boolean.class;
                    default -> throw new IllegalArgumentException("only int, long, boolean parameters: " + id);
                };
            }
            Method m = c.getDeclaredMethod(p.name(), types);
            m.setAccessible(true);
            return m;
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException(e);
        }
    }

    static IrInterp.Outcome invoke(Method m, Object... args) {
        try {
            return IrInterp.Outcome.returns(m.invoke(null, args));
        } catch (InvocationTargetException e) {
            return IrInterp.Outcome.throwsClass(e.getCause().getClass().getName());
        } catch (IllegalAccessException e) {
            throw new IllegalStateException(e);
        }
    }

    /** All tuples of edge values for the parameter types, or {@code cap} seeded random ones when the product is larger. */
    static List<Object[]> inputs(List<Ir.Param> params, int cap, long seed) {
        List<List<Object>> domains = new ArrayList<>();
        long product = 1;
        for (Ir.Param p : params) {
            List<Object> d = new ArrayList<>();
            switch (p.type().descriptor()) {
                case "I" -> {
                    for (int v : INTS) {
                        d.add(v);
                    }
                }
                case "J" -> {
                    for (long v : LONGS) {
                        d.add(v);
                    }
                }
                case "Z" -> {
                    d.add(false);
                    d.add(true);
                }
                default -> throw new IllegalStateException("a type of M3 (" + p.type().descriptor() + ") reaches a test written for M1 and M2");
            }
            domains.add(d);
            product *= d.size();
        }
        List<Object[]> out = new ArrayList<>();
        if (product <= cap) {
            tuples(domains, 0, new Object[domains.size()], out);
        } else {
            long s = seed;
            for (int n = 0; n < cap; n++) {
                Object[] t = new Object[domains.size()];
                for (int i = 0; i < t.length; i++) {
                    s = mix(s);
                    t[i] = domains.get(i).get((int) Long.remainderUnsigned(s, domains.get(i).size()));
                }
                out.add(t);
            }
        }
        return out;
    }

    private static void tuples(List<List<Object>> domains, int at, Object[] current, List<Object[]> out) {
        if (at == domains.size()) {
            out.add(current.clone());
            return;
        }
        for (Object v : domains.get(at)) {
            current[at] = v;
            tuples(domains, at + 1, current, out);
        }
    }

    /** SplitMix64's output function on a counter: deterministic and well spread. */
    private static long mix(long s) {
        long z = s + 0x9E3779B97F4A7C15L;
        z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
        z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
        return z ^ (z >>> 31);
    }

    /** Both the JVM and the lifted method throw ArithmeticException on these arguments. */
    static void assertArithmetic(Map<String, byte[]> classes, String id, Object... args) throws Exception {
        Ir.Method lifted = Lift.method(classes, id);
        IrInterp.Outcome want = invoke(method(classes, id), args);
        IrInterp.Outcome got = IrInterp.run((Ir.Lifted) lifted, args);
        IrInterp.Outcome arithmetic = IrInterp.Outcome.throwsClass("java.lang.ArithmeticException");
        if (!want.equals(arithmetic) || !got.equals(arithmetic)) {
            throw new AssertionError(id + " on " + java.util.Arrays.toString(args) + ": the JVM " + want + ", the IR " + got);
        }
    }

    /**
     * Lifts {@code id} and compares the lifted method with the JVM on the inputs; returns the number of runs. Fails with the
     * first input on which they differ, and when a statement of the document is deeper than 64 or the document is not valid.
     */
    static int agree(Map<String, byte[]> classes, String id, int cap) throws Exception {
        Ir.Document doc = Lift.document(classes, id);
        Ir.Method lifted = doc.methods().get(0);
        if (!(lifted instanceof Ir.Lifted m)) {
            throw new AssertionError(id + " was refused: " + lifted);
        }
        Method jvm = method(classes, id);
        int runs = 0;
        for (Object[] args : inputs(m.params(), cap, id.hashCode())) {
            IrInterp.Outcome want = invoke(jvm, args);
            IrInterp.Outcome got = IrInterp.run(m, args);
            if (!want.equals(got)) {
                throw new AssertionError(id + " on " + java.util.Arrays.toString(args) + ": the JVM " + want + ", the IR " + got);
            }
            runs++;
        }
        return runs;
    }
}
