import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * The M3-T4a reviewer's second emitter: the M2-T6a reviewer's {@code Reemit2} (../../M2-T6a/tools/Reemit2.java, from the text of
 * docs/naming.md as it was at M2-T6a) with "Control flow (M2)" read again from the text of branch M3-T4a, and nothing else:
 * no code of the product emitter, no note of the builder (docs/notes/naming-control-flow-m3.md, section 3, and Reemit2.diff were
 * not read for it). Partial-fixpoint mode only (what `achates lean` writes).
 *
 * <p>The paragraphs that this reading follows, and where each is in the code:
 * <ul>
 *   <li>"Continuations and join points", the two bullets: {@link MethodEmitter#places(Object)} (the places of a statement, counted
 *       through the last statement of an arm), and {@link MethodEmitter#emitList}: a statement that ends its array has no
 *       continuation of its own, so a join point is made only for a statement that is not last, with two places or more;
 *   <li>the same section, the local join point: its parameters are the variables the statement may assign that are live after
 *       it, under the liveness of the whole method ("Live is meant as usual, over the whole method"); `jpN` numbered in each
 *       function's own text, a join function starting again at `jp1`;
 *   <li>the same section, the join function: its parameters are the variables live after the statement that the function it
 *       was cut from has a value for (its own parameters and what it assigns, nested regions included), in the order of the
 *       method; it is of the block only when its component has a cycle;
 *   <li>"Which join points are made into functions, and their numbers": {@link MethodEmitter#plan()}: a first writing with
 *       every join point local records which functions each join point's code names and which join points it jumps to; then
 *       "leads into a cycle" and the queue give the numbers and say which join points are functions;
 *   <li>"The numbers of the temporaries": {@link MethodEmitter#allocate}: a `switch` numbers its selector's divisions, its
 *       default, `selN`, then its cases;
 *   <li>"Names that Lean reads in its own way": spellings compared as written ({@link MethodEmitter#nameVariables});
 *   <li>"Recursion and the order of definitions": {@link #calleeOrder}: a join function is met where it is jumped to, the arms
 *       of a chain last to first, the body of a local join point after everything that follows its definition in its block,
 *       the last defined first.
 * </ul>
 * The rest (the else arm, a `switch` with no case, `JResult Unit`, the definition of a join point after the steps of its
 * statement, the exits) is Reemit2's, which the text of M3-T4a confirms.
 *
 * <p>The document must be valid (the caller checks it under Spec2); an invalid one gives an exception, not a text.
 */
public final class Reemit3 {
    final Reemit base;

    /** With -Dtrace, how often each clause of the text decided something (printed by {@link #trace()}): which readings the evidence reaches. */
    static final boolean TRACE = System.getProperty("trace") != null;
    static final Map<String, Integer> TICKS = new java.util.TreeMap<>();
    static void tick(String what) { if (TRACE) TICKS.merge(what, 1, Integer::sum); }
    public static String trace() { StringBuilder sb = new StringBuilder(); for (var e : TICKS.entrySet()) sb.append(e.getKey()).append(": ").append(e.getValue()).append('\n'); return sb.toString(); }

    Reemit3(Path reserved) throws Exception { base = new Reemit(reserved); }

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
        final Region region;            // the region whose text this function writes (a join: the region it was cut from)
        final String name, comment;
        final boolean join;
        final List<String> params = new ArrayList<>();   // IR names (a join's; a region's are region.params)
        String signature, body;         // the def line and the body text
        int index;                      // position in the list of naming's depth-first search
        final List<Fn> callees = new ArrayList<>();
        int block = -1;
        Fn(MethodEmitter me, Region region, String name, String comment, boolean join) { this.me = me; this.region = region; this.name = name; this.comment = comment; this.join = join; }
    }

    /**
     * A join point of the text ("Continuations and join points"): the shared continuation of a statement that is not last in its
     * array and has two places or more. The first writing (every join point local) fills the tree and the names; the plan says
     * whether it is a function and its number.
     */
    static final class Join {
        final Object stmt;
        final Region region;            // the function whose text holds the statement (the method, a loop or an outlined block)
        final Join parent;              // the join point whose code holds the statement, or null: directly in the function's text
        final List<Join> children = new ArrayList<>();   // the join points inside its code, in the order its text defines them
        final Set<Fn> names = new LinkedHashSet<>();     // the functions its own code names: calls, the repeat of a loop (the children's are theirs)
        final Set<Join> jumps = new LinkedHashSet<>();   // the join points its own code jumps to
        boolean function;               // made into a function Class.method.join<n>
        int number;
        Boolean leads;                  // "leads into a cycle", once asked
        Join(Object stmt, Region region, Join parent) { this.stmt = stmt; this.region = region; this.parent = parent; }
    }

    /** What to do when an array of statements ends normally. */
    interface Cont { }
    record Inline(List<Object> list, int from, Cont next) implements Cont { }
    record JumpJp(Jp jp) implements Cont { }
    record ExitK(Region r, Exit e, Object retValue, String retLine, String retBinder) implements Cont { }
    record Repeat(Region loop) implements Cont { }
    record MethodEnd() implements Cont { }

    /** A join point as it is jumped to: a local function `jpN` or a function of the method. */
    record Jp(String name, boolean local, List<String> params, Fn fn, Join join) { }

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
        /** The liveness of the whole method (section 4's control flow): "Live is meant as usual, over the whole method". */
        final Map<Object, Set<String>> liveBefore = new IdentityHashMap<>(), liveAfter = new IdentityHashMap<>();
        final Map<Integer, Set<String>> liveAtLabelEnd = new HashMap<>(), liveAtLoopHead = new HashMap<>();
        final Map<Object, Set<String>> assignedIn = new IdentityHashMap<>(), mentionedIn = new IdentityHashMap<>();
        final Map<Object, Integer> placesOf = new IdentityHashMap<>();
        final Set<Region> cycle = new HashSet<>();
        final Map<String, Integer> counters = new HashMap<>();
        final Set<String> taken = new HashSet<>();
        /** The temporaries, numbered in the order of the IR's text (a region's body before the binders of its call): node -> name. */
        final Map<Object, String> nameOf = new IdentityHashMap<>(), retNameOf = new IdentityHashMap<>(), tagNameOf = new IdentityHashMap<>();
        boolean unitParam;
        /** A method with a body of M3 that the checker accepts: the emitter writes its function (docs/naming.md, "Which methods": every `call` names a
         *  function of the package), this reader does not; only its name, its result type and whether it takes `Unit` are read, for the calls of it. */
        boolean external;
        /** The plan of the join points: by statement; the join points directly in each region's text, in the order of the text. */
        final Map<Object, Join> joinOf = new IdentityHashMap<>();
        final Map<Region, List<Join>> topJoins = new HashMap<>();
        boolean planning;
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

        /** The variables assigned anywhere in a list of statements (nested regions included). */
        Set<String> assigned(List<Object> list) {
            Set<String> out = new LinkedHashSet<>();
            for (Object x : list) out.addAll(assigned(x));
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

        // ----------------------------------------------------------- liveness (section 4's control flow, backwards, over the whole method)

        Set<String> live(List<Object> list, Set<String> out, Map<Integer, Set<String>> brk, Map<Integer, Set<String>> cnt) {
            Set<String> cur = out;
            for (int i = list.size() - 1; i >= 0; i--) {
                Object s = list.get(i);
                liveAfter.put(s, cur);
                cur = liveStmt(s, cur, brk, cnt);
                liveBefore.put(s, cur);
            }
            return cur;
        }

        Set<String> liveStmt(Object s, Set<String> out, Map<Integer, Set<String>> brk, Map<Integer, Set<String>> cnt) {
            Map<String, Object> x = m(s);
            Set<String> r = new HashSet<>();
            switch (k(s)) {
                case "assign" -> { r.addAll(out); r.remove((String) x.get("local")); reads(x.get("value"), r); }
                case "check.divisor" -> { r.addAll(out); reads(x.get("divisor"), r); }
                case "call" -> { r.addAll(out); reads(s, r); }
                case "return" -> { if (x.get("value") != null) reads(x.get("value"), r); }
                case "break" -> { Set<String> t = brk.get(num(s, "target")); if (t == null) throw new IllegalStateException("break " + num(s, "target") + " out of scope"); r.addAll(t); }
                case "continue" -> { Set<String> t = cnt.get(num(s, "target")); if (t == null) throw new IllegalStateException("continue " + num(s, "target") + " out of scope"); r.addAll(t); }
                case "if" -> { reads(x.get("cond"), r); r.addAll(live(arr(s, "then"), out, brk, cnt)); r.addAll(live(arr(s, "else"), out, brk, cnt)); }
                case "switch" -> { reads(x.get("selector"), r); for (Object c : arr(s, "cases")) r.addAll(live(arr(c, "body"), out, brk, cnt)); r.addAll(live(arr(s, "default"), out, brk, cnt)); }
                case "block" -> {
                    int id = num(s, "id");
                    Map<Integer, Set<String>> b2 = new HashMap<>(brk); b2.put(id, out);
                    liveAtLabelEnd.put(id, out);
                    r.addAll(live(arr(s, "body"), out, b2, cnt));
                }
                case "loop" -> {
                    int id = num(s, "id");
                    liveAtLabelEnd.put(id, out);
                    Map<Integer, Set<String>> b2 = new HashMap<>(brk); b2.put(id, out);
                    Set<String> head = new HashSet<>();
                    while (true) {
                        Map<Integer, Set<String>> c2 = new HashMap<>(cnt); c2.put(id, head);
                        Set<String> h2 = live(arr(s, "body"), head, b2, c2);
                        if (h2.equals(head)) break;
                        head = h2;
                    }
                    liveAtLoopHead.put(id, head);
                    r.addAll(head);
                }
                case "outlined" -> r.addAll(live(regionOf.get(s).body, out, brk, cnt));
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

        // ----------------------------------------------------------- the places of a statement ("Continuations and join points", first bullet)

        /**
         * "The places of a statement are counted in the text of the function that holds it. An if has the places of its two arms,
         * and a switch those of its cases and of its default. A block has the places of its body and one for each break of the
         * block that the function's own text holds (a break that sits in a loop or an outlined block is an exit of that region's
         * function and counts through it: the call of the region takes the exit at one place). A loop or an outlined block has
         * one place when it can leave by its normal exit and none when it cannot."
         */
        int places(Object s) {
            Integer c = placesOf.get(s);
            if (c != null) return c;
            int n;
            switch (k(s)) {
                case "if" -> n = places(arr(s, "then")) + places(arr(s, "else"));
                case "switch" -> { n = 0; for (Object cs : arr(s, "cases")) n += places(arr(cs, "body")); n += places(arr(s, "default")); }
                case "block" -> n = places(arr(s, "body")) + breakSites(num(s, "id"), arr(s, "body"));
                case "loop", "outlined" -> n = regionOf.get(s).exits.contains(Exit.NORMAL) ? 1 : 0;
                default -> n = 1;
            }
            placesOf.put(s, n);
            return n;
        }

        /**
         * "The places of an array are none when it ends in a break, continue or return; one when it is empty or ends in a step
         * (assign, check.divisor, a call); and, when it ends in a compound statement, the places of that statement."
         */
        int places(List<Object> list) {
            if (list.isEmpty()) return 1;
            Object last = list.get(list.size() - 1);
            return switch (k(last)) {
                case "break", "continue", "return" -> 0;
                case "assign", "check.divisor", "call" -> 1;
                default -> places(last);
            };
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

        // ----------------------------------------------------------- the plan of the join points ("Which join points are made into functions, and their numbers")

        List<Join> topJoins(Region r) { return topJoins.computeIfAbsent(r, x -> new ArrayList<>()); }

        /** The functions a join point's code names, the local join points inside it included. */
        void namesAll(Join j, Set<Fn> out) { out.addAll(j.names); for (Join c : j.children) namesAll(c, out); }
        void jumpsAll(Join j, Set<Join> out) { out.addAll(j.jumps); for (Join c : j.children) jumpsAll(c, out); }

        /**
         * "A join function leads into a cycle when its code, the local join points inside it included, names a function that is
         * in a cycle (it calls a loop, an outlined block or a method that is in a cycle, or repeats its own loop), or jumps to a
         * join function that leads into a cycle and was numbered before it."
         */
        boolean leads(Join j) {
            if (j.leads != null) return j.leads;
            boolean r = false;
            Set<Fn> names = new LinkedHashSet<>(); namesAll(j, names);
            for (Fn f : names) if (f.me.cycle.contains(f.region)) { r = true; break; }
            if (r) tick("leads: a join function names a function in a cycle");
            if (!r) {
                Set<Join> jumps = new LinkedHashSet<>(); jumpsAll(j, jumps);
                for (Join x : jumps) if (x != j && x.function && x.number < (j.number == 0 ? Integer.MAX_VALUE : j.number) && leads(x)) { r = true; break; }
                if (r) tick("leads: only by a jump to a join function that leads into a cycle");
            }
            if (!r) tick("leads: no (its join points stay local)");
            j.leads = r;
            return r;
        }

        /**
         * The first writing is done (every join point local; the tree, the names and the jumps are known). "A function is in a
         * cycle when its strongly connected component has a cycle. Every join point written directly in the text of a function
         * in a cycle is made into a function. ... The join points inside the code of a join function that leads into a cycle are
         * made into functions in turn; those inside one that does not stay local. The join functions are numbered from 1 in each
         * method, by a queue. It starts with the functions of the method that are in a cycle, in the order of the list (its own,
         * then its loops by id, then its outlines by id). The function at the head of the queue gives the next numbers to the join
         * points written directly in its text, in the order in which that text defines them from top to bottom ... A join function
         * that leads into a cycle goes to the end of the queue as it is numbered, and numbers its own join points when it reaches
         * the head."
         */
        void plan() {
            Deque<Object> queue = new ArrayDeque<>();
            List<Region> rs = new ArrayList<>(); rs.add(methodRegion); rs.addAll(regions());
            for (Region r : rs) if (cycle.contains(r)) queue.add(r);
            while (!queue.isEmpty()) {
                Object head = queue.poll();
                List<Join> kids = head instanceof Region r ? topJoins(r) : ((Join) head).children;
                for (Join j : kids) {
                    j.number = ++joinCounter;
                    j.function = true;
                    tick(head instanceof Region ? "join function: directly in a function in a cycle" : "join function: inside the code of a join function that leads into a cycle");
                    if (!(head instanceof Region) && !queue.isEmpty()) tick("queue: a join point inside a join point numbered after functions that were waiting");
                    if (leads(j)) queue.add(j);
                }
            }
        }

        /** Rule "Variables" of naming, with the first components of the block's functions reserved, compared as written. */
        void nameVariables(Set<String> reservedAsWritten) {
            spelling = new LinkedHashMap<>();
            Set<String> used = new HashSet<>(reservedAsWritten);
            for (String n : order) {
                String s = Reemit.fourWords(n);
                if (s.equals("_hyg") || s.equals("_root_")) s = s + "_";
                if (Reemit.GLOBALS.contains(s)) s = s + "_";
                // "Spellings are compared as they are written: the first component of a class end.K is «end», which is what a
                // variable end is written as, so that variable becomes end_."
                while (!used.add(base.quote(s))) { if (!base.quote(s).equals(s)) tick("names: a spelling compared as written («…») clashes"); else tick("names: a spelling clashes"); s = s + "_"; }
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

        /**
         * "The numbers of the temporaries": the order of the IR's text, operands before their division, an if its condition then
         * its arms; a region's body where its statement stands, before the retN and tagN of its call; "a switch numbers the
         * divisions of its selector, then its default, then selN, then its cases in order".
         */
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
                        int before = counters.values().stream().mapToInt(Integer::intValue).sum();
                        allocate(arr(s, "default"));
                        boolean hasSel = !arr(s, "cases").isEmpty() && !k(sel).equals("load") && !k(sel).equals("const");
                        if (counters.values().stream().mapToInt(Integer::intValue).sum() > before) tick(hasSel ? "temporaries: a switch default with temporaries before selN" : arr(s, "cases").isEmpty() ? "temporaries: a switch with no case, temporaries in its default" : "temporaries: a switch default with temporaries, no selN");
                        if (hasSel) nameOf.put(s, alloc("sel"));
                        for (Object c : arr(s, "cases")) allocate(arr(c, "body"));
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
            if (ts.isEmpty()) { tick("region: JResult Unit"); return "_root_.JResult _root_.Unit"; }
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

        /**
         * A reference to a function: a placeholder, resolved to the bare name (same cycle block) or the rooted one once the blocks
         * are known. In the first writing the name goes to the join point whose code holds it.
         */
        String ref(Ctx c, Fn to) {
            doc.byName.put(to.name, to);
            if (planning && c.join != null) c.join.names.add(to);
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

        /** The context of the text being written: the region, the function whose text it is, the join point whose code it is in. */
        final class Ctx {
            final Region region;
            final Fn fn;
            final Join join;                 // the innermost join point whose code is being written (null: the function's own text)
            final Map<Integer, Cont> labelCont = new HashMap<>();
            int[] jpCounter;                 // "jp1, jp2, ... in the function, in the order of the definitions in its text"
            Ctx(Region region, Fn fn, Join join, int[] jpCounter) { this.region = region; this.fn = fn; this.join = join; this.jpCounter = jpCounter; }
            /** The code of a join point written as a local function: the same text, so the same jp counter. */
            Ctx inLocal(Join j) { Ctx c = new Ctx(region, fn, j, jpCounter); c.labelCont.putAll(labelCont); return c; }
            /** The code of a join point written as a function of its own: "a join function starts again at jp1". */
            Ctx inFunction(Join j, Fn joinFn) { Ctx c = new Ctx(region, joinFn, j, new int[] {0}); c.labelCont.putAll(labelCont); return c; }
        }

        /**
         * "A statement that ends its array has no continuation of its own. What follows it is what its array goes on to": a last
         * compound statement takes the array's continuation as it is; one that is not last has the rest of the array.
         */
        void emitList(List<Object> list, int from, Cont k, Ctx c, Out o) {
            if (from >= list.size()) { emitCont(k, c, o); return; }
            Object s = list.get(from);
            switch (k(s)) {
                case "assign", "check.divisor", "return", "call", "break", "continue" -> {
                    boolean ends = emitSimple(s, c, o);
                    if (!ends) emitList(list, from + 1, k, c, o);
                }
                default -> {
                    boolean last = from + 1 >= list.size();
                    if (last && places(s) >= 2 && !planning) tick("places: a last compound statement with 2+ places (no join point of its own; its places are the holding statement's)");
                    emitCompound(s, last ? k : new Inline(list, from + 1, k), last, c, o);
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
                // with the existing call form; this reader writes the scalar rows (I and J: no narrow conversion, no write-back, no Z); a
                // row with an array is in a body of M3, which is the emitter's (deferred)
                // M6-F1b reviewer step: the rows of the M6 table too; a row with a `B` or `S` (UByte's and UShort's constructor-impl) is a call
                // of M4's descriptors, so Reemit.m4Record sends its caller to check 7's reader and none reaches this line
                String desc = target.substring(target.indexOf('('));
                if (!desc.matches("\\([IJ]*\\)[IJ]")) throw new IllegalStateException("a JDK row with a type other than I and J in a record of M2: " + target);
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
            String f = ref(c, callee.methodRegion.fn) + as;
            if (local == null) { o.line("let _ ← " + f + tail); return; }
            if (callee.retType.equals("Z")) {
                String b = nameOf.get(call);
                o.line("let " + b + " ← " + f + tail);
                o.line("let " + sp(local) + " := _root_.Java.ofBool " + b + tail);
            } else o.line("let " + sp(local) + " ← " + f + tail);
        }

        void emitCont(Cont k, Ctx c, Out o) {
            if (k instanceof Inline in) emitList(in.list(), in.from(), in.next(), c, o);
            else if (k instanceof JumpJp j) {
                if (planning && c.join != null) c.join.jumps.add(j.jp().join());
                o.line((j.jp().local() ? j.jp().name() : ref(c, j.jp().fn())) + args(j.jp().params()));
            }
            else if (k instanceof Repeat rp) o.line(ref(c, rp.loop().fn) + args(rp.loop().params));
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

        /** A compound statement with its continuation; a continuation with two places or more becomes a join point first. */
        void emitCompound(Object s, Cont cont, boolean last, Ctx c, Out o) {
            Map<String, Object> x = m(s);
            String tail = tail(s);
            switch (k(s)) {
                case "if" -> {
                    String cond = render(x.get("cond"), o, tail, false);
                    Cont k = joinIfShared(s, cont, last, c, o);
                    o.line("if " + cond + " then" + tail);
                    arm(arr(s, "then"), k, c, o);
                    elseArm(arr(s, "else"), k, c, o);
                }
                case "switch" -> {
                    List<Object> cases = arr(s, "cases");
                    Object sel = x.get("selector");
                    String selText;
                    if (cases.isEmpty()) { tick("switch: no case, the default in place"); render(sel, o, tail, false); selText = null; }
                    else if (k(sel).equals("load") || k(sel).equals("const")) selText = render(sel, o, tail, true);
                    else { String e = render(sel, o, tail, false); selText = nameOf.get(s); o.line("let " + selText + " := " + e + tail); }
                    Cont k = joinIfShared(s, cont, last, c, o);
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
                    Cont k = joinIfShared(s, cont, last, c, o);
                    c.labelCont.put(num(s, "id"), k);
                    emitList(arr(s, "body"), 0, k, c, o);
                }
                case "loop", "outlined" -> {
                    Region r = regionOf.get(s);
                    Cont k = joinIfShared(s, cont, last, c, o);
                    if (k(s).equals("loop")) c.labelCont.put(r.id, k);
                    List<String> binders = new ArrayList<>();
                    for (String v : r.components) binders.add(sp(v));
                    String ret = null, tagName = null;
                    if (r.hasRet) { ret = retNameOf.get(s); binders.add(ret); }
                    if (r.hasTag) { tagName = tagNameOf.get(s); binders.add(tagName); }
                    String binder = binders.isEmpty() ? "_" : binders.size() == 1 ? binders.get(0) : "(" + String.join(", ", binders) + ")";
                    o.line("let " + binder + " ← " + ref(c, r.fn) + args(r.params));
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

        /** "The else arm": `else if` when the text of the arm begins with an `if`, whatever the `if` belongs to; else `else` and the arm indented. */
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

        /**
         * The continuation of a compound statement that is not last in its array: shared when the statement has two places or
         * more. "In a function that is not in a cycle a join point is a local function written before the statement ... Its
         * definition comes after the steps of the statement ... and before the if. It takes the variables that the statement may
         * assign and that are live after it." A join point the plan made into a function: "the function takes the variables that
         * are live after the statement and that the function whose text it was cut from has a value for there: its own
         * parameters, and the variables it assigns, those assigned inside the loops and outlined blocks it calls included; they
         * are in the order of the method".
         */
        Cont joinIfShared(Object s, Cont cont, boolean last, Ctx c, Out o) {
            if (last || places(s) < 2) return cont;
            Join j;
            if (planning) {
                j = new Join(s, c.region, c.join);
                joinOf.put(s, j);
                if (c.join == null) topJoins(c.region).add(j); else c.join.children.add(j);
            } else {
                j = joinOf.get(s);
                if (j == null) throw new IllegalStateException("a join point the first writing did not meet");
            }
            Set<String> liveIn = liveAfter.get(s);
            if (!planning && j.function) {
                Fn jf = new Fn(this, c.region, fname + ".join" + j.number, "-- " + Reemit.fourWordsInText(id) + " join " + j.number, true);
                Set<String> has = new LinkedHashSet<>(c.region.isMethod() ? order.subList(0, l(method.get("params")).size()) : c.region.params);
                has.addAll(assigned(c.region.body));
                for (String v : order) if (liveIn.contains(v) && has.contains(v)) jf.params.add(v);
                for (String v : jf.params) if (!assigned(c.region.body).contains(v)) tick("join function: a parameter of the region it does not write, passed along");
                for (String v : order) if (liveIn.contains(v) && !has.contains(v)) tick("join function: a live variable the region has no value for, not taken");
                joinsOf(c.region).add(jf);
                Jp jp = new Jp(jf.name, false, jf.params, jf, j);
                Out body = new Out(); body.indent = 1;
                emitCont(cont, c.inFunction(j, jf), body);
                jf.signature = "def " + jf.name + params(jf.params) + " : " + resultType(c.region) + " := do";
                jf.body = body.sb.toString();
                return new JumpJp(jp);
            }
            Set<String> assignedInS = assigned(s);
            List<String> ps = new ArrayList<>();
            for (String v : order) if (assignedInS.contains(v) && liveIn.contains(v)) ps.add(v);
            String name;
            if (!planning) tick(c.fn.join ? "local join point: inside a join function (jp numbers start again)" : "local join point: in a function not in a cycle");
            if (!planning && c.join != null && !c.fn.join) tick("local join point: inside the code of a local join point");
            do { name = "jp" + (++c.jpCounter[0]); } while (spelling.containsValue(name));
            if (!name.equals("jp" + c.jpCounter[0])) tick("local join point: a jp name a variable has, skipped");
            StringBuilder ty = new StringBuilder(), binders = new StringBuilder();
            if (ps.isEmpty()) { ty.append("_root_.Unit → "); binders.append(" (_ : _root_.Unit)"); }
            for (String v : ps) { ty.append(leanType(types.get(v))).append(" → "); binders.append(" (").append(sp(v)).append(" : ").append(leanType(types.get(v))).append(')'); }
            o.line("let " + name + " : " + ty + resultType(c.region) + " := fun" + binders + " => do");
            o.indent++;
            emitCont(cont, c.inLocal(j), o);
            o.indent--;
            return new JumpJp(new Jp(name, true, ps, null, j));
        }

        final Map<Region, List<Fn>> joinFns = new HashMap<>();
        List<Fn> joinsOf(Region r) { return joinFns.computeIfAbsent(r, x -> new ArrayList<>()); }

        /** Writes the text of a region's function (the first writing, with every join point local, when planning). */
        void emitFunction(Region r) {
            Fn fn = r.fn;
            Ctx c = new Ctx(r, fn, null, new int[] {0});
            Out o = new Out(); o.indent = 1;
            Cont end = r.isMethod() ? new MethodEnd() : r.kind.equals("loop") ? new Repeat(r) : new ExitK(r, Exit.NORMAL, null, "", null);
            emitList(r.body, 0, end, c, o);
            if (planning) return;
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
            // M6-T1c reviewer step (O1): a marker helper in S* has a function (base.rejectedByChecker leaves it out), over its ordinary parameters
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
        // the list of functions and the call graph of the regions (a join point's calls are its region's here). M4-T16e reviewer step: a
        // method this reader does not write is in the list too, as one node for its function and the loops, outlines and joins of it (only
        // its own function is called from outside them, and it reaches each of them), with an edge to every method a call of its record
        // names: "the groups of functions that call each other ... are the strongly connected components of that graph" counts every
        // function of the package, so a method of this reader's that calls one of them and is called back is in a block with it.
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
        for (MethodEmitter ex : doc.externals.values()) externalCallees(doc, ex);
        // the functions in a cycle: "the function names itself, or its component has two functions or more"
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
            me.allocate(me.methodRegion.body);
        }
        // the first writing: every join point local; it gives the tree of the join points, the names each one's code mentions and
        // the join points it jumps to. Then the plan: which are functions, and their numbers.
        List<Fn> order0 = postOrder(doc.list);
        for (MethodEmitter me : doc.methods.values()) me.planning = true;
        for (Fn f : order0) if (!f.me.external) f.me.emitFunction(f.region);
        for (MethodEmitter me : doc.methods.values()) { me.planning = false; me.plan(); }
        // the texts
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
            for (Fn f : scc) { f.block = blockNo; if (f.join) tick(cyc ? "join function: of the block" : "join function: an ordinary def, called from the root"); }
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
        // emitter's) is not written either, but kept for judgeMixed: the reader knows its members of the block and their texts, and that the
        // block is a `mutual ... end` with `partial_fixpoint` on each function in the order of naming's list; not the texts of the others.
        StringBuilder funs = new StringBuilder(base.funsHead(methods));
        mixed = new ArrayList<>();
        for (var e : doc.blocks.entrySet()) {
            List<Fn> withJoins = e.getValue();
            boolean cyc = doc.blockIsCycle.get(e.getKey());
            if (withJoins.stream().allMatch(f -> f.me.external)) continue;
            if (withJoins.stream().anyMatch(f -> f.me.external)) {
                tick("block: a cycle through a method this reader does not write (judged as a group)");
                Mixed mx = new Mixed();
                for (Fn f : withJoins) {
                    if (f.me.external) mx.externals.add(f.me);
                    else mx.chunks.put(f, f.comment + "\n" + f.signature + "\n" + f.body + "partial_fixpoint\n");
                }
                mixed.add(mx);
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

    /** The old reading (before the M4-T16e reviewer step), a probe for Flow's mixed mode: the methods this reader does not write in no block. */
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

    /** A block with functions of both kinds: this reader's, with their texts, and the methods it does not write. */
    static final class Mixed {
        final Map<Fn, String> chunks = new LinkedHashMap<>();
        final List<MethodEmitter> externals = new ArrayList<>();
    }

    /** The mixed blocks of the last document {@link #emit} wrote, and its state. */
    List<Mixed> mixed = new ArrayList<>();
    Doc lastDoc;

    /**
     * M4-T16e reviewer step: the mixed blocks of the last document against the golden's Funs, judged as whole `mutual ... end` groups by
     * {@link Reemit#judgeGroups} (review/M1-S1's tools: the same judgement for Reemit2).
     */
    public List<String> judgeMixed(String golden) {
        List<Reemit.Group> groups = new ArrayList<>();
        for (Mixed mx : mixed) {
            Map<String, String> chunks = new LinkedHashMap<>();
            Set<String> names = new LinkedHashSet<>();
            for (var e : mx.chunks.entrySet()) { chunks.put(e.getKey().comment, e.getValue()); names.add(e.getKey().name); }
            List<String[]> ex = new ArrayList<>();
            for (MethodEmitter me : mx.externals) ex.add(new String[] {me.id, me.fname, me.compiler});
            groups.add(new Reemit.Group(chunks, names, ex));
        }
        List<String> order = new ArrayList<>();
        if (lastDoc != null) for (MethodEmitter me : lastDoc.all) order.add(me.id);
        return Reemit.judgeGroups(golden, groups, order);
    }

    static int indentOf(String line) { int i = 0; while (i < line.length() && line.charAt(i) == ' ') i++; return i; }

    /** The names referenced in one line, in order: the placeholders of calls and of jumps to join functions. */
    static void namesIn(String line, List<String> out) {
        for (int i = 0; i < line.length(); i++) {
            if (line.charAt(i) == '\u0001') {
                int to = line.indexOf('\u0002', i);
                out.add(line.substring(i + 1, to));
                i = to;
            }
        }
    }

    static final Pattern LOCAL_JOIN_DEF = Pattern.compile("let jp[0-9]+ : .* := fun .* => do");

    /**
     * "Recursion and the order of definitions": the order in which the depth-first search meets the functions a text names.
     * "The lines of a block from top to bottom; a call, or a jump to a join function, names its function at its line (a join
     * function is met where it is jumped to; it has no definition in the text of the function that holds the jump); the arms of
     * an if chain from the last to the first (the final else first, the first then last), each arm walked the same way; and the
     * body of a local join point (let jpN ... => do) not where it is defined but after everything that follows its definition in
     * the same block, the last defined first."
     */
    /** -Dalt=jpWhole: the other reading of "in the same block" (the whole function's text, not the indented block): a probe, not the reading. */
    static boolean ALT_JP_WHOLE = "jpWhole".equals(System.getProperty("alt"));   // not final since M12-S3a: Flow multi sets it per group, as it sets Reemit4.ALT
    static List<int[]> altDeferred;

    static List<String> calleeOrder(List<String> lines, int from, int to, int d) {   // d: the indentation of this block, in spaces
        List<String> out = new ArrayList<>();
        List<int[]> deferred = new ArrayList<>();   // the bodies of the local join points defined in this block
        boolean top = d == 2;
        if (ALT_JP_WHOLE && top) altDeferred = new ArrayList<>();
        int i = from;
        while (i < to) {
            String line = lines.get(i), content = contentOf(line);
            if (content.startsWith("if ")) {
                List<List<String>> arms = new ArrayList<>();
                while (true) {
                    // the header line of an arm is lines[i] (`if`, `else if` or `else`)
                    int j = i + 1;
                    while (j < to && indentOf(lines.get(j)) > d) j++;
                    arms.add(calleeOrder(lines, i + 1, j, d + 2));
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
                if (j > i + 1) {
                    if (LOCAL_JOIN_DEF.matcher(content).matches()) { if (ALT_JP_WHOLE) altDeferred.add(new int[] {i + 1, j, d + 2}); else deferred.add(new int[] {i + 1, j}); }
                    else out.addAll(calleeOrder(lines, i + 1, j, d + 2));
                }
                i = j;
            }
        }
        if (deferred.size() >= 2) tick("dfs: two or more local join points in one block, the last defined first");
        if (ALT_JP_WHOLE && top) { while (!altDeferred.isEmpty()) { int[] b = altDeferred.remove(altDeferred.size() - 1); out.addAll(calleeOrder(lines, b[0], b[1], b[2])); } }
        for (int x = deferred.size() - 1; x >= 0; x--) { List<String> body = calleeOrder(lines, deferred.get(x)[0], deferred.get(x)[1], d + 2); if (!body.isEmpty() && out.size() > 0) tick("dfs: a local join point's body with names, walked after what follows it"); out.addAll(body); }
        return out;
    }

    /** Whether a function of a cycle and a method share a block: both are in one strongly connected component of the first graph. */
    static boolean sameCycle(Fn f, MethodEmitter me) {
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
            if (Reemit.notModeled(mm, deferred) || base.helper(mm)) continue;   // M6-T1c reviewer step (O1): a marker helper has no entry
            String id = (String) mm.get("id"), f = names.get(id);
            List<String> ts = new ArrayList<>();
            for (Object p : l(mm.get("params"))) ts.add((String) m(p).get("type"));
            sb.append(Reemit.bridgeEntry(id, f, ts, (String) m(mm.get("ret")).get("type"), doc.methods.get(id).unitParam));
        }
        return sb.toString();
    }
}
