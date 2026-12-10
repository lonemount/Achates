package review;

import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

/**
 * A second canonical writer, from docs/ir-spec.md section 9 alone (rules 1 to 5: text, numbers, strings, the member
 * order table, the expanded and compact layout), over the tree that Json2 read. It knows nothing of the records of
 * frontend/ir. The review compares its bytes with IrWriter's on every valid document (goldens, the spec's examples, the
 * reviewers' expected documents, random documents) and, for a canonical source, with the source bytes.
 *
 * Expanded, and nothing else: the document; the methods array; each method; each of params, locals, body, refused and
 * outlines when it is not empty; each outline; each if, switch, loop and block with each of its statement arrays (then,
 * else, body, default) when it is not empty; and in a switch, cases when it is not empty and each case with its body when
 * that is not empty. An expanded array has each element on its own line; an expanded object each member on its own line
 * as "key": value; two spaces of indentation per enclosing expanded container; an empty array is [].
 */
public final class Canon2 {
    private Canon2() {}

    /** The member order of rule 4, by the kind of the object; the statements that are expanded carry their own order below. */
    private static final Map<String, List<String>> ORDER = Map.ofEntries(
            Map.entry("const", List.of("k", "type", "value")),
            Map.entry("load", List.of("k", "place")),
            Map.entry("unop", List.of("k", "op", "arg")),
            Map.entry("conv", List.of("k", "op", "arg")),
            Map.entry("binop", List.of("k", "op", "left", "right")),
            Map.entry("cmp", List.of("k", "op", "left", "right")),
            Map.entry("nullcmp", List.of("k", "op", "arg")),
            Map.entry("alen", List.of("k", "array")),
            Map.entry("newarray", List.of("k", "type", "length")),
            Map.entry("multianewarray", List.of("k", "type", "lengths")),
            Map.entry("test", List.of("k", "class", "arg")), // M6 (3.2.4: exactly k, class, arg in that order; M6-T4b reviewer step)
            Map.entry("local", List.of("k", "name")),
            Map.entry("elem", List.of("k", "array", "index")),
            Map.entry("field", List.of("k", "base", "class", "name")),
            Map.entry("static", List.of("k", "class", "name", "type")), // M5 (3.1; rule 4's row, since M5-T1b's reviewer step)
            Map.entry("new", List.of("k", "class")),
            Map.entry("throw", List.of("k", "class", "line")),
            Map.entry("call", List.of("k", "target", "args", "dispatch", "line")),
            Map.entry("assign", List.of("k", "local", "value", "narrow", "line")), // M6 (3.3: narrow after value and before line; M6-T4b reviewer step)
            Map.entry("check.divisor", List.of("k", "divisor", "line")),
            Map.entry("return", List.of("k", "value", "line")),
            Map.entry("store", List.of("k", "place", "value", "line")),
            Map.entry("check.nonnull", List.of("k", "place", "line")),
            Map.entry("check.index", List.of("k", "array", "index", "line")),
            Map.entry("check.newsize", List.of("k", "length", "line")),
            Map.entry("break", List.of("k", "target")),
            Map.entry("continue", List.of("k", "target")),
            Map.entry("outlined", List.of("k", "outline")));
    // M6 (2.3, section 9 rule 4's param row; M6-T3b's step after the dry run): `kind` last, absent for an ordinary parameter and otherwise exactly
    // "marker" (checked where params are written)
    private static final List<String> PARAM = List.of("name", "type", "nullable", "unsigned", "kind");
    private static final List<String> RET = List.of("type", "nullable", "unsigned");
    private static final List<String> LOCAL = List.of("name", "type");
    private static final List<String> REASON = List.of("code", "detail", "at", "line");
    private static final List<String> FIELD = List.of("name", "type", "final", "nullable", "unsigned");
    // M5 (2.7, rule 4's rows; since M5-T1b's reviewer step): a constant record, scalar or array, and an array node. Rule 5 names none of them, and
    // not the constants array either, so the member is written compact after the expanded methods and classes
    private static final List<String> SCALAR_CONSTANT = List.of("class", "name", "type", "value");
    private static final List<String> ARRAY_CONSTANT = List.of("class", "name", "type", "root", "arrays");
    private static final List<String> CONSTANT_NODE = List.of("id", "type", "elements");

    public static byte[] write(Json2.Node root) {
        StringBuilder sb = new StringBuilder();
        Json2.Obj doc = obj(root);
        sb.append("{\n");
        sb.append(ind(1)).append("\"schema\": ");
        str(sb, ((Json2.Str) member(doc, "schema")).value());
        sb.append(",\n");
        sb.append(ind(1)).append("\"methods\": ");
        List<Json2.Node> methods = ((Json2.Arr) member(doc, "methods")).items();
        expandedArr(sb, methods, 1, Canon2::method);
        check(doc, List.of("schema", "methods", "classes", "constants"));
        if (doc.members().containsKey("classes")) {
            sb.append(",\n");
            sb.append(ind(1)).append("\"classes\": ");
            expandedArr(sb, ((Json2.Arr) member(doc, "classes")).items(), 1, Canon2::classRecord);
        }
        if (doc.members().containsKey("constants")) {
            sb.append(",\n");
            sb.append(ind(1)).append("\"constants\": [");
            List<Json2.Node> cs = ((Json2.Arr) member(doc, "constants")).items();
            for (int i = 0; i < cs.size(); i++) {
                if (i > 0) {
                    sb.append(',');
                }
                Json2.Obj c = obj(cs.get(i));
                if (c.members().containsKey("value")) {
                    compactObj(sb, c, SCALAR_CONSTANT);
                    continue;
                }
                check(c, ARRAY_CONSTANT);
                sb.append('{');
                for (String key : List.of("class", "name", "type", "root")) {
                    sb.append(key.equals("class") ? "" : ",").append('"').append(key).append("\":");
                    compact(sb, member(c, key));
                }
                sb.append(",\"arrays\":[");
                List<Json2.Node> nodes = ((Json2.Arr) member(c, "arrays")).items();
                for (int j = 0; j < nodes.size(); j++) {
                    if (j > 0) {
                        sb.append(',');
                    }
                    compactObj(sb, obj(nodes.get(j)), CONSTANT_NODE);
                }
                sb.append("]}");
            }
            sb.append(']');
        }
        sb.append("\n}\n");
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    interface Elem {
        void write(StringBuilder sb, Json2.Node n, int depth);
    }

    private static String ind(int d) {
        return "  ".repeat(d);
    }

    private static void expandedArr(StringBuilder sb, List<Json2.Node> items, int depth, Elem elem) {
        if (items.isEmpty()) {
            sb.append("[]");
            return;
        }
        sb.append("[\n");
        for (int i = 0; i < items.size(); i++) {
            sb.append(ind(depth + 1));
            elem.write(sb, items.get(i), depth + 1);
            sb.append(i + 1 < items.size() ? ",\n" : "\n");
        }
        sb.append(ind(depth)).append(']');
    }

    private static void method(StringBuilder sb, Json2.Node n, int depth) {
        Json2.Obj m = obj(n);
        sb.append("{\n");
        key(sb, depth + 1, "id");
        str(sb, ((Json2.Str) member(m, "id")).value());
        sb.append(",\n");
        key(sb, depth + 1, "compiler");
        str(sb, ((Json2.Str) member(m, "compiler")).value());
        if (m.members().containsKey("refused")) {
            check(m, List.of("id", "compiler", "refused"));
            sb.append(",\n");
            key(sb, depth + 1, "refused");
            expandedArr(sb, ((Json2.Arr) member(m, "refused")).items(), depth + 1, (b, x, d) -> compactObj(b, obj(x), REASON));
        } else {
            check(m, List.of("id", "compiler", "params", "ret", "locals", "body", "outlines"));
            sb.append(",\n");
            key(sb, depth + 1, "params");
            expandedArr(sb, ((Json2.Arr) member(m, "params")).items(), depth + 1, (b, x, d) -> param(b, obj(x)));
            sb.append(",\n");
            key(sb, depth + 1, "ret");
            compactObj(sb, obj(member(m, "ret")), RET);
            sb.append(",\n");
            key(sb, depth + 1, "locals");
            expandedArr(sb, ((Json2.Arr) member(m, "locals")).items(), depth + 1, (b, x, d) -> compactObj(b, obj(x), LOCAL));
            sb.append(",\n");
            key(sb, depth + 1, "body");
            statements(sb, ((Json2.Arr) member(m, "body")).items(), depth + 1);
            if (m.members().containsKey("outlines")) {
                sb.append(",\n");
                key(sb, depth + 1, "outlines");
                expandedArr(sb, ((Json2.Arr) member(m, "outlines")).items(), depth + 1, (b, x, d) -> {
                    Json2.Obj o = obj(x);
                    check(o, List.of("id", "body"));
                    b.append("{\n");
                    key(b, d + 1, "id");
                    b.append(((Json2.Int) member(o, "id")).value());
                    b.append(",\n");
                    key(b, d + 1, "body");
                    statements(b, ((Json2.Arr) member(o, "body")).items(), d + 1);
                    b.append('\n').append(ind(d)).append('}');
                });
            }
        }
        sb.append('\n').append(ind(depth)).append('}');
    }

    /** A param (rule 4): compact, `kind` after `unsigned` when present, and then the string "marker" and nothing else. */
    private static void param(StringBuilder sb, Json2.Obj p) {
        Json2.Node k = p.members().get("kind");
        if (k != null && !(k instanceof Json2.Str s && s.value().equals("marker"))) {
            throw new IllegalArgumentException("a param whose kind is not the string \"marker\"");
        }
        compactObj(sb, p, PARAM);
    }

    /** A class record (2.6, section 9 rule 5): an expanded object, name, kind, super, and fields expanded when not empty, each field compact. */
    private static void classRecord(StringBuilder sb, Json2.Node n, int depth) {
        Json2.Obj c = obj(n);
        check(c, List.of("name", "kind", "super", "fields", "sealed", "permitted"));   // M6 (2.6.1: two further members after fields, in this order; M6-T4b reviewer step)
        sb.append("{\n");
        key(sb, depth + 1, "name");
        str(sb, ((Json2.Str) member(c, "name")).value());
        sb.append(",\n");
        key(sb, depth + 1, "kind");
        str(sb, ((Json2.Str) member(c, "kind")).value());
        sb.append(",\n");
        key(sb, depth + 1, "super");
        str(sb, ((Json2.Str) member(c, "super")).value());
        sb.append(",\n");
        key(sb, depth + 1, "fields");
        expandedArr(sb, ((Json2.Arr) member(c, "fields")).items(), depth + 1, (b, x, d) -> compactObj(b, obj(x), FIELD));
        // 2.6.1: a node's record has `sealed` (the boolean true) and `permitted` (an array of class-name strings) after `fields`, in this order,
        // both present together and absent on every other record; written as the mark and the compact array (M6-T4b reviewer step)
        if (c.members().containsKey("sealed") || c.members().containsKey("permitted")) {
            sb.append(",\n");
            key(sb, depth + 1, "sealed").append(((Json2.Bool) member(c, "sealed")).value());
            sb.append(",\n");
            key(sb, depth + 1, "permitted");
            compact(sb, member(c, "permitted"));
        }
        sb.append('\n').append(ind(depth)).append('}');
    }

    private static void statements(StringBuilder sb, List<Json2.Node> items, int depth) {
        expandedArr(sb, items, depth, Canon2::statement);
    }

    private static void statement(StringBuilder sb, Json2.Node n, int depth) {
        Json2.Obj s = obj(n);
        String k = kind(s);
        switch (k) {
            case "if" -> {
                check(s, List.of("k", "cond", "then", "else", "line"));
                sb.append("{\n");
                key(sb, depth + 1, "k").append("\"if\",\n");
                key(sb, depth + 1, "cond");
                compact(sb, member(s, "cond"));
                sb.append(",\n");
                key(sb, depth + 1, "then");
                statements(sb, ((Json2.Arr) member(s, "then")).items(), depth + 1);
                sb.append(",\n");
                key(sb, depth + 1, "else");
                statements(sb, ((Json2.Arr) member(s, "else")).items(), depth + 1);
                line(sb, s, depth + 1);
                sb.append('\n').append(ind(depth)).append('}');
            }
            case "switch" -> {
                check(s, List.of("k", "selector", "cases", "default", "line"));
                sb.append("{\n");
                key(sb, depth + 1, "k").append("\"switch\",\n");
                key(sb, depth + 1, "selector");
                compact(sb, member(s, "selector"));
                sb.append(",\n");
                key(sb, depth + 1, "cases");
                expandedArr(sb, ((Json2.Arr) member(s, "cases")).items(), depth + 1, (b, x, d) -> {
                    Json2.Obj c = obj(x);
                    check(c, List.of("keys", "body"));
                    b.append("{\n");
                    key(b, d + 1, "keys");
                    compact(b, member(c, "keys"));
                    b.append(",\n");
                    key(b, d + 1, "body");
                    statements(b, ((Json2.Arr) member(c, "body")).items(), d + 1);
                    b.append('\n').append(ind(d)).append('}');
                });
                sb.append(",\n");
                key(sb, depth + 1, "default");
                statements(sb, ((Json2.Arr) member(s, "default")).items(), depth + 1);
                line(sb, s, depth + 1);
                sb.append('\n').append(ind(depth)).append('}');
            }
            case "loop", "block" -> {
                check(s, List.of("k", "id", "body"));
                sb.append("{\n");
                key(sb, depth + 1, "k").append('"').append(k).append("\",\n");
                key(sb, depth + 1, "id").append(((Json2.Int) member(s, "id")).value()).append(",\n");
                key(sb, depth + 1, "body");
                statements(sb, ((Json2.Arr) member(s, "body")).items(), depth + 1);
                sb.append('\n').append(ind(depth)).append('}');
            }
            default -> compact(sb, s);
        }
    }

    private static void line(StringBuilder sb, Json2.Obj s, int depth) {
        if (s.members().containsKey("line")) {
            sb.append(",\n");
            key(sb, depth, "line").append(((Json2.Int) s.members().get("line")).value());
        }
    }

    private static StringBuilder key(StringBuilder sb, int depth, String name) {
        return sb.append(ind(depth)).append('"').append(name).append("\": ");
    }

    /** A compact value: a node of the table by its kind, an array of compact values, or a scalar. */
    private static void compact(StringBuilder sb, Json2.Node n) {
        switch (n) {
            case Json2.Obj o -> {
                String k = kind(o);
                List<String> order = ORDER.get(k);
                if (order == null) {
                    throw new IllegalArgumentException("no member order for a node of kind " + k);
                }
                compactObj(sb, o, order);
            }
            case Json2.Arr a -> {
                sb.append('[');
                for (int i = 0; i < a.items().size(); i++) {
                    if (i > 0) {
                        sb.append(',');
                    }
                    compact(sb, a.items().get(i));
                }
                sb.append(']');
            }
            case Json2.Str s -> str(sb, s.value());
            case Json2.Int i -> sb.append(i.value());
            case Json2.Bool b -> sb.append(b.value());
            case Json2.Null x -> throw new IllegalArgumentException("a document has no JSON null");
        }
    }

    private static void compactObj(StringBuilder sb, Json2.Obj o, List<String> order) {
        check(o, order);
        sb.append('{');
        boolean first = true;
        for (String key : order) {
            if (!o.members().containsKey(key)) {
                continue;
            }
            if (!first) {
                sb.append(',');
            }
            first = false;
            sb.append('"').append(key).append("\":");
            compact(sb, o.members().get(key));
        }
        sb.append('}');
    }

    /** Rule 3: the escapes \" and \\, and \\u00xx (lower-case hex) for U+0000-U+001F; nothing else is escaped. */
    static void str(StringBuilder sb, String s) {
        sb.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isSurrogate(c)) {
                boolean pair = Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1));
                if (!pair) {
                    throw new IllegalArgumentException("a string with an unpaired surrogate cannot be written (section 9, rule 3)");
                }
                sb.append(c).append(s.charAt(++i));
            } else if (c == '"') {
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
    }

    private static Json2.Obj obj(Json2.Node n) {
        if (n instanceof Json2.Obj o) {
            return o;
        }
        throw new IllegalArgumentException("an object was expected, not " + n.getClass().getSimpleName());
    }

    private static Json2.Node member(Json2.Obj o, String key) {
        Json2.Node n = o.members().get(key);
        if (n == null) {
            throw new IllegalArgumentException("no member " + key);
        }
        return n;
    }

    private static String kind(Json2.Obj o) {
        return ((Json2.Str) member(o, "k")).value();
    }

    private static void check(Json2.Obj o, List<String> allowed) {
        for (String k : o.members().keySet()) {
            if (!allowed.contains(k)) {
                throw new IllegalArgumentException("a member the order table does not have: " + k);
            }
        }
    }

    @SuppressWarnings("unused")
    private static final BigInteger ZERO = BigInteger.ZERO;
}
