package achates.emit;

import achates.ir.Ir;
import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * Reviewer's driver for M4-T15a (tests/fixtures/review/M4-T15a/README.md). It runs the emitter's ArrayHarness (the trusted test file that
 * commit b1a38404 changed) in this process, compiled into its package so that it calls the real class, never a copy.
 *
 * <p>{@code pins}: every result of the harness on the types it had before the change (the six primitives and arrays of them, 1 to 30
 * dimensions), printed as text: javaClass, valueType, toJava (with the runtime classes), fromJava back, the input rows it makes, and the
 * outcome of real JVM calls through jvmMethod and jvm, nulls and exceptions included. Its output on the base of the branch is
 * expected/pins.txt; the branch must print the same bytes.
 *
 * <p>{@code loud}: the harness on the object types and data that the codec gained must fail (an AssertionError), never give a value.
 * The object classes are reached by reflection so that this file compiles against the codec before the change too.
 */
final class Review15a {
    private Review15a() {}

    private static final StringBuilder OUT = new StringBuilder();
    private static int fails;

    private static void out(String s) {
        OUT.append(s).append('\n');
    }

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "pins" -> pins();
            case "loud" -> loud();
            default -> throw new IllegalArgumentException(args[0]);
        }
        System.out.print(OUT);
        System.out.flush();
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---- pins ------------------------------------------------------------------------------------------------------

    private static final String[] PRIMS = {"Z", "B", "S", "C", "I", "J"};

    private static Method javaClassMethod() throws NoSuchMethodException {
        Method m = ArrayHarness.class.getDeclaredMethod("javaClass", ValueType.class);
        m.setAccessible(true);
        return m;
    }

    private static List<String> descriptors() {
        List<String> ds = new ArrayList<>();
        for (String p : PRIMS) {
            ds.add(p);
        }
        for (int dims = 1; dims <= 3; dims++) {
            for (String p : PRIMS) {
                ds.add("[".repeat(dims) + p);
            }
        }
        ds.add("[[[[I");
        ds.add("[[[[[J");
        ds.add("[".repeat(29) + "C");
        ds.add("[".repeat(30) + "I");
        ds.add("[".repeat(30) + "Z");
        return ds;
    }

    private static void pins() throws Exception {
        Method javaClass = javaClassMethod();
        Rng rng = new Rng(0x15A15AL);
        int cases = 0;
        int roundTrips = 0;
        for (String d : descriptors()) {
            ValueType t = ArrayHarness.valueType(Ir.Type.valueOf(d));
            Class<?> c = (Class<?>) javaClass.invoke(null, t);
            out("type " + d + " valueType=" + t.descriptor() + " javaClass=" + c.getName());
            int n = d.length() > 10 ? 6 : 24;
            for (int k = 0; k < n; k++) {
                Datum v = datum(t, rng, 0);
                String line = ValueCodec.encodeInput(List.of(v));
                Object j = ArrayHarness.toJava(v, t);
                Datum back = ArrayHarness.fromJava(j, t);
                boolean same = back.equals(v);
                roundTrips += same ? 1 : 0;
                out("case " + d + " " + line + " java=" + render(j) + " back=" + (same ? "same" : ValueCodec.encodeInput(List.of(back))));
                cases++;
            }
        }
        // the input rows the harness makes (ArraysRunTest's inputs): types, count, seed, small
        String[][] sigs = {{"I"}, {"J", "[I"}, {"Z", "B", "S", "C"}, {"[[C", "[J"}, {"[[[Z", "I", "[B"}, {"[S", "[[J", "C"}};
        int rows = 0;
        for (String[] sig : sigs) {
            List<ValueType> ts = new ArrayList<>();
            for (String d : sig) {
                ts.add(ArrayHarness.valueType(Ir.Type.valueOf(d)));
            }
            for (boolean small : new boolean[] {false, true}) {
                for (List<Datum> row : ArrayHarness.rows(ts, 12, 0x5EED + String.join("", sig).hashCode(), small)) {
                    out("row " + String.join("", sig) + " small=" + small + " " + ArrayHarness.line(row));
                    rows++;
                }
            }
        }
        // real calls: jvmMethod, valueTypes and jvm on the subjects, with the harness's rows and rows with nulls of our own
        int calls = 0;
        for (Object[] s : SUBJECTS) {
            String id = (String) s[0];
            @SuppressWarnings("unchecked")
            List<Integer> writes = (List<Integer>) s[1];
            Ir.Lifted l = lifted(id);
            Method m = ArrayHarness.jvmMethod(Review15aSubjects.class, l);
            List<ValueType> ts = ArrayHarness.valueTypes(l);
            List<List<Datum>> in = new ArrayList<>(ArrayHarness.rows(ts, 16, 0xCA11 + id.hashCode(), true));
            Rng r = new Rng(0x0BAD + id.hashCode());
            for (int k = 0; k < 16; k++) {
                List<Datum> row = new ArrayList<>();
                for (ValueType t : ts) {
                    row.add(datum(t, r, 0));
                }
                in.add(row);
            }
            for (List<Datum> row : in) {
                Outcome o = ArrayHarness.jvm(m, ts, row, writes);
                out("jvm " + id + " writes=" + writes + " " + ArrayHarness.line(row) + " -> " + ValueCodec.encodeOutcome(o));
                calls++;
            }
        }
        out("summary types=" + descriptors().size() + " cases=" + cases + " roundtrips=" + roundTrips + " rows=" + rows + " calls=" + calls);
    }

    /** A datum of the type: edge values and random ones; a null array (top or row) one time in eight. */
    static Datum datum(ValueType t, Rng r, int depth) {
        if (t instanceof ValueType.Array a) {
            if (r.below(8) == 0) {
                return Datum.NULL;
            }
            int len = depth > 3 ? r.below(2) : r.below(4);
            List<Datum> els = new ArrayList<>();
            for (int i = 0; i < len; i++) {
                els.add(datum(a.element(), r, depth + 1));
            }
            return new Datum.Arr(els);
        }
        ValueType.Prim p = (ValueType.Prim) t;
        return switch (p) {
            case BOOLEAN -> new Value.Bool(r.chance(50));
            case BYTE -> new Value.Int(pick(r, new long[] {-128, -1, 0, 1, 127, 64, -65}, -128, 127));
            case SHORT -> new Value.Int(pick(r, new long[] {-32768, -1, 0, 1, 32767, 255, -256}, -32768, 32767));
            case CHAR -> new Value.Int(pick(r, new long[] {0, 1, 65535, 0xD800, 0xDFFF, 32767, 32768}, 0, 65535));
            case INT -> new Value.Int(pick(r, new long[] {Integer.MIN_VALUE, -1, 0, 1, Integer.MAX_VALUE, 2, 3}, Integer.MIN_VALUE, Integer.MAX_VALUE));
            case LONG -> new Value.Long(r.below(2) == 0
                    ? new long[] {Long.MIN_VALUE, -1, 0, 1, Long.MAX_VALUE, 1L << 53, (1L << 53) + 1, -(1L << 53) - 1}[r.below(8)]
                    : r.nextLong());
        };
    }

    private static int pick(Rng r, long[] edges, long lo, long hi) {
        if (r.below(2) == 0) {
            return (int) edges[r.below(edges.length)];
        }
        return (int) (lo + Long.remainderUnsigned(r.nextLong(), hi - lo + 1));
    }

    /** The Java object as text, with the runtime class of every array and boxed value. */
    static String render(Object o) {
        if (o == null) {
            return "null";
        }
        if (o.getClass().isArray()) {
            StringBuilder sb = new StringBuilder(o.getClass().getName()).append('{');
            int n = java.lang.reflect.Array.getLength(o);
            for (int i = 0; i < n; i++) {
                if (i > 0) {
                    sb.append(',');
                }
                sb.append(render(java.lang.reflect.Array.get(o, i)));
            }
            return sb.append('}').toString();
        }
        if (o instanceof Character c) {
            return "Character:" + (int) c;
        }
        return o.getClass().getSimpleName() + ":" + o;
    }

    /** id, written parameters (positions). The methods are in Review15aSubjects. */
    static final Object[][] SUBJECTS = {
        {"achates.emit.Review15aSubjects#sum([I)I", List.of()},
        {"achates.emit.Review15aSubjects#fill([[JJ)V", List.of(0)},
        {"achates.emit.Review15aSubjects#rev([C)[C", List.of()},
        {"achates.emit.Review15aSubjects#at([BI)B", List.of()},
        {"achates.emit.Review15aSubjects#flip([Z)Z", List.of(0)},
        {"achates.emit.Review15aSubjects#neg(S)S", List.of()},
        {"achates.emit.Review15aSubjects#grid(B)[[I", List.of()},
        {"achates.emit.Review15aSubjects#div(JJ)J", List.of()},
        {"achates.emit.Review15aSubjects#swap([I[I)V", List.of(0, 1)},
        {"achates.emit.Review15aSubjects#widen([S[C)[J", List.of(0, 1)},
        {"achates.emit.Review15aSubjects#rows([[[Z)I", List.of(0)},
    };

    /** A lifted method with the id's parameters and return (no body: the harness reads the signature only). */
    static Ir.Lifted lifted(String id) {
        String desc = id.substring(id.indexOf('('));
        List<Ir.Param> ps = new ArrayList<>();
        int i = 1;
        int k = 0;
        while (desc.charAt(i) != ')') {
            int start = i;
            while (desc.charAt(i) == '[') {
                i++;
            }
            if (desc.charAt(i) == 'L') {
                i = desc.indexOf(';', i);
            }
            i++;
            ps.add(new Ir.Param("p" + k++, Ir.Type.valueOf(desc.substring(start, i)), false, false));
        }
        Ir.Ret ret = new Ir.Ret(Ir.Type.valueOf(desc.substring(i + 1)), false, false);
        return new Ir.Lifted(id, Ir.Compiler.javac, ps, ret, List.of(), List.of(), List.of());
    }

    // ---- loud ------------------------------------------------------------------------------------------------------

    private static void check(boolean ok, String what) {
        if (ok) {
            out("ok   " + what);
        } else {
            out("FAIL " + what);
            fails++;
        }
    }

    /** What a call threw: the class and the message, or "returned <value>". */
    private static String outcome(java.util.concurrent.Callable<Object> call) {
        try {
            Object r = call.call();
            return "returned " + (r instanceof Datum d ? d.toString() : render(r));
        } catch (InvocationTargetException e) {
            Throwable c = e.getCause();
            return c.getClass().getName() + ": " + c.getMessage();
        } catch (Throwable e) {
            return e.getClass().getName() + ": " + e.getMessage();
        }
    }

    private static void loud() throws Exception {
        Class<?> objType;
        Class<?> objDatum;
        Class<?> member;
        try {
            objType = Class.forName("achates.value.ValueType$Obj");
            objDatum = Class.forName("achates.value.Datum$Obj");
            member = Class.forName("achates.value.Datum$Obj$Member");
        } catch (ClassNotFoundException e) {
            out("loud: this codec has no object types (the base of the branch); nothing to check");
            return;
        }
        Method javaClass = javaClassMethod();
        ValueType point = (ValueType) objType.getConstructor(String.class).newInstance("p.Point");
        Object m1 = member.getConstructor(String.class, Datum.class).newInstance("x", new Value.Int(1));
        Datum obj = (Datum) objDatum.getConstructor(List.class).newInstance(List.of(m1));
        Datum empty = (Datum) objDatum.getConstructor(List.class).newInstance(List.of());

        // 1. javaClass: the default branch
        String r = outcome(() -> javaClass.invoke(null, point));
        check(r.startsWith("java.lang.AssertionError: not an array harness type: "), "javaClass(object type) throws AssertionError: " + r);
        // 2. toJava: an object datum, whatever the type it is given
        for (ValueType t : new ValueType[] {point, ValueType.INT, ValueType.BOOLEAN, ValueType.LONG}) {
            r = outcome(() -> ArrayHarness.toJava(obj, t));
            check(r.startsWith("java.lang.AssertionError: not an array harness value: "), "toJava(object datum, " + t + ") throws AssertionError: " + r);
        }
        r = outcome(() -> ArrayHarness.toJava(empty, point));
        check(r.startsWith("java.lang.AssertionError: not an array harness value: "), "toJava(empty object datum, object type) throws AssertionError: " + r);
        // 3. fromJava: a Java object against an object type
        for (Object o : new Object[] {new Object(), 1, new int[0], new Review15aSubjects.Box()}) {
            r = outcome(() -> ArrayHarness.fromJava(o, point));
            check(r.startsWith("java.lang.AssertionError: not an array harness type: "), "fromJava(" + o.getClass().getSimpleName() + ", object type) throws AssertionError: " + r);
        }
        // fromJava(null, t) answers null before its switch, for every type; it is reached with an object type only through 4 and 5, which fail first
        out("info fromJava(null, object type) " + outcome(() -> ArrayHarness.fromJava(null, point)));
        // 4. the ways in: an IR class type is refused by the codec (no class table), so valueType, valueTypes and jvmMethod fail
        r = outcome(() -> ArrayHarness.valueType(new Ir.ClassType("p.Point")));
        check(r.startsWith("java.lang.AssertionError: achates.value.ValueFormatException: unsupported-type"), "valueType(Lp/Point;) throws AssertionError (unsupported-type): " + r);
        Ir.Lifted withObj = lifted("achates.emit.Review15aSubjects#boxX(Lachates/emit/Review15aSubjects$Box;)I");
        r = outcome(() -> ArrayHarness.valueTypes(withObj));
        check(r.startsWith("java.lang.AssertionError: achates.value.ValueFormatException: unsupported-type"), "valueTypes(a method with an object parameter) throws AssertionError: " + r);
        r = outcome(() -> ArrayHarness.jvmMethod(Review15aSubjects.class, withObj));
        check(r.startsWith("java.lang.AssertionError: achates.value.ValueFormatException: unsupported-type"), "jvmMethod(a method with an object parameter) throws AssertionError: " + r);
        // 5. jvm on a method that returns an object: the return type has no descriptor in the harness
        Method box = Review15aSubjects.class.getDeclaredMethod("box", int.class);
        r = outcome(() -> ArrayHarness.jvm(box, List.of(ValueType.INT), List.of(new Value.Int(3)), List.of()));
        check(r.startsWith("java.lang.AssertionError: class achates.emit.Review15aSubjects$Box"), "jvm(a method that returns an object) throws AssertionError: " + r);
        // and on an object argument given by hand (no harness path gives one): toJava's default
        Method boxX = Review15aSubjects.class.getDeclaredMethod("boxX", Review15aSubjects.Box.class);
        r = outcome(() -> ArrayHarness.jvm(boxX, List.of(point), List.of(obj), List.of()));
        check(r.startsWith("java.lang.AssertionError: not an array harness value: "), "jvm(an object datum as argument) throws AssertionError: " + r);
        // a written object parameter given by hand: the post-state is read through fromJava's default
        Method touch = Review15aSubjects.class.getDeclaredMethod("touch", Review15aSubjects.Box.class, int[].class);
        r = outcome(() -> ArrayHarness.fromJava(new Review15aSubjects.Box(), point));
        check(r.startsWith("java.lang.AssertionError"), "fromJava(a Box, object type) throws AssertionError: " + r);
        out("info jvm(touch) with a null object argument given by hand: "
                + outcome(() -> ArrayHarness.jvm(touch, List.of(point, ValueType.ofDescriptor("[I")), List.of(Datum.NULL, new Datum.Arr(List.of())), List.of(1))));
        out("summary loud fails=" + fails);
    }
}
