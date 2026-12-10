import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;

/**
 * Reviewer's independent reading of docs/ir-spec.md for M2 (M2-T1a review): a strict JSON reader (V-SYN-1), the canonical
 * writer of section 9 for every node of M2 (expanded `if`, `switch`, `loop`, `block`, case and outline; compact `cond`,
 * `selector`, `keys`, call nodes), the rules of sections 10 and 10a as this reviewer reads them, and an interpreter of
 * section 4 (completions, calls, loops, outlines) compared with the JVM by reflection on edge values.
 *
 * <p>Written from the spec's text, not from frontend/ir or from the author's scratch kit: where this and the tool differ,
 * one of the two misreads the spec, and the review says which. Review evidence, not a tool (PLAN §1.3: Java so that the
 * gate can run it).
 */
public final class Spec2 {
    private Spec2() {}

    // ================================================================= strict JSON (V-SYN-1)

    public static final class Json {
        final String s;
        int i = 0;
        int depth = 0, maxDepth = 0;

        Json(String s) { this.s = s; }

        public static Object parse(String text) {
            if (text.startsWith("﻿")) throw new IllegalStateException("V-SYN-1 byte-order mark");
            Json j = new Json(text);
            Object v = j.value();
            j.ws();
            if (j.i != text.length()) throw new IllegalStateException("V-SYN-1 text after the value at " + j.i);
            return v;
        }

        /** The nesting of objects and arrays (the document object is level 1). */
        public static int nesting(String text) {
            Json j = new Json(text);
            j.value();
            return j.maxDepth;
        }

        void ws() { while (i < s.length() && " \t\n\r".indexOf(s.charAt(i)) >= 0) i++; }

        Object value() {
            ws();
            if (i >= s.length()) throw new IllegalStateException("V-SYN-1 unexpected end");
            char c = s.charAt(i);
            if (c == '{') return object();
            if (c == '[') return array();
            if (c == '"') return string();
            if (s.startsWith("true", i)) { i += 4; return Boolean.TRUE; }
            if (s.startsWith("false", i)) { i += 5; return Boolean.FALSE; }
            if (s.startsWith("null", i)) throw new IllegalStateException("V-SYN-1 null at " + i);
            return number();
        }

        Map<String, Object> object() {
            Map<String, Object> m = new LinkedHashMap<>();
            i++; depth++; maxDepth = Math.max(maxDepth, depth); ws();
            if (s.charAt(i) == '}') { i++; depth--; return m; }
            while (true) {
                ws();
                if (s.charAt(i) != '"') throw new IllegalStateException("V-SYN-1 member name expected at " + i);
                String k = string();
                ws();
                if (s.charAt(i) != ':') throw new IllegalStateException("V-SYN-1 ':' expected at " + i);
                i++;
                Object v = value();
                if (m.put(k, v) != null) throw new IllegalStateException("V-SYN-1 member " + k + " twice");
                ws();
                char c = s.charAt(i++);
                if (c == '}') { depth--; return m; }
                if (c != ',') throw new IllegalStateException("V-SYN-1 ',' or '}' expected at " + (i - 1));
            }
        }

        List<Object> array() {
            List<Object> l = new ArrayList<>();
            i++; depth++; maxDepth = Math.max(maxDepth, depth); ws();
            if (s.charAt(i) == ']') { i++; depth--; return l; }
            while (true) {
                l.add(value());
                ws();
                char c = s.charAt(i++);
                if (c == ']') { depth--; return l; }
                if (c != ',') throw new IllegalStateException("V-SYN-1 ',' or ']' expected at " + (i - 1));
            }
        }

        String string() {
            i++;
            StringBuilder sb = new StringBuilder();
            while (true) {
                char c = s.charAt(i++);
                if (c == '"') return sb.toString();
                if (c < 0x20) throw new IllegalStateException("V-SYN-1 control character in a string");
                if (c != '\\') { sb.append(c); continue; }
                char e = s.charAt(i++);
                switch (e) {
                    case '"' -> sb.append('"'); case '\\' -> sb.append('\\'); case '/' -> sb.append('/');
                    case 'b' -> sb.append('\b'); case 'f' -> sb.append('\f'); case 'n' -> sb.append('\n'); case 'r' -> sb.append('\r'); case 't' -> sb.append('\t');
                    case 'u' -> { sb.append((char) Integer.parseInt(s.substring(i, i + 4), 16)); i += 4; }
                    default -> throw new IllegalStateException("V-SYN-1 bad escape \\" + e);
                }
            }
        }

        Long number() {
            int st = i;
            if (s.charAt(i) == '-') i++;
            while (i < s.length() && Character.isDigit(s.charAt(i))) i++;
            String t = s.substring(st, i);
            if (i < s.length() && ".eE".indexOf(s.charAt(i)) >= 0) throw new IllegalStateException("V-SYN-1 number with fraction or exponent at " + st);
            if (!t.matches("-?(0|[1-9][0-9]*)")) throw new IllegalStateException("V-SYN-1 bad number '" + t + "' at " + st);
            if (t.equals("-0")) throw new IllegalStateException("V-SYN-1 -0 at " + st);
            return Long.parseLong(t);
        }
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> m(Object o) { return (Map<String, Object>) o; }
    @SuppressWarnings("unchecked")
    static List<Object> l(Object o) { return o instanceof List<?> ? (List<Object>) o : new ArrayList<>(); }
    static String k(Object o) { return (String) m(o).get("k"); }

    // ================================================================= section 9: canonical bytes

    public static final class Canonical {
        static final Map<String, String[]> ORDER = new HashMap<>();
        static {
            ORDER.put("lifted", new String[] {"id", "compiler", "params", "ret", "locals", "body", "outlines"});
            ORDER.put("refused", new String[] {"id", "compiler", "refused"});
            ORDER.put("param", new String[] {"name", "type", "nullable", "unsigned"});
            ORDER.put("ret", new String[] {"type", "nullable", "unsigned"});
            ORDER.put("local", new String[] {"name", "type"});
            ORDER.put("reason", new String[] {"code", "detail", "at", "line"});
            ORDER.put("assign", new String[] {"k", "local", "value", "line"});
            ORDER.put("check.divisor", new String[] {"k", "divisor", "line"});
            ORDER.put("return", new String[] {"k", "value", "line"});
            ORDER.put("call", new String[] {"k", "target", "args", "line"});     // a statement; a call node has no line
            ORDER.put("if", new String[] {"k", "cond", "then", "else", "line"});
            ORDER.put("switch", new String[] {"k", "selector", "cases", "default", "line"});
            ORDER.put("case", new String[] {"keys", "body"});
            ORDER.put("loop", new String[] {"k", "id", "body"});
            ORDER.put("block", new String[] {"k", "id", "body"});
            ORDER.put("break", new String[] {"k", "target"});
            ORDER.put("continue", new String[] {"k", "target"});
            ORDER.put("outlined", new String[] {"k", "outline"});
            ORDER.put("outline", new String[] {"id", "body"});
            ORDER.put("const", new String[] {"k", "type", "value"});
            ORDER.put("load", new String[] {"k", "place"});
            ORDER.put("unop", new String[] {"k", "op", "arg"});
            ORDER.put("conv", new String[] {"k", "op", "arg"});
            ORDER.put("binop", new String[] {"k", "op", "left", "right"});
            ORDER.put("cmp", new String[] {"k", "op", "left", "right"});
            ORDER.put("place.local", new String[] {"k", "name"});
        }
        static final Set<String> EXPANDED_STMT = Set.of("if", "switch", "loop", "block");

        /** The document's canonical text (rules 1 to 6; the order of arrays is the writer's input order). */
        public static String document(Map<String, Object> doc) {
            StringBuilder sb = new StringBuilder();
            sb.append("{\n  \"schema\": ").append(str(doc.get("schema"))).append(",\n  \"methods\": [\n");
            List<Object> methods = l(doc.get("methods"));
            for (int i = 0; i < methods.size(); i++) {
                Map<String, Object> mm = m(methods.get(i));
                String kind = mm.containsKey("refused") ? "refused" : "lifted";
                sb.append("    {\n");
                String[] order = ORDER.get(kind);
                List<String> present = new ArrayList<>();
                for (String key : order) if (mm.containsKey(key)) present.add(key);
                for (String key : mm.keySet()) if (!Arrays.asList(order).contains(key)) throw new IllegalStateException("member " + key + " has no place in a " + kind + " method");
                for (int j = 0; j < present.size(); j++) {
                    String key = present.get(j);
                    sb.append("      \"").append(key).append("\": ");
                    switch (key) {
                        case "params" -> sb.append(compactElements(l(mm.get(key)), 6, "param"));
                        case "locals" -> sb.append(compactElements(l(mm.get(key)), 6, "local"));
                        case "refused" -> sb.append(compactElements(l(mm.get(key)), 6, "reason"));
                        case "body" -> sb.append(statements(l(mm.get(key)), 6));
                        case "outlines" -> sb.append(outlines(l(mm.get(key)), 6));
                        case "ret" -> sb.append(compact(mm.get(key), "ret"));
                        default -> sb.append(str(mm.get(key)));
                    }
                    sb.append(j + 1 < present.size() ? ",\n" : "\n");
                }
                sb.append("    }").append(i + 1 < methods.size() ? ",\n" : "\n");
            }
            sb.append("  ]\n}\n");
            return sb.toString();
        }

        /** An expanded array whose elements are compact. */
        static String compactElements(List<Object> list, int indent, String kind) {
            if (list.isEmpty()) return "[]";
            StringBuilder sb = new StringBuilder("[\n");
            String pad = " ".repeat(indent + 2);
            for (int i = 0; i < list.size(); i++) sb.append(pad).append(compact(list.get(i), kind)).append(i + 1 < list.size() ? ",\n" : "\n");
            return sb.append(" ".repeat(indent)).append(']').toString();
        }

        /** A statement array: expanded when not empty; each statement compact unless it is an if/switch/loop/block. */
        static String statements(List<Object> list, int indent) {
            if (list.isEmpty()) return "[]";
            StringBuilder sb = new StringBuilder("[\n");
            String pad = " ".repeat(indent + 2);
            for (int i = 0; i < list.size(); i++) {
                sb.append(pad).append(statement(m(list.get(i)), indent + 2)).append(i + 1 < list.size() ? ",\n" : "\n");
            }
            return sb.append(" ".repeat(indent)).append(']').toString();
        }

        static String statement(Map<String, Object> s, int indent) {
            String kind = k(s);
            if (!EXPANDED_STMT.contains(kind)) return compact(s, "node");
            String[] order = ORDER.get(kind);
            for (String key : s.keySet()) if (!Arrays.asList(order).contains(key)) throw new IllegalStateException("member " + key + " has no place in " + kind);
            List<String> present = new ArrayList<>();
            for (String key : order) if (s.containsKey(key)) present.add(key);
            StringBuilder sb = new StringBuilder("{\n");
            String pad = " ".repeat(indent + 2);
            for (int j = 0; j < present.size(); j++) {
                String key = present.get(j);
                sb.append(pad).append(str(key)).append(": ");
                Object v = s.get(key);
                switch (key) {
                    case "then", "else", "body", "default" -> sb.append(statements(l(v), indent + 2));
                    case "cases" -> sb.append(cases(l(v), indent + 2));
                    case "cond", "selector" -> sb.append(compact(v, "node"));
                    default -> sb.append(compact(v, kind));   // k, id, line
                }
                sb.append(j + 1 < present.size() ? ",\n" : "\n");
            }
            return sb.append(" ".repeat(indent)).append('}').toString();
        }

        static String cases(List<Object> list, int indent) {
            if (list.isEmpty()) return "[]";
            StringBuilder sb = new StringBuilder("[\n");
            String pad = " ".repeat(indent + 2);
            for (int i = 0; i < list.size(); i++) {
                Map<String, Object> c = m(list.get(i));
                for (String key : c.keySet()) if (!key.equals("keys") && !key.equals("body")) throw new IllegalStateException("member " + key + " has no place in a case");
                sb.append(pad).append("{\n");
                sb.append(pad).append("  \"keys\": ").append(compact(c.get("keys"), "case")).append(",\n");
                sb.append(pad).append("  \"body\": ").append(statements(l(c.get("body")), indent + 4)).append('\n');
                sb.append(pad).append('}').append(i + 1 < list.size() ? ",\n" : "\n");
            }
            return sb.append(" ".repeat(indent)).append(']').toString();
        }

        static String outlines(List<Object> list, int indent) {
            if (list.isEmpty()) return "[]";
            StringBuilder sb = new StringBuilder("[\n");
            String pad = " ".repeat(indent + 2);
            for (int i = 0; i < list.size(); i++) {
                Map<String, Object> o = m(list.get(i));
                for (String key : o.keySet()) if (!key.equals("id") && !key.equals("body")) throw new IllegalStateException("member " + key + " has no place in an outline");
                sb.append(pad).append("{\n");
                sb.append(pad).append("  \"id\": ").append(o.get("id")).append(",\n");
                sb.append(pad).append("  \"body\": ").append(statements(l(o.get("body")), indent + 4)).append('\n');
                sb.append(pad).append('}').append(i + 1 < list.size() ? ",\n" : "\n");
            }
            return sb.append(" ".repeat(indent)).append(']').toString();
        }

        static String compact(Object v, String kind) {
            if (v instanceof String s) return str(s);
            if (v instanceof Long || v instanceof Boolean) return v.toString();
            if (v instanceof List<?> list) {
                StringBuilder sb = new StringBuilder("[");
                for (int i = 0; i < list.size(); i++) { if (i > 0) sb.append(','); sb.append(compact(list.get(i), kind)); }
                return sb.append(']').toString();
            }
            Map<String, Object> mm = m(v);
            String kk = kind;
            if (kind.equals("node")) {
                Object x = mm.get("k");
                if (!(x instanceof String)) throw new IllegalStateException("node without k");
                kk = x.equals("local") ? "place.local" : (String) x;
                if (kk.equals("call") && !mm.containsKey("line") && !kind.equals("stmt")) { /* a call node or a call statement without line: same order */ }
            }
            String[] order = ORDER.get(kk);
            if (order == null) throw new IllegalStateException("unknown kind " + kk);
            for (String key : mm.keySet()) if (!Arrays.asList(order).contains(key)) throw new IllegalStateException("member " + key + " has no place in " + kk);
            StringBuilder sb = new StringBuilder("{");
            boolean first = true;
            for (String key : order) {
                if (!mm.containsKey(key)) continue;
                if (!first) sb.append(',');
                first = false;
                sb.append(str(key)).append(':');
                Object val = mm.get(key);
                boolean nested = key.equals("value") || key.equals("divisor") || key.equals("left") || key.equals("right") || key.equals("arg") || key.equals("place") || key.equals("args") || key.equals("cond") || key.equals("selector");
                sb.append(nested ? compact(val, "node") : compact(val, kk));
            }
            return sb.append('}').toString();
        }

        /** Any JSON tree as text (member order as held): for patched documents that are no longer canonical. */
        public static String loose(Object v) {
            if (v == null) return "null";
            if (v instanceof String s) return str(s);
            if (v instanceof Long || v instanceof Boolean) return v.toString();
            if (v instanceof List<?> list) {
                StringBuilder sb = new StringBuilder("[");
                for (int i = 0; i < list.size(); i++) { if (i > 0) sb.append(','); sb.append(loose(list.get(i))); }
                return sb.append(']').toString();
            }
            StringBuilder sb = new StringBuilder("{");
            boolean first = true;
            for (var e : m(v).entrySet()) { if (!first) sb.append(','); first = false; sb.append(str(e.getKey())).append(':').append(loose(e.getValue())); }
            return sb.append('}').toString();
        }

        static String str(Object o) {
            String s = (String) o;
            StringBuilder sb = new StringBuilder("\"");
            for (int i = 0; i < s.length(); i++) {
                char c = s.charAt(i);
                if (c == '"') sb.append("\\\""); else if (c == '\\') sb.append("\\\\");
                else if (c < 0x20) sb.append(String.format("\\u%04x", (int) c)); else sb.append(c);
            }
            return sb.append('"').toString();
        }
    }

    // ================================================================= sections 10 and 10a

    /** The rules as this reviewer reads them. Every error starts with the rule id, then the method id and the pointer. */
    /**
     * The sixteen scalar rows of E1 that E3 admits (docs/ir-spec.md 7.2, "The committed verdicts": every Math, Integer and Long row), as
     * IR ids (2.2): their descriptors hold only I and J, so this M2 reading validates and runs them (M5-T2c reviewer step). The thirteen
     * array rows need M3's types and are the M3 readers'.
     */
    public static final Set<String> E2_SCALAR = Set.of(
            "java.lang.Math#abs(I)I", "java.lang.Math#abs(J)J", "java.lang.Math#min(II)I", "java.lang.Math#min(JJ)J",
            "java.lang.Math#max(II)I", "java.lang.Math#max(JJ)J",
            "java.lang.Integer#numberOfLeadingZeros(I)I", "java.lang.Integer#numberOfTrailingZeros(I)I", "java.lang.Integer#bitCount(I)I",
            "java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I",
            "java.lang.Long#numberOfLeadingZeros(J)I", "java.lang.Long#numberOfTrailingZeros(J)I", "java.lang.Long#bitCount(J)I",
            "java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J");

    /**
     * M6-F1b reviewer step: the rows of docs/ir-spec.md 7.2, "M6 unsigned rows (KU1 to KU5)", that hold only I and J, as IR ids (2.2). J's
     * seven link by E2 unchanged (KU2); K's five (the two narrow constructors, UByte's and UShort's, need 3.2.3 and M3's types: the M3 and M4
     * readers') link only where the symbolic owner is a platform class read from the pinned standard library ({@link #platform}, KU2). The
     * validator makes no class-path lookup (10g, V-RSN): it takes all twelve as targets (10g, "V-CALL-1/2 and V-JDK-1/2, row amendment").
     */
    public static final Set<String> E2_M6_J = Set.of(
            "java.lang.Integer#divideUnsigned(II)I", "java.lang.Integer#remainderUnsigned(II)I", "java.lang.Integer#compareUnsigned(II)I",
            "java.lang.Integer#toUnsignedLong(I)J", "java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J",
            "java.lang.Long#compareUnsigned(JJ)I");
    public static final Set<String> E2_M6_K = Set.of(
            "kotlin.UInt#constructor-impl(I)I", "kotlin.ULong#constructor-impl(J)J", "kotlin.jvm.internal.Intrinsics#compare(II)I",
            "kotlin.UnsignedKt#uintCompare(II)I", "kotlin.UnsignedKt#ulongCompare(JJ)I");

    /** M6-F1b reviewer step: the platform classes of the run (internal names; 2.6, the pinned standard library of a kotlinc run), for K's rows (KU2). */
    public static Set<String> platform = Set.of();

    /** Whether a target with no record of the run links by E2 as this M2 reading reads it: M5's scalar rows, M6's J rows, and K's on a platform owner. */
    public static boolean e2Row(String target) {
        if (E2_SCALAR.contains(target) || E2_M6_J.contains(target)) return true;
        return E2_M6_K.contains(target) && platform.contains(target.substring(0, target.indexOf('#')).replace('.', '/'));
    }

    /** Whether the interpreters have a model of the target (a row of {@link #e2Row} on any owner: the link was decided by the lifter's reading). */
    public static boolean rowModel(String target) { return E2_SCALAR.contains(target) || E2_M6_J.contains(target) || E2_M6_K.contains(target); }

    /**
     * M6-F1b reviewer step: the model of an M6 row, from docs/ir-spec.md's table "Unsigned flags and external calls (M6)" alone (no JDK or
     * Kotlin method is called): u_w(x) the natural number of the w bits, the quotient and remainder of u_w with ArithmeticException at a
     * zero divisor, the comparisons -1, 0 or 1 by u_w (the Intrinsics row by s_32), toUnsignedLong the low 32 bits with zero above, the
     * constructors the identity.
     */
    static Object jdkM6(String id, Object[] a) {
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        long x = a[0] instanceof Long l ? l : (Integer) a[0];
        long y = a.length < 2 ? 0 : a[1] instanceof Long l ? l : (Integer) a[1];
        boolean wide = id.contains("(JJ)") || id.contains("(J)");
        java.math.BigInteger ux = unsignedOf(x, wide), uy = unsignedOf(y, wide);
        switch (name) {
            case "constructor-impl": return a[0];
            case "toUnsignedLong": return x & 0xffffffffL;
            case "compare": return Integer.signum(Long.compare(x, y));
            case "compareUnsigned", "uintCompare", "ulongCompare":   // -Dm6alt=signedCompare: the other reading (s_w), for the power of section 4's runs
                return "signedCompare".equals(System.getProperty("m6alt")) ? Integer.signum(Long.compare(x, y)) : ux.compareTo(uy);
            case "divideUnsigned", "remainderUnsigned": {
                if (uy.signum() == 0) throw new Interp.Throws("java.lang.ArithmeticException");
                long r = (name.equals("divideUnsigned") ? ux.divide(uy) : ux.mod(uy)).longValue();
                return wide ? (Object) r : (Object) (int) r;
            }
            default: throw new IllegalStateException("no M6 row " + id);
        }
    }

    static java.math.BigInteger unsignedOf(long v, boolean wide) {
        return wide ? new java.math.BigInteger(Long.toUnsignedString(v)) : java.math.BigInteger.valueOf(v & 0xffffffffL);
    }

    /** A row's model: M5's scalar rows ({@link #jdkScalar}) or M6's ({@link #jdkM6}). */
    static Object jdkRow(String id, Object[] a) { return E2_SCALAR.contains(id) ? jdkScalar(id, a) : jdkM6(id, a); }

    /**
     * The model of a scalar row, from docs/naming.md's "Behaviour on the pinned JDK" alone, bit by bit (no JDK method is called):
     * abs by wrapping negation (abs(MIN) = MIN), min and max signed, the zero counts 32 and 64 at zero, bitCount over the fixed
     * width, rotations by the distance's low 5 or 6 bits. Every row returns normally.
     */
    static Object jdkScalar(String id, Object[] a) {
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        boolean wide = id.startsWith("java.lang.Long#") || id.endsWith("(J)J") || id.endsWith("(JJ)J");
        int w = wide ? 64 : 32;
        long x = a[0] instanceof Long l ? l : (Integer) a[0];
        long bits = wide ? x : x & 0xffffffffL;
        long r;
        switch (name) {
            case "abs" -> r = x < 0 ? -x : x;
            case "min" -> { long y = a[1] instanceof Long l ? l : (Integer) a[1]; r = x <= y ? x : y; }
            case "max" -> { long y = a[1] instanceof Long l ? l : (Integer) a[1]; r = x >= y ? x : y; }
            case "numberOfLeadingZeros" -> { int n = 0; for (int i = w - 1; i >= 0 && ((bits >>> i) & 1) == 0; i--) n++; return n; }
            case "numberOfTrailingZeros" -> { int n = 0; for (int i = 0; i < w && ((bits >>> i) & 1) == 0; i++) n++; return n; }
            case "bitCount" -> { int n = 0; for (int i = 0; i < w; i++) n += (int) ((bits >>> i) & 1); return n; }
            case "rotateLeft", "rotateRight" -> {
                int d = (Integer) a[1] & (w - 1);
                long out = 0;
                for (int i = 0; i < w; i++) {
                    int to = name.equals("rotateLeft") ? (i + d) % w : (i - d + w) % w;
                    out |= ((bits >>> i) & 1) << to;
                }
                r = out;
            }
            default -> throw new IllegalStateException("no scalar row " + id);
        }
        return id.endsWith(")J") ? (Object) r : (Object) (int) r;
    }

    public static final class Validator {
        final Map<String, Object> doc;
        final List<String> errors = new ArrayList<>();
        static final Set<String> RESERVED_K = Set.of("field", "static", "elem", "alen", "new", "newarray", "multianewarray", "store", "throw", "check.nonnull", "check.index", "check.newsize",
                "test");   // M6-T4b reviewer step: 3.2.4's tag test, a kind of M6
        static final Set<String> STMT_K = Set.of("assign", "check.divisor", "return", "call", "if", "switch", "loop", "block", "break", "continue", "outlined");
        static final Set<String> EXPR_K = Set.of("const", "load", "unop", "binop", "conv");
        static final Set<String> BIN_II = Set.of("iadd", "isub", "imul", "idiv", "irem", "iand", "ior", "ixor", "ishl", "ishr", "iushr");
        static final Set<String> BIN_JJ = Set.of("ladd", "lsub", "lmul", "ldiv", "lrem", "land", "lor", "lxor");
        static final Set<String> BIN_JI = Set.of("lshl", "lshr", "lushr");
        static final Set<String> CMP_OPS = Set.of("icmpeq", "icmpne", "icmplt", "icmpge", "icmpgt", "icmple");
        // M2's eight codes, and since M5-T1-f1 VERIFIER_CHOICE (V-RSN-3: no detail, an at that may be absent): step 1's class row can
        // stand in a record that is otherwise M2's (a class at major 50), which no other code of M3 to M5 does without a row of its own.
        static final Set<String> CODES = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "MONITOR", "INVOKEDYNAMIC", "EXCEPTION_HANDLER", "UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG",
                "VERIFIER_CHOICE");
        static final Set<String> DETAIL_REQUIRED = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "UNKNOWN_EXTERNAL");
        static final int N = 64, LEVELS = 32;

        // per method
        String mid;
        Map<String, String> typeOf;          // params and locals
        Set<String> zParams;
        Set<String> paramNames;
        Set<String> lifted;                  // ids of lifted methods (V-CALL-2)
        Map<String, String> signatures;      // id -> descriptor (for V-CALL-1 argument types)
        Map<Long, List<Object>> outlineBodies;
        List<String> assignOrder;            // first assignment in the text
        Set<String> assigned;
        long nextLabel;
        String stmtKind;                     // the kind of the statement whose expressions are being typed
        String copyOf;                       // the Z parameter whose copy statement is being typed, else null
        boolean nestReported;
        Set<Long> outlinedSeen;

        public Validator(Map<String, Object> doc) { this.doc = doc; }

        /** Runs the rules on a thread with a 512 MiB stack: a chain of outlines is bounded only by the id (65,536). */
        public static List<String> validate(String text) {
            List<String>[] out = new List[1];
            Thread t = new Thread(null, () -> out[0] = validate0(text), "spec2-validator", 512L << 20);
            t.start();
            try { t.join(); } catch (InterruptedException e) { throw new IllegalStateException(e); }
            return out[0];
        }

        static List<String> validate0(String text) {
            try {
                return validate1(text);
            } catch (RuntimeException | StackOverflowError e) {
                return List.of("INTERNAL - : this reader failed: " + e);
            }
        }

        static List<String> validate1(String text) {
            try {
                Object v = Json.parse(text);
                int nest = Json.nesting(text);
                if (nest > 256) return List.of("V-SYN-4 - : the text nests " + nest + " levels (at most 256)");
                if (!(v instanceof Map)) return List.of("V-SYN-2 - : the document is not an object");
                Validator val = new Validator(m(v));
                val.run();
                return val.errors;
            } catch (IllegalStateException e) {
                return List.of(e.getMessage().startsWith("V-SYN-1") ? e.getMessage() : "V-SYN-1 - : " + e.getMessage());
            }
        }

        /**
         * V-FLAG-1 as KN5 amends it (docs/ir-spec.md section 10 and 6a; M6-F1b reviewer step): both flags are booleans; a true flag only in a
         * document whose every method, refused ones included, has compiler kotlinc; `nullable` only on an array or class type (none of this
         * reading's Z, I and J slots, and these records have no receiver); `unsigned` only on B, S, I or J. False is valid everywhere.
         */
        void flags(Map<String, Object> slot, String type, String pointer) {
            Object nu = slot.get("nullable"), un = slot.get("unsigned");
            if (!(nu instanceof Boolean) || !(un instanceof Boolean)) { err("V-FLAG-1", pointer, "flags not booleans"); return; }
            if (!(Boolean) nu && !(Boolean) un) return;
            if (!allKotlinc) err("V-FLAG-1", pointer, "a true flag in a document with a method of another compiler than kotlinc");
            if ((Boolean) nu && (type == null || !(type.startsWith("[") || type.startsWith("L")))) err("V-FLAG-1", pointer, "nullable on type " + type);
            if ((Boolean) un && !Set.of("B", "S", "I", "J").contains(type)) err("V-FLAG-1", pointer, "unsigned on type " + type);
        }

        boolean allKotlinc;                  // V-FLAG-1 (KN5): every method of the document has compiler kotlinc

        void err(String rule, String pointer, String text) { errors.add(rule + " " + (mid == null ? "-" : mid) + " " + pointer + ": " + text); }

        void run() {
            mid = null;
            members(doc, "", Set.of("schema", "methods"), Set.of());
            if (!"achates-ir/0.1".equals(doc.get("schema"))) { err("V-DOC-1", "/schema", "schema is " + doc.get("schema")); return; }
            if (!(doc.get("methods") instanceof List<?> ms) || ms.isEmpty()) { err("V-DOC-2", "/methods", "methods is empty or not an array"); return; }
            lifted = new HashSet<>();
            signatures = new HashMap<>();
            allKotlinc = true;
            for (Object o : ms) if (!(o instanceof Map<?, ?> om) || !"kotlinc".equals(om.get("compiler"))) allKotlinc = false;
            String prev = null;
            for (int i = 0; i < ms.size(); i++) {
                Map<String, Object> mm = m(ms.get(i));
                String id = mm.get("id") instanceof String s ? s : null;
                if (id != null) {
                    if (prev != null && compareUtf8(prev, id) >= 0) { mid = id; err("V-DOC-2", "/methods/" + i + "/id", "not in ascending order after " + prev); }
                    prev = id;
                    if (!mm.containsKey("refused")) lifted.add(id);
                    signatures.put(id, id.contains("(") ? id.substring(id.indexOf('(')) : "");
                }
            }
            for (int i = 0; i < ms.size(); i++) method(m(ms.get(i)), "/methods/" + i);
        }

        static int compareUtf8(String a, String b) {
            byte[] x = a.getBytes(StandardCharsets.UTF_8), y = b.getBytes(StandardCharsets.UTF_8);
            return Arrays.compareUnsigned(x, y);
        }

        boolean members(Map<String, Object> o, String p, Set<String> required, Set<String> optional) {
            boolean ok = true;
            for (String key : required) if (!o.containsKey(key)) { err("V-SYN-2", p, "missing member " + key); ok = false; }
            for (String key : o.keySet()) if (!required.contains(key) && !optional.contains(key)) { err("V-SYN-2", p + "/" + key, "unknown member " + key); ok = false; }
            return ok;
        }

        void method(Map<String, Object> mm, String p) {
            mid = mm.get("id") instanceof String s ? s : "-";
            if (!(mm.get("id") instanceof String)) err("V-SYN-2", p + "/id", "id is not a string");
            else if (!idFits(mid)) err("V-ID-1", p + "/id", "id does not fit 2.2");
            if (!(mm.get("compiler") instanceof String c) || !Set.of("javac", "ecj", "kotlinc", "assembler").contains(c)) err("V-CMP-1", p + "/compiler", "compiler " + mm.get("compiler"));
            boolean refused = mm.containsKey("refused");
            boolean liftedMembers = mm.containsKey("params") || mm.containsKey("ret") || mm.containsKey("locals") || mm.containsKey("body") || mm.containsKey("outlines");
            if (refused && liftedMembers) err("V-METH-1", p, "refused and lifted members");
            if (refused) {
                members(mm, p, Set.of("id", "compiler", "refused"), Set.of("params", "ret", "locals", "body", "outlines"));
                reasons(l(mm.get("refused")), p + "/refused");
                return;
            }
            if (!members(mm, p, Set.of("id", "compiler", "params", "ret", "locals", "body"), Set.of("outlines"))) return;
            typeOf = new HashMap<>();
            zParams = new HashSet<>();
            paramNames = new HashSet<>();
            // params, ret
            List<Object> params = l(mm.get("params"));
            String desc = signatures.getOrDefault(mid, "");
            List<String> descTypes = desc.isEmpty() ? null : argTypes(desc);
            if (descTypes != null && descTypes.size() != params.size()) err("V-SIG-1", p + "/params", "parameter count " + params.size() + " against the descriptor's " + descTypes.size());
            for (int i = 0; i < params.size(); i++) {
                Map<String, Object> pp = m(params.get(i));
                String pp0 = p + "/params/" + i;
                members(pp, pp0, Set.of("name", "type", "nullable", "unsigned"), Set.of());
                String name = (String) pp.get("name"), type = (String) pp.get("type");
                if (name == null || !name.matches("[A-Za-z_][A-Za-z0-9_]*") || typeOf.containsKey(name)) err("V-NAME-1", pp0 + "/name", "name " + name);
                if (!Set.of("Z", "I", "J").contains(type)) err("V-TYP-1", pp0 + "/type", "type " + type);
                if (descTypes != null && i < descTypes.size() && !descTypes.get(i).equals(type)) err("V-SIG-1", pp0 + "/type", "type " + type + " against the descriptor's " + descTypes.get(i));
                flags(pp, type, pp0);
                if (name != null) { typeOf.put(name, type); paramNames.add(name); if ("Z".equals(type)) zParams.add(name); }
            }
            Map<String, Object> ret = m(mm.get("ret"));
            members(ret, p + "/ret", Set.of("type", "nullable", "unsigned"), Set.of());
            String retType = (String) ret.get("type");
            if (!Set.of("Z", "I", "J").contains(retType)) err("V-TYP-1", p + "/ret/type", "type " + retType);
            if (!desc.isEmpty() && !desc.substring(desc.indexOf(')') + 1).equals(retType)) err("V-SIG-1", p + "/ret/type", "type " + retType + " against the descriptor");
            flags(ret, retType, p + "/ret");
            List<Object> locals = l(mm.get("locals"));
            List<String> localNames = new ArrayList<>();
            for (int i = 0; i < locals.size(); i++) {
                Map<String, Object> ll = m(locals.get(i));
                members(ll, p + "/locals/" + i, Set.of("name", "type"), Set.of());
                String name = (String) ll.get("name"), type = (String) ll.get("type");
                if (name == null || !name.matches("[A-Za-z_][A-Za-z0-9_]*") || typeOf.containsKey(name)) err("V-NAME-1", p + "/locals/" + i + "/name", "name " + name);
                if (!Set.of("I", "J").contains(type)) err("V-TYP-1", p + "/locals/" + i + "/type", "type " + type);
                if (name != null) { typeOf.put(name, type); localNames.add(name); }
            }
            // outlines: the list
            outlineBodies = new HashMap<>();
            if (mm.containsKey("outlines")) {
                List<Object> outs = l(mm.get("outlines"));
                if (outs.isEmpty()) err("V-OUT-1", p + "/outlines", "outlines is empty");
                for (int i = 0; i < outs.size(); i++) {
                    Map<String, Object> o = m(outs.get(i));
                    members(o, p + "/outlines/" + i, Set.of("id", "body"), Set.of());
                    if (!(o.get("id") instanceof Long id) || id != i) err("V-OUT-1", p + "/outlines/" + i + "/id", "id " + o.get("id") + " at position " + i);
                    if (!(o.get("body") instanceof List<?> b) || b.isEmpty()) err("V-OUT-1", p + "/outlines/" + i + "/body", "an outline's body is empty");
                    if (o.get("id") instanceof Long id && o.get("body") instanceof List<?>) outlineBodies.put(id, l(o.get("body")));
                }
            }
            // first pass: the text, in order (V-LBL-1, V-LOC-1, V-NEST-1, shapes, types, V-DIV-1, V-SWITCH-1, V-CALL-*, V-COND-1, V-SYN-4a)
            assignOrder = new ArrayList<>();
            nextLabel = 0;
            nestReported = false;
            outlinedSeen = new HashSet<>();
            List<Object> body = l(mm.get("body"));
            textWalk(body, p + "/body", 1, retType);
            if (mm.containsKey("outlines")) {
                List<Object> outs = l(mm.get("outlines"));
                for (int i = 0; i < outs.size(); i++) if (m(outs.get(i)).get("body") instanceof List<?>) textWalk(l(m(outs.get(i)).get("body")), p + "/outlines/" + i + "/body", 1, retType);
            }
            // V-LOC-1
            if (!assignOrder.equals(localNames)) {
                List<String> never = new ArrayList<>(localNames); never.removeAll(assignOrder);
                err("V-LOC-1", p + "/locals", never.isEmpty() ? "locals " + localNames + " are not in the order of first assignment " + assignOrder : "locals never assigned: " + never);
            }
            // V-BOOL-1 (c): the body starts with the copies, in parameter order
            List<String> zs = new ArrayList<>();
            for (Object pp : params) if ("Z".equals(m(pp).get("type"))) zs.add((String) m(pp).get("name"));
            for (int i = 0; i < zs.size(); i++) {
                boolean ok = i < body.size() && "assign".equals(k(body.get(i))) && isCopy(m(body.get(i)), zs.get(i));
                if (!ok) err("V-BOOL-1", p + "/body/" + i, "the copy of " + zs.get(i) + " is not statement " + i + " of the body");
            }
            // second pass: execution order (V-USE-2, V-LBL-2, V-BODY-1, V-OUT-1 reach)
            Set<String> a0 = new HashSet<>(paramNames);
            Flow flow = new Flow(p);
            Set<String> after = flow.array(body, p + "/body", a0, new ArrayList<>(), new ArrayList<>());
            if (body.isEmpty()) err("V-BODY-1", p + "/body", "body is empty");
            else if (completes(body)) err("V-BODY-1", p + "/body", "body can complete normally");
            for (Long id : outlineBodies.keySet()) if (!flow.reached.contains(id)) err("V-OUT-1", p + "/outlines/" + id, "outline " + id + " is not reached from body");
            for (Long id : outlineBodies.keySet()) if (flow.useCount.getOrDefault(id, 0) > 1) err("V-OUT-1", p + "/outlines/" + id, "outline " + id + " is the target of " + flow.useCount.get(id) + " outlined statements");
        }

        boolean isCopy(Map<String, Object> s, String z) {
            Object v = s.get("value");
            if (!(v instanceof Map)) return false;
            Map<String, Object> c = m(v);
            if (!"conv".equals(c.get("k")) || !"ofBool".equals(c.get("op"))) return false;
            if (!(c.get("arg") instanceof Map)) return false;
            Map<String, Object> a = m(c.get("arg"));
            if (!"load".equals(a.get("k")) || !(a.get("place") instanceof Map)) return false;
            String target = (String) s.get("local");
            return z.equals(m(a.get("place")).get("name")) && target != null && !paramNames.contains(target) && "I".equals(typeOf.get(target));
        }

        static boolean idFits(String id) {
            int h = id.indexOf('#'), par = id.indexOf('(');
            if (h <= 0 || par < h) return false;
            String cls = id.substring(0, h), name = id.substring(h + 1, par), desc = id.substring(par);
            for (String part : cls.split("\\.", -1)) if (!partOk(part)) return false;
            if (!(name.equals("<init>") || name.equals("<clinit>") || partOk(name))) return false;
            return argTypes(desc) != null;
        }

        static boolean partOk(String part) {
            if (part.isEmpty()) return false;
            return part.codePoints().noneMatch(c -> c <= 0x20 || c == 0x7f || ".;[/#()<>\"\\".indexOf(c) >= 0);
        }

        /** The parameter descriptors of a method descriptor, or null when it is not well formed. */
        static List<String> argTypes(String desc) {
            if (!desc.startsWith("(")) return null;
            List<String> out = new ArrayList<>();
            int i = 1;
            while (i < desc.length() && desc.charAt(i) != ')') {
                int st = i;
                while (i < desc.length() && desc.charAt(i) == '[') i++;
                if (i >= desc.length()) return null;
                char c = desc.charAt(i);
                if ("ZBCSIJFD".indexOf(c) >= 0) i++;
                else if (c == 'L') { int e = desc.indexOf(';', i); if (e < 0) return null; i = e + 1; }
                else return null;
                out.add(desc.substring(st, i));
            }
            if (i >= desc.length()) return null;
            String r = desc.substring(i + 1);
            if (!(r.equals("V") || r.matches("\\[*([ZBCSIJFD]|L[^;]+;)"))) return null;
            return out;
        }

        // ---- the first pass

        /** Walks an array at a level; p is the pointer of the array. */
        void textWalk(List<Object> arr, String p, int level, String retType) {
            if (level > LEVELS && !nestReported && !arr.isEmpty()) { nestReported = true; err("V-NEST-1", p + "/0", "a statement at level " + level); }
            for (int i = 0; i < arr.size(); i++) {
                String sp = p + "/" + i;
                if (!(arr.get(i) instanceof Map)) { err("V-SYN-2", sp, "a statement is not an object"); continue; }
                Map<String, Object> s = m(arr.get(i));
                Object kk = s.get("k");
                if (!(kk instanceof String kind)) { err("V-SYN-2", sp, "statement without k"); continue; }
                if (RESERVED_K.contains(kind)) { err("V-KIND-1", sp + "/k", "reserved construct " + kind); continue; }
                if (!STMT_K.contains(kind)) { err("V-KIND-1", sp + "/k", "unknown statement kind " + kind); continue; }
                stmtKind = kind;
                copyOf = null;
                switch (kind) {
                    case "assign" -> {
                        members(s, sp, Set.of("k", "local", "value"), Set.of("line"));
                        line(s, sp);
                        copyOf = null;
                        for (String z : zParams) if (isCopy(s, z)) copyOf = z;
                        String target = (String) s.get("local");
                        String tt = target == null ? null : typeOf.get(target);
                        if (tt == null) err("V-ASG-1", sp + "/local", "target " + target + " is not declared");
                        else if (zParams.contains(target)) err("V-ASG-1", sp + "/local", "target " + target + " is a Z parameter");
                        if (target != null && !paramNames.contains(target) && typeOf.containsKey(target) && !assignOrder.contains(target)) assignOrder.add(target);
                        String vt;
                        if (s.get("value") instanceof Map && "call".equals(m(s.get("value")).get("k"))) {
                            vt = callNode(m(s.get("value")), sp + "/value", false);
                            if ("Z".equals(vt)) vt = "I";
                        } else vt = expr(s.get("value"), sp + "/value");
                        if (tt != null && vt != null && !tt.equals(vt)) err("V-ASG-1", sp + "/value", "value of type " + vt + " assigned to " + tt);
                        depth(s.get("value"), sp + "/value");
                        divisions(arr, i, s, sp);
                    }
                    case "check.divisor" -> {
                        members(s, sp, Set.of("k", "divisor"), Set.of("line"));
                        line(s, sp);
                        String t = expr(s.get("divisor"), sp + "/divisor");
                        if (t != null && !t.equals("I") && !t.equals("J")) err("V-CHK-1", sp + "/divisor", "divisor of type " + t);
                        depth(s.get("divisor"), sp + "/divisor");
                        divisions(arr, i, s, sp);
                    }
                    case "return" -> {
                        members(s, sp, Set.of("k", "value"), Set.of("line"));
                        line(s, sp);
                        String t = expr(s.get("value"), sp + "/value");
                        if (t != null && !t.equals(retType)) err("V-RET-1", sp + "/value", "returns " + t + " in a method of return type " + retType);
                        if ("Z".equals(retType) && !(s.get("value") instanceof Map && "conv".equals(m(s.get("value")).get("k")) && "toBool".equals(m(s.get("value")).get("op")))) err("V-RET-1", sp + "/value", "the return of a Z method is not a toBool node");
                        depth(s.get("value"), sp + "/value");
                        divisions(arr, i, s, sp);
                    }
                    case "call" -> {
                        members(s, sp, Set.of("k", "target", "args"), Set.of("line"));
                        line(s, sp);
                        callNode(s, sp, true);
                        depth(s, sp);
                        divisions(arr, i, s, sp);
                    }
                    case "if" -> {
                        members(s, sp, Set.of("k", "cond", "then", "else"), Set.of("line"));
                        line(s, sp);
                        cond(s.get("cond"), sp + "/cond");
                        depth(s.get("cond"), sp + "/cond");
                        divisions(arr, i, s, sp);
                        if (s.get("then") instanceof List<?>) textWalk(l(s.get("then")), sp + "/then", level + 1, retType); else err("V-SYN-2", sp + "/then", "not an array");
                        if (s.get("else") instanceof List<?>) textWalk(l(s.get("else")), sp + "/else", level + 1, retType); else err("V-SYN-2", sp + "/else", "not an array");
                    }
                    case "switch" -> {
                        members(s, sp, Set.of("k", "selector", "cases", "default"), Set.of("line"));
                        line(s, sp);
                        String t = expr(s.get("selector"), sp + "/selector");
                        if (t != null && !t.equals("I")) err("V-TYPE-2", sp + "/selector", "selector of type " + t);
                        depth(s.get("selector"), sp + "/selector");
                        divisions(arr, i, s, sp);
                        if (s.get("cases") instanceof List<?> cs) {
                            Set<Long> seen = new HashSet<>();
                            Long prevFirst = null;
                            for (int c = 0; c < cs.size(); c++) {
                                String cp = sp + "/cases/" + c;
                                Map<String, Object> cc = m(cs.get(c));
                                members(cc, cp, Set.of("keys", "body"), Set.of());
                                if (cc.get("keys") instanceof List<?> keys) {
                                    if (keys.isEmpty()) err("V-SWITCH-1", cp + "/keys", "no keys");
                                    Long prevKey = null;
                                    for (int q = 0; q < keys.size(); q++) {
                                        Object key = keys.get(q);
                                        Long v = key instanceof String ks && ks.matches("0|-?[1-9][0-9]*") ? parseLong(ks) : null;
                                        if (v == null || v < Integer.MIN_VALUE || v > Integer.MAX_VALUE) { err("V-SWITCH-1", cp + "/keys/" + q, "key " + key + " is not a canonical int"); continue; }
                                        if (!seen.add(v)) err("V-SWITCH-1", cp + "/keys/" + q, "key " + v + " twice");
                                        if (prevKey != null && v <= prevKey) err("V-SWITCH-1", cp + "/keys/" + q, "keys not ascending");
                                        prevKey = v;
                                        if (q == 0) { if (prevFirst != null && v <= prevFirst) err("V-SWITCH-1", cp + "/keys/0", "cases not ascending by first key"); prevFirst = v; }
                                    }
                                } else err("V-SYN-2", cp + "/keys", "keys is not an array");
                                if (cc.get("body") instanceof List<?>) textWalk(l(cc.get("body")), cp + "/body", level + 1, retType); else err("V-SYN-2", cp + "/body", "not an array");
                            }
                        } else err("V-SYN-2", sp + "/cases", "cases is not an array");
                        if (s.get("default") instanceof List<?>) textWalk(l(s.get("default")), sp + "/default", level + 1, retType); else err("V-SYN-2", sp + "/default", "not an array");
                    }
                    case "loop", "block" -> {
                        members(s, sp, Set.of("k", "id", "body"), Set.of());
                        if (!(s.get("id") instanceof Long id) || id < 0 || id > 65535) err("V-SYN-3", sp + "/id", "id " + s.get("id"));
                        else if (id != nextLabel) err("V-LBL-1", sp + "/id", "id " + id + " where " + nextLabel + " is expected");
                        nextLabel++;
                        if (s.get("body") instanceof List<?>) textWalk(l(s.get("body")), sp + "/body", level + 1, retType); else err("V-SYN-2", sp + "/body", "not an array");
                    }
                    case "break", "continue" -> {
                        members(s, sp, Set.of("k", "target"), Set.of());
                        if (!(s.get("target") instanceof Long t) || t < 0 || t > 65535) err("V-SYN-3", sp + "/target", "target " + s.get("target"));
                    }
                    case "outlined" -> {
                        members(s, sp, Set.of("k", "outline"), Set.of());
                        if (!(s.get("outline") instanceof Long o) || o < 0 || o > 65535) err("V-SYN-3", sp + "/outline", "outline " + s.get("outline"));
                        else if (!outlineBodies.containsKey(o)) err("V-OUT-1", sp + "/outline", "no outline " + o);
                    }
                    default -> { }
                }
            }
        }

        static Long parseLong(String s) { try { return Long.parseLong(s); } catch (NumberFormatException e) { return null; } }

        void line(Map<String, Object> s, String sp) {
            if (s.containsKey("line") && (!(s.get("line") instanceof Long v) || v < 1 || v > 65535)) err("V-SYN-3", sp + "/line", "line " + s.get("line"));
        }

        /** V-CALL-1, V-CALL-2; returns the callee's return type (as written in the descriptor). */
        String callNode(Map<String, Object> c, String cp, boolean statement) {
            if (!statement) members(c, cp, Set.of("k", "target", "args"), Set.of());
            String target = c.get("target") instanceof String t ? t : null;
            if (target == null || !idFits(target)) { err("V-CALL-1", cp + "/target", "target is not a method id"); return null; }
            String desc = target.substring(target.indexOf('('));
            List<String> ps = argTypes(desc);
            String rt = desc.substring(desc.indexOf(')') + 1);
            for (String pt : ps) if (!pt.equals("I") && !pt.equals("J")) err("V-CALL-1", cp + "/target", "parameter of type " + pt);
            if (!Set.of("I", "J", "Z").contains(rt)) err("V-CALL-1", cp + "/target", "return of type " + rt);
            if (!(c.get("args") instanceof List<?> args)) { err("V-SYN-2", cp + "/args", "args is not an array"); return rt; }
            if (args.size() != ps.size()) err("V-CALL-1", cp + "/args", args.size() + " arguments for " + ps.size() + " parameters");
            for (int i = 0; i < args.size(); i++) {
                String at = expr(args.get(i), cp + "/args/" + i);
                if (i < ps.size() && at != null && !at.equals(ps.get(i))) err("V-CALL-1", cp + "/args/" + i, "argument of type " + at + " for a parameter of type " + ps.get(i));
            }
            // M5-T2c reviewer step: V-CALL-2 since M5 (docs/ir-spec.md 7.2, 10d): an admitted JDK row that has no record of the document is
            // a target too; a target with a record is judged as that record. This M2 reading takes the scalar rows (I and J only).
            // M6-F1b reviewer step: 10g's row amendment, the activated M6 rows of I and J too (no class-path lookup: K's on any owner)
            if (!lifted.contains(target) && !((E2_SCALAR.contains(target) || E2_M6_J.contains(target) || E2_M6_K.contains(target)) && !signatures.containsKey(target)))
                err("V-CALL-2", cp + "/target", "target " + target + " is not a lifted method of the document");
            return rt;
        }

        void cond(Object o, String p) {
            if (!(o instanceof Map)) { err("V-SYN-2", p, "cond is not an object"); return; }
            Map<String, Object> c = m(o);
            if (!"cmp".equals(c.get("k"))) { err("V-COND-1", p + "/k", "cond is not a cmp"); if (c.get("k") instanceof String kk && (EXPR_K.contains(kk) || STMT_K.contains(kk))) err("V-KIND-1", p + "/k", kk + " where a condition stands"); return; }
            members(c, p, Set.of("k", "op", "left", "right"), Set.of());
            if (!(c.get("op") instanceof String op) || !CMP_OPS.contains(op)) err("V-COND-1", p + "/op", "op " + c.get("op"));
            String lt = expr(c.get("left"), p + "/left"), rt = expr(c.get("right"), p + "/right");
            if (lt != null && !lt.equals("I")) err("V-COND-1", p + "/left", "operand of type " + lt);
            if (rt != null && !rt.equals("I")) err("V-COND-1", p + "/right", "operand of type " + rt);
        }

        /** Types an expression, reporting V-KIND-1, V-TYPE-1, V-TYPE-2, V-USE-1, V-CONST-1, V-BOOL-1 (a, b); null when unknown. */
        String expr(Object o, String p) {
            if (!(o instanceof Map)) { err("V-SYN-2", p, "expression is not an object"); return null; }
            Map<String, Object> e = m(o);
            if (!(e.get("k") instanceof String kind)) { err("V-SYN-2", p, "node without k"); return null; }
            switch (kind) {
                case "const" -> {
                    members(e, p, Set.of("k", "type", "value"), Set.of());
                    String t = (String) e.get("type");
                    if (!"I".equals(t) && !"J".equals(t)) { err("V-CONST-1", p + "/type", "type " + t); return null; }
                    if (!(e.get("value") instanceof String v) || !v.matches("0|-?[1-9][0-9]*")) { err("V-CONST-1", p + "/value", "value " + e.get("value")); return t; }
                    Long x = parseLong(v);
                    if (x == null) { if (!v.equals("-9223372036854775808")) err("V-CONST-1", p + "/value", "out of range"); }
                    else if (t.equals("I") && (x < Integer.MIN_VALUE || x > Integer.MAX_VALUE)) err("V-CONST-1", p + "/value", "out of the range of I");
                    return t;
                }
                case "load" -> {
                    members(e, p, Set.of("k", "place"), Set.of());
                    if (!(e.get("place") instanceof Map)) { err("V-SYN-2", p + "/place", "place is not an object"); return null; }
                    Map<String, Object> pl = m(e.get("place"));
                    if (!"local".equals(pl.get("k"))) { err("V-KIND-1", p + "/place/k", "place kind " + pl.get("k")); return null; }
                    members(pl, p + "/place", Set.of("k", "name"), Set.of());
                    String name = (String) pl.get("name");
                    if (name == null || !typeOf.containsKey(name)) { err("V-USE-1", p + "/place/name", "load of " + name + " which is not declared"); return null; }
                    if (zParams.contains(name) && !(name.equals(copyOf) && p.endsWith("/value/arg"))) err("V-BOOL-1", p, "load of the Z parameter " + name + " outside its copy");
                    return typeOf.get(name);
                }
                case "unop" -> {
                    members(e, p, Set.of("k", "op", "arg"), Set.of());
                    String a = expr(e.get("arg"), p + "/arg");
                    String op = (String) e.get("op");
                    if ("ineg".equals(op)) { if (a != null && !a.equals("I")) err("V-TYPE-1", p, "ineg of " + a); return "I"; }
                    if ("lneg".equals(op)) { if (a != null && !a.equals("J")) err("V-TYPE-1", p, "lneg of " + a); return "J"; }
                    err("V-TYPE-1", p + "/op", "op " + op + " is not a unop");
                    return null;
                }
                case "conv" -> {
                    members(e, p, Set.of("k", "op", "arg"), Set.of());
                    String op = (String) e.get("op");
                    if (Set.of("i2b", "i2s", "i2c").contains(op)) { err("V-KIND-1", p + "/op", "reserved conv " + op); return null; }
                    String a = expr(e.get("arg"), p + "/arg");
                    switch (op == null ? "" : op) {
                        case "i2l" -> { if (a != null && !a.equals("I")) err("V-TYPE-1", p, "i2l of " + a); return "J"; }
                        case "l2i" -> { if (a != null && !a.equals("J")) err("V-TYPE-1", p, "l2i of " + a); return "I"; }
                        case "ofBool" -> { if (a != null && !a.equals("Z")) err("V-TYPE-1", p, "ofBool of " + a); return "I"; }
                        case "toBool" -> {
                            if (a != null && !a.equals("I")) err("V-TYPE-1", p, "toBool of " + a);
                            if (!"return".equals(stmtKind) || !p.endsWith("/value")) err("V-BOOL-1", p, "toBool outside the value of a return");
                            return "Z";
                        }
                        default -> { err("V-TYPE-1", p + "/op", "op " + op + " is not a conv"); return null; }
                    }
                }
                case "binop" -> {
                    members(e, p, Set.of("k", "op", "left", "right"), Set.of());
                    String lt = expr(e.get("left"), p + "/left"), rt = expr(e.get("right"), p + "/right");
                    String op = (String) e.get("op");
                    if (op == null) { err("V-TYPE-1", p + "/op", "no op"); return null; }
                    if (BIN_II.contains(op)) { if ((lt != null && !lt.equals("I")) || (rt != null && !rt.equals("I"))) err("V-TYPE-1", p, op + " of " + lt + " and " + rt); return "I"; }
                    if (BIN_JJ.contains(op)) { if ((lt != null && !lt.equals("J")) || (rt != null && !rt.equals("J"))) err("V-TYPE-1", p, op + " of " + lt + " and " + rt); return "J"; }
                    if (BIN_JI.contains(op)) { if ((lt != null && !lt.equals("J")) || (rt != null && !rt.equals("I"))) err("V-TYPE-1", p, op + " of " + lt + " and " + rt); return "J"; }
                    if (op.equals("lcmp")) { if ((lt != null && !lt.equals("J")) || (rt != null && !rt.equals("J"))) err("V-TYPE-2", p, "lcmp of " + lt + " and " + rt); return "I"; }
                    err("V-TYPE-1", p + "/op", "op " + op + " is not a binop");
                    return null;
                }
                case "cmp" -> { err("V-KIND-1", p + "/k", "cmp where an expression stands"); return null; }
                case "call" -> { err("V-KIND-1", p + "/k", "call where an expression stands"); return null; }
                default -> {
                    if (RESERVED_K.contains(kind)) err("V-KIND-1", p + "/k", "reserved construct " + kind);
                    else err("V-KIND-1", p + "/k", "unknown kind " + kind);
                    return null;
                }
            }
        }

        // ---- V-SYN-4 (a): depth

        static int depthOf(Object o) {
            if (!(o instanceof Map)) return 1;
            Map<String, Object> e = m(o);
            String kind = e.get("k") instanceof String s ? s : "";
            switch (kind) {
                case "const", "load" -> { return 1; }
                case "unop", "conv" -> { return 1 + depthOf(e.get("arg")); }
                case "binop", "cmp" -> { return 1 + Math.max(depthOf(e.get("left")), depthOf(e.get("right"))); }
                case "call" -> {
                    int d = 0;
                    if (e.get("args") instanceof List<?> args) for (Object a : args) d = Math.max(d, depthOf(a));
                    return 1 + d;
                }
                default -> { return 1; }
            }
        }

        void depth(Object o, String p) {
            int d = depthOf(o);
            if (d > N) err("V-SYN-4", p, "depth " + d);
        }

        // ---- V-DIV-1

        /** Every division node in the statement s (its value, divisor, cond, selector or args) has its check earlier in arr. */
        void divisions(List<Object> arr, int i, Map<String, Object> s, String sp) {
            List<Object[]> divs = new ArrayList<>();
            for (String key : List.of("value", "divisor", "cond", "selector")) if (s.containsKey(key)) collectDivisions(s.get(key), sp + "/" + key, divs);
            if ("call".equals(k(s)) && s.get("args") instanceof List<?> args) for (int q = 0; q < args.size(); q++) collectDivisions(args.get(q), sp + "/args/" + q, divs);
            for (Object[] d : divs) {
                Object right = m(d[0]).get("right");
                String rightText = Canonical.compact(right, "node");
                boolean found = false;
                for (int j = i - 1; j >= 0 && !found; j--) {
                    Map<String, Object> e = m(arr.get(j));
                    if ("check.divisor".equals(e.get("k")) && e.get("divisor") instanceof Map && Canonical.compact(e.get("divisor"), "node").equals(rightText)) {
                        boolean clean = true;
                        for (int q = j + 1; q < i; q++) if (writesAny(m(arr.get(q)), reads(right))) clean = false;
                        if (clean) found = true;
                    }
                }
                if (!found) err("V-DIV-1", (String) d[1], "division without a check of the same divisor earlier in the array");
            }
        }

        void collectDivisions(Object o, String p, List<Object[]> into) {
            if (!(o instanceof Map)) return;
            Map<String, Object> e = m(o);
            String kind = e.get("k") instanceof String s ? s : "";
            switch (kind) {
                case "binop" -> {
                    if (Set.of("idiv", "irem", "ldiv", "lrem").contains(String.valueOf(e.get("op")))) into.add(new Object[] {e, p});
                    collectDivisions(e.get("left"), p + "/left", into);
                    collectDivisions(e.get("right"), p + "/right", into);
                }
                case "cmp" -> { collectDivisions(e.get("left"), p + "/left", into); collectDivisions(e.get("right"), p + "/right", into); }
                case "unop", "conv" -> collectDivisions(e.get("arg"), p + "/arg", into);
                case "call" -> { if (e.get("args") instanceof List<?> args) for (int q = 0; q < args.size(); q++) collectDivisions(args.get(q), p + "/args/" + q, into); }
                default -> { }
            }
        }

        static Set<String> reads(Object o) {
            Set<String> r = new HashSet<>();
            readsInto(o, r);
            return r;
        }

        static void readsInto(Object o, Set<String> r) {
            if (!(o instanceof Map)) return;
            Map<String, Object> e = m(o);
            String kind = e.get("k") instanceof String s ? s : "";
            switch (kind) {
                case "load" -> { if (e.get("place") instanceof Map && m(e.get("place")).get("name") instanceof String n) r.add(n); }
                case "binop", "cmp" -> { readsInto(e.get("left"), r); readsInto(e.get("right"), r); }
                case "unop", "conv" -> readsInto(e.get("arg"), r);
                case "call" -> { if (e.get("args") instanceof List<?> args) for (Object a : args) readsInto(a, r); }
                default -> { }
            }
        }

        /** A statement writes a local when it assigns it or holds, at any depth (outlines included), a statement that does. */
        boolean writesAny(Map<String, Object> s, Set<String> names) {
            String kind = k(s);
            if (kind == null) return false;
            switch (kind) {
                case "assign" -> { return names.contains(s.get("local")); }
                case "if" -> { return arrWrites(s.get("then"), names) || arrWrites(s.get("else"), names); }
                case "switch" -> {
                    if (s.get("cases") instanceof List<?> cs) for (Object c : cs) if (arrWrites(m(c).get("body"), names)) return true;
                    return arrWrites(s.get("default"), names);
                }
                case "loop", "block" -> { return arrWrites(s.get("body"), names); }
                case "outlined" -> { return s.get("outline") instanceof Long id && outlineBodies.containsKey(id) && arrWrites(outlineBodies.get(id), names); }
                default -> { return false; }
            }
        }

        boolean arrWrites(Object arr, Set<String> names) {
            if (!(arr instanceof List<?> list)) return false;
            for (Object x : list) if (x instanceof Map && writesAny(m(x), names)) return true;
            return false;
        }

        // ---- 3.3: can complete normally

        boolean completes(List<Object> arr) {
            if (arr.isEmpty()) return true;
            return completes(m(arr.get(arr.size() - 1)));
        }

        boolean completes(Map<String, Object> s) {
            String kind = k(s);
            if (kind == null) return true;
            switch (kind) {
                case "break", "continue", "return" -> { return false; }
                case "if" -> { return completes(l(s.get("then"))) || completes(l(s.get("else"))); }
                case "switch" -> {
                    for (Object c : l(s.get("cases"))) if (completes(l(m(c).get("body")))) return true;
                    return completes(l(s.get("default")));
                }
                case "loop" -> { return breaksTo(l(s.get("body")), (Long) s.get("id")); }
                case "block" -> { return completes(l(s.get("body"))) || breaksTo(l(s.get("body")), (Long) s.get("id")); }
                case "outlined" -> { return !(s.get("outline") instanceof Long id) || !outlineBodies.containsKey(id) || completes(outlineBodies.get(id)); }
                default -> { return true; }
            }
        }

        /** A break of this label anywhere inside, outlines included. */
        boolean breaksTo(List<Object> arr, Long label) {
            if (label == null) return false;
            for (Object x : arr) {
                Map<String, Object> s = m(x);
                String kind = k(s);
                if (kind == null) continue;
                switch (kind) {
                    case "break" -> { if (label.equals(s.get("target"))) return true; }
                    case "if" -> { if (breaksTo(l(s.get("then")), label) || breaksTo(l(s.get("else")), label)) return true; }
                    case "switch" -> {
                        for (Object c : l(s.get("cases"))) if (breaksTo(l(m(c).get("body")), label)) return true;
                        if (breaksTo(l(s.get("default")), label)) return true;
                    }
                    case "loop", "block" -> { if (breaksTo(l(s.get("body")), label)) return true; }
                    case "outlined" -> { if (s.get("outline") instanceof Long id && outlineBodies.containsKey(id) && breaksTo(outlineBodies.get(id), label)) return true; }
                    default -> { }
                }
            }
            return false;
        }

        // ---- the second pass: V-USE-2, V-LBL-2, V-BODY-1, V-OUT-1 (reach)

        final class Flow {
            final String mp;
            final Set<Long> reached = new HashSet<>();
            final Map<Long, Integer> useCount = new HashMap<>();
            final Map<Long, Set<String>> breakSets = new HashMap<>();   // label -> intersection of the sets at its breaks
            final Set<Long> onStack = new HashSet<>();

            Flow(String mp) { this.mp = mp; }

            /** Returns the set after the array (null = ⊤). */
            Set<String> array(List<Object> arr, String p, Set<String> a, List<Long> loops, List<Long> blocks) {
                Set<String> cur = a;
                for (int i = 0; i < arr.size(); i++) {
                    Map<String, Object> s = m(arr.get(i));
                    if (i > 0 && !completes(m(arr.get(i - 1)))) err("V-BODY-1", p + "/" + i, "a statement follows one that cannot complete normally");
                    cur = stmt(s, p + "/" + i, cur, loops, blocks);
                }
                return cur;
            }

            Set<String> meet(Set<String> x, Set<String> y) {
                if (x == null) return y;
                if (y == null) return x;
                Set<String> r = new HashSet<>(x);
                r.retainAll(y);
                return r;
            }

            void loads(Object o, String p, Set<String> a) {
                if (a == null) return;   // ⊤: unreachable code reads nothing wrong
                for (String n : reads(o)) if (!paramNames.contains(n) && typeOf.containsKey(n) && !a.contains(n)) err("V-USE-2", p, "load of " + n + " which is not assigned on every path");
            }

            Set<String> stmt(Map<String, Object> s, String p, Set<String> a, List<Long> loops, List<Long> blocks) {
                String kind = k(s);
                if (kind == null) return a;
                switch (kind) {
                    case "assign" -> {
                        loads(s.get("value"), p + "/value", a);
                        if (a == null) return null;
                        Set<String> r = new HashSet<>(a);
                        if (s.get("local") instanceof String t) r.add(t);
                        return r;
                    }
                    case "check.divisor" -> { loads(s.get("divisor"), p + "/divisor", a); return a; }
                    case "call" -> { loads(s, p + "/args", a); return a; }
                    case "return" -> { loads(s.get("value"), p + "/value", a); return null; }
                    case "if" -> {
                        loads(s.get("cond"), p + "/cond", a);
                        Set<String> t = array(l(s.get("then")), p + "/then", a, loops, blocks);
                        Set<String> e = array(l(s.get("else")), p + "/else", a, loops, blocks);
                        return meet(t, e);
                    }
                    case "switch" -> {
                        loads(s.get("selector"), p + "/selector", a);
                        Set<String> r = null;
                        List<Object> cs = l(s.get("cases"));
                        for (int c = 0; c < cs.size(); c++) r = meet(r, array(l(m(cs.get(c)).get("body")), p + "/cases/" + c + "/body", a, loops, blocks));
                        return meet(r, array(l(s.get("default")), p + "/default", a, loops, blocks));
                    }
                    case "block" -> {
                        Long id = (Long) s.get("id");
                        List<Long> nb = new ArrayList<>(blocks); nb.add(id);
                        breakSets.remove(id);
                        Set<String> after = array(l(s.get("body")), p + "/body", a, loops, nb);
                        return breakSets.containsKey(id) ? meet(after, breakSets.get(id)) : after;
                    }
                    case "loop" -> {
                        Long id = (Long) s.get("id");
                        List<Long> nl = new ArrayList<>(loops); nl.add(id);
                        breakSets.remove(id);
                        array(l(s.get("body")), p + "/body", a, nl, blocks);
                        return breakSets.containsKey(id) ? breakSets.get(id) : null;
                    }
                    case "break" -> {
                        Long t = (Long) s.get("target");
                        if (t == null || (!loops.contains(t) && !blocks.contains(t))) err("V-LBL-2", p + "/target", "break of " + t + " which encloses it not");
                        else if (a != null) breakSets.merge(t, new HashSet<>(a), (x, y) -> { x.retainAll(y); return x; });
                        return null;
                    }
                    case "continue" -> {
                        Long t = (Long) s.get("target");
                        if (t == null || !loops.contains(t)) err("V-LBL-2", p + "/target", "continue of " + t + " which is no enclosing loop");
                        return null;
                    }
                    case "outlined" -> {
                        if (!(s.get("outline") instanceof Long id) || !outlineBodies.containsKey(id)) return a;
                        useCount.merge(id, 1, Integer::sum);
                        if (!onStack.add(id)) { err("V-OUT-1", p, "outline " + id + " contains itself"); return a; }
                        reached.add(id);
                        Set<String> r = array(outlineBodies.get(id), mp + "/outlines/" + id + "/body", a, loops, blocks);
                        onStack.remove(id);
                        return r;
                    }
                    default -> { return a; }
                }
            }
        }

        // ---- reasons

        void reasons(List<Object> rs, String p) {
            if (rs.isEmpty()) err("V-RSN-1", p, "no reason");
            Set<String> seen = new HashSet<>();
            Object[] prev = null;
            for (int i = 0; i < rs.size(); i++) {
                Map<String, Object> r = m(rs.get(i));
                String rp = p + "/" + i;
                members(r, rp, Set.of("code"), Set.of("detail", "at", "line"));
                String code = r.get("code") instanceof String c ? c : "";
                if (!code.matches("[A-Z][A-Z0-9_]*")) err("V-RSN-1", rp + "/code", "code " + code);
                if (r.containsKey("detail") && (!(r.get("detail") instanceof String d) || d.isEmpty() || d.chars().anyMatch(ch -> ch < 0x20 || ch == 0x7f))) err("V-RSN-1", rp + "/detail", "bad detail");
                if (r.containsKey("at") && (!(r.get("at") instanceof Long v) || v < 0 || v > 65535)) err("V-SYN-3", rp + "/at", "at " + r.get("at"));
                if (r.containsKey("line") && (!(r.get("line") instanceof Long v) || v < 1 || v > 65535)) err("V-SYN-3", rp + "/line", "line " + r.get("line"));
                if (!CODES.contains(code)) err("V-RSN-3", rp + "/code", "code " + code + " is not one of the eight (nor VERIFIER_CHOICE)");
                else if (DETAIL_REQUIRED.contains(code) != r.containsKey("detail")) err("V-RSN-3", rp, "detail " + (r.containsKey("detail") ? "present" : "absent") + " for " + code);
                if ((code.equals("UNKNOWN_EXTERNAL") || code.equals("IRREDUCIBLE_CFG")) && !r.containsKey("at")) err("V-RSN-4", rp, code + " without at");
                if (code.equals("UNKNOWN_EXTERNAL") && r.get("detail") instanceof String d && !idFits(d)) err("V-RSN-4", rp + "/detail", "detail is not a method id");
                String key = code + "\0" + r.get("detail") + "\0" + r.get("at");
                if (!seen.add(key)) err("V-RSN-2", rp, "reason twice");
                Object[] cur = {r.get("at"), code, r.get("detail")};
                if (prev != null && compareReasons(prev, cur) > 0) err("V-RSN-2", rp, "reasons out of order");
                prev = cur;
            }
        }

        static int compareReasons(Object[] x, Object[] y) {
            Long ax = (Long) x[0], ay = (Long) y[0];
            if ((ax == null) != (ay == null)) return ax == null ? -1 : 1;
            if (ax != null && !ax.equals(ay)) return Long.compare(ax, ay);
            int c = compareUtf8((String) x[1], (String) y[1]);
            if (c != 0) return c;
            String dx = (String) x[2], dy = (String) y[2];
            if ((dx == null) != (dy == null)) return dx == null ? -1 : 1;
            return dx == null ? 0 : compareUtf8(dx, dy);
        }
    }

    // ================================================================= section 4: meaning

    /** The interpreter: a run returns "ok <value>", "throws <class>" or "diverges". */
    public static final class Interp {
        public static final class Throws extends RuntimeException {
            public final String cls;
            Throws(String cls) { super(cls, null, false, false); this.cls = cls; }
        }
        public static final class Diverges extends RuntimeException {
            Diverges() { super("diverges", null, false, false); }
        }
        private static final int NORMAL = 0, BREAK = 1, CONTINUE = 2, RETURN = 3;
        private record C(int kind, long label, Object value) {}
        private static final C OK = new C(NORMAL, 0, null);

        final Map<String, Map<String, Object>> methods = new HashMap<>();
        /** The step budget of a run; an input it does not finish is "diverges" and is skipped. {@code -Dsteps=N}: the gate runs fewer (M2-R1). */
        public long maxSteps = Long.getLong("steps", 500_000), steps;
        public int maxDepth = 400, depth;

        public Interp(Map<String, Object> doc) {
            for (Object x : l(doc.get("methods"))) methods.put((String) m(x).get("id"), m(x));
        }

        public String run(String id, Object[] args) {
            steps = 0; depth = 0;
            try { return "ok " + invoke(id, args); }
            catch (Throws t) { return "throws " + t.cls; }
            catch (Diverges d) { return "diverges"; }
        }

        Object invoke(String id, Object[] args) {
            Map<String, Object> mm = methods.get(id);
            if (mm == null && rowModel(id)) { steps++; return jdkRow(id, args); }   // M5-T2c reviewer step: a linked JDK row (7.2); M6-F1b: M6's rows
            if (mm == null || mm.containsKey("refused")) throw new IllegalStateException("call of a method that is not lifted: " + id);
            if (++depth > maxDepth) throw new Diverges();
            Map<String, Object> st = new HashMap<>();
            List<Object> params = l(mm.get("params"));
            for (int i = 0; i < params.size(); i++) st.put((String) m(params.get(i)).get("name"), args[i]);
            C c = array(l(mm.get("body")), st, mm);
            depth--;
            if (c.kind != RETURN) throw new IllegalStateException("a run of " + id + " ended without a return");
            return c.value;
        }

        C array(List<Object> stmts, Map<String, Object> st, Map<String, Object> mm) {
            for (Object s : stmts) {
                C c = stmt(m(s), st, mm);
                if (c.kind != NORMAL) return c;
            }
            return OK;
        }

        C stmt(Map<String, Object> s, Map<String, Object> st, Map<String, Object> mm) {
            if (++steps > maxSteps) throw new Diverges();
            switch (k(s)) {
                case "assign" -> {
                    Map<String, Object> v = m(s.get("value"));
                    st.put((String) s.get("local"), "call".equals(v.get("k")) ? call(v, st) : eval(v, st));
                    return OK;
                }
                case "check.divisor" -> {
                    Object d = eval(s.get("divisor"), st);
                    if (d instanceof Integer i ? i == 0 : (Long) d == 0L) throw new Throws("java.lang.ArithmeticException");
                    return OK;
                }
                case "return" -> { return new C(RETURN, 0, eval(s.get("value"), st)); }
                case "call" -> { call(s, st); return OK; }
                case "if" -> { return array(l(cond(m(s.get("cond")), st) ? s.get("then") : s.get("else")), st, mm); }
                case "switch" -> {
                    int sel = (Integer) eval(s.get("selector"), st);
                    for (Object c : l(s.get("cases"))) for (Object key : l(m(c).get("keys"))) if (Integer.parseInt((String) key) == sel) return array(l(m(c).get("body")), st, mm);
                    return array(l(s.get("default")), st, mm);
                }
                case "loop" -> {
                    long id = (Long) s.get("id");
                    while (true) {
                        if (++steps > maxSteps) throw new Diverges();   // an iteration counts: a loop with an empty body diverges
                        C c = array(l(s.get("body")), st, mm);
                        if (c.kind == NORMAL || (c.kind == CONTINUE && c.label == id)) continue;
                        if (c.kind == BREAK && c.label == id) return OK;
                        return c;
                    }
                }
                case "block" -> {
                    long id = (Long) s.get("id");
                    C c = array(l(s.get("body")), st, mm);
                    return c.kind == BREAK && c.label == id ? OK : c;
                }
                case "break" -> { return new C(BREAK, (Long) s.get("target"), null); }
                case "continue" -> { return new C(CONTINUE, (Long) s.get("target"), null); }
                case "outlined" -> {
                    long id = (Long) s.get("outline");
                    for (Object o : l(mm.get("outlines"))) if ((Long) m(o).get("id") == id) return array(l(m(o).get("body")), st, mm);
                    throw new IllegalStateException("no outline " + id);
                }
                default -> throw new IllegalStateException("statement " + k(s));
            }
        }

        Object call(Map<String, Object> c, Map<String, Object> st) {
            List<Object> args = l(c.get("args"));
            Object[] vs = new Object[args.size()];
            for (int i = 0; i < vs.length; i++) vs[i] = eval(args.get(i), st);
            Object r = invoke((String) c.get("target"), vs);
            return r instanceof Boolean b ? (b ? 1 : 0) : r;   // a Z return is read as I
        }

        boolean cond(Map<String, Object> c, Map<String, Object> st) {
            int a = (Integer) eval(c.get("left"), st), b = (Integer) eval(c.get("right"), st);
            return switch ((String) c.get("op")) {
                case "icmpeq" -> a == b; case "icmpne" -> a != b; case "icmplt" -> a < b;
                case "icmpge" -> a >= b; case "icmpgt" -> a > b; case "icmple" -> a <= b;
                default -> throw new IllegalStateException("cmp " + c.get("op"));
            };
        }

        static Object eval(Object o, Map<String, Object> st) {
            Map<String, Object> e = m(o);
            switch (k(e)) {
                case "const": return e.get("type").equals("I") ? (Object) Integer.parseInt((String) e.get("value")) : (Object) Long.parseLong((String) e.get("value"));
                case "load": {
                    String name = (String) m(e.get("place")).get("name");
                    if (!st.containsKey(name)) throw new IllegalStateException("load of " + name + " which holds nothing");
                    return st.get(name);
                }
                case "unop": {
                    Object a = eval(e.get("arg"), st);
                    return switch ((String) e.get("op")) { case "ineg" -> -(Integer) a; case "lneg" -> -(Long) a; default -> throw new IllegalStateException("unop " + e.get("op")); };
                }
                case "conv": {
                    Object a = eval(e.get("arg"), st);
                    return switch ((String) e.get("op")) {
                        case "i2l" -> (long) (Integer) a;
                        case "l2i" -> (int) (long) (Long) a;
                        case "ofBool" -> ((Boolean) a) ? 1 : 0;
                        case "toBool" -> ((Integer) a & 1) == 1;
                        default -> throw new IllegalStateException("conv " + e.get("op"));
                    };
                }
                case "binop": {
                    Object lv = eval(e.get("left"), st), rv = eval(e.get("right"), st);
                    String op = (String) e.get("op");
                    if (op.equals("lcmp")) return Long.compare((Long) lv, (Long) rv);
                    if (op.startsWith("i")) {
                        int x = (Integer) lv, y = (Integer) rv;
                        return switch (op) {
                            case "iadd" -> x + y; case "isub" -> x - y; case "imul" -> x * y;
                            case "idiv" -> { if (y == 0) throw new IllegalStateException("idiv by zero reached"); yield x / y; }
                            case "irem" -> { if (y == 0) throw new IllegalStateException("irem by zero reached"); yield x % y; }
                            case "iand" -> x & y; case "ior" -> x | y; case "ixor" -> x ^ y;
                            case "ishl" -> x << y; case "ishr" -> x >> y; case "iushr" -> x >>> y;
                            default -> throw new IllegalStateException("binop " + op);
                        };
                    }
                    long x = (Long) lv;
                    if (op.equals("lshl") || op.equals("lshr") || op.equals("lushr")) {
                        int y = (Integer) rv;
                        return switch (op) { case "lshl" -> x << y; case "lshr" -> x >> y; default -> x >>> y; };
                    }
                    long y = (Long) rv;
                    return switch (op) {
                        case "ladd" -> x + y; case "lsub" -> x - y; case "lmul" -> x * y;
                        case "ldiv" -> { if (y == 0) throw new IllegalStateException("ldiv by zero reached"); yield x / y; }
                        case "lrem" -> { if (y == 0) throw new IllegalStateException("lrem by zero reached"); yield x % y; }
                        case "land" -> x & y; case "lor" -> x | y; case "lxor" -> x ^ y;
                        default -> throw new IllegalStateException("binop " + op);
                    };
                }
                default: throw new IllegalStateException("expr " + k(e));
            }
        }
    }

    // ================================================================= the JVM as the judge

    static final long[] EDGES = {0, 1, -1, 2, -2, 3, 5, 7, 10, 12, 31, 32, 33, 63, 64, 65, 100, 127, 128, 255, 256, 1000, 32767, 65536,
        Integer.MAX_VALUE, Integer.MIN_VALUE, (long) Integer.MAX_VALUE + 1, (long) Integer.MIN_VALUE - 1, 4294967296L, Long.MAX_VALUE, Long.MIN_VALUE};

    /** Jars or directories the JVM of {@link #compare} sees beside the classes: the pinned kotlin-stdlib for a kotlinc fixture whose closure reaches it (M2-T6a review). */
    public static List<Path> extraClassPath = new ArrayList<>();

    /** Compares the interpreter with the JVM on every lifted method of the document; returns the problems (empty = agreement). */
    public static List<String> compare(Map<String, Object> doc, Path classes, int limit, long seed, long[] bound) throws Exception {
        return compare(doc, classes, limit, seed, id -> bound == null ? Map.of() : Map.of("*", bound));
    }

    /**
     * Compares with per-method bounds (docs/fixture-format.md 9.2): {@code bounds.apply(id)} maps a parameter name, {@code #<i>}
     * or {@code *} (every parameter) to {@code {lo, hi}}.
     */
    public static List<String> compare(Map<String, Object> doc, Path classes, int limit, long seed, java.util.function.Function<String, Map<String, long[]>> bounds) throws Exception {
        List<String> problems = new ArrayList<>();
        Interp interp = new Interp(doc);
        int runs = 0;
        List<java.net.URL> urls = new ArrayList<>();
        urls.add(classes.toUri().toURL());
        for (Path p : extraClassPath) urls.add(p.toUri().toURL());
        try (URLClassLoader cl = new URLClassLoader(urls.toArray(new java.net.URL[0]), null)) {
            for (Object x : l(doc.get("methods"))) {
                Map<String, Object> mm = m(x);
                if (mm.containsKey("refused")) continue;
                String id = (String) mm.get("id");
                String cname = id.substring(0, id.indexOf('#')), rest = id.substring(id.indexOf('#') + 1);
                String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
                Class<?> c = Class.forName(cname, true, cl);
                Method jm = null;
                for (Method mth : c.getDeclaredMethods()) if (mth.getName().equals(name) && descriptor(mth).equals(desc)) jm = mth;
                if (jm == null) { problems.add(id + ": no such method in the class"); continue; }
                jm.setAccessible(true);
                Random rnd = new Random(seed);
                Map<String, long[]> bs = bounds.apply(id);
                List<Object> ps = l(mm.get("params"));
                long[][] perParam = new long[ps.size()][];
                for (int i = 0; i < ps.size(); i++) {
                    String pn = (String) m(ps.get(i)).get("name");
                    perParam[i] = bs.containsKey(pn) ? bs.get(pn) : bs.containsKey("#" + i) ? bs.get("#" + i) : bs.get("*");
                }
                for (Object[] args : inputs(desc, rnd, limit, perParam)) {
                    // the model first: it is bounded (steps, depth), and an input it cannot finish is skipped on both sides
                    String model = interp.run(id, args.clone());
                    if (model.equals("diverges")) continue;
                    runs++;
                    String jvm = jvm(jm, args);
                    if (jvm == null) continue;   // a stack overflow, or the JVM did not answer within the budget
                    if (!jvm.equals(model) && problems.size() < 8) problems.add(id + " " + Arrays.toString(args) + ": jvm " + jvm + ", model " + model);
                }
            }
        }
        if (problems.isEmpty()) problems.add("agree:" + runs);
        return problems;
    }

    /** The JVM's outcome, or null when it overflows the stack or does not answer in 10 s (the model finished, so this is a safety net). */
    static String jvm(Method jm, Object[] args) throws Exception {
        final String[] result = new String[1];
        Thread t = new Thread(() -> {
            try { result[0] = "ok " + jm.invoke(null, args); }
            catch (InvocationTargetException ite) { result[0] = ite.getCause() instanceof StackOverflowError ? null : "throws " + ite.getCause().getClass().getName(); }
            catch (Exception e) { result[0] = "error " + e; }
        }, "jvm-judge");
        t.setDaemon(true);
        t.start();
        t.join(10_000);
        if (t.isAlive()) { System.out.println("note: the JVM did not answer within 10 s for " + jm.getName() + Arrays.toString(args) + "; skipped"); return null; }
        return result[0];
    }

    static String descriptor(Method mth) {
        StringBuilder sb = new StringBuilder("(");
        for (Class<?> p : mth.getParameterTypes()) sb.append(desc(p));
        return sb.append(')').append(desc(mth.getReturnType())).toString();
    }

    static String desc(Class<?> c) {
        if (c == int.class) return "I"; if (c == long.class) return "J"; if (c == boolean.class) return "Z"; if (c == void.class) return "V";
        if (c == byte.class) return "B"; if (c == short.class) return "S"; if (c == char.class) return "C"; if (c == float.class) return "F"; if (c == double.class) return "D";
        return c.isArray() ? c.getName().replace('.', '/') : "L" + c.getName().replace('.', '/') + ";";
    }

    static List<Object[]> inputs(String desc, Random rnd, int limit, long[][] bounds) {
        List<String> ts = Validator.argTypes(desc);
        List<Object[]> choices = new ArrayList<>();
        for (int i = 0; i < ts.size(); i++) {
            String t = ts.get(i);
            long[] bound = bounds == null || i >= bounds.length ? null : bounds[i];
            List<Object> vs = new ArrayList<>();
            if (t.equals("Z")) { vs.add(false); vs.add(true); }
            else {
                for (long v : EDGES) if (bound == null || (v >= bound[0] && v <= bound[1])) vs.add(t.equals("I") ? (Object) (int) v : (Object) v);
                if (bound != null) for (long v : new long[] {bound[0], bound[0] + 1, bound[1] - 1, bound[1]}) vs.add(t.equals("I") ? (Object) (int) v : (Object) v);
                for (int q = 0; q < 6; q++) {
                    long v = bound == null ? rnd.nextLong() : bound[0] + (long) (rnd.nextDouble() * (bound[1] - bound[0] + 1));
                    vs.add(t.equals("I") ? (Object) (int) v : (Object) v);
                }
            }
            choices.add(vs.toArray());
        }
        long total = 1;
        for (Object[] c : choices) { total *= c.length; if (total > 1_000_000) break; }
        List<Object[]> out = new ArrayList<>();
        if (total <= limit) product(choices, 0, new Object[ts.size()], out);
        else for (int i = 0; i < limit; i++) {
            Object[] a = new Object[ts.size()];
            for (int q = 0; q < a.length; q++) a[q] = choices.get(q)[rnd.nextInt(choices.get(q).length)];
            out.add(a);
        }
        return out;
    }

    static void product(List<Object[]> cs, int i, Object[] cur, List<Object[]> out) {
        if (i == cs.size()) { out.add(cur.clone()); return; }
        for (Object v : cs.get(i)) { cur[i] = v; product(cs, i + 1, cur, out); }
    }

    // ================================================================= utilities

    public static String readUtf8(Path p) throws java.io.IOException { return new String(Files.readAllBytes(p), StandardCharsets.UTF_8); }

    /** The first differing line of two texts, for messages. */
    public static String firstDiff(String want, String got) {
        String[] w = want.split("\n", -1), g = got.split("\n", -1);
        int i = 0;
        while (i < w.length && i < g.length && w[i].equals(g[i])) i++;
        return "line " + (i + 1) + ":\n   want: " + (i < w.length ? w[i] : "<end>") + "\n   got:  " + (i < g.length ? g[i] : "<end>");
    }

    /** JSON pointer patching (section 10's `set`, `delete`, `insert`), for the patches of 10 and 10a. */
    public static void patch(Object doc, String op, String pointer, Object value) {
        String[] parts = pointer.substring(1).split("/");
        Object cur = doc;
        for (int i = 0; i < parts.length - 1; i++) cur = cur instanceof List<?> list ? list.get(Integer.parseInt(parts[i])) : m(cur).get(parts[i]);
        String last = parts[parts.length - 1];
        switch (op) {
            case "set" -> { if (cur instanceof List<?>) l(cur).set(Integer.parseInt(last), value); else m(cur).put(last, value); }
            case "delete" -> { if (cur instanceof List<?>) l(cur).remove(Integer.parseInt(last)); else m(cur).remove(last); }
            case "insert" -> l(cur).add(Integer.parseInt(last), value);
            default -> throw new IllegalArgumentException(op);
        }
    }

}
