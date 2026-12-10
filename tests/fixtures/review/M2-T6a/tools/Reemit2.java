import java.nio.file.Path;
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
 * The M2-T6a reviewer's second emitter: the five Lean modules of a document, written from docs/naming.md ("Generated code",
 * "Names", "The shape of a method", "Control flow (M2)", "The entry and the registry") and nothing else. It is not the product
 * emitter and reads none of its code; its text must equal the golden Lean modules byte for byte. Partial-fixpoint mode only
 * (the goldens' mode).
 *
 * <p>M1's parts (names, the four words, expressions, the Funs head with the refused records, Main) are the M1-S1 reviewer's
 * {@link Reemit}, reused; this class adds the tail form: liveness over the structured IR, the functions of loops, outlined
 * blocks and join points, exit tuples and tags, the blocks of mutually recursive definitions and {@code partial_fixpoint}.
 *
 * <p>The document must be valid (the caller checks it under Spec2); an invalid one gives an exception, not a text.
 */
public final class Reemit2 {
    final Reemit base;

    Reemit2(Path reserved) throws Exception { base = new Reemit(reserved); }

    /** The manifest of the document about to be emitted (Reemit.setManifest): the checker's rejections are listed in Funs and written nowhere else (M3-T4b). */
    public void setManifest(List<?> entries) { base.setManifest(entries); }

    // ================================================================= helpers over the JSON maps

    @SuppressWarnings("unchecked") static Map<String, Object> m(Object o) { return (Map<String, Object>) o; }
    @SuppressWarnings("unchecked") static List<Object> l(Object o) { return (List<Object>) o; }
    static String k(Object s) { return (String) m(s).get("k"); }
    static List<Object> arr(Object s, String key) { Object v = m(s).get(key); return v == null ? List.of() : l(v); }
    static int num(Object s, String key) { return ((Number) m(s).get(key)).intValue(); }
    static boolean isCall(Object e) { return e != null && k(e).equals("call"); }

    /** The names the loads of an expression, condition or call read. */
    static void reads(Object e, Set<String> out) {
        if (e == null) return;
        Map<String, Object> x = m(e);
        switch (k(e)) {
            case "const" -> { }
            case "load" -> out.add((String) m(x.get("place")).get("name"));
            case "unop", "conv" -> reads(x.get("arg"), out);
            case "binop", "cmp" -> { reads(x.get("left"), out); reads(x.get("right"), out); }
            case "call" -> { for (Object a : arr(e, "args")) reads(a, out); }
            default -> throw new IllegalStateException("expression " + k(e));
        }
    }

    // ================================================================= the model

    /** An exit of a region: NORMAL, BREAK b, CONTINUE l, RETURN (naming: "the exits of a region, in this order"). */
    record Exit(String kind, int label) {
        static final Exit NORMAL = new Exit("normal", -1), RETURN = new Exit("return", -1);
        static Exit brk(int b) { return new Exit("break", b); }
        static Exit cont(int l) { return new Exit("continue", l); }
    }

    /** A region: the method, a loop or an outline; each is one function of the text. */
    static final class Region {
        final String kind;              // method, loop, outline
        final int id;
        final Object stmt;              // the loop or outlined statement (null for the method)
        final List<Object> body;
        final List<Exit> exits = new ArrayList<>();
        boolean repeats;                // a loop whose body completes or that a continue of it reaches
        final List<String> params = new ArrayList<>(), components = new ArrayList<>();   // IR names, method order
        boolean hasRet, hasTag;
        Fn fn;
        Region(String kind, int id, Object stmt, List<Object> body) { this.kind = kind; this.id = id; this.stmt = stmt; this.body = body; }
        boolean isMethod() { return kind.equals("method"); }
    }

    /** A function of the text: a region's, or a join function of a function in a cycle. */
    static final class Fn {
        final MethodEmitter me;
        final Region region;            // the region whose text this function writes (a join: its parent's region)
        final String name, comment;
        final boolean join;
        final List<String> params = new ArrayList<>();   // IR names (a join's; a region's are region.params)
        String signature, body;         // the def line and the body text
        int index;                      // position in the list of naming's depth-first search
        final List<Fn> callees = new ArrayList<>();
        int block = -1;
        Fn(MethodEmitter me, Region region, String name, String comment, boolean join) { this.me = me; this.region = region; this.name = name; this.comment = comment; this.join = join; }
    }

    /** What to do when an array of statements ends normally. */
    interface Cont { }
    record Inline(List<Object> list, int from, Cont next) implements Cont { }
    record JumpJp(Jp jp) implements Cont { }
    record ExitK(Region r, Exit e, Object retValue, String retLine, String retBinder) implements Cont { }
    record Repeat(Region loop) implements Cont { }
    record MethodEnd() implements Cont { }

    /** A join point: a local function `jpN` or a function of the block. */
    record Jp(String name, boolean local, List<String> params, Fn fn) { }

    /** A text buffer with an indentation level. */
    static final class Out {
        final StringBuilder sb = new StringBuilder();
        int indent;
        void line(String s) { sb.append("  ".repeat(indent)).append(s).append('\n'); }
    }

    /** A line's content without its indentation. */
    static String contentOf(String line) { return line.substring(indentOf(line)); }

    /** The document-level state. */
    final class Doc {
        final Map<String, MethodEmitter> methods = new LinkedHashMap<>();   // lifted methods, document order
        /** The ids of every record of the document: a call target with a record is that record, never a JDK model (ir-spec 7.2; M5-T2c reviewer step). */
        final Set<String> recorded = new HashSet<>();
        /** ir-spec 7.2 and naming.md "JDK models (M5)": a target with no record that is an admitted row is a call of its sealed model. */
        boolean jdk(String target) { return !recorded.contains(target) && Reemit.JDK_ROWS.containsKey(target); }
        /** The accepted methods with a body of M3 (M3-T4b review): outside this reader, which writes no function for them; a call names theirs (below, `external`). */
        final Map<String, MethodEmitter> externals = new LinkedHashMap<>();
        /** Both kinds, in the order of the document: naming's list starts from the functions "in the order of the document". */
        final List<MethodEmitter> all = new ArrayList<>();
        final List<Fn> list = new ArrayList<>();                            // naming's list: method, loops, outlines, joins
        final Map<Integer, List<Fn>> blocks = new LinkedHashMap<>();        // in emission order
        final Map<Integer, Boolean> blockIsCycle = new HashMap<>();
        final Map<String, Fn> byName = new HashMap<>();
    }

    // ================================================================= one method

    final class MethodEmitter {
        final Doc doc;
        final Map<String, Object> method;
        final String id, retType, compiler;
        String fname;
        Map<String, String> spelling;                   // IR name -> Lean spelling
        final Map<String, String> types = new LinkedHashMap<>();
        final List<String> order = new ArrayList<>();   // params then locals
        final Map<Integer, Region> loops = new HashMap<>(), outlines = new HashMap<>();
        final Map<Integer, Object> outlineBodies = new HashMap<>();
        final Region methodRegion;
        final Map<Object, Region> regionOf = new IdentityHashMap<>();
        final Map<Object, Region> enclosing = new IdentityHashMap<>();
        /** A liveness run: the global one (section 4's control flow of the whole method), or one per function (exits read their tuples). */
        final class Live {
            final Map<Object, Set<String>> before = new IdentityHashMap<>(), after = new IdentityHashMap<>();
            final Map<Integer, Set<String>> labelEnd = new HashMap<>(), loopHead = new HashMap<>();
        }
        final Live global = new Live();
        final Map<Region, Live> perFunction = new HashMap<>();
        Map<Object, Set<String>> liveBefore = global.before, liveAfter = global.after;
        Map<Integer, Set<String>> liveAtLabelEnd = global.labelEnd, liveAtLoopHead = global.loopHead;
        final Map<Object, Set<String>> assignedIn = new IdentityHashMap<>(), mentionedIn = new IdentityHashMap<>();
        final Map<Object, Integer> jumpsTo = new IdentityHashMap<>(), joinNumber = new IdentityHashMap<>();
        final Set<Region> cycle = new HashSet<>();
        final Map<String, Integer> counters = new HashMap<>();
        final Set<String> taken = new HashSet<>();
        /** The temporaries, numbered in the order of the IR's text (a region's body before the binders of its call): node -> name. */
        final Map<Object, String> nameOf = new IdentityHashMap<>(), retNameOf = new IdentityHashMap<>(), tagNameOf = new IdentityHashMap<>();
        boolean unitParam;
        /** A method with a body of M3 that the checker accepts: the emitter writes its function (docs/naming.md, "Which methods": every `call` names a
         *  function of the package), this reader does not; only its name, its result type and whether it takes `Unit` are read, for the calls of it. */
        boolean external;
        int joinCounter = 0;

        MethodEmitter(Doc doc, Map<String, Object> method) {
            this.doc = doc;
            this.method = method;
            this.id = (String) method.get("id");
            this.compiler = (String) method.get("compiler");
            this.retType = (String) m(method.get("ret")).get("type");
            for (Object p : l(method.get("params"))) { String n = (String) m(p).get("name"); order.add(n); types.put(n, (String) m(p).get("type")); }
            for (Object p : l(method.get("locals"))) { String n = (String) m(p).get("name"); order.add(n); types.put(n, (String) m(p).get("type")); }
            methodRegion = new Region("method", -1, null, l(method.get("body")));
            for (Object o : arr(method, "outlines")) outlineBodies.put(num(o, "id"), o);
            collect(methodRegion.body, methodRegion);
            unitParam = l(method.get("params")).isEmpty() && hasLoopCallOrOutline(methodRegion.body);
        }

        // ----------------------------------------------------------- the regions and the facts of the text

        void collect(List<Object> list, Region current) {
            for (Object s : list) {
                enclosing.put(s, current);
                switch (k(s)) {
                    case "if" -> { collect(arr(s, "then"), current); collect(arr(s, "else"), current); }
                    case "switch" -> { for (Object c : arr(s, "cases")) collect(arr(c, "body"), current); collect(arr(s, "default"), current); }
                    case "block" -> collect(arr(s, "body"), current);
                    case "loop" -> {
                        Region r = new Region("loop", num(s, "id"), s, arr(s, "body"));
                        loops.put(r.id, r); regionOf.put(s, r);
                        collect(r.body, r);
                    }
                    case "outlined" -> {
                        int oid = num(s, "outline");
                        Object o = outlineBodies.get(oid);
                        if (o == null) throw new IllegalStateException("no outline " + oid);
                        Region r = new Region("outline", oid, s, arr(o, "body"));
                        outlines.put(oid, r); regionOf.put(s, r);
                        collect(r.body, r);
                    }
                    default -> { }
                }
            }
        }

        boolean hasLoopCallOrOutline(List<Object> list) {
            for (Object s : list) {
                switch (k(s)) {
                    case "loop", "outlined", "call" -> { return true; }
                    case "assign" -> { if (isCall(m(s).get("value"))) return true; }
                    case "if" -> { if (hasLoopCallOrOutline(arr(s, "then")) || hasLoopCallOrOutline(arr(s, "else"))) return true; }
                    case "switch" -> { for (Object c : arr(s, "cases")) if (hasLoopCallOrOutline(arr(c, "body"))) return true; if (hasLoopCallOrOutline(arr(s, "default"))) return true; }
                    case "block" -> { if (hasLoopCallOrOutline(arr(s, "body"))) return true; }
                    default -> { }
                }
            }
            return false;
        }

        /** 3.3: can the statement complete normally (outlines looked up). */
        boolean completes(Object s) {
            return switch (k(s)) {
                case "break", "continue", "return" -> false;
                case "if" -> completes(arr(s, "then")) || completes(arr(s, "else"));
                case "switch" -> { for (Object c : arr(s, "cases")) if (completes(arr(c, "body"))) yield true; yield completes(arr(s, "default")); }
                case "loop" -> hasBreakOf(num(s, "id"), arr(s, "body"));
                case "block" -> completes(arr(s, "body")) || hasBreakOf(num(s, "id"), arr(s, "body"));
                case "outlined" -> completes(regionOf.get(s).body);
                default -> true;
            };
        }
        boolean completes(List<Object> list) { return list.isEmpty() || completes(list.get(list.size() - 1)); }

        boolean hasBreakOf(int label, List<Object> list) {
            for (Object s : list) {
                switch (k(s)) {
                    case "break" -> { if (num(s, "target") == label) return true; }
                    case "if" -> { if (hasBreakOf(label, arr(s, "then")) || hasBreakOf(label, arr(s, "else"))) return true; }
                    case "switch" -> { for (Object c : arr(s, "cases")) if (hasBreakOf(label, arr(c, "body"))) return true; if (hasBreakOf(label, arr(s, "default"))) return true; }
                    case "block", "loop" -> { if (hasBreakOf(label, arr(s, "body"))) return true; }
                    case "outlined" -> { if (hasBreakOf(label, regionOf.get(s).body)) return true; }
                    default -> { }
                }
            }
            return false;
        }

        /** The locals assigned in the text of a statement (nested regions included). */
        Set<String> assigned(Object s) {
            Set<String> c = assignedIn.get(s);
            if (c != null) return c;
            Set<String> out = new LinkedHashSet<>();
            switch (k(s)) {
                case "assign" -> out.add((String) m(s).get("local"));
                case "if" -> { for (Object x : arr(s, "then")) out.addAll(assigned(x)); for (Object x : arr(s, "else")) out.addAll(assigned(x)); }
                case "switch" -> { for (Object cs : arr(s, "cases")) for (Object x : arr(cs, "body")) out.addAll(assigned(x)); for (Object x : arr(s, "default")) out.addAll(assigned(x)); }
                case "block", "loop" -> { for (Object x : arr(s, "body")) out.addAll(assigned(x)); }
                case "outlined" -> { for (Object x : regionOf.get(s).body) out.addAll(assigned(x)); }
                default -> { }
            }
            assignedIn.put(s, out);
            return out;
        }

        /** The variables read or written in the text of a statement. */
        Set<String> mentioned(Object s) {
            Set<String> c = mentionedIn.get(s);
            if (c != null) return c;
            Set<String> out = new LinkedHashSet<>();
            switch (k(s)) {
                case "assign" -> { out.add((String) m(s).get("local")); reads(m(s).get("value"), out); }
                case "check.divisor" -> reads(m(s).get("divisor"), out);
                case "return" -> { if (m(s).get("value") != null) reads(m(s).get("value"), out); }
                case "call" -> reads(s, out);
                case "if" -> { reads(m(s).get("cond"), out); for (Object x : arr(s, "then")) out.addAll(mentioned(x)); for (Object x : arr(s, "else")) out.addAll(mentioned(x)); }
                case "switch" -> { reads(m(s).get("selector"), out); for (Object cs : arr(s, "cases")) for (Object x : arr(cs, "body")) out.addAll(mentioned(x)); for (Object x : arr(s, "default")) out.addAll(mentioned(x)); }
                case "block", "loop" -> { for (Object x : arr(s, "body")) out.addAll(mentioned(x)); }
                case "outlined" -> { for (Object x : regionOf.get(s).body) out.addAll(mentioned(x)); }
                default -> { }
            }
            mentionedIn.put(s, out);
            return out;
        }

        /** The exits of a region: normal, then the outside breaks and continues by first occurrence in its text, then the return. */
        void exits(Region r) {
            List<Exit> outside = new ArrayList<>();
            boolean[] flags = {false, false};   // return seen, continue of this loop seen
            Set<Integer> inside = new HashSet<>();
            if (r.kind.equals("loop")) inside.add(r.id);
            walkExits(r.body, inside, outside, flags, r);
            boolean normal = r.kind.equals("loop") ? hasBreakOf(r.id, r.body) : completes(r.body);
            if (normal) r.exits.add(Exit.NORMAL);
            r.exits.addAll(outside);
            if (flags[0]) r.exits.add(Exit.RETURN);
            r.hasRet = flags[0];
            if (r.exits.isEmpty()) { r.exits.add(Exit.RETURN); r.hasRet = true; }   // "given the return as its one exit"
            r.hasTag = r.exits.size() >= 2;
            r.repeats = r.kind.equals("loop") && (completes(r.body) || flags[1]);
        }

        void walkExits(List<Object> list, Set<Integer> inside, List<Exit> outside, boolean[] flags, Region r) {
            for (Object s : list) {
                switch (k(s)) {
                    case "break" -> { int t = num(s, "target"); if (!inside.contains(t)) { Exit e = Exit.brk(t); if (!outside.contains(e)) outside.add(e); } }
                    case "continue" -> {
                        int t = num(s, "target");
                        if (r.kind.equals("loop") && t == r.id) flags[1] = true;
                        else if (!inside.contains(t)) { Exit e = Exit.cont(t); if (!outside.contains(e)) outside.add(e); }
                    }
                    case "return" -> flags[0] = true;
                    case "if" -> { walkExits(arr(s, "then"), inside, outside, flags, r); walkExits(arr(s, "else"), inside, outside, flags, r); }
                    case "switch" -> { for (Object c : arr(s, "cases")) walkExits(arr(c, "body"), inside, outside, flags, r); walkExits(arr(s, "default"), inside, outside, flags, r); }
                    case "block", "loop" -> { Set<Integer> in2 = new HashSet<>(inside); in2.add(num(s, "id")); walkExits(arr(s, "body"), in2, outside, flags, r); }
                    case "outlined" -> walkExits(regionOf.get(s).body, inside, outside, flags, r);
                    default -> { }
                }
            }
        }

        // ----------------------------------------------------------- liveness (section 4's control flow, backwards)

        Set<String> live(List<Object> list, Set<String> out, Map<Integer, Set<String>> brk, Map<Integer, Set<String>> cnt) { return live(list, out, brk, cnt, global); }

        Set<String> live(List<Object> list, Set<String> out, Map<Integer, Set<String>> brk, Map<Integer, Set<String>> cnt, Live lv) {
            Set<String> cur = out;
            for (int i = list.size() - 1; i >= 0; i--) {
                Object s = list.get(i);
                lv.after.put(s, cur);
                cur = liveStmt(s, cur, brk, cnt, lv);
                lv.before.put(s, cur);
            }
            return cur;
        }

        Set<String> liveStmt(Object s, Set<String> out, Map<Integer, Set<String>> brk, Map<Integer, Set<String>> cnt, Live lv) {
            Map<String, Object> x = m(s);
            Set<String> r = new HashSet<>();
            switch (k(s)) {
                case "assign" -> { r.addAll(out); r.remove((String) x.get("local")); reads(x.get("value"), r); }
                case "check.divisor" -> { r.addAll(out); reads(x.get("divisor"), r); }
                case "call" -> { r.addAll(out); reads(s, r); }
                case "return" -> { if (x.get("value") != null) reads(x.get("value"), r); }
                case "break" -> { Set<String> t = brk.get(num(s, "target")); if (t == null) throw new IllegalStateException("break " + num(s, "target") + " out of scope"); r.addAll(t); }
                case "continue" -> { Set<String> t = cnt.get(num(s, "target")); if (t == null) throw new IllegalStateException("continue " + num(s, "target") + " out of scope"); r.addAll(t); }
                case "if" -> { reads(x.get("cond"), r); r.addAll(live(arr(s, "then"), out, brk, cnt, lv)); r.addAll(live(arr(s, "else"), out, brk, cnt, lv)); }
                case "switch" -> { reads(x.get("selector"), r); for (Object c : arr(s, "cases")) r.addAll(live(arr(c, "body"), out, brk, cnt, lv)); r.addAll(live(arr(s, "default"), out, brk, cnt, lv)); }
                case "block" -> {
                    int id = num(s, "id");
                    Map<Integer, Set<String>> b2 = new HashMap<>(brk); b2.put(id, out);
                    lv.labelEnd.put(id, out);
                    r.addAll(live(arr(s, "body"), out, b2, cnt, lv));
                }
                case "loop" -> {
                    int id = num(s, "id");
                    lv.labelEnd.put(id, out);
                    Map<Integer, Set<String>> b2 = new HashMap<>(brk); b2.put(id, out);
                    Set<String> head = new HashSet<>();
                    while (true) {
                        Map<Integer, Set<String>> c2 = new HashMap<>(cnt); c2.put(id, head);
                        Set<String> h2 = live(arr(s, "body"), head, b2, c2, lv);
                        if (h2.equals(head)) break;
                        head = h2;
                    }
                    lv.loopHead.put(id, head);
                    r.addAll(head);
                }
                case "outlined" -> r.addAll(live(regionOf.get(s).body, out, brk, cnt, lv));
                default -> throw new IllegalStateException("statement " + k(s));
            }
            return r;
        }

        /** The live set at the point an exit of a region jumps to. */
        Set<String> liveAtExitTarget(Region r, Exit e) {
            return switch (e.kind()) {
                case "normal" -> liveAfter.get(r.stmt);
                case "break" -> liveAtLabelEnd.get(e.label());
                case "continue" -> liveAtLoopHead.get(e.label());
                default -> Set.of();
            };
        }

        // ----------------------------------------------------------- jumps to a continuation

        /** How many jumps the text of the statement's function makes to the statement's continuation. */
        int jumps(Object s) {
            Integer c = jumpsTo.get(s);
            if (c != null) return c;
            int n;
            switch (k(s)) {
                case "if" -> n = (completes(arr(s, "then")) ? 1 : 0) + (completes(arr(s, "else")) ? 1 : 0);
                case "switch" -> { n = 0; for (Object cs : arr(s, "cases")) if (completes(arr(cs, "body"))) n++; if (completes(arr(s, "default"))) n++; }
                case "block" -> n = (completes(arr(s, "body")) ? 1 : 0) + breakSites(num(s, "id"), arr(s, "body"));
                case "loop", "outlined" -> n = regionOf.get(s).exits.contains(Exit.NORMAL) ? 1 : 0;
                default -> n = 1;
            }
            jumpsTo.put(s, n);
            return n;
        }

        /** The `break label` sites in the function's own text of the list; a nested region counts once when the break is one of its exits. */
        int breakSites(int label, List<Object> list) {
            int n = 0;
            for (Object s : list) {
                switch (k(s)) {
                    case "break" -> { if (num(s, "target") == label) n++; }
                    case "if" -> n += breakSites(label, arr(s, "then")) + breakSites(label, arr(s, "else"));
                    case "switch" -> { for (Object c : arr(s, "cases")) n += breakSites(label, arr(c, "body")); n += breakSites(label, arr(s, "default")); }
                    case "block" -> n += breakSites(label, arr(s, "body"));
                    case "loop", "outlined" -> { if (regionOf.get(s).exits.contains(Exit.brk(label))) n++; }
                    default -> { }
                }
            }
            return n;
        }

        // ----------------------------------------------------------- the analysis

        List<Region> regions() {
            List<Region> rs = new ArrayList<>();
            List<Integer> ids = new ArrayList<>(loops.keySet()); ids.sort(null);
            for (int i : ids) rs.add(loops.get(i));
            ids = new ArrayList<>(outlines.keySet()); ids.sort(null);
            for (int i : ids) rs.add(outlines.get(i));
            return rs;
        }

        void analyse() {
            for (Region r : regions()) exits(r);
            live(methodRegion.body, Set.of(), new HashMap<>(), new HashMap<>());
            for (Region r : regions()) {
                Set<String> before = liveBefore.get(r.stmt), ment = mentioned(r.stmt);
                for (String v : order) if (before.contains(v) && ment.contains(v)) r.params.add(v);
                Set<String> written = assigned(r.stmt), readAfter = new HashSet<>();
                for (Exit e : r.exits) readAfter.addAll(liveAtExitTarget(r, e));
                for (String v : order) if (written.contains(v) && readAfter.contains(v)) r.components.add(v);
            }
            // per function: an exit reads the components it returns and the value of a return; the repeat of a loop reads its parameters
            for (Region r : regions()) {
                Live lv = new Live();
                Map<Integer, Set<String>> brk = new HashMap<>(), cnt = new HashMap<>();
                for (Exit e : r.exits) {
                    Set<String> sink = new HashSet<>();
                    Set<String> there = liveAtExitTarget(r, e);
                    for (String v : r.components) if (there.contains(v)) sink.add(v);
                    switch (e.kind()) {
                        case "normal" -> { if (r.kind.equals("loop")) brk.put(r.id, sink); }
                        case "break" -> brk.put(e.label(), sink);
                        case "continue" -> cnt.put(e.label(), sink);
                        default -> { }
                    }
                }
                Set<String> end = r.kind.equals("loop") ? new HashSet<>(r.params) : brk.getOrDefault(-2, new HashSet<>());
                if (r.kind.equals("loop")) cnt.put(r.id, new HashSet<>(r.params));
                else { Set<String> sink = new HashSet<>(); Set<String> there = liveAtExitTarget(r, Exit.NORMAL); for (String v : r.components) if (there.contains(v)) sink.add(v); end = sink; }
                live(r.body, end, brk, cnt, lv);
                perFunction.put(r, lv);
            }
            perFunction.put(methodRegion, global);
        }

        /** The regions and methods the region's own text calls (not those of nested regions). */
        void calls(List<Object> list, List<Region> regions, List<String> methods) {
            for (Object s : list) {
                switch (k(s)) {
                    case "loop", "outlined" -> regions.add(regionOf.get(s));
                    case "call" -> methods.add((String) m(s).get("target"));
                    case "assign" -> { if (isCall(m(s).get("value"))) methods.add((String) m(m(s).get("value")).get("target")); }
                    case "if" -> { calls(arr(s, "then"), regions, methods); calls(arr(s, "else"), regions, methods); }
                    case "switch" -> { for (Object c : arr(s, "cases")) calls(arr(c, "body"), regions, methods); calls(arr(s, "default"), regions, methods); }
                    case "block" -> calls(arr(s, "body"), regions, methods);
                    default -> { }
                }
            }
        }

        /**
         * Numbers the join functions of the cycle functions, in pre-order of the method's text (an outline at its statement).
         * {@code listBare}: whether the continuation of the list itself is a bare jump (a shared point, the repeat of a loop, an exit).
         * A continuation that is a bare jump is not shared, so it gets no number (it is written at each jump).
         */
        /** The joins are numbered function by function in naming's list order (the method, its loops by id, its outlines by id), each in pre-order of its own text. */
        void numberJoins() {
            List<Region> rs = new ArrayList<>(); rs.add(methodRegion); rs.addAll(regions());
            for (Region r : rs) if (cycle.contains(r)) numberJoins(r.body, !r.isMethod());
        }

        void numberJoins(List<Object> list, boolean listBare) {
            for (int i = 0; i < list.size(); i++) {
                Object s = list.get(i);
                switch (k(s)) {
                    case "if", "switch", "block", "loop", "outlined" -> {
                        boolean bare = i == list.size() - 1 && listBare;
                        boolean shared = jumps(s) >= 2 && !bare;
                        if (shared) joinNumber.put(s, ++joinCounter);
                        boolean armBare = jumps(s) >= 2 || bare;
                        switch (k(s)) {
                            case "if" -> { numberJoins(arr(s, "then"), armBare); numberJoins(arr(s, "else"), armBare); }
                            case "switch" -> { for (Object c : arr(s, "cases")) numberJoins(arr(c, "body"), armBare); numberJoins(arr(s, "default"), armBare); }
                            case "block" -> numberJoins(arr(s, "body"), armBare);
                            default -> { }   // a nested region's text is numbered with its own function
                        }
                    }
                    default -> { }
                }
            }
        }

        /** Rule "Variables" of naming, with the first components of the block's functions reserved (a method with a function in a cycle). */
        void nameVariables(Set<String> reserved) {
            spelling = new LinkedHashMap<>();
            Set<String> used = new HashSet<>(reserved);
            for (String n : order) {
                String s = Reemit.fourWords(n);
                if (s.equals("_hyg") || s.equals("_root_")) s = s + "_";
                if (Reemit.GLOBALS.contains(s)) s = s + "_";
                while (!used.add(s)) s = s + "_";
                spelling.put(n, s);
            }
            taken.addAll(spelling.values());
        }

        // ----------------------------------------------------------- names in the text

        String alloc(String prefix) {
            int n = counters.getOrDefault(prefix, 0);
            String t;
            do { n++; t = prefix + n; } while (taken.contains(t));
            counters.put(prefix, n);
            taken.add(t);
            return t;
        }

        /** Numbers the temporaries of the text in the order of the IR: operands before their division, a region's body before its call. */
        void allocate(List<Object> list) {
            for (Object s : list) {
                Map<String, Object> x = m(s);
                switch (k(s)) {
                    case "assign" -> {
                        Object v = x.get("value");
                        if (isCall(v)) {
                            for (Object a : arr(v, "args")) allocExpr(a);
                            MethodEmitter callee = doc.methods.get((String) m(v).get("target"));
                            if (callee != null && callee.retType.equals("Z")) nameOf.put(v, alloc("b"));
                        } else allocExpr(v);
                    }
                    case "check.divisor" -> allocExpr(x.get("divisor"));
                    case "return" -> { if (x.get("value") != null) allocExpr(x.get("value")); }
                    case "call" -> { for (Object a : arr(s, "args")) allocExpr(a); }
                    case "if" -> { allocExpr(x.get("cond")); allocate(arr(s, "then")); allocate(arr(s, "else")); }
                    case "switch" -> {
                        Object sel = x.get("selector");
                        allocExpr(sel);
                        if (!arr(s, "cases").isEmpty() && !k(sel).equals("load") && !k(sel).equals("const")) nameOf.put(s, alloc("sel"));
                        for (Object c : arr(s, "cases")) allocate(arr(c, "body"));
                        allocate(arr(s, "default"));
                    }
                    case "block" -> allocate(arr(s, "body"));
                    case "loop", "outlined" -> {
                        Region r = regionOf.get(s);
                        allocate(r.body);
                        if (r.hasRet && !retType.equals("V")) retNameOf.put(s, alloc("ret"));
                        if (r.hasTag) tagNameOf.put(s, alloc("tag"));
                    }
                    default -> { }
                }
            }
        }

        void allocExpr(Object e) {
            Map<String, Object> x = m(e);
            switch (k(e)) {
                case "unop", "conv" -> allocExpr(x.get("arg"));
                case "binop", "cmp" -> {
                    allocExpr(x.get("left")); allocExpr(x.get("right"));
                    String op = (String) x.get("op");
                    if (op.equals("idiv") || op.equals("ldiv") || op.equals("irem") || op.equals("lrem")) nameOf.put(e, alloc(op.endsWith("div") ? "q" : "r"));
                }
                default -> { }
            }
        }

        String sp(String irName) { return base.quote(spelling.get(irName)); }
        String leanType(String t) { return Reemit.leanType(t); }
        String dummy(String t) { return t.startsWith("[") ? "(_root_.Option.none : " + leanType(t) + ")" : switch (t) { case "I" -> "0#32"; case "J" -> "0#64"; case "B" -> "0#8"; case "S", "C" -> "0#16"; default -> "false"; }; }

        /** The result type of a region's function, as naming writes it. */
        String resultType(Region r) {
            if (r.isMethod()) return "_root_.JResult " + arg(leanType(retType));
            List<String> ts = new ArrayList<>();
            for (String v : r.components) ts.add(leanType(types.get(v)));
            if (r.hasRet && !retType.equals("V")) ts.add(leanType(retType));   // a method of type V has no component for a value (M3)
            if (r.hasTag) ts.add("_root_.Nat");
            if (ts.isEmpty()) return "_root_.JResult _root_.Unit";
            if (ts.size() == 1) return "_root_.JResult " + arg(ts.get(0));
            return "_root_.JResult (" + String.join(" × ", ts) + ")";
        }

        /** A type as the argument of `JResult`: an application (an array's `JArrayRef T`, M6-T1c's first accepted array result outside a body of M3) in parentheses. */
        static String arg(String t) { return t.indexOf(' ') >= 0 ? "(" + t + ")" : t; }

        String params(List<String> irNames) {
            if (irNames.isEmpty()) return " (_ : _root_.Unit)";
            StringBuilder sb = new StringBuilder();
            for (String v : irNames) sb.append(" (").append(sp(v)).append(" : ").append(leanType(types.get(v))).append(')');
            return sb.toString();
        }

        String args(List<String> irNames) {
            if (irNames.isEmpty()) return " ()";
            StringBuilder sb = new StringBuilder();
            for (String v : irNames) sb.append(' ').append(sp(v));
            return sb.toString();
        }

        /** A reference to a function: a placeholder, resolved to the bare name (same cycle block) or the rooted one once the blocks are known. */
        String ref(Fn from, Fn to) {
            doc.byName.put(to.name, to);
            return "\u0001" + to.name + "\u0002";
        }

        // ----------------------------------------------------------- expressions

        String render(Object e, Out out, String tail, boolean arg) {
            List<String> steps = new ArrayList<>();
            String t = renderInto(e, steps, arg);
            for (String s : steps) out.line(s + tail);
            return t;
        }

        String renderInto(Object e, List<String> steps, boolean arg) {
            Map<String, Object> x = m(e);
            switch (k(e)) {
                case "const" -> {
                    String v = (String) x.get("value"), w = x.get("type").equals("I") ? "#32" : "#64";
                    // `const null` (M3-T4b review): `(_root_.Option.none : _root_.JArrayRef T')`, the type written (docs/naming.md, "Arrays, narrow
                    // types and the checker (M3)", the row `assign x (const null)`); the one shape of it this reader meets is a reference local
                    // that nothing reads (`Object o = null; if (c) o = a; return 1;`): a read makes the body M3's (Reemit.m3Body)
                    if (v.equals("null")) return "(_root_.Option.none : " + Reemit.leanType((String) x.get("type")) + ")";
                    return v.startsWith("-") ? "(" + v + w + ")" : v + w;
                }
                case "load" -> { return sp((String) m(x.get("place")).get("name")); }
                case "unop", "conv" -> {
                    String a = renderInto(x.get("arg"), steps, true);
                    String app = "_root_.Java." + x.get("op") + " " + a;
                    return arg ? "(" + app + ")" : app;
                }
                case "binop", "cmp" -> {
                    String op = (String) x.get("op");
                    String lt = renderInto(x.get("left"), steps, true), rt = renderInto(x.get("right"), steps, true);
                    if (op.equals("idiv") || op.equals("ldiv") || op.equals("irem") || op.equals("lrem")) {
                        String t = nameOf.get(e);
                        if (t == null) throw new IllegalStateException("a division without a name");
                        steps.add("let " + t + " ← _root_.Java." + op + " " + lt + " " + rt);
                        return t;
                    }
                    String app = "_root_.Java." + op + " " + lt + " " + rt;
                    return arg ? "(" + app + ")" : app;
                }
                default -> throw new IllegalStateException("expression " + k(e));
            }
        }

        String tail(Object s) { return m(s).containsKey("line") ? "  -- line " + m(s).get("line") : ""; }

        // ----------------------------------------------------------- the text of a function

        /** The context of the text being written. */
        final class Ctx {
            final Region region;
            final Fn fn;
            final Map<Integer, Cont> labelCont = new HashMap<>();
            int[] jpCounter = {0};
            Ctx(Region region, Fn fn) { this.region = region; this.fn = fn; }
            Ctx forJoin(Fn joinFn) { Ctx c = new Ctx(region, joinFn); c.labelCont.putAll(labelCont); c.jpCounter = jpCounter; return c; }
        }

        void emitList(List<Object> list, int from, Cont k, Ctx c, Out o) {
            if (from >= list.size()) { emitCont(k, c, o); return; }
            Object s = list.get(from);
            switch (k(s)) {
                case "assign", "check.divisor", "return", "call", "break", "continue" -> {
                    boolean ends = emitSimple(s, c, o);
                    if (!ends) emitList(list, from + 1, k, c, o);
                }
                default -> {
                    Cont cont = new Inline(list, from + 1, k);
                    emitCompound(s, cont, c, o);
                }
            }
        }

        /** A simple statement; true when it ends the text (a jump or a return). */
        boolean emitSimple(Object s, Ctx c, Out o) {
            Map<String, Object> x = m(s);
            String tail = tail(s);
            switch (k(s)) {
                case "assign" -> {
                    Object v = x.get("value");
                    if (isCall(v)) emitCall(v, (String) x.get("local"), tail, c, o);
                    else { String e = render(v, o, tail, false); o.line("let " + sp((String) x.get("local")) + " := " + e + tail); }
                    return false;
                }
                case "check.divisor" -> { String e = render(x.get("divisor"), o, tail, true); o.line("_root_.Java.checkDivisor " + e + tail); return false; }
                case "call" -> { emitCall(s, null, tail, c, o); return false; }
                case "return" -> {
                    if (c.region.isMethod()) { String e = x.get("value") == null ? "()" : render(x.get("value"), o, tail, true); o.line(".ok " + e + tail); }   // `.ok ()` for a method of type V (M3)
                    else emitCont(new ExitK(c.region, Exit.RETURN, x.get("value"), tail, null), c, o);
                    return true;
                }
                case "break" -> { emitBreak(num(s, "target"), c, o); return true; }
                case "continue" -> { emitContinue(num(s, "target"), c, o); return true; }
                default -> throw new IllegalStateException(k(s));
            }
        }

        void emitBreak(int label, Ctx c, Out o) {
            Cont k = c.labelCont.get(label);
            if (k != null) emitCont(k, c, o);
            else if (c.region.kind.equals("loop") && c.region.id == label) emitCont(new ExitK(c.region, Exit.NORMAL, null, "", null), c, o);
            else emitCont(new ExitK(c.region, Exit.brk(label), null, "", null), c, o);
        }

        void emitContinue(int label, Ctx c, Out o) {
            if (c.region.kind.equals("loop") && c.region.id == label) emitCont(new Repeat(c.region), c, o);
            else emitCont(new ExitK(c.region, Exit.cont(label), null, "", null), c, o);
        }

        void emitCall(Object call, String local, String tail, Ctx c, Out o) {
            String target = (String) m(call).get("target");
            MethodEmitter callee = doc.methods.get(target);
            if (callee == null) callee = doc.externals.get(target);   // an accepted method with a body of M3: its function is the emitter's, its name the text's
            if (callee == null && doc.jdk(target)) {
                // M5-T2c reviewer step: naming.md "Calls and imports": a call of an admitted row is a call of `_root_.Jdk.<Class>.<model>`
                // with the existing call form; this reader writes the scalar rows (I and J: no narrow conversion, no write-back, no Z)
                List<String> steps = new ArrayList<>();
                StringBuilder as = new StringBuilder();
                for (Object a : arr(call, "args")) as.append(' ').append(renderInto(a, steps, true));
                for (String st : steps) o.line(st + tail);
                String f = "_root_." + Reemit.jdkModel(target) + as;
                o.line("let " + (local == null ? "_" : sp(local)) + " ← " + f + tail);
                return;
            }
            if (callee == null) throw new IllegalStateException("call of a method with no model: " + target);
            List<String> steps = new ArrayList<>();
            StringBuilder as = new StringBuilder();
            for (Object a : arr(call, "args")) as.append(' ').append(renderInto(a, steps, true));
            if (callee.unitParam) as.append(" ()");
            for (String st : steps) o.line(st + tail);
            String f = ref(c.fn, callee.methodRegion.fn) + as;
            if (local == null) { o.line("let _ ← " + f + tail); return; }
            if (callee.retType.equals("Z")) {
                String b = nameOf.get(call);
                o.line("let " + b + " ← " + f + tail);
                o.line("let " + sp(local) + " := _root_.Java.ofBool " + b + tail);
            } else o.line("let " + sp(local) + " ← " + f + tail);
        }

        void emitCont(Cont k, Ctx c, Out o) {
            if (k instanceof Inline in) emitList(in.list(), in.from(), in.next(), c, o);
            else if (k instanceof JumpJp j) o.line((j.jp().local() ? j.jp().name() : ref(c.fn, j.jp().fn())) + args(j.jp().params()));
            else if (k instanceof Repeat rp) o.line(ref(c.fn, rp.loop().fn) + args(rp.loop().params));
            else if (k instanceof ExitK e) emitExit(e, c, o);
            else throw new IllegalStateException("the body of a method completes normally");
        }

        /** `.ok (components, return, tag)` at an exit of the region. */
        void emitExit(ExitK e, Ctx c, Out o) {
            Region r = e.r();
            int tag = r.exits.indexOf(e.e());
            if (tag < 0) throw new IllegalStateException(r.kind + " " + r.id + " has no exit " + e.e());
            Set<String> liveThere = liveAtExitTarget(r, e.e());
            List<String> parts = new ArrayList<>();
            for (String v : r.components) parts.add(liveThere.contains(v) ? sp(v) : dummy(types.get(v)));
            String tail = "";
            if (r.hasRet) {
                if (e.e().equals(Exit.RETURN)) {
                    if (retType.equals("V")) tail = e.retLine() == null ? "" : e.retLine();   // no value: the exit of a `return` in a method of type V (M3)
                    else if (e.retBinder() != null) parts.add(e.retBinder());
                    else { parts.add(render(e.retValue(), o, e.retLine(), parts.isEmpty() && !r.hasTag)); tail = e.retLine(); }
                } else if (!retType.equals("V")) parts.add(dummy(retType));
            }
            if (r.hasTag) parts.add(Integer.toString(tag));
            if (parts.isEmpty()) o.line(".ok ()" + tail);
            else if (parts.size() == 1) o.line(".ok " + parts.get(0) + tail);
            else o.line(".ok (" + String.join(", ", parts) + ")" + tail);
        }

        /** A compound statement with its continuation; a continuation jumped to twice or more becomes a join point first. */
        void emitCompound(Object s, Cont cont, Ctx c, Out o) {
            Map<String, Object> x = m(s);
            String tail = tail(s);
            switch (k(s)) {
                case "if" -> {
                    String cond = render(x.get("cond"), o, tail, false);
                    Cont k = joinIfShared(s, cont, c, o);
                    o.line("if " + cond + " then" + tail);
                    arm(arr(s, "then"), k, c, o);
                    elseArm(arr(s, "else"), k, c, o);
                }
                case "switch" -> {
                    List<Object> cases = arr(s, "cases");
                    Object sel = x.get("selector");
                    String selText;
                    if (cases.isEmpty()) { render(sel, o, tail, false); selText = null; }
                    else if (k(sel).equals("load") || k(sel).equals("const")) selText = render(sel, o, tail, true);
                    else { String e = render(sel, o, tail, false); selText = nameOf.get(s); o.line("let " + selText + " := " + e + tail); }
                    Cont k = joinIfShared(s, cont, c, o);
                    if (cases.isEmpty()) { emitList(arr(s, "default"), 0, k, c, o); return; }
                    for (int i = 0; i < cases.size(); i++) {
                        StringBuilder test = new StringBuilder();
                        for (Object key : arr(cases.get(i), "keys")) {
                            String kv = (String) key;
                            test.append(test.length() == 0 ? "" : " || ").append("_root_.Java.icmpeq ").append(selText).append(' ').append(kv.startsWith("-") ? "(" + kv + "#32)" : kv + "#32");
                        }
                        o.line((i == 0 ? "if " : "else if ") + test + " then" + (i == 0 ? tail : ""));
                        arm(arr(cases.get(i), "body"), k, c, o);
                    }
                    elseArm(arr(s, "default"), k, c, o);
                }
                case "block" -> {
                    Cont k = joinIfShared(s, cont, c, o);
                    c.labelCont.put(num(s, "id"), k);
                    emitList(arr(s, "body"), 0, k, c, o);
                }
                case "loop", "outlined" -> {
                    Region r = regionOf.get(s);
                    Cont k = joinIfShared(s, cont, c, o);
                    if (k(s).equals("loop")) c.labelCont.put(r.id, k);
                    List<String> binders = new ArrayList<>();
                    for (String v : r.components) binders.add(sp(v));
                    String ret = null, tagName = null;
                    if (r.hasRet) { ret = retNameOf.get(s); binders.add(ret); }
                    if (r.hasTag) { tagName = tagNameOf.get(s); binders.add(tagName); }
                    String binder = binders.isEmpty() ? "_" : binders.size() == 1 ? binders.get(0) : "(" + String.join(", ", binders) + ")";
                    o.line("let " + binder + " ← " + ref(c.fn, r.fn) + args(r.params));
                    if (!r.hasTag) { exitArm(r.exits.get(0), k, ret, c, o); return; }
                    for (int i = 0; i < r.exits.size(); i++) {
                        if (i < r.exits.size() - 1) {
                            o.line((i == 0 ? "if " : "else if ") + tagName + " = " + i + " then");
                            o.indent++; exitArm(r.exits.get(i), k, ret, c, o); o.indent--;
                        } else elseText(r.exits.get(i), k, ret, c, o);
                    }
                }
                default -> throw new IllegalStateException(k(s));
            }
        }

        /** The caller's text for an exit of a called region: the jump of the IR in the caller's context. */
        void exitArm(Exit e, Cont k, String ret, Ctx c, Out o) {
            switch (e.kind()) {
                case "normal" -> emitCont(k, c, o);
                case "break" -> emitBreak(e.label(), c, o);
                case "continue" -> emitContinue(e.label(), c, o);
                default -> {
                    if (c.region.isMethod()) o.line(".ok " + (ret == null ? "()" : ret));   // a method of type V hands no value back (M3)
                    else emitCont(new ExitK(c.region, Exit.RETURN, null, "", ret), c, o);
                }
            }
        }

        void elseText(Exit e, Cont k, String ret, Ctx c, Out o) {
            Out sub = new Out(); sub.indent = o.indent + 1;
            exitArm(e, k, ret, c, sub);
            writeElse(sub, o);
        }

        void arm(List<Object> list, Cont k, Ctx c, Out o) { o.indent++; emitList(list, 0, k, c, o); o.indent--; }

        /** The else arm: `else if` when the arm's text is one `if`, else `else` and the arm indented. */
        void elseArm(List<Object> list, Cont k, Ctx c, Out o) {
            Out sub = new Out(); sub.indent = o.indent + 1;
            emitList(list, 0, k, c, sub);
            writeElse(sub, o);
        }

        void writeElse(Out sub, Out o) {
            String text = sub.sb.toString();
            String prefix = "  ".repeat(o.indent + 1);
            String first = text.substring(0, Math.max(0, text.indexOf('\n')));
            if (first.startsWith(prefix) && contentOf(first).startsWith("if ")) {
                // one if-term: nothing follows an if in tail form, so a text that starts with one is one
                StringBuilder sb = new StringBuilder();
                for (String line : text.split("\n", -1)) {
                    if (line.isEmpty()) continue;
                    sb.append(line.substring(2)).append('\n');
                }
                String dedented = sb.toString();
                o.sb.append("  ".repeat(o.indent)).append("else ").append(dedented.substring(o.indent * 2));
            } else {
                o.line("else");
                o.sb.append(text);
            }
        }

        /** The continuation of a compound statement: shared (a local jp written here, or a join function of the block) when jumped to twice or more. */
        /** A continuation that is only a jump (to a join point, the repeat of a loop, an exit) is written where it is jumped to. */
        boolean bareJump(Cont k) {
            if (k instanceof Inline in) return in.from() >= in.list().size() && bareJump(in.next());
            return k instanceof JumpJp || k instanceof Repeat || k instanceof ExitK;
        }

        Cont joinIfShared(Object s, Cont cont, Ctx c, Out o) {
            if (jumps(s) < 2 || bareJump(cont)) return cont;
            Set<String> liveIn = perFunction.get(c.region).after.get(s);
            if (cycle.contains(c.region)) {
                Integer n = joinNumber.get(s);
                if (n == null) throw new IllegalStateException("no join number");
                Fn jf = new Fn(this, c.region, fname + ".join" + n, "-- " + Reemit.fourWordsInText(id) + " join " + n, true);
                for (String v : order) if (liveIn.contains(v)) jf.params.add(v);
                joinsOf(c.region).add(jf);
                Jp jp = new Jp(jf.name, false, jf.params, jf);
                Out body = new Out(); body.indent = 1;
                Ctx jc = c.forJoin(jf);
                emitCont(cont, jc, body);
                jf.signature = "def " + jf.name + params(jf.params) + " : " + resultType(c.region) + " := do";
                jf.body = body.sb.toString();
                return new JumpJp(jp);
            }
            Set<String> assignedInS = assigned(s);
            List<String> ps = new ArrayList<>();
            for (String v : order) if (assignedInS.contains(v) && liveIn.contains(v)) ps.add(v);
            String name;
            do { name = "jp" + (++c.jpCounter[0]); } while (spelling.containsValue(name));
            StringBuilder ty = new StringBuilder(), binders = new StringBuilder();
            if (ps.isEmpty()) { ty.append("_root_.Unit → "); binders.append(" (_ : _root_.Unit)"); }
            for (String v : ps) { ty.append(leanType(types.get(v))).append(" → "); binders.append(" (").append(sp(v)).append(" : ").append(leanType(types.get(v))).append(')'); }
            o.line("let " + name + " : " + ty + resultType(c.region) + " := fun" + binders + " => do");
            o.indent++;
            emitCont(cont, c, o);
            o.indent--;
            return new JumpJp(new Jp(name, true, ps, null));
        }

        final Map<Region, List<Fn>> joinFns = new HashMap<>();
        List<Fn> joinsOf(Region r) { return joinFns.computeIfAbsent(r, x -> new ArrayList<>()); }

        /** Writes the text of a region's function. */
        void emitFunction(Region r) {
            Fn fn = r.fn;
            Ctx c = new Ctx(r, fn);
            Out o = new Out(); o.indent = 1;
            Cont end = r.isMethod() ? new MethodEnd() : r.kind.equals("loop") ? new Repeat(r) : new ExitK(r, Exit.NORMAL, null, "", null);
            emitList(r.body, 0, end, c, o);
            fn.body = o.sb.toString();
            int np = l(method.get("params")).size();
            if (r.isMethod()) fn.signature = "def " + fname + (unitParam ? " (_ : _root_.Unit)" : np == 0 ? "" : params(order.subList(0, np))) + " : " + resultType(r) + " := do";
            else fn.signature = "def " + fn.name + params(r.params) + " : " + resultType(r) + " := do";
        }
    }

    // ================================================================= the document

    @SuppressWarnings("unchecked")
    public Map<String, String> emit(Map<String, Object> document) {
        List<Map<String, Object>> methods = new ArrayList<>();
        for (Object x : l(document.get("methods"))) methods.add(m(x));
        // names: overloads counted over every record
        Map<String, Integer> count = new HashMap<>();
        for (Map<String, Object> mm : methods) count.merge(Reemit.classAndName((String) mm.get("id")), 1, Integer::sum);
        Map<String, String> names = new LinkedHashMap<>();
        java.util.Set<String> deferred = base.notEmitted(methods);   // once per document: the checker's rejections (the manifest) and the bodies of M3
        java.util.Set<String> rejected = new java.util.HashSet<>();   // the checker's rejections alone: no function at all (docs/naming.md, "Which methods")
        for (Map<String, Object> e : base.rejectedByChecker(methods)) rejected.add((String) e.get("id"));
        for (Map<String, Object> mm : methods) {
            if (mm.containsKey("refused") || rejected.contains(mm.get("id"))) continue;   // a body of M3 has a function too, named by "Names": a call of it needs the name
            String id = (String) mm.get("id");
            names.put(id, base.functionName(id, count.get(Reemit.classAndName(id)) > 1));
        }
        Doc doc = new Doc();
        lastDoc = doc;
        for (Map<String, Object> mm : methods) doc.recorded.add((String) mm.get("id"));
        for (Map<String, Object> mm : methods) {
            if (mm.containsKey("refused") || rejected.contains(mm.get("id"))) continue;
            // M6-F1b reviewer step (review/M3-T4a's Reemit3 since M6-T1c's step, O1): a marker helper in S* has a function over its ordinary
            // parameters (docs/naming.md, "Default-argument markers (M6)": the marker "has no Lean parameter, `Unit` argument, root, local or return component")
            MethodEmitter me = new MethodEmitter(doc, base.helper(mm) ? Reemit.withoutMarker(mm) : mm);
            me.fname = names.get(me.id);
            if (deferred.contains(me.id)) {
                // a body of M3 (M3-T4b review): the emitter writes its function from the checker's resolution, and the M3-T4b review set judges it;
                // here it is a name that a call of it refers to, rooted (it is in no block of this reader's), with its result type and its `Unit` parameter
                me.external = true;
                me.methodRegion.fn = new Fn(me, me.methodRegion, me.fname, "-- " + Reemit.fourWordsInText(me.id) + " (" + me.compiler + ")", false);
                doc.byName.put(me.fname, me.methodRegion.fn);
                doc.externals.put(me.id, me);
                doc.all.add(me);
                continue;
            }
            me.analyse();
            doc.methods.put(me.id, me);
            doc.all.add(me);
        }
        // the list of functions and the call graph. M4-T16e reviewer step (as in review/M3-T4a's Reemit3): a method this reader does not write
        // is in the list too, as one node for its function and the loops, outlines and joins of it, with an edge to every method a call of its
        // record names: the components count every function of the package, so a method of this reader's that calls one of them and is called
        // back is in a block with it.
        for (MethodEmitter me : doc.all) {
            if (me.external) { doc.list.add(me.methodRegion.fn); continue; }
            Region mr = me.methodRegion;
            mr.fn = new Fn(me, mr, me.fname, "-- " + Reemit.fourWordsInText(me.id) + " (" + me.compiler + ")", false);
            doc.list.add(mr.fn);
            for (Region r : me.regions()) {
                r.fn = new Fn(me, r, me.fname + "." + r.kind + r.id, "-- " + Reemit.fourWordsInText(me.id) + " " + r.kind + " " + r.id, false);
                doc.list.add(r.fn);
            }
        }
        for (int i = 0; i < doc.list.size(); i++) doc.list.get(i).index = i;
        for (MethodEmitter me : doc.methods.values()) {
            List<Region> rs = new ArrayList<>(); rs.add(me.methodRegion); rs.addAll(me.regions());
            for (Region r : rs) {
                List<Region> calledRegions = new ArrayList<>(); List<String> calledMethods = new ArrayList<>();
                me.calls(r.body, calledRegions, calledMethods);
                Set<Fn> succ = new LinkedHashSet<>();
                for (Region cr : calledRegions) succ.add(cr.fn);
                for (String t : calledMethods) { MethodEmitter cm = doc.methods.get(t); if (cm == null && !externalsOutside) cm = doc.externals.get(t); if (cm == null && doc.externals.containsKey(t)) continue; if (cm == null && doc.jdk(t)) continue; if (cm == null) throw new IllegalStateException("call of " + t + " which has no model"); succ.add(cm.methodRegion.fn); }
                if (r.repeats) succ.add(r.fn);
                List<Fn> ordered = new ArrayList<>(succ); ordered.sort((a, b) -> Integer.compare(a.index, b.index));
                r.fn.callees.addAll(ordered);
            }
        }
        // the cycle functions (the graph without the join functions: their calls are their parents' here)
        for (MethodEmitter me : doc.methods.values()) {
            List<Region> rs = new ArrayList<>(); rs.add(me.methodRegion); rs.addAll(me.regions());
            for (Region r : rs) {
                List<Region> calledRegions = new ArrayList<>(); List<String> calledMethods = new ArrayList<>();
                me.calls(r.body, calledRegions, calledMethods);
                Set<Fn> succ = new LinkedHashSet<>();
                for (Region cr : calledRegions) succ.add(cr.fn);
                for (String t : calledMethods) { MethodEmitter cm = doc.methods.get(t); if (cm == null && !externalsOutside) cm = doc.externals.get(t); if (cm == null && doc.externals.containsKey(t)) continue; if (cm == null && doc.jdk(t)) continue; if (cm == null) throw new IllegalStateException("call of " + t + " which has no model"); succ.add(cm.methodRegion.fn); }
                if (r.repeats) succ.add(r.fn);
                r.fn.callees.addAll(succ);
            }
        }
        for (MethodEmitter ex : doc.externals.values()) externalCallees(doc, ex);
        for (List<Fn> scc : tarjan(doc.list)) {
            if (scc.size() > 1 || scc.get(0).callees.contains(scc.get(0))) for (Fn f : scc) f.me.cycle.add(f.region);
        }
        // the variables, with the first components of the cycle's functions reserved for a method that has a function in a cycle
        for (MethodEmitter me : doc.methods.values()) {
            Set<String> reserved = new HashSet<>();
            if (!me.cycle.isEmpty()) {
                // the functions named bare are those of the blocks of the cycle functions: all cycle functions reachable in cycles
                for (Fn f : doc.list) if (f.me.cycle.contains(f.region) && sameCycle(f, me)) reserved.add(f.name.substring(0, f.name.indexOf('.')));
            }
            me.nameVariables(reserved);
            me.numberJoins();
            me.allocate(me.methodRegion.body);
        }
        // the texts: regions callees first (a post-order over the list), the temporaries numbered in that order
        List<Fn> order0 = postOrder(doc.list);
        for (Fn f : order0) if (!f.me.external) f.me.emitFunction(f.region);
        // the full list with the join functions, the call graph from the texts, the blocks
        List<Fn> full = new ArrayList<>();
        for (MethodEmitter me : doc.all) {
            full.add(me.methodRegion.fn);
            if (me.external) continue;   // one node, as in the first graph
            for (Region r : me.regions()) full.add(r.fn);
            List<Fn> js = new ArrayList<>();
            for (Region r : me.joinFns.keySet()) js.addAll(me.joinFns.get(r));
            js.sort((a, b) -> Integer.compare(joinNo(a), joinNo(b)));
            full.addAll(js);
        }
        for (int i = 0; i < full.size(); i++) full.get(i).index = i;
        for (Fn f : full) {
            if (f.me.external) { f.callees.sort((a, b) -> Integer.compare(a.index, b.index)); continue; }   // the edges of its record (externalCallees)
            f.callees.clear();
            Set<Fn> seen = new LinkedHashSet<>();
            List<String> lines = new ArrayList<>(List.of(f.body.split("\n", -1)));
            if (!lines.isEmpty() && lines.get(lines.size() - 1).isEmpty()) lines.remove(lines.size() - 1);
            for (String name : calleeOrder(lines, 0, lines.size(), 2)) { Fn g = doc.byName.get(name); if (externalsOutside && g.me.external) continue; seen.add(g); }
            f.callees.addAll(seen);
        }
        int blockNo = 0;
        for (List<Fn> scc : tarjan(full)) {
            boolean cyc = scc.size() > 1 || scc.get(0).callees.contains(scc.get(0));
            for (Fn f : scc) f.block = blockNo;
            doc.blocks.put(blockNo, new ArrayList<>(scc));
            doc.blockIsCycle.put(blockNo, cyc);
            blockNo++;
        }
        for (Fn f : full) {
            if (f.me.external) continue;   // no text of this reader's
            StringBuilder sb = new StringBuilder();
            String body = f.body;
            int last = 0;
            for (int at = body.indexOf('\u0001'); at >= 0; at = body.indexOf('\u0001', last)) {
                int to = body.indexOf('\u0002', at);
                Fn target = doc.byName.get(body.substring(at + 1, to));
                boolean bare = target.block == f.block && doc.blockIsCycle.get(f.block);
                sb.append(body, last, at).append(bare ? target.name : "_root_." + target.name);
                last = to + 1;
            }
            f.body = sb.append(body.substring(last)).toString();
        }
        // Funs. A block of functions this reader does not write alone is not written; one of both kinds (a cycle through a method of the
        // emitter's) is not written either, but kept for judgeMixed (Reemit.judgeGroups).
        StringBuilder funs = new StringBuilder(base.funsHead(methods));
        mixed = new ArrayList<>();
        for (var e : doc.blocks.entrySet()) {
            List<Fn> withJoins = e.getValue();
            boolean cyc = doc.blockIsCycle.get(e.getKey());
            if (withJoins.stream().allMatch(f -> f.me.external)) continue;
            if (withJoins.stream().anyMatch(f -> f.me.external)) {
                Map<String, String> chunks = new LinkedHashMap<>();
                Set<String> fnames = new LinkedHashSet<>();
                List<String[]> ex = new ArrayList<>();
                for (Fn f : withJoins) {
                    if (f.me.external) ex.add(new String[] {f.me.id, f.me.fname, f.me.compiler});
                    else { chunks.put(f.comment, f.comment + "\n" + f.signature + "\n" + f.body + "partial_fixpoint\n"); fnames.add(f.name); }
                }
                mixed.add(new Reemit.Group(chunks, fnames, ex));
                continue;
            }
            funs.append('\n');
            if (cyc && withJoins.size() > 1) funs.append("mutual\n");
            for (int i = 0; i < withJoins.size(); i++) {
                Fn f = withJoins.get(i);
                if (i > 0) funs.append('\n');
                funs.append(f.comment).append('\n').append(f.signature).append('\n').append(f.body);
                if (cyc) funs.append("partial_fixpoint\n");
            }
            if (cyc && withJoins.size() > 1) funs.append("end\n");
        }
        Map<String, String> out = new LinkedHashMap<>();
        out.put("Types", base.types(document));   // M4-T4b reviewer step: the structures of the value and owned classes (Reemit.types; "Types is empty" without one)
        out.put("Consts", Reemit.consts(document));   // M5-T1c reviewer step: the constants of docs/naming.md, "Extracted constants" (Reemit.consts; the M1 text without one)
        out.put("Funs", funs.toString());
        out.put("Bridge", base.withFormats(bridge(methods, names, doc), document));   // M4-T4b reviewer step: the formats of the structures after the header
        out.put("Main", base.main(methods, names));
        return out;
    }

    /** The old reading (before the M4-T16e reviewer step), a probe for review/M3-T4a's Flow mixed mode: the methods this reader does not write in no block. */
    static boolean externalsOutside;

    /** M4-T16e reviewer step: the functions a method this reader does not write names, as one node: the methods its record calls (its body and its outlines), in the order of the list. */
    static void externalCallees(Doc doc, MethodEmitter ex) {
        ex.methodRegion.fn.callees.clear();
        if (externalsOutside) return;
        Set<String> targets = new LinkedHashSet<>();
        Reemit.callTargets(ex.method.get("body"), targets);
        Reemit.callTargets(ex.method.get("outlines"), targets);
        List<Fn> out = new ArrayList<>();
        for (String t : targets) {
            MethodEmitter cm = doc.methods.get(t);
            if (cm == null) cm = doc.externals.get(t);
            if (cm != null) out.add(cm.methodRegion.fn);   // a target with no record has no function of the package: in no cycle
        }
        out.sort((a, b) -> Integer.compare(a.index, b.index));
        ex.methodRegion.fn.callees.addAll(out);
    }

    /** The mixed blocks of the last document {@link #emit} wrote (Reemit.Group), and its state. */
    List<Reemit.Group> mixed = new ArrayList<>();
    Doc lastDoc;

    /** M4-T16e reviewer step: the mixed blocks of the last document against the golden's Funs, as whole `mutual ... end` groups (Reemit.judgeGroups). */
    public List<String> judgeMixed(String golden) {
        List<String> order = new ArrayList<>();
        if (lastDoc != null) for (MethodEmitter me : lastDoc.all) order.add(me.id);
        return Reemit.judgeGroups(golden, mixed, order);
    }

    static int indentOf(String line) { int i = 0; while (i < line.length() && line.charAt(i) == ' ') i++; return i; }

    /** The names referenced in one line, in order: the placeholders of calls and of jumps to join functions. */
    static void namesIn(String line, List<String> out) {
        for (int i = 0; i < line.length(); i++) {
            char ch = line.charAt(i);
            if (ch == '\u0001') {
                int to = line.indexOf('\u0002', i);
                out.add(line.substring(i + 1, to));
                i = to;
            }
        }
    }

    /** The first line of a local join point's definition, `let jpN : … := fun … => do` (its body is the lines below it, indented further). */
    static final java.util.regex.Pattern LOCAL_JP = java.util.regex.Pattern.compile("let jp[0-9]+ : .* := fun .* => do");

    /**
     * The order in which naming's depth-first search meets the functions a text calls (docs/naming.md, "Recursion and the order of
     * definitions"): the lines of a block from top to bottom; a call, or a jump to a join function, names its function at its line;
     * the arms of a chain of tests (`if … then … else if … else …`) last to first, each walked the same way; the body of a local join
     * point after everything that follows its definition in the same block, the last defined first.
     * M4-T2a step-5 fourth attempt (A13): this reading walked a local join point's body at its definition, and met a join function at
     * its definition point (the statement whose continuation it is) instead of where it is jumped to ("a join function is met where it
     * is jumped to; it has no definition in the text of the function that holds the jump"). `KtWhenManyRanges.bucket40`'s jp32 names
     * outline1 in its body and the code after it names outline0, so outline0 is met, and written, first.
     */
    static List<String> calleeOrder(List<String> lines, int from, int to, int d) {   // d: the indentation of this block, in spaces
        List<String> out = new ArrayList<>();
        List<int[]> joinBodies = new ArrayList<>();   // the bodies of the local join points defined in this block, in the order of their definitions
        int i = from;
        while (i < to) {
            String line = lines.get(i), content = contentOf(line);
            if (LOCAL_JP.matcher(content).matches()) {
                int j = i + 1;
                while (j < to && indentOf(lines.get(j)) > d) j++;
                joinBodies.add(new int[] {i + 1, j});
                i = j;
            } else if (content.startsWith("if ")) {
                List<List<String>> arms = new ArrayList<>();
                while (true) {
                    // the header line of an arm is lines[i] (`if`, `else if` or `else`): it names nothing
                    List<String> arm = new ArrayList<>();
                    int j = i + 1;
                    while (j < to && indentOf(lines.get(j)) > d) j++;
                    arm.addAll(calleeOrder(lines, i + 1, j, d + 2));
                    arms.add(arm);
                    i = j;
                    if (i < to) {
                        String c2 = contentOf(lines.get(i));
                        if (c2.startsWith("else if ") || c2.equals("else")) continue;
                    }
                    break;
                }
                for (int a = arms.size() - 1; a >= 0; a--) out.addAll(arms.get(a));
            } else {
                namesIn(line, out);
                int j = i + 1;
                while (j < to && indentOf(lines.get(j)) > d) j++;
                if (j > i + 1) out.addAll(calleeOrder(lines, i + 1, j, d + 2));
                i = j;
            }
        }
        for (int k = joinBodies.size() - 1; k >= 0; k--) out.addAll(calleeOrder(lines, joinBodies.get(k)[0], joinBodies.get(k)[1], d + 2));
        return out;
    }

    /** Whether a function of a cycle and a method share a block: both are in one strongly connected component of the first graph. */
    static boolean sameCycle(Fn f, MethodEmitter me) {
        // reachability both ways between f and any cycle function of me, over callees
        for (Region r : me.cycle) if (reaches(f, r.fn, new HashSet<>()) && reaches(r.fn, f, new HashSet<>())) return true;
        return false;
    }

    static boolean reaches(Fn from, Fn to, Set<Fn> seen) {
        if (from == to) return true;
        if (!seen.add(from)) return false;
        for (Fn g : from.callees) if (reaches(g, to, seen)) return true;
        return false;
    }

    /** The functions in the order the texts are written: a depth-first post-order over the list (callees first). */
    static List<Fn> postOrder(List<Fn> list) {
        List<Fn> out = new ArrayList<>();
        Set<Fn> seen = new HashSet<>();
        for (Fn f : list) post(f, seen, out);
        return out;
    }

    static void post(Fn f, Set<Fn> seen, List<Fn> out) {
        if (!seen.add(f)) return;
        for (Fn g : f.callees) post(g, seen, out);
        out.add(f);
    }

    static int joinNo(Fn f) { return Integer.parseInt(f.name.substring(f.name.lastIndexOf("join") + 4)); }

    /** Tarjan's strongly connected components over the list, successors in list order: the components come callees first. */
    static List<List<Fn>> tarjan(List<Fn> list) {
        List<List<Fn>> out = new ArrayList<>();
        Map<Fn, Integer> index = new HashMap<>(), low = new HashMap<>();
        List<Fn> stack = new ArrayList<>();
        Set<Fn> on = new HashSet<>();
        int[] counter = {0};
        for (Fn f : list) if (!index.containsKey(f)) strong(f, index, low, stack, on, counter, out);
        return out;
    }

    static void strong(Fn v, Map<Fn, Integer> index, Map<Fn, Integer> low, List<Fn> stack, Set<Fn> on, int[] counter, List<List<Fn>> out) {
        index.put(v, counter[0]); low.put(v, counter[0]); counter[0]++;
        stack.add(v); on.add(v);
        for (Fn w : v.callees) {
            if (!index.containsKey(w)) { strong(w, index, low, stack, on, counter, out); low.put(v, Math.min(low.get(v), low.get(w))); }
            else if (on.contains(w)) low.put(v, Math.min(low.get(v), index.get(w)));
        }
        if (low.get(v).equals(index.get(v))) {
            List<Fn> scc = new ArrayList<>();
            Fn w;
            do { w = stack.remove(stack.size() - 1); on.remove(w); scc.add(w); } while (w != v);
            scc.sort((a, b) -> Integer.compare(a.index, b.index));
            out.add(scc);
        }
    }

    /** Bridge: one entry per method this reader writes (Reemit.bridgeEntry: `respond` for Z, I, J and V alone, `respondOn` for the types of M3); a method that takes `Unit` is called with `()`. */
    String bridge(List<Map<String, Object>> methods, Map<String, String> names, Doc doc) {
        StringBuilder sb = new StringBuilder("import AchatesExec\nimport Funs\n\n").append(Reemit.HEAD);
        java.util.Set<String> deferred = base.notEmitted(methods);
        for (Map<String, Object> mm : methods) {
            // M6-F1b reviewer step: a marker helper is rejected: no entry ("Bridge": each accepted entry); -Dalt=markerEntry, the reading before, gives it one
            if (Reemit.notModeled(mm, deferred) || (base.helper(mm) && !"markerEntry".equals(System.getProperty("alt")))) continue;
            String id = (String) mm.get("id"), f = names.get(id);
            List<String> ts = new ArrayList<>();
            for (Object p : l(mm.get("params"))) ts.add((String) m(p).get("type"));
            sb.append(Reemit.bridgeEntry(id, f, ts, (String) m(mm.get("ret")).get("type"), doc.methods.get(id).unitParam));
        }
        return sb.toString();
    }
}
