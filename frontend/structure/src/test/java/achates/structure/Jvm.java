package achates.structure;

import achates.ir.Ir;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.Type;

/** Runs a compiled static method on the JVM, over the same arguments as the interpreters, for the outcome to compare. */
final class Jvm {
    private Jvm() {}

    /** Edge values (the operands of D1's grids) for each type; {@code Z} is both booleans. */
    static final int[] INTS = {
        0, 1, -1, 2, -2, 3, 5, 7, 8, 9, 10, 31, 32, 33, 63, 64, 65, 100, 127, 128, 255, 256, 1000, 32767, 32768, 65535, 65536,
        Integer.MAX_VALUE - 1, Integer.MAX_VALUE, Integer.MIN_VALUE + 1, Integer.MIN_VALUE, 0x55555555, 0xAAAAAAAA
    };
    static final long[] LONGS = {
        0L, 1L, -1L, 2L, -2L, 31L, 32L, 33L, 63L, 64L, 255L, 0x7fffffffL, 0x80000000L, 0xffffffffL, 0x100000000L, -0x100000000L,
        Long.MAX_VALUE, Long.MIN_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE
    };

    /** Loads the classes into a loader of their own and returns the static method of the id. */
    static Method method(Map<String, byte[]> classes, String id) {
        String className = id.substring(0, id.indexOf('#'));
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String descriptor = id.substring(id.indexOf('('));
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
            Class<?> c = loader.loadClass(className);
            Type[] args = Type.getArgumentTypes(descriptor);
            Class<?>[] types = new Class<?>[args.length];
            for (int i = 0; i < args.length; i++) {
                types[i] = switch (args[i].getSort()) {
                    case Type.INT -> int.class;
                    case Type.LONG -> long.class;
                    case Type.BOOLEAN -> boolean.class;
                    default -> throw new IllegalArgumentException("only int, long, boolean parameters: " + id);
                };
            }
            Method m = c.getDeclaredMethod(name, types);
            m.setAccessible(true);
            return m;
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException(e);
        }
    }

    static Interp.Outcome invoke(Method m, Object... args) {
        try {
            return Interp.Outcome.returns(m.invoke(null, args));
        } catch (InvocationTargetException e) {
            return Interp.Outcome.throwsClass(e.getCause().getClass().getName());
        } catch (IllegalAccessException e) {
            throw new IllegalStateException(e);
        }
    }

    /** All tuples of edge values for the parameter types, or {@code cap} seeded random ones when the product is larger. */
    static List<Object[]> inputs(List<Ir.Param> params, int cap, long seed) {
        return inputs(params, cap, seed, Map.of());
    }

    /**
     * {@link #inputs(List, int, long)} with bounds (docs/fixture-format.md 9.2): {@code bounds} maps a parameter's index to
     * {@code {lo, hi}}; the edge values outside the range are left out, and {@code lo}, {@code hi} and their neighbours are in.
     */
    static List<Object[]> inputs(List<Ir.Param> params, int cap, long seed, Map<Integer, long[]> bounds) {
        List<List<Object>> domains = new ArrayList<>();
        long product = 1;
        for (int i = 0; i < params.size(); i++) {
            Ir.Param p = params.get(i);
            long[] range = bounds.get(i);
            java.util.Set<Long> values = new java.util.LinkedHashSet<>();
            switch (p.type().descriptor()) {
                case "I" -> {
                    for (int v : INTS) {
                        values.add((long) v);
                    }
                }
                case "J" -> {
                    for (long v : LONGS) {
                        values.add(v);
                    }
                }
                case "Z" -> {
                    values.add(0L);
                    values.add(1L);
                }
                default -> throw new IllegalStateException("a type of M3 (" + p.type().descriptor() + ") reaches a test written for M1 and M2");
            }
            if (range != null) {
                values.removeIf(v -> v < range[0] || v > range[1]);
                for (long v : new long[] {range[0], range[1], range[0] + 1, range[1] - 1}) {
                    if (v >= range[0] && v <= range[1]) {
                        values.add(v);
                    }
                }
            }
            List<Object> d = new ArrayList<>();
            for (long v : values) {
                d.add(switch (p.type().descriptor()) {
                    case "I" -> (Object) (int) v;
                    case "J" -> (Object) v;
                    case "Z" -> (Object) (v != 0);
                    default -> throw new IllegalStateException("a type of M3 (" + p.type().descriptor() + ") reaches a test written for M1 and M2");
                });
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
}
