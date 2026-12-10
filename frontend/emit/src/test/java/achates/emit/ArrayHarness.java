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
 * The JVM's side of a method with arrays, bytes, shorts and chars, for the tests that run the generated model next to it: the values of
 * {@code achates.value} as the objects the JVM takes, a call on copies of the arguments, the outcome with the arrays of the written
 * parameters (docs/value-format.md section 6), and inputs for a signature. The arrays are built afresh for each call, as the differential does
 * (docs/promise/assumptions.md section 5), and none is {@code null} unless the caller asks (the assumption {@code nonnull}).
 */
final class ArrayHarness {
    private ArrayHarness() {}

    static ValueType valueType(Ir.Type t) {
        try {
            return ValueType.ofDescriptor(t.descriptor());
        } catch (achates.value.ValueFormatException e) {
            throw new AssertionError(e);
        }
    }

    static List<ValueType> valueTypes(Ir.Lifted m) {
        List<ValueType> out = new ArrayList<>();
        for (Ir.Param p : m.params()) {
            out.add(valueType(p.type()));
        }
        return out;
    }

    private static Class<?> javaClass(ValueType t) {
        return switch (t) {
            case ValueType.Prim p -> switch (p) {
                case BOOLEAN -> boolean.class;
                case BYTE -> byte.class;
                case SHORT -> short.class;
                case CHAR -> char.class;
                case INT -> int.class;
                case LONG -> long.class;
            };
            case ValueType.Array a -> java.lang.reflect.Array.newInstance(javaClass(a.element()), 0).getClass();
            default -> throw new AssertionError("not an array harness type: " + t);
        };
    }

    /** The JVM method that a lifted method stands for. */
    static Method jvmMethod(Class<?> cls, Ir.Lifted m) throws NoSuchMethodException {
        List<ValueType> ts = valueTypes(m);
        Class<?>[] pts = new Class<?>[ts.size()];
        for (int i = 0; i < pts.length; i++) {
            pts[i] = javaClass(ts.get(i));
        }
        Method found = cls.getDeclaredMethod(m.id().substring(m.id().indexOf('#') + 1, m.id().indexOf('(')), pts);
        found.setAccessible(true);
        return found;
    }

    /** A fresh Java object for a datum of the type: arrays are built element by element, a null is Java's. */
    static Object toJava(Datum d, ValueType t) {
        return switch (d) {
            case Datum.Null n -> null;
            case Value.Bool b -> (Object) b.value();
            case Value.Int n -> switch (((ValueType.Prim) t)) {
                case BYTE -> (Object) (byte) n.value();
                case SHORT -> (Object) (short) n.value();
                case CHAR -> (Object) (char) n.value();
                default -> (Object) n.value();
            };
            case Value.Long n -> (Object) n.value();
            case Datum.Arr a -> {
                ValueType el = ((ValueType.Array) t).element();
                Object arr = java.lang.reflect.Array.newInstance(javaClass(el), a.elements().size());
                for (int i = 0; i < a.elements().size(); i++) {
                    java.lang.reflect.Array.set(arr, i, toJava(a.elements().get(i), el));
                }
                yield arr;
            }
            default -> throw new AssertionError("not an array harness value: " + d);
        };
    }

    /** The datum of a Java object of the type. */
    static Datum fromJava(Object o, ValueType t) {
        if (o == null) {
            return Datum.NULL;
        }
        return switch (t) {
            case ValueType.Prim p -> switch (o) {
                case Boolean b -> new Value.Bool(b);
                case Byte b -> new Value.Int(b);
                case Short s -> new Value.Int(s);
                case Character c -> new Value.Int(c);
                case Integer i -> new Value.Int(i);
                case Long l -> new Value.Long(l);
                default -> throw new AssertionError("a " + o.getClass() + " for " + p);
            };
            case ValueType.Array a -> {
                int n = java.lang.reflect.Array.getLength(o);
                List<Datum> els = new ArrayList<>();
                for (int i = 0; i < n; i++) {
                    els.add(fromJava(java.lang.reflect.Array.get(o, i), a.element()));
                }
                yield new Datum.Arr(els);
            }
            default -> throw new AssertionError("not an array harness type: " + t);
        };
    }

    /**
     * Runs {@code m} on copies of {@code args} and gives the outcome: the result (null for {@code void}) and the arrays of the parameters at
     * {@code writes} (parameter positions, ascending) after the call.
     */
    static Outcome jvm(Method m, List<ValueType> types, List<Datum> args, List<Integer> writes) throws IllegalAccessException {
        Object[] a = new Object[args.size()];
        for (int i = 0; i < a.length; i++) {
            a[i] = toJava(args.get(i), types.get(i));
        }
        try {
            Object r = m.invoke(null, a);
            Datum value = m.getReturnType() == void.class ? null : fromJava(r, returnType(m));
            List<Datum> post = new ArrayList<>();
            for (int w : writes) {
                post.add(fromJava(a[w], types.get(w)));
            }
            return new Outcome.Ok(value, post);
        } catch (InvocationTargetException e) {
            return new Outcome.Threw(e.getCause().getClass().getName());
        }
    }

    private static ValueType returnType(Method m) {
        try {
            return ValueType.ofDescriptor(descriptor(m.getReturnType()));
        } catch (achates.value.ValueFormatException e) {
            throw new AssertionError(e);
        }
    }

    private static String descriptor(Class<?> c) {
        if (c.isArray()) {
            return "[" + descriptor(c.getComponentType());
        }
        if (c == boolean.class) {
            return "Z";
        } else if (c == byte.class) {
            return "B";
        } else if (c == short.class) {
            return "S";
        } else if (c == char.class) {
            return "C";
        } else if (c == int.class) {
            return "I";
        } else if (c == long.class) {
            return "J";
        }
        throw new AssertionError(c);
    }

    // ---- inputs ----------------------------------------------------------------------------------------------------------

    private static final int[] INTS = {0, 1, -1, 2, 3, 5, 7, 100, -5, Integer.MAX_VALUE, Integer.MIN_VALUE};
    private static final int[] SMALL = {0, 1, -1, 2, 3, 4, 5, 8, -3};
    private static final long[] LONGS = {0, 1, -1, 2, 7, 97, 4294967296L, -4294967296L, Long.MAX_VALUE, Long.MIN_VALUE};
    private static final int[] BYTES = {0, 1, -1, 127, -128, 64, -65};
    private static final int[] SHORTS = {0, 1, -1, 32767, -32768, 255, 256, -257};
    private static final int[] CHARS = {0, 1, 65, 255, 256, 32767, 32768, 65535};

    /** A scalar of the type; {@code small} keeps an {@code int} small, for a method that loops on it. */
    static Datum scalar(ValueType.Prim t, Rng rng, boolean small) {
        return switch (t) {
            case BOOLEAN -> new Value.Bool(rng.chance(50));
            case BYTE -> new Value.Int(BYTES[rng.below(BYTES.length)]);
            case SHORT -> new Value.Int(SHORTS[rng.below(SHORTS.length)]);
            case CHAR -> new Value.Int(CHARS[rng.below(CHARS.length)]);
            case INT -> new Value.Int(small ? SMALL[rng.below(SMALL.length)] : INTS[rng.below(INTS.length)]);
            case LONG -> new Value.Long(LONGS[rng.below(LONGS.length)]);
        };
    }

    /** An array of the type, never null, with lengths 0 to 5 (rows of different lengths), and elements that are edge values of the element type. */
    static Datum array(ValueType.Array t, Rng rng) {
        int n = new int[] {0, 1, 2, 3, 4, 5}[rng.below(6)];
        List<Datum> els = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            els.add(t.element() instanceof ValueType.Array a ? array(a, rng) : scalar((ValueType.Prim) t.element(), rng, false));
        }
        return new Datum.Arr(els);
    }

    static List<List<Datum>> rows(List<ValueType> types, int count, long seed, boolean small) {
        Rng rng = new Rng(seed);
        List<List<Datum>> rows = new ArrayList<>();
        for (int k = 0; k < count; k++) {
            List<Datum> row = new ArrayList<>();
            for (ValueType t : types) {
                row.add(t instanceof ValueType.Array a ? array(a, rng) : scalar((ValueType.Prim) t, rng, small));
            }
            rows.add(row);
        }
        return rows;
    }

    static String line(List<Datum> row) {
        return ValueCodec.encodeInput(row);
    }
}
