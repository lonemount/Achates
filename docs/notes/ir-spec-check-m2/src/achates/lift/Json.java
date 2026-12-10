package achates.lift;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Scratch JSON model for the M2 spec check: objects are LinkedHashMap, arrays ArrayList, integers Long, strings String. */
final class Json {
    private Json() {}

    static Map<String, Object> o(Object... kv) {
        LinkedHashMap<String, Object> m = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) {
            if (kv[i + 1] != null) {
                m.put((String) kv[i], kv[i + 1]);
            }
        }
        return m;
    }

    static List<Object> a(Object... xs) {
        return new ArrayList<>(List.of(xs));
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> m(Object x) {
        return (Map<String, Object>) x;
    }

    @SuppressWarnings("unchecked")
    static List<Object> l(Object x) {
        return (List<Object>) x;
    }

    static String k(Object node) {
        return (String) m(node).get("k");
    }

    // ---- reader (strict enough for the canonical documents of the spec) ----

    static Object parse(String text) {
        P p = new P(text);
        p.ws();
        Object v = p.value();
        p.ws();
        if (p.i != text.length()) {
            throw new IllegalArgumentException("trailing text at " + p.i);
        }
        return v;
    }

    private static final class P {
        final String s;
        int i;

        P(String s) {
            this.s = s;
        }

        void ws() {
            while (i < s.length() && " \n\t\r".indexOf(s.charAt(i)) >= 0) {
                i++;
            }
        }

        Object value() {
            char c = s.charAt(i);
            if (c == '{') {
                i++;
                LinkedHashMap<String, Object> m = new LinkedHashMap<>();
                ws();
                if (s.charAt(i) == '}') {
                    i++;
                    return m;
                }
                while (true) {
                    ws();
                    String key = str();
                    ws();
                    expect(':');
                    ws();
                    if (m.put(key, value()) != null) {
                        throw new IllegalArgumentException("duplicate member " + key);
                    }
                    ws();
                    if (s.charAt(i) == ',') {
                        i++;
                        continue;
                    }
                    expect('}');
                    return m;
                }
            }
            if (c == '[') {
                i++;
                ArrayList<Object> a = new ArrayList<>();
                ws();
                if (s.charAt(i) == ']') {
                    i++;
                    return a;
                }
                while (true) {
                    ws();
                    a.add(value());
                    ws();
                    if (s.charAt(i) == ',') {
                        i++;
                        continue;
                    }
                    expect(']');
                    return a;
                }
            }
            if (c == '"') {
                return str();
            }
            if (s.startsWith("true", i)) {
                i += 4;
                return Boolean.TRUE;
            }
            if (s.startsWith("false", i)) {
                i += 5;
                return Boolean.FALSE;
            }
            int j = i;
            if (s.charAt(j) == '-') {
                j++;
            }
            while (j < s.length() && Character.isDigit(s.charAt(j))) {
                j++;
            }
            if (j == i) {
                throw new IllegalArgumentException("bad value at " + i);
            }
            long v = Long.parseLong(s.substring(i, j));
            i = j;
            return v;
        }

        void expect(char c) {
            if (s.charAt(i) != c) {
                throw new IllegalArgumentException("expected " + c + " at " + i);
            }
            i++;
        }

        String str() {
            expect('"');
            StringBuilder sb = new StringBuilder();
            while (s.charAt(i) != '"') {
                char c = s.charAt(i++);
                if (c == '\\') {
                    char e = s.charAt(i++);
                    switch (e) {
                        case '"' -> sb.append('"');
                        case '\\' -> sb.append('\\');
                        case 'u' -> {
                            sb.append((char) Integer.parseInt(s.substring(i, i + 4), 16));
                            i += 4;
                        }
                        default -> throw new IllegalArgumentException("bad escape " + e);
                    }
                } else {
                    sb.append(c);
                }
            }
            i++;
            return sb.toString();
        }
    }

    // ---- canonical writer: spec section 9 ----

    static final java.util.Set<String> COMPOUND = java.util.Set.of("if", "switch", "loop", "block");

    static String write(Map<String, Object> doc) {
        StringBuilder sb = new StringBuilder();
        expandedObject(sb, 0, doc, (key, v, ind) -> {
            if (key.equals("methods")) {
                expandedArray(sb, ind, l(v), (e, i2) -> writeMethod(sb, i2, m(e)));
            } else {
                compact(sb, v);
            }
        });
        sb.append('\n');
        return sb.toString();
    }

    private interface Member {
        void write(String key, Object v, int ind);
    }

    private interface Elem {
        void write(Object e, int ind);
    }

    private static void indent(StringBuilder sb, int n) {
        sb.append("  ".repeat(n));
    }

    private static void expandedObject(StringBuilder sb, int ind, Map<String, Object> m, Member w) {
        sb.append("{\n");
        int n = 0;
        for (var e : m.entrySet()) {
            indent(sb, ind + 1);
            sb.append('"').append(e.getKey()).append("\": ");
            w.write(e.getKey(), e.getValue(), ind + 1);
            if (++n < m.size()) {
                sb.append(',');
            }
            sb.append('\n');
        }
        indent(sb, ind);
        sb.append('}');
    }

    private static void expandedArray(StringBuilder sb, int ind, List<Object> a, Elem w) {
        if (a.isEmpty()) {
            sb.append("[]");
            return;
        }
        sb.append("[\n");
        for (int i = 0; i < a.size(); i++) {
            indent(sb, ind + 1);
            w.write(a.get(i), ind + 1);
            if (i + 1 < a.size()) {
                sb.append(',');
            }
            sb.append('\n');
        }
        indent(sb, ind);
        sb.append(']');
    }

    private static void writeMethod(StringBuilder sb, int ind, Map<String, Object> m) {
        expandedObject(sb, ind, m, (key, v, i2) -> {
            switch (key) {
                case "params", "locals", "refused" -> expandedArray(sb, i2, l(v), (e, i3) -> compact(sb, e));
                case "body" -> writeStmts(sb, i2, l(v));
                case "outlines" -> expandedArray(sb, i2, l(v), (e, i3) -> expandedObject(sb, i3, m(e), (k4, v4, i4) -> {
                    if (k4.equals("body")) {
                        writeStmts(sb, i4, l(v4));
                    } else {
                        compact(sb, v4);
                    }
                }));
                default -> compact(sb, v);
            }
        });
    }

    static void writeStmts(StringBuilder sb, int ind, List<Object> stmts) {
        expandedArray(sb, ind, stmts, (e, i2) -> writeStmt(sb, i2, m(e)));
    }

    private static void writeStmt(StringBuilder sb, int ind, Map<String, Object> s) {
        String kind = k(s);
        if (!COMPOUND.contains(kind)) {
            compact(sb, s);
            return;
        }
        expandedObject(sb, ind, s, (key, v, i2) -> {
            switch (key) {
                case "then", "else", "body", "default" -> writeStmts(sb, i2, l(v));
                case "cases" -> expandedArray(sb, i2, l(v), (c, i3) -> expandedObject(sb, i3, m(c), (k4, v4, i4) -> {
                    if (k4.equals("body")) {
                        writeStmts(sb, i4, l(v4));
                    } else {
                        compact(sb, v4);
                    }
                }));
                default -> compact(sb, v);
            }
        });
    }

    static void compact(StringBuilder sb, Object v) {
        if (v instanceof Map<?, ?> m) {
            sb.append('{');
            int n = 0;
            for (var e : m.entrySet()) {
                if (n++ > 0) {
                    sb.append(',');
                }
                sb.append('"').append(e.getKey()).append("\":");
                compact(sb, e.getValue());
            }
            sb.append('}');
        } else if (v instanceof List<?> a) {
            sb.append('[');
            for (int i = 0; i < a.size(); i++) {
                if (i > 0) {
                    sb.append(',');
                }
                compact(sb, a.get(i));
            }
            sb.append(']');
        } else if (v instanceof String s) {
            sb.append('"');
            for (int i = 0; i < s.length(); i++) {
                char c = s.charAt(i);
                if (c == '"') {
                    sb.append("\\\"");
                } else if (c == '\\') {
                    sb.append("\\\\");
                } else if (c < 0x20) {
                    sb.append(String.format("\\u%04x", (int) c));
                } else {
                    sb.append(c);
                }
            }
            sb.append('"');
        } else {
            sb.append(v);
        }
    }

    static boolean compactEquals(Object a, Object b) {
        StringBuilder x = new StringBuilder();
        StringBuilder y = new StringBuilder();
        compact(x, a);
        compact(y, b);
        return x.toString().equals(y.toString());
    }

    /** Nesting of objects and arrays, the root being level 1. */
    static int nesting(Object v) {
        if (v instanceof Map<?, ?> m) {
            int d = 0;
            for (Object x : m.values()) {
                d = Math.max(d, nesting(x));
            }
            return 1 + d;
        }
        if (v instanceof List<?> a) {
            int d = 0;
            for (Object x : a) {
                d = Math.max(d, nesting(x));
            }
            return 1 + d;
        }
        return 0;
    }
}
