package achates.lift;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Predicate;

/**
 * SCRATCH, M3-T1a: a literal validator of docs/ir-spec.md sections 10, 10a and 10b (the M3 text) over documents as JSON maps. It reports
 * the rule ids that the spec names; messages are short. Written from the text alone: where the text does not decide, the choice made is
 * in docs/notes/ir-spec-check-m3/validator-findings.md. Not the validator of frontend/ir.
 *
 * <p>Types are the descriptors of section 1 as strings; a null type is "unknown" (an error was reported where it came from).
 */
final class Validator {
    final List<String> errors = new ArrayList<>();
    private String method = "-";

    static List<String> validate(Map<String, Object> doc) {
        Validator v = new Validator();
        if (Json.nesting(doc) > 256) { // V-SYN-4 (b): alone, with - and the empty pointer
            v.err("V-SYN-4", "", "the text nests " + Json.nesting(doc) + " levels, the limit is 256");
            return v.errors;
        }
        v.document(doc);
        return v.errors;
    }

    static Set<String> rules(List<String> errors) {
        Set<String> r = new TreeSet<>();
        for (String e : errors) {
            r.add(e.substring(0, e.indexOf(' ')));
        }
        return r;
    }

    private void err(String rule, String ptr, String text) {
        errors.add(rule + " " + method + " " + (ptr.isEmpty() ? "(root)" : ptr) + ": " + text);
    }

    // ------------------------------------------------------------------ members of each kind (V-SYN-2)

    /** A member: name, JSON type (s string, b boolean, i integer, a array, o object), optional. */
    private record F(String name, char type, boolean optional) {}

    private static final Map<String, List<F>> SHAPES = new HashMap<>();

    private static void shape(String kind, String spec) {
        List<F> fs = new ArrayList<>();
        for (String f : spec.split(" ")) {
            boolean opt = f.endsWith("?");
            String nt = opt ? f.substring(0, f.length() - 1) : f;
            String[] parts = nt.split(":");
            fs.add(new F(parts[0], parts[1].charAt(0), opt));
        }
        SHAPES.put(kind, fs);
    }

    static {
        shape("document", "schema:s methods:a");
        shape("lifted", "id:s compiler:s params:a ret:o locals:a body:a outlines:a?");
        shape("refused", "id:s compiler:s refused:a");
        shape("param", "name:s type:s nullable:b unsigned:b");
        shape("ret", "type:s nullable:b unsigned:b");
        shape("local", "name:s type:s");
        shape("reason", "code:s detail:s? at:i? line:i?");
        shape("outline", "id:i body:a");
        shape("case", "keys:a body:a");
        // places
        shape("local-place", "k:s name:s");
        shape("elem", "k:s array:o index:o");
        // expressions and conditions
        shape("const", "k:s type:s value:s");
        shape("load", "k:s place:o");
        shape("unop", "k:s op:s arg:o");
        shape("conv", "k:s op:s arg:o");
        shape("binop", "k:s op:s left:o right:o");
        shape("cmp", "k:s op:s left:o right:o");
        shape("nullcmp", "k:s op:s arg:o");
        shape("alen", "k:s array:o");
        shape("newarray", "k:s type:s length:o");
        shape("multianewarray", "k:s type:s lengths:a");
        shape("call-value", "k:s target:s args:a");
        // statements
        shape("assign", "k:s local:s value:o line:i?");
        shape("store", "k:s place:o value:o line:i?");
        shape("check.divisor", "k:s divisor:o line:i?");
        shape("check.nonnull", "k:s place:o line:i?");
        shape("check.index", "k:s array:o index:o line:i?");
        shape("check.newsize", "k:s length:o line:i?");
        shape("return", "k:s value:o? line:i?");
        shape("call", "k:s target:s args:a line:i?");
        shape("if", "k:s cond:o then:a else:a line:i?");
        shape("switch", "k:s selector:o cases:a default:a line:i?");
        shape("loop", "k:s id:i body:a");
        shape("block", "k:s id:i body:a");
        shape("break", "k:s target:i");
        shape("continue", "k:s target:i");
        shape("outlined", "k:s outline:i");
    }

    private static boolean jsonType(Object v, char t) {
        return switch (t) {
            case 's' -> v instanceof String;
            case 'b' -> v instanceof Boolean;
            case 'i' -> v instanceof Long;
            case 'a' -> v instanceof List;
            case 'o' -> v instanceof Map;
            default -> false;
        };
    }

    private boolean members(Object node, String shape, String ptr) {
        return members(node, shape, ptr, true);
    }

    private boolean members(Object node, String shape, String ptr, boolean report) {
        if (!(node instanceof Map<?, ?> m)) {
            if (report) {
                err("V-SYN-2", ptr, "not an object");
            }
            return false;
        }
        boolean ok = true;
        List<F> fs = SHAPES.get(shape);
        for (F f : fs) {
            if (!m.containsKey(f.name())) {
                if (!f.optional()) {
                    if (report) {
                        err("V-SYN-2", ptr, "missing member " + f.name());
                    }
                    ok = false;
                }
            } else if (!jsonType(m.get(f.name()), f.type())) {
                if (report) {
                    err("V-SYN-2", ptr, "member " + f.name() + " has the wrong JSON type");
                }
                ok = false;
            }
        }
        for (Object key : m.keySet()) {
            if (fs.stream().noneMatch(f -> f.name().equals(key))) {
                if (report) {
                    err("V-SYN-2", ptr, "unexpected member " + key);
                }
                ok = false;
            }
        }
        return ok;
    }

    // ------------------------------------------------------------------ kinds (V-KIND-1)

    private static final Set<String> PLACE_KINDS = Set.of("local", "elem");
    private static final Set<String> EXPR_KINDS = Set.of("const", "load", "unop", "binop", "conv", "alen", "newarray", "multianewarray");
    private static final Set<String> COND_KINDS = Set.of("cmp", "nullcmp");
    private static final Set<String> STMT_KINDS = Set.of("assign", "store", "check.divisor", "check.nonnull", "check.index", "check.newsize",
            "return", "call", "if", "switch", "loop", "block", "break", "continue", "outlined");
    /** The k values that section 8 reserves. */
    private static final Set<String> RESERVED = Set.of("field", "static", "new", "throw");

    /** The kind of a node of a class, or null (V-KIND-1 reported). */
    private String kindOf(Map<String, Object> n, String p, Set<String> allowed, String what) {
        if (!(n.get("k") instanceof String k)) {
            err("V-KIND-1", p, "a " + what + " has no kind: k is missing or is not a string");
            return null;
        }
        if (allowed.contains(k)) {
            return k;
        }
        if (RESERVED.contains(k)) {
            err("V-KIND-1", p, "reserved kind " + k + " (section 8) where a " + what + " stands");
        } else {
            err("V-KIND-1", p, "unknown kind " + k + " for a " + what);
        }
        return null;
    }

    // ------------------------------------------------------------------ types, ids and descriptors (1, 2.2)

    private static boolean isArrayType(String t) {
        if (t == null || t.isEmpty() || t.charAt(0) != '[') {
            return false;
        }
        int d = dims(t);
        return d <= 255 && d == t.length() - 1 && "ZBSCIJ".indexOf(t.charAt(d)) >= 0;
    }

    private static int dims(String t) {
        int d = 0;
        while (d < t.length() && t.charAt(d) == '[') {
            d++;
        }
        return d;
    }

    private static boolean isBoundary(String t) {
        return t != null && (t.equals("Z") || t.equals("B") || t.equals("S") || t.equals("C"));
    }

    /** The access type of an `elem` place of an array of this type (3.1). */
    private static String access(String arrayType) {
        String e = arrayType.substring(1);
        if (e.startsWith("[")) {
            return e;
        }
        return e.equals("J") ? "J" : "I";
    }

    private static boolean cleanPart(String s) {
        if (s.isEmpty()) {
            return false;
        }
        for (int i = 0; i < s.length(); ) {
            int cp = s.codePointAt(i);
            if (cp >= 0xD800 && cp <= 0xDFFF) {
                return false; // an unpaired surrogate is not a Unicode scalar value
            }
            if (cp <= 0x20 || cp == 0x7f || ".;[/#()<>\"\\".indexOf(cp) >= 0) {
                return false;
            }
            i += Character.charCount(cp);
        }
        return true;
    }

    /** The end of the field type at i, or -1. */
    private static int field(String s, int i) {
        int d = 0;
        while (i < s.length() && s.charAt(i) == '[') {
            i++;
            d++;
        }
        if (d > 255 || i >= s.length()) {
            return -1;
        }
        char c = s.charAt(i);
        if ("BCDFIJSZ".indexOf(c) >= 0) {
            return i + 1;
        }
        if (c == 'L') {
            int semi = s.indexOf(';', i);
            if (semi < 0) {
                return -1;
            }
            for (String part : s.substring(i + 1, semi).split("/", -1)) {
                if (!cleanPart(part)) {
                    return -1;
                }
            }
            return semi + 1;
        }
        return -1;
    }

    /** The parameter types, then the return type, of a method descriptor; null when it is not well formed (JVMS 4.3.3). */
    private static List<String> descriptorTypes(String d) {
        if (d.isEmpty() || d.charAt(0) != '(') {
            return null;
        }
        List<String> out = new ArrayList<>();
        int i = 1;
        while (i < d.length() && d.charAt(i) != ')') {
            int e = field(d, i);
            if (e < 0) {
                return null;
            }
            out.add(d.substring(i, e));
            i = e;
        }
        if (i >= d.length()) {
            return null;
        }
        i++;
        if (d.startsWith("V", i) && i + 1 == d.length()) {
            out.add("V");
            return out;
        }
        int e = field(d, i);
        if (e != d.length()) {
            return null;
        }
        out.add(d.substring(i));
        return out;
    }

    /** The parameter types, then the return type, of a method id that fits 2.2; null when the id does not fit. */
    private static List<String> idTypes(String id) {
        int hash = id.indexOf('#');
        if (hash <= 0) {
            return null;
        }
        int open = id.indexOf('(', hash);
        if (open < 0) {
            return null;
        }
        for (String part : id.substring(0, hash).split("\\.", -1)) {
            if (!cleanPart(part)) {
                return null;
            }
        }
        String name = id.substring(hash + 1, open);
        if (!name.equals("<init>") && !name.equals("<clinit>") && !cleanPart(name)) {
            return null;
        }
        return descriptorTypes(id.substring(open));
    }

    static int compareUtf8(String a, String b) {
        byte[] x = a.getBytes(StandardCharsets.UTF_8);
        byte[] y = b.getBytes(StandardCharsets.UTF_8);
        for (int i = 0; i < Math.min(x.length, y.length); i++) {
            int c = Integer.compare(x[i] & 0xff, y[i] & 0xff);
            if (c != 0) {
                return c;
            }
        }
        return Integer.compare(x.length, y.length);
    }

    // ------------------------------------------------------------------ document

    private final Map<String, Map<String, Object>> byId = new LinkedHashMap<>();

    void document(Map<String, Object> doc) {
        if (!members(doc, "document", "")) {
            return;
        }
        if (!"achates-ir/0.1".equals(doc.get("schema"))) {
            err("V-DOC-1", "/schema", "schema is " + doc.get("schema") + ", the reader expects achates-ir/0.1");
            return;
        }
        List<Object> ms = Json.l(doc.get("methods"));
        if (ms.isEmpty()) {
            err("V-DOC-2", "/methods", "empty");
        }
        String prev = null;
        for (int i = 0; i < ms.size(); i++) {
            if (!(ms.get(i) instanceof Map<?, ?>)) {
                continue; // reported by method()
            }
            Map<String, Object> m = Json.m(ms.get(i));
            String id = m.get("id") instanceof String s ? s : null;
            if (prev != null && id != null && compareUtf8(prev, id) >= 0) {
                method = id;
                err("V-DOC-2", "/methods/" + i + "/id", "order");
            }
            prev = id;
            if (id != null) {
                byId.put(id, m);
                if (idTypes(id) == null) {
                    method = id;
                    err("V-ID-1", "/methods/" + i + "/id", "id does not fit 2.2");
                }
            }
        }
        for (int i = 0; i < ms.size(); i++) {
            method(ms.get(i), "/methods/" + i);
        }
    }

    private void method(Object node, String ptr) {
        if (!(node instanceof Map<?, ?>)) {
            method = "-";
            err("V-SYN-2", ptr, "a method is not an object");
            return;
        }
        Map<String, Object> m = Json.m(node);
        method = m.get("id") instanceof String s ? s : "-";
        boolean refused = m.containsKey("refused");
        boolean lifted = m.containsKey("params") || m.containsKey("body") || m.containsKey("ret") || m.containsKey("locals");
        if (refused && lifted) {
            err("V-METH-1", ptr, "refused and lifted members");
            return;
        }
        if (refused) {
            if (!members(m, "refused", ptr)) {
                return;
            }
            if (!List.of("javac", "ecj", "kotlinc", "assembler").contains(m.get("compiler"))) {
                err("V-CMP-1", ptr + "/compiler", "compiler");
            }
            reasons(Json.l(m.get("refused")), ptr + "/refused");
            return;
        }
        if (!members(m, "lifted", ptr)) {
            return;
        }
        if (!List.of("javac", "ecj", "kotlinc", "assembler").contains(m.get("compiler"))) {
            err("V-CMP-1", ptr + "/compiler", "compiler");
        }
        new Lifted(m, ptr).run();
    }

    private static final Set<String> CODES = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "INVOKEDYNAMIC", "EXCEPTION_HANDLER",
            "MONITOR", "UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG", "NULL_ELEMENTS");
    private static final Set<String> NEEDS_DETAIL = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "UNKNOWN_EXTERNAL");
    private static final Set<String> NEEDS_AT = Set.of("UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG", "NULL_ELEMENTS");

    /** Section 7 order: no at first, then at ascending, ties by code and then detail (an absent detail first), as UTF-8 bytes. */
    private static int compareReasons(Map<String, Object> a, Map<String, Object> b) {
        Long x = (Long) a.get("at");
        Long y = (Long) b.get("at");
        if ((x == null) != (y == null)) {
            return x == null ? -1 : 1;
        }
        if (x != null && !x.equals(y)) {
            return Long.compare(x, y);
        }
        int c = compareUtf8((String) a.get("code"), (String) b.get("code"));
        if (c != 0) {
            return c;
        }
        String d = (String) a.get("detail");
        String e = (String) b.get("detail");
        if (d == null || e == null) {
            return d == null ? (e == null ? 0 : -1) : 1;
        }
        return compareUtf8(d, e);
    }

    private void reasons(List<Object> rs, String ptr) {
        if (rs.isEmpty()) {
            err("V-RSN-1", ptr, "no reason");
        }
        Map<String, Object> prev = null;
        for (int i = 0; i < rs.size(); i++) {
            String p = ptr + "/" + i;
            if (!members(rs.get(i), "reason", p)) {
                continue;
            }
            Map<String, Object> r = Json.m(rs.get(i));
            String code = (String) r.get("code");
            if (!code.matches("[A-Z][A-Z0-9_]*")) {
                err("V-RSN-1", p + "/code", "code");
            }
            if (r.get("detail") instanceof String d && (d.isEmpty() || d.chars().anyMatch(Character::isISOControl))) {
                err("V-RSN-1", p + "/detail", "detail");
            }
            if (!CODES.contains(code)) {
                err("V-RSN-3", p + "/code", "code is not one of the nine");
            } else if (NEEDS_DETAIL.contains(code) != r.containsKey("detail")) {
                err("V-RSN-3", p, "detail required or forbidden for " + code);
            }
            if (NEEDS_AT.contains(code) && !r.containsKey("at")) {
                err("V-RSN-4", p, code + " has an at");
            }
            if (code.equals("UNKNOWN_EXTERNAL") && r.get("detail") instanceof String d && idTypes(d) == null) {
                err("V-RSN-4", p + "/detail", "detail is a method id");
            }
            if (prev != null && compareReasons(prev, r) >= 0) {
                err("V-RSN-2", p, "order or duplicate");
            }
            prev = r;
            if (r.get("at") instanceof Long a && (a < 0 || a > 65535) || r.get("line") instanceof Long l && (l < 1 || l > 65535)) {
                err("V-SYN-3", p, "range");
            }
        }
    }

    // ------------------------------------------------------------------ one lifted method

    private static final Set<String> DIVS = Set.of("idiv", "irem", "ldiv", "lrem");
    private static final Map<String, String> OF = Map.of("Z", "ofBool", "B", "ofByte", "S", "ofShort", "C", "ofChar");
    private static final Map<String, String> TO = Map.of("Z", "toBool", "B", "toByte", "S", "toShort", "C", "toChar");
    private static final Set<String> TO_OPS = Set.of("toBool", "toByte", "toShort", "toChar");

    private final class Lifted {
        final Map<String, Object> m;
        final String ptr;
        /** Every declared parameter and local with its type; null for a declared type that is not valid (reported). */
        final Map<String, String> types = new LinkedHashMap<>();
        final Set<String> params = new LinkedHashSet<>();
        /** The parameters of type Z, B, S, C, in order, with their type. */
        final Map<String, String> bparams = new LinkedHashMap<>();
        String ret; // null: unknown
        List<Object> outlines = List.of();
        final Map<Long, Integer> outlineRefs = new HashMap<>();
        final Map<Long, Map<String, Object>> outlineById = new LinkedHashMap<>();
        final List<String> firstAssigned = new ArrayList<>(); // text order
        final Set<String> assignedSomewhere = new HashSet<>();
        long nextLabel = 0;
        /** The load nodes that V-BOOL-1 (a) allows: the argument of the conversion in the copy statement of its parameter. */
        final Set<Object> legalLoads = Collections.newSetFromMap(new IdentityHashMap<>());
        /** The toBool/toByte/toShort/toChar nodes that V-BOOL-1 (b) allows: the whole value of a return, of the return type. */
        final Set<Object> legalTo = Collections.newSetFromMap(new IdentityHashMap<>());

        Lifted(Map<String, Object> m, String ptr) {
            this.m = m;
            this.ptr = ptr;
        }

        void run() {
            signature();
            if (m.containsKey("outlines")) {
                outlines = Json.l(m.get("outlines"));
                long expect = 0;
                for (int i = 0; i < outlines.size(); i++) {
                    String p = ptr + "/outlines/" + i;
                    if (!members(outlines.get(i), "outline", p)) {
                        continue;
                    }
                    Map<String, Object> o = Json.m(outlines.get(i));
                    if (!(o.get("id") instanceof Long id) || id != expect++) {
                        err("V-OUT-1", p + "/id", "outline ids are 0, 1, 2, ... in order");
                    } else {
                        outlineById.put(id, o);
                    }
                }
                if (outlines.isEmpty()) {
                    err("V-OUT-1", ptr + "/outlines", "outlines present but empty");
                }
            }
            List<Object> body = Json.l(m.get("body"));
            physical(body, ptr + "/body");
            for (int i = 0; i < outlines.size(); i++) {
                if (outlines.get(i) instanceof Map<?, ?> om && om.get("body") instanceof List<?> ob) {
                    physical(Json.l(ob), ptr + "/outlines/" + i + "/body");
                }
            }
            if (body.isEmpty()) {
                err("V-BODY-1", ptr + "/body", "empty body");
            }
            copies(body);
            if (!body.isEmpty()) {
                block(body, ptr + "/body", new HashSet<>(params), new Scope(), 1);
                if (completesArr(body)) {
                    err("V-BODY-1", ptr + "/body", "the body can complete normally");
                }
            }
            // outlines: each referenced exactly once
            for (var e : outlineById.entrySet()) {
                int refs = outlineRefs.getOrDefault(e.getKey(), 0);
                if (refs != 1) {
                    err("V-OUT-1", ptr + "/outlines/" + e.getKey(), "referenced " + refs + " times");
                }
            }
            for (long used : outlineRefs.keySet()) {
                if (!outlineById.containsKey(used)) {
                    err("V-OUT-1", ptr, "reference to outline " + used + " which does not exist");
                }
            }
            // V-LOC-1
            List<String> declared = new ArrayList<>();
            for (Object l : Json.l(m.get("locals"))) {
                if (l instanceof Map<?, ?> lm && lm.get("name") instanceof String s) {
                    declared.add(s);
                }
            }
            for (String d : declared) {
                if (!assignedSomewhere.contains(d)) {
                    err("V-LOC-1", ptr + "/locals", d + " is never assigned");
                }
            }
            List<String> order = new ArrayList<>();
            for (String s : firstAssigned) {
                if (declared.contains(s)) {
                    order.add(s);
                }
            }
            List<String> have = new ArrayList<>(declared);
            have.retainAll(new HashSet<>(order));
            if (!have.equals(order)) {
                err("V-LOC-1", ptr + "/locals", "locals are not in order of first assignment: " + declared + " vs " + order);
            }
        }

        /** V-BOOL-1 (c): the copy statements, and with them the loads (a) allows. */
        void copies(List<Object> body) {
            int i = 0;
            for (var e : bparams.entrySet()) {
                String pn = e.getKey();
                String of = OF.get(e.getValue());
                boolean ok = false;
                if (i < body.size() && body.get(i) instanceof Map<?, ?> b0) {
                    Map<String, Object> b = Json.m(b0);
                    if ("assign".equals(b.get("k")) && b.get("local") instanceof String tl && types.containsKey(tl) && "I".equals(types.get(tl))
                            && !params.contains(tl) && b.get("value") instanceof Map<?, ?> v0) {
                        Map<String, Object> v = Json.m(v0);
                        if ("conv".equals(v.get("k")) && of.equals(v.get("op")) && v.get("arg") instanceof Map<?, ?> a0) {
                            Map<String, Object> a = Json.m(a0);
                            if ("load".equals(a.get("k")) && a.get("place") instanceof Map<?, ?> pl && "local".equals(pl.get("k"))
                                    && pn.equals(pl.get("name"))) {
                                ok = true;
                                legalLoads.add(a);
                            }
                        }
                    }
                }
                if (!ok) {
                    err("V-BOOL-1", ptr + "/body" + (i < body.size() ? "/" + i : ""), "the body starts with one copy statement per Z, B, S, C parameter: "
                            + pn + " has none at position " + i);
                }
                i++;
            }
        }

        void signature() {
            List<String> sig = idTypes(method);
            List<Object> ps = Json.l(m.get("params"));
            if (sig != null && ps.size() != sig.size() - 1) {
                err("V-SIG-1", ptr + "/params", "count");
            }
            for (int i = 0; i < ps.size(); i++) {
                String p = ptr + "/params/" + i;
                if (!members(ps.get(i), "param", p)) {
                    continue;
                }
                Map<String, Object> pm = Json.m(ps.get(i));
                String type = (String) pm.get("type");
                boolean valid = isBoundary(type) || type.equals("I") || type.equals("J") || isArrayType(type);
                if (!valid) {
                    err("V-TYP-1", p + "/type", "parameter type " + type);
                }
                if (sig != null && i < sig.size() - 1 && !sig.get(i).equals(type)) {
                    err("V-SIG-1", p + "/type", "descriptor says " + sig.get(i));
                }
                if (!Boolean.FALSE.equals(pm.get("nullable")) || !Boolean.FALSE.equals(pm.get("unsigned"))) {
                    err("V-FLAG-1", p, "flags");
                }
                String name = (String) pm.get("name");
                if (!name.matches("[A-Za-z_][A-Za-z0-9_]*") || types.containsKey(name)) {
                    err("V-NAME-1", p + "/name", "name");
                }
                types.putIfAbsent(name, valid ? type : null);
                params.add(name);
                if (valid && isBoundary(type)) {
                    bparams.putIfAbsent(name, type);
                }
            }
            if (members(m.get("ret"), "ret", ptr + "/ret")) {
                Map<String, Object> r = Json.m(m.get("ret"));
                String type = (String) r.get("type");
                boolean valid = isBoundary(type) || type.equals("I") || type.equals("J") || type.equals("V") || isArrayType(type);
                if (!valid) {
                    err("V-TYP-1", ptr + "/ret/type", "return type " + type);
                }
                if (sig != null && !sig.get(sig.size() - 1).equals(type)) {
                    err("V-SIG-1", ptr + "/ret/type", "descriptor says " + sig.get(sig.size() - 1));
                }
                if (!Boolean.FALSE.equals(r.get("nullable")) || !Boolean.FALSE.equals(r.get("unsigned"))) {
                    err("V-FLAG-1", ptr + "/ret", "flags");
                }
                ret = valid ? type : null;
            }
            List<Object> ls = Json.l(m.get("locals"));
            for (int i = 0; i < ls.size(); i++) {
                String p = ptr + "/locals/" + i;
                if (!members(ls.get(i), "local", p)) {
                    continue;
                }
                Map<String, Object> lm = Json.m(ls.get(i));
                String type = (String) lm.get("type");
                boolean valid = type.equals("I") || type.equals("J") || isArrayType(type);
                if (!valid) {
                    err("V-TYP-1", p + "/type", "local type " + type);
                }
                String name = (String) lm.get("name");
                if (!name.matches("[A-Za-z_][A-Za-z0-9_]*") || types.containsKey(name)) {
                    err("V-NAME-1", p + "/name", "name");
                }
                types.putIfAbsent(name, valid ? type : null);
            }
        }

        // scope: enclosing labels (innermost last)
        final class Scope {
            final List<long[]> labels = new ArrayList<>(); // {id, isLoop}
            final Map<Long, Set<String>> breakSets = new HashMap<>();
            final Map<Long, Boolean> breakSeen = new HashMap<>();
        }

        // -------------------------------------------------------------- statements

        Set<String> block(List<Object> stmts, String p, Set<String> in, Scope sc, int level) {
            Set<String> da = in;
            for (int i = 0; i < stmts.size(); i++) {
                String sp = p + "/" + i;
                Object s = stmts.get(i);
                if (level > 32) {
                    err("V-NEST-1", sp, "statement at level " + level);
                }
                da = statement(s, sp, i, stmts, da, sc, level);
                if (i + 1 < stmts.size() && s instanceof Map<?, ?> && !completes(Json.m(s))) {
                    err("V-BODY-1", p + "/" + (i + 1), "a statement follows one that cannot complete normally");
                }
            }
            return da;
        }

        private Set<String> meet(Set<String> a, Set<String> b) {
            if (a == null) {
                return b;
            }
            if (b == null) {
                return a;
            }
            Set<String> r = new HashSet<>(a);
            r.retainAll(b);
            return r;
        }

        Set<String> statement(Object node, String p, int index, List<Object> arr, Set<String> da, Scope sc, int level) {
            if (!(node instanceof Map<?, ?>)) {
                err("V-SYN-2", p, "statement is not an object");
                return da;
            }
            Map<String, Object> s = Json.m(node);
            String kind = kindOf(s, p, STMT_KINDS, "statement");
            if (kind == null) {
                return da;
            }
            if (!members(s, kind, p)) {
                return da;
            }
            checkLine(s, p);
            switch (kind) {
                case "assign" -> {
                    Object v = s.get("value");
                    String vt;
                    if (v instanceof Map<?, ?> vm && "call".equals(vm.get("k"))) {
                        vt = call(Json.m(v), true, p + "/value", da, arr, index);
                    } else {
                        int[] depth = {0};
                        vt = expr(v, p + "/value", da, depth, true);
                        guards(v, p + "/value", arr, index, true);
                        depthCheck(depth[0], p + "/value");
                    }
                    String local = (String) s.get("local");
                    if (!types.containsKey(local)) {
                        err("V-ASG-1", p + "/local", "not declared");
                    } else if (bparams.containsKey(local)) {
                        err("V-ASG-1", p + "/local", "a Z, B, S or C parameter is not a target");
                    } else if (vt != null && types.get(local) != null && !types.get(local).equals(vt)) {
                        err("V-ASG-1", p + "/value", "type " + vt + " into " + types.get(local));
                    }
                    Set<String> out = da == null ? null : new HashSet<>(da);
                    if (out != null && types.containsKey(local)) {
                        out.add(local);
                    }
                    return out;
                }
                case "store" -> {
                    Object pl = s.get("place");
                    int[] di = {0};
                    int[] dv = {0};
                    String want = null;
                    Map<String, Object> elem = null;
                    Map<String, Object> pm = Json.m(pl);
                    String pk = kindOf(pm, p + "/place", PLACE_KINDS, "place");
                    if ("elem".equals(pk)) {
                        want = elem(pm, p + "/place", da, di);
                        elem = members(pm, "elem", p, false) ? pm : null;
                    } else if ("local".equals(pk)) {
                        err("V-STORE-1", p + "/place", "the place of a store is an elem");
                    }
                    String vt = expr(s.get("value"), p + "/value", da, dv, false);
                    if (want != null && vt != null && !want.equals(vt)) {
                        err("V-STORE-1", p + "/value", "value of type " + vt + " into a place of type " + want);
                    }
                    guards(s.get("value"), p + "/value", arr, index, false);
                    if (elem != null) {
                        guards(elem.get("index"), p + "/place/index", arr, index, false);
                        elemChecks(elem, p + "/place", arr, index);
                    }
                    depthCheck(dv[0], p + "/value");
                    depthCheck(di[0], p + "/place/index");
                    return da;
                }
                case "check.divisor" -> {
                    int[] depth = {0};
                    String t = expr(s.get("divisor"), p + "/divisor", da, depth, false);
                    guards(s.get("divisor"), p + "/divisor", arr, index, false);
                    depthCheck(depth[0], p + "/divisor");
                    if (t != null && !t.equals("I") && !t.equals("J")) {
                        err("V-CHK-1", p + "/divisor", "type " + t);
                    }
                    return da;
                }
                case "check.nonnull" -> {
                    arrayLocal(s.get("place"), p + "/place", da);
                    return da;
                }
                case "check.index" -> {
                    arrayLocal(s.get("array"), p + "/array", da);
                    int[] depth = {0};
                    String t = expr(s.get("index"), p + "/index", da, depth, false);
                    if (t != null && !t.equals("I")) {
                        err("V-ELEM-1", p + "/index", "the index has type " + t);
                    }
                    String a = localName(s.get("array"));
                    if (a != null) {
                        nnCheck(a, p, arr, index);
                    }
                    guards(s.get("index"), p + "/index", arr, index, false);
                    depthCheck(depth[0], p + "/index");
                    return da;
                }
                case "check.newsize" -> {
                    int[] depth = {0};
                    String t = expr(s.get("length"), p + "/length", da, depth, false);
                    if (t != null && !t.equals("I")) {
                        err("V-CHK-1", p + "/length", "the length has type " + t); // no rule of the text covers this
                    }
                    guards(s.get("length"), p + "/length", arr, index, false);
                    depthCheck(depth[0], p + "/length");
                    return da;
                }
                case "return" -> {
                    Object v = s.get("value");
                    boolean has = s.containsKey("value");
                    if (ret != null && ret.equals("V") && has) {
                        err("V-RET-1", p + "/value", "a return of a V method has no value");
                    }
                    if (ret != null && !ret.equals("V") && !has) {
                        err("V-RET-1", p, "a return of a method that returns " + ret + " has a value");
                    }
                    if (has) {
                        if (ret != null && TO.containsKey(ret) && v instanceof Map<?, ?> vm && TO.get(ret).equals(vm.get("op"))
                                && "conv".equals(vm.get("k"))) {
                            legalTo.add(vm);
                        }
                        int[] depth = {0};
                        String t = expr(v, p + "/value", da, depth, false);
                        guards(v, p + "/value", arr, index, false);
                        depthCheck(depth[0], p + "/value");
                        if (ret != null && !ret.equals("V")) {
                            if (TO.containsKey(ret)) {
                                if (!(v instanceof Map<?, ?> vm && "conv".equals(vm.get("k")) && TO.get(ret).equals(vm.get("op")))) {
                                    err("V-RET-1", p + "/value", "a method that returns " + ret + " returns a " + TO.get(ret) + " node");
                                }
                            } else if (t != null && !t.equals(ret)) {
                                err("V-RET-1", p + "/value", "type " + t + " returned from " + ret);
                            }
                        }
                    }
                    return null;
                }
                case "call" -> {
                    call(s, false, p, da, arr, index);
                    return da;
                }
                case "if" -> {
                    int[] depth = {0};
                    cond(s.get("cond"), p + "/cond", da, depth);
                    guards(s.get("cond"), p + "/cond", arr, index, false);
                    depthCheck(depth[0], p + "/cond");
                    Set<String> a = block(Json.l(s.get("then")), p + "/then", da, sc, level + 1);
                    Set<String> b = block(Json.l(s.get("else")), p + "/else", da, sc, level + 1);
                    return meet(a, b);
                }
                case "switch" -> {
                    int[] depth = {0};
                    String t = expr(s.get("selector"), p + "/selector", da, depth, false);
                    guards(s.get("selector"), p + "/selector", arr, index, false);
                    depthCheck(depth[0], p + "/selector");
                    if (t != null && !t.equals("I")) {
                        err("V-TYPE-2", p + "/selector", "selector type " + t);
                    }
                    Set<String> out = null;
                    boolean first = true;
                    Set<Integer> seen = new HashSet<>();
                    Integer prevMin = null;
                    List<Object> cases = Json.l(s.get("cases"));
                    for (int i = 0; i < cases.size(); i++) {
                        String cp = p + "/cases/" + i;
                        if (!members(cases.get(i), "case", cp)) {
                            continue;
                        }
                        Map<String, Object> c = Json.m(cases.get(i));
                        List<Object> keys = Json.l(c.get("keys"));
                        if (keys.isEmpty()) {
                            err("V-SWITCH-1", cp + "/keys", "a case has a key");
                        }
                        Integer last = null;
                        for (int k = 0; k < keys.size(); k++) {
                            Integer kv = key(keys.get(k), cp + "/keys/" + k);
                            if (kv == null) {
                                continue;
                            }
                            if (!seen.add(kv)) {
                                err("V-SWITCH-1", cp + "/keys/" + k, "key twice");
                            }
                            if (last != null && kv <= last) {
                                err("V-SWITCH-1", cp + "/keys/" + k, "keys ascend within a case");
                            }
                            last = kv;
                            if (k == 0) {
                                if (prevMin != null && kv <= prevMin) {
                                    err("V-SWITCH-1", cp + "/keys/0", "cases are in ascending order of their first key");
                                }
                                prevMin = kv;
                            }
                        }
                        Set<String> o = block(Json.l(c.get("body")), cp + "/body", da, sc, level + 1);
                        out = first ? o : meet(out, o);
                        first = false;
                    }
                    Set<String> o = block(Json.l(s.get("default")), p + "/default", da, sc, level + 1);
                    out = first ? o : meet(out, o);
                    return out;
                }
                case "loop", "block" -> {
                    long id = label(s, p);
                    boolean loop = kind.equals("loop");
                    sc.labels.add(new long[] {id, loop ? 1 : 0});
                    sc.breakSets.remove(id);
                    sc.breakSeen.remove(id);
                    Set<String> out = block(Json.l(s.get("body")), p + "/body", da, sc, level + 1);
                    sc.labels.remove(sc.labels.size() - 1);
                    boolean broke = sc.breakSeen.getOrDefault(id, false);
                    Set<String> atBreaks = sc.breakSets.get(id);
                    if (loop) {
                        return broke ? atBreaks : null;
                    }
                    return meet(out, broke ? atBreaks : null);
                }
                case "break", "continue" -> {
                    Object t = s.get("target");
                    boolean isBreak = kind.equals("break");
                    if (t instanceof Long tl && (tl < 0 || tl > 65535)) {
                        err("V-SYN-3", p + "/target", "range");
                    }
                    long[] found = null;
                    if (t instanceof Long tl) {
                        for (int i = sc.labels.size() - 1; i >= 0; i--) {
                            if (sc.labels.get(i)[0] == tl) {
                                found = sc.labels.get(i);
                                break;
                            }
                        }
                    }
                    if (found == null) {
                        err("V-LBL-2", p + "/target", "no enclosing construct with this id");
                    } else if (!isBreak && found[1] == 0) {
                        err("V-LBL-2", p + "/target", "continue of a block");
                    } else if (isBreak) {
                        long id = found[0];
                        if (!sc.breakSeen.getOrDefault(id, false)) {
                            sc.breakSeen.put(id, true);
                            sc.breakSets.put(id, da == null ? null : new HashSet<>(da));
                        } else {
                            sc.breakSets.put(id, meet(sc.breakSets.get(id), da));
                        }
                    }
                    return null;
                }
                case "outlined" -> {
                    Object b = s.get("outline");
                    if (b instanceof Long ol && (ol < 0 || ol > 65535)) {
                        err("V-SYN-3", p + "/outline", "range");
                    }
                    if (!(b instanceof Long id) || !outlineById.containsKey(id)) {
                        err("V-OUT-1", p + "/outline", "no such outline");
                        return da;
                    }
                    outlineRefs.merge(id, 1, Integer::sum);
                    if (outlineRefs.get(id) > 1) {
                        return da;
                    }
                    Map<String, Object> o = outlineById.get(id);
                    return block(Json.l(o.get("body")), ptr + "/outlines/" + id + "/body", da, sc, 1);
                }
                default -> {
                    return da;
                }
            }
        }

        long label(Map<String, Object> s, String p) {
            Object id = s.get("id");
            Long l = (Long) id;
            if (l < 0 || l > 65535) {
                err("V-SYN-3", p + "/id", "range");
            }
            return l;
        }

        /** The physical order of the text: the body, then each outline in order (V-LBL-1, V-LOC-1). Reports only those two. */
        void physical(List<Object> arr, String p) {
            for (int i = 0; i < arr.size(); i++) {
                if (!(arr.get(i) instanceof Map<?, ?>)) {
                    continue;
                }
                Map<String, Object> s = Json.m(arr.get(i));
                String sp = p + "/" + i;
                Object k = s.get("k");
                if ("assign".equals(k) && s.get("local") instanceof String l && assignedSomewhere.add(l)) {
                    firstAssigned.add(l);
                }
                if ("loop".equals(k) || "block".equals(k)) {
                    // a missing or non-integer id is V-SYN-2 (reported by statement), not V-LBL-1
                    if (s.get("id") instanceof Long id && id != nextLabel) {
                        err("V-LBL-1", sp + "/id", "label ids are 0, 1, 2, ... in the order of the text; expected " + nextLabel);
                    }
                    nextLabel++;
                }
                if (k instanceof String ks && List.of("if", "switch", "loop", "block").contains(ks) && members(s, ks, sp, false)) {
                    for (var named : childArrays(s, sp)) {
                        physical(named.arr(), named.ptr());
                    }
                }
            }
        }

        void checkLine(Map<String, Object> s, String p) {
            if (s.get("line") instanceof Long l && (l < 1 || l > 65535)) {
                err("V-SYN-3", p + "/line", "line range");
            }
        }

        Integer key(Object k, String p) {
            if (!(k instanceof String s)) {
                err("V-SYN-2", p, "a key is a string");
                return null;
            }
            if (s.matches("0|-?[1-9][0-9]*")) {
                try {
                    return Integer.parseInt(s);
                } catch (NumberFormatException e) {
                    err("V-SWITCH-1", p, "key out of range");
                    return null;
                }
            }
            err("V-SWITCH-1", p, "key is not a canonical decimal int");
            return null;
        }

        /** V-SYN-4 (a): the pointer is the member whose expression is deeper than 64. */
        void depthCheck(int d, String p) {
            if (d > 64) {
                err("V-SYN-4", p, "depth " + d);
            }
        }

        // -------------------------------------------------------------- calls (V-CALL-1, V-CALL-2)

        /** The type of the call node (Z read as I), or null; for a statement call p is the statement, for a value the value. */
        String call(Map<String, Object> c, boolean asValue, String p, Set<String> da, List<Object> arr, int index) {
            if (!members(c, asValue ? "call-value" : "call", p)) {
                return null;
            }
            String target = (String) c.get("target");
            List<Object> args = Json.l(c.get("args"));
            List<String> sig = idTypes(target);
            String rt = null;
            List<String> want = List.of();
            if (sig == null) {
                err("V-CALL-1", p + "/target", "the target is not a method id");
            } else {
                want = sig.subList(0, sig.size() - 1);
                rt = sig.get(sig.size() - 1);
                for (String w : want) {
                    if (!w.equals("I") && !w.equals("J")) {
                        err("V-CALL-1", p + "/target", "a parameter of type " + w + " is not callable");
                        break;
                    }
                }
                if (!rt.equals("I") && !rt.equals("J") && !rt.equals("Z")) {
                    err("V-CALL-1", p + "/target", "return type " + rt + " is not callable");
                }
                if (args.size() != want.size()) {
                    err("V-CALL-1", p + "/args", "argument count");
                }
            }
            int d = 0;
            boolean over = false;
            for (int i = 0; i < args.size(); i++) {
                int[] ad = {0};
                String at = expr(args.get(i), p + "/args/" + i, da, ad, false);
                guards(args.get(i), p + "/args/" + i, arr, index, false);
                d = Math.max(d, ad[0]);
                if (ad[0] > 64) {
                    over = true;
                    depthCheck(ad[0], p + "/args/" + i);
                }
                if (sig != null && i < want.size() && at != null && !at.equals(want.get(i))) {
                    err("V-CALL-1", p + "/args/" + i, "argument type " + at + " for " + want.get(i));
                }
            }
            if (!over) {
                depthCheck(1 + d, p); // the call node is the statement's expression: its depth is 1 plus the largest argument
            }
            Map<String, Object> callee = byId.get(target);
            if (callee == null || callee.containsKey("refused")) {
                err("V-CALL-2", p + "/target", "the target is not a lifted method of the document");
            }
            if (rt == null) {
                return null;
            }
            return rt.equals("Z") ? "I" : (rt.equals("I") || rt.equals("J") ? rt : null);
        }

        // -------------------------------------------------------------- conditions and expressions

        void cond(Object node, String p, Set<String> da, int[] depth) {
            if (!(node instanceof Map<?, ?>)) {
                err("V-SYN-2", p, "condition is not an object");
                return;
            }
            Map<String, Object> c = Json.m(node);
            String kind = kindOf(c, p, COND_KINDS, "condition");
            if (kind == null || !members(c, kind, p)) {
                return;
            }
            if (kind.equals("cmp")) {
                if (!List.of("icmpeq", "icmpne", "icmplt", "icmpge", "icmpgt", "icmple").contains(c.get("op"))) {
                    err("V-COND-1", p + "/op", "not a comparison");
                }
                int[] dl = {0};
                int[] dr = {0};
                String l = expr(c.get("left"), p + "/left", da, dl, false);
                String r = expr(c.get("right"), p + "/right", da, dr, false);
                if ((l != null && !l.equals("I")) || (r != null && !r.equals("I"))) {
                    err("V-COND-1", p, "operands of a cmp are int");
                }
                depth[0] = Math.max(depth[0], 1 + Math.max(dl[0], dr[0]));
            } else {
                if (!List.of("isnull", "notnull").contains(c.get("op"))) {
                    err("V-NULL-1", p + "/op", "not isnull or notnull");
                }
                int[] d = {0};
                String t = expr(c.get("arg"), p + "/arg", da, d, false);
                if (t != null && !isArrayType(t)) {
                    err("V-NULL-1", p + "/arg", "the argument of a nullcmp has an array type, not " + t);
                }
                depth[0] = Math.max(depth[0], 1 + d[0]);
            }
        }

        /** The name of a local place, or null. */
        String localName(Object place) {
            if (place instanceof Map<?, ?> pm && "local".equals(pm.get("k")) && pm.get("name") instanceof String n) {
                return n;
            }
            return null;
        }

        /**
         * The array operand of an elem, alen, check.index or check.nonnull (V-ELEM-1): a local place of an array type. Returns its type or
         * null. Reads the local (V-USE-1, V-USE-2).
         */
        String arrayLocal(Object node, String p, Set<String> da) {
            if (!(node instanceof Map<?, ?>)) {
                err("V-SYN-2", p, "place is not an object");
                return null;
            }
            Map<String, Object> pm = Json.m(node);
            String pk = kindOf(pm, p, PLACE_KINDS, "place");
            if (pk == null) {
                return null;
            }
            if (pk.equals("elem")) {
                err("V-ELEM-1", p, "the array of an elem, an alen, a check.index and a check.nonnull is a local place: no place is nested");
                return null;
            }
            if (!members(pm, "local-place", p)) {
                return null;
            }
            String name = (String) pm.get("name");
            if (!types.containsKey(name)) {
                err("V-USE-1", p, "undeclared " + name);
                return null;
            }
            if (da != null && !params.contains(name) && !da.contains(name)) {
                err("V-USE-2", p, name + " is not assigned on every path");
            }
            String t = types.get(name);
            if (t == null) {
                return null;
            }
            if (!isArrayType(t)) {
                err("V-ELEM-1", p, name + " has type " + t + ", not an array type");
                return null;
            }
            return t;
        }

        /** An elem place: its access type or null. The index depth goes to idxDepth. */
        String elem(Map<String, Object> pm, String p, Set<String> da, int[] idxDepth) {
            if (!members(pm, "elem", p)) {
                return null;
            }
            String at = arrayLocal(pm.get("array"), p + "/array", da);
            String it = expr(pm.get("index"), p + "/index", da, idxDepth, false);
            if (it != null && !it.equals("I")) {
                err("V-ELEM-1", p + "/index", "the index has type " + it);
            }
            return at == null ? null : access(at);
        }

        String expr(Object node, String p, Set<String> da, int[] depth, boolean heapOk) {
            if (!(node instanceof Map<?, ?>)) {
                err("V-SYN-2", p, "expression is not an object");
                return null;
            }
            Map<String, Object> e = Json.m(node);
            String kind = kindOf(e, p, EXPR_KINDS, "expression");
            if (kind == null || !members(e, kind, p)) {
                return null;
            }
            switch (kind) {
                case "const" -> {
                    depth[0] = Math.max(depth[0], 1);
                    String t = (String) e.get("type");
                    String v = (String) e.get("value");
                    if (t.equals("I") || t.equals("J")) {
                        if (!v.matches("0|-?[1-9][0-9]*")) {
                            err("V-CONST-1", p, "constant");
                        } else {
                            try {
                                if (t.equals("I")) {
                                    Integer.parseInt(v);
                                } else {
                                    Long.parseLong(v);
                                }
                            } catch (NumberFormatException x) {
                                err("V-CONST-1", p, "range");
                            }
                        }
                        return t;
                    }
                    if (isArrayType(t)) {
                        if (!v.equals("null")) {
                            err("V-CONST-1", p, "the value of a constant of an array type is null");
                        }
                        return t;
                    }
                    err("V-CONST-1", p, "a constant has type I, J or an array type, not " + t);
                    return null;
                }
                case "load" -> {
                    Object pl = e.get("place");
                    if (!(pl instanceof Map<?, ?>)) {
                        depth[0] = Math.max(depth[0], 1);
                        err("V-SYN-2", p + "/place", "place is not an object");
                        return null;
                    }
                    Map<String, Object> pm = Json.m(pl);
                    String pk = kindOf(pm, p + "/place", PLACE_KINDS, "place");
                    if (pk == null) {
                        depth[0] = Math.max(depth[0], 1);
                        return null;
                    }
                    if (pk.equals("elem")) {
                        if (!heapOk) {
                            err("V-HEAP-1", p, "a load of an elem is the whole value of an assign");
                        }
                        int[] di = {0};
                        String t = elem(pm, p + "/place", da, di);
                        depth[0] = Math.max(depth[0], 1 + di[0]);
                        return t;
                    }
                    depth[0] = Math.max(depth[0], 1);
                    if (!members(pm, "local-place", p + "/place")) {
                        return null;
                    }
                    String name = (String) pm.get("name");
                    if (!types.containsKey(name)) {
                        err("V-USE-1", p, "undeclared " + name);
                        return null;
                    }
                    if (bparams.containsKey(name)) {
                        if (!legalLoads.contains(e)) {
                            err("V-BOOL-1", p, "a load of the " + bparams.get(name) + " parameter " + name + " outside its copy statement");
                        }
                        return bparams.get(name);
                    }
                    if (da != null && !params.contains(name) && !da.contains(name)) {
                        err("V-USE-2", p, name + " is not assigned on every path");
                    }
                    return types.get(name);
                }
                case "unop", "conv", "binop" -> {
                    String op = (String) e.get("op");
                    String[] sig = SIGS.get(op);
                    if (sig == null || !KINDOF.get(op).equals(kind)) {
                        err("V-TYPE-1", p, "not an operation of its class: " + op);
                        // still read the operands for their own faults
                        for (String side : kind.equals("binop") ? List.of("left", "right") : List.of("arg")) {
                            expr(e.get(side), p + "/" + side, da, new int[] {0}, false);
                        }
                        return null;
                    }
                    int d;
                    if (kind.equals("binop")) {
                        int[] dl = {0};
                        int[] dr = {0};
                        String l = expr(e.get("left"), p + "/left", da, dl, false);
                        String r = expr(e.get("right"), p + "/right", da, dr, false);
                        d = 1 + Math.max(dl[0], dr[0]);
                        if ((l != null && !l.equals(sig[0])) || (r != null && !r.equals(sig[1]))) {
                            err(op.equals("lcmp") ? "V-TYPE-2" : "V-TYPE-1", p, "operand types of " + op);
                        }
                    } else {
                        int[] da2 = {0};
                        String a = expr(e.get("arg"), p + "/arg", da, da2, false);
                        d = 1 + da2[0];
                        if (a != null && !a.equals(sig[0])) {
                            err("V-TYPE-1", p, "operand type " + a + " of " + op);
                        }
                        if (TO_OPS.contains(op) && !legalTo.contains(e)) {
                            err("V-BOOL-1", p, op + " occurs only as the value of the return, of the return type of the method");
                        }
                    }
                    depth[0] = Math.max(depth[0], d);
                    return sig[2];
                }
                case "alen" -> {
                    depth[0] = Math.max(depth[0], 1);
                    arrayLocal(e.get("array"), p + "/array", da);
                    return "I";
                }
                case "newarray" -> {
                    String t = (String) e.get("type");
                    if (!(isArrayType(t) && dims(t) == 1)) {
                        err("V-NEW-1", p + "/type", "the type of a newarray is an array type of one dimension, not " + t);
                    }
                    int[] d = {0};
                    String lt = expr(e.get("length"), p + "/length", da, d, false);
                    if (lt != null && !lt.equals("I")) {
                        err("V-NEW-1", p + "/length", "a count has type I, not " + lt);
                    }
                    if (!heapOk) {
                        err("V-HEAP-1", p, "a newarray is the whole value of an assign");
                    }
                    depth[0] = Math.max(depth[0], 1 + d[0]);
                    return isArrayType(t) ? t : null;
                }
                case "multianewarray" -> {
                    String t = (String) e.get("type");
                    List<Object> ls = Json.l(e.get("lengths"));
                    if (!isArrayType(t)) {
                        err("V-NEW-1", p + "/type", "the type of a multianewarray is an array type, not " + t);
                    } else if (dims(t) != ls.size()) {
                        err("V-NEW-1", p + "/lengths", "the type has " + dims(t) + " dimensions and lengths has " + ls.size() + " items");
                    }
                    if (ls.size() < 2) {
                        err("V-NEW-1", p + "/lengths", "a multianewarray has two counts or more (one count is a newarray)");
                    }
                    int d = 0;
                    for (int i = 0; i < ls.size(); i++) {
                        int[] di = {0};
                        String lt = expr(ls.get(i), p + "/lengths/" + i, da, di, false);
                        d = Math.max(d, di[0]);
                        if (lt != null && !lt.equals("I")) {
                            err("V-NEW-1", p + "/lengths/" + i, "a count has type I, not " + lt);
                        }
                    }
                    if (!heapOk) {
                        err("V-HEAP-1", p, "a multianewarray is the whole value of an assign");
                    }
                    depth[0] = Math.max(depth[0], 1 + d);
                    return isArrayType(t) ? t : null;
                }
                default -> {
                    return null;
                }
            }
        }

        // -------------------------------------------------------------- the checks that guard: V-DIV-1, V-NN-1, V-IDX-1, V-NEW-1

        /**
         * Walks an expression of statement s (the statement at index idx of arr) for the nodes that need a check before s. wholeValue is
         * true for the whole value of an assign: only there are a heap read, a newarray and a multianewarray guarded (V-HEAP-1 reports the others).
         */
        void guards(Object node, String p, List<Object> arr, int idx, boolean wholeValue) {
            if (!(node instanceof Map<?, ?>)) {
                return;
            }
            Map<String, Object> e = Json.m(node);
            if (!(e.get("k") instanceof String kind) || !EXPR_KINDS.contains(kind) && !COND_KINDS.contains(kind) || !members(e, kind, p, false)) {
                return; // a malformed node was reported by expr or cond; a call node is guarded by call
            }
            switch (kind) {
                case "binop" -> {
                    guards(e.get("left"), p + "/left", arr, idx, false);
                    guards(e.get("right"), p + "/right", arr, idx, false);
                    if (e.get("op") instanceof String op && DIVS.contains(op)) {
                        Object right = e.get("right");
                        Set<String> reads = new HashSet<>();
                        reads(right, reads);
                        String why = guardMissing(arr, idx, s -> "check.divisor".equals(s.get("k")) && Objects.equals(s.get("divisor"), right), reads);
                        if (why != null) {
                            err("V-DIV-1", p + "/right", why);
                        }
                    }
                }
                case "cmp" -> {
                    guards(e.get("left"), p + "/left", arr, idx, false);
                    guards(e.get("right"), p + "/right", arr, idx, false);
                }
                case "unop", "conv", "nullcmp" -> guards(e.get("arg"), p + "/arg", arr, idx, false);
                case "alen" -> {
                    String a = localName(e.get("array"));
                    if (a != null) {
                        nnCheck(a, p, arr, idx);
                    }
                }
                case "load" -> {
                    if (e.get("place") instanceof Map<?, ?> pm && "elem".equals(pm.get("k")) && members(pm, "elem", p, false)) {
                        Map<String, Object> pl = Json.m(pm);
                        guards(pl.get("index"), p + "/place/index", arr, idx, false);
                        if (wholeValue) {
                            elemChecks(pl, p + "/place", arr, idx);
                        }
                    }
                }
                case "newarray" -> {
                    guards(e.get("length"), p + "/length", arr, idx, false);
                    if (wholeValue) {
                        newCheck(e.get("length"), p + "/length", arr, idx);
                    }
                }
                case "multianewarray" -> {
                    if (e.get("lengths") instanceof List<?> ls) {
                        for (int i = 0; i < ls.size(); i++) {
                            guards(ls.get(i), p + "/lengths/" + i, arr, idx, false);
                            if (wholeValue) {
                                newCheck(ls.get(i), p + "/lengths/" + i, arr, idx);
                            }
                        }
                    }
                }
                default -> { }
            }
        }

        /** V-NN-1 and V-IDX-1 for an elem place of the statement at idx. */
        void elemChecks(Map<String, Object> pl, String p, List<Object> arr, int idx) {
            String a = localName(pl.get("array"));
            if (a != null) {
                nnCheck(a, p, arr, idx);
            }
            Object arrayNode = pl.get("array");
            Object indexNode = pl.get("index");
            Set<String> reads = new HashSet<>();
            reads(arrayNode, reads);
            reads(indexNode, reads);
            String why = guardMissing(arr, idx, s -> "check.index".equals(s.get("k")) && Objects.equals(s.get("array"), arrayNode)
                    && Objects.equals(s.get("index"), indexNode), reads);
            if (why != null) {
                err("V-IDX-1", p, why);
            }
        }

        void nnCheck(String a, String p, List<Object> arr, int idx) {
            String why = guardMissing(arr, idx, s -> "check.nonnull".equals(s.get("k")) && a.equals(localName(s.get("place"))), Set.of(a));
            if (why != null) {
                err("V-NN-1", p, why);
            }
        }

        void newCheck(Object count, String p, List<Object> arr, int idx) {
            Set<String> reads = new HashSet<>();
            reads(count, reads);
            String why = guardMissing(arr, idx, s -> "check.newsize".equals(s.get("k")) && Objects.equals(s.get("length"), count), reads);
            if (why != null) {
                err("V-NEW-1", p, why);
            }
        }

        /**
         * Null when an earlier statement of the same array satisfies isGuard with no statement strictly between it and the use writing a
         * local of reads; otherwise the reason.
         */
        String guardMissing(List<Object> arr, int idx, Predicate<Map<String, Object>> isGuard, Set<String> reads) {
            for (int j = idx - 1; j >= 0; j--) {
                if (!(arr.get(j) instanceof Map<?, ?>)) {
                    continue;
                }
                Map<String, Object> sj = Json.m(arr.get(j));
                if (isGuard.test(sj)) {
                    return null;
                }
                Set<String> w = new HashSet<>();
                writes(sj, w);
                for (String r : reads) {
                    if (w.contains(r)) {
                        return "no guard: " + r + " is assigned between the check and the use (statement " + j + ")";
                    }
                }
            }
            return "no earlier check of the same array statement";
        }

        /** The locals that an expression, a place or a condition reads: loads, the places and the alens name. */
        void reads(Object e, Set<String> out) {
            if (!(e instanceof Map<?, ?> m)) {
                return;
            }
            if ("local".equals(m.get("k"))) {
                if (m.get("name") instanceof String n) {
                    out.add(n);
                }
                return;
            }
            for (String key : List.of("place", "array", "index", "arg", "left", "right", "length")) {
                reads(m.get(key), out);
            }
            if (m.get("lengths") instanceof List<?> ls) {
                for (Object x : ls) {
                    reads(x, out);
                }
            }
        }

        record Named(List<Object> arr, String ptr) {}

        /** The statement arrays that a statement holds, in text order, with their pointers. */
        List<Named> childArrays(Map<String, Object> s, String p) {
            List<Named> r = new ArrayList<>();
            if (!(s.get("k") instanceof String k)) {
                return r;
            }
            switch (k) {
                case "if" -> {
                    add(r, s.get("then"), p + "/then");
                    add(r, s.get("else"), p + "/else");
                }
                case "switch" -> {
                    if (s.get("cases") instanceof List<?> cs) {
                        for (int i = 0; i < cs.size(); i++) {
                            if (cs.get(i) instanceof Map<?, ?> cm) {
                                add(r, cm.get("body"), p + "/cases/" + i + "/body");
                            }
                        }
                    }
                    add(r, s.get("default"), p + "/default");
                }
                case "loop", "block" -> add(r, s.get("body"), p + "/body");
                default -> { }
            }
            return r;
        }

        private void add(List<Named> r, Object arr, String p) {
            if (arr instanceof List<?> l) {
                r.add(new Named(Json.l(l), p));
            }
        }

        /** The locals assigned in the statement or anywhere inside it (outlines expanded). */
        void writes(Map<String, Object> s, Set<String> out) {
            if (!(s.get("k") instanceof String k)) {
                return;
            }
            switch (k) {
                case "assign" -> {
                    if (s.get("local") instanceof String l) {
                        out.add(l);
                    }
                }
                case "if", "switch", "loop", "block" -> {
                    for (Named n : childArrays(s, "")) {
                        for (Object x : n.arr()) {
                            if (x instanceof Map<?, ?>) {
                                writes(Json.m(x), out);
                            }
                        }
                    }
                }
                case "outlined" -> {
                    Map<String, Object> o = s.get("outline") instanceof Long id ? outlineById.get(id) : null;
                    if (o != null) {
                        for (Object x : Json.l(o.get("body"))) {
                            if (x instanceof Map<?, ?>) {
                                writes(Json.m(x), out);
                            }
                        }
                    }
                }
                default -> { }
            }
        }

        // -------------------------------------------------------------- completes (3.3)

        List<Object> arr(Map<String, Object> s, String key) {
            return s.get(key) instanceof List<?> l ? Json.l(l) : List.of();
        }

        boolean completesArr(List<Object> arr) {
            return arr.isEmpty() || !(arr.get(arr.size() - 1) instanceof Map<?, ?>) || completes(Json.m(arr.get(arr.size() - 1)));
        }

        boolean completes(Map<String, Object> s) {
            if (!(s.get("k") instanceof String kind) || !STMT_KINDS.contains(kind)) {
                return true; // a node of no statement kind is reported elsewhere (V-KIND-1); it adds no V-BODY-1
            }
            if (List.of("break", "continue", "return").contains(kind)) {
                return false; // by kind, whatever else is wrong with the node
            }
            if (!members(s, kind, "", false)) {
                return true; // a malformed compound statement is reported elsewhere (V-SYN-2); it adds no V-BODY-1
            }
            switch (kind) {
                case "if":
                    return completesArr(arr(s, "then")) || completesArr(arr(s, "else"));
                case "switch": {
                    for (Object c : arr(s, "cases")) {
                        if (c instanceof Map<?, ?> cm && completesArr(arr(Json.m(cm), "body"))) {
                            return true;
                        }
                    }
                    return completesArr(arr(s, "default"));
                }
                case "loop":
                    return breaksTo(arr(s, "body"), s.get("id"));
                case "block":
                    return completesArr(arr(s, "body")) || breaksTo(arr(s, "body"), s.get("id"));
                case "outlined": {
                    Map<String, Object> o = s.get("outline") instanceof Long id ? outlineById.get(id) : null;
                    return o == null || completesArr(arr(o, "body"));
                }
                default:
                    return true;
            }
        }

        boolean breaksTo(List<Object> arr, Object label) {
            for (Object x : arr) {
                if (!(x instanceof Map<?, ?>) || !(Json.m(x).get("k") instanceof String)) {
                    continue;
                }
                Map<String, Object> s = Json.m(x);
                switch ((String) s.get("k")) {
                    case "break" -> {
                        if (label != null && label.equals(s.get("target"))) {
                            return true;
                        }
                    }
                    case "if", "switch", "loop", "block" -> {
                        for (Named c : childArrays(s, "")) {
                            if (breaksTo(c.arr(), label)) {
                                return true;
                            }
                        }
                    }
                    case "outlined" -> {
                        Map<String, Object> o = s.get("outline") instanceof Long id ? outlineById.get(id) : null;
                        if (o != null && breaksTo(arr(o, "body"), label)) {
                            return true;
                        }
                    }
                    default -> { }
                }
            }
            return false;
        }
    }

    // ------------------------------------------------------------------ operations (3.2.1)

    /** The operand types and the result type of each operation; the second operand is null for a unop and a conv. */
    private static final Map<String, String[]> SIGS = new HashMap<>();
    private static final Map<String, String> KINDOF = new HashMap<>();

    private static void op(String kind, String ops, String l, String r, String res) {
        for (String o : ops.split(" ")) {
            SIGS.put(o, new String[] {l, r, res});
            KINDOF.put(o, kind);
        }
    }

    static {
        op("binop", "iadd isub imul idiv irem iand ior ixor ishl ishr iushr", "I", "I", "I");
        op("binop", "ladd lsub lmul ldiv lrem land lor lxor", "J", "J", "J");
        op("binop", "lshl lshr lushr", "J", "I", "J");
        op("binop", "lcmp", "J", "J", "I");
        op("unop", "ineg", "I", null, "I");
        op("unop", "lneg", "J", null, "J");
        op("conv", "i2l", "I", null, "J");
        op("conv", "l2i", "J", null, "I");
        op("conv", "i2b i2s i2c", "I", null, "I");
        op("conv", "ofBool", "Z", null, "I");
        op("conv", "ofByte", "B", null, "I");
        op("conv", "ofShort", "S", null, "I");
        op("conv", "ofChar", "C", null, "I");
        op("conv", "toBool", "I", null, "Z");
        op("conv", "toByte", "I", null, "B");
        op("conv", "toShort", "I", null, "S");
        op("conv", "toChar", "I", null, "C");
    }
}
