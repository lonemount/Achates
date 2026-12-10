import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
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
 * The M4-T4a reviewer's second emitter: the M3-T4a reviewer's {@code Reemit3} (../../M3-T4a/tools/Reemit3.java: "Control flow
 * (M2)" and the names) with "Arrays, narrow types and the checker (M3)" and "Objects, calls and exceptions (M4)" read from the
 * text of docs/naming.md on branch M4-T4a, and nothing else: no code of the product emitter (frontend/emit was not opened), and
 * the builder's hand-written Lean (docs/notes/naming-objects-m4/) was not read while this was written; it is compared with the
 * output afterwards (run.sh, check 4). Partial-fixpoint mode only (what `achates lean` writes).
 *
 * <p>What the emitter takes from the checker and the IR does not hold is an input, {@link Facts}: the type class of each class
 * (docs/ownership.md section 3), the manifest entry of each method (`lean`, `writes`, `returns`) and the resolution of section 9
 * (the binding of each reference local a statement uses, the move or the copy of a store, the roots of the allocations). The
 * driver gives them from a stand-in for the checker (Facts4.java) written from docs/ownership.md.
 *
 * <p>The paragraphs this reading follows, and where each is in the code:
 * <ul>
 *   <li>"The structures (Types)": {@link #types}: a structure for each value or owned class (never by `kind`), in the order of the
 *       depth-first search over the records, a class written when the search leaves it; the fields' types and zeros;
 *   <li>"Names" and "Overloads": {@link #functionName}: a constructor is `new`, the suffix is the descriptors as the class file
 *       writes them, quoted by rule 2;
 *   <li>"Which roots the function keeps": {@link MethodEmitter#keptRoots}; "⟦x⟧": {@link MethodEmitter#at};
 *   <li>"A path is read where it is used", "A write goes to the root", "A move copies the tree", "An allocation makes a root",
 *       "A fresh array that is returned", "An unreachable statement": {@link MethodEmitter#readPath}, {@link MethodEmitter#writeAt},
 *       {@link MethodEmitter#emitSimple};
 *   <li>"Calls": {@link MethodEmitter#emitCall}: the arguments, the three ways a call binds its components, the write-backs that
 *       read their paths again, the unreachable call, the constructor;
 *   <li>"Exceptions": {@link #throwTerm}; "Temporaries": {@link MethodEmitter#allocate} (the pre-pass that numbers them in the
 *       order of the IR's text, each statement's lines in the order they are written);
 *   <li>"For the control flow": a root is a variable (`orderAll`), mentioned and written per statement ({@link MethodEmitter#rootsMentioned},
 *       {@link MethodEmitter#rootsWritten}), so that the liveness, the regions' parameters and components and the join points carry it;
 *   <li>"The bridge for objects (M4)": {@link #bridge}: the format of each structure, `respondF` for a method with a class type.
 * </ul>
 *
 * <p>Since M4-T4b's reviewer step this is the object forms' reading of review/M3-T4a (every golden in full, over the product checker's facts:
 * CheckerFacts there) and of review/M4-T4b (the product on the documents of M4). The goldens and the product showed five places where this
 * reader had misread the text of M3 or of M4, and each is written where it is decided: {@link MethodEmitter#stmtReads} (the liveness of
 * "Roots and snapshots"), the constructor's components in {@link MethodEmitter#rootsMentioned} and {@link #entry}, {@link MethodEmitter#tempOf}
 * (the temporaries in the order the text writes them, a path's index expression rendered where its step is read), the unreachable store's
 * `let _ ←`, and a `const null` stored into a row. No pin of review/M4-T4a moved.
 *
 * <p>M4-T4b round 1: the text now gives a constructor the components of PLAN §6.3 ("Calls", "A constructor", "The result of a method";
 * the builder's answer to the step's F2): its receiver's tree first, then the tree of each parameter in its `writes`, in parameter order.
 * Every `return` reads all these roots, a caller writes each back to its argument, and the entry puts the written declared parameters in
 * `post`. Read in {@link MethodEmitter#rootsMentioned}, {@link MethodEmitter#writtenPositions}, {@link MethodEmitter#returnReads},
 * {@link MethodEmitter#resultComponents}, the two return renderings and {@link #entry}. No pin of review/M4-T4a moved (none of its
 * constructors writes a declared parameter).
 *
 * <p>-Dalt=<reading> takes the other reading of a sentence the verdict names (a probe of the text, not the reading):
 * {@code copyValueFirst} (a copy store reads the value's path before the slot's), {@code dfsStructuresOnly} (the search of Types
 * starts at the value and owned classes only and visits no open record), {@code wbDirect} (a call with one component binds the
 * bare root directly, `let «#A0» ← …`, the form of the builder's Lean for `make`), {@code newAlways} (`assign x (new C)` writes
 * `let «#A<n>» := …` for a root that nothing reaches); round 2: {@code dfsArrayFields} (the search of Types goes through a field of an
 * array of a class to its element class), {@code dropCallUnnumbered} (a `call` statement that drops an array or an object result is
 * no allocation statement and takes no number).
 *
 * <p>M6-T4c reviewer step on F3's text (builder-trusted's `27b2ae271`): docs/naming.md "Closed class trees" read for the closed class
 * trees of M6-T4c: a node (a marked record) that the checker types has its inductive in Types after its variants' structures, the search
 * visiting them from the node ({@link #dfs}, {@link #types}), and no format ({@link #bridge}); "Inline spelling", "Injection", "The test"
 * and "Projection" in {@link MethodEmitter#inject}, {@link MethodEmitter#test} and {@link MethodEmitter#project}, written at an `assign`
 * (a local's value, a narrowing) and wherever a test is an expression (a further pair as an argument). A flow into a local of another
 * class that is no local's value (a field, an element, a call's result, a typed `null`) has no spelling in the text: an exception, never a
 * guess. -Dalt=f3&lt;Form&gt;&lt;Way&gt; writes one form another way (the readings the text rules out, for review/M3-T4a's check 7).
 *
 * <p>M6-T4e reviewer step on F1's text (builder-trusted's `65de28342`): docs/naming.md "Paths through boundary nodes" ("Numbers and
 * binders", "Empty suffix and incompatible suffix", "Nonempty node suffix", "Field and array steps", "Boundary injection arguments",
 * "After a call", "Source lines") in {@link MethodEmitter.SumPath}: `⟦x⟧` of a path with a node on it is the sum-path read, a store
 * through such a path its read, the operation and the reconstruction, a write-back the full read again and the reconstruction from the
 * (projected) written result; a class argument, a returned reference and a stored field value of another class are injected at their
 * declared boundary ({@link MethodEmitter#boundary}). -Dalt=f1&lt;Way&gt; writes one part of a node boundary's block another way.
 *
 * <p>M6-T4e reviewer step after F2's repair (builder-trusted's `1df073a30`): "After a call" as it now stands in {@link MethodEmitter#writeBack}:
 * no read again of a written argument's path; through a node the reconstruction alone, from the scope's next free `view` number; on a
 * node-free path M4's write-back from the last parent with the projected written result as the stored value, without a further pair, and
 * converted back to the path's declared final type with that pair where the local's view differs. -Dalt=f2&lt;Way&gt; writes it another way.
 *
 * <p>The document must be valid; an invalid one gives an exception, not a text.
 */
public final class Reemit4 {
    final Reemit base;

    static final boolean TRACE = System.getProperty("trace") != null;
    static final Map<String, Integer> TICKS = new java.util.TreeMap<>();
    static void tick(String what) { if (TRACE) TICKS.merge(what, 1, Integer::sum); }
    public static String trace() { StringBuilder sb = new StringBuilder(); for (var e : TICKS.entrySet()) sb.append(e.getKey()).append(": ").append(e.getValue()).append('\n'); return sb.toString(); }
    static String ALT = System.getProperty("alt", "");   // not final since M4-T4b's reviewer step: review/M3-T4a's Flow multi sets it per run
    static boolean alt(String name) { return ALT.equals(name); }

    public Reemit4(Path reserved) throws Exception { base = new Reemit(reserved); }

    // ================================================================= what the checker gives (docs/ownership.md sections 3, 8 and 9)

    /** A step of a path: an index step `[e]` with its IR expression, or a field step `.f`. */
    public record Step(boolean field, String name, Object expr) {
        public static Step idx(Object e) { return new Step(false, null, e); }
        public static Step fld(String f) { return new Step(true, f, null); }
    }

    /**
     * A binding of a reference local before a statement: `Null`, or a path (a root `P<k>` or `A<n>` and its steps). M5-T1c reviewer step: or
     * the root S(F) of an array constant (docs/ownership.md section 2), written {@code #S<class>#<name>:<descriptor>} ({@link #staticRoot}; a
     * local's name is `[A-Za-z_][A-Za-z0-9_]*` (2.5), a class or field name holds no `#` (2.2, 2.7), a descriptor no `:`): "the reference path (S(F))" of docs/naming.md, "Reads and ownership", which is no
     * variable of the function ("No function parameter or write-back component is added for a static"); its tree is the global of `Consts`.
     */
    public record Binding(boolean isNull, String root, List<Step> steps, boolean maybe) {
        public Binding(boolean isNull, String root, List<Step> steps) { this(isNull, root, steps, false); }
        public static final Binding NULL = new Binding(true, null, List.of());
        public static Binding path(String root, List<Step> steps) { return new Binding(false, root, List.copyOf(steps)); }
        /** M6-T1e reviewer step: `M(p)`, which docs/ownership.md section 9 gives at a null test or a check.nonnull (E2: "Tests read the
         *  local snapshot as before") and at 5.0's boundary uses. M6-T1c reviewer step (F2): a boundary use (a returned, stored or passed
         *  reference) is docs/naming.md's "A maybe-null path at a boundary (M6, E2)" ({@link MethodEmitter#maybeLine}); any other use of
         *  its path is an IllegalStateException, never a guess ({@link #path(Binding)}). A write-back to it is "A maybe-null argument's
         *  write-back (M6, E2)" ({@link MethodEmitter#maybeWriteBack}; F5, since builder-trusted's text). */
        public static Binding maybe(String root, List<Step> steps) { return new Binding(false, root, List.copyOf(steps), true); }
        boolean bare() { return !isNull && steps.isEmpty(); }
    }
    /** A binding whose path a statement reads for contents (a heap access's base, a write's place): an `M(p)` there is no boundary use. */
    static Binding path(Binding b) {
        if (b != null && b.maybe()) throw new IllegalStateException("an M(p) binding at a use that is no null test and no boundary (docs/ownership.md 5.0 and 9): not in the text");
        return b;
    }
    /** M6-T1c reviewer step (F2): a binding at a boundary use (a returned, stored or passed reference), where an `M(p)` is E2's maybe line. */
    static Binding use(Binding b) { return b; }

    /** The resolution's entry of one statement (none for a statement in the unreachable state). */
    public static final class Entry {
        public final Map<String, Binding> bind = new LinkedHashMap<>();   // each reference local the statement uses
        public String move;              // a store: the root `A<n>` it moves, or "copy", or null (a scalar store)
        public String alloc;             // an allocation statement (newarray, multianewarray, new, a call with a reference result): its root
        public List<Binding> callArgs;   // a call: the binding of each argument that is a reference (null for a scalar argument), in the callee's parameter order
    }

    /** M5-T1c reviewer step: the root S(F) of the field triple (see {@link Binding}). */
    public static String staticRoot(String cls, String name, String desc) { return "#S" + cls + "#" + name + ":" + desc; }
    static boolean isStaticRoot(String root) { return root != null && root.startsWith("#S"); }
    /** The global that S(F) is: `_root_.«#constants».f_…` (docs/naming.md, "Names" of "Extracted constants"). */
    static String staticGlobal(String root) {
        int h = root.indexOf('#', 2), c = root.lastIndexOf(':');
        return "_root_." + Reemit.constantName(root.substring(2, h), root.substring(h + 1, c), root.substring(c + 1));
    }

    /** What the emitter reads from the checker. */
    public interface Facts {
        /** "value", "owned" or "open" for a class record of the document (docs/ownership.md section 3); never read by `kind` here. */
        String typeClass(String cls);
        /** The manifest entry of a lifted method: `status`, `lean`, `writes` (parameter names), `returns` ({"kind"}), `reasons`. */
        Map<String, Object> manifest(String id);
        /** The resolution of an accepted method: statement node -> entry; a statement with no entry is in the unreachable state. */
        Map<Object, Entry> resolution(String id);
        /**
         * M6-T1c reviewer step (O1): the checker's callable information of a method in S* (docs/ownership.md section 9: its function name and
         * `writes`, for a marker helper "derived ... with the marker absent", never a member of its rejected entry): {"lean", "writes"}; null for
         * a method outside S*. A stand-in that does not give it (Facts4) answers {@link #callableIds} with null and has no marker method.
         */
        default Map<String, Object> callable(String id) { return null; }
        /** The ids the checker gives callable information for (S*), or null when this facts object does not say. */
        default Set<String> callableIds() { return null; }
    }

    // ================================================================= helpers over the JSON maps

    @SuppressWarnings("unchecked") static Map<String, Object> m(Object o) { return (Map<String, Object>) o; }
    @SuppressWarnings("unchecked") static List<Object> l(Object o) { return (List<Object>) o; }
    static String k(Object s) { return (String) m(s).get("k"); }
    static List<Object> arr(Object s, String key) { Object v = m(s).get(key); return v == null ? List.of() : l(v); }
    static int num(Object s, String key) { return ((Number) m(s).get(key)).intValue(); }
    static boolean isCall(Object e) { return e != null && k(e).equals("call"); }
    static boolean isRefType(String t) { return t.startsWith("[") || t.startsWith("L"); }
    static boolean isClassType(String t) { return t.startsWith("L"); }
    static boolean isNarrow(String t) { return t.equals("Z") || t.equals("B") || t.equals("S") || t.equals("C"); }
    /** `Lp/A;` -> `p.A`. */
    static String className(String t) { return t.substring(1, t.length() - 1).replace('/', '.'); }
    static boolean isLoadOf(Object e, String kind) { return e != null && k(e).equals("load") && k(m(e).get("place")).equals(kind); }
    static String placeLocal(Object place) { return (String) m(place).get("name"); }
    static boolean isCtor(String id) { return id.contains("#<init>("); }

    /** The names the loads of an expression, condition or call read (the locals; the array of an `alen` too). */
    static void reads(Object e, Set<String> out) {
        if (e == null) return;
        Map<String, Object> x = m(e);
        switch (k(e)) {
            case "const", "new" -> { }
            case "load" -> {
                Object p = x.get("place");
                switch (k(p)) {
                    case "local" -> out.add(placeLocal(p));
                    case "elem" -> { out.add(placeLocal(m(p).get("array"))); reads(m(p).get("index"), out); }
                    case "field" -> out.add(placeLocal(m(p).get("base")));
                    case "static" -> { }   // M5-T1c reviewer step: a global of Consts, no local
                    default -> throw new IllegalStateException("place " + k(p));
                }
            }
            case "unop", "conv" -> reads(x.get("arg"), out);
            case "binop", "cmp" -> { reads(x.get("left"), out); reads(x.get("right"), out); }
            case "nullcmp" -> reads(x.get("arg"), out);
            case "alen" -> out.add(placeLocal(x.get("array")));
            case "newarray" -> reads(x.get("length"), out);
            case "multianewarray" -> { for (Object n : arr(e, "lengths")) reads(n, out); }
            case "call" -> { for (Object a : arr(e, "args")) reads(a, out); }
            case "test" -> reads(x.get("arg"), out);   // M6-T4b reviewer step: docs/naming.md "The test" evaluates its operand once and reads nothing else (3.2.4)
            default -> throw new IllegalStateException("expression " + k(e));
        }
    }

    // ================================================================= the names (docs/naming.md, "Names", "Overloads")

    /** The components of a class name by the rules of "Names", joined. */
    String leanClass(String cls) {
        StringBuilder sb = new StringBuilder();
        for (String c : cls.split("\\.")) { if (sb.length() > 0) sb.append('.'); sb.append(base.component(c, false)); }
        return sb.toString();
    }
    String structName(String cls) { return leanClass(cls) + ".«#T»"; }
    String zeroName(String cls) { return leanClass(cls) + ".«#zero»"; }
    String fmtName(String cls) { return leanClass(cls) + ".«#fmt»"; }
    /** A field `f` is `«#<n>»`, `<n>` the name after rule 1 in the characters that rule 3 allows. */
    String fieldName(String f) {
        String s = Reemit.fourWords(f);
        base.component(s.replace("#", "x"), false);   // rule 3's characters (the `#` is ours)
        return "«#" + s + "»";
    }

    /** "The function of a method is its class name and its method name ... The name of a constructor, `<init>`, is written `new`"; the suffix of "Overloads". */
    String functionName(String id, boolean overloaded) {
        String cls = id.substring(0, id.indexOf('#'));
        String rest = id.substring(id.indexOf('#') + 1);
        String name = rest.substring(0, rest.indexOf('('));
        String desc = rest.substring(rest.indexOf('('));
        if (name.equals("<init>")) name = "new";
        String last = name;
        if (overloaded) last = name + "_" + desc.substring(1, desc.indexOf(')')) + "_" + desc.substring(desc.indexOf(')') + 1);
        return leanClass(cls) + "." + base.component(last, true);
    }
    /** The class and the name a method is counted under for "Overloads" (`<init>` as `new`). */
    static String classAndName(String id) { String s = id.substring(0, id.indexOf('(')); return s.endsWith("#<init>") ? s.substring(0, s.length() - 6) + "new" : s; }

    /** The Lean type of an IR type at the boundary: M3's, and a class type `L<c>;` as `Option` of the structure of `c`. */
    String leanType(String t) {
        if (isClassType(t)) return "_root_.Option _root_." + structName(className(t));
        return Reemit.leanType(t);
    }
    /** A type as a component of a product or an argument: parenthesized when it holds a space. */
    static String paren(String ty) { return ty.contains(" ") ? "(" + ty + ")" : ty; }

    static final Map<String, String> PREDEFINED = Map.ofEntries(
        Map.entry("java.lang.Throwable", "throwable"), Map.entry("java.lang.Exception", "exception"), Map.entry("java.lang.RuntimeException", "runtimeException"),
        Map.entry("java.lang.NullPointerException", "nullPointerException"), Map.entry("java.lang.ArithmeticException", "arithmeticException"),
        Map.entry("java.lang.IndexOutOfBoundsException", "indexOutOfBoundsException"), Map.entry("java.lang.ArrayIndexOutOfBoundsException", "arrayIndexOutOfBoundsException"),
        Map.entry("java.lang.NegativeArraySizeException", "negativeArraySizeException"), Map.entry("java.lang.ArrayStoreException", "arrayStoreException"),
        Map.entry("java.lang.IllegalArgumentException", "illegalArgumentException"), Map.entry("java.lang.IllegalStateException", "illegalStateException"),
        Map.entry("java.lang.UnsupportedOperationException", "unsupportedOperationException"));

    /** "Exceptions": the value of a class, a closed term; `arg`: as an argument (an application in parentheses). */
    String throwTerm(String cls, Map<String, Map<String, Object>> records, boolean arg) {
        String c = PREDEFINED.get(cls);
        if (c != null) return "_root_.JExn." + c;
        Map<String, Object> rec = records.get(cls);
        if (rec == null) throw new IllegalStateException("throw of a class with no record and not predefined: " + cls);
        tick("throw: an application class, JExn.sub of its superclass's term");
        String app = "_root_.JExn.sub \"" + Reemit.fourWordsInText(cls) + "\" " + throwTerm((String) rec.get("super"), records, true);
        return arg ? "(" + app + ")" : app;
    }

    // ================================================================= the model (Reemit3's, with the roots as variables)

    record Exit(String kind, int label) {
        static final Exit NORMAL = new Exit("normal", -1), RETURN = new Exit("return", -1);
        static Exit brk(int b) { return new Exit("break", b); }
        static Exit cont(int l) { return new Exit("continue", l); }
    }

    static final class Region {
        final String kind; final int id; final Object stmt; final List<Object> body;
        final List<Exit> exits = new ArrayList<>();
        boolean repeats;
        final List<String> params = new ArrayList<>(), components = new ArrayList<>();
        boolean hasRet, hasTag;
        Fn fn;
        Region(String kind, int id, Object stmt, List<Object> body) { this.kind = kind; this.id = id; this.stmt = stmt; this.body = body; }
        boolean isMethod() { return kind.equals("method"); }
    }

    static final class Fn {
        final MethodEmitter me; final Region region; final String name, comment; final boolean join;
        final List<String> params = new ArrayList<>();
        String signature, body;
        int index;
        final List<Fn> callees = new ArrayList<>();
        int block = -1;
        Fn(MethodEmitter me, Region region, String name, String comment, boolean join) { this.me = me; this.region = region; this.name = name; this.comment = comment; this.join = join; }
    }

    static final class Join {
        final Object stmt; final Region region; final Join parent;
        final List<Join> children = new ArrayList<>();
        final Set<Fn> names = new LinkedHashSet<>();
        final Set<Join> jumps = new LinkedHashSet<>();
        boolean function; int number; Boolean leads;
        Join(Object stmt, Region region, Join parent) { this.stmt = stmt; this.region = region; this.parent = parent; }
    }

    interface Cont { }
    record Inline(List<Object> list, int from, Cont next) implements Cont { }
    record JumpJp(Jp jp) implements Cont { }
    record Repeat(Region loop) implements Cont { }
    record MethodEnd() implements Cont { }
    record Jp(String name, boolean local, List<String> params, Fn fn, Join join) { }

    static final class Out {
        final StringBuilder sb = new StringBuilder();
        int indent;
        void line(String s) { sb.append("  ".repeat(indent)).append(s).append('\n'); }
    }
    static String contentOf(String line) { return line.substring(indentOf(line)); }

    final class Doc {
        final Map<String, MethodEmitter> methods = new LinkedHashMap<>();
        /** The ids of every record of the document: a call target with a record is that record, never a JDK model (ir-spec 7.2; M5-T2c reviewer step). */
        final Set<String> recorded = new HashSet<>();
        /** ir-spec 7.2 and naming.md "JDK models (M5)": a target with no record that is an admitted row is a call of its sealed model. */
        boolean jdk(String target) { return !recorded.contains(target) && Reemit.JDK_ROWS.containsKey(target); }
        final List<Fn> list = new ArrayList<>();
        final Map<Integer, List<Fn>> blocks = new LinkedHashMap<>();
        final Map<Integer, Boolean> blockIsCycle = new HashMap<>();
        final Map<String, Fn> byName = new HashMap<>();
        final Map<String, Map<String, Object>> records = new LinkedHashMap<>();   // class records by name, document order
        Facts facts;
    }

    // ================================================================= one method

    final class MethodEmitter {
        final Doc doc;
        final Map<String, Object> method;
        final String id, retType, compiler;
        final boolean ctor;
        String fname;
        Map<String, String> spelling;
        final Map<String, String> types = new LinkedHashMap<>();           // IR name (a root too) -> IR type
        final List<String> order = new ArrayList<>();                      // params then locals
        final List<String> orderAll = new ArrayList<>();                   // params, locals, then the kept roots (parameters' first)
        final List<String> roots = new ArrayList<>();                      // the kept roots, `P<k>` then `A<n>`
        final List<String> writes = new ArrayList<>();                     // the manifest's `writes` (parameter names)
        final Map<Integer, Region> loops = new HashMap<>(), outlines = new HashMap<>();
        final Map<Integer, Object> outlineBodies = new HashMap<>();
        final Region methodRegion;
        final Map<Object, Region> regionOf = new IdentityHashMap<>();
        final Map<Object, Region> enclosing = new IdentityHashMap<>();
        final Map<Object, Set<String>> liveBefore = new IdentityHashMap<>(), liveAfter = new IdentityHashMap<>();
        final Map<Integer, Set<String>> liveAtLabelEnd = new HashMap<>(), liveAtLoopHead = new HashMap<>();
        final Map<Object, Set<String>> assignedIn = new IdentityHashMap<>(), mentionedIn = new IdentityHashMap<>();
        final Map<Object, Integer> placesOf = new IdentityHashMap<>();
        final Set<Region> cycle = new HashSet<>();
        final Map<String, Integer> counters = new HashMap<>();
        final Set<String> taken = new HashSet<>();
        final Map<Object, String> nameOf = new IdentityHashMap<>(), retNameOf = new IdentityHashMap<>(), tagNameOf = new IdentityHashMap<>();
        /** The temporaries of a statement's own lines (path reads, operations, the way up, the call's binders), in the order its text writes them. */
        final Map<Object, List<String>> tempsOf = new IdentityHashMap<>();
        final Map<Object, Integer> tempPos = new IdentityHashMap<>();
        boolean unitParam;
        final Map<Object, Join> joinOf = new IdentityHashMap<>();
        final Map<Region, List<Join>> topJoins = new HashMap<>();
        boolean planning;
        int joinCounter = 0;
        Map<Object, Entry> res;                                             // the resolution (docs/ownership.md section 9)
        Map<String, Object> manifest;
        /** M6-T1c reviewer step (O1): a marker method in S* (its entry rejected): its `writes` are the checker's callable information's. */
        boolean helper;

        MethodEmitter(Doc doc, Map<String, Object> method) {
            this.doc = doc;
            this.method = method;
            this.id = (String) method.get("id");
            this.ctor = isCtor(id);
            this.compiler = (String) method.get("compiler");
            this.retType = (String) m(method.get("ret")).get("type");
            for (Object p : l(method.get("params"))) { String n = (String) m(p).get("name"); order.add(n); types.put(n, (String) m(p).get("type")); }
            for (Object p : l(method.get("locals"))) { String n = (String) m(p).get("name"); order.add(n); types.put(n, (String) m(p).get("type")); }
            methodRegion = new Region("method", -1, null, l(method.get("body")));
            for (Object o : arr(method, "outlines")) outlineBodies.put(num(o, "id"), o);
            collect(methodRegion.body, methodRegion);
            unitParam = l(method.get("params")).isEmpty() && hasLoopCallOrOutline(methodRegion.body);
        }

        List<Object> params() { return l(method.get("params")); }
        String paramName(int k) { return (String) m(params().get(k)).get("name"); }
        int paramIndex(String name) { for (int i = 0; i < params().size(); i++) if (paramName(i).equals(name)) return i; return -1; }

        // ----------------------------------------------------------- the facts of the checker, and the roots ("Which roots the function keeps")

        /** M6-T1e reviewer step: the method's resolution has an M(p) at some use. */
        boolean maybeUses;
        void facts() {
            res = doc.facts.resolution(id);
            manifest = doc.facts.manifest(id);
            for (Object w : l((helper ? doc.facts.callable(id) : manifest).get("writes"))) writes.add((String) w);
            Set<String> kept = new LinkedHashSet<>();
            keptRoots(methodRegion.body, kept);
            for (String w : writes) kept.add("P" + paramIndex(w));
            if (ctor) kept.add("P0");
            List<String> ps = new ArrayList<>(), as = new ArrayList<>();
            for (String r : kept) {
                if (isStaticRoot(r)) { tick("roots: S(F) reached, kept by no variable"); continue; }   // M5-T1c reviewer step: "No function parameter or write-back component is added for a static"
                (r.startsWith("P") ? ps : as).add(r);
            }
            ps.sort((a, b) -> Integer.compare(Integer.parseInt(a.substring(1)), Integer.parseInt(b.substring(1))));
            as.sort((a, b) -> Integer.compare(Integer.parseInt(a.substring(1)), Integer.parseInt(b.substring(1))));
            roots.addAll(ps); roots.addAll(as);
            // M6-T1e reviewer step: a method with an M(p) at some use (docs/ownership.md section 9, "M6 resolution and emission")
            // (M6-T1c reviewer step, F5: "at any use in the method or its outlines": every entry, an outline's statements included;
            // -Dalt=e3BodyOnly, the method's own body only, is a reading the text excludes, for review/M3-T4a's power check)
            Set<Object> inOutlines = Collections.newSetFromMap(new IdentityHashMap<>());
            if (alt("e3BodyOnly")) for (Object o : outlineBodies.values()) nodesUnder(o, inOutlines);
            for (var en : res.entrySet()) {
                if (inOutlines.contains(en.getKey())) continue;
                Entry e = en.getValue();
                for (Binding b : e.bind.values()) if (b != null && b.maybe()) maybeUses = true;
                if (e.callArgs != null) for (Binding b : e.callArgs) if (b != null && b.maybe()) maybeUses = true;
            }
            for (String r : roots) {
                String t = rootType(r);
                if (t == null) throw new IllegalStateException(id + ": the type of the root " + r + " is unknown");
                types.put(r, t);
            }
            orderAll.addAll(order); orderAll.addAll(roots);
        }

        /** Every JSON node under x (x included), by identity. */
        static void nodesUnder(Object x, Set<Object> out) {
            if (x instanceof Map<?, ?> mm) { out.add(x); for (Object v : mm.values()) nodesUnder(v, out); }
            else if (x instanceof List<?> ll) for (Object v : ll) nodesUnder(v, out);
        }

        /** The IR type of the tree at a root: a parameter's, or the type of the allocation statement's target local. */
        final Map<String, String> allocTypes = new HashMap<>();
        String rootType(String r) {
            if (r.startsWith("P")) return types.get(paramName(Integer.parseInt(r.substring(1))));
            return allocTypes.get(r);
        }

        /**
         * "In M4 the statements that reach contents are: a heap read or a store of an element or a field, at the root of the path of
         * its array or object local; a store that moves or copies a tree, at the root of the stored local's path too; a call, at the
         * root of the path of each of its reference arguments (the receiver included); and a return of a reference local, at the root
         * of its path."
         */
        void keptRoots(List<Object> list, Set<String> kept) {
            for (Object s : list) {
                Entry e = res.get(s);
                Map<String, Object> x = m(s);
                switch (k(s)) {
                    case "assign" -> {
                        Object v = x.get("value");
                        if (e != null && e.alloc != null) allocTypes.put(e.alloc, types.get((String) x.get("local")));
                        if (e == null) continue;
                        if (isLoadOf(v, "elem")) rootOf(e, placeLocal(m(m(v).get("place")).get("array")), kept);
                        else if (isLoadOf(v, "field")) rootOf(e, placeLocal(m(m(v).get("place")).get("base")), kept);
                        else if (isCall(v)) callRoots(e, kept);
                    }
                    case "store" -> {
                        if (e == null) continue;
                        Object p = x.get("place");
                        rootOf(e, placeLocal(k(p).equals("elem") ? m(p).get("array") : m(p).get("base")), kept);
                        if (e.move != null) rootOfUse(e, placeLocal(m(x.get("value")).get("place")), kept);
                    }
                    case "call" -> { if (e != null) callRoots(e, kept); }
                    case "return" -> { if (e != null && x.get("value") != null && isLoadOf(x.get("value"), "local")) rootOfUse(e, placeLocal(m(x.get("value")).get("place")), kept); }
                    case "if" -> { keptRoots(arr(s, "then"), kept); keptRoots(arr(s, "else"), kept); }
                    case "switch" -> { for (Object c : arr(s, "cases")) keptRoots(arr(c, "body"), kept); keptRoots(arr(s, "default"), kept); }
                    case "block", "loop" -> keptRoots(arr(s, "body"), kept);
                    case "outlined" -> keptRoots(regionOf.get(s).body, kept);
                    default -> { }
                }
            }
        }
        void rootOf(Entry e, String local, Set<String> kept) { Binding b = path(e.bind.get(local)); if (b != null && !b.isNull) kept.add(b.root); }
        /** M6-T1c reviewer step (F2): the root of a boundary use; an `M(p)`'s present arm reads it. */
        void rootOfUse(Entry e, String local, Set<String> kept) { Binding b = use(e.bind.get(local)); if (b != null && !b.isNull) kept.add(b.root); }
        void callRoots(Entry e, Set<String> kept) { for (Binding b : e.callArgs) if (use(b) != null && !b.isNull) kept.add(b.root); }

        /** The roots whose variables occur in the text written for the statement ("For the control flow"), and those it binds again. */
        Set<String> rootsMentioned(Object s) {
            Set<String> out = new LinkedHashSet<>();
            Entry e = res.get(s);
            Map<String, Object> x = m(s);
            switch (k(s)) {
                case "assign" -> {
                    if (e == null) return out;
                    Object v = x.get("value");
                    if (isLoadOf(v, "elem")) rootOf(e, placeLocal(m(m(v).get("place")).get("array")), out);
                    else if (isLoadOf(v, "field")) rootOf(e, placeLocal(m(m(v).get("place")).get("base")), out);
                    else if (isCall(v)) { callRoots(e, out); }
                }
                case "store" -> {
                    if (e == null) return out;
                    Object p = x.get("place");
                    rootOf(e, placeLocal(k(p).equals("elem") ? m(p).get("array") : m(p).get("base")), out);
                    if (e.move != null) rootOfUse(e, placeLocal(m(x.get("value")).get("place")), out);
                }
                case "call" -> { if (e != null) callRoots(e, out); }
                case "return" -> {
                    if (e != null && x.get("value") != null && isLoadOf(x.get("value"), "local")) rootOfUse(e, placeLocal(m(x.get("value")).get("place")), out);
                    if (ctor) out.add("P0");   // M4-T4b round 1: a constructor's receiver first, then its written declared parameters ("A constructor")
                    for (String w : writes) out.add("P" + paramIndex(w));
                }
                default -> { }
            }
            out.retainAll(roots);
            return out;
        }
        Set<String> rootsWritten(Object s) {
            Set<String> out = new LinkedHashSet<>();
            Entry e = res.get(s);
            if (e == null) return out;
            Map<String, Object> x = m(s);
            switch (k(s)) {
                case "assign" -> {
                    Object v = x.get("value");
                    if (isCall(v)) { callWrites(e, v, out); if (e.alloc != null && roots.contains(e.alloc)) out.add(e.alloc); }
                    else if (e.alloc != null && (roots.contains(e.alloc) || (alt("newAlways") && k(v).equals("new")))) out.add(e.alloc);
                }
                case "store" -> { Object p = x.get("place"); rootOf(e, placeLocal(k(p).equals("elem") ? m(p).get("array") : m(p).get("base")), out); }
                case "call" -> callWrites(e, s, out);
                default -> { }
            }
            out.retainAll(roots);
            return out;
        }
        void callWrites(Entry e, Object call, Set<String> out) {
            String target = (String) m(call).get("target");
            MethodEmitter callee = doc.methods.get(target);
            List<Integer> written = callee != null ? callee.writtenPositions() : doc.jdk(target) ? jdkWritten(target) : null;
            if (written == null) return;
            for (int i : written) { Binding b = writeBackTo(e.callArgs.get(i)); if (b != null && !b.isNull) out.add(b.root); }
        }
        /**
         * M6-T1c reviewer step (F5): docs/ownership.md 9, E2: "Write-back to an M(p) call argument ... happens only in the present case". Since
         * builder-trusted's F5 text, docs/naming.md writes it ("Calls", "A maybe-null argument's write-back (M6, E2)": {@link #maybeWriteBack});
         * the conditional binds the root in both arms, so the statement writes it as for any other argument. Until then this threw.
         */
        static Binding writeBackTo(Binding b) { return b; }
        /** ownership.md 5.2 and naming.md "Calls and imports" (M5-T2c reviewer step): the one written argument of a JDK model, handed back as its result. */
        static List<Integer> jdkWritten(String target) {
            if (target.startsWith("java.util.Arrays#fill(")) return List.of(0);
            if (target.startsWith("java.lang.System#arraycopy(")) return List.of(2);
            return List.of();
        }
        /** The positions of the parameters a callee hands back: for a constructor its receiver first, then its `writes` in parameter order. */
        List<Integer> writtenPositions() {
            List<Integer> out = new ArrayList<>();
            if (ctor) out.add(0);
            for (String w : writes) out.add(paramIndex(w));
            return out;
        }

        // ----------------------------------------------------------- the regions (Reemit3)

        void collect(List<Object> list, Region current) {
            for (Object s : list) {
                enclosing.put(s, current);
                switch (k(s)) {
                    case "if" -> { collect(arr(s, "then"), current); collect(arr(s, "else"), current); }
                    case "switch" -> { for (Object c : arr(s, "cases")) collect(arr(c, "body"), current); collect(arr(s, "default"), current); }
                    case "block" -> collect(arr(s, "body"), current);
                    case "loop" -> { Region r = new Region("loop", num(s, "id"), s, arr(s, "body")); loops.put(r.id, r); regionOf.put(s, r); collect(r.body, r); }
                    case "outlined" -> {
                        int oid = num(s, "outline");
                        Object o = outlineBodies.get(oid);
                        if (o == null) throw new IllegalStateException("no outline " + oid);
                        Region r = new Region("outline", oid, s, arr(o, "body"));
                        outlines.put(oid, r); regionOf.put(s, r); collect(r.body, r);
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

        /** 3.3: can the statement complete normally; a `throw` cannot (M4). */
        boolean completes(Object s) {
            return switch (k(s)) {
                case "break", "continue", "return", "throw" -> false;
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

        /** The variables assigned in the text of a statement (nested regions included): the locals, and the roots the text binds again. */
        Set<String> assigned(Object s) {
            Set<String> c = assignedIn.get(s);
            if (c != null) return c;
            Set<String> out = new LinkedHashSet<>();
            switch (k(s)) {
                case "assign" -> { out.add((String) m(s).get("local")); out.addAll(rootsWritten(s)); }
                case "store", "call" -> out.addAll(rootsWritten(s));
                case "if" -> { for (Object x : arr(s, "then")) out.addAll(assigned(x)); for (Object x : arr(s, "else")) out.addAll(assigned(x)); }
                case "switch" -> { for (Object cs : arr(s, "cases")) for (Object x : arr(cs, "body")) out.addAll(assigned(x)); for (Object x : arr(s, "default")) out.addAll(assigned(x)); }
                case "block", "loop" -> { for (Object x : arr(s, "body")) out.addAll(assigned(x)); }
                case "outlined" -> { for (Object x : regionOf.get(s).body) out.addAll(assigned(x)); }
                default -> { }
            }
            assignedIn.put(s, out);
            return out;
        }
        Set<String> assigned(List<Object> list) { Set<String> out = new LinkedHashSet<>(); for (Object x : list) out.addAll(assigned(x)); return out; }

        /**
         * The locals a statement's text reads (M4-T4b reviewer step, "Roots and snapshots": "the snapshot is read only for what no write
         * changes ... That is `check.nonnull`, `check.index`, `alen`, `nullcmp` and the copy. The contents are read and written through the
         * root, along the path of the statement's resolution"; "A path is read where it is used ... So the locals that a used path reads are
         * live up to that use"). A heap access, a reference argument, a stored or returned reference with a usable path reads the root (see
         * rootsMentioned) and the locals of the path's index expressions, not the local; with no entry (the unreachable state) or a `Null`
         * binding the statement is written over the local itself, which it reads. Until this step the reader took the IR's own reads (the
         * base local of every heap access, no index local of a path): the goldens of review/M3-T1a's Multi and spec/ArrNested (the outer
         * loop's index read by a row's path) and random documents of the M4-T3a prototype (a base local read only through its path) say
         * otherwise.
         */
        void stmtReads(Object s, Set<String> out) {
            Entry e = res.get(s);
            Map<String, Object> x = m(s);
            if (e == null) {
                switch (k(s)) {
                    case "assign" -> reads(x.get("value"), out);
                    case "store" -> { reads(wrap(x.get("place")), out); reads(x.get("value"), out); }
                    case "call" -> reads(s, out);
                    case "return" -> { if (x.get("value") != null) reads(x.get("value"), out); }
                    default -> throw new IllegalStateException(k(s));
                }
                return;
            }
            switch (k(s)) {
                case "assign" -> {
                    Object v = x.get("value");
                    if (isLoadOf(v, "elem")) { pathReads(e, placeLocal(m(m(v).get("place")).get("array")), out); reads(m(m(v).get("place")).get("index"), out); }
                    else if (isLoadOf(v, "field")) pathReads(e, placeLocal(m(m(v).get("place")).get("base")), out);
                    else if (isCall(v)) callReads(e, v, out);
                    else reads(v, out);
                }
                case "store" -> {
                    Object p = x.get("place"), v = x.get("value");
                    boolean elem = k(p).equals("elem");
                    pathReads(e, placeLocal(elem ? m(p).get("array") : m(p).get("base")), out);
                    if (elem) reads(m(p).get("index"), out);
                    if (isLoadOf(v, "local") && isRefType(types.get(placeLocal(m(v).get("place"))))) {
                        String t = placeLocal(m(v).get("place"));
                        Binding vb = e.bind.get(t);
                        if (vb != null && vb.maybe()) maybeReads(vb, t, out);   // M6-T1c reviewer step (F2): a copy or a move of M(p) tests the local's snapshot
                        else if ("copy".equals(e.move)) pathReads(e, t, out);
                    }
                    else reads(v, out);
                }
                case "call" -> callReads(e, s, out);
                case "return" -> {
                    Object v = x.get("value");
                    if (v == null) return;
                    if (isLoadOf(v, "local") && isRefType(types.get(placeLocal(m(v).get("place"))))) {
                        String t = placeLocal(m(v).get("place"));
                        Binding vb = e.bind.get(t);
                        if (vb != null && vb.maybe()) maybeReads(vb, t, out); else pathReads(e, t, out);
                    }
                    else reads(v, out);
                }
                default -> throw new IllegalStateException(k(s));
            }
        }
        void pathReads(Entry e, String local, Set<String> out) {
            Binding b = path(e.bind.get(local));
            if (b == null || b.isNull) { out.add(local); return; }
            for (Step st : b.steps) if (!st.field) reads(st.expr, out);
        }
        void callReads(Entry e, Object call, Set<String> out) {
            List<Object> args = arr(call, "args");
            for (int i = 0; i < args.size(); i++) {
                Binding b = use(e.callArgs.get(i));
                if (b != null && b.maybe()) maybeReads(b, placeLocal(m(args.get(i)).get("place")), out);
                else if (b == null || b.isNull) reads(args.get(i), out);
                else for (Step st : b.steps) if (!st.field) reads(st.expr, out);
            }
        }
        /** M6-T1c reviewer step (F2): the maybe line reads the local's snapshot (the test) and, in its present arm, the path's index expressions. */
        void maybeReads(Binding b, String local, Set<String> out) {
            out.add(local);
            for (Step st : b.steps) if (!st.field) reads(st.expr, out);
        }

        /** The variables read or written in the text of a statement, the roots included. */
        Set<String> mentioned(Object s) {
            Set<String> c = mentionedIn.get(s);
            if (c != null) return c;
            Set<String> out = new LinkedHashSet<>();
            switch (k(s)) {
                case "assign" -> { out.add((String) m(s).get("local")); stmtReads(s, out); out.addAll(rootsMentioned(s)); out.addAll(rootsWritten(s)); }
                case "store" -> { stmtReads(s, out); out.addAll(rootsMentioned(s)); out.addAll(rootsWritten(s)); }
                case "check.divisor" -> reads(m(s).get("divisor"), out);
                case "check.nonnull" -> out.add(placeLocal(m(s).get("place")));
                case "check.index" -> { out.add(placeLocal(m(s).get("array"))); reads(m(s).get("index"), out); }
                case "check.newsize" -> reads(m(s).get("length"), out);
                case "return" -> { stmtReads(s, out); out.addAll(rootsMentioned(s)); }
                case "call" -> { stmtReads(s, out); out.addAll(rootsMentioned(s)); out.addAll(rootsWritten(s)); }
                case "throw" -> { }
                case "if" -> { reads(m(s).get("cond"), out); for (Object x : arr(s, "then")) out.addAll(mentioned(x)); for (Object x : arr(s, "else")) out.addAll(mentioned(x)); }
                case "switch" -> { reads(m(s).get("selector"), out); for (Object cs : arr(s, "cases")) for (Object x : arr(cs, "body")) out.addAll(mentioned(x)); for (Object x : arr(s, "default")) out.addAll(mentioned(x)); }
                case "block", "loop" -> { for (Object x : arr(s, "body")) out.addAll(mentioned(x)); }
                case "outlined" -> { for (Object x : regionOf.get(s).body) out.addAll(mentioned(x)); }
                default -> { }
            }
            mentionedIn.put(s, out);
            return out;
        }
        /** A place as a `load` of it, for {@link #reads}. */
        static Map<String, Object> wrap(Object place) { Map<String, Object> w = new HashMap<>(); w.put("k", "load"); w.put("place", place); return w; }

        void exits(Region r) {
            List<Exit> outside = new ArrayList<>();
            boolean[] flags = {false, false};
            Set<Integer> inside = new HashSet<>();
            if (r.kind.equals("loop")) inside.add(r.id);
            walkExits(r.body, inside, outside, flags, r);
            boolean normal = r.kind.equals("loop") ? hasBreakOf(r.id, r.body) : completes(r.body);
            if (normal) r.exits.add(Exit.NORMAL);
            r.exits.addAll(outside);
            if (flags[0]) r.exits.add(Exit.RETURN);
            r.hasRet = flags[0];
            if (r.exits.isEmpty()) { r.exits.add(Exit.RETURN); r.hasRet = true; tick("region: no exit at all (a throw on every path), given the return as its one exit"); }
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
                    case "throw" -> tick("region: a throw adds no exit");
                    case "if" -> { walkExits(arr(s, "then"), inside, outside, flags, r); walkExits(arr(s, "else"), inside, outside, flags, r); }
                    case "switch" -> { for (Object c : arr(s, "cases")) walkExits(arr(c, "body"), inside, outside, flags, r); walkExits(arr(s, "default"), inside, outside, flags, r); }
                    case "block", "loop" -> { Set<Integer> in2 = new HashSet<>(inside); in2.add(num(s, "id")); walkExits(arr(s, "body"), in2, outside, flags, r); }
                    case "outlined" -> walkExits(regionOf.get(s).body, inside, outside, flags, r);
                    default -> { }
                }
            }
        }

        // ----------------------------------------------------------- liveness, over the whole method, the roots as variables

        /** M6-T1e reviewer step (-Dalt=e3Live): the variable is live before the first statement of the method's body. */
        boolean liveAtEntry(String v) {
            List<Object> b = methodRegion.body;
            Set<String> l = b.isEmpty() ? null : liveBefore.get(b.get(0));
            return l != null && l.contains(v);
        }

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
                case "assign" -> { r.addAll(out); r.remove((String) x.get("local")); r.removeAll(rootsWritten(s)); stmtReads(s, r); r.addAll(rootsMentioned(s)); }
                case "store" -> { r.addAll(out); r.removeAll(rootsWritten(s)); stmtReads(s, r); r.addAll(rootsMentioned(s)); }
                case "check.divisor" -> { r.addAll(out); reads(x.get("divisor"), r); }
                case "check.nonnull" -> { r.addAll(out); r.add(placeLocal(x.get("place"))); }
                case "check.index" -> { r.addAll(out); r.add(placeLocal(x.get("array"))); reads(x.get("index"), r); }
                case "check.newsize" -> { r.addAll(out); reads(x.get("length"), r); }
                case "call" -> { r.addAll(out); r.removeAll(rootsWritten(s)); stmtReads(s, r); r.addAll(rootsMentioned(s)); }
                case "return" -> { stmtReads(s, r); r.addAll(rootsMentioned(s)); }
                case "throw" -> { }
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

        /** The live set at the point an exit of a region jumps to; the return reads the roots of the written parameters ("every return reads those roots, so they are live to every return"). */
        Set<String> liveAtExitTarget(Region r, Exit e) {
            return switch (e.kind()) {
                case "normal" -> liveAfter.get(r.stmt);
                case "break" -> liveAtLabelEnd.get(e.label());
                case "continue" -> liveAtLoopHead.get(e.label());
                default -> returnReads();
            };
        }
        Set<String> returnReads() {
            Set<String> out = new HashSet<>();
            if (ctor) out.add("P0");
            for (String w : writes) out.add("P" + paramIndex(w));
            out.retainAll(roots);
            return out;
        }

        // ----------------------------------------------------------- the places of a statement ("Continuations and join points")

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

        /** "none when it ends in a break, continue, return or throw; one when it is empty or ends in a step; ... the places of that statement". */
        int places(List<Object> list) {
            if (list.isEmpty()) return 1;
            Object last = list.get(list.size() - 1);
            return switch (k(last)) {
                case "break", "continue", "return", "throw" -> 0;
                case "if", "switch", "block", "loop", "outlined" -> places(last);
                default -> 1;
            };
        }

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
                for (String v : orderAll) if (before.contains(v) && ment.contains(v)) r.params.add(v);
                Set<String> written = assigned(r.stmt), readAfter = new HashSet<>();
                for (Exit e : r.exits) readAfter.addAll(liveAtExitTarget(r, e));
                for (String v : orderAll) if (written.contains(v) && readAfter.contains(v)) r.components.add(v);
                for (String v : r.params) if (v.startsWith("P") || v.startsWith("A")) if (roots.contains(v)) tick("control flow: a region takes a root");
                for (String v : r.components) if (roots.contains(v)) tick("control flow: a region hands a root back");
            }
        }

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

        // ----------------------------------------------------------- the plan of the join points (Reemit3)

        List<Join> topJoins(Region r) { return topJoins.computeIfAbsent(r, x -> new ArrayList<>()); }
        void namesAll(Join j, Set<Fn> out) { out.addAll(j.names); for (Join c : j.children) namesAll(c, out); }
        void jumpsAll(Join j, Set<Join> out) { out.addAll(j.jumps); for (Join c : j.children) jumpsAll(c, out); }

        boolean leads(Join j) {
            if (j.leads != null) return j.leads;
            boolean r = false;
            Set<Fn> names = new LinkedHashSet<>(); namesAll(j, names);
            for (Fn f : names) if (f.me.cycle.contains(f.region)) { r = true; break; }
            if (!r) {
                Set<Join> jumps = new LinkedHashSet<>(); jumpsAll(j, jumps);
                for (Join x : jumps) if (x != j && x.function && x.number < (j.number == 0 ? Integer.MAX_VALUE : j.number) && leads(x)) { r = true; break; }
            }
            j.leads = r;
            return r;
        }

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
                    if (leads(j)) queue.add(j);
                }
            }
        }

        void nameVariables(Set<String> reservedAsWritten) {
            spelling = new LinkedHashMap<>();
            Set<String> used = new HashSet<>(reservedAsWritten);
            for (String n : order) {
                String s = Reemit.fourWords(n);
                if (s.equals("_hyg") || s.equals("_root_")) s = s + "_";
                if (Reemit.GLOBALS.contains(s)) s = s + "_";
                if (CONSTRUCTORS.contains(s)) s = "j_" + s + "_";   // rule 4a
                while (!used.add(base.quote(s))) s = s + "_";
                spelling.put(n, s);
            }
            for (String r : roots) spelling.put(r, "#" + r);   // «#P<k>», «#A<n>»: a name with a # is no name of the program
            taken.addAll(spelling.values());
        }
        static final Set<String> CONSTRUCTORS = Set.of("cons", "false", "mk", "nil", "none", "ofFin", "some", "true");

        // ----------------------------------------------------------- the temporaries ("The numbers of the temporaries", "Temporaries" of M4)

        String alloc(String prefix) {
            int n = counters.getOrDefault(prefix, 0);
            String t;
            do { n++; t = prefix + n; } while (taken.contains(t));
            counters.put(prefix, n);
            taken.add(t);
            return t;
        }

        /** The pre-pass: each statement's temporaries in the order its text writes them, the IR's text order over the statements. */
        void allocate(List<Object> list) {
            for (Object s : list) {
                Map<String, Object> x = m(s);
                switch (k(s)) {
                    case "assign", "store", "call", "return", "check.divisor", "check.nonnull", "check.index", "check.newsize", "throw" -> {
                        // every temporary of the statement, its divisions and lengths included, in the order its text writes them (tempOf)
                        List<String> temps = new ArrayList<>();
                        tempsOf.put(s, temps);
                        tempPos.put(s, 0);
                        Namer namer = new Namer(s, true);
                        Out o = new Out();
                        statement(s, namer, o, new Ctx(methodRegion, null, null, new int[] {0}), true);
                    }
                    case "if" -> { allocExpr(x.get("cond")); allocate(arr(s, "then")); allocate(arr(s, "else")); }
                    case "switch" -> {
                        Object sel = x.get("selector");
                        allocExpr(sel);
                        allocate(arr(s, "default"));
                        boolean hasSel = !arr(s, "cases").isEmpty() && !k(sel).equals("load") && !k(sel).equals("const");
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

        /** The divisions and lengths inside an expression, operands left to right, then the node's own. */
        void allocExpr(Object e) {
            Map<String, Object> x = m(e);
            switch (k(e)) {
                case "unop", "conv" -> allocExpr(x.get("arg"));
                case "nullcmp" -> allocExpr(x.get("arg"));
                case "binop", "cmp" -> {
                    allocExpr(x.get("left")); allocExpr(x.get("right"));
                    String op = (String) x.get("op");
                    if (op.equals("idiv") || op.equals("ldiv") || op.equals("irem") || op.equals("lrem")) nameOf.put(e, alloc(op.endsWith("div") ? "q" : "r"));
                }
                case "alen" -> nameOf.put(e, alloc("len"));
                case "newarray" -> allocExpr(x.get("length"));
                case "multianewarray" -> { for (Object n : arr(e, "lengths")) allocExpr(n); }
                case "call" -> { for (Object a : arr(e, "args")) allocExpr(a); }
                case "test" -> allocExpr(x.get("arg"));   // M6-T4b reviewer step: a test names nothing of its own; its operand may
                default -> { }
            }
        }

        /** The names of a statement's own lines: allocated in the pre-pass, replayed in each writing. */
        final class Namer {
            final Object stmt; final boolean allocating;
            Namer(Object stmt, boolean allocating) { this.stmt = stmt; this.allocating = allocating; }
            String name(String prefix) {
                if (allocating) { String t = alloc(prefix); tempsOf.get(stmt).add(t); return t; }
                List<String> temps = tempsOf.get(stmt);
                int pos = tempPos.get(stmt);
                if (pos >= temps.size()) throw new IllegalStateException("a temporary the pre-pass did not number: " + prefix + " in " + stmt);
                String t = temps.get(pos);
                if (!t.startsWith(prefix)) throw new IllegalStateException("the pre-pass numbered " + t + " where " + prefix + " is written");
                tempPos.put(stmt, pos + 1);
                return t;
            }
        }
        void resetTemps() { for (Object s : tempPos.keySet()) tempPos.put(s, 0); }

        String sp(String irName) {
            if (isStaticRoot(irName)) { tick("path: S(F) read from the global of Consts"); return staticGlobal(irName); }   // M5-T1c reviewer step: "binds the reference path (S(F)) to the rooted constant"
            return base.quote(spelling.get(irName));
        }
        String leanTypeOf(String irName) { return leanType(types.get(irName)); }
        String dummy(String t) { return isRefType(t) ? "(_root_.Option.none : " + leanType(t) + ")" : switch (t) { case "I" -> "0#32"; case "J" -> "0#64"; case "B" -> "0#8"; case "S", "C" -> "0#16"; default -> "false"; }; }

        /** "The result": the result, then the root of each parameter in `writes`, in parameter order; a constructor: its receiver's tree, then the same. */
        List<String> resultComponents() {
            List<String> ts = new ArrayList<>();
            if (!retType.equals("V") && !ctor) ts.add(leanType(retType));
            if (ctor) ts.add(leanType(types.get(paramName(0))));
            for (String w : writes) ts.add(leanType(types.get(w)));
            return ts;
        }
        boolean hasValue() { return !retType.equals("V") && !ctor; }

        /** A region's tuple: its components, the value of a return inside it (the roots of the written parameters are components when the region writes them, else the caller's own), the tag. */
        String resultType(Region r) {
            List<String> ts = new ArrayList<>();
            if (r.isMethod()) ts.addAll(resultComponents());
            else {
                for (String v : r.components) ts.add(leanTypeOf(v));
                if (r.hasRet && hasValue()) ts.add(leanType(retType));
                if (r.hasTag) ts.add("_root_.Nat");
            }
            if (ts.isEmpty()) return "_root_.JResult _root_.Unit";
            if (ts.size() == 1) return "_root_.JResult " + paren(ts.get(0));
            return "_root_.JResult (" + String.join(" × ", ts) + ")";   // right-nested, written literally; an application binds tighter than ×
        }

        String params(List<String> irNames) {
            if (irNames.isEmpty()) return " (_ : _root_.Unit)";
            StringBuilder sb = new StringBuilder();
            for (String v : irNames) sb.append(" (").append(sp(v)).append(" : ").append(leanTypeOf(v)).append(')');
            return sb.toString();
        }
        String args(List<String> irNames) {
            if (irNames.isEmpty()) return " ()";
            StringBuilder sb = new StringBuilder();
            for (String v : irNames) sb.append(' ').append(sp(v));
            return sb.toString();
        }

        String ref(Ctx c, Fn to) {
            doc.byName.put(to.name, to);
            if (planning && c != null && c.join != null) c.join.names.add(to);
            return "\u0001" + to.name + "\u0002";
        }

        // ----------------------------------------------------------- expressions

        /** Renders an expression; the divisions and lengths in it are steps written first (`steps`). */
        String renderInto(Object e, List<String> steps, boolean arg) {
            Map<String, Object> x = m(e);
            switch (k(e)) {
                case "const" -> {
                    String v = (String) x.get("value"), t = (String) x.get("type");
                    if (v.equals("null")) return "(_root_.Option.none : " + leanType(t) + ")";
                    String w = t.equals("I") ? "#32" : "#64";
                    return v.startsWith("-") ? "(" + v + w + ")" : v + w;
                }
                case "load" -> { return sp(placeLocal(x.get("place"))); }
                case "unop", "conv" -> {
                    String a = renderInto(x.get("arg"), steps, true);
                    String app = "_root_.Java." + x.get("op") + " " + a;
                    return arg ? "(" + app + ")" : app;
                }
                case "binop", "cmp" -> {
                    String op = (String) x.get("op");
                    String lt = renderInto(x.get("left"), steps, true), rt = renderInto(x.get("right"), steps, true);
                    if (op.equals("idiv") || op.equals("ldiv") || op.equals("irem") || op.equals("lrem")) {
                        String t = tempOf(e, op.endsWith("div") ? "q" : "r");
                        steps.add("let " + t + " ← _root_.Java." + op + " " + lt + " " + rt);
                        return t;
                    }
                    String app = "_root_.Java." + op + " " + lt + " " + rt;
                    return arg ? "(" + app + ")" : app;
                }
                case "nullcmp" -> {
                    String a = renderInto(x.get("arg"), steps, true);
                    String app = "_root_.Java." + x.get("op") + " " + a;
                    return arg ? "(" + app + ")" : app;
                }
                case "alen" -> {
                    String t = tempOf(e, "len");
                    steps.add("let " + t + " ← _root_.Java.arraylength " + sp(placeLocal(x.get("array"))));
                    return t;
                }
                case "test" -> {   // M6-T4c reviewer step on F3's text (replacing the M6-T4b reviewer step's stop): docs/naming.md "The test"
                    Object a = x.get("arg");
                    String operand = isLoadOf(a, "local") ? types.get(placeLocal(m(a).get("place"))) : (String) m(a).get("type");
                    String t = test((String) x.get("class"), operand, renderInto(a, steps, false));
                    // "As an argument, a test expression takes one further pair of parentheses around the complete typed expression"
                    // (-Dalt=f3TestParens: none)
                    return arg && !alt("f3TestParens") ? "(" + t + ")" : t;
                }
                default -> throw new IllegalStateException("expression " + k(e));
            }
        }

        // ----------------------------------------------------------- closed class trees (M6-T4c reviewer step on F3's text)

        /*
         * docs/naming.md "Closed class trees", "Inline spelling": "The injections, tests and projections below are expressions on one physical
         * line, including every arm of a nested match. Their form is `((match e with | …) : T)`: one pair around the outer match, then the type
         * ascription and its enclosing pair. A nested match is `(match value with | …)`. The type is part of the expression, not an annotation on
         * the `let` binder. The displayed spaces and parentheses are the emitted spelling ... Arms follow the source node's constructor order
         * above; a rewrapped payload uses the destination node's constructor number for that same variant. The match binders are literally
         * `value` and `payload` where shown, or `_` for an unused value." A node is a marked record (Reemit.node); its constructors are its
         * variants in the traversal through `permitted` (Reemit.variantsOf, as Types writes them). Nine readings the text rules out, each one
         * form written another way, for the power of review/M3-T4a's check 7: -Dalt=f3<Form><Way>, Form Inj (injection), Test, Proj
         * (projection), Way Layout (each arm on a line of its own), Parens (Inj: no pair around the outer match; Test: no further pair as an
         * argument; Proj: no pair around the nested match) and Type (on the `let` binder, the match in one pair; a test as an argument has none).
         */
        static final String NONE = "_root_.Option.none", SOME = "_root_.Option.some";
        boolean treeNode(String cls) { return Reemit.node(doc.records.get(cls)); }
        /** The cases of a reference of class `cls`: a node's variants in its constructor order, or the variant itself. */
        List<String> casesOf(String cls) { return treeNode(cls) ? Reemit.variantsOf(doc.records, cls) : List.of(cls); }
        /** "P or below P": `v` is `p` or `p` is on its superclass chain. */
        boolean atOrBelow(String v, String p) {
            for (String c = v; c != null; c = doc.records.containsKey(c) ? (String) doc.records.get(c).get("super") : null) if (c.equals(p)) return true;
            return false;
        }
        /** Node `n`'s constructor for its case `i`: `_root_.N.«#T».«#v<i>»`. */
        String ctor(String n, int i) { return "_root_." + structName(n) + ".«#v" + i + "»"; }
        /** "a rewrapped payload uses the destination node's constructor number for that same variant"; a variant destination: the payload itself. */
        String rewrap(String dest, String variant, String payload) {
            if (!treeNode(dest)) return SOME + " " + payload;
            int i = Reemit.variantsOf(doc.records, dest).indexOf(variant);
            if (i < 0) throw new IllegalStateException(id + ": " + variant + " is no variant of " + dest);
            return SOME + " (" + ctor(dest, i) + " " + payload + ")";
        }
        /** "A nested match is `(match value with | …)`": arms `<ctor> <binder> => <result>` in the source node's constructor order (-Dalt=f3ProjParens: a projection's without its pair). */
        String nested(String node, List<String> arms, String form) {
            StringBuilder sb = new StringBuilder("match value with");
            for (int i = 0; i < arms.size(); i++) sb.append(sep(form)).append(ctor(node, i)).append(' ').append(arms.get(i));
            return form.equals("Proj") && alt("f3ProjParens") ? sb.toString() : "(" + sb + ")";
        }
        /** " | " between two arms on one physical line (-Dalt=f3<Form>Layout: each arm on a line of its own, the old text's layout). */
        String sep(String form) { return alt("f3" + form + "Layout") ? "\n  | " : " | "; }
        /** `((match e with | none => N | some b => S) : T)` (-Dalt=f3InjParens: `(match … : T)`; -Dalt=f3<Form>Type: `(match …)`, the type on the binder). */
        String typed(String form, String e, String none, String binder, String some, String type) {
            String match = "match " + e + " with" + sep(form) + NONE + " => " + none + sep(form) + SOME + " " + binder + " => " + some;
            if (alt("f3" + form + "Type")) return "(" + match + ")";
            if (form.equals("Inj") && alt("f3InjParens")) return "(" + match + " : " + type + ")";
            return "((" + match + ") : " + type + ")";
        }
        /** A statement `let x := v` whose value is one of the forms: the type on the binder under -Dalt=f3<Form>Type. */
        String letOf(String x, String form, String type) { return "let " + sp(x) + (alt("f3" + form + "Type") ? " : " + type : "") + " := "; }

        /**
         * "Injection. An ordinary flow from C into an ancestor node D ... It maps none to none. A variant value becomes D's constructor for that
         * variant. A node value is matched on its cases, each rewrapped as D's constructor for the same variant." The example's two lines:
         * `((match a with | none => none | some value => some (S.«#v0» value)) : Option S)` and, from node M,
         * `((match m with | none => none | some value => (match value with | M.«#v0» payload => some (S.«#v0» payload))) : Option S)`.
         */
        String inject(String from, String to, String e) {
            String c = className(from), d = className(to);
            if (!treeNode(d) || c.equals(d) || !atOrBelow(c, d)) throw new IllegalStateException(id + ": a flow from " + from + " to " + to + " is no injection into an ancestor node (naming, \"Injection\")");
            String some;
            if (treeNode(c)) {
                List<String> arms = new ArrayList<>();
                for (String v : casesOf(c)) arms.add("payload => " + rewrap(d, v, "payload"));
                some = nested(c, arms, "Inj");
                tick("tree: an injection of a node into an ancestor node");
            } else { some = rewrap(d, c, "value"); tick("tree: an injection of a variant into a node"); }
            return typed("Inj", e, NONE, "value", some, leanType(to));
        }
        /**
         * "The test. `test(P, e)` evaluates e once. Match its Option, none giving `0#32`. For a variant operand, some gives `1#32` exactly when
         * that variant is P or below P. For a node operand, match the inductive constructor, giving `1#32` exactly for variants that are P or
         * below P and `0#32` otherwise ... If a variable is unnecessary in a case pattern it is `_`": `((match a with | none => 0#32 | some _ =>
         * 1#32) : JInt)`, `((match s with | none => 0#32 | some value => (match value with | S.«#v0» _ => 1#32 | S.«#v1» _ => 0#32)) : JInt)`.
         */
        String test(String p, String operandType, String e) {
            if (!isClassType(operandType)) throw new IllegalStateException(id + ": a test of an operand of type " + operandType);
            String c = className(operandType);
            String some, binder;
            if (treeNode(c)) {
                List<String> arms = new ArrayList<>();
                for (String v : casesOf(c)) arms.add("_ => " + (atOrBelow(v, p) ? "1#32" : "0#32"));
                some = nested(c, arms, "Test"); binder = "value";
                tick("tree: a test of a node operand");
            } else { some = atOrBelow(c, p) ? "1#32" : "0#32"; binder = "_"; tick("tree: a test of a variant operand"); }
            return typed("Test", e, "0#32", binder, some, "_root_.JInt");
        }
        /**
         * "Projection. Write a downward conversion only at `assign` with `narrow: true` ... Match the source Option: none gives none; a case at
         * or below the destination gives its payload (a variant destination) or rewraps it in the destination's constructor (a node destination);
         * every other case gives none": `((match s with | none => none | some value => (match value with | S.«#v0» payload => some payload |
         * S.«#v1» _ => none)) : Option A)`, and to node M `… S.«#v0» payload => some (M.«#v0» payload) | S.«#v1» _ => none)) : Option M)`.
         */
        String project(String from, String to, String e) {
            String s = className(from), d = className(to);
            if (!treeNode(s) || s.equals(d) || !atOrBelow(d, s)) throw new IllegalStateException(id + ": a narrowing from " + from + " to " + to + " is no projection from a node to a class below it (naming, \"Projection\")");
            List<String> arms = new ArrayList<>();
            for (String v : casesOf(s)) arms.add(atOrBelow(v, d) ? "payload => " + rewrap(d, v, "payload") : "_ => " + NONE);
            tick(treeNode(d) ? "tree: a projection to a node" : "tree: a projection to a variant");
            return typed("Proj", e, NONE, "value", nested(s, arms, "Proj"), leanType(to));
        }
        /**
         * The name of a division or a length: an `if`'s condition and a `switch`'s selector are numbered by the pre-pass in the IR's order
         * (`nameOf`); every other expression is a statement's, and its temporaries are numbered in the order the statement's text writes
         * them (M4-T4b reviewer step: the M3 goldens, e.g. review/M3-T4b/Checks line 55, read the store's path, then the value's division,
         * then the operation), by the statement's namer (`cur`), the index expressions of a path included: they are rendered where the
         * path is used, so a length in one is a new temporary at each use (review/M3-T4b/Snapshots, `len3`).
         */
        Namer cur;
        String tempOf(Object e, String prefix) {
            String t = nameOf.get(e);
            if (t != null) return t;
            if (cur == null) throw new IllegalStateException("a " + prefix + " temporary outside a statement");
            return cur.name(prefix);
        }
        String render(Object e, Out out, String tail, boolean arg) {
            List<String> steps = new ArrayList<>();
            String t = renderInto(e, steps, arg);
            for (String s : steps) out.line(s + tail);
            return t;
        }

        String tail(Object s) { return m(s).containsKey("line") ? "  -- line " + m(s).get("line") : ""; }

        // ----------------------------------------------------------- paths ("A path is read where it is used", "A write goes to the root")

        /** The reference at a path: the root's variable and, for each step, one read bound to a temporary; the lines go to `o`. Returns the variable of the reference at the path. */
        String readPath(Binding b, Namer n, Out o, String tail, int upTo) {
            String v = sp(b.root);
            for (int i = 0; i < upTo; i++) {
                Step s = b.steps.get(i);
                if (s.field) { String t = n.name("fld"); o.line("let " + t + " ← _root_.Java.getfield " + v + " (fun c => c." + fieldName(s.name) + ")" + tail); v = t; tick("path: a field step read (fld)"); }
                else { String ix = render(s.expr, o, tail, true); String t = n.name("row"); o.line("let " + t + " ← _root_.Java.aaload " + v + " " + ix + tail); v = t; tick("path: an index step read (row)"); }
            }
            return v;
        }
        /** "the step's expression is rendered where the path is used": its divisions are in place before the statement (`divisionsOf`), so none are here. */
        String renderIndex(Object e, Out o, String tail) { List<String> steps = new ArrayList<>(); String t = renderInto(e, steps, true); if (!steps.isEmpty()) throw new IllegalStateException("an index expression's divisions were not written before the statement"); return t; }

        /** `⟦x⟧`: the reference at the path of a reference local, or the local itself when it has no usable path or the statement is unreachable. */
        String at(Object stmt, String x, Namer n, Out o, String tail) {
            Entry e = res.get(stmt);
            Binding b = e == null ? null : path(e.bind.get(x));
            if (b == null || b.isNull) { tick(e == null ? "⟦x⟧: an unreachable statement, the local itself" : "⟦x⟧: a Null binding, the local itself"); return sp(x); }
            // M6-T4e reviewer step on F1's text: "A node at the root or at the empty suffix still selects this spelling"
            if (nodeOnPath(b)) return sumRead(b, types.get(x), n, o, tail);
            concreteView(b, types.get(x));
            return readPath(b, n, o, tail, b.steps.size());
        }

        // ----------------------------------------------------------- paths through boundary nodes (M6-T4e reviewer step on F1's text)

        /** The IR type of a class: `p.A` -> `Lp/A;`. */
        static String classType(String cls) { return "L" + cls.replace('.', '/') + ";"; }
        boolean nodeType(String t) { return t != null && isClassType(t) && treeNode(className(t)); }
        /** The declared IR type of field `f` of the class of `t`, or null when that class has no record or no such field. */
        String fieldTypeOrNull(String t, String f) {
            if (!isClassType(t)) return null;
            Map<String, Object> rec = doc.records.get(className(t));
            if (rec == null) return null;
            for (Object fd : arr(rec, "fields")) if (m(fd).get("name").equals(f)) return (String) m(fd).get("type");
            return null;
        }
        /** The declared IR types along a concrete path, the root's first; an IllegalStateException at a node (no single declared type). */
        List<String> declaredTypes(Binding b) {
            List<String> ts = new ArrayList<>();
            String t = rootType(b.root);
            if (t == null) throw new IllegalStateException(id + ": the type of the root " + b.root + " is unknown");
            ts.add(t);
            for (Step s : b.steps) {
                if (nodeType(t)) throw new IllegalStateException(id + ": a step below a node on a concrete path");
                t = s.field ? fieldTypeOrNull(t, s.name) : t.startsWith("[") ? t.substring(1) : null;
                if (t == null) throw new IllegalStateException(id + ": a path " + b.root + b.steps + " with no declared type at " + s);
                ts.add(t);
            }
            return ts;
        }
        /**
         * "The ordinary concrete-path spelling is unchanged when no node lies on the path" (naming, "Paths through boundary nodes"): a node at
         * the root, at a step's declared type or at the end (S(F) is an array constant: none).
         */
        boolean nodeOnPath(Binding b) {
            if (b == null || b.isNull || isStaticRoot(b.root)) return false;
            String t = rootType(b.root);
            if (t == null) throw new IllegalStateException(id + ": the type of the root " + b.root + " is unknown");
            for (int i = 0; ; i++) {
                if (nodeType(t)) return true;
                if (i == b.steps.size()) return false;
                Step s = b.steps.get(i);
                t = s.field ? fieldTypeOrNull(t, s.name) : t.startsWith("[") ? t.substring(1) : null;
                if (t == null) throw new IllegalStateException(id + ": a path " + b.root + b.steps + " with no declared type at " + s);
            }
        }
        /** A concrete path's end is its local's own type wherever a tree class is concerned: a view of another tree class needs a node on the path. */
        void concreteView(Binding b, String view) {
            if (isStaticRoot(b.root) || view == null || !isClassType(view)) return;
            List<String> ts = declaredTypes(b);
            String end = ts.get(ts.size() - 1);
            if (!end.equals(view) && (treeClass(end) || treeClass(view)))
                throw new IllegalStateException(id + ": a view of " + view + " at a concrete path ending at " + end + ": no spelling in the text");
        }
        /** A class of a closed tree: a node, or a class whose superclass chain reaches a node. */
        boolean treeClass(String t) {
            if (!isClassType(t)) return false;
            // a class with no record in the document (a library class on the chain) is no node
            for (String c = className(t); c != null; c = doc.records.containsKey(c) ? (String) doc.records.get(c).get("super") : null) if (doc.records.containsKey(c) && treeNode(c)) return true;
            return false;
        }
        /** The final variants of a class: a node's cases, or the class itself. */
        Set<String> finals(String t) { return new LinkedHashSet<>(casesOf(className(t))); }

        /** An application argument: "any expression containing a space" takes one pair (naming, "Empty suffix and incompatible suffix"). */
        static String argParen(String e) { return e.contains(" ") ? "(" + e + ")" : e; }

        /**
         * docs/naming.md "Boundary injection arguments": "Ordinary class arguments, returns and field stores inject at their declared boundary.
         * The injection's complete typed expression takes one further pair when used as `.ok`'s sole result argument, a call argument, or a
         * field store's value" (`further`; -Dalt=f1InjParens: none); "A node-to-ancestor injection takes the same further pair"; "In a
         * multi-component method result ... the injection is the tuple component's typed expression, with no further pair"; "Equal declared
         * and source types need no conversion". Only a flow that concerns a tree class is one (M4's forms are unchanged elsewhere).
         */
        String boundary(String from, String to, String e, boolean further) {
            if (from == null || from.equals(to) || !isClassType(from) || !isClassType(to) || !(treeClass(from) || treeClass(to))) return e;
            String inj = inject(from, to, e);
            tick("boundary: an injection" + (further ? " with the further pair" : " as a tuple component"));
            return further && !alt("f1InjParens") ? "(" + inj + ")" : inj;
        }
        /** "a null constant crossing unequal class types is `(_root_.Option.none : T)` and takes the further argument pair too". */
        String boundaryNull(String constType, String to, String rendered, boolean further) {
            if (constType.equals(to) || !isClassType(constType) || !isClassType(to) || !(treeClass(constType) || treeClass(to))) return rendered;
            tick("boundary: a null crossing unequal class types");
            String t = "(" + NONE + " : " + leanType(to) + ")";
            return further && !alt("f1InjParens") ? "(" + t + ")" : t;
        }

        /**
         * The conversion of `e` from the class type `from` to `to`: none at equal types; "the injection or checked projection's exact inline
         * spelling above" otherwise, by which class is below the other ("both are classes in the same closed tree").
         */
        String convert(String from, String to, String e) {
            if (from.equals(to)) return e;
            if (!isClassType(from) || !isClassType(to)) throw new IllegalStateException(id + ": a conversion from " + from + " to " + to);
            if (atOrBelow(className(to), className(from))) return project(from, to, e);
            if (atOrBelow(className(from), className(to))) return inject(from, to, e);
            throw new IllegalStateException(id + ": " + from + " and " + to + " are no ancestor and descendant");
        }

        /** M6-T4e round 2: each sum-path read's index texts, by its binding, for the reading -Dalt=f2IndexReuse only ({@link #writeBack}). */
        final Map<Binding, List<String>> readIx = new HashMap<>();
        /** "Evaluate index-expression steps in path order before reserving the read's result or starting the reconstruction's helpers". */
        List<String> indexTexts(Binding b, Out o, String tail) {
            List<String> ix = new ArrayList<>();
            for (Step s : b.steps) ix.add(s.field ? null : render(s.expr, o, tail, true));
            return ix;
        }
        /** "The root is an application argument: a root name has no extra parentheses; an expression containing a space takes one pair." */
        String rootArg(Binding b) { return argParen(sp(b.root)); }

        /**
         * docs/naming.md "Paths through boundary nodes": "A read reserves its result temporary first and writes `let viewK ← (helpers; h
         * root)`" (-Dalt=f1Numbering: the result reserved after the helpers). Returns viewK, `⟦x⟧` for a local of type `view`.
         */
        String sumRead(Binding b, String view, Namer n, Out o, String tail) {
            List<String> ix = indexTexts(b, o, tail);
            readIx.put(b, ix);
            String r = alt("f1Numbering") ? null : n.name("view");
            SumPath sp = new SumPath(b, view, false, null, ix, n);
            String h = sp.visit(rootType(b.root), 0);
            if (r == null) r = n.name("view");
            o.line("let " + r + " ← (" + sp.helpers() + h + " " + rootArg(b) + ")" + tail);
            tick(b.steps.isEmpty() ? "boundary path: a read at a node root (empty path)" : "boundary path: a read with steps");
            return r;
        }
        /** "a reconstruction writes `let root ← (helpers; h root)`, with no further temporary for that result", replacing the view at the path's end by `replacement`. */
        void sumRecon(Binding b, String view, String replacement, List<String> ix, Namer n, Out o, String tail) {
            SumPath sp = new SumPath(b, view, true, replacement, ix, n);
            String h = sp.visit(rootType(b.root), 0);
            o.line("let " + sp(b.root) + " ← (" + sp.helpers() + h + " " + rootArg(b) + ")" + tail);
            tick(b.steps.isEmpty() ? "boundary path: a reconstruction at a node root (empty path)" : "boundary path: a reconstruction with steps");
        }
        /**
         * A store through a path with a node on it: the path is read (`⟦b⟧`, the sum-path read of the base's view), the operation applied to
         * the view, and the root rebuilt by the reconstruction from `_root_.Option.some objK` ("wrap a newly stored structure/array as
         * `_root_.Option.some obj1` or `_root_.Option.some arr1`"), with the read's index texts ("both use the resulting index texts").
         */
        void writeSum(Binding p, String view, java.util.function.Function<String, String> op, String opPrefix, Namer n, Out o, String tail) {
            List<String> ix = indexTexts(p, o, tail);
            String r = alt("f1Numbering") ? null : n.name("view");
            SumPath rd = new SumPath(p, view, false, null, ix, n);
            String h = rd.visit(rootType(p.root), 0);
            if (r == null) r = n.name("view");
            o.line("let " + r + " ← (" + rd.helpers() + h + " " + rootArg(p) + ")" + tail);
            String opText = op.apply(r);
            String last = n.name(opPrefix);
            o.line("let " + last + " ← " + opText + tail);
            sumRecon(p, view, SOME + " " + last, ix, n, o, tail);
            tick("boundary path: a store through a node (read, operation, reconstruction)");
        }

        /**
         * One sum-path expression: its helper table ("one local typed helper for each pair (current type, remaining path), shared across arms
         * that reach the same pair within that expression"), its declarations in the order the traversal finishes them, the numbers in its
         * entry order ("Numbers and binders"). Readings the text rules out (-Dalt=f1&lt;Way&gt;, review/M3-T4a's check 7): f1Binder (a read's
         * incompatible helper prints its argument's name, not `_`), f1Order (the declarations in entry order), f1Numbering (the read's result
         * after its helpers), f1ArmsInline (an arm whose variant cannot carry the path calls no helper and writes the fallback itself),
         * f1ArmsNpe (a node's none arm the absent view or the unchanged reference, no NPE), f1EmptyParens (the empty suffix's `.ok` without the
         * further pair), f1EmptyMatch (a reconstruction's empty suffix matching the old argument first).
         */
        final class SumPath {
            final Binding b; final String view; final boolean recon; final String replacement; final List<String> ix; final Namer n;
            final Map<String, String> table = new HashMap<>();
            final Map<String, Boolean> carries = new HashMap<>();
            final List<String> decls = new ArrayList<>(), entered = new ArrayList<>();
            final Map<String, String> declOf = new HashMap<>();
            SumPath(Binding b, String view, boolean recon, String replacement, List<String> ix, Namer n) {
                this.b = b; this.view = view; this.recon = recon; this.replacement = replacement; this.ix = ix; this.n = n;
                if (view == null || !isRefType(view)) throw new IllegalStateException(id + ": a path view of type " + view);
            }
            /** "All helpers and the final application occupy one physical line, with exactly `; ` after each helper body, including the last." */
            String helpers() {
                StringBuilder sb = new StringBuilder();
                for (String h : alt("f1Order") ? entered : decls) sb.append(declOf.get(h)).append("; ");
                return sb.toString();
            }
            /**
             * "An empty suffix is compatible when the current type equals the final view type, or both are classes in the same closed tree
             * with at least one common final variant. A nonempty suffix is compatible when some variant of a node can carry it, or the current
             * concrete type has the first field or array element and its declared child type can carry the remaining suffix."
             */
            boolean compatible(String t, int k) {
                String key = t + "@" + k;
                Boolean c = carries.get(key);
                if (c != null) return c;
                boolean r;
                if (k == b.steps.size()) {
                    r = t.equals(view);
                    if (!r && isClassType(t) && isClassType(view) && treeClass(t) && treeClass(view)) { Set<String> f = finals(t); f.retainAll(finals(view)); r = !f.isEmpty(); }
                } else if (nodeType(t)) {
                    r = false;
                    for (String v : casesOf(className(t))) if (compatible(classType(v), k)) { r = true; break; }
                } else {
                    Step s = b.steps.get(k);
                    String child = s.field ? fieldTypeOrNull(t, s.name) : t.startsWith("[") ? t.substring(1) : null;
                    r = child != null && compatible(child, k + 1);
                }
                carries.put(key, r);
                return r;
            }
            /** The helper of (t, the suffix from step k): reserved on first reaching the pair (its name, then its argument), then its body visited. */
            String visit(String t, int k) {
                String key = t + "@" + k;
                String h = table.get(key);
                if (h != null) { tick("boundary path: a helper shared across arms"); return h; }
                h = n.name("view");
                String x = n.name("view");
                table.put(key, h);
                entered.add(h);
                String binder = x, body;
                if (!compatible(t, k)) {
                    // "An incompatible read is `.ok _root_.Option.none`; an incompatible reconstruction is `.ok x`"; "A read's incompatible
                    // helper prints its argument as `_`, but still reserves its number"
                    if (recon) body = ".ok " + x;
                    else { binder = alt("f1Binder") ? x : "_"; body = ".ok " + NONE; }
                    tick(recon ? "boundary path: an incompatible helper (reconstruction: unchanged)" : "boundary path: an incompatible helper (read: absent)");
                } else if (k == b.steps.size()) {
                    // "At a compatible empty suffix, the body is `.ok` applied to the conversion of the current argument into the final view on
                    // a read, and of the replacement from the final view into the current type on reconstruction ... with one further pair
                    // around an application argument"; "There is no match of the old argument at an empty suffix"
                    String conv = recon ? convert(view, t, replacement) : convert(t, view, x);
                    body = ".ok " + (alt("f1EmptyParens") ? conv : argParen(conv));
                    if (recon && alt("f1EmptyMatch")) body = "(match " + x + " with | " + NONE + " => .ok " + x + " | " + SOME + " _ => " + body + ")";
                    tick("boundary path: the empty suffix (" + (t.equals(view) ? "equal types" : "a conversion") + (recon ? ", reconstruction)" : ", read)"));
                } else if (nodeType(t)) {
                    // "Nonempty node suffix": the optional reference's payload binder, then per constructor its payload binder, its helper at
                    // the same suffix and, on reconstruction, the arm's result binder
                    String o = n.name("view");
                    String node = className(t);
                    List<String> vs = casesOf(node);
                    StringBuilder arms = new StringBuilder();
                    for (int i = 0; i < vs.size(); i++) {
                        String vt = classType(vs.get(i));
                        String p = n.name("view");
                        String arm;
                        if (alt("f1ArmsInline") && !compatible(vt, k)) arm = recon ? ".ok " + argParen(inject(vt, t, SOME + " " + p)) : ".ok " + NONE;
                        else {
                            String hv = visit(vt, k);
                            if (!recon) arm = hv + " (" + SOME + " " + p + ")";
                            else {
                                String r = n.name("view");
                                arm = "(do let " + r + " ← " + hv + " (" + SOME + " " + p + "); .ok " + argParen(inject(vt, t, r)) + ")";
                            }
                        }
                        arms.append(i == 0 ? "" : " | ").append(ctor(node, i)).append(' ').append(p).append(" => ").append(arm);
                    }
                    String none = alt("f1ArmsNpe") ? (recon ? ".ok " + x : ".ok " + NONE) : ".throw _root_.JExn.nullPointerException";
                    body = "(match " + x + " with | " + NONE + " => " + none + " | " + SOME + " " + o + " => (match " + o + " with | " + arms + "))";
                    tick("boundary path: a node's match (" + (recon ? "reconstruction)" : "read)"));
                } else {
                    // "Field and array steps": the loaded child, its helper with the first step removed, and on reconstruction the updated
                    // child and the store's result
                    Step s = b.steps.get(k);
                    String child = s.field ? fieldTypeOrNull(t, s.name) : t.substring(1);
                    String ch = n.name("view");
                    String hc = visit(child, k + 1);
                    String get = s.field ? "_root_.Java.getfield " + x + " (fun c => c." + fieldName(s.name) + ")" : "_root_.Java.aaload " + x + " " + ix.get(k);
                    if (!recon) body = "(do let " + ch + " ← " + get + "; " + hc + " " + ch + ")";
                    else {
                        String u = n.name("view"), mk = n.name("view");
                        String put = s.field ? "_root_.Java.putfield " + x + " (fun c v => { c with " + fieldName(s.name) + " := v }) " + u : "_root_.Java.aastore " + x + " " + ix.get(k) + " " + u;
                        body = "(do let " + ch + " ← " + get + "; let " + u + " ← " + hc + " " + ch + "; let " + mk + " ← " + put + "; .ok (" + SOME + " " + mk + "))";
                    }
                    tick("boundary path: " + (s.field ? "a field step" : "an array step") + (recon ? " (reconstruction)" : " (read)"));
                }
                // "Each helper declaration has the form `let h : (T) → _root_.JResult (U) := fun x => e; `, where T is the current reference's
                // Lean type, and U is the final view's reference type on a read or the current reference's type on reconstruction"
                declOf.put(h, "let " + h + " : (" + leanType(t) + ") → _root_.JResult (" + leanType(recon ? t : view) + ") := fun " + binder + " => " + body);
                decls.add(h);
                return h;
            }
        }

        /** M6-T1c reviewer step (F2): `⟦x⟧` at a boundary use (a returned, stored or passed reference): E2's maybe line for an `M(p)`, else {@link #at}. */
        String atUse(Object stmt, String x, Namer n, Out o, String tail) {
            Entry e = res.get(stmt);
            Binding b = e == null ? null : use(e.bind.get(x));
            if (b != null && b.maybe()) return maybeLine(b, x, n, o, tail);
            return at(stmt, x, n, o, tail);
        }

        /**
         * docs/naming.md, "Roots and snapshots", "A maybe-null path at a boundary (M6, E2)": "read its snapshot to decide presence and read the
         * current path only in the present arm. With lines S₁, …, Sₘ that read the path and final reference Vₙ from the path rule above, write
         * `let maybeK ← if _root_.Java.isnull x then .ok _root_.Option.none else (do S₁; …; Sₘ; .ok Vₙ)`, and use maybeK in place of ⟦x⟧. With no
         * path step the present arm is `(do .ok V₀)` ... The path reads stay inside the do". "Names": `maybe<n>` "by the same rule for the
         * smallest free number". The lines Sᵢ are the path rule's (`fldK`, `rowK`, numbered as there), each without its `-- line` (one line holds
         * them); the maybe line carries the statement's. -Dalt=maybeRootTest: the test on the root's variable instead of the local's snapshot;
         * -Dalt=maybeOutside: the path lines before the maybe line, outside the `do` (both readings the text excludes, for the power checks).
         */
        String maybeLine(Binding b, String x, Namer n, Out o, String tail) {
            if (isStaticRoot(b.root)) throw new IllegalStateException(id + ": an M(p) rooted at S(F) (5.0 gives none)");
            Out inner = new Out();
            // M6-T4e reviewer step on F1's text: with a node on the path the path rule's one line is the sum-path read
            String v = nodeOnPath(b) ? sumRead(b, types.get(x), n, alt("maybeOutside") ? o : inner, alt("maybeOutside") ? tail : "")
                : readPath(b, n, alt("maybeOutside") ? o : inner, alt("maybeOutside") ? tail : "", b.steps.size());
            if (!nodeOnPath(b)) concreteView(b, types.get(x));
            String k = n.name("maybe");
            StringBuilder sb = new StringBuilder("let ").append(k).append(" ← if _root_.Java.isnull ").append(alt("maybeRootTest") ? sp(b.root) : sp(x))
                .append(" then .ok _root_.Option.none else (do ");
            for (String line : inner.sb.toString().split("\n")) if (!line.isEmpty()) sb.append(line).append("; ");
            sb.append(".ok ").append(v).append(")");
            o.line(sb + tail);
            tick(b.steps.isEmpty() ? "boundary: an M(p) at a use, the maybe line (no path step)" : "boundary: an M(p) at a use, the maybe line (path lines in the present arm)");
            return k;
        }

        /**
         * "A write acts on the tree at a path p and goes up": the path is read down to `V_n`, the operation (given the parent and
         * returning the line's right-hand side) is applied, then each step from the last gets the new tree, and the root is bound to
         * `some` of the last result.
         */
        void writeAt(Binding p, java.util.function.Function<String, String> op, String opPrefix, Namer n, Out o, String tail, int depth) {
            if (isStaticRoot(p.root)) throw new IllegalStateException(id + ": a write through S(F) (the checker accepts none: docs/ownership.md section 6, STATIC_ARRAY_WRITE)");
            List<String> vars = new ArrayList<>(), ixs = new ArrayList<>();
            String v = sp(p.root);
            vars.add(v);
            for (int i = 0; i < depth; i++) {
                Step s = p.steps.get(i);
                if (s.field) { String t = n.name("fld"); o.line("let " + t + " ← _root_.Java.getfield " + v + " (fun c => c." + fieldName(s.name) + ")" + tail); v = t; ixs.add(null); }
                else { String ix = render(s.expr, o, tail, true); String t = n.name("row"); o.line("let " + t + " ← _root_.Java.aaload " + v + " " + ix + tail); v = t; ixs.add(ix); }
                vars.add(v);
            }
            String opText = op.apply(v);   // the operation's own operands (an index, a value) are rendered after the path, before the line
            String last = n.name(opPrefix);
            o.line("let " + last + " ← " + opText + tail);
            for (int i = depth - 1; i >= 0; i--) {
                Step s = p.steps.get(i);
                String parent = vars.get(i), t;
                if (s.field) { t = n.name("obj"); o.line("let " + t + " ← _root_.Java.putfield " + parent + " (fun c v => { c with " + fieldName(s.name) + " := v }) (_root_.Option.some " + last + ")" + tail); tick("way up: a field step"); }
                else { t = n.name("arr"); o.line("let " + t + " ← _root_.Java.aastore " + parent + " " + ixs.get(i) + " (_root_.Option.some " + last + ")" + tail); tick("way up: an index step"); }
                last = t;
            }
            o.line("let " + sp(p.root) + " := _root_.Option.some " + last + tail);
        }

        /** The divisions and lengths of the index expressions of a path, in step order: "an index expression's divisions are in place before the statement". */
        void divisionsOf(Binding b, Out o, String tail) {
            if (b == null || b.isNull) return;
            for (Step s : b.steps) if (!s.field) { List<String> steps = new ArrayList<>(); renderInto(s.expr, steps, true); for (String st : steps) o.line(st + tail); }
        }

        // ----------------------------------------------------------- the operations by type

        static String elemLetter(String arrayType) { String e = arrayType.substring(1); return e.startsWith("[") ? "a" : switch (e) { case "I" -> "i"; case "J" -> "l"; case "B" -> "b"; case "Z" -> "z"; case "C" -> "c"; case "S" -> "s"; default -> throw new IllegalStateException(arrayType); }; }
        static String leafLetter(String arrayType) { String e = arrayType; while (e.startsWith("[")) e = e.substring(1); return e; }
        String fieldType(String cls, String f) {
            Map<String, Object> rec = doc.records.get(cls);
            if (rec == null) throw new IllegalStateException("no record for " + cls);
            for (Object fd : arr(rec, "fields")) if (m(fd).get("name").equals(f)) return (String) m(fd).get("type");
            throw new IllegalStateException("no field " + f + " in " + cls);
        }
        static String fieldOp(String get, String t) { return isNarrow(t) ? get + t : get; }

        // ----------------------------------------------------------- statements

        final class Ctx {
            final Region region; final Fn fn; final Join join;
            final Map<Integer, Cont> labelCont = new HashMap<>();
            int[] jpCounter;
            Ctx(Region region, Fn fn, Join join, int[] jpCounter) { this.region = region; this.fn = fn; this.join = join; this.jpCounter = jpCounter; }
            Ctx inLocal(Join j) { Ctx c = new Ctx(region, fn, j, jpCounter); c.labelCont.putAll(labelCont); return c; }
            Ctx inFunction(Join j, Fn joinFn) { Ctx c = new Ctx(region, joinFn, j, new int[] {0}); c.labelCont.putAll(labelCont); return c; }
        }

        void emitList(List<Object> list, int from, Cont k, Ctx c, Out o) {
            if (from >= list.size()) { emitCont(k, c, o); return; }
            Object s = list.get(from);
            switch (k(s)) {
                case "assign", "store", "check.divisor", "check.nonnull", "check.index", "check.newsize", "return", "throw", "call", "break", "continue" -> {
                    boolean ends = emitSimple(s, c, o);
                    if (!ends) emitList(list, from + 1, k, c, o);
                }
                default -> {
                    boolean last = from + 1 >= list.size();
                    emitCompound(s, last ? k : new Inline(list, from + 1, k), last, c, o);
                }
            }
        }

        boolean emitSimple(Object s, Ctx c, Out o) {
            switch (k(s)) {
                case "break" -> { emitBreak(num(s, "target"), c, o); return true; }
                case "continue" -> { emitContinue(num(s, "target"), c, o); return true; }
                case "return" -> {
                    if (!c.region.isMethod()) { emitCont(new ExitK(c.region, Exit.RETURN, m(s).get("value"), tail(s), null, s), c, o); return true; }
                    statement(s, new Namer(s, false), o, c, false);
                    return true;
                }
                case "throw" -> { statement(s, new Namer(s, false), o, c, false); return true; }
                default -> { statement(s, new Namer(s, false), o, c, false); return false; }
            }
        }

        /** The lines of a simple statement (the pre-pass runs it too, with an allocating namer, to number its temporaries). */
        void statement(Object s, Namer n, Out o, Ctx c, boolean prepass) {
            Namer saved = cur;
            cur = n;
            try { statement0(s, n, o, c, prepass); } finally { cur = saved; }
        }
        void statement0(Object s, Namer n, Out o, Ctx c, boolean prepass) {
            Map<String, Object> x = m(s);
            String tail = tail(s);
            Entry e = res.get(s);
            switch (k(s)) {
                case "check.divisor" -> { String v = render(x.get("divisor"), o, tail, true); o.line("_root_.Java.checkDivisor " + v + tail); }
                case "check.nonnull" -> o.line("_root_.Java.checkNonnull " + sp(placeLocal(x.get("place"))) + tail);
                case "check.index" -> { String i = render(x.get("index"), o, tail, true); o.line("_root_.Java.checkIndex " + sp(placeLocal(x.get("array"))) + " " + i + tail); }
                case "check.newsize" -> { String v = render(x.get("length"), o, tail, true); o.line("_root_.Java.checkNewsize " + v + tail); }
                case "throw" -> o.line(".throw " + throwTerm((String) x.get("class"), doc.records, true) + tail);
                case "return" -> {
                    Object v = x.get("value");
                    List<String> parts = new ArrayList<>();
                    if (v != null) {
                        // M6-T4e reviewer step on F1's text: a returned class value of another class is injected at the declared result
                        // ("as `.ok`'s sole result argument" with the further pair, as a tuple component without)
                        boolean sole = writes.isEmpty() && !ctor;
                        if (isLoadOf(v, "local") && isRefType(types.get(placeLocal(m(v).get("place"))))) {
                            String y = placeLocal(m(v).get("place"));
                            parts.add(boundary(types.get(y), retType, atUse(s, y, n, o, tail), sole));
                            tick("return: a reference, the tree at its path");
                        }
                        else {
                            String r = render(v, o, tail, writes.isEmpty());
                            if (k(v).equals("const") && isClassType(retType)) r = boundaryNull((String) m(v).get("type"), retType, r, sole);
                            parts.add(r);
                        }
                    }
                    if (ctor) parts.add(sp("P0"));
                    for (String w : writes) parts.add(sp("P" + paramIndex(w)));
                    if (parts.isEmpty()) o.line(".ok ()" + tail);
                    else if (parts.size() == 1) o.line(".ok " + parts.get(0) + tail);
                    else o.line(".ok (" + String.join(", ", parts) + ")" + tail);
                }
                case "call" -> emitCall(s, s, null, tail, n, c, o);
                case "assign" -> {
                    String x0 = (String) x.get("local");
                    Object v = x.get("value");
                    // M6-T4c reviewer step on F3's text (replacing the M6-T4b reviewer step's stop): docs/naming.md "Projection" at `assign` with
                    // `narrow: true`, "Injection" at an ordinary flow of a class into an ancestor node, each the statement's value ("the
                    // assignment lines are"); a flow of one class into a local of another class that is no local's value has no spelling in the text
                    String xt = types.get(x0);
                    boolean narrowing = Boolean.TRUE.equals(x.get("narrow"));
                    if (narrowing && !(isLoadOf(v, "local") && isClassType(types.get(placeLocal(m(v).get("place")))) && isClassType(xt)))
                        throw new IllegalStateException(id + ": a narrowing assign whose value is no class local's: " + s);
                    if (isCall(v)) { emitCall(s, v, x0, tail, n, c, o); return; }
                    switch (k(v)) {
                        case "load" -> {
                            Object p = m(v).get("place");
                            if (!k(p).equals("local") && isClassType(xt) && !k(p).equals("static")) {
                                String ft = k(p).equals("field") ? fieldType((String) m(p).get("class"), (String) m(p).get("name")) : types.get(placeLocal(m(p).get("array"))).substring(1);
                                if (!ft.equals(xt)) throw new IllegalStateException(id + ": a read of " + ft + " into a local of " + xt + ": naming gives a flow into a node only as a local's value");
                            }
                            switch (k(p)) {
                                case "local" -> {
                                    String y = placeLocal(p), yt = types.get(y);
                                    if (narrowing) o.line(letOf(x0, "Proj", leanType(xt)) + project(yt, xt, sp(y)) + tail);
                                    else if (isClassType(yt) && isClassType(xt) && !yt.equals(xt)) o.line(letOf(x0, "Inj", leanType(xt)) + inject(yt, xt, sp(y)) + tail);
                                    else o.line("let " + sp(x0) + " := " + sp(y) + tail);
                                }
                                case "static" -> {   // M5-T1c reviewer step: "uses the field declaration as a scalar or binds the reference path (S(F)) to the rooted constant"
                                    Map<String, Object> f = m(p);
                                    String read = Reemit.constRead((String) f.get("class"), (String) f.get("name"), (String) f.get("type"));
                                    if (alt("constsNoWiden")) read = read.replaceFirst("^_root_\\.Java\\.of[A-Za-z]+ ", "");   // review/M5-T1c's probe: a narrow scalar read at its boundary type
                                    o.line("let " + sp(x0) + " := " + read + tail);
                                    tick(((String) f.get("type")).startsWith("[") ? "static: an array constant, the snapshot" : "static: a scalar at the access width");
                                }
                                case "elem" -> {
                                    String a = placeLocal(m(p).get("array"));
                                    String A = at(s, a, n, o, tail);
                                    String i = render(m(p).get("index"), o, tail, true);
                                    o.line("let " + sp(x0) + " ← _root_.Java." + elemLetter(types.get(a)) + "aload " + A + " " + i + tail);
                                }
                                case "field" -> {
                                    String b0 = placeLocal(m(p).get("base"));
                                    String ft = fieldType((String) m(p).get("class"), (String) m(p).get("name"));
                                    String B = at(s, b0, n, o, tail);
                                    o.line("let " + sp(x0) + " ← _root_.Java." + fieldOp("getfield", ft) + " " + B + " (fun c => c." + fieldName((String) m(p).get("name")) + ")" + tail);
                                    tick(isNarrow(ft) ? "field read: a narrow field (getfield" + ft + ")" : "field read: getfield");
                                }
                                default -> throw new IllegalStateException(k(p));
                            }
                        }
                        case "newarray" -> {
                            String len = render(m(v).get("length"), o, tail, true);
                            String t = n.name("arr");
                            o.line("let " + t + " ← _root_.Java.newarray" + leafLetter((String) m(v).get("type")) + " " + len + tail);
                            if (e != null && e.alloc != null && roots.contains(e.alloc)) o.line("let " + sp(e.alloc) + " := _root_.Option.some " + t + tail);
                            o.line("let " + sp(x0) + " := _root_.Option.some " + t + tail);
                        }
                        case "multianewarray" -> {
                            List<String> ns = new ArrayList<>();
                            for (Object ln : arr(v, "lengths")) ns.add(render(ln, o, tail, true));
                            String t = n.name("arr");
                            String ty = (String) m(v).get("type");
                            o.line("let " + t + " : _root_.JArray " + paren(leanType(ty.substring(1))) + " ← _root_.Java.multianewarray" + leafLetter(ty) + " " + ns.get(0) + " [" + String.join(", ", ns.subList(1, ns.size())) + "]" + tail);
                            if (e != null && e.alloc != null && roots.contains(e.alloc)) o.line("let " + sp(e.alloc) + " := _root_.Option.some " + t + tail);
                            o.line("let " + sp(x0) + " := _root_.Option.some " + t + tail);
                        }
                        case "new" -> {
                            String z = "_root_.Option.some _root_." + zeroName((String) m(v).get("class"));
                            boolean kept = e != null && e.alloc != null && roots.contains(e.alloc);
                            if (kept) o.line("let " + sp(e.alloc) + " := " + z + tail);
                            else if (alt("newAlways") && e != null && e.alloc != null) o.line("let «#" + e.alloc + "» := " + z + tail);
                            else tick("new: a root that nothing reaches, no variable");
                            o.line("let " + sp(x0) + " := " + z + tail);
                            tick("new: the zero object");
                        }
                        default -> {
                            // M6-T4c reviewer step on F3's text: `null` into a class local of a type other than the constant's is no line of the text
                            if (k(v).equals("const") && isClassType(xt) && !xt.equals(m(v).get("type"))) throw new IllegalStateException(id + ": null of " + m(v).get("type") + " into a local of " + xt);
                            String r = render(v, o, tail, false);
                            o.line((k(v).equals("test") ? letOf(x0, "Test", "_root_.JInt") : "let " + sp(x0) + " := ") + r + tail);
                        }
                    }
                }
                case "store" -> {
                    Object p = x.get("place");
                    Object v = x.get("value");
                    boolean elem = k(p).equals("elem");
                    String base0 = placeLocal(elem ? m(p).get("array") : m(p).get("base"));
                    Binding b = e == null ? null : path(e.bind.get(base0));
                    String ft = elem ? types.get(base0).substring(1) : fieldType((String) m(p).get("class"), (String) m(p).get("name"));
                    boolean refSlot = isRefType(ft);
                    // the operands of the operation, rendered after the place's path (writeAt calls this once the path is read) and before
                    // the operation's line; a copy reads the value's path after the slot's (-Dalt=copyValueFirst: before)
                    String[] pre = new String[1];
                    if (refSlot && isLoadOf(v, "local") && e != null && "copy".equals(e.move) && alt("copyValueFirst")) pre[0] = atUse(s, placeLocal(m(v).get("place")), n, o, tail);
                    java.util.function.Supplier<String[]> operands = () -> {
                        String idx = elem ? render(m(p).get("index"), o, tail, true) : null;
                        String val;
                        if (refSlot && isLoadOf(v, "local")) {   // a `const null` into a slot is the expression (review/M3-T3a/NullFlow)
                            String t = placeLocal(m(v).get("place"));
                            Binding vb = e == null ? null : use(e.bind.get(t));
                            if (e == null || b == null || b.isNull) val = sp(t);
                            else if ("copy".equals(e.move)) { val = pre[0] != null ? pre[0] : atUse(s, t, n, o, tail); tick("store: a copy of a value-class object"); }
                            else if (e.move != null && vb != null && vb.maybe()) {
                                // M6-T1c reviewer step (F2): a move of M((A(s))) (5.0: "move on a non-null execution, null store otherwise"): the
                                // move's operand «#A<n>» is ⟦t⟧ for t at the bare root (A(s)) ("A path with no step is the root's variable itself"),
                                // so E2's line stands in its place
                                if (!vb.root.equals(e.move) || !vb.steps.isEmpty()) throw new IllegalStateException(id + ": a move of " + e.move + " with the value bound to M(" + vb.root + " " + vb.steps + ")");
                                val = maybeLine(vb, t, n, o, tail);
                                tick("store: a move of M(A(s)), E2's maybe line");
                            }
                            else if (e.move != null) { val = sp(e.move); tick("store: a move of a fresh root"); }
                            else throw new IllegalStateException("a store of a reference that is neither a move nor a copy: " + s);
                            // M6-T4e reviewer step on F1's text: "Ordinary class ... field stores inject at their declared boundary" (a move's
                            // operand is its root's tree, of the root's type)
                            String from = e != null && b != null && !b.isNull && e.move != null && !"copy".equals(e.move) && val.equals(sp(e.move)) ? rootType(e.move) : types.get(t);
                            if (!elem) val = boundary(from, ft, val, true);
                            else if (!from.equals(ft) && (treeClass(from) || treeClass(ft))) throw new IllegalStateException(id + ": an element store of " + from + " into " + ft + ": no spelling in the text");
                        } else {
                            val = render(v, o, tail, true);
                            if (refSlot && k(v).equals("const") && !elem) val = boundaryNull((String) m(v).get("type"), ft, val, true);
                        }
                        return new String[] {idx, val};
                    };
                    if (b == null || b.isNull) {
                        // unreachable, or no usable path: "written over the local's own value, typed and never run, and it reads and writes no root";
                        // the operation's temporary is numbered and its value dropped (`let _ ←`, the M3 goldens: review/M3-T1a/Nulls line 117)
                        String[] ops = operands.get();
                        n.name(elem ? "arr" : "obj");
                        if (elem) o.line("let _ ← _root_.Java." + elemLetter(types.get(base0)) + "astore " + sp(base0) + " " + ops[0] + " " + ops[1] + tail);
                        else o.line("let _ ← _root_.Java." + fieldOp("putfield", ft) + " " + sp(base0) + " (fun c v => { c with " + fieldName((String) m(p).get("name")) + " := v }) " + ops[1] + tail);
                        tick("store: unreachable, over the local's own value");
                        return;
                    }
                    // M6-T4e reviewer step on F1's text: a store through a path with a node on it reads the view, applies the operation and
                    // reconstructs the root ("an update reconstructs the same constructor at every ancestor with the changed child")
                    boolean sum = nodeOnPath(b);
                    if (!sum) concreteView(b, types.get(base0));
                    if (elem) {
                        java.util.function.Function<String, String> op = parent -> { String[] ops = operands.get(); return "_root_.Java." + elemLetter(types.get(base0)) + "astore " + parent + " " + ops[0] + " " + ops[1]; };
                        if (sum) writeSum(b, types.get(base0), op, "arr", n, o, tail); else writeAt(b, op, "arr", n, o, tail, b.steps.size());
                    } else {
                        String fn = fieldName((String) m(p).get("name"));
                        java.util.function.Function<String, String> op = parent -> { String[] ops = operands.get(); return "_root_.Java." + fieldOp("putfield", ft) + " " + parent + " (fun c v => { c with " + fn + " := v }) " + ops[1]; };
                        if (sum) writeSum(b, types.get(base0), op, "obj", n, o, tail); else writeAt(b, op, "obj", n, o, tail, b.steps.size());
                        tick(isNarrow(ft) ? "field store: a narrow field (putfield" + ft + ")" : "field store: putfield");
                    }
                }
                default -> throw new IllegalStateException(k(s));
            }
        }

        void emitBreak(int label, Ctx c, Out o) {
            Cont k = c.labelCont.get(label);
            if (k != null) emitCont(k, c, o);
            else if (c.region.kind.equals("loop") && c.region.id == label) emitCont(new ExitK(c.region, Exit.NORMAL, null, "", null, null), c, o);
            else emitCont(new ExitK(c.region, Exit.brk(label), null, "", null, null), c, o);
        }
        void emitContinue(int label, Ctx c, Out o) {
            if (c.region.kind.equals("loop") && c.region.id == label) emitCont(new Repeat(c.region), c, o);
            else emitCont(new ExitK(c.region, Exit.cont(label), null, "", null, null), c, o);
        }

        /**
         * "Calls": the arguments (a narrow one converted, a reference one read at its path), the components of the callee's result
         * and the three ways a call binds them, the write-backs that read their paths again, the unreachable call, the constructor.
         */
        void emitCall(Object stmt, Object call, String local, String tail, Namer n, Ctx c, Out o) {
            String target = (String) m(call).get("target");
            MethodEmitter callee = doc.methods.get(target);
            // M5-T2c reviewer step: a call of an admitted JDK row (ir-spec 7.2) has no function of the package; naming.md "Calls and imports":
            // `_root_.Jdk.<Class>.<model>` with the existing call forms, the descriptor's parameter types (arraycopy's two arrays of the
            // one type E2 gave, the type of the argument's local), a narrow argument converted, an array read at its path, a void writer
            // handing back its updated array alone (fill: the array, arraycopy: the destination), copyOf's fresh array as its result
            boolean jdk = callee == null && doc.jdk(target);
            if (callee == null && !jdk) throw new IllegalStateException("call of a method with no function: " + target);
            Entry e = res.get(stmt);
            List<Object> argExprs = arr(call, "args");
            List<String> jdkParams = new ArrayList<>();
            if (jdk) {
                jdkParams.addAll(Reemit.descriptorParams(target));
                if (target.startsWith("java.lang.System#arraycopy(")) {
                    String t = types.get(placeLocal(m(argExprs.get(0)).get("place")));
                    jdkParams.set(0, t);
                    jdkParams.set(2, t);
                }
            }
            // the steps of the divisions of the arguments, then the path lines of the reference arguments, argument by argument
            List<String> as = new ArrayList<>();
            List<Binding> argBindings = new ArrayList<>();
            for (int i = 0; i < argExprs.size(); i++) {
                Object a = argExprs.get(i);
                String pt = jdk ? jdkParams.get(i) : (String) m(callee.params().get(i)).get("type");
                if (isRefType(pt)) { argBindings.add(e == null ? null : use(e.callArgs.get(i))); as.add(null); }
                else {
                    argBindings.add(null);
                    String r = render(a, o, tail, true);
                    if (isNarrow(pt)) { r = "(_root_.Java.to" + narrowName(pt) + " " + r + ")"; tick("call: a narrow argument converted (to" + narrowName(pt) + ")"); }
                    as.add(r);
                }
            }
            for (int i = 0; i < argExprs.size(); i++) {
                if (as.get(i) != null) continue;
                Object a = argExprs.get(i);
                // M6-T4e reviewer step on F1's text: a class argument of another class is injected at the callee's declared parameter, with
                // the further pair ("a call argument"); a null constant crossing unequal class types is `((_root_.Option.none : T))`
                String pt = jdk ? jdkParams.get(i) : (String) m(callee.params().get(i)).get("type");
                if (k(a).equals("const")) { as.set(i, boundaryNull((String) m(a).get("type"), pt, renderInto(a, new ArrayList<>(), true), true)); continue; }
                String xl = placeLocal(m(a).get("place"));
                as.set(i, boundary(types.get(xl), pt, atUse(stmt, xl, n, o, tail), true));   // M6-T1c reviewer step (F2): an M(p) argument is E2's maybe line
                tick("call: a reference argument read at its path");
            }
            StringBuilder sb = new StringBuilder(jdk ? "_root_." + Reemit.jdkModel(target) : ref(c, callee.methodRegion.fn));
            for (String a : as) sb.append(' ').append(a);
            if (!jdk && callee.unitParam) sb.append(" ()");
            String f = sb.toString();
            String retType = jdk ? target.substring(target.indexOf(')') + 1) : callee.retType;
            List<Integer> written = jdk ? jdkWritten(target) : callee.writtenPositions();
            boolean value = jdk ? !retType.equals("V") : callee.hasValue();
            boolean narrow = value && isNarrow(retType);
            boolean refResult = value && isRefType(retType);
            // M6-T4c reviewer step on F3's text: naming gives a flow into a node only as a local's value ("the assignment lines are")
            if (local != null && value && isClassType(retType) && !retType.equals(types.get(local))) throw new IllegalStateException(id + ": a result of " + retType + " into a local of " + types.get(local) + ": no spelling in the text");
            if (jdk) tick("call: a JDK model (" + Reemit.jdkModel(target) + ")");
            String keptRoot = e != null && e.alloc != null && roots.contains(e.alloc) ? e.alloc : null;
            if (written.isEmpty()) {
                if (local == null || !value) { o.line("let _ ← " + f + tail); tick("call: nothing to bind (let _)"); return; }
                if (narrow) {
                    String b = n.name("b");
                    o.line("let " + b + " ← " + f + tail);
                    o.line("let " + sp(local) + " := _root_.Java.of" + narrowName(retType) + " " + b + tail);
                    tick("call: a narrow result (bN, of" + narrowName(retType) + ")");
                } else o.line("let " + sp(local) + " ← " + f + tail);
                if (refResult && keptRoot != null) { o.line("let " + sp(keptRoot) + " := " + sp(local) + tail); tick("call: a reference result with a kept root (case 2)"); }
                return;
            }
            // case 3: the components bound together, then the write-backs, then the use of the result
            List<String> binders = new ArrayList<>();
            String resName = null;
            if (value) { if (local != null) { resName = n.name("res"); binders.add(resName); } else binders.add("_"); }
            List<String> wbs = new ArrayList<>();
            for (int i : written) { if (e == null) { wbs.add("_"); binders.add("_"); } else { String w = n.name("wb"); wbs.add(w); binders.add(w); } }
            if (alt("wbDirect") && e != null && binders.size() == 1 && resName == null) {
                Binding p = argBindings.get(written.get(0));
                if (p != null && p.bare()) { o.line("let " + sp(p.root) + " ← " + f + tail); return; }
            }
            o.line("let " + (binders.size() == 1 ? binders.get(0) : "(" + String.join(", ", binders) + ")") + " ← " + f + tail);
            tick(!jdk && callee.ctor ? "call: a constructor (case 3)" : "call: a callee that writes parameters (case 3)");
            if (e == null) { tick("call: unreachable, `_` for each tree, no write-back"); }
            else {
                for (int j = 0; j < written.size(); j++) {
                    Binding p = writeBackTo(argBindings.get(written.get(j)));
                    String w = wbs.get(j);
                    if (p == null || p.isNull) throw new IllegalStateException("a write-back to an argument with no path: " + stmt);
                    if (isStaticRoot(p.root)) throw new IllegalStateException(id + ": a write-back to S(F) (the checker accepts none: docs/ownership.md section 6)");
                    // M6-T4e reviewer step on F1's text: the caller local's checked view and the callee's declared parameter type ("A call's
                    // written result is projected from its declared parameter type back to its caller local's checked view")
                    String xl = placeLocal(m(argExprs.get(written.get(j))).get("place"));
                    String pt = jdk ? jdkParams.get(written.get(j)) : (String) m(callee.params().get(written.get(j))).get("type");
                    if (p.maybe() && !alt("wbUnconditional")) maybeWriteBack(p, xl, w, types.get(xl), pt, n, o, tail);
                    else writeBack(p, w, types.get(xl), pt, n, o, tail);
                }
            }
            if (resName != null) {
                if (narrow) o.line("let " + sp(local) + " := _root_.Java.of" + narrowName(retType) + " " + resName + tail);
                else o.line("let " + sp(local) + " := " + resName + tail);
                if (refResult && keptRoot != null) { o.line("let " + sp(keptRoot) + " := " + resName + tail); tick("call: a reference result with a kept root (case 3)"); }
            }
        }
        /** M6-T4e reviewer step on F1's text: the written result `w` of the declared parameter type, as the caller's view (the projection's inline spelling; none at equal types). */
        String projectBack(String ptype, String view, String w) {
            if (ptype == null || view == null || ptype.equals(view) || !isClassType(ptype) || !isClassType(view) || !(treeClass(ptype) || treeClass(view))) return w;
            tick("write-back: the written result projected back to the caller's view");
            return project(ptype, view, w);
        }
        /** "Calls", case 3: the write-back of the tree `w` to the argument's path `p`: `let R := w` for the bare root, else the replacement along the path. */
        void writeBack(Binding p, String w, String view, String ptype, Namer n, Out o, String tail) {
            // M6-T4e reviewer step on F1's text, "After a call": "A call's written result is projected from its declared parameter type back
            // to its caller local's checked view before reconstructing that view's path"
            String wv = projectBack(ptype, view, w);
            if (nodeOnPath(p)) {
                // M6-T4e reviewer step after F2's repair: "For each written argument in callee parameter order, reconstruct from that
                // projected written result using the root after all earlier write-backs. There is no separate full read of the argument's
                // path after the call. For a path containing a node, evaluate its index-expression steps in path order, then emit the
                // reconstruction with a fresh helper table, starting at the scope's next free `view` number." Readings the text rules out:
                // -Dalt=f2Reread (F1's text: the full read of the path again first, its result unused), -Dalt=f2RereadNumbers (that read's
                // numbers reserved, no line written); since round 2, -Dalt=f2IndexReuse (the argument read's index texts reused, no
                // index expression evaluated again after the call: the same text but where an index holds a division's step)
                List<String> ix = alt("f2IndexReuse") && readIx.containsKey(p) ? readIx.get(p) : indexTexts(p, o, tail);
                if (alt("f2Reread") || alt("f2RereadNumbers")) {
                    String r = n.name("view");
                    SumPath rd = new SumPath(p, view, false, null, ix, n);
                    String h = rd.visit(rootType(p.root), 0);
                    if (alt("f2Reread")) o.line("let " + r + " ← (" + rd.helpers() + h + " " + rootArg(p) + ")" + tail);
                }
                sumRecon(p, view, wv, ix, n, o, tail);
                tick("write-back: a path through a node, the reconstruction alone (no read again)");
                return;
            }
            // "For a node-free path, M4's write-back reads only down to the last parent, even when the caller local is a class of a closed
            // tree. The projected written result used as the last `putfield` or `aastore` value is its complete typed expression above,
            // **without a further pair** of argument parentheses. If the local's view differs from the path's declared final type, convert
            // the replacement back to that type; this conversion takes the further argument pair, as in the earlier concrete reconstruction.
            // There is no read of the old final child for either conversion. An empty path simply rebinds its root to the converted
            // replacement." Readings the text rules out: -Dalt=f2LeafReread (the product before 1df073a30: a tree class's local reads its
            // whole path again, unused, before M4's write-back), -Dalt=f2ProjParens (the projected value stored with a further pair)
            List<String> ts = declaredTypes(p);
            String end = ts.get(ts.size() - 1), value = wv;
            if (view != null && !view.equals(end) && isClassType(view) && (treeClass(end) || treeClass(view))) {
                value = convert(view, end, wv);
                if (!p.bare()) value = "(" + value + ")";
                tick("write-back: a node-free path, the replacement converted back to the declared type");
            } else if (!wv.equals(w) && !p.bare() && alt("f2ProjParens")) value = "(" + wv + ")";
            if (p.bare()) { o.line("let " + sp(p.root) + " := " + value + tail); tick("write-back: the bare root"); return; }
            if (alt("f2LeafReread") && treeClass(view)) readPath(p, n, o, tail, p.steps.size());
            int d = p.steps.size() - 1;
            Step last = p.steps.get(d);
            tick(wv.equals(w) ? "write-back: a path with steps, read down to the last parent" : "write-back: a path with steps, the projected written result stored");
            String stored = value;
            if (last.field) writeAt(p, parent -> "_root_.Java.putfield " + parent + " (fun c v => { c with " + fieldName(last.name) + " := v }) " + stored, "obj", n, o, tail, d);
            else writeAt(p, parent -> "_root_.Java.aastore " + parent + " " + render(last.expr, o, tail, true) + " " + stored, "arr", n, o, tail, d);
        }
        /**
         * M6-T1c reviewer step (F5): docs/naming.md, "Calls", "A maybe-null argument's write-back (M6, E2)": "For a call argument `x` bound to
         * `M(p)`, with root variable `R`, let `S₁`, …, `Sₘ` be the ordinary write-back lines above, including the final rebinding of `R`. Write
         * `let R ← if _root_.Java.isnull x then .ok R else (do S₁; …; Sₘ; .ok R)`. ... The whole conditional has the call's source-line comment,
         * when present; the lines inside its `do` have none." The lines Sᵢ are {@link #writeBack}'s, numbered by the statement's namer as there.
         * Other readings, for the power checks (each one the text excludes): -Dalt=wbRootTest, the test on the root's variable instead of the
         * argument's snapshot; -Dalt=wbOutside, the reads down the path before the conditional, outside the `do` (only the present arm reads the
         * path); -Dalt=wbUnconditional, the ordinary write-back of case 3 with no conditional (the reading before E2).
         */
        void maybeWriteBack(Binding p, String x, String w, String view, String ptype, Namer n, Out o, String tail) {
            String r = sp(p.root);
            Out inner = new Out();
            if (alt("wbOutside") && !p.bare()) {
                // the path's reads (down to the last parent) on the outer lines, the rest inside: the parent's variable is the last read's
                Out outer = new Out();
                writeBack(p, w, view, ptype, n, outer, tail);
                List<String> ls = new ArrayList<>(List.of(outer.sb.toString().split("\n")));
                int reads = 0;
                for (String line : ls) if (line.contains(" ← _root_.Java.getfield ") || line.contains(" ← _root_.Java.aaload ")) reads++; else break;
                for (int i = 0; i < reads; i++) o.line(ls.get(i));
                for (int i = reads; i < ls.size(); i++) inner.line(ls.get(i).endsWith(tail) && !tail.isEmpty() ? ls.get(i).substring(0, ls.get(i).length() - tail.length()) : ls.get(i));
            } else writeBack(p, w, view, ptype, n, inner, "");
            StringBuilder sb = new StringBuilder("let ").append(r).append(" ← if _root_.Java.isnull ").append(alt("wbRootTest") ? r : sp(x))
                .append(" then .ok ").append(r).append(" else (do ");
            for (String line : inner.sb.toString().split("\n")) if (!line.isEmpty()) sb.append(line).append("; ");
            sb.append(".ok ").append(r).append(")");
            o.line(sb + tail);
            tick(p.bare() ? "write-back: an M(p) argument, the conditional (the bare root)" : "write-back: an M(p) argument, the conditional (a path with steps)");
        }
        static String narrowName(String t) { return switch (t) { case "Z" -> "Bool"; case "B" -> "Byte"; case "S" -> "Short"; case "C" -> "Char"; default -> throw new IllegalStateException(t); }; }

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

        /** `.ok (components, the result's components, tag)` at an exit of the region. */
        void emitExit(ExitK e, Ctx c, Out o) {
            Region r = e.r();
            int tag = r.exits.indexOf(e.e());
            if (tag < 0) throw new IllegalStateException(r.kind + " " + r.id + " has no exit " + e.e());
            Set<String> liveThere = liveAtExitTarget(r, e.e());
            List<String> parts = new ArrayList<>();
            for (String v : r.components) parts.add(liveThere.contains(v) ? sp(v) : dummy(types.get(v)));
            String tail = "";
            if (r.hasRet && hasValue()) {
                if (e.e().equals(Exit.RETURN)) {
                    if (e.retStmt() == null) parts.add(e.retBinder());   // a called region's return exit, passed along
                    else {
                        Object v = e.retValue(), stmt = e.retStmt();
                        tail = e.retLine() == null ? "" : e.retLine();
                        Namer saved = cur;
                        Namer n = new Namer(stmt, false);
                        cur = n;
                        try {
                            boolean sole = parts.isEmpty() && !r.hasTag;   // M6-T4e reviewer step on F1's text: an injection at the declared result
                            if (isLoadOf(v, "local") && isRefType(types.get(placeLocal(m(v).get("place"))))) {
                                String y = placeLocal(m(v).get("place"));
                                parts.add(boundary(types.get(y), retType, atUse(stmt, y, n, o, tail), sole));
                            }
                            else {
                                String rv = render(v, o, tail, sole);
                                if (k(v).equals("const") && isClassType(retType)) rv = boundaryNull((String) m(v).get("type"), retType, rv, sole);
                                parts.add(rv);
                            }
                        } finally { cur = saved; }
                    }
                } else parts.add(dummy(retType));
            } else if (r.hasRet && e.e().equals(Exit.RETURN) && e.retStmt() != null) tail = e.retLine() == null ? "" : e.retLine();
            if (r.hasTag) parts.add(Integer.toString(tag));
            if (parts.isEmpty()) o.line(".ok ()" + tail);
            else if (parts.size() == 1) o.line(".ok " + parts.get(0) + tail);
            else o.line(".ok (" + String.join(", ", parts) + ")" + tail);
        }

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
                    if (cases.isEmpty()) { render(sel, o, tail, false); selText = null; }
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
                    if (r.hasRet && hasValue()) { ret = retNameOf.get(s); binders.add(ret); }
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

        void exitArm(Exit e, Cont k, String ret, Ctx c, Out o) {
            switch (e.kind()) {
                case "normal" -> emitCont(k, c, o);
                case "break" -> emitBreak(e.label(), c, o);
                case "continue" -> emitContinue(e.label(), c, o);
                default -> {
                    if (c.region.isMethod()) {
                        List<String> parts = new ArrayList<>();
                        if (ret != null) parts.add(ret);
                        if (ctor) parts.add(sp("P0"));
                        for (String w : writes) parts.add(sp("P" + paramIndex(w)));
                        o.line(".ok " + (parts.isEmpty() ? "()" : parts.size() == 1 ? parts.get(0) : "(" + String.join(", ", parts) + ")"));
                    }
                    else emitCont(new ExitK(c.region, Exit.RETURN, null, "", ret, null), c, o);
                }
            }
        }

        void elseText(Exit e, Cont k, String ret, Ctx c, Out o) {
            Out sub = new Out(); sub.indent = o.indent + 1;
            exitArm(e, k, ret, c, sub);
            writeElse(sub, o);
        }
        void arm(List<Object> list, Cont k, Ctx c, Out o) { o.indent++; emitList(list, 0, k, c, o); o.indent--; }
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
                StringBuilder sb = new StringBuilder();
                for (String line : text.split("\n", -1)) { if (line.isEmpty()) continue; sb.append(line.substring(2)).append('\n'); }
                String dedented = sb.toString();
                o.sb.append("  ".repeat(o.indent)).append("else ").append(dedented.substring(o.indent * 2));
            } else {
                o.line("else");
                o.sb.append(text);
            }
        }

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
                Set<String> has = new LinkedHashSet<>(c.region.isMethod() ? order.subList(0, params().size()) : c.region.params);
                if (c.region.isMethod()) for (String r : roots) if (r.startsWith("P") || ((maybeUses || alt("e3Always")) && r.startsWith("A"))) has.add(r);   // the method binds its parameters' roots first (and E3's placeholders)
                has.addAll(assigned(c.region.body));
                for (String v : orderAll) if (liveIn.contains(v) && has.contains(v)) jf.params.add(v);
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
            for (String v : orderAll) if (assignedInS.contains(v) && liveIn.contains(v)) ps.add(v);
            String name;
            do { name = "jp" + (++c.jpCounter[0]); } while (spelling.containsValue(name));
            StringBuilder ty = new StringBuilder(), binders = new StringBuilder();
            if (ps.isEmpty()) { ty.append("_root_.Unit → "); binders.append(" (_ : _root_.Unit)"); }
            for (String v : ps) { ty.append(leanTypeOf(v)).append(" → "); binders.append(" (").append(sp(v)).append(" : ").append(leanTypeOf(v)).append(')'); }
            o.line("let " + name + " : " + ty + resultType(c.region) + " := fun" + binders + " => do");
            o.indent++;
            emitCont(cont, c.inLocal(j), o);
            o.indent--;
            return new JumpJp(new Jp(name, true, ps, null, j));
        }

        final Map<Region, List<Fn>> joinFns = new HashMap<>();
        List<Fn> joinsOf(Region r) { return joinFns.computeIfAbsent(r, x -> new ArrayList<>()); }

        void emitFunction(Region r) {
            Fn fn = r.fn;
            Ctx c = new Ctx(r, fn, null, new int[] {0});
            Out o = new Out(); o.indent = 1;
            if (r.isMethod()) for (String root : roots) if (root.startsWith("P")) o.line("let " + sp(root) + " := " + sp(paramName(Integer.parseInt(root.substring(1)))));
            // M6-T1e reviewer step, E3 (docs/ownership.md section 9): "If a root variable A(s) is live at a join/loop head on a path that
            // did not run s, supply a none placeholder on that path." M6-T1c reviewer step (F5): docs/naming.md, "Roots and snapshots",
            // "Allocation-root placeholders (M6, E3)": "When the checker's resolution has an `M(p)` at any use in the method or its outlines,
            // the method starts every kept allocation root with `let «#A<n>» := (_root_.Option.none : T)`, where `T` is the root's Lean
            // reference type. These lines follow the parameter-root bindings, in allocation-number order, before the body, with no
            // source-line comment." (maybeUses: every entry of the resolution, the outlines' statements included; roots: A's by number.)
            // Other readings, for review/M3-T4a's power checks: -Dalt=e3Live, only a root that is live at the entry of the body (the
            // reading that supplies one where a path that did not run s needs it); -Dalt=e3Always, the placeholders in every method,
            // with or without an M(p); -Dalt=e3BodyOnly, an M(p) in an outline not counted (in facts()).
            if (r.isMethod() && (maybeUses || alt("e3Always"))) for (String root : roots) if (root.startsWith("A") && (!alt("e3Live") || liveAtEntry(root))) o.line("let " + sp(root) + " := " + dummy(rootType(root)));
            Cont end = r.isMethod() ? new MethodEnd() : r.kind.equals("loop") ? new Repeat(r) : new ExitK(r, Exit.NORMAL, null, "", null, null);
            emitList(r.body, 0, end, c, o);
            if (planning) return;
            fn.body = o.sb.toString();
            int np = params().size();
            if (r.isMethod()) fn.signature = "def " + fname + (unitParam ? " (_ : _root_.Unit)" : np == 0 ? "" : params(order.subList(0, np))) + " : " + resultType(r) + " := do";
            else fn.signature = "def " + fn.name + params(r.params) + " : " + resultType(r) + " := do";
        }
    }

    /** An exit of a region; a `return` inside the region carries its statement (`retStmt`), for the path of a returned reference; a called region's return exit passed along carries the binder of its value. */
    record ExitK(Region r, Exit e, Object retValue, String retLine, String retBinder, Object retStmt) implements Cont { }

    // ================================================================= the document

    @SuppressWarnings("unchecked")
    public Map<String, String> emit(Map<String, Object> document, Facts facts) {
        List<Map<String, Object>> methods = new ArrayList<>();
        for (Object x : l(document.get("methods"))) methods.add(m(x));
        Doc doc = new Doc();
        doc.facts = facts;
        for (Map<String, Object> mm : methods) doc.recorded.add((String) mm.get("id"));
        for (Object r : arr(document, "classes")) doc.records.put((String) m(r).get("name"), m(r));
        // names: overloads counted over every record, a constructor under the name `new`
        Map<String, Integer> count = new HashMap<>();
        for (Map<String, Object> mm : methods) count.merge(classAndName((String) mm.get("id")), 1, Integer::sum);
        Map<String, String> names = new LinkedHashMap<>();
        Set<String> rejected = new HashSet<>();
        Set<String> helpers = new HashSet<>();   // M6-T1c reviewer step (O1): marker methods in S* (Reemit.helperEntry), a function each, no registry entry
        List<Map<String, Object>> manifestEntries = new ArrayList<>();
        for (Map<String, Object> mm : methods) {
            if (mm.containsKey("refused")) continue;
            String id = (String) mm.get("id");
            Map<String, Object> entry = facts.manifest(id);
            manifestEntries.add(entry);
            boolean helper = !Reemit.OLD_MARKERS && Reemit.helperEntry(mm, entry);
            if ("REJECTED".equals(entry.get("status")) && !helper) { rejected.add(id); continue; }
            String name = functionName(id, count.get(classAndName(id)) > 1);   // "the ordinary naming rules on the full id and document"
            if (names.containsValue(name)) throw new IllegalStateException("two methods of the document would get the Lean name " + name);
            if (helper) {
                helpers.add(id);
                Map<String, Object> c = facts.callable(id);
                if (c == null) throw new IllegalStateException("the checker gives no callable information for the marker method " + id + ", in S* by its entry (docs/ownership.md 8 and 9)");
                if (!name.equals(c.get("lean"))) throw new IllegalStateException("the checker's callable information names " + c.get("lean") + " where the text gives " + name);
                tick("marker: a helper in S*, a function and no registry entry");
            } else if (!name.equals(entry.get("lean"))) throw new IllegalStateException("the manifest names " + entry.get("lean") + " where the text gives " + name);
            names.put(id, name);
        }
        // the text's S* (the accepted entries and the helpers) is the set the checker gives callable information for, when it says
        Set<String> cids = facts.callableIds();
        if (cids != null && !Reemit.OLD_MARKERS && !cids.equals(names.keySet())) {
            Set<String> a = new java.util.TreeSet<>(cids); a.removeAll(names.keySet());
            Set<String> b = new java.util.TreeSet<>(names.keySet()); b.removeAll(cids);
            throw new IllegalStateException("S* by the manifest's reasons (docs/ownership.md 8) differs from the checker's callable methods: only the checker's " + a + ", only the text's " + b);
        }
        base.setManifest(new ArrayList<>(manifestEntries));
        for (Map<String, Object> mm : methods) {
            if (mm.containsKey("refused") || rejected.contains(mm.get("id"))) continue;
            boolean helper = helpers.contains(mm.get("id"));
            MethodEmitter me = new MethodEmitter(doc, helper ? Reemit.withoutMarker(mm) : mm);   // "has no Lean parameter, Unit argument, root, local or return component"
            me.helper = helper;
            me.fname = names.get(me.id);
            doc.methods.put(me.id, me);
        }
        for (MethodEmitter me : doc.methods.values()) me.facts();
        for (MethodEmitter me : doc.methods.values()) me.analyse();
        for (MethodEmitter me : doc.methods.values()) {
            Region mr = me.methodRegion;
            mr.fn = new Fn(me, mr, me.fname, "-- " + Reemit.fourWordsInText(me.id) + " (" + me.compiler + ")", false);
            doc.list.add(mr.fn);
            for (Region r : me.regions()) { r.fn = new Fn(me, r, me.fname + "." + r.kind + r.id, "-- " + Reemit.fourWordsInText(me.id) + " " + r.kind + " " + r.id, false); doc.list.add(r.fn); }
        }
        for (int i = 0; i < doc.list.size(); i++) doc.list.get(i).index = i;
        for (MethodEmitter me : doc.methods.values()) {
            List<Region> rs = new ArrayList<>(); rs.add(me.methodRegion); rs.addAll(me.regions());
            for (Region r : rs) {
                List<Region> calledRegions = new ArrayList<>(); List<String> calledMethods = new ArrayList<>();
                me.calls(r.body, calledRegions, calledMethods);
                Set<Fn> succ = new LinkedHashSet<>();
                for (Region cr : calledRegions) succ.add(cr.fn);
                for (String t : calledMethods) { MethodEmitter cm = doc.methods.get(t); if (cm == null && doc.jdk(t)) continue; if (cm == null) throw new IllegalStateException("call of " + t + " which has no function"); succ.add(cm.methodRegion.fn); }
                if (r.repeats) succ.add(r.fn);
                List<Fn> ordered = new ArrayList<>(succ); ordered.sort((a, b) -> Integer.compare(a.index, b.index));
                r.fn.callees.addAll(ordered);
            }
        }
        for (List<Fn> scc : tarjan(doc.list)) if (scc.size() > 1 || scc.get(0).callees.contains(scc.get(0))) for (Fn f : scc) f.me.cycle.add(f.region);
        for (MethodEmitter me : doc.methods.values()) {
            Set<String> reserved = new HashSet<>();
            if (!me.cycle.isEmpty()) for (Fn f : doc.list) if (f.me.cycle.contains(f.region) && sameCycle(f, me)) reserved.add(f.name.substring(0, f.name.indexOf('.')));
            me.nameVariables(reserved);
            me.allocate(me.methodRegion.body);
        }
        List<Fn> order0 = postOrder(doc.list);
        for (MethodEmitter me : doc.methods.values()) { me.planning = true; me.resetTemps(); }
        for (Fn f : order0) f.me.emitFunction(f.region);
        for (MethodEmitter me : doc.methods.values()) { me.planning = false; me.plan(); me.resetTemps(); }
        for (Fn f : order0) f.me.emitFunction(f.region);
        List<Fn> full = new ArrayList<>();
        for (MethodEmitter me : doc.methods.values()) {
            full.add(me.methodRegion.fn);
            for (Region r : me.regions()) full.add(r.fn);
            List<Fn> js = new ArrayList<>();
            for (Region r : me.joinFns.keySet()) js.addAll(me.joinFns.get(r));
            js.sort((a, b) -> Integer.compare(joinNo(a), joinNo(b)));
            full.addAll(js);
        }
        for (int i = 0; i < full.size(); i++) full.get(i).index = i;
        for (Fn f : full) {
            f.callees.clear();
            Set<Fn> seen = new LinkedHashSet<>();
            List<String> lines = new ArrayList<>(List.of(f.body.split("\n", -1)));
            if (!lines.isEmpty() && lines.get(lines.size() - 1).isEmpty()) lines.remove(lines.size() - 1);
            for (String name : calleeOrder(lines, 0, lines.size(), 2)) seen.add(doc.byName.get(name));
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
        StringBuilder funs = new StringBuilder(base.funsHead(methods));
        for (var e : doc.blocks.entrySet()) {
            List<Fn> withJoins = e.getValue();
            boolean cyc = doc.blockIsCycle.get(e.getKey());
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
        List<String> structures = structureOrder(doc);
        out.put("Types", types(doc, structures));
        out.put("Consts", Reemit.consts(document, ALT));   // M5-T1c reviewer step: docs/naming.md, "Extracted constants" (Reemit.consts; the M1 text without one)
        out.put("Funs", funs.toString());
        out.put("Bridge", bridge(methods, names, doc, structures));
        Set<String> noEntry = new HashSet<>(rejected); noEntry.addAll(helpers);   // M6-T1c reviewer step (O1): no registry entry for a helper
        out.put("Main", main(methods, names, noEntry));
        return out;
    }

    // ================================================================= Types ("The structures")

    /**
     * "The structures come in the order of a depth-first search that starts at the records in the order of the document (ascending
     * name) and visits the classes of a record's fields in field order; a class is written when the search leaves it". The search
     * starts at every record and passes through any record (-Dalt=dfsStructuresOnly: starts at the value and owned classes and
     * visits those only).
     */
    List<String> structureOrder(Doc doc) {
        List<String> out = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        for (String name : doc.records.keySet()) {
            if (alt("dfsStructuresOnly") && !isStructure(doc, name)) continue;
            dfs(doc, name, seen, out);
        }
        return out;
    }
    boolean isStructure(Doc doc, String cls) { String tc = doc.facts.typeClass(cls); return tc.equals("value") || tc.equals("owned"); }
    void dfs(Doc doc, String cls, Set<String> seen, List<String> out) {
        if (!seen.add(cls)) return;
        Map<String, Object> rec = doc.records.get(cls);
        if (rec == null) return;
        if (alt("dfsStructuresOnly") && !isStructure(doc, cls)) return;
        for (Object f : arr(rec, "fields")) {
            String t = (String) m(f).get("type");
            // "visits the classes of a record's fields": a field of an array of a class (`[Ls/D;`, only an open class holds one) is of
            // an array type and names no class here (-Dalt=dfsArrayFields: the search goes through it to the element class)
            if (alt("dfsArrayFields")) while (t.startsWith("[")) t = t.substring(1);
            if (isClassType(t) && doc.records.containsKey(className(t))) dfs(doc, className(t), seen, out);
        }
        // M6-T4c reviewer step on F3's text, docs/naming.md "Closed class trees": "when it visits a node, after its field-type visits it
        // visits each of its variants in that order, and writes its inductive after their structures"; "A node that the checker makes open
        // has no inductive, and its other closed variants still have their structures" (a node: a marked record, review/M1-S1's Reemit.node;
        // "that order": the traversal through `permitted`, Reemit.variantsOf; typed or open: the checker's facts, as every class here)
        if (Reemit.node(rec)) for (String v : Reemit.variantsOf(doc.records, cls)) dfs(doc, v, seen, out);
        if (isStructure(doc, cls)) out.add(cls); else tick("types: a record that is no structure, passed by the search");
    }
    /** M6-T4c reviewer step on F3's text: a node of a closed tree (a marked record) that the checker types has its inductive, no structure, zero object or format. */
    static boolean isNode(Doc doc, String cls) { return Reemit.node(doc.records.get(cls)); }

    String fieldLeanType(String t) { return leanType(t); }
    String zeroOf(String t) {
        if (isRefType(t)) return "_root_.Option.none";
        return switch (t) { case "Z" -> "_root_.Bool.false"; case "B" -> "0#8"; case "S", "C" -> "0#16"; case "I" -> "0#32"; case "J" -> "0#64"; default -> throw new IllegalStateException("a field of type " + t + " in a structure"); };
    }

    String types(Doc doc, List<String> structures) {
        StringBuilder sb = new StringBuilder("import AchatesExec\n\n").append(Reemit.HEAD);
        if (structures.isEmpty()) { sb.append("-- Types is empty in M1; it will hold the structure of each accepted class (M3 and M4).\n"); return sb.toString(); }
        for (String cls : structures) {
            Map<String, Object> rec = doc.records.get(cls);
            sb.append("\n-- ").append(Reemit.commentText(cls)).append('\n');
            if (isNode(doc, cls)) {
                // "A node N gets `inductive N.«#T»`, with constructors `«#v0»`, `«#v1»`, …"; "Each case has one argument, the variant's
                // structure"; "Every node has the binary-name comment, its inductive, then a blank line" (the example `m6-tree`)
                // M12-T4c: `achates_node "<IR name>" N.«#T» ("<variant>" _root_.V.«#T»)…`; the macro declares the constructors «#v0», …
                sb.append("achates_node ").append(Reemit.stringLiteral(cls)).append(' ').append(structName(cls)).append('\n');
                List<String> vs = Reemit.variantsOf(doc.records, cls);
                for (String v : vs) sb.append("  (").append(Reemit.stringLiteral(v)).append(" _root_.").append(structName(v)).append(")\n");
                tick("types: a node's inductive (M6)");
                continue;
            }
            // M12-T4c: `achates_class "<IR name>" C.«#T»` with one binder `("<field>" : <type>[, <nullable>, <unsigned>])` per field record
            sb.append("achates_class ").append(Reemit.stringLiteral(cls)).append(' ').append(structName(cls)).append('\n');
            List<String> zeros = new ArrayList<>();
            Set<String> spellings = new HashSet<>();
            for (Object f : arr(rec, "fields")) {
                String fn = fieldName((String) m(f).get("name")), t = (String) m(f).get("type");
                if (!spellings.add(fn)) throw new IllegalStateException("two fields of " + cls + " get the spelling " + fn);
                sb.append("  (").append(Reemit.stringLiteral((String) m(f).get("name"))).append(" : ").append(fieldLeanType(t)).append(Reemit.binderFlags(m(f))).append(")\n");
                zeros.add(fn + " := " + zeroOf(t));
            }
            sb.append("\ndef ").append(zeroName(cls)).append(" : _root_.").append(structName(cls)).append(" :=\n");
            sb.append("  ").append(zeros.isEmpty() ? "{}" : "{ " + String.join(", ", zeros) + " }").append('\n');
            tick(zeros.isEmpty() ? "types: a class with no field" : "types: a structure");
        }
        return sb.toString();
    }

    // ================================================================= Bridge ("The entry and the registry", "The bridge for objects (M4)")

    /** The format of a type as a term: `(Bridge.Ty.fmt T)` for a type of M3, the class's `«#fmt»` for a class. */
    String format(String t) {
        if (isClassType(t)) return "_root_." + fmtName(className(t));
        return "(_root_.Bridge.Ty.fmt " + Reemit.formatType(t) + ")";
    }

    String bridge(List<Map<String, Object>> methods, Map<String, String> names, Doc doc, List<String> structures) {
        StringBuilder sb = new StringBuilder("import AchatesExec\nimport Funs\n\n").append(Reemit.HEAD);
        for (String cls : structures) {
            Map<String, Object> rec = doc.records.get(cls);
            if (isNode(doc, cls)) {
                // M6-T4e reviewer step before round 1: "No node has a zero object"; "From the approved promise v4 boundary extension it has
                // the node format below" (naming, "Node boundaries (promise v4)"; review/M1-S1's Reemit.nodeFormat; -Dalt=treeNoNodeFormat: none)
                if (!Reemit.treeAlt("treeNoNodeFormat")) { sb.append(Reemit.nodeFormat(doc.records, cls, this::leanClass)); tick("bridge: a node's format (M6-T4e)"); }
                continue;
            }
            sb.append("\n-- ").append(Reemit.commentText(cls)).append('\n');
            sb.append("def ").append(fmtName(cls)).append(" : _root_.Bridge.Fmt :=\n");
            sb.append("  _root_.Bridge.Fmt.obj \"").append(Reemit.fourWordsInText(cls)).append("\" _root_.").append(zeroName(cls));
            List<Object> fields = arr(rec, "fields");
            if (fields.isEmpty()) { sb.append(" []\n"); continue; }
            sb.append('\n');
            for (int i = 0; i < fields.size(); i++) {
                Map<String, Object> f = m(fields.get(i));
                String fn = fieldName((String) f.get("name"));
                sb.append("    ").append(i == 0 ? "[ " : ", ").append("⟨\"").append(Reemit.fourWordsInText((String) f.get("name"))).append("\", ").append(format((String) f.get("type")))
                  .append(", fun c => c.").append(fn).append(", fun c v => { c with ").append(fn).append(" := v }⟩\n");
            }
            sb.append("    ]\n");
        }
        for (Map<String, Object> mm : methods) {
            String id = (String) mm.get("id");
            MethodEmitter me = doc.methods.get(id);
            if (me == null || me.helper) continue;   // M6-T1c reviewer step (O1): "no registry adapter or entry for a marked method"
            sb.append(entry(me));
        }
        return sb.toString();
    }

    String entry(MethodEmitter me) {
        StringBuilder sb = new StringBuilder();
        sb.append("\n-- ").append(Reemit.fourWordsInText(me.id)).append(": one input line to one output line.\n");
        sb.append("def ").append(me.fname).append(".«#call» : _root_.Bridge.Entry :=\n");
        List<String> paramTypes = new ArrayList<>();
        for (Object p : me.params()) paramTypes.add((String) m(p).get("type"));
        List<String> inputs = me.ctor ? paramTypes.subList(1, paramTypes.size()) : paramTypes;   // a constructor's declared parameters only
        List<String> writtenTypes = new ArrayList<>();
        for (String w : me.writes) writtenTypes.add(me.types.get(w));   // M4-T4b round 1: a constructor's written declared parameters are in `post` too
        String retT = me.ctor ? paramTypes.get(0) : me.retType;
        boolean hasClass = paramTypes.stream().anyMatch(Reemit4::isClassType) || isClassType(retT) || me.ctor;
        boolean plain = !hasClass && List.of("Z", "I", "J", "V").contains(retT) && inputs.stream().allMatch(t -> List.of("Z", "I", "J").contains(t)) && writtenTypes.isEmpty();
        StringBuilder call = new StringBuilder("_root_.").append(me.fname);
        if (me.ctor) call.append(" (_root_.Option.some _root_.").append(zeroName(className(paramTypes.get(0)))).append(')');
        if (inputs.isEmpty() && me.unitParam) call.append(" ()");
        for (int i = 0; i < inputs.size(); i++) call.append(" «#a».").append("2.".repeat(i)).append('1');
        String binder = inputs.isEmpty() ? "_" : "«#a»";
        if (plain) {
            StringBuilder product = new StringBuilder();
            for (String t : inputs) product.append(leanType(t)).append(" × ");
            product.append("_root_.Unit");
            sb.append("  fun «#l» => _root_.Bridge.respond (fun (").append(binder).append(" : ").append(product).append(") => ").append(call).append(") «#l»\n");
            tick("bridge: respond");
        } else if (!hasClass) {
            List<String> tys = new ArrayList<>();
            for (String t : inputs) tys.add(Reemit.formatType(t));
            List<String> ws = new ArrayList<>();
            for (String t : writtenTypes) ws.add(Reemit.formatType(t));
            String list = "[" + String.join(", ", tys) + "]";
            String ret = retT.equals("V") ? "_root_.Option.none" : "(_root_.Option.some " + Reemit.formatType(retT) + ")";
            sb.append("  fun «#l» => _root_.Bridge.respondOn ").append(list).append(' ').append(ret).append(" [").append(String.join(", ", ws)).append("] (fun (").append(binder)
              .append(" : _root_.Bridge.Args ").append(list).append(") => ").append(call).append(") «#l»\n");
            tick("bridge: respondOn");
        } else {
            List<String> fs = new ArrayList<>();
            for (String t : inputs) fs.add(format(t));
            List<String> ws = new ArrayList<>();
            for (String t : writtenTypes) ws.add(format(t));
            String list = "[" + String.join(", ", fs) + "]";
            String ret = retT.equals("V") ? "_root_.Option.none" : "(_root_.Option.some " + format(retT) + ")";
            sb.append("  fun «#l» => _root_.Bridge.respondF ").append(list).append(' ').append(ret).append(" [").append(String.join(", ", ws)).append("] (fun (").append(binder)
              .append(" : _root_.Bridge.ArgsF ").append(list).append(") => ").append(call).append(") «#l»\n");
            tick(me.ctor ? "bridge: respondF, a constructor" : "bridge: respondF");
        }
        return sb.toString();
    }

    String main(List<Map<String, Object>> methods, Map<String, String> names, Set<String> rejected) {
        StringBuilder sb = new StringBuilder(Reemit.MAIN_IMPORTS).append(Reemit.HEAD);   // M12-T4: the seven-module Main
        sb.append("\ndef registry : _root_.List (_root_.String × _root_.Bridge.Entry) :=\n");
        boolean first = true;
        for (Map<String, Object> mm : methods) {
            String id = (String) mm.get("id");
            if (mm.containsKey("refused") || rejected.contains(id)) continue;
            sb.append(first ? "  [ " : "  , ").append("(\"").append(Reemit.fourWordsInText(id)).append("\", _root_.").append(names.get(id)).append(".«#call»)\n");
            first = false;
        }
        sb.append(first ? "  []\n" : "  ]\n");
        sb.append(Reemit.MAIN_DEF);
        return sb.toString();
    }

    // ================================================================= the order of definitions (Reemit3)

    static int indentOf(String line) { int i = 0; while (i < line.length() && line.charAt(i) == ' ') i++; return i; }
    static void namesIn(String line, List<String> out) {
        for (int i = 0; i < line.length(); i++) {
            if (line.charAt(i) == '\u0001') { int to = line.indexOf('\u0002', i); out.add(line.substring(i + 1, to)); i = to; }
        }
    }
    static final Pattern LOCAL_JOIN_DEF = Pattern.compile("let jp[0-9]+ : .* := fun .* => do");
    static List<String> calleeOrder(List<String> lines, int from, int to, int d) {
        List<String> out = new ArrayList<>();
        List<int[]> deferred = new ArrayList<>();
        int i = from;
        while (i < to) {
            String line = lines.get(i), content = contentOf(line);
            if (content.startsWith("if ")) {
                List<List<String>> arms = new ArrayList<>();
                while (true) {
                    int j = i + 1;
                    while (j < to && indentOf(lines.get(j)) > d) j++;
                    arms.add(calleeOrder(lines, i + 1, j, d + 2));
                    i = j;
                    if (i < to) { String c2 = contentOf(lines.get(i)); if (c2.startsWith("else if ") || c2.equals("else")) continue; }
                    break;
                }
                for (int a = arms.size() - 1; a >= 0; a--) out.addAll(arms.get(a));
            } else {
                namesIn(line, out);
                int j = i + 1;
                while (j < to && indentOf(lines.get(j)) > d) j++;
                if (j > i + 1) {
                    if (LOCAL_JOIN_DEF.matcher(content).matches()) deferred.add(new int[] {i + 1, j});
                    else out.addAll(calleeOrder(lines, i + 1, j, d + 2));
                }
                i = j;
            }
        }
        for (int x = deferred.size() - 1; x >= 0; x--) out.addAll(calleeOrder(lines, deferred.get(x)[0], deferred.get(x)[1], d + 2));
        return out;
    }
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
    static List<Fn> postOrder(List<Fn> list) { List<Fn> out = new ArrayList<>(); Set<Fn> seen = new HashSet<>(); for (Fn f : list) post(f, seen, out); return out; }
    static void post(Fn f, Set<Fn> seen, List<Fn> out) { if (!seen.add(f)) return; for (Fn g : f.callees) post(g, seen, out); out.add(f); }
    static int joinNo(Fn f) { return Integer.parseInt(f.name.substring(f.name.lastIndexOf("join") + 4)); }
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
}
