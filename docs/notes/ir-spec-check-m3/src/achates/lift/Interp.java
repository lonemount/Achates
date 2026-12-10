package achates.lift;

import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * SCRATCH, M2-T1a, extended for M3-T1a: an interpreter of docs/ir-spec.md section 4 (with sections 1, 3, 5) for structured IR
 * (documents as JSON maps, see Json).
 *
 * <p>API. {@code new Interp(doc)}; {@code Object invoke(String id, Object[] args)}. Values at the boundary of a method (arguments,
 * results) are typed boxes: Z Boolean, B Byte, S Short, C Character, I Integer, J Long; an array type is {@code null} or an
 * {@link Arr} (a reference: identity is Java identity, so passing one Arr twice is aliasing); a method of type V returns
 * {@link #VOID}. Inside a body Z, B, S and C are Integer (spec section 1). A run ends by returning, or by {@link Throws} (the class
 * name is in {@code cls}), or {@link Diverges} (step, depth or allocation limit: the outcome "diverges" of section 4, or what the
 * model does not model: A8 and A9). A case that the validator must have excluded (a guard of V-NN-1, V-IDX-1, V-NEW-1, V-DIV-1
 * that does not hold; a type confusion) is an AssertionError.
 *
 * <p>Narrowing is written out here, with masks and explicit sign or zero extension (section 1 and 3.2.1), and does not use Java's
 * own array types or casts for the narrowing.
 */
final class Interp {
    static final class Throws extends RuntimeException {
        final String cls;

        Throws(String cls) {
            super(cls, null, false, false);
            this.cls = cls;
        }
    }

    static final class Diverges extends RuntimeException {
        Diverges(String why) {
            super(why, null, false, false);
        }
    }

    /** The result of a run of a method whose return type is V. */
    static final Object VOID = new Object() {
        @Override
        public String toString() {
            return "void";
        }
    };

    // ------------------------------------------------------------------ narrowing

    /** The low {@code bits} bits of {@code v} (bits in 1..16), as a signed value. */
    static int lowSigned(int v, int bits) {
        int x = v & ((1 << bits) - 1);
        return x >= (1 << (bits - 1)) ? x - (1 << bits) : x;
    }

    /** The low {@code bits} bits of {@code v} (bits in 1..16), as an unsigned value. */
    static int lowUnsigned(int v, int bits) {
        return v & ((1 << bits) - 1);
    }

    // ------------------------------------------------------------------ the heap

    /**
     * One array object: its type (a descriptor, e.g. "[[I"), its length and its elements. The elements of a leaf dimension are kept
     * as the stored bits (Z: the low bit, B: the low 8 bits, S and C: the low 16, I: the low 32, J: all 64), as a non-negative
     * long; a read extends them as section 1 says. The elements of a row dimension are references.
     */
    static final class Arr {
        final String type;
        final int length;
        private final char elem;
        private final long[] bits;
        private final Arr[] rows;

        private Arr(String type, int length) {
            if (length < 0) {
                throw new AssertionError("negative length " + length);
            }
            int dims = 0;
            while (dims < type.length() && type.charAt(dims) == '[') {
                dims++;
            }
            if (dims < 1 || dims > 255 || type.length() != dims + 1 || "ZBSCIJ".indexOf(type.charAt(dims)) < 0) {
                throw new AssertionError("not an array type of the IR: " + type);
            }
            this.type = type;
            this.length = length;
            this.elem = type.charAt(1);
            this.bits = elem == '[' ? null : new long[length];
            this.rows = elem == '[' ? new Arr[length] : null;
        }

        /** A new object of the array type, of the length, every element 0 or false or null. */
        static Arr alloc(String type, int length) {
            return new Arr(type, length);
        }

        boolean isRows() {
            return elem == '[';
        }

        String elemType() {
            return type.substring(1);
        }

        private void range(int i) {
            if (i < 0 || i >= length) {
                throw new AssertionError("index " + i + " outside 0.." + (length - 1) + " (an unguarded access, V-IDX-1)");
            }
        }

        /** An element as the IR reads it (section 1): Integer, Long, or an Arr or null for a row. */
        Object read(int i) {
            range(i);
            if (elem == '[') {
                return rows[i];
            }
            long b = bits[i];
            switch (elem) {
                case 'Z':
                    return (int) b;
                case 'B':
                    return lowSigned((int) b, 8);
                case 'S':
                    return lowSigned((int) b, 16);
                case 'C':
                    return (int) b;
                case 'I':
                    return b >= 0x80000000L ? (int) (b - 0x100000000L) : (int) b;
                case 'J':
                    return b;
                default:
                    throw new AssertionError(type);
            }
        }

        /** Write as the IR writes (section 1): an Integer (narrowed), a Long into [J, an Arr of the row type or null into a row. */
        void write(int i, Object v) {
            range(i);
            if (elem == '[') {
                if (v != null && !(v instanceof Arr a && a.type.equals(elemType()))) {
                    throw new AssertionError("a row of type " + elemType() + " expected, got " + v);
                }
                rows[i] = (Arr) v;
                return;
            }
            if (elem == 'J') {
                if (!(v instanceof Long l)) {
                    throw new AssertionError("a J expected for " + type + ", got " + v);
                }
                bits[i] = l;
                return;
            }
            if (!(v instanceof Integer x)) {
                throw new AssertionError("an I expected for " + type + ", got " + v);
            }
            int w = x;
            switch (elem) {
                case 'Z':
                    bits[i] = w & 1;
                    break;
                case 'B':
                    bits[i] = w & 0xFF;
                    break;
                case 'S':
                case 'C':
                    bits[i] = w & 0xFFFF;
                    break;
                case 'I':
                    bits[i] = ((long) w) & 0xFFFFFFFFL;
                    break;
                default:
                    throw new AssertionError(type);
            }
        }

        /** For callers outside the interpreter: the element as a typed box (Boolean, Byte, Short, Character, Integer, Long, Arr or null). */
        Object get(int i) {
            Object r = read(i);
            switch (elem) {
                case 'Z':
                    return (Integer) r != 0;
                case 'B':
                    return Byte.valueOf((byte) (int) (Integer) r); // r is in -128..127: the cast narrows nothing
                case 'S':
                    return Short.valueOf((short) (int) (Integer) r);
                case 'C':
                    return Character.valueOf((char) (int) (Integer) r);
                default:
                    return r;
            }
        }

        /** For callers outside the interpreter: set an element from a typed box, as {@link #get} gives it. */
        void set(int i, Object v) {
            if (v instanceof Boolean z) {
                write(i, z ? 1 : 0);
            } else if (v instanceof Byte b) {
                write(i, (int) b);
            } else if (v instanceof Short s) {
                write(i, (int) s);
            } else if (v instanceof Character c) {
                write(i, (int) c);
            } else {
                write(i, v);
            }
        }

        @Override
        public String toString() {
            StringBuilder sb = new StringBuilder(type).append('{');
            for (int i = 0; i < length; i++) {
                sb.append(i > 0 ? "," : "").append(get(i));
            }
            return sb.append('}').toString();
        }
    }

    // ------------------------------------------------------------------ the interpreter

    private static final int NORMAL = 0, BREAK = 1, CONTINUE = 2, RETURN = 3;

    private static final class C {
        final int kind;
        final long target;
        final Object value;

        C(int kind, long target, Object value) {
            this.kind = kind;
            this.target = target;
            this.value = value;
        }
    }

    private static final C OK = new C(NORMAL, 0, null);

    private static final class Info {
        Map<String, Object> m;
        Map<String, String> types = new HashMap<>();
        Set<String> narrowParams = new HashSet<>();
        List<Object> params;
        String ret;
    }

    private static final class Frame {
        final Map<String, Object> env = new HashMap<>(); // a reference that holds null is a key with a null value
        final Info info;

        Frame(Info info) {
            this.info = info;
        }
    }

    private final Map<String, Info> methods = new HashMap<>();
    long steps;
    long maxSteps = 4_000_000;
    int depth;
    int maxDepth = 2500;
    /** The elements allocated by the current top-level run, and the most that a run may allocate (a run that allocates more diverges). */
    long allocated;
    long maxAlloc = 1L << 22;

    Interp(Map<String, Object> doc) {
        for (Object o : Json.l(doc.get("methods"))) {
            Map<String, Object> m = Json.m(o);
            if (m.containsKey("refused")) {
                continue;
            }
            Info in = new Info();
            in.m = m;
            in.params = Json.l(m.get("params"));
            in.ret = m.get("ret") == null ? null : (String) Json.m(m.get("ret")).get("type");
            for (Object p : in.params) {
                String n = (String) Json.m(p).get("name");
                String t = (String) Json.m(p).get("type");
                in.types.put(n, t);
                if ("ZBSC".indexOf(t.charAt(0)) >= 0) {
                    in.narrowParams.add(n);
                }
            }
            for (Object l : m.get("locals") == null ? List.of() : Json.l(m.get("locals"))) {
                in.types.put((String) Json.m(l).get("name"), (String) Json.m(l).get("type"));
            }
            methods.put((String) m.get("id"), in);
        }
    }

    private static void checkType(String type, Object v, String what) {
        boolean ok = switch (type.charAt(0)) {
            case 'I' -> v instanceof Integer;
            case 'J' -> v instanceof Long;
            case 'Z' -> v instanceof Boolean;
            case 'B' -> v instanceof Byte;
            case 'S' -> v instanceof Short;
            case 'C' -> v instanceof Character;
            case '[' -> v == null || (v instanceof Arr a && a.type.equals(type));
            case 'V' -> v == VOID;
            default -> false;
        };
        if (!ok) {
            throw new AssertionError(what + ": a value of type " + type + " expected, got " + (v == null ? "null" : v.getClass().getSimpleName() + " " + v));
        }
    }

    private static int asInt(Object v) {
        if (v instanceof Integer i) {
            return i;
        }
        throw new AssertionError("an I expected, got " + (v == null ? "null" : v.getClass().getSimpleName() + " " + v));
    }

    private static long asLong(Object v) {
        if (v instanceof Long l) {
            return l;
        }
        throw new AssertionError("a J expected, got " + (v == null ? "null" : v.getClass().getSimpleName() + " " + v));
    }

    /**
     * Args: typed boxes as in the class comment (Boolean for Z, Byte for B, Short for S, Character for C, Integer for I, Long for J,
     * null or an Arr for an array type). Result: the same, or VOID.
     */
    Object invoke(String id, Object[] args) {
        Info info = methods.get(id);
        if (info == null) {
            throw new AssertionError("call to a method that is not lifted: " + id);
        }
        if (depth == 0) {
            steps = 0;
            allocated = 0;
        }
        if (++depth > maxDepth) {
            depth--;
            throw new Diverges("recursion too deep");
        }
        try {
            Frame f = new Frame(info);
            if (args.length != info.params.size()) {
                throw new AssertionError("argument count of " + id);
            }
            for (int i = 0; i < args.length; i++) {
                Map<String, Object> p = Json.m(info.params.get(i));
                checkType((String) p.get("type"), args[i], "argument " + i + " of " + id);
                f.env.put((String) p.get("name"), args[i]);
            }
            C c = exec(Json.l(info.m.get("body")), f);
            if (c.kind != RETURN) {
                throw new AssertionError("a run ended without a return: " + id + " kind " + c.kind);
            }
            return c.value;
        } catch (ClassCastException e) {
            throw new AssertionError("type confusion in " + id + ": " + e.getMessage());
        } finally {
            depth--;
        }
    }

    private C exec(List<Object> stmts, Frame f) {
        for (Object s : stmts) {
            C c = exec1(Json.m(s), f);
            if (c.kind != NORMAL) {
                return c;
            }
        }
        return OK;
    }

    private C exec1(Map<String, Object> s, Frame f) {
        if (++steps > maxSteps) {
            throw new Diverges("steps");
        }
        switch (Json.k(s)) {
            case "assign" -> {
                String name = (String) s.get("local");
                String lt = f.info.types.get(name);
                if (lt == null) {
                    throw new AssertionError("assign to an undeclared name " + name);
                }
                if (f.info.narrowParams.contains(name)) {
                    throw new AssertionError("assign to the boundary parameter " + name + " (V-ASG-1)");
                }
                Map<String, Object> v = Json.m(s.get("value"));
                Object val;
                String vk = Json.k(v);
                if ("call".equals(vk)) {
                    val = call(v, f);
                } else if ("newarray".equals(vk)) {
                    val = newarray(v, f);
                } else if ("multianewarray".equals(vk)) {
                    val = multianewarray(v, f);
                } else if ("load".equals(vk) && "elem".equals(Json.k(v.get("place")))) {
                    val = readElem(Json.m(v.get("place")), f); // the heap read: the whole value of an assign (V-HEAP-1)
                } else {
                    val = eval(v, f);
                }
                checkType(lt, val, "assign " + name);
                f.env.put(name, val);
                return OK;
            }
            case "store" -> {
                Map<String, Object> place = Json.m(s.get("place"));
                if (!"elem".equals(Json.k(place))) {
                    throw new AssertionError("store to a place that is not an elem (V-STORE-1)");
                }
                Object arr = readPlace(place.get("array"), f);
                int index = asInt(eval(place.get("index"), f));
                Object val = eval(s.get("value"), f);
                if (arr == null) {
                    throw new AssertionError("store through a null array (V-NN-1)");
                }
                ((Arr) arr).write(index, val);
                return OK;
            }
            case "check.divisor" -> {
                Object d = eval(s.get("divisor"), f);
                if ((d instanceof Integer i && i == 0) || (d instanceof Long l && l == 0)) {
                    throw new Throws("java.lang.ArithmeticException");
                }
                if (!(d instanceof Integer) && !(d instanceof Long)) {
                    throw new AssertionError("check.divisor of " + d + " (V-CHK-1)");
                }
                return OK;
            }
            case "check.nonnull" -> {
                Object a = readPlace(s.get("place"), f);
                if (a != null && !(a instanceof Arr)) {
                    throw new AssertionError("check.nonnull of a place that is not of an array type: " + a);
                }
                if (a == null) {
                    throw new Throws("java.lang.NullPointerException");
                }
                return OK;
            }
            case "check.index" -> {
                Object a = readPlace(s.get("array"), f);
                int i = asInt(eval(s.get("index"), f));
                if (a == null) {
                    throw new AssertionError("check.index of a null array (V-NN-1)");
                }
                if (i < 0 || i >= ((Arr) a).length) {
                    throw new Throws("java.lang.ArrayIndexOutOfBoundsException");
                }
                return OK;
            }
            case "check.newsize" -> {
                if (asInt(eval(s.get("length"), f)) < 0) {
                    throw new Throws("java.lang.NegativeArraySizeException");
                }
                return OK;
            }
            case "return" -> {
                boolean isVoid = f.info.ret == null ? !s.containsKey("value") : "V".equals(f.info.ret);
                if (s.containsKey("value") == isVoid) {
                    throw new AssertionError("return with" + (isVoid ? "" : "out") + " a value in a method of type " + f.info.ret + " (V-RET-1)");
                }
                Object v = isVoid ? VOID : eval(s.get("value"), f);
                if (f.info.ret != null) {
                    checkType(f.info.ret, v, "return");
                }
                return new C(RETURN, 0, v);
            }
            case "call" -> {
                call(s, f);
                return OK;
            }
            case "if" -> {
                return exec(Json.l(cond(Json.m(s.get("cond")), f) ? s.get("then") : s.get("else")), f);
            }
            case "switch" -> {
                int sel = asInt(eval(s.get("selector"), f));
                for (Object c : Json.l(s.get("cases"))) {
                    for (Object key : Json.l(Json.m(c).get("keys"))) {
                        if (Integer.parseInt((String) key) == sel) {
                            return exec(Json.l(Json.m(c).get("body")), f);
                        }
                    }
                }
                return exec(Json.l(s.get("default")), f);
            }
            case "loop" -> {
                long id = (Long) s.get("id");
                while (true) {
                    if (++steps > maxSteps) {
                        throw new Diverges("steps");
                    }
                    C c = exec(Json.l(s.get("body")), f);
                    if (c.kind == NORMAL || (c.kind == CONTINUE && c.target == id)) {
                        continue;
                    }
                    if (c.kind == BREAK && c.target == id) {
                        return OK;
                    }
                    return c;
                }
            }
            case "block" -> {
                long id = (Long) s.get("id");
                C c = exec(Json.l(s.get("body")), f);
                return c.kind == BREAK && c.target == id ? OK : c;
            }
            case "break" -> {
                return new C(BREAK, (Long) s.get("target"), null);
            }
            case "continue" -> {
                return new C(CONTINUE, (Long) s.get("target"), null);
            }
            case "outlined" -> {
                long id = (Long) s.get("outline");
                Object outs = f.info.m.get("outlines");
                if (outs != null) {
                    for (Object o : Json.l(outs)) {
                        if ((Long) Json.m(o).get("id") == id) {
                            return exec(Json.l(Json.m(o).get("body")), f);
                        }
                    }
                }
                throw new AssertionError("no outline " + id);
            }
            default -> throw new AssertionError("statement " + s);
        }
    }

    private Object call(Map<String, Object> c, Frame f) {
        String target = (String) c.get("target");
        List<Object> args = Json.l(c.get("args"));
        Object[] vals = new Object[args.size()];
        for (int i = 0; i < vals.length; i++) {
            vals[i] = eval(args.get(i), f);
            if (!(vals[i] instanceof Integer) && !(vals[i] instanceof Long)) {
                throw new AssertionError("a call argument that is not an I or a J (V-CALL-1): " + vals[i]);
            }
        }
        Object r = invoke(target, vals);
        if (r instanceof Boolean b) {
            return b ? 1 : 0;
        }
        if (!(r instanceof Integer) && !(r instanceof Long)) {
            throw new AssertionError("a callee whose result is not an I, a J or a Z (V-CALL-1): " + target + " gave " + r);
        }
        return r;
    }

    private boolean cond(Map<String, Object> c, Frame f) {
        switch (Json.k(c)) {
            case "cmp" -> {
                int a = asInt(eval(c.get("left"), f));
                int b = asInt(eval(c.get("right"), f));
                return switch ((String) c.get("op")) {
                    case "icmpeq" -> a == b;
                    case "icmpne" -> a != b;
                    case "icmplt" -> a < b;
                    case "icmpge" -> a >= b;
                    case "icmpgt" -> a > b;
                    case "icmple" -> a <= b;
                    default -> throw new AssertionError(c);
                };
            }
            case "nullcmp" -> {
                Object a = eval(c.get("arg"), f);
                if (a != null && !(a instanceof Arr)) {
                    throw new AssertionError("nullcmp of a value that is not of an array type: " + a);
                }
                return switch ((String) c.get("op")) {
                    case "isnull" -> a == null;
                    case "notnull" -> a != null;
                    default -> throw new AssertionError(c);
                };
            }
            default -> throw new AssertionError("condition " + c);
        }
    }

    // ---- places and the heap

    /** The value that a place holds: a local's value, or (for an elem) the element, read as section 1 says. */
    private Object readPlace(Object place, Frame f) {
        Map<String, Object> p = Json.m(place);
        switch (Json.k(p)) {
            case "local" -> {
                String name = (String) p.get("name");
                if (!f.env.containsKey(name)) {
                    throw new AssertionError("read of unassigned " + name);
                }
                return f.env.get(name);
            }
            case "elem" -> {
                return readElem(p, f);
            }
            default -> throw new AssertionError("place " + p);
        }
    }

    private Object readElem(Map<String, Object> p, Frame f) {
        Object arr = readPlace(p.get("array"), f);
        int index = asInt(eval(p.get("index"), f));
        if (arr == null) {
            throw new AssertionError("read of an element of a null array (V-NN-1)");
        }
        return ((Arr) arr).read(index);
    }

    private Arr alloc(String type, int n) {
        if (n < 0) {
            throw new AssertionError("negative length " + n + " (V-NEW-1)");
        }
        if (n > maxAlloc - allocated) {
            throw new Diverges("allocation of " + n + " elements");
        }
        allocated += n;
        return Arr.alloc(type, n);
    }

    private Object newarray(Map<String, Object> e, Frame f) {
        String type = (String) e.get("type");
        if (!type.startsWith("[") || type.startsWith("[[")) {
            throw new AssertionError("newarray of a type of more than one dimension (V-NEW-1): " + type);
        }
        return alloc(type, asInt(eval(e.get("length"), f)));
    }

    private Object multianewarray(Map<String, Object> e, Frame f) {
        String type = (String) e.get("type");
        List<Object> ls = Json.l(e.get("lengths"));
        int dims = type.lastIndexOf('[') + 1;
        if (ls.size() != dims || dims < 1) {
            throw new AssertionError("multianewarray of " + type + " with " + ls.size() + " lengths (V-NEW-1)");
        }
        int[] lens = new int[dims];
        for (int i = 0; i < dims; i++) {
            lens[i] = asInt(eval(ls.get(i), f));
        }
        for (int n : lens) {
            if (n < 0) {
                throw new AssertionError("multianewarray with a negative length (V-NEW-1)");
            }
        }
        return build(type, lens, 0);
    }

    /** The array of the type, of length lens[k]; when the type has a dimension below, each element a new object of it, of length lens[k + 1]. */
    private Arr build(String type, int[] lens, int k) {
        Arr a = alloc(type, lens[k]);
        if (k + 1 < lens.length) {
            for (int i = 0; i < lens[k]; i++) {
                a.write(i, build(type.substring(1), lens, k + 1));
            }
        }
        return a;
    }

    // ---- expressions

    private Object eval(Object x, Frame f) {
        Map<String, Object> e = Json.m(x);
        switch (Json.k(e)) {
            case "const" -> {
                String t = (String) e.get("type");
                Object v = e.get("value");
                if (t.startsWith("[")) {
                    if (v != null && !"null".equals(v)) {
                        throw new AssertionError("a const of an array type with the value " + v + " (V-CONST-1)");
                    }
                    return null;
                }
                String sv = (String) v;
                return "I".equals(t) ? (Object) Integer.parseInt(sv) : (Object) Long.parseLong(sv);
            }
            case "load" -> {
                Map<String, Object> place = Json.m(e.get("place"));
                if (!"local".equals(Json.k(place))) {
                    throw new AssertionError("a heap read inside an expression (V-HEAP-1): " + e);
                }
                return readPlace(place, f);
            }
            case "unop" -> {
                Object a = eval(e.get("arg"), f);
                return switch ((String) e.get("op")) {
                    case "ineg" -> (Object) (-asInt(a));
                    case "lneg" -> (Object) (-asLong(a));
                    default -> throw new AssertionError(e);
                };
            }
            case "conv" -> {
                Object a = eval(e.get("arg"), f);
                return switch ((String) e.get("op")) {
                    case "i2l" -> (Object) (long) asInt(a);
                    case "l2i" -> (Object) (int) asLong(a);
                    case "ofBool" -> {
                        if (!(a instanceof Boolean z)) {
                            throw new AssertionError("ofBool of " + a);
                        }
                        yield (Object) (z ? 1 : 0);
                    }
                    case "toBool" -> (Object) ((asInt(a) & 1) == 1);
                    case "i2b" -> (Object) lowSigned(asInt(a), 8);
                    case "i2s" -> (Object) lowSigned(asInt(a), 16);
                    case "i2c" -> (Object) lowUnsigned(asInt(a), 16);
                    case "ofByte" -> {
                        if (!(a instanceof Byte b)) {
                            throw new AssertionError("ofByte of " + a);
                        }
                        yield (Object) lowSigned((int) b, 8);
                    }
                    case "ofShort" -> {
                        if (!(a instanceof Short s)) {
                            throw new AssertionError("ofShort of " + a);
                        }
                        yield (Object) lowSigned((int) s, 16);
                    }
                    case "ofChar" -> {
                        if (!(a instanceof Character c)) {
                            throw new AssertionError("ofChar of " + a);
                        }
                        yield (Object) lowUnsigned((int) c, 16);
                    }
                    // the value is first reduced to its range with the masks, so the casts below narrow nothing
                    case "toByte" -> (Object) Byte.valueOf((byte) lowSigned(asInt(a), 8));
                    case "toShort" -> (Object) Short.valueOf((short) lowSigned(asInt(a), 16));
                    case "toChar" -> (Object) Character.valueOf((char) lowUnsigned(asInt(a), 16));
                    default -> throw new AssertionError(e);
                };
            }
            case "binop" -> {
                Object l = eval(e.get("left"), f);
                Object r = eval(e.get("right"), f);
                return binop((String) e.get("op"), l, r);
            }
            case "alen" -> {
                Object a = readPlace(e.get("array"), f);
                if (a == null) {
                    throw new AssertionError("alen of a null array (V-NN-1)");
                }
                if (!(a instanceof Arr arr)) {
                    throw new AssertionError("alen of " + a);
                }
                return arr.length;
            }
            case "newarray", "multianewarray", "call" -> throw new AssertionError(Json.k(e) + " inside an expression (V-HEAP-1, V-KIND-1)");
            default -> throw new AssertionError("expression " + e);
        }
    }

    private static Object binop(String op, Object l, Object r) {
        switch (op) {
            case "iadd": return (Integer) l + (Integer) r;
            case "isub": return (Integer) l - (Integer) r;
            case "imul": return (Integer) l * (Integer) r;
            case "idiv": if ((Integer) r == 0) throw new AssertionError("unguarded idiv by 0"); return (Integer) l / (Integer) r;
            case "irem": if ((Integer) r == 0) throw new AssertionError("unguarded irem by 0"); return (Integer) l % (Integer) r;
            case "iand": return (Integer) l & (Integer) r;
            case "ior": return (Integer) l | (Integer) r;
            case "ixor": return (Integer) l ^ (Integer) r;
            case "ishl": return (Integer) l << (Integer) r;
            case "ishr": return (Integer) l >> (Integer) r;
            case "iushr": return (Integer) l >>> (Integer) r;
            case "ladd": return (Long) l + (Long) r;
            case "lsub": return (Long) l - (Long) r;
            case "lmul": return (Long) l * (Long) r;
            case "ldiv": if ((Long) r == 0) throw new AssertionError("unguarded ldiv by 0"); return (Long) l / (Long) r;
            case "lrem": if ((Long) r == 0) throw new AssertionError("unguarded lrem by 0"); return (Long) l % (Long) r;
            case "land": return (Long) l & (Long) r;
            case "lor": return (Long) l | (Long) r;
            case "lxor": return (Long) l ^ (Long) r;
            case "lshl": return (Long) l << (Integer) r;
            case "lshr": return (Long) l >> (Integer) r;
            case "lushr": return (Long) l >>> (Integer) r;
            case "lcmp": return Long.compare((Long) l, (Long) r);
            default: throw new AssertionError(op);
        }
    }
}
