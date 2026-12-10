package achates.structure;

import achates.ir.Ir;
import java.util.Map;

/**
 * The expressions of {@code docs/ir-spec.md} 3.2 and the conditions of 3.2.2, evaluated with Java's own arithmetic (the JVMS
 * meaning of each operation), so that a test of the structurer checks the structure and not the operations. A division whose
 * divisor is 0 is an error of the test: section 4 guarantees that a valid document never evaluates one.
 */
final class Eval {
    private Eval() {}

    /**
     * The value of an expression. A reference is a Java array ({@code int[]}, {@code byte[]}, {@code int[][]} …) or {@code null}, so that
     * two references to one array object are one Java object (section 4). A heap read evaluated where its array is {@code null} or its
     * index is out of range is an error of the test, as a division by 0 is: V-NN-1 and V-IDX-1 guarantee that a valid document never
     * reaches it.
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
                if (v == null && l.place() instanceof Ir.LocalPlace p && !state.containsKey(p.name())) {
                    throw new IllegalStateException("load of an unset local " + p.name());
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
                    case ofByte, ofShort, ofChar -> a;
                };
            }
            case Ir.Binop b -> binop(b.op(), eval(b.left(), state), eval(b.right(), state));
        };
    }

    /** The class of the leaf of an array type. */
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

    /** An element as section 1 says a read gives it (an {@code I} widened as the type says, a {@code J}, the reference of a row). */
    static Object read(Object array, int index) {
        if (array == null || index < 0 || index >= java.lang.reflect.Array.getLength(array)) {
            throw new IllegalStateException("the element " + index + " of " + (array == null ? "null" : "an array of length " + java.lang.reflect.Array.getLength(array))
                    + ": its check was missing or too early");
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

    /** A write as section 1 says, narrowed to the element type. */
    static void write(Object array, int index, Object value) {
        if (array == null || index < 0 || index >= java.lang.reflect.Array.getLength(array)) {
            throw new IllegalStateException("a store at " + index + " into " + (array == null ? "null" : "an array of length " + java.lang.reflect.Array.getLength(array))
                    + ": its check was missing or too early");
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

    /** A value as text, for the trace of a run: an array by its contents. */
    static String show(Object v) {
        return v != null && v.getClass().isArray() ? java.util.Arrays.deepToString(new Object[] {v}) : String.valueOf(v);
    }

    /**
     * The statements of M3 that stand alone: a check, which gives the class of the exception it throws or {@code null}, and a
     * {@code store}, which writes. {@code null} for any other statement kind.
     */
    static String check(Ir.Code c, Map<String, Object> state) {
        return switch (c) {
            case Ir.CheckNonNull k -> eval(new Ir.Load(k.place()), state) == null ? "java.lang.NullPointerException" : null;
            case Ir.CheckIndex k -> {
                Object array = eval(new Ir.Load(k.array()), state);
                if (array == null) {
                    throw new IllegalStateException("check.index of null: its check.nonnull was missing or too early");
                }
                int index = (Integer) eval(k.index(), state);
                yield index < 0 || index >= java.lang.reflect.Array.getLength(array) ? "java.lang.ArrayIndexOutOfBoundsException" : null;
            }
            case Ir.CheckNewSize k -> (Integer) eval(k.length(), state) < 0 ? "java.lang.NegativeArraySizeException" : null;
            case Ir.Store s -> {
                write(eval(new Ir.Load(((Ir.ElemPlace) s.place()).array()), state), (Integer) eval(((Ir.ElemPlace) s.place()).index(), state), eval(s.value(), state));
                yield null;
            }
            default -> throw new IllegalStateException("not a statement that stands alone: " + c);
        };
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

    /** Whether {@code v} is the divisor 0 of its own width. */
    static boolean zero(Object v) {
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
