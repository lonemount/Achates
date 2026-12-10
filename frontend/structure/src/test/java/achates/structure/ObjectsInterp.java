package achates.structure;

import achates.ir.Ir;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * An interpreter of the structured IR with a heap of objects and arrays, written from {@code docs/ir-spec.md} sections 1 and 3 to 5 (and 3.3's
 * {@code call}, 4's "Calls") and nothing of the lifter: the meaning against which a lifted method is compared with the JVM's own run of its class
 * ({@link ObjectsDifferentialTest}).
 *
 * <p>A reference is {@code null}, a {@link Obj} (an object of the IR heap: its class and the value of each field, by the key {@code <declaring
 * class>.<name>}, which is what a {@code field} place names) or a Java array of the type of the IR array ({@code int[]}, {@code byte[]},
 * {@code int[][]} …), so that two references to one object are one Java object (section 4). A value of {@code I} is an {@link Integer}, of
 * {@code J} a {@link Long}. A parameter of the boundary type {@code Z} is a {@link Boolean}, and {@code B}, {@code S} and {@code C} an {@link Integer}
 * (the IR copies them at entry, L7). An undefined case (a division by 0, a field of {@code null}, an index out of range that the lifter's guards
 * should have caught) is an {@link IllegalStateException}: a document that is valid never reaches one (V-DIV-1, V-NN-1, V-IDX-1, V-NEW-1).
 */
final class ObjectsInterp {
    /** An object of the IR heap. */
    static final class Obj {
        final String cls;
        final Map<String, Object> fields = new LinkedHashMap<>();

        Obj(String cls) {
            this.cls = cls;
        }
    }

    /** How a run ended: {@code returns} (with a value, or {@code null} for {@code void}), {@code throws} a class, or {@code spins} (the budget ran out). */
    record Result(String kind, Object value) {
        static Result returns(Object v) {
            return new Result("returns", v);
        }

        static Result throwsClass(String c) {
            return new Result("throws", c);
        }

        static final Result SPINS = new Result("spins", null);
        /** An allocation too large for the test (the JVM throws {@code OutOfMemoryError}, which no model does: assumption A9): the input is not run. */
        static final Result OOM = new Result("oom", null);
    }

    private sealed interface Completion permits Break, Continue, Return, Throws {}

    private record Break(int target) implements Completion {}

    private record Continue(int target) implements Completion {}

    private record Return(Object value) implements Completion {}

    private record Throws(String cls) implements Completion {}

    private static final class OutOfFuel extends RuntimeException {
        private static final long serialVersionUID = 1L;

        OutOfFuel() {
            super("out of fuel", null, false, false);
        }
    }

    /** The longest array that a test allocates; a longer one is the JVM's {@code OutOfMemoryError}, which is outside the model. */
    private static final int MAX_ARRAY = 1 << 20;

    private final Map<String, Ir.Lifted> methods = new HashMap<>();
    private final Map<String, Ir.ClassRecord> classes = new HashMap<>();
    private final long maxSteps;
    private long steps;

    private ObjectsInterp(Ir.Document doc, long maxSteps) {
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                methods.put(l.id(), l);
            }
        }
        for (Ir.ClassRecord c : doc.classes()) {
            classes.put(c.name(), c);
        }
        this.maxSteps = maxSteps;
    }

    /** Runs the lifted method {@code id} of {@code doc} on {@code args} (receiver first), in at most {@code maxSteps} steps. */
    static Result run(Ir.Document doc, String id, long maxSteps, Object... args) {
        ObjectsInterp in = new ObjectsInterp(doc, maxSteps);
        Ir.Lifted m = in.methods.get(id);
        if (m == null) {
            throw new IllegalArgumentException("no lifted method " + id);
        }
        try {
            Object out = in.call(m, args);
            return out instanceof Throws t ? Result.throwsClass(t.cls()) : Result.returns(out);
        } catch (OutOfFuel e) {
            return Result.SPINS;
        } catch (OutOfMemoryError e) {
            return Result.OOM;
        }
    }

    /** A new object of {@code cls}, every field zero (section 1): the fields of the class and of its superclasses, through the records' {@code super}. */
    Obj fresh(String cls) {
        Obj o = new Obj(cls);
        for (String c = cls; c != null; ) {
            Ir.ClassRecord r = classes.get(c);
            if (r == null) {
                break; // a class that no record names: the platform's Object
            }
            for (Ir.FieldRecord f : r.fields()) {
                o.fields.put(c + "." + f.name(), zero(f.type()));
            }
            c = r.superName();
        }
        return o;
    }

    /** The zero of a field of descriptor {@code d} (section 1). */
    private static Object zero(String d) {
        return switch (d) {
            case "J" -> (Object) 0L;
            case "Z", "B", "S", "C", "I" -> (Object) 0;
            default -> null;
        };
    }

    /** A new object as a run of {@code main} makes it: for a test that builds the receiver of a constructor itself. */
    static Obj newObject(Ir.Document doc, String cls) {
        return new ObjectsInterp(doc, 0).fresh(cls);
    }

    // ---- methods and statements (3.3, 4)

    private Object call(Ir.Lifted m, Object[] args) {
        Map<String, Object> locals = new HashMap<>();
        for (int i = 0; i < m.params().size(); i++) {
            Ir.Param p = m.params().get(i);
            Object v = args[i];
            locals.put(p.name(), p.type() == Ir.Type.Z ? (v instanceof Boolean ? v : (Object) (((Number) v).intValue() != 0))
                    : p.type() == Ir.Type.B || p.type() == Ir.Type.S || p.type() == Ir.Type.C ? (v instanceof Boolean b ? (Object) (b ? 1 : 0) : v) : v);
        }
        Map<Integer, List<Ir.Code>> outlines = new HashMap<>();
        for (Ir.Outline o : m.outlines()) {
            outlines.put(o.id(), o.body());
        }
        Completion c = run(m.code(), locals, outlines);
        return switch (c) {
            case null -> throw new IllegalStateException(m.id() + " ended with no return and no throw");
            case Return r -> r.value();
            case Throws t -> t;
            default -> throw new IllegalStateException(m.id() + " ended with " + c);
        };
    }

    private Completion run(List<Ir.Code> body, Map<String, Object> locals, Map<Integer, List<Ir.Code>> outlines) {
        for (Ir.Code s : body) {
            Completion c = run(s, locals, outlines);
            if (c != null) {
                return c;
            }
        }
        return null;
    }

    private void step() {
        if (++steps > maxSteps) {
            throw new OutOfFuel();
        }
    }

    private Completion run(Ir.Code s, Map<String, Object> locals, Map<Integer, List<Ir.Code>> outlines) {
        step();
        switch (s) {
            case Ir.Assign a -> locals.put(a.local(), eval(a.value(), locals));
            case Ir.CheckDivisor d -> {
                if (zero(eval(d.divisor(), locals))) {
                    return new Throws("java.lang.ArithmeticException");
                }
            }
            case Ir.CheckNonNull k -> {
                if (eval(new Ir.Load(k.place()), locals) == null) {
                    return new Throws("java.lang.NullPointerException");
                }
            }
            case Ir.CheckIndex k -> {
                Object array = eval(new Ir.Load(k.array()), locals);
                if (array == null) {
                    throw new IllegalStateException("check.index of null: its check.nonnull was missing or too early");
                }
                int i = (Integer) eval(k.index(), locals);
                if (i < 0 || i >= Array.getLength(array)) {
                    return new Throws("java.lang.ArrayIndexOutOfBoundsException");
                }
            }
            case Ir.CheckNewSize k -> {
                if ((Integer) eval(k.length(), locals) < 0) {
                    return new Throws("java.lang.NegativeArraySizeException");
                }
            }
            case Ir.Store st -> store(st, locals);
            case Ir.Return r -> {
                return new Return(eval(r.value(), locals));
            }
            case Ir.ReturnVoid r -> {
                return new Return(null);
            }
            case Ir.Throw t -> {
                return new Throws(t.className());
            }
            case Ir.CallStmt c -> {
                Object out = invoke(c.call(), locals);
                if (out instanceof Throws t) {
                    return t;
                }
            }
            case Ir.AssignCall c -> {
                Object out = invoke(c.call(), locals);
                if (out instanceof Throws t) {
                    return t;
                }
                locals.put(c.local(), out instanceof Boolean b ? (Object) (b ? 1 : 0) : out);
            }
            case Ir.If i -> {
                return run(holds(i.cond(), locals) ? i.then() : i.els(), locals, outlines);
            }
            case Ir.Switch w -> {
                int sel = (Integer) eval(w.selector(), locals);
                for (Ir.Case k : w.cases()) {
                    if (k.keys().contains(sel)) {
                        return run(k.body(), locals, outlines);
                    }
                }
                return run(w.dflt(), locals, outlines);
            }
            case Ir.Loop l -> {
                while (true) {
                    Completion c = run(l.body(), locals, outlines);
                    if (c == null || (c instanceof Continue k && k.target() == l.id())) {
                        step();
                        continue;
                    }
                    if (c instanceof Break b && b.target() == l.id()) {
                        return null;
                    }
                    return c;
                }
            }
            case Ir.Block b -> {
                Completion c = run(b.body(), locals, outlines);
                return c instanceof Break k && k.target() == b.id() ? null : c;
            }
            case Ir.Break b -> {
                return new Break(b.target());
            }
            case Ir.Continue c -> {
                return new Continue(c.target());
            }
            case Ir.Outlined o -> {
                return run(outlines.get(o.outline()), locals, outlines);
            }
        }
        return null;
    }

    /** Runs a call node: the callee's result, or the {@link Throws} that ended it. */
    private Object invoke(Ir.Call c, Map<String, Object> locals) {
        Ir.Lifted callee = methods.get(c.target());
        if (callee == null) {
            throw new IllegalStateException("no lifted callee " + c.target());
        }
        Object[] args = new Object[c.args().size()];
        for (int i = 0; i < args.length; i++) {
            args[i] = eval(c.args().get(i), locals);
        }
        return call(callee, args);
    }

    private void store(Ir.Store st, Map<String, Object> locals) {
        Object value = eval(st.value(), locals);
        switch (st.place()) {
            case Ir.ElemPlace p -> write(eval(new Ir.Load(p.array()), locals), (Integer) eval(p.index(), locals), value);
            case Ir.StaticPlace p -> throw new UnsupportedOperationException("this M4 interpreter does not run constants");
            case Ir.FieldPlace p -> {
                Obj o = (Obj) eval(new Ir.Load(p.base()), locals);
                if (o == null) {
                    throw new IllegalStateException("a store to a field of null: its check.nonnull was missing or too early");
                }
                String key = p.className() + "." + p.name();
                if (!o.fields.containsKey(key)) {
                    throw new IllegalStateException("the object of " + o.cls + " has no field " + key);
                }
                o.fields.put(key, narrow(descriptor(p), value));
            }
            case Ir.LocalPlace p -> throw new IllegalStateException("a store to a local");
        }
    }

    private String descriptor(Ir.FieldPlace p) {
        Ir.ClassRecord r = classes.get(p.className());
        Optional<Ir.FieldRecord> f = r == null ? Optional.empty() : r.field(p.name());
        return f.orElseThrow(() -> new IllegalStateException("no record of the field " + p.className() + "." + p.name())).type();
    }

    /** A value written to a field of descriptor {@code d} (section 1): narrowed as an element of that type is. */
    private static Object narrow(String d, Object v) {
        return switch (d) {
            case "Z" -> (Object) (((Integer) v) & 1);
            case "B" -> (Object) (int) (byte) (int) (Integer) v;
            case "S" -> (Object) (int) (short) (int) (Integer) v;
            case "C" -> (Object) (int) (char) (int) (Integer) v;
            default -> v;
        };
    }

    // ---- expressions (3.2)

    private Object eval(Ir.Expr e, Map<String, Object> locals) {
        return switch (e) {
            case Ir.Const c -> c.type() == Ir.Type.I ? (Object) Integer.parseInt(c.value()) : c.type() == Ir.Type.J ? (Object) Long.parseLong(c.value()) : null;
            case Ir.Load l -> read(l.place(), locals);
            case Ir.Unop u -> {
                Object a = eval(u.arg(), locals);
                yield switch (u.op()) {
                    case ineg -> (Object) (-(Integer) a);
                    case lneg -> (Object) (-(Long) a);
                };
            }
            case Ir.Conv c -> {
                Object a = eval(c.arg(), locals);
                yield switch (c.op()) {
                    case i2l -> (Object) (long) (Integer) a;
                    case l2i -> (Object) (int) (long) (Long) a;
                    case i2b, toByte -> (Object) (int) (byte) (int) (Integer) a;
                    case i2s, toShort -> (Object) (int) (short) (int) (Integer) a;
                    case i2c, toChar -> (Object) (int) (char) (int) (Integer) a;
                    case ofBool -> (Object) (((Boolean) a) ? 1 : 0);
                    case toBool -> (Object) (((Integer) a & 1) == 1);
                    case ofByte, ofShort, ofChar -> a;
                };
            }
            case Ir.Binop b -> binop(b.op(), eval(b.left(), locals), eval(b.right(), locals));
            case Ir.Alen a -> {
                Object array = eval(new Ir.Load(a.array()), locals);
                if (array == null) {
                    throw new IllegalStateException("alen of null: its check.nonnull was missing or too early");
                }
                yield (Object) Array.getLength(array);
            }
            case Ir.NewArray n -> {
                int length = (Integer) eval(n.length(), locals);
                if (length < 0) {
                    throw new IllegalStateException("newarray of a negative length: its check.newsize was missing or too early");
                }
                if (length > MAX_ARRAY) {
                    throw new OutOfMemoryError("an array of " + length + " elements");
                }
                yield Array.newInstance(leaf(n.type()), length);
            }
            case Ir.MultiNewArray n -> {
                int[] lengths = new int[n.lengths().size()];
                for (int k = 0; k < lengths.length; k++) {
                    lengths[k] = (Integer) eval(n.lengths().get(k), locals);
                    if (lengths[k] < 0) {
                        throw new IllegalStateException("multianewarray of a negative length: its check.newsize was missing or too early");
                    }
                }
                yield Array.newInstance(leaf(n.type()), lengths);
            }
            case Ir.Test t -> {
                Object value = eval(t.arg(), locals);
                boolean holds = false;
                if (value instanceof Obj object) {
                    java.util.Set<String> seen = new java.util.HashSet<>();
                    for (String name = object.cls; name != null && seen.add(name); ) {
                        if (name.equals(t.className())) { holds = true; break; }
                        Ir.ClassRecord record = classes.get(name);
                        name = record == null ? null : record.superName();
                    }
                }
                yield holds ? 1 : 0;
            }
            case Ir.New n -> fresh(n.className());
        };
    }

    private Object read(Ir.Place place, Map<String, Object> locals) {
        return switch (place) {
            case Ir.LocalPlace p -> {
                if (!locals.containsKey(p.name())) {
                    throw new IllegalStateException("load of an unset local " + p.name());
                }
                yield locals.get(p.name());
            }
            case Ir.ElemPlace p -> {
                Object array = read(p.array(), locals);
                int index = (Integer) eval(p.index(), locals);
                if (array == null || index < 0 || index >= Array.getLength(array)) {
                    throw new IllegalStateException("an element read with no guard: array " + (array == null ? "null" : "of length " + Array.getLength(array)) + ", index " + index);
                }
                yield switch (array) {
                    case boolean[] a -> (Object) (a[index] ? 1 : 0);
                    case byte[] a -> (Object) (int) a[index];
                    case short[] a -> (Object) (int) a[index];
                    case char[] a -> (Object) (int) a[index];
                    case int[] a -> (Object) a[index];
                    case long[] a -> (Object) a[index];
                    default -> ((Object[]) array)[index];
                };
            }
            case Ir.StaticPlace p -> throw new UnsupportedOperationException("this M4 interpreter does not run constants");
            case Ir.FieldPlace p -> {
                Object base = read(p.base(), locals);
                if (!(base instanceof Obj o)) {
                    throw new IllegalStateException("a field read of " + (base == null ? "null" : base.getClass()) + " with no guard");
                }
                String key = p.className() + "." + p.name();
                if (!o.fields.containsKey(key)) {
                    throw new IllegalStateException("the object of " + o.cls + " has no field " + key);
                }
                yield o.fields.get(key);
            }
        };
    }

    private static void write(Object array, int index, Object value) {
        if (array == null || index < 0 || index >= Array.getLength(array)) {
            throw new IllegalStateException("an element store with no guard");
        }
        switch (array) {
            case boolean[] a -> a[index] = ((Integer) value & 1) != 0;
            case byte[] a -> a[index] = (byte) (int) (Integer) value;
            case short[] a -> a[index] = (short) (int) (Integer) value;
            case char[] a -> a[index] = (char) (int) (Integer) value;
            case int[] a -> a[index] = (Integer) value;
            case long[] a -> a[index] = (Long) value;
            default -> ((Object[]) array)[index] = value;
        }
    }

    private static Class<?> leaf(Ir.Type type) {
        Ir.Type t = type;
        while (t instanceof Ir.ArrayType a) {
            t = a.element();
        }
        return switch ((Ir.Prim) t) {
            case Z -> boolean.class;
            case B -> byte.class;
            case S -> short.class;
            case C -> char.class;
            case I -> int.class;
            case J -> long.class;
            case V -> throw new IllegalArgumentException("an array of V");
        };
    }

    private boolean holds(Ir.Cond cond, Map<String, Object> locals) {
        if (cond instanceof Ir.NullCmp n) {
            boolean isNull = eval(n.arg(), locals) == null;
            return n.op() == Ir.NullOp.isnull ? isNull : !isNull;
        }
        Ir.Cmp c = (Ir.Cmp) cond;
        int l = (Integer) eval(c.left(), locals);
        int r = (Integer) eval(c.right(), locals);
        return switch (c.op()) {
            case icmpeq -> l == r;
            case icmpne -> l != r;
            case icmplt -> l < r;
            case icmpge -> l >= r;
            case icmpgt -> l > r;
            case icmple -> l <= r;
        };
    }

    private static boolean zero(Object v) {
        return (v instanceof Integer i && i == 0) || (v instanceof Long l && l == 0L);
    }

    private static Object binop(Ir.BinOp op, Object l, Object r) {
        return switch (op) {
            case iadd -> (Object) ((Integer) l + (Integer) r);
            case isub -> (Object) ((Integer) l - (Integer) r);
            case imul -> (Object) ((Integer) l * (Integer) r);
            case idiv -> (Object) ((Integer) l / nonzero((Integer) r));
            case irem -> (Object) ((Integer) l % nonzero((Integer) r));
            case iand -> (Object) ((Integer) l & (Integer) r);
            case ior -> (Object) ((Integer) l | (Integer) r);
            case ixor -> (Object) ((Integer) l ^ (Integer) r);
            case ishl -> (Object) ((Integer) l << (Integer) r);
            case ishr -> (Object) ((Integer) l >> (Integer) r);
            case iushr -> (Object) ((Integer) l >>> (Integer) r);
            case ladd -> (Object) ((Long) l + (Long) r);
            case lsub -> (Object) ((Long) l - (Long) r);
            case lmul -> (Object) ((Long) l * (Long) r);
            case ldiv -> (Object) ((Long) l / nonzero((Long) r));
            case lrem -> (Object) ((Long) l % nonzero((Long) r));
            case land -> (Object) ((Long) l & (Long) r);
            case lor -> (Object) ((Long) l | (Long) r);
            case lxor -> (Object) ((Long) l ^ (Long) r);
            case lshl -> (Object) ((Long) l << (Integer) r);
            case lshr -> (Object) ((Long) l >> (Integer) r);
            case lushr -> (Object) ((Long) l >>> (Integer) r);
            case lcmp -> (Object) (Long.compare((Long) l, (Long) r));
        };
    }

    private static int nonzero(int d) {
        if (d == 0) {
            throw new IllegalStateException("a division with the divisor 0: its check was missing or too early");
        }
        return d;
    }

    private static long nonzero(long d) {
        if (d == 0) {
            throw new IllegalStateException("a division with the divisor 0: its check was missing or too early");
        }
        return d;
    }

    // ---- what a run leaves: the graph from the roots, as text (the same text as the JVM's objects give, ObjectsJvm.snapshot)

    /** The graph reachable from {@code roots}: each object and array once, numbered in the order met, with its fields and elements. */
    static String snapshot(List<Object> roots) {
        IdentityHashMap<Object, Integer> ids = new IdentityHashMap<>();
        List<Object> order = new ArrayList<>();
        StringBuilder out = new StringBuilder();
        for (Object r : roots) {
            out.append("root ").append(ref(r, ids, order)).append('\n');
        }
        for (int i = 0; i < order.size(); i++) {
            Object o = order.get(i);
            out.append('#').append(i).append(' ');
            if (o instanceof Obj obj) {
                out.append(obj.cls).append('{');
                for (Map.Entry<String, Object> f : new java.util.TreeMap<>(obj.fields).entrySet()) {
                    out.append(f.getKey()).append('=').append(ref(f.getValue(), ids, order)).append(';');
                }
                out.append('}');
            } else {
                out.append(o.getClass().getName()).append('[');
                for (int k = 0; k < Array.getLength(o); k++) {
                    Object v = Array.get(o, k);
                    out.append(v instanceof Boolean b ? (b ? "1" : "0") : v instanceof Character c ? String.valueOf((int) c) : ref(v, ids, order)).append(',');
                }
                out.append(']');
            }
            out.append('\n');
        }
        return out.toString();
    }

    /** A value in a snapshot: a number as it is, a reference as its number, {@code null}. */
    private static String ref(Object v, IdentityHashMap<Object, Integer> ids, List<Object> order) {
        if (v == null) {
            return "null";
        }
        if (v instanceof Number || v instanceof Boolean || v instanceof Character) {
            return v instanceof Boolean b ? (b ? "1" : "0") : v instanceof Character c ? String.valueOf((int) c) : v.toString();
        }
        Integer id = ids.get(v);
        if (id == null) {
            id = order.size();
            ids.put(v, id);
            order.add(v);
        }
        return "#" + id;
    }
}
