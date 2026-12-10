package achates.lift;

import achates.ir.Ir;
import java.util.HashMap;
import java.util.Map;

/**
 * An interpreter for lifted methods, written from {@code docs/ir-spec.md} section 4 and used to compare a lifted method with
 * the JVM. It uses Java's own arithmetic for each operation (the JVMS meaning, which section 3.2.1 gives for each), so it
 * checks the lifter and not the operations.
 *
 * <p>An outcome is a returned value ({@code Integer}, {@code Long}, {@code Boolean}) or the class name of an exception.
 * A division evaluated while its divisor is 0 is not an outcome: section 4 leaves it undefined and guarantees that a
 * valid document never reaches it, so it is an error of the test.
 */
final class IrInterp {
    private IrInterp() {}

    record Outcome(Object value, String thrown) {
        static Outcome returns(Object v) {
            return new Outcome(v, null);
        }

        static Outcome throwsClass(String c) {
            return new Outcome(null, c);
        }

        @Override
        public String toString() {
            return thrown != null ? "throws " + thrown : "returns " + value + " (" + (value == null ? "null" : value.getClass().getSimpleName()) + ")";
        }
    }

    static Outcome run(Ir.Lifted m, Object... args) {
        Map<String, Object> state = new HashMap<>();
        for (int i = 0; i < m.params().size(); i++) {
            state.put(m.params().get(i).name(), args[i]);
        }
        for (Ir.Stmt s : m.body()) {
            switch (s) {
                case Ir.Assign a -> state.put(a.local(), eval(a.value(), state));
                case Ir.CheckDivisor c -> {
                    Object d = eval(c.divisor(), state);
                    if ((d instanceof Integer i && i == 0) || (d instanceof Long l && l == 0L)) {
                        return Outcome.throwsClass("java.lang.ArithmeticException");
                    }
                }
                case Ir.Return r -> {
                    return Outcome.returns(eval(r.value(), state));
                }
                case Ir.Throw t -> {
                    return Outcome.throwsClass(t.className());
                }
            }
        }
        throw new IllegalStateException("the body ends without a return");
    }

    /**
     * The value of an expression. A reference is a Java array ({@code int[]}, {@code byte[]}, {@code boolean[]}, {@code int[][]} …) or
     * {@code null}, so that the heap of section 4 is Java's own and two references to one array object are one Java object. A heap read
     * evaluated where its array is {@code null} or its index is out of range is not an outcome: the validator's rules V-NN-1 and V-IDX-1
     * guarantee that a valid document never reaches it, so it is an error of the test, as for a division by 0.
     */
    static Object eval(Ir.Expr e, Map<String, Object> state) {
        return switch (e) {
            case Ir.Const c -> c.type() == Ir.Type.I ? (Object) Integer.parseInt(c.value())
                    : c.type() == Ir.Type.J ? (Object) Long.parseLong(c.value()) : null; // an array type: the null reference
            case Ir.Load l -> {
                Object v = switch (l.place()) {
                    case Ir.LocalPlace p -> state.get(p.name());
                    case Ir.ElemPlace p -> read(eval(new Ir.Load(p.array()), state), (Integer) eval(p.index(), state));
                    case Ir.StaticPlace p -> throw new UnsupportedOperationException("this M3 interpreter does not run constants");
                    case Ir.FieldPlace p -> throw new UnsupportedOperationException("this interpreter of M3 does not run objects: M4-T1c's tests do");
                };
                if (v == null && !(l.place() instanceof Ir.ElemPlace) && !state.containsKey(((Ir.LocalPlace) l.place()).name())) {
                    throw new IllegalStateException("load of an unset local " + ((Ir.LocalPlace) l.place()).name());
                }
                yield v;
            }
            case Ir.Test t -> throw new UnsupportedOperationException("this M3 interpreter does not run closed-tree objects");
            case Ir.New n -> throw new UnsupportedOperationException("this interpreter of M3 does not run objects: M4-T1c's tests do");
            case Ir.Alen a -> {
                Object array = eval(new Ir.Load(a.array()), state);
                if (array == null) {
                    throw new IllegalStateException("alen of null: its check.nonnull was missing or too early");
                }
                yield (Object) java.lang.reflect.Array.getLength(array);
            }
            case Ir.NewArray n -> {
                int length = (Integer) eval(n.length(), state);
                if (length < 0) {
                    throw new IllegalStateException("newarray of a negative length: its check.newsize was missing or too early");
                }
                yield java.lang.reflect.Array.newInstance(leaf(n.type()), length);
            }
            case Ir.MultiNewArray n -> {
                int[] lengths = new int[n.lengths().size()];
                for (int k = 0; k < lengths.length; k++) {
                    lengths[k] = (Integer) eval(n.lengths().get(k), state);
                    if (lengths[k] < 0) {
                        throw new IllegalStateException("multianewarray of a negative length: its check.newsize was missing or too early");
                    }
                }
                yield java.lang.reflect.Array.newInstance(leaf(n.type()), lengths);
            }
            case Ir.Unop u -> {
                Object a = eval(u.arg(), state);
                yield switch (u.op()) {
                    case ineg -> (Object) (-(Integer) a);
                    case lneg -> (Object) (-(Long) a);
                };
            }
            case Ir.Conv c -> {
                Object a = eval(c.arg(), state);
                yield switch (c.op()) {
                    case i2l -> (Object) (long) (Integer) a;
                    case l2i -> (Object) (int) (long) (Long) a;
                    case i2b, toByte -> (Object) (int) (byte) (int) (Integer) a;
                    case i2s, toShort -> (Object) (int) (short) (int) (Integer) a;
                    case i2c, toChar -> (Object) (int) (char) (int) (Integer) a;
                    case ofBool -> (Object) (((Boolean) a) ? 1 : 0);
                    case toBool -> (Object) (((Integer) a & 1) == 1);
                    case ofByte, ofShort, ofChar -> a; // the argument of the type's own values: an Integer already
                };
            }
            case Ir.Binop b -> binop(b.op(), eval(b.left(), state), eval(b.right(), state));
        };
    }

    /** The class of the leaf of an array type: {@code int}, {@code boolean}, … (the element type below the last {@code [}). */
    static Class<?> leaf(Ir.Type type) {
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

    /** An element as section 1 says a read gives it: an {@code I} (widened as the type says) or a {@code J}, or the reference of a row. */
    static Object read(Object array, int index) {
        if (array == null) {
            throw new IllegalStateException("the element of null: its check.nonnull was missing or too early");
        }
        if (index < 0 || index >= java.lang.reflect.Array.getLength(array)) {
            throw new IllegalStateException("the element " + index + " of an array of length " + java.lang.reflect.Array.getLength(array)
                    + ": its check.index was missing or too early");
        }
        return switch (array) {
            case boolean[] a -> (Object) (a[index] ? 1 : 0);
            case byte[] a -> (Object) (int) a[index];
            case short[] a -> (Object) (int) a[index];
            case char[] a -> (Object) (int) a[index];
            case int[] a -> (Object) a[index];
            case long[] a -> (Object) a[index];
            default -> ((Object[]) array)[index];
        };
    }

    /** A write as section 1 says: narrowed to the element type (the low 8 bits, the low bit, the low 16 bits). */
    static void write(Object array, int index, Object value) {
        if (array == null) {
            throw new IllegalStateException("a store into null: its check.nonnull was missing or too early");
        }
        if (index < 0 || index >= java.lang.reflect.Array.getLength(array)) {
            throw new IllegalStateException("a store at " + index + " into an array of length " + java.lang.reflect.Array.getLength(array)
                    + ": its check.index was missing or too early");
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

    /** Whether the condition holds: {@code left op right} as signed integers, or the nullness of an array (3.2.2). */
    static boolean holds(Ir.Cond cond, Map<String, Object> state) {
        if (cond instanceof Ir.NullCmp n) {
            boolean isNull = eval(n.arg(), state) == null;
            return n.op() == Ir.NullOp.isnull ? isNull : !isNull;
        }
        Ir.Cmp c = (Ir.Cmp) cond;
        int l = (Integer) eval(c.left(), state);
        int r = (Integer) eval(c.right(), state);
        return switch (c.op()) {
            case icmpeq -> l == r;
            case icmpne -> l != r;
            case icmplt -> l < r;
            case icmpge -> l >= r;
            case icmpgt -> l > r;
            case icmple -> l <= r;
        };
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
            throw new IllegalStateException("a division was evaluated with the divisor 0: its check was missing or too early");
        }
        return d;
    }

    private static long nonzero(long d) {
        if (d == 0) {
            throw new IllegalStateException("a division was evaluated with the divisor 0: its check was missing or too early");
        }
        return d;
    }
}
