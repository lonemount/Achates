package achates.lift;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/**
 * SCRATCH, M2-T1a: a literal validator of docs/ir-spec.md section 10 (and 10a) over documents as JSON maps. It reports the
 * rule ids that the spec names; messages are short. Not the validator of frontend/ir.
 */
final class Validator {
    final List<String> errors = new ArrayList<>();
    private String method = "-";

    static List<String> validate(Map<String, Object> doc) {
        Validator v = new Validator();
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

    private static final Map<String, List<String>> REQUIRED = new HashMap<>();
    private static final Map<String, List<String>> OPTIONAL = new HashMap<>();

    private static void shape(String kind, String required, String optional) {
        REQUIRED.put(kind, required.isEmpty() ? List.of() : List.of(required.split(",")));
        OPTIONAL.put(kind, optional.isEmpty() ? List.of() : List.of(optional.split(",")));
    }

    static {
        shape("document", "schema,methods", "");
        shape("lifted", "id,compiler,params,ret,locals,body", "outlines");
        shape("refused", "id,compiler,refused", "");
        shape("param", "name,type,nullable,unsigned", "");
        shape("ret", "type,nullable,unsigned", "");
        shape("local", "name,type", "");
        shape("reason", "code", "detail,at,line");
        shape("outline", "id,body", "");
        shape("case", "keys,body", "");
        shape("local-place", "k,name", "");
        shape("const", "k,type,value", "");
        shape("load", "k,place", "");
        shape("unop", "k,op,arg", "");
        shape("conv", "k,op,arg", "");
        shape("binop", "k,op,left,right", "");
        shape("cmp", "k,op,left,right", "");
        shape("call-value", "k,target,args", "");
        shape("assign", "k,local,value", "line");
        shape("check.divisor", "k,divisor", "line");
        shape("return", "k,value", "line");
        shape("call", "k,target,args", "line");
        shape("if", "k,cond,then,else", "line");
        shape("switch", "k,selector,cases,default", "line");
        shape("loop", "k,id,body", "");
        shape("block", "k,id,body", "");
        shape("break", "k,target", "");
        shape("continue", "k,target", "");
        shape("outlined", "k,outline", "");
    }

    private boolean members(Object node, String shape, String ptr) {
        if (!(node instanceof Map<?, ?> m)) {
            err("V-SYN-2", ptr, "not an object");
            return false;
        }
        boolean ok = true;
        for (String r : REQUIRED.get(shape)) {
            if (!m.containsKey(r)) {
                err("V-SYN-2", ptr, "missing member " + r);
                ok = false;
            }
        }
        for (Object key : m.keySet()) {
            if (!REQUIRED.get(shape).contains(key) && !OPTIONAL.get(shape).contains(key)) {
                err("V-SYN-2", ptr, "unexpected member " + key);
                ok = false;
            }
        }
        return ok;
    }

    // ------------------------------------------------------------------ document

    private Map<String, Map<String, Object>> byId = new LinkedHashMap<>();

    void document(Map<String, Object> doc) {
        if (!members(doc, "document", "")) {
            return;
        }
        if (!"achates-ir/0.1".equals(doc.get("schema"))) {
            err("V-DOC-1", "/schema", "schema");
            return;
        }
        List<Object> ms = Json.l(doc.get("methods"));
        if (ms.isEmpty()) {
            err("V-DOC-2", "/methods", "empty");
        }
        String prev = null;
        for (int i = 0; i < ms.size(); i++) {
            Map<String, Object> m = Json.m(ms.get(i));
            String id = (String) m.get("id");
            if (prev != null && id != null && MethodIds.compareUtf8(prev, id) >= 0) {
                method = id;
                err("V-DOC-2", "/methods/" + i + "/id", "order");
            }
            prev = id;
            if (id != null) {
                byId.put(id, m);
                if (!id.matches("[^#]+#(<init>|<clinit>|[^#.;\\[/()<>]+)\\(.*\\).+") || id.chars().anyMatch(c -> c <= 0x20)) {
                    method = id;
                    err("V-ID-1", "/methods/" + i + "/id", "id");
                }
            }
        }
        for (int i = 0; i < ms.size(); i++) {
            method((Map<String, Object>) ms.get(i), "/methods/" + i);
        }
    }

    private void method(Map<String, Object> m, String ptr) {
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
            "MONITOR", "UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG");
    private static final Set<String> NEEDS_DETAIL = Set.of("UNSUPPORTED_INSN", "FLOAT", "UNSUPPORTED_TYPE", "UNKNOWN_EXTERNAL");

    private void reasons(List<Object> rs, String ptr) {
        if (rs.isEmpty()) {
            err("V-RSN-1", ptr, "no reason");
        }
        BlockLifter.Reason prev = null;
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
            if (r.get("detail") instanceof String d && (d.isEmpty() || d.chars().anyMatch(c -> c < 0x20 || c == 0x7f))) {
                err("V-RSN-1", p + "/detail", "detail");
            }
            if (!CODES.contains(code)) {
                err("V-RSN-3", p + "/code", "code is not one of the eight");
            } else if (NEEDS_DETAIL.contains(code) != r.containsKey("detail")) {
                err("V-RSN-3", p, "detail required or forbidden for " + code);
            }
            if (code.equals("UNKNOWN_EXTERNAL") || code.equals("IRREDUCIBLE_CFG")) {
                if (!r.containsKey("at")) {
                    err("V-RSN-4", p, code + " has an at");
                }
                if (code.equals("UNKNOWN_EXTERNAL") && r.get("detail") instanceof String d && !d.matches("[^#()]+#[^#()]+\\(.*\\).+")) {
                    err("V-RSN-4", p + "/detail", "detail is a method id");
                }
            }
            BlockLifter.Reason cur = new BlockLifter.Reason(code, (String) r.get("detail"), r.get("at") == null ? null : (int) (long) (Long) r.get("at"),
                    r.get("line") == null ? null : (int) (long) (Long) r.get("line"));
            if (prev != null && BlockLifter.compare(prev, cur) >= 0) {
                err("V-RSN-2", p, "order or duplicate");
            }
            prev = cur;
            if (r.get("at") instanceof Long a && (a < 0 || a > 65535) || r.get("line") instanceof Long l && (l < 1 || l > 65535)) {
                err("V-SYN-3", p, "range");
            }
        }
    }

    // ------------------------------------------------------------------ one lifted method

    private final class Lifted {
        final Map<String, Object> m;
        final String ptr;
        final Map<String, Character> vars = new LinkedHashMap<>();
        final Set<String> params = new LinkedHashSet<>();
        final Set<String> zParams = new LinkedHashSet<>();
        char ret;
        List<Object> outlines = List.of();
        final Map<Long, Integer> outlineRefs = new HashMap<>();
        final Map<Long, Map<String, Object>> outlineById = new LinkedHashMap<>();
        final List<String> firstAssigned = new ArrayList<>(); // text order
        final Set<String> assignedSomewhere = new HashSet<>();
        final List<long[]> labelsInText = new ArrayList<>(); // pre-order ids
        long nextLabel = 0;
        int maxNesting = 0;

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
            if (!(m.get("body") instanceof List<?> body)) {
                err("V-SYN-2", ptr + "/body", "not an array");
                return;
            }
            physical(Json.l(body), ptr + "/body");
            for (Object o : outlines) {
                if (o instanceof Map<?, ?> om && om.get("body") instanceof List<?> ob) {
                    physical(Json.l(ob), ptr + "/outlines/" + om.get("id") + "/body");
                }
            }
            Scope sc = new Scope();
            Set<String> da = new HashSet<>(params);
            if (body.isEmpty()) {
                err("V-BODY-1", ptr + "/body", "empty body");
                return;
            }
            Set<String> out = block(Json.l(body), ptr + "/body", da, sc, 1, true);
            checkCopies(Json.l(body));
            if (completesArr(Json.l(body))) {
                err("V-BODY-1", ptr + "/body", "the body can complete normally");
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
            // V-LBL-1: pre-order numbering
            // (checked while walking: see label())
        }

        void checkCopies(List<Object> body) {
            int i = 0;
            for (String z : zParams) {
                boolean ok = false;
                if (i < body.size() && body.get(i) instanceof Map<?, ?> b && "assign".equals(b.get("k"))
                        && b.get("value") instanceof Map<?, ?> v && "conv".equals(v.get("k")) && "ofBool".equals(v.get("op"))
                        && v.get("arg") instanceof Map<?, ?> a && a.get("place") instanceof Map<?, ?> pl && z.equals(pl.get("name"))
                        && vars.get(b.get("local")) != null && vars.get(b.get("local")) == 'I' && !params.contains(b.get("local"))) {
                    ok = true;
                }
                if (!ok) {
                    err("V-BOOL-1", ptr + "/body/" + i, "the body starts with one copy statement per Z parameter");
                }
                if (zLoads.getOrDefault(z, 0) != 1) {
                    err("V-BOOL-1", ptr + "/body", "the Z parameter " + z + " is loaded " + zLoads.getOrDefault(z, 0) + " times");
                }
                i++;
            }
        }

        void signature() {
            String id = method;
            int open = id.indexOf('(');
            int close = id.indexOf(')');
            List<Character> want = new ArrayList<>();
            char wantRet = '?';
            boolean good = open > 0 && close > open;
            if (good) {
                for (int i = open + 1; i < close; ) {
                    char c = id.charAt(i);
                    if (c == 'L') {
                        i = id.indexOf(';', i) + 1;
                        want.add('L');
                    } else if (c == '[') {
                        while (id.charAt(i) == '[') {
                            i++;
                        }
                        if (id.charAt(i) == 'L') {
                            i = id.indexOf(';', i);
                        }
                        i++;
                        want.add('[');
                    } else {
                        want.add(c);
                        i++;
                    }
                }
                wantRet = id.charAt(close + 1);
            }
            List<Object> ps = m.get("params") instanceof List<?> l ? Json.l(l) : List.of();
            if (ps.size() != want.size()) {
                err("V-SIG-1", ptr + "/params", "count");
            }
            for (int i = 0; i < ps.size(); i++) {
                String p = ptr + "/params/" + i;
                if (!members(ps.get(i), "param", p)) {
                    continue;
                }
                Map<String, Object> pm = Json.m(ps.get(i));
                String type = (String) pm.get("type");
                if (!List.of("Z", "I", "J").contains(type)) {
                    err("V-TYP-1", p + "/type", "type");
                }
                if (i < want.size() && !String.valueOf(want.get(i)).equals(type)) {
                    err("V-SIG-1", p + "/type", "descriptor says " + want.get(i));
                }
                if (!Boolean.FALSE.equals(pm.get("nullable")) || !Boolean.FALSE.equals(pm.get("unsigned"))) {
                    err("V-FLAG-1", p, "flags");
                }
                String name = (String) pm.get("name");
                if (!name.matches("[A-Za-z_][A-Za-z0-9_]*") || vars.containsKey(name)) {
                    err("V-NAME-1", p + "/name", "name");
                }
                vars.put(name, type.charAt(0));
                params.add(name);
                if (type.equals("Z")) {
                    zParams.add(name);
                }
            }
            if (m.get("ret") instanceof Map<?, ?> r && members(r, "ret", ptr + "/ret")) {
                String type = (String) r.get("type");
                if (!List.of("Z", "I", "J").contains(type)) {
                    err("V-TYP-1", ptr + "/ret/type", "type");
                }
                if (wantRet != '?' && !String.valueOf(wantRet).equals(type)) {
                    err("V-SIG-1", ptr + "/ret/type", "descriptor says " + wantRet);
                }
                ret = type.charAt(0);
            }
            List<Object> ls = m.get("locals") instanceof List<?> l ? Json.l(l) : List.of();
            for (int i = 0; i < ls.size(); i++) {
                String p = ptr + "/locals/" + i;
                if (!members(ls.get(i), "local", p)) {
                    continue;
                }
                Map<String, Object> lm = Json.m(ls.get(i));
                String type = (String) lm.get("type");
                if (!List.of("I", "J").contains(type)) {
                    err("V-TYP-1", p + "/type", "local type");
                }
                String name = (String) lm.get("name");
                if (!name.matches("[A-Za-z_][A-Za-z0-9_]*") || vars.containsKey(name)) {
                    err("V-NAME-1", p + "/name", "name");
                }
                vars.put(name, type.charAt(0));
            }
        }

        // scope: enclosing labels (innermost last)
        final class Scope {
            final List<long[]> labels = new ArrayList<>(); // {id, isLoop}
            final Map<Long, Set<String>> breakSets = new HashMap<>();
            final Map<Long, Boolean> breakSeen = new HashMap<>();
        }

        // -------------------------------------------------------------- statements

        Set<String> block(List<Object> stmts, String p, Set<String> in, Scope sc, int level, boolean topOfRoot) {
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
            String kind = (String) s.get("k");
            if (kind == null || !REQUIRED.containsKey(kind) || !List.of("assign", "check.divisor", "return", "call", "if", "switch", "loop", "block", "break", "continue", "outlined").contains(kind)) {
                if (kind != null && List.of("store", "throw", "check.nonnull", "check.index", "check.newsize").contains(kind)) {
                    err("V-KIND-1", p, "reserved statement " + kind);
                } else {
                    err("V-KIND-1", p, "not a statement kind: " + kind);
                }
                return da;
            }
            if (!members(s, kind, p)) {
                return da;
            }
            checkLine(s, p);
            switch (kind) {
                case "assign" -> {
                    Map<String, Object> v = Json.m(s.get("value"));
                    char vt;
                    int[] depth = {0};
                    if ("call".equals(v.get("k"))) {
                        vt = call(v, true, p + "/value", da, depth, arr, index);
                    } else {
                        vt = expr(v, p + "/value", da, depth);
                        divisions(v, p + "/value", arr, index);
                    }
                    depthCheck(depth[0], p + "/value");
                    String local = (String) s.get("local");
                    Character lt = vars.get(local);
                    if (lt == null) {
                        err("V-ASG-1", p + "/local", "not declared");
                    } else {
                        if (zParams.contains(local)) {
                            err("V-ASG-1", p + "/local", "a Z parameter is not a target");
                        }
                        if (vt != '?' && lt != vt) {
                            err("V-ASG-1", p + "/value", "type " + vt + " into " + lt);
                        }
                    }
                    Set<String> out = da == null ? null : new HashSet<>(da);
                    if (out != null && lt != null) {
                        out.add(local);
                    }
                    return out;
                }
                case "check.divisor" -> {
                    int[] depth = {0};
                    char t = expr(s.get("divisor"), p + "/divisor", da, depth);
                    divisions(s.get("divisor"), p + "/divisor", arr, index);
                    depthCheck(depth[0], p + "/divisor");
                    if (t != '?' && t != 'I' && t != 'J') {
                        err("V-CHK-1", p + "/divisor", "type " + t);
                    }
                    return da;
                }
                case "return" -> {
                    int[] depth = {0};
                    returnNode = s.get("value");
                    char t = expr(s.get("value"), p + "/value", da, depth);
                    divisions(s.get("value"), p + "/value", arr, index);
                    depthCheck(depth[0], p + "/value");
                    char want = ret == 'Z' ? 'Z' : ret;
                    if (ret == 'Z') {
                        Map<String, Object> v = Json.m(s.get("value"));
                        if (!("conv".equals(v.get("k")) && "toBool".equals(v.get("op")))) {
                            err("V-RET-1", p + "/value", "a Z return is a toBool node");
                        }
                    } else if (t != '?' && t != want) {
                        err("V-RET-1", p + "/value", "type " + t + " returned from " + ret);
                    }
                    return null;
                }
                case "call" -> {
                    int[] depth = {0};
                    call(s, false, p, da, depth, arr, index);
                    depthCheck(depth[0], p);
                    return da;
                }
                case "if" -> {
                    int[] depth = {0};
                    Object c = s.get("cond");
                    cond(c, p + "/cond", da, depth);
                    if (c instanceof Map<?, ?> cm && "cmp".equals(cm.get("k"))) {
                        divisions(Json.m(cm).get("left"), p + "/cond/left", arr, index);
                        divisions(Json.m(cm).get("right"), p + "/cond/right", arr, index);
                    }
                    depthCheck(depth[0], p + "/cond");
                    Set<String> a = block(Json.l(s.get("then")), p + "/then", da, sc, level + 1, false);
                    Set<String> b = block(Json.l(s.get("else")), p + "/else", da, sc, level + 1, false);
                    return meet(a, b);
                }
                case "switch" -> {
                    int[] depth = {0};
                    char t = expr(s.get("selector"), p + "/selector", da, depth);
                    divisions(s.get("selector"), p + "/selector", arr, index);
                    depthCheck(depth[0], p + "/selector");
                    if (t != '?' && t != 'I') {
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
                        Set<String> o = block(Json.l(c.get("body")), cp + "/body", da, sc, level + 1, false);
                        out = first ? o : meet(out, o);
                        first = false;
                    }
                    Set<String> o = block(Json.l(s.get("default")), p + "/default", da, sc, level + 1, false);
                    out = first ? o : meet(out, o);
                    return out;
                }
                case "loop", "block" -> {
                    long id = label(s, p);
                    boolean loop = kind.equals("loop");
                    sc.labels.add(new long[] {id, loop ? 1 : 0});
                    sc.breakSets.remove(id);
                    sc.breakSeen.remove(id);
                    Set<String> out = block(Json.l(s.get("body")), p + "/body", da, sc, level + 1, false);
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
                    if (!(b instanceof Long id) || !outlineById.containsKey(id)) {
                        err("V-OUT-1", p + "/outline", "no such outline");
                        return da;
                    }
                    outlineRefs.merge(id, 1, Integer::sum);
                    if (outlineRefs.get(id) > 1) {
                        return da;
                    }
                    Map<String, Object> o = outlineById.get(id);
                    return block(Json.l(o.get("body")), ptr + "/outlines/" + id + "/body", da, sc, 1, true);
                }
                default -> {
                    return da;
                }
            }
        }

        long label(Map<String, Object> s, String p) {
            Object id = s.get("id");
            if (!(id instanceof Long l)) {
                err("V-SYN-2", p + "/id", "id is not an integer");
                return -1;
            }
            if (l < 0 || l > 65535) {
                err("V-SYN-3", p + "/id", "range");
            }
            return l;
        }

        /** The physical order of the text: the body, then each outline in id order (V-LBL-1, V-LOC-1). */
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
                if (("loop".equals(k) || "block".equals(k))) {
                    if (!(s.get("id") instanceof Long id) || id != nextLabel) {
                        err("V-LBL-1", sp + "/id", "label ids are 0, 1, 2, ... in the order of the text; expected " + nextLabel);
                    }
                    nextLabel++;
                }
                if (k instanceof String ks && List.of("if", "switch", "loop", "block").contains(ks) && members(s, ks, sp)) {
                    if (ks.equals("if")) {
                        physical(Json.l(s.get("then")), sp + "/then");
                        physical(Json.l(s.get("else")), sp + "/else");
                    } else if (ks.equals("switch")) {
                        List<Object> cs = Json.l(s.get("cases"));
                        for (int c = 0; c < cs.size(); c++) {
                            if (cs.get(c) instanceof Map<?, ?> cm && cm.get("body") instanceof List<?> cb) {
                                physical(Json.l(cb), sp + "/cases/" + c + "/body");
                            }
                        }
                        physical(Json.l(s.get("default")), sp + "/default");
                    } else {
                        physical(Json.l(s.get("body")), sp + "/body");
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
            if (k instanceof String s && s.matches("0|-?[1-9][0-9]*")) {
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

        void depthCheck(int d, String p) {
            if (d > 64) {
                err("V-SYN-4", p, "depth " + d);
            }
        }

        // -------------------------------------------------------------- calls (V-CALL-1, V-CALL-2)

        char call(Map<String, Object> c, boolean asValue, String p, Set<String> da, int[] depth, List<Object> arr, int index) {
            if (!members(c, asValue ? "call-value" : "call", p)) {
                return '?';
            }
            String target = (String) c.get("target");
            List<Object> args = Json.l(c.get("args"));
            int open = target.indexOf('(');
            int close = target.indexOf(')');
            char rt = '?';
            List<Character> want = new ArrayList<>();
            if (open > 0 && close > open) {
                for (int i = open + 1; i < close; ) {
                    char ch = target.charAt(i);
                    if (ch == 'L') {
                        i = target.indexOf(';', i) + 1;
                        want.add('L');
                    } else if (ch == '[') {
                        while (target.charAt(i) == '[') {
                            i++;
                        }
                        if (target.charAt(i) == 'L') {
                            i = target.indexOf(';', i);
                        }
                        i++;
                        want.add('[');
                    } else {
                        want.add(ch);
                        i++;
                    }
                }
                rt = target.charAt(close + 1);
            } else {
                err("V-ID-1", p + "/target", "target is not an id");
            }
            for (char w : want) {
                if (w != 'I' && w != 'J') {
                    err("V-CALL-1", p + "/target", "a parameter of type " + w + " is not callable in M2");
                    break;
                }
            }
            if (rt != 'I' && rt != 'J' && rt != 'Z') {
                err("V-CALL-1", p + "/target", "return type " + rt + " is not callable in M2");
            }
            if (args.size() != want.size()) {
                err("V-CALL-1", p + "/args", "argument count");
            }
            int d = 0;
            for (int i = 0; i < args.size(); i++) {
                int[] ad = {0};
                char at = expr(args.get(i), p + "/args/" + i, da, ad);
                divisions(args.get(i), p + "/args/" + i, arr, index);
                d = Math.max(d, ad[0]);
                if (i < want.size() && at != '?' && at != want.get(i)) {
                    err("V-CALL-1", p + "/args/" + i, "argument type " + at + " for " + want.get(i));
                }
            }
            depth[0] = Math.max(depth[0], 1 + d);
            Map<String, Object> callee = byId.get(target);
            if (callee == null || callee.containsKey("refused")) {
                err("V-CALL-2", p + "/target", "the target is not a lifted method of the document");
            }
            return rt == 'Z' ? 'I' : rt;
        }

        // -------------------------------------------------------------- expressions

        char cond(Object node, String p, Set<String> da, int[] depth) {
            if (!(node instanceof Map<?, ?> m) || !"cmp".equals(m.get("k"))) {
                err("V-KIND-1", p, "the condition of an if is a cmp node");
                return '?';
            }
            if (!members(m, "cmp", p)) {
                return '?';
            }
            if (!List.of("icmpeq", "icmpne", "icmplt", "icmpge", "icmpgt", "icmple").contains(m.get("op"))) {
                err("V-COND-1", p + "/op", "not a comparison");
            }
            int[] dl = {0};
            int[] dr = {0};
            char l = expr(m.get("left"), p + "/left", da, dl);
            char r = expr(m.get("right"), p + "/right", da, dr);
            if ((l != '?' && l != 'I') || (r != '?' && r != 'I')) {
                err("V-COND-1", p, "operands of a cmp are int");
            }
            depth[0] = Math.max(depth[0], 1 + Math.max(dl[0], dr[0]));
            return 'Z';
        }

        char expr(Object node, String p, Set<String> da, int[] depth) {
            if (!(node instanceof Map<?, ?>)) {
                err("V-SYN-2", p, "expression is not an object");
                return '?';
            }
            Map<String, Object> e = Json.m(node);
            String kind = (String) e.get("k");
            if (kind == null || !List.of("const", "load", "unop", "binop", "conv").contains(kind)) {
                if (List.of("alen", "new", "newarray", "multianewarray").contains(kind)) {
                    err("V-KIND-1", p, "reserved expression kind " + kind);
                } else {
                    err("V-KIND-1", p, "not an expression kind: " + kind);
                }
                return '?';
            }
            if (!members(e, kind, p)) {
                return '?';
            }
            switch (kind) {
                case "const" -> {
                    depth[0] = Math.max(depth[0], 1);
                    String t = (String) e.get("type");
                    String v = (String) e.get("value");
                    if (!"I".equals(t) && !"J".equals(t) || !v.matches("0|-?[1-9][0-9]*")) {
                        err("V-CONST-1", p, "constant");
                        return '?';
                    }
                    try {
                        if (t.equals("I")) {
                            Integer.parseInt(v);
                        } else {
                            Long.parseLong(v);
                        }
                    } catch (NumberFormatException x) {
                        err("V-CONST-1", p, "range");
                    }
                    return t.charAt(0);
                }
                case "load" -> {
                    depth[0] = Math.max(depth[0], 1);
                    Object pl = e.get("place");
                    if (!(pl instanceof Map<?, ?> pm) || !"local".equals(pm.get("k"))) {
                        err("V-KIND-1", p + "/place", "place kind");
                        return '?';
                    }
                    if (!members(pm, "local-place", p + "/place")) {
                        return '?';
                    }
                    String name = (String) pm.get("name");
                    Character t = vars.get(name);
                    if (t == null) {
                        err("V-USE-1", p, "undeclared " + name);
                        return '?';
                    }
                    if (zParams.contains(name)) {
                        err("V-BOOL-1", p, "a load of a Z parameter outside its copy");
                        return 'Z';
                    }
                    if (da != null && !params.contains(name) && !da.contains(name)) {
                        err("V-USE-2", p, name + " is not assigned on every path");
                    }
                    return t;
                }
                case "unop", "conv", "binop" -> {
                    String op = (String) e.get("op");
                    char[] sig = SIGS.get(op);
                    if (sig == null || !KINDOF.get(op).equals(kind)) {
                        err(op != null && (op.equals("i2b") || op.equals("i2s") || op.equals("i2c")) ? "V-KIND-1" : "V-TYPE-1", p, "not an operation of its class: " + op);
                        return '?';
                    }
                    int d = 0;
                    boolean okTypes = true;
                    if (kind.equals("binop")) {
                        int[] dl = {0};
                        int[] dr = {0};
                        char l = expr(e.get("left"), p + "/left", da, dl);
                        char r = expr(e.get("right"), p + "/right", da, dr);
                        d = 1 + Math.max(dl[0], dr[0]);
                        if ((l != '?' && l != sig[0]) || (r != '?' && r != sig[1])) {
                            err(op.equals("lcmp") ? "V-TYPE-2" : "V-TYPE-1", p, "operand types of " + op);
                        }
                    } else {
                        int[] da2 = {0};
                        Object argNode = e.get("arg");
                        char a;
                        if (op.equals("ofBool")) {
                            a = ofBoolArg(argNode, p + "/arg");
                            da2[0] = 1;
                        } else {
                            a = expr(argNode, p + "/arg", da, da2);
                        }
                        d = 1 + da2[0];
                        if (a != '?' && a != sig[0]) {
                            err("V-TYPE-1", p, "operand type of " + op);
                        }
                        if (op.equals("toBool") && e != returnNode) {
                            err("V-BOOL-1", p, "toBool occurs only as the value of the return");
                        }
                    }
                    depth[0] = Math.max(depth[0], d);
                    return sig[2];
                }
                default -> {
                    return '?';
                }
            }
        }

        Object returnNode;
        final Map<String, Integer> zLoads = new HashMap<>();

        char ofBoolArg(Object node, String p) {
            // V-BOOL-1: ofBool takes a load of a Z parameter, in its copy statement
            if (node instanceof Map<?, ?> m && "load".equals(m.get("k")) && m.get("place") instanceof Map<?, ?> pm && pm.get("name") instanceof String n && zParams.contains(n)) {
                zLoads.merge(n, 1, Integer::sum);
                return 'Z';
            }
            err("V-TYPE-1", p, "ofBool takes a Z parameter");
            return '?';
        }

        // -------------------------------------------------------------- V-DIV-1

        void divisions(Object expr, String p, List<Object> arr, int index) {
            if (!(expr instanceof Map<?, ?> e)) {
                return;
            }
            Map<String, Object> m = Json.m(e);
            String kind = (String) m.get("k");
            if (kind == null) {
                return;
            }
            if (kind.equals("binop")) {
                String op = (String) m.get("op");
                divisions(m.get("left"), p + "/left", arr, index);
                divisions(m.get("right"), p + "/right", arr, index);
                if (List.of("idiv", "irem", "ldiv", "lrem").contains(op)) {
                    Object right = m.get("right");
                    Set<String> reads = new HashSet<>();
                    readsOf(right, reads);
                    boolean ok = false;
                    for (int j = index - 1; j >= 0; j--) {
                        Map<String, Object> sj = Json.m(arr.get(j));
                        if ("check.divisor".equals(sj.get("k")) && Json.compactEquals(sj.get("divisor"), right)) {
                            ok = true;
                            break;
                        }
                        Set<String> w = new HashSet<>();
                        writes(sj, w);
                        for (String r : reads) {
                            if (w.contains(r)) {
                                err("V-DIV-1", p + "/right", "no guard: " + r + " is assigned between the check and the use (statement " + j + ")");
                                return;
                            }
                        }
                    }
                    if (!ok) {
                        err("V-DIV-1", p + "/right", "no earlier check.divisor of this divisor in the same array");
                    }
                }
            } else if (kind.equals("unop") || kind.equals("conv")) {
                divisions(m.get("arg"), p + "/arg", arr, index);
            }
        }

        void readsOf(Object e, Set<String> out) {
            Map<String, Object> m = Json.m(e);
            switch ((String) m.get("k")) {
                case "load" -> out.add((String) Json.m(m.get("place")).get("name"));
                case "unop", "conv" -> readsOf(m.get("arg"), out);
                case "binop" -> {
                    readsOf(m.get("left"), out);
                    readsOf(m.get("right"), out);
                }
                default -> { }
            }
        }

        /** The locals assigned in the statement or anywhere inside it (outlines expanded). */
        void writes(Map<String, Object> s, Set<String> out) {
            switch ((String) s.get("k")) {
                case "assign" -> out.add((String) s.get("local"));
                case "if", "switch", "loop", "block" -> {
                    for (List<Object> arr : Structurer.childArrays(s)) {
                        for (Object x : arr) {
                            writes(Json.m(x), out);
                        }
                    }
                }
                case "outlined" -> {
                    Map<String, Object> o = outlineById.get(s.get("outline"));
                    if (o != null) {
                        for (Object x : Json.l(o.get("body"))) {
                            writes(Json.m(x), out);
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
            Object kind = s.get("k");
            if (kind == null) {
                return true;
            }
            switch ((String) kind) {
                case "break", "continue", "return":
                    return false;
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
                    Map<String, Object> o = outlineById.get(s.get("outline"));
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
                        if (label.equals(s.get("target"))) {
                            return true;
                        }
                    }
                    case "if", "switch", "loop", "block" -> {
                        for (List<Object> c : Structurer.childArrays(s)) {
                            if (breaksTo(c, label)) {
                                return true;
                            }
                        }
                    }
                    case "outlined" -> {
                        Map<String, Object> o = outlineById.get(s.get("outline"));
                        if (o != null && breaksTo(Json.l(o.get("body")), label)) {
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

    private static final Map<String, char[]> SIGS = new HashMap<>();
    private static final Map<String, String> KINDOF = new HashMap<>();

    private static void op(String kind, String ops, String l, String r, String res) {
        for (String o : ops.split(" ")) {
            SIGS.put(o, new char[] {l.charAt(0), r.isEmpty() ? '-' : r.charAt(0), res.charAt(0)});
            KINDOF.put(o, kind);
        }
    }

    static {
        op("binop", "iadd isub imul idiv irem iand ior ixor ishl ishr iushr", "I", "I", "I");
        op("binop", "ladd lsub lmul ldiv lrem land lor lxor", "J", "J", "J");
        op("binop", "lshl lshr lushr", "J", "I", "J");
        op("binop", "lcmp", "J", "J", "I");
        op("unop", "ineg", "I", "", "I");
        op("unop", "lneg", "J", "", "J");
        op("conv", "i2l", "I", "", "J");
        op("conv", "l2i", "J", "", "I");
        op("conv", "ofBool", "Z", "", "I");
        op("conv", "toBool", "I", "", "Z");
    }
}
