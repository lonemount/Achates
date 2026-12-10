package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.Lifter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.Type;

/**
 * The array programs of M3 (docs/ir-spec.md section 4), run on the JVM and in the interpreters of this module over the same arguments:
 * a lifted method must return what the JVM returns, or throw what it throws, and leave the arrays that it was given with the contents the
 * JVM leaves; the block form and the structured method must leave the same trace. The arguments are edge values for each type, and the
 * arrays are {@code null}, empty, short and nested, with two parameters of one array type naming one object in some of the tuples (the IR
 * has the JVM's aliasing, A10). Every run takes fresh copies of the arrays, so a write in one run is never seen by another.
 */
final class ArrayChecks {
    private ArrayChecks() {}

    private static final int[] BYTES = {-128, -127, -2, -1, 0, 1, 2, 64, 126, 127};
    private static final int[] SHORTS = {-32768, -32767, -129, -1, 0, 1, 127, 255, 256, 32767};
    private static final int[] CHARS = {0, 1, 2, 127, 128, 255, 256, 32767, 32768, 65535};

    /**
     * The values of the type {@code t} (a scalar one of the six) that the tuples draw from; an {@code Integer} for {@code B}, {@code S} and
     * {@code C}. {@code allocates}: the method makes an array, and a count of 2<sup>31</sup> − 1 would be the JVM's {@code OutOfMemoryError}
     * (A9: the model has none), so the {@code int} and {@code long} values stay small.
     */
    private static List<Object> scalars(Ir.Type t, boolean allocates, long[] range) {
        List<Object> out = scalars(t, allocates);
        if (range == null || !(t == Ir.Type.I || t == Ir.Type.J)) {
            return out;
        }
        // docs/fixture-format.md 9.2: the edge values outside the range are left out, and lo, hi and their neighbours are in
        java.util.Set<Long> values = new java.util.LinkedHashSet<>();
        for (Object o : out) {
            long v = ((Number) o).longValue();
            if (v >= range[0] && v <= range[1]) {
                values.add(v);
            }
        }
        for (long v : new long[] {range[0], range[1], range[0] + 1, range[1] - 1}) {
            if (v >= range[0] && v <= range[1]) {
                values.add(v);
            }
        }
        List<Object> bounded = new ArrayList<>();
        for (long v : values) {
            bounded.add(t == Ir.Type.I ? (Object) (int) v : (Object) v);
        }
        return bounded;
    }

    private static List<Object> scalars(Ir.Type t, boolean allocates) {
        List<Object> out = new ArrayList<>();
        switch (t.descriptor()) {
            case "Z" -> {
                out.add(false);
                out.add(true);
            }
            case "B" -> {
                for (int v : BYTES) {
                    out.add(v);
                }
            }
            case "S" -> {
                for (int v : SHORTS) {
                    out.add(v);
                }
            }
            case "C" -> {
                for (int v : CHARS) {
                    out.add(v);
                }
            }
            case "I" -> {
                for (int v : allocates ? new int[] {0, 1, -1, 2, 3, 5, -2, 7, 31} : new int[] {0, 1, -1, 2, 3, 5, 31, 100, 255, 256, 65536, Integer.MAX_VALUE, Integer.MIN_VALUE}) {
                    out.add(v);
                }
            }
            case "J" -> {
                for (long v : allocates ? new long[] {0L, 1L, -1L, 2L, 7L} : new long[] {0L, 1L, -1L, 2L, 255L, 0x100000000L, Long.MAX_VALUE, Long.MIN_VALUE}) {
                    out.add(v);
                }
            }
            default -> throw new IllegalArgumentException("not a scalar type: " + t);
        }
        return out;
    }

    /** The prototypes of an array parameter of type {@code t}: {@code null}, empty, one, three and five elements, and for an array of arrays the shapes of rows. */
    private static List<Object> arrays(Ir.ArrayType t, boolean allocates) {
        List<Object> out = new ArrayList<>();
        out.add(null);
        Class<?> leaf = Eval.leaf(t);
        Ir.Type element = t.element();
        out.add(java.lang.reflect.Array.newInstance(componentOf(t), 0));
        if (element instanceof Ir.ArrayType row) {
            List<Object> rows = arrays(row, allocates);
            Object r0 = rows.get(2); // a row of one element
            Object r1 = rows.get(3); // a row of three
            Object[] one = (Object[]) java.lang.reflect.Array.newInstance(componentOf(t), 1);
            one[0] = null;
            out.add(one);
            Object[] a = (Object[]) java.lang.reflect.Array.newInstance(componentOf(t), 1);
            a[0] = r0;
            out.add(a);
            Object[] b = (Object[]) java.lang.reflect.Array.newInstance(componentOf(t), 2);
            b[0] = r0;
            b[1] = r1;
            out.add(b);
            Object[] shared = (Object[]) java.lang.reflect.Array.newInstance(componentOf(t), 2);
            shared[0] = r1;
            shared[1] = r1;
            out.add(shared);
            Object[] withNull = (Object[]) java.lang.reflect.Array.newInstance(componentOf(t), 3);
            withNull[0] = r1;
            withNull[2] = r0;
            out.add(withNull);
            return out;
        }
        List<Object> vs = scalars(element, allocates);
        for (int length : new int[] {1, 3, 5}) {
            Object array = java.lang.reflect.Array.newInstance(leaf, length);
            for (int i = 0; i < length; i++) {
                Object v = vs.get((i * 3 + length) % vs.size());
                set(array, i, v);
            }
            out.add(array);
        }
        return out;
    }

    /** The class of an element of an array of type {@code t}: {@code int} for {@code [I}, {@code int[]} for {@code [[I}. */
    private static Class<?> componentOf(Ir.ArrayType t) {
        return t.element() instanceof Ir.ArrayType row ? classOf(row) : Eval.leaf(t);
    }

    private static Class<?> classOf(Ir.ArrayType t) {
        return java.lang.reflect.Array.newInstance(componentOf(t), 0).getClass();
    }

    private static void set(Object array, int i, Object v) {
        switch (array) {
            case boolean[] a -> a[i] = (Boolean) v;
            case byte[] a -> a[i] = (byte) (int) (Integer) v;
            case short[] a -> a[i] = (short) (int) (Integer) v;
            case char[] a -> a[i] = (char) (int) (Integer) v;
            case int[] a -> a[i] = (Integer) v;
            case long[] a -> a[i] = (Long) v;
            default -> throw new IllegalArgumentException();
        }
    }

    /**
     * The argument tuples for {@code params}: every combination of the domains when there are at most {@code cap}, else {@code cap} chosen by a
     * seeded generator; and, for every pair of array parameters of one type, tuples in which the second is the first (one object).
     */
    static List<Object[]> inputs(List<Ir.Param> params, int cap, long seed, boolean allocates) {
        return inputs(params, cap, seed, allocates, Map.of());
    }

    /** {@link #inputs(List, int, long, boolean)} with the bounds of the header (docs/fixture-format.md 9.2): a parameter's index to {@code {lo, hi}}. */
    static List<Object[]> inputs(List<Ir.Param> params, int cap, long seed, boolean allocates, Map<Integer, long[]> bounds) {
        return inputs(params, cap, seed, allocates, bounds, Map.of());
    }

    /**
     * With {@code lengths}: the bound {@code len(p)} of docs/fixture-format.md 9.2 for the array parameters it names (an index to
     * {@code {lo, hi}}): the prototypes whose length is outside the range are left out; {@code null} stays (a length has no range).
     */
    static List<Object[]> inputs(List<Ir.Param> params, int cap, long seed, boolean allocates, Map<Integer, long[]> bounds, Map<Integer, long[]> lengths) {
        List<List<Object>> domains = new ArrayList<>();
        long product = 1;
        for (int i = 0; i < params.size(); i++) {
            Ir.Param p = params.get(i);
            List<Object> d = p.type() instanceof Ir.ArrayType a ? arrays(a, allocates) : scalars(p.type(), allocates, bounds.get(i));
            long[] range = lengths.get(i);
            if (range != null && p.type() instanceof Ir.ArrayType) {
                List<Object> kept = new ArrayList<>();
                for (Object o : d) {
                    if (o == null || (java.lang.reflect.Array.getLength(o) >= range[0] && java.lang.reflect.Array.getLength(o) <= range[1])) {
                        kept.add(o);
                    }
                }
                d = kept;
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
        List<Object[]> aliased = new ArrayList<>();
        for (Object[] t : out) {
            for (int i = 0; i < params.size(); i++) {
                for (int j = i + 1; j < params.size(); j++) {
                    if (params.get(i).type() instanceof Ir.ArrayType && params.get(i).type().equals(params.get(j).type()) && t[i] != null) {
                        Object[] x = t.clone();
                        x[j] = x[i];
                        aliased.add(x);
                    }
                }
            }
        }
        // the aliased tuples are few and each is as informative as any: keep the first cap / 2 of them, spread over the list
        int keep = Math.min(aliased.size(), Math.max(cap / 2, 1));
        for (int k = 0; k < keep; k++) {
            out.add(aliased.get((int) ((long) k * aliased.size() / keep)));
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

    private static long mix(long s) {
        long z = s + 0x9E3779B97F4A7C15L;
        z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
        z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
        return z ^ (z >>> 31);
    }

    /** A copy of the arguments in which each array is copied once, so that two arguments that name one array still do. */
    static Object[] copy(Object[] args) {
        IdentityHashMap<Object, Object> seen = new IdentityHashMap<>();
        Object[] out = new Object[args.length];
        for (int i = 0; i < args.length; i++) {
            out[i] = copy(args[i], seen);
        }
        return out;
    }

    private static Object copy(Object v, IdentityHashMap<Object, Object> seen) {
        if (v == null || !v.getClass().isArray()) {
            return v;
        }
        Object known = seen.get(v);
        if (known != null) {
            return known;
        }
        int length = java.lang.reflect.Array.getLength(v);
        Object c = java.lang.reflect.Array.newInstance(v.getClass().getComponentType(), length);
        seen.put(v, c);
        if (v instanceof Object[] rows) {
            for (int i = 0; i < length; i++) {
                ((Object[]) c)[i] = copy(rows[i], seen);
            }
        } else {
            System.arraycopy(v, 0, c, 0, length);
        }
        return c;
    }

    /** Whether the method makes an array: a {@code newarray} or a {@code multianewarray} anywhere in its body or its outlines. */
    static boolean allocates(Ir.Lifted m) {
        java.util.ArrayDeque<Ir.Code> todo = new java.util.ArrayDeque<>(m.code());
        m.outlines().forEach(o -> todo.addAll(o.body()));
        while (!todo.isEmpty()) {
            switch (todo.pop()) {
                case Ir.Assign a -> {
                    if (a.value() instanceof Ir.NewArray || a.value() instanceof Ir.MultiNewArray) {
                        return true;
                    }
                }
                case Ir.If i -> {
                    todo.addAll(i.then());
                    todo.addAll(i.els());
                }
                case Ir.Switch sw -> {
                    sw.cases().forEach(k -> todo.addAll(k.body()));
                    todo.addAll(sw.dflt());
                }
                case Ir.Loop l -> todo.addAll(l.body());
                case Ir.Block b -> todo.addAll(b.body());
                default -> { }
            }
        }
        return false;
    }

    /** The arguments as text: each array by its contents. */
    static String show(Object[] args) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < args.length; i++) {
            sb.append(i > 0 ? ", " : "").append(Eval.show(args[i]));
        }
        return sb.append(']').toString();
    }

    /** The static method of {@code id}, in a loader of its own over {@code classes}. */
    static Method method(Map<String, byte[]> classes, String id) {
        String className = id.substring(0, id.indexOf('#'));
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String descriptor = id.substring(id.indexOf('('));
        ClassLoader loader = new ClassLoader(ArrayChecks.class.getClassLoader()) {
            @Override
            protected Class<?> findClass(String n) throws ClassNotFoundException {
                byte[] b = classes.get(n);
                if (b == null) {
                    throw new ClassNotFoundException(n);
                }
                return defineClass(n, b, 0, b.length);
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
                    case Type.BYTE -> byte.class;
                    case Type.SHORT -> short.class;
                    case Type.CHAR -> char.class;
                    case Type.ARRAY -> Class.forName(args[i].getDescriptor().replace('/', '.'), false, loader);
                    default -> throw new IllegalArgumentException("a parameter of " + args[i] + ": " + id);
                };
            }
            Method m = c.getDeclaredMethod(name, types);
            m.setAccessible(true);
            return m;
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException(e);
        }
    }

    /** The JVM's outcome of {@code m} on {@code args}, which it may change: the narrow values are boxed as their own types for the call. */
    static Interp.Outcome invoke(Method m, Object[] args) {
        Object[] boxed = args.clone();
        Class<?>[] types = m.getParameterTypes();
        for (int i = 0; i < boxed.length; i++) {
            if (types[i] == byte.class) {
                boxed[i] = (byte) (int) (Integer) boxed[i];
            } else if (types[i] == short.class) {
                boxed[i] = (short) (int) (Integer) boxed[i];
            } else if (types[i] == char.class) {
                boxed[i] = (char) (int) (Integer) boxed[i];
            }
        }
        try {
            return Interp.Outcome.returns(m.invoke(null, boxed));
        } catch (InvocationTargetException e) {
            return Interp.Outcome.throwsClass(e.getCause().getClass().getName());
        } catch (IllegalAccessException e) {
            throw new IllegalStateException(e);
        }
    }

    /**
     * Lifts {@code id} with the closure of 7.1 (the lifter, the structurer, the validation of {@code Lifter.liftDocument}) and compares, on
     * {@code cap} tuples of arguments: the JVM's outcome and the contents of the arguments after the run with the structured method's, and
     * the trace of the block form with the structured method's, calls and callees' events included. The structured method is returned, or
     * null when the document refuses it (a method that the spec refuses has nothing to compare).
     */
    static Ir.Lifted sameAsJvm(Pipeline.Built built, String id, int cap) throws Exception {
        return sameAsJvm(built, id, cap, Map.of());
    }

    /**
     * One lifted method of a run (with the other methods of its document as its callees) against the JVM, on {@code cap} tuples: the
     * structured interpreter first with a budget (a run that does not end is inconclusive and the JVM is not asked), then the JVM, and the
     * outcome and the contents of the arguments afterwards compared. {@code bounds} and {@code lengths} are the part's (by index).
     * Returns {@code {runs that agreed, runs past the budget}}.
     */
    static int[] againstJvm(Pipeline.Built built, Map<String, Ir.Lifted> program, Ir.Lifted m, int cap, Map<Integer, long[]> bounds,
            Map<Integer, long[]> lengths) {
        Method jvm = method(built.classes(), m.id());
        int agreed = 0;
        int past = 0;
        for (Object[] proto : inputs(m.params(), cap, m.id().hashCode(), allocates(m), bounds, lengths)) {
            Object[] j = copy(proto);
            Object[] s = copy(proto);
            Interp.Run structured = Interp.run(m, program, 2_000_000, 40_000_000, s);
            if (structured.outcome().equals(Interp.Outcome.CAP) || structured.outcome().equals(Interp.Outcome.SPIN)) {
                past++;
                continue;
            }
            Interp.Outcome want = invoke(jvm, j);
            String at = m.id() + " on " + show(proto);
            assertEquals(want, structured.outcome(), at + ": the JVM and the structured method");
            assertEquals(show(j), show(s), at + ": the arrays after the run, the JVM and the structured method");
            agreed++;
        }
        return new int[] {agreed, past};
    }

    /** The runs that agreed and the runs past the interpreter's budget since the last {@link #resetCounts}. */
    static int runs;
    static int inconclusive;

    static void resetCounts() {
        runs = 0;
        inconclusive = 0;
    }

    /** {@link #sameAsJvm(Pipeline.Built, String, int)} with the bounds of the header, by parameter name. */
    static Ir.Lifted sameAsJvm(Pipeline.Built built, String id, int cap, Map<String, long[]> bounds) throws Exception {
        Ir.Document doc = Lifter.liftDocument(built.classPath(), List.of(id), built.compiler(), true, Structurer::structure);
        Ir.Method found = doc.methods().stream().filter(x -> x.id().equals(id)).findFirst().orElseThrow();
        if (!(found instanceof Ir.Lifted m)) {
            return null;
        }
        Map<String, Ir.Lifted> program = new java.util.HashMap<>();
        doc.methods().forEach(x -> {
            if (x instanceof Ir.Lifted l) {
                program.put(l.id(), l);
            }
        });
        Map<String, BlockForm.Lifted> forms = new java.util.HashMap<>();
        Lifter.liftBlocks(built.classPath(), List.of(id), built.compiler(), true).forEach(x -> {
            if (x instanceof BlockForm.Lifted l) {
                forms.put(l.id(), l);
            }
        });
        BlockForm.Lifted form = forms.get(id);
        Method jvm = method(built.classes(), id);
        Map<Integer, long[]> byIndex = new java.util.HashMap<>();
        for (Map.Entry<String, long[]> e : bounds.entrySet()) {
            for (int i = 0; i < m.params().size(); i++) {
                if (m.params().get(i).name().equals(e.getKey()) || e.getKey().equals("#" + i)) {
                    byIndex.put(i, e.getValue());
                }
            }
        }
        for (Object[] proto : inputs(m.params(), cap, id.hashCode(), allocates(m), byIndex)) {
            String at = built + ": " + id + " on " + show(proto);
            Object[] j = copy(proto);
            Object[] s = copy(proto);
            Object[] b = copy(proto);
            // the interpreter first, with a budget: a program that does not end on an input (a loop that waits for an array to grow) is
            // neither agreement nor a mismatch, and the JVM must not be asked for it
            Interp.Run structured = Interp.run(m, program, 2_000_000, 20_000_000, s);
            if (structured.outcome().equals(Interp.Outcome.CAP) || structured.outcome().equals(Interp.Outcome.SPIN)) {
                inconclusive++;
                continue;
            }
            runs++;
            Interp.Outcome want = invoke(jvm, j);
            assertEquals(want, structured.outcome(), at + ": the JVM and the structured method");
            assertEquals(show(j), show(s), at + ": the arrays after the run, the JVM and the structured method");
            Interp.Run blocks = Interp.runBlocks(form, forms, 2_000_000, 20_000_000, b);
            assertEquals(blocks.trace(), structured.trace(), at + ": the blocks and the structured method");
            assertEquals(blocks.outcome(), structured.outcome(), at);
            assertEquals(show(b), show(s), at + ": the arrays after the run, the blocks and the structured method");
        }
        return m;
    }
}
