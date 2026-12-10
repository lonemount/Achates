package achates.own.fixpoint;

// Independent IR layout interpreter for FixpointCheck. This copy never writes a package.
// Keep its expansion rules synchronized with docs/notes/c2-t1w.md; the emitter checks its counts.


import achates.ir.Ir;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;

/**
 * What the emitter needs to know about the control flow of one method, computed from the structured IR alone
 * ({@code docs/ir-spec.md} section 4 is the meaning of the statements; {@code docs/naming.md}, "Control flow", is how the
 * emitter uses these sets).
 *
 * <p>A <em>variable</em> is a parameter or a local, numbered in the order of the method: parameters, then locals, then the roots of
 * the value model that the method reaches contents through ({@link ShapeHeap#roots}; M3). A set of variables is a {@link BitSet} that no
 * code changes once it is stored here. {@link #uses} and {@link #defs} say what a simple statement reads and assigns; a store reads and
 * assigns the root it writes, an allocation assigns the root it makes, and a {@code return} reads the roots of the written parameters.
 *
 * <ul>
 *   <li><b>Liveness</b> (backward): {@link #liveAfter} gives, for each statement of each array, the variables whose current
 *       value may be read after the statement completes normally; {@link #liveIn} the same before a loop or an outlined
 *       statement. A {@code break t} continues with {@link #brkLive}{@code [t]} and a {@code continue t} with
 *       {@link #contLive}{@code [t]}. A loop is solved by iterating its entry set from the empty set until nothing
 *       changes, the whole method at once, so the work is linear in the size of the method for each round and the rounds
 *       are few. The sets are the least solution: a variable is live only if some path reads it before it is assigned.
 *   <li><b>Written</b>: the variables that a statement may assign, anywhere inside it, in the body of an outline too.
 *   <li><b>Mentioned</b>: the variables it reads or assigns.
 * </ul>
 *
 * <p>The emitter takes {@code liveIn ∩ mentioned} as the parameters of the function it writes for a region, and
 * {@code live ∩ written} as the values that the function hands back; by rule V-USE-2 every variable that is live at a
 * point is assigned on every path to it, so each such variable has a value where the emitter reads it.
 */
final class ShapeFlow {
    final Ir.Lifted method;
    private final ShapeHeap heap;
    final List<String> vars = new ArrayList<>();
    final Map<String, Integer> index = new HashMap<>();
    final List<Ir.Type> types = new ArrayList<>();
    final Map<Integer, Ir.Outline> outlines = new HashMap<>();
    /** The ids {@code t} such that a {@code break t} occurs somewhere in the method (the body of an outline included). */
    private final BitSet broken = new BitSet();

    private final IdentityHashMap<List<Ir.Code>, BitSet[]> liveAfter = new IdentityHashMap<>();
    private final IdentityHashMap<Ir.Code, BitSet> liveIn = new IdentityHashMap<>();
    private BitSet[] brkLive;
    private BitSet[] contLive;
    private boolean changed;

    ShapeFlow(Ir.Lifted method, ShapeHeap heap) {
        this.method = method;
        this.heap = heap;
        for (Ir.Param p : method.ordinaryParams()) {
            add(p.name(), p.type());
        }
        for (Ir.Local l : method.locals()) {
            add(l.name(), l.type());
        }
        // The roots of the value model (docs/ownership.md section 2) are variables of the function, after the program's own.
        for (ShapeHeap.RootVar r : heap.roots) {
            add(r.name(), r.type());
        }
        for (Ir.Outline o : method.outlines()) {
            outlines.put(o.id(), o);
        }
        int labels = scanLabels(method.code());
        for (Ir.Outline o : method.outlines()) {
            labels = Math.max(labels, scanLabels(o.body()));
        }
        brkLive = new BitSet[labels];
        contLive = new BitSet[labels];
        for (int i = 0; i < labels; i++) {
            contLive[i] = new BitSet();
        }
        BitSet none = new BitSet();
        do {
            changed = false;
            analyzeArray(method.code(), none);
        } while (changed);
    }

    private void add(String name, Ir.Type type) {
        index.put(name, vars.size());
        vars.add(name);
        types.add(type);
    }

    /** The number of labels in {@code arr} (loops and blocks, outlines not entered), and notes the breaks. */
    private int scanLabels(List<Ir.Code> arr) {
        int labels = 0;
        for (Ir.Code c : arr) {
            switch (c) {
                case Ir.Loop l -> labels = Math.max(labels, Math.max(l.id() + 1, scanLabels(l.body())));
                case Ir.Block b -> labels = Math.max(labels, Math.max(b.id() + 1, scanLabels(b.body())));
                case Ir.If i -> labels = Math.max(labels, Math.max(scanLabels(i.then()), scanLabels(i.els())));
                case Ir.Switch s -> {
                    for (Ir.Case k : s.cases()) {
                        labels = Math.max(labels, scanLabels(k.body()));
                    }
                    labels = Math.max(labels, scanLabels(s.dflt()));
                }
                case Ir.Break b -> broken.set(b.target());
                default -> { }
            }
        }
        return labels;
    }

    // ---- variables ----

    int var(String name) {
        Integer i = index.get(name);
        if (i == null) {
            throw new IllegalStateException("internal: " + name + " is not a variable of " + method.id());
        }
        return i;
    }

    void reads(Ir.Expr e, BitSet into) {
        switch (e) {
            case Ir.Test t -> reads(t.arg(), into);
            case Ir.Const c -> { }
            case Ir.Load l -> {
                if (l.place() instanceof Ir.FieldPlace f) {
                    throw new IllegalStateException("internal: field reads are whole statements (V-HEAP-1)");
                }
                if (!(l.place() instanceof Ir.LocalPlace p)) {
                    throw new IllegalStateException("internal: " + method.id() + " reads an element inside an expression (V-HEAP-1 makes it a whole statement)");
                }
                into.set(var(p.name()));
            }
            case Ir.Unop u -> reads(u.arg(), into);
            case Ir.Conv c -> reads(c.arg(), into);
            case Ir.Binop b -> {
                reads(b.left(), into);
                reads(b.right(), into);
            }
            case Ir.Alen a -> into.set(var(ShapeHeap.local(a.array())));
            case Ir.NewArray n -> reads(n.length(), into);
            case Ir.MultiNewArray n -> n.lengths().forEach(x -> reads(x, into));
            case Ir.New n -> { }
        }
    }

    private BitSet reads(Ir.Expr e) {
        BitSet b = new BitSet();
        reads(e, b);
        return b;
    }

    private BitSet reads(Ir.Cond c) {
        BitSet b = new BitSet();
        switch (c) {
            case Ir.Cmp cmp -> {
                reads(cmp.left(), b);
                reads(cmp.right(), b);
            }
            case Ir.NullCmp n -> reads(n.arg(), b);
        }
        return b;
    }

    private BitSet reads(List<Ir.Expr> es) {
        BitSet b = new BitSet();
        for (Ir.Expr e : es) {
            reads(e, b);
        }
        return b;
    }

    private static BitSet union(BitSet a, BitSet b) {
        BitSet r = (BitSet) a.clone();
        r.or(b);
        return r;
    }

    private static BitSet minus(BitSet a, BitSet defs) {
        BitSet r = (BitSet) a.clone();
        r.andNot(defs);
        return r;
    }

    // ---- liveness ----

    /** The variables live after statement {@code i} of {@code arr} when it completes normally (the end of the array: the array's own). */
    BitSet liveAfter(List<Ir.Code> arr, int i) {
        BitSet[] t = liveAfter.get(arr);
        if (t == null) {
            throw new IllegalStateException("internal: no liveness for an array of " + method.id());
        }
        return t[i];
    }

    /** The variables live on entry to the loop or outlined statement {@code s}. */
    BitSet liveIn(Ir.Code s) {
        BitSet b = liveIn.get(s);
        if (b == null) {
            throw new IllegalStateException("internal: no liveness for a statement of " + method.id());
        }
        return b;
    }

    /** The variables live at the code that follows the loop or block {@code t}. */
    BitSet brkLive(int t) {
        return brkLive[t];
    }

    /** The variables live where the loop {@code t} starts its body. */
    BitSet contLive(int t) {
        return contLive[t];
    }

    private BitSet analyzeArray(List<Ir.Code> arr, BitSet normalOut) {
        BitSet[] table = new BitSet[arr.size()];
        BitSet cur = normalOut;
        for (int i = arr.size() - 1; i >= 0; i--) {
            table[i] = cur;
            cur = analyze(arr.get(i), cur);
        }
        liveAfter.put(arr, table);
        return cur;
    }

    private BitSet analyze(Ir.Code s, BitSet out) {
        return switch (s) {
            case Ir.If i -> {
                BitSet r = reads(i.cond());
                r.or(analyzeArray(i.then(), out));
                r.or(analyzeArray(i.els(), out));
                yield r;
            }
            case Ir.Switch sw -> {
                BitSet r = reads(sw.selector());
                for (Ir.Case k : sw.cases()) {
                    r.or(analyzeArray(k.body(), out));
                }
                r.or(analyzeArray(sw.dflt(), out));
                yield r;
            }
            case Ir.Loop l -> {
                brkLive[l.id()] = out;
                BitSet x = contLive[l.id()];
                BitSet in = analyzeArray(l.body(), x);
                BitSet grown = union(x, in);
                if (!grown.equals(x)) {
                    contLive[l.id()] = grown;
                    changed = true;
                }
                liveIn.put(l, contLive[l.id()]);
                yield contLive[l.id()];
            }
            case Ir.Block b -> {
                brkLive[b.id()] = out;
                yield analyzeArray(b.body(), out);
            }
            case Ir.Break b -> brkLive[b.target()];
            case Ir.Continue c -> contLive[c.target()];
            case Ir.Outlined o -> {
                BitSet in = analyzeArray(outlines.get(o.outline()).body(), out);
                liveIn.put(o, in);
                yield in;
            }
            // a return ends the run: only what it reads is live before it
            case Ir.Return r -> uses(s);
            case Ir.ReturnVoid r -> uses(s);
            case Ir.Throw t -> new BitSet();
            // a statement that completes normally: the variables live after it that it does not assign, and what it reads
            default -> union(minus(out, defs(s)), uses(s));
        };
    }

    // ---- what a statement reads and assigns ----

    /**
     * The variables that the simple statement {@code s} reads (a compound statement reads its condition or selector: {@link #analyze}).
     * Besides the locals of its expressions, a statement that follows a path reads the root's variable and the locals that the path's
     * expressions mention (they are read where the path is used, docs/ownership.md section 9), and a {@code return} reads the roots of the
     * written parameters: the function hands them back.
     */
    BitSet uses(Ir.Code s) {
        BitSet u = new BitSet();
        switch (s) {
            case Ir.Assign a -> {
                switch (a.value()) {
                    case Ir.Load l when l.place() instanceof Ir.ElemPlace e -> {
                        reads(e.index(), u);
                        access(s, ShapeHeap.local(e.array()), u);
                    }
                    case Ir.Load l when l.place() instanceof Ir.FieldPlace f -> access(s, ShapeHeap.local(f.base()), u);
                    case Ir.Load l when l.place() instanceof Ir.StaticPlace -> { } // a global constant reads no flow variable
                    default -> reads(a.value(), u);
                }
            }
            case Ir.Store st -> {
                if (st.place() instanceof Ir.ElemPlace e) reads(e.index(), u);
                access(s, ShapeHeap.base(st), u);
                if (st.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(heap.typeOf(p.name()))) {
                    heap.moved(s).filter(r -> heap.access(s, p.name()) instanceof ShapeHeap.Via).ifPresentOrElse(r -> u.set(var(r.name())), () -> access(s, p.name(), u));
                    if (heap.maybe(s, p.name())) u.set(var(p.name()));
                } else {
                    reads(st.value(), u);
                }
            }
            case Ir.CheckDivisor d -> reads(d.divisor(), u);
            case Ir.CheckNonNull c -> u.set(var(ShapeHeap.local(c.place())));
            case Ir.CheckIndex c -> {
                u.set(var(ShapeHeap.local(c.array())));
                reads(c.index(), u);
            }
            case Ir.CheckNewSize c -> reads(c.length(), u);
            case Ir.CallStmt c -> callUses(s, c.call(), u);
            case Ir.AssignCall c -> callUses(s, c.call(), u);
            case Ir.Throw t -> { }
            case Ir.Return r -> {
                if (r.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(heap.typeOf(p.name()))) {
                    access(s, p.name(), u);
                } else {
                    reads(r.value(), u);
                }
                heap.returned.forEach(w -> u.set(var(w.name())));
            }
            case Ir.ReturnVoid r -> heap.returned.forEach(w -> u.set(var(w.name())));
            default -> throw new IllegalStateException("internal: " + s.getClass().getSimpleName() + " is not a simple statement");
        }
        return u;
    }

    /** The variables that the simple statement {@code s} assigns: its local, and the roots it writes or makes. */
    BitSet defs(Ir.Code s) {
        BitSet d = new BitSet();
        switch (s) {
            case Ir.Assign a -> {
                d.set(var(a.local()));
                heap.allocated(s).ifPresent(r -> d.set(var(r.name())));
            }
            case Ir.AssignCall c -> {
                d.set(var(c.local()));
                heap.allocated(s).ifPresent(r -> d.set(var(r.name())));
                callDefs(s, c.call(), d);
            }
            case Ir.CallStmt c -> callDefs(s, c.call(), d);
            case Ir.Store st -> {
                if (heap.access(s, ShapeHeap.base(st)) instanceof ShapeHeap.Via v) {
                    refuseFrozenWrite(v.root());
                    d.set(var(v.root().name()));
                }
            }
            default -> { }
        }
        return d;
    }

    private void access(Ir.Code s, String local, BitSet into) {
        if (heap.maybe(s, local)) into.set(var(local));
        switch (heap.access(s, local)) {
            case ShapeHeap.Own o -> into.set(var(o.local()));
            case ShapeHeap.Via v -> {
                if (!v.root().root().frozen()) into.set(var(v.root().name()));
                v.steps().forEach(e -> {
                    if (e instanceof achates.own.PathStep.Index i) reads(i.expr(), into);
                });
            }
        }
    }

    private void callUses(Ir.Code s, Ir.Call call, BitSet into) {
        for (Ir.Expr arg : call.args()) {
            if (arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(heap.typeOf(p.name()))) {
                access(s, p.name(), into);
            } else reads(arg, into);
        }
    }

    private void callDefs(Ir.Code s, Ir.Call call, BitSet into) {
        if (!heap.resolved(s)) return;
        for (int k : heap.callWrites(call)) {
            Ir.Expr arg = call.args().get(k);
            if (arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && heap.access(s, p.name()) instanceof ShapeHeap.Via v) {
                refuseFrozenWrite(v.root());
                into.set(var(v.root().name()));
            }
        }
    }

    private static void refuseFrozenWrite(ShapeHeap.RootVar root) {
        if (root.root().frozen()) {
            throw new ShapeVerdict("internal: the checker accepted a write to a static constant");
        }
    }

    // ---- written, mentioned, labels, exits ----

    /** The variables that {@code arr} may assign (anywhere inside, the bodies of outlines included). */
    BitSet written(List<Ir.Code> arr) {
        BitSet b = new BitSet();
        collect(arr, b, null);
        return b;
    }

    BitSet written(Ir.Code s) {
        return written(List.of(s));
    }

    /** The variables that {@code arr} reads or assigns. */
    BitSet mentioned(List<Ir.Code> arr) {
        BitSet b = new BitSet();
        collect(arr, b, b);
        return b;
    }

    private void collect(List<Ir.Code> arr, BitSet written, BitSet mentioned) {
        for (Ir.Code c : arr) {
            switch (c) {
                case Ir.If i -> {
                    if (mentioned != null) {
                        mentioned.or(reads(i.cond()));
                    }
                    collect(i.then(), written, mentioned);
                    collect(i.els(), written, mentioned);
                }
                case Ir.Switch s -> {
                    if (mentioned != null) {
                        reads(s.selector(), mentioned);
                    }
                    for (Ir.Case k : s.cases()) {
                        collect(k.body(), written, mentioned);
                    }
                    collect(s.dflt(), written, mentioned);
                }
                case Ir.Loop l -> collect(l.body(), written, mentioned);
                case Ir.Block b -> collect(b.body(), written, mentioned);
                case Ir.Outlined o -> collect(outlines.get(o.outline()).body(), written, mentioned);
                case Ir.Break b -> { }
                case Ir.Continue k -> { }
                default -> {
                    written.or(defs(c));
                    if (mentioned != null) {
                        mentioned.or(uses(c));
                    }
                }
            }
        }
    }

    /** The ids of the loops and blocks inside {@code arr}, the bodies of outlines included. */
    BitSet labelsIn(List<Ir.Code> arr) {
        BitSet b = new BitSet();
        labels(arr, b);
        return b;
    }

    private void labels(List<Ir.Code> arr, BitSet into) {
        for (Ir.Code c : arr) {
            switch (c) {
                case Ir.If i -> {
                    labels(i.then(), into);
                    labels(i.els(), into);
                }
                case Ir.Switch s -> {
                    for (Ir.Case k : s.cases()) {
                        labels(k.body(), into);
                    }
                    labels(s.dflt(), into);
                }
                case Ir.Loop l -> {
                    into.set(l.id());
                    labels(l.body(), into);
                }
                case Ir.Block b -> {
                    into.set(b.id());
                    labels(b.body(), into);
                }
                case Ir.Outlined o -> labels(outlines.get(o.outline()).body(), into);
                default -> { }
            }
        }
    }

    /** What a jump out of a region is. */
    enum Kind { NORMAL, BREAK, CONTINUE, RETURN }

    /** One way to leave a region: a normal end, a {@code break} or {@code continue} of a label outside it, or a return. */
    record Exit(Kind kind, int target) {}

    /**
     * The jumps in {@code arr} (read in order, outlines entered at the {@code outlined} statement) that leave it: a
     * {@code break} or {@code continue} whose target is not in {@code inside}, and a {@code return}. A loop {@code
     * own} counts a {@code break own} as {@code NORMAL}; a {@code continue own} is the loop's own repeat and is no exit.
     * The result lists each distinct jump once, in the order of its first occurrence.
     */
    List<Exit> jumpsOut(List<Ir.Code> arr, BitSet inside, int own) {
        List<Exit> out = new ArrayList<>();
        Map<Exit, Boolean> seen = new HashMap<>();
        jumps(arr, inside, own, out, seen);
        return out;
    }

    private void jumps(List<Ir.Code> arr, BitSet inside, int own, List<Exit> out, Map<Exit, Boolean> seen) {
        for (Ir.Code c : arr) {
            switch (c) {
                case Ir.Break b -> {
                    if (b.target() == own) {
                        note(new Exit(Kind.NORMAL, 0), out, seen);
                    } else if (!inside.get(b.target())) {
                        note(new Exit(Kind.BREAK, b.target()), out, seen);
                    }
                }
                case Ir.Continue k -> {
                    if (k.target() != own && !inside.get(k.target())) {
                        note(new Exit(Kind.CONTINUE, k.target()), out, seen);
                    }
                }
                case Ir.Return r -> note(new Exit(Kind.RETURN, 0), out, seen);
                case Ir.ReturnVoid r -> note(new Exit(Kind.RETURN, 0), out, seen);
                case Ir.If i -> {
                    jumps(i.then(), inside, own, out, seen);
                    jumps(i.els(), inside, own, out, seen);
                }
                case Ir.Switch s -> {
                    for (Ir.Case k : s.cases()) {
                        jumps(k.body(), inside, own, out, seen);
                    }
                    jumps(s.dflt(), inside, own, out, seen);
                }
                case Ir.Loop l -> jumps(l.body(), inside, own, out, seen);
                case Ir.Block b -> jumps(b.body(), inside, own, out, seen);
                case Ir.Outlined o -> jumps(outlines.get(o.outline()).body(), inside, own, out, seen);
                default -> { }
            }
        }
    }

    private static void note(Exit e, List<Exit> out, Map<Exit, Boolean> seen) {
        if (seen.put(e, Boolean.TRUE) == null) {
            out.add(e);
        }
    }

    /** Whether {@code continue own} occurs in {@code arr}: the loop {@code own} calls itself from that jump. */
    boolean continues(List<Ir.Code> arr, int own) {
        for (Ir.Code c : arr) {
            boolean found = switch (c) {
                case Ir.Continue k -> k.target() == own;
                case Ir.If i -> continues(i.then(), own) || continues(i.els(), own);
                case Ir.Switch s -> {
                    boolean f = continues(s.dflt(), own);
                    for (Ir.Case k : s.cases()) {
                        f = f || continues(k.body(), own);
                    }
                    yield f;
                }
                case Ir.Loop l -> continues(l.body(), own);
                case Ir.Block b -> continues(b.body(), own);
                case Ir.Outlined o -> continues(outlines.get(o.outline()).body(), own);
                default -> false;
            };
            if (found) {
                return true;
            }
        }
        return false;
    }

    // ---- completion ----

    /** Whether {@code arr} can complete normally (section 3.3). */
    boolean completes(List<Ir.Code> arr) {
        return arr.isEmpty() || completes(arr.get(arr.size() - 1));
    }

    boolean completes(Ir.Code s) {
        return switch (s) {
            case Ir.Break b -> false;
            case Ir.Continue c -> false;
            case Ir.Return r -> false;
            case Ir.ReturnVoid r -> false;
            case Ir.Throw t -> false;
            case Ir.If i -> completes(i.then()) || completes(i.els());
            case Ir.Switch sw -> {
                boolean any = completes(sw.dflt());
                for (Ir.Case k : sw.cases()) {
                    any = any || completes(k.body());
                }
                yield any;
            }
            case Ir.Loop l -> broken.get(l.id());
            case Ir.Block b -> completes(b.body()) || broken.get(b.id());
            case Ir.Outlined o -> completes(outlines.get(o.outline()).body());
            default -> true;
        };
    }
}
