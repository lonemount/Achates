import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * A stand-in for what the emitter reads from the checker (docs/naming.md, "Objects, calls and exceptions (M4)": "the resolution of
 * section 9 of that file, the manifest entry of each callee (`writes`, `returns`), and the type class of each class"), written by the
 * reviewer from docs/ownership.md sections 3, 4, 5, 5.1, 8 and 9 for the documents of this set. It is not the checker (M4-T3b): it
 * computes the bindings of a method whose every use is usable (`Null` or one path), the moves and the copies, the roots of the
 * allocations, the `writes` of each method over the call graph, and the three type classes; a document on which it would have to
 * report a reason it does not model stops with an exception, so that every document here stays inside what the checker accepts.
 * Rejections that the text of a document asks for come from its sidecar (`<stem>.facts.json`: `{"rejected": {"<id>": [reasons]}}`),
 * and a method that names an open class in its signature or locals is `UNSUPPORTED_TYPE` (section 3), as is every caller of a
 * rejected method (`UNKNOWN_EXTERNAL`, section 8, "Callees").
 */
public final class Facts4 implements Reemit4.Facts {
    static Map<String, Object> m(Object o) { return Reemit4.m(o); }
    static List<Object> l(Object o) { return Reemit4.l(o); }
    static String k(Object o) { return Reemit4.k(o); }
    static List<Object> arr(Object s, String key) { return Reemit4.arr(s, key); }

    final Reemit4 r4;
    final Map<String, Map<String, Object>> records = new LinkedHashMap<>();
    final Map<String, Map<String, Object>> methods = new LinkedHashMap<>();
    final Map<String, String> typeClass = new HashMap<>();
    final Map<String, Map<String, Object>> manifests = new LinkedHashMap<>();
    final Map<String, Map<Object, Reemit4.Entry>> resolutions = new HashMap<>();
    final Map<String, List<String>> writes = new HashMap<>();      // id -> parameter names
    final Map<String, List<Map<String, Object>>> rejectedBy;

    public Facts4(Map<String, Object> document, Reemit4 r4, Map<String, List<Map<String, Object>>> rejectedBy) {
        this.r4 = r4;
        this.rejectedBy = rejectedBy == null ? Map.of() : rejectedBy;
        for (Object r : arr(document, "classes")) records.put((String) m(r).get("name"), m(r));
        for (Object x : l(document.get("methods"))) methods.put((String) m(x).get("id"), m(x));
        classify();
        Map<String, Integer> count = new HashMap<>();
        for (String id : methods.keySet()) count.merge(Reemit4.classAndName(id), 1, Integer::sum);
        // the rejections that need no analysis
        Set<String> rejected = new HashSet<>();
        Map<String, List<Map<String, Object>>> reasons = new HashMap<>();
        for (var e : methods.entrySet()) {
            String id = e.getKey();
            Map<String, Object> mm = e.getValue();
            if (mm.containsKey("refused")) continue;
            List<Map<String, Object>> rs = new ArrayList<>();
            if (this.rejectedBy.containsKey(id)) rs.addAll(this.rejectedBy.get(id));
            Set<String> seen = new LinkedHashSet<>();
            for (Object p : l(mm.get("params"))) seen.add((String) m(p).get("type"));
            seen.add((String) m(mm.get("ret")).get("type"));
            for (Object p : l(mm.get("locals"))) seen.add((String) m(p).get("type"));
            for (String t : seen) if (Reemit4.isClassType(t) && !isType(Reemit4.className(t))) rs.add(reason("UNSUPPORTED_TYPE", t, null));
            if (!rs.isEmpty()) { rejected.add(id); reasons.put(id, rs); }
        }
        // the callees: a caller of a rejected method is rejected (section 8, "Callees"), to a fixpoint
        boolean changed = true;
        while (changed) {
            changed = false;
            for (var e : methods.entrySet()) {
                String id = e.getKey();
                if (e.getValue().containsKey("refused") || rejected.contains(id)) continue;
                for (String t : callees(e.getValue())) {
                    Map<String, Object> callee = methods.get(t);
                    if (callee == null || callee.containsKey("refused") || rejected.contains(t)) {
                        rejected.add(id); reasons.computeIfAbsent(id, x -> new ArrayList<>()).add(reason("UNKNOWN_EXTERNAL", t, null)); changed = true; break;
                    }
                }
            }
        }
        // the summaries: the analysis of every accepted method, repeated until no `writes` changes (section 5.1, "Strongly connected components")
        for (String id : methods.keySet()) if (!rejected.contains(id) && !methods.get(id).containsKey("refused")) writes.put(id, new ArrayList<>());
        changed = true;
        int rounds = 0;
        while (changed) {
            changed = false;
            if (++rounds > 50) throw new IllegalStateException("the summaries do not settle");
            for (String id : new ArrayList<>(writes.keySet())) {
                Analysis a = new Analysis(methods.get(id));
                a.run();
                List<String> w = new ArrayList<>();
                for (int i = 0; i < a.params.size(); i++) if (a.writtenParams.contains(i) && !(a.ctor && i == 0)) w.add(a.paramName(i));   // the receiver of a constructor is the result, in neither list (section 8)
                if (!w.equals(writes.get(id))) { writes.put(id, w); changed = true; }
                resolutions.put(id, a.entries);
            }
        }
        for (var e : methods.entrySet()) {
            String id = e.getKey();
            Map<String, Object> mm = e.getValue();
            if (mm.containsKey("refused")) continue;
            Map<String, Object> entry = new LinkedHashMap<>();
            entry.put("id", id);
            if (rejected.contains(id)) { entry.put("status", "REJECTED"); entry.put("reasons", reasons.get(id)); manifests.put(id, entry); continue; }
            entry.put("lean", r4.functionName(id, count.get(Reemit4.classAndName(id)) > 1));
            entry.put("status", "ACCEPTED");
            entry.put("writes", writes.get(id));
            String ret = (String) m(mm.get("ret")).get("type");
            String kind = Reemit4.isCtor(id) ? "fresh" : ret.equals("V") ? "void" : !Reemit4.isRefType(ret) ? "value" : Reemit4.isClassType(ret) && typeClass.get(Reemit4.className(ret)).equals("value") ? "value" : "fresh";
            entry.put("returns", Map.of("kind", kind, "updated", writes.get(id)));
            manifests.put(id, entry);
        }
    }

    static Map<String, Object> reason(String code, String detail, Integer line) {
        Map<String, Object> r = new LinkedHashMap<>();
        r.put("code", code);
        if (detail != null) r.put("detail", detail);
        if (line != null) r.put("line", line);
        return r;
    }

    static List<String> callees(Map<String, Object> mm) {
        List<String> out = new ArrayList<>();
        walkCalls(l(mm.get("body")), out);
        for (Object o : arr(mm, "outlines")) walkCalls(arr(o, "body"), out);
        return out;
    }
    static void walkCalls(List<Object> list, List<String> out) {
        for (Object s : list) {
            switch (k(s)) {
                case "call" -> out.add((String) m(s).get("target"));
                case "assign" -> { if (Reemit4.isCall(m(s).get("value"))) out.add((String) m(m(s).get("value")).get("target")); }
                case "if" -> { walkCalls(arr(s, "then"), out); walkCalls(arr(s, "else"), out); }
                case "switch" -> { for (Object c : arr(s, "cases")) walkCalls(arr(c, "body"), out); walkCalls(arr(s, "default"), out); }
                case "block", "loop" -> walkCalls(arr(s, "body"), out);
                default -> { }
            }
        }
    }

    // ----------------------------------------------------------------- the type classes (docs/ownership.md section 3, with the leaf rule of decision "M4-leaf")

    static final Set<String> SCALARS = Set.of("Z", "B", "S", "C", "I", "J");
    static boolean primitiveArray(String t) { String e = t; while (e.startsWith("[")) e = e.substring(1); return t.startsWith("[") && SCALARS.contains(e); }

    /** A class counts as final when its kind is `final`, or (M4-T16c) `class` and no record names it as its `super`. */
    boolean finalLike(Map<String, Object> rec) {
        String kind = (String) rec.get("kind");
        if (kind.equals("final")) return true;
        if (!kind.equals("class")) return false;
        for (Map<String, Object> r : records.values()) if (rec.get("name").equals(r.get("super"))) return false;
        return true;
    }

    void classify() {
        for (String c : records.keySet()) typeClass.put(c, "open");
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Map<String, Object> rec : records.values()) {
                String name = (String) rec.get("name");
                if (!typeClass.get(name).equals("open")) continue;
                String sup = (String) rec.get("super");
                if (!finalLike(rec) || !(sup.equals("java.lang.Object") || sup.equals("java.lang.Record"))) continue;
                boolean value = true, owned = true;
                for (Object f : arr(rec, "fields")) {
                    String t = (String) m(f).get("type");
                    boolean fin = Boolean.TRUE.equals(m(f).get("final"));
                    String fc = Reemit4.isClassType(t) ? typeClass.getOrDefault(Reemit4.className(t), "open") : null;
                    boolean fv = SCALARS.contains(t) || "value".equals(fc);
                    if (!(fin && fv)) value = false;
                    if (!(SCALARS.contains(t) || primitiveArray(t) || "value".equals(fc) || "owned".equals(fc))) owned = false;
                }
                if (value) { typeClass.put(name, "value"); changed = true; }
                else if (owned) { typeClass.put(name, "owned"); changed = true; }
            }
        }
    }
    boolean isType(String cls) { String tc = typeClass.get(cls); return tc != null && !tc.equals("open"); }

    @Override public String typeClass(String cls) { return typeClass.getOrDefault(cls, "open"); }
    @Override public Map<String, Object> manifest(String id) { Map<String, Object> e = manifests.get(id); if (e == null) throw new IllegalStateException("no manifest entry for " + id); return e; }
    @Override public Map<Object, Reemit4.Entry> resolution(String id) { return resolutions.get(id); }

    // ----------------------------------------------------------------- the analysis of one method (sections 4 and 5)

    /** The unusable binding (two paths, or maybe-null): a use of it is a reason the stand-in does not model. */
    static final Reemit4.Binding UNUSABLE = new Reemit4.Binding(true, "?", List.of());

    final class Analysis {
        final Map<String, Object> method;
        final String id;
        final List<Object> params;
        final Map<String, String> types = new HashMap<>();
        final Map<Object, Reemit4.Entry> entries = new IdentityHashMap<>();
        final Map<Object, String> allocOf = new IdentityHashMap<>();
        final Set<Integer> writtenParams = new HashSet<>();
        final Map<Integer, Object> outlines = new HashMap<>();
        final boolean ctor;
        Map<Integer, List<Map<String, Reemit4.Binding>>> breakStates = new HashMap<>(), continueStates = new HashMap<>();

        Analysis(Map<String, Object> method) {
            this.method = method;
            this.id = (String) method.get("id");
            this.ctor = Reemit4.isCtor(id);
            params = l(method.get("params"));
            for (Object p : params) types.put((String) m(p).get("name"), (String) m(p).get("type"));
            for (Object p : l(method.get("locals"))) types.put((String) m(p).get("name"), (String) m(p).get("type"));
            for (Object o : arr(method, "outlines")) outlines.put(Reemit4.num(o, "id"), o);
            int[] n = {0};
            numberAllocations(l(method.get("body")), n);
        }
        String paramName(int i) { return (String) m(params.get(i)).get("name"); }

        /** `A(n)`: the allocation statements in the order of the IR's text, numbered from 0 (a `newarray`, a `multianewarray`, a `new`, a call with an array or an object as its result, the `call` statement that drops one included). */
        void numberAllocations(List<Object> list, int[] n) {
            for (Object s : list) {
                switch (k(s)) {
                    case "assign" -> {
                        Object v = m(s).get("value");
                        String kv = k(v);
                        boolean alloc = kv.equals("newarray") || kv.equals("multianewarray") || kv.equals("new")
                            || (kv.equals("call") && Reemit4.isRefType((String) m(methods.get((String) m(v).get("target")).get("ret")).get("type")));
                        if (alloc) allocOf.put(s, "A" + n[0]++);
                    }
                    // a `call` statement with an array or an object as its result drops it, and is "a call with an array or an object as its
                    // result" all the same: numbered (-Dalt=dropCallUnnumbered: a dropped result is no allocation statement)
                    case "call" -> {
                        if (!Reemit4.alt("dropCallUnnumbered")
                            && Reemit4.isRefType((String) m(methods.get((String) m(s).get("target")).get("ret")).get("type"))) allocOf.put(s, "A" + n[0]++);
                    }
                    case "if" -> { numberAllocations(arr(s, "then"), n); numberAllocations(arr(s, "else"), n); }
                    case "switch" -> { for (Object c : arr(s, "cases")) numberAllocations(arr(c, "body"), n); numberAllocations(arr(s, "default"), n); }
                    case "block", "loop" -> numberAllocations(arr(s, "body"), n);
                    case "outlined" -> numberAllocations(arr(outlines.get(Reemit4.num(s, "outline")), "body"), n);
                    default -> { }
                }
            }
        }

        void run() {
            Map<String, Reemit4.Binding> st = new HashMap<>();
            for (int i = 0; i < params.size(); i++) if (Reemit4.isRefType(types.get(paramName(i)))) st.put(paramName(i), Reemit4.Binding.path("P" + i, List.of()));
            Map<String, Reemit4.Binding> after = runList(l(method.get("body")), st);
            if (after != null) throw new IllegalStateException(id + ": the body completes normally");
        }

        /** Runs a list from a state; null is ⊥. */
        Map<String, Reemit4.Binding> runList(List<Object> list, Map<String, Reemit4.Binding> st) {
            for (Object s : list) {
                if (st == null) { recordUnreachable(s); continue; }
                st = runStmt(s, st);
            }
            return st;
        }
        void recordUnreachable(Object s) { entries.remove(s); /* no entry: the unreachable state */ }

        static Map<String, Reemit4.Binding> copy(Map<String, Reemit4.Binding> st) { return st == null ? null : new HashMap<>(st); }

        static Map<String, Reemit4.Binding> join(Map<String, Reemit4.Binding> a, Map<String, Reemit4.Binding> b) {
            if (a == null) return copy(b);
            if (b == null) return copy(a);
            Map<String, Reemit4.Binding> out = new HashMap<>();
            Set<String> keys = new HashSet<>(a.keySet()); keys.addAll(b.keySet());
            for (String x : keys) {
                Reemit4.Binding p = a.get(x), q = b.get(x);
                if (p == null) out.put(x, q); else if (q == null) out.put(x, p);
                else if (p.equals(q)) out.put(x, p); else out.put(x, UNUSABLE);
            }
            return out;
        }

        Reemit4.Binding use(Map<String, Reemit4.Binding> st, String x, Object s) {
            Reemit4.Binding b = st.get(x);
            if (b == null) throw new IllegalStateException(id + ": a use of the unassigned local " + x + " at " + s);
            if (b == UNUSABLE) throw new IllegalStateException(id + ": a use of " + x + " whose binding is unusable (AMBIGUOUS_PATH or NULL_ELEMENTS: this stand-in stops) at " + s);
            return b;
        }

        Reemit4.Entry entry(Object s) { Reemit4.Entry e = new Reemit4.Entry(); entries.put(s, e); return e; }

        static List<Reemit4.Step> plus(List<Reemit4.Step> steps, Reemit4.Step s) { List<Reemit4.Step> out = new ArrayList<>(steps); out.add(s); return out; }

        void write(Reemit4.Binding q) { if (q.root().startsWith("P")) writtenParams.add(Integer.parseInt(q.root().substring(1))); }

        String fieldType(String cls, String f) {
            for (Object fd : arr(records.get(cls), "fields")) if (m(fd).get("name").equals(f)) return (String) m(fd).get("type");
            throw new IllegalStateException("no field " + f + " in " + cls);
        }

        Map<String, Reemit4.Binding> runStmt(Object s, Map<String, Reemit4.Binding> st) {
            Map<String, Object> x = m(s);
            switch (k(s)) {
                case "assign" -> {
                    String target = (String) x.get("local");
                    Object v = x.get("value");
                    Reemit4.Entry e = entry(s);
                    switch (k(v)) {
                        case "const" -> { if ("null".equals(m(v).get("value"))) st.put(target, Reemit4.Binding.NULL); }
                        case "load" -> {
                            Object p = m(v).get("place");
                            switch (k(p)) {
                                case "local" -> { if (Reemit4.isRefType(types.get(target))) { Reemit4.Binding b = st.get(Reemit4.placeLocal(p)); if (b == null) throw new IllegalStateException(id + ": copy of the unassigned " + Reemit4.placeLocal(p)); st.put(target, b); } }
                                case "elem" -> {
                                    String a = Reemit4.placeLocal(m(p).get("array"));
                                    Reemit4.Binding b = use(st, a, s);
                                    e.bind.put(a, b);
                                    if (b.isNull()) return null;   // defined only where V-NN-1 holds: the checker has ⊥ after the check before it; a Null here never runs
                                    if (Reemit4.isRefType(types.get(target))) st.put(target, Reemit4.Binding.path(b.root(), plus(b.steps(), Reemit4.Step.idx(m(p).get("index")))));
                                }
                                case "field" -> {
                                    String b0 = Reemit4.placeLocal(m(p).get("base"));
                                    Reemit4.Binding b = use(st, b0, s);
                                    e.bind.put(b0, b);
                                    if (b.isNull()) return null;
                                    if (Reemit4.isRefType(types.get(target))) st.put(target, Reemit4.Binding.path(b.root(), plus(b.steps(), Reemit4.Step.fld((String) m(p).get("name")))));
                                }
                                default -> throw new IllegalStateException(k(p));
                            }
                        }
                        case "newarray", "multianewarray", "new" -> { e.alloc = allocOf.get(s); st.put(target, Reemit4.Binding.path(e.alloc, List.of())); }
                        case "call" -> { st = call(s, v, st, e); if (st == null) return null; if (allocOf.containsKey(s)) { e.alloc = allocOf.get(s); st.put(target, Reemit4.Binding.path(e.alloc, List.of())); } }
                        default -> { }
                    }
                    return st;
                }
                case "store" -> {
                    Object p = x.get("place");
                    Object v = x.get("value");
                    boolean elem = k(p).equals("elem");
                    String base0 = Reemit4.placeLocal(elem ? m(p).get("array") : m(p).get("base"));
                    Reemit4.Entry e = entry(s);
                    Reemit4.Binding b = use(st, base0, s);
                    e.bind.put(base0, b);
                    if (b.isNull()) return null;
                    String slotType = elem ? types.get(base0).substring(1) : fieldType((String) m(p).get("class"), (String) m(p).get("name"));
                    Reemit4.Binding slot = Reemit4.Binding.path(b.root(), plus(b.steps(), elem ? Reemit4.Step.idx(m(p).get("index")) : Reemit4.Step.fld((String) m(p).get("name"))));
                    if (Reemit4.isRefType(slotType)) {
                        if (!k(v).equals("load")) throw new IllegalStateException(id + ": a store of a null into a slot (NULL_ELEMENTS / NULLABLE_FIELD) at " + s);
                        String t = Reemit4.placeLocal(m(v).get("place"));
                        Reemit4.Binding tb = use(st, t, s);
                        e.bind.put(t, tb);
                        if (tb.isNull()) throw new IllegalStateException(id + ": a store of a Null local into a slot at " + s);
                        boolean valueSlot = Reemit4.isClassType(slotType) && typeClass.get(Reemit4.className(slotType)).equals("value");
                        if (valueSlot) e.move = "copy";
                        else {
                            if (!tb.root().startsWith("A") || !tb.steps().isEmpty()) throw new IllegalStateException(id + ": a store of a reference that is not a fresh root (ALIAS_STORE) at " + s);
                            e.move = tb.root();
                            // the move: every path rooted at A(s) becomes the slot's path with the rest of its steps
                            for (var en : new ArrayList<>(st.entrySet())) {
                                Reemit4.Binding ob = en.getValue();
                                if (ob != UNUSABLE && !ob.isNull() && ob.root().equals(tb.root())) {
                                    List<Reemit4.Step> steps = new ArrayList<>(slot.steps()); steps.addAll(ob.steps());
                                    st.put(en.getKey(), Reemit4.Binding.path(slot.root(), steps));
                                }
                            }
                        }
                    }
                    write(slot);
                    return st;
                }
                case "call" -> { Reemit4.Entry e = entry(s); return call(s, s, st, e); }
                case "check.nonnull" -> { String a = Reemit4.placeLocal(x.get("place")); Reemit4.Binding b = use(st, a, s); entry(s).bind.put(a, b); return b.isNull() ? null : st; }
                case "check.index" -> { String a = Reemit4.placeLocal(x.get("array")); Reemit4.Binding b = use(st, a, s); entry(s).bind.put(a, b); return b.isNull() ? null : st; }
                case "check.newsize", "check.divisor" -> { entry(s); return st; }
                case "return" -> {
                    Reemit4.Entry e = entry(s);
                    Object v = x.get("value");
                    if (v != null && Reemit4.isLoadOf(v, "local") && Reemit4.isRefType(types.get(Reemit4.placeLocal(m(v).get("place"))))) {
                        String r = Reemit4.placeLocal(m(v).get("place"));
                        Reemit4.Binding b = use(st, r, s);
                        e.bind.put(r, b);
                        if (b.isNull()) throw new IllegalStateException(id + ": return of a Null local (NULL_ELEMENTS) at " + s);
                    }
                    return null;
                }
                case "throw" -> { entry(s); return null; }
                case "if" -> {
                    Object cond = x.get("cond");
                    Map<String, Reemit4.Binding> thenSt = copy(st), elseSt = copy(st);
                    if (k(cond).equals("nullcmp")) {
                        Object a = m(cond).get("arg");
                        boolean isnull = m(cond).get("op").equals("isnull");
                        if (k(a).equals("const")) { if (isnull) elseSt = null; else thenSt = null; }
                        else {
                            String xl = Reemit4.placeLocal(m(a).get("place"));
                            Reemit4.Binding b = use(st, xl, s);
                            entry(s).bind.put(xl, b);
                            // "the arm in which x is null: the state as it is. The other arm: ⊥ when x is Null, the state as it is otherwise"
                            if (b.isNull()) { if (isnull) elseSt = null; else thenSt = null; }
                        }
                    } else entry(s);
                    Map<String, Reemit4.Binding> a = runArm(arr(s, "then"), thenSt), b = runArm(arr(s, "else"), elseSt);
                    return join(a, b);
                }
                case "switch" -> {
                    entry(s);
                    Map<String, Reemit4.Binding> out = null;
                    for (Object c : arr(s, "cases")) out = join(out, runArm(arr(c, "body"), copy(st)));
                    return join(out, runArm(arr(s, "default"), copy(st)));
                }
                case "block" -> {
                    int bid = Reemit4.num(s, "id");
                    breakStates.put(bid, new ArrayList<>());
                    Map<String, Reemit4.Binding> end = runList(arr(s, "body"), copy(st));
                    Map<String, Reemit4.Binding> out = end;
                    for (var b : breakStates.remove(bid)) out = join(out, b);
                    return out;
                }
                case "loop" -> {
                    int lid = Reemit4.num(s, "id");
                    Map<String, Reemit4.Binding> h = copy(st), h0 = copy(st);
                    List<Map<String, Reemit4.Binding>> breaks = null;
                    for (int round = 0; ; round++) {
                        if (round > 50) throw new IllegalStateException(id + ": the loop " + lid + " does not settle");
                        breakStates.put(lid, new ArrayList<>());
                        continueStates.put(lid, new ArrayList<>());
                        Map<String, Reemit4.Binding> end = runList(arr(s, "body"), copy(h));
                        Map<String, Reemit4.Binding> next = join(h0, end);
                        for (var c : continueStates.remove(lid)) next = join(next, c);
                        breaks = breakStates.remove(lid);
                        if (next.equals(h)) break;
                        h = next;
                    }
                    Map<String, Reemit4.Binding> out = null;
                    for (var b : breaks) out = join(out, b);
                    return out;
                }
                case "break" -> { int t = Reemit4.num(s, "target"); List<Map<String, Reemit4.Binding>> l = breakStates.get(t); if (l == null) throw new IllegalStateException("break " + t); l.add(copy(st)); return null; }
                case "continue" -> { int t = Reemit4.num(s, "target"); List<Map<String, Reemit4.Binding>> l = continueStates.get(t); if (l == null) throw new IllegalStateException("continue " + t); l.add(copy(st)); return null; }
                case "outlined" -> { return runList(arr(outlines.get(Reemit4.num(s, "outline")), "body"), st); }
                default -> throw new IllegalStateException(k(s));
            }
        }

        Map<String, Reemit4.Binding> runArm(List<Object> list, Map<String, Reemit4.Binding> st) { return runList(list, st); }

        /** Section 5.1: the arguments' bindings, the callee's writes through them (its `writes` of this round), the result. */
        Map<String, Reemit4.Binding> call(Object stmt, Object call, Map<String, Reemit4.Binding> st, Reemit4.Entry e) {
            String target = (String) m(call).get("target");
            Map<String, Object> callee = methods.get(target);
            List<Object> cparams = l(callee.get("params"));
            List<Object> args = arr(call, "args");
            e.callArgs = new ArrayList<>();
            for (int i = 0; i < args.size(); i++) {
                Object a = args.get(i);
                String pt = (String) m(cparams.get(i)).get("type");
                if (!Reemit4.isRefType(pt)) { e.callArgs.add(null); continue; }
                if (k(a).equals("const")) { e.callArgs.add(Reemit4.Binding.NULL); continue; }
                String xl = Reemit4.placeLocal(m(a).get("place"));
                Reemit4.Binding b = use(st, xl, stmt);
                e.bind.put(xl, b);
                e.callArgs.add(b);
                if (b.isNull() && !(Reemit4.isCtor(target) && i == 0)) throw new IllegalStateException(id + ": a null argument (NULL_ELEMENTS) at " + stmt);
            }
            List<String> cw = writes.getOrDefault(target, List.of());
            if (Reemit4.isCtor(target)) { Reemit4.Binding r = e.callArgs.get(0); if (r != null && !r.isNull()) write(r); }
            for (String w : cw) {
                int pos = -1;
                for (int i = 0; i < cparams.size(); i++) if (m(cparams.get(i)).get("name").equals(w)) pos = i;
                Reemit4.Binding b = e.callArgs.get(pos);
                if (b != null && !b.isNull()) write(b);
            }
            return st;
        }
    }
}
