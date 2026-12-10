package achates.own.fixpoint;

// Independent IR layout interpreter for FixpointCheck. This copy never writes a package.
// Keep its expansion rules synchronized with docs/notes/c2-t1w.md; the emitter checks its counts.


import achates.ir.Ir;
import achates.own.Bound;
import achates.own.MethodResolution;
import achates.own.Path;
import achates.own.PathStep;
import achates.own.Root;
import achates.own.StatementFacts;
import achates.own.StmtAddr;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeSet;

/**
 * What the checker's resolution ({@code docs/ownership.md} section 9) says about one accepted method, in the terms the emitter writes it.
 *
 * <p>The Lean function of a method has no heap (decision D4): an array is a value, and a store returns the new value. The value model of
 * section 2 gives the function its state: a <em>root</em> holds a tree by itself (a reference parameter's array as it was at entry,
 * {@code P(k)}; the array that an allocation statement made, {@code A(n)}), and a reference local is a name for a place in a root's tree.
 * The emitter keeps each root that the method reaches contents through as a variable of the function ({@link RootVar}, named
 * {@code «#P0»}, {@code «#A3»}: a name with a {@code #} is no name of the program, {@code docs/naming.md} "Names that cannot clash"), so
 * that the control flow of M2 (loops, outlined blocks, join points) carries it like any other variable, and it is held where an assignment
 * to a parameter's local cannot hide it ("Roots are not locals").
 *
 * <p>A reference <em>local</em> is a variable too: it holds the reference as it was assigned, a snapshot. The contents of the object can have
 * been written since through another name, so the snapshot is read only for what no write changes: whether the reference is {@code null},
 * and the length ({@code check.nonnull}, {@code check.index}, {@code alen}, a null test, and the copy {@code assign x (load y)}). The
 * contents are read and written along the path that the resolution gives ({@link Access}).
 *
 * <p>The statements are found by identity: {@link StmtAddr} is the checker's key, and this class walks the method once to attach each
 * entry of the resolution to the node at its address. A node that stood at two places would get the entry of both, so the emitter reads the
 * document afresh before it asks the checker ({@link ShapeLayout}), and this class refuses a node that it meets twice.
 */
final class ShapeHeap {
    /** A root as a variable of the generated function, with the IR type of the tree it holds. */
    record RootVar(Root root, String name, Ir.Type type) {}

    /** How a statement reaches the array that one of its locals names. */
    sealed interface Access permits Via, Own {}

    /** The tree at the path: the root's variable, then one {@code aaload} for each step (the step expressions are evaluated where the path is used). */
    record Via(RootVar root, List<PathStep> steps) implements Access {}

    /** The local's own value: there is no usable binding to follow (the statement is unreachable, or the binding is {@code null}). */
    record Own(String local) implements Access {}

    private final Ir.Lifted method;
    private final Map<String, Ir.Type> types = new HashMap<>();
    private final IdentityHashMap<Ir.Code, StatementFacts> facts = new IdentityHashMap<>();
    private final IdentityHashMap<Ir.Code, Boolean> seen = new IdentityHashMap<>();
    private final Map<Integer, Ir.Type> allocated = new HashMap<>();

    /** Variable roots: parameters by position, then allocations by number. Frozen roots are globals in byRoot only. */
    final List<RootVar> roots;
    private final Map<Root, RootVar> byRoot = new HashMap<>();
    /** The roots of the written parameters, in parameter order: what the function hands back after its result (PLAN §6.3). */
    final List<RootVar> written;
    final List<RootVar> returned;
    final boolean maybeUses;
    private final Map<String, Ir.Lifted> callees;
    private final Map<String, List<String>> calleeWrites;
    private final ShapeObjects objects;

    /**
     * @param resolution the checker's resolution of {@code method}, which it accepted
     * @param writes the {@code writes} of the method's manifest entry: names of reference parameters, in parameter order
     */
    ShapeHeap(Ir.Lifted method, MethodResolution resolution, List<String> writes) {
        this(method, resolution, writes, Map.of(), Map.of(), null);
    }

    ShapeHeap(Ir.Lifted method, MethodResolution resolution, List<String> writes,
            Map<String, Ir.Lifted> callees, Map<String, List<String>> calleeWrites, ShapeObjects objects) {
        this.method = method;
        this.callees = callees;
        this.calleeWrites = calleeWrites;
        this.objects = objects;
        method.ordinaryParams().forEach(p -> types.put(p.name(), p.type()));
        method.locals().forEach(l -> types.put(l.name(), l.type()));
        walk(method.code(), StmtAddr.list(-1), resolution);
        method.outlines().forEach(o -> walk(o.body(), StmtAddr.list(o.id()), resolution));
        maybeUses = facts.values().stream().flatMap(f -> f.uses().values().stream()).anyMatch(b -> b instanceof Bound.Maybe);

        TreeSet<Root> needed = new TreeSet<>((a, b) -> a.parameter() != b.parameter() ? (a.parameter() ? -1 : 1) : Integer.compare(a.index(), b.index()));
        List<Root> writtenRoots = new ArrayList<>();
        for (String name : writes) {
            int k = -1;
            for (int i = 0; i < method.ordinaryParams().size(); i++) {
                if (method.ordinaryParams().get(i).name().equals(name)) {
                    k = i;
                }
            }
            if (k < 0 || !ShapeObjects.reference(method.ordinaryParams().get(k).type())) {
                throw new ShapeVerdict("internal: " + method.id() + " writes " + name + ", which is no reference parameter");
            }
            writtenRoots.add(Root.param(k));
            needed.add(Root.param(k));
        }
        if (ShapeObjects.constructor(method)) {
            needed.add(Root.param(0));
        }
        forEachStatement(method, s -> {
            StatementFacts f = facts.get(s);
            switch (s) {
                case Ir.Assign a -> {
                    switch (a.value()) {
                        case Ir.Load l when l.place() instanceof Ir.ElemPlace e -> reach(s, local(e.array()), needed);
                        case Ir.NewArray n -> allocation(f, n.type());
                        case Ir.MultiNewArray n -> allocation(f, n.type());
                        case Ir.New n -> allocation(f, new Ir.ClassType(n.className()));
                        case Ir.Load l when l.place() instanceof Ir.FieldPlace p -> reach(s, local(p.base()), needed);
                        default -> { }
                    }
                }
                case Ir.Store st -> {
                    reach(s, base(st), needed);
                    if (st.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(types.get(p.name()))) {
                        reach(s, p.name(), needed);
                    }
                    if (f != null && f.moves().isPresent()) {
                        needed.add(f.moves().get());
                    }
                }
                case Ir.CallStmt c -> {
                    callRoots(s, c.call(), needed);
                    Ir.Lifted callee = callees.get(c.call().target());
                    if (callee != null) allocation(f, callee.ret().type());
                    else {
                        var row = achates.ir.JdkModels.lookup(c.call().target());
                        if (row != null) allocation(f, row.ret());
                    }
                }
                case Ir.AssignCall c -> {
                    callRoots(s, c.call(), needed);
                    // A node-typed local is a view of the returned variant, never the root's representation.
                    Ir.Lifted callee = callees.get(c.call().target());
                    if (callee != null) allocation(f, callee.ret().type());
                    else {
                        var row = achates.ir.JdkModels.lookup(c.call().target());
                        if (row != null) allocation(f, row.ret());
                    }
                }
                case Ir.Return r -> {
                    if (r.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(types.get(p.name()))) {
                        reach(s, p.name(), needed);
                    }
                }
                default -> { }
            }
        });
        List<RootVar> made = new ArrayList<>();
        for (Root r : needed) {
            Ir.Type t = r.parameter() ? method.ordinaryParams().get(r.index()).type() : allocated.get(r.index());
            if (t == null) {
                throw new ShapeVerdict("internal: " + method.id() + " reaches " + r + ", whose allocation the resolution does not show");
            }
            RootVar v = new RootVar(r, (r.parameter() ? "#P" : "#A") + r.index(), t);
            made.add(v);
            byRoot.put(r, v);
        }
        roots = List.copyOf(made);
        List<RootVar> w = new ArrayList<>();
        writtenRoots.forEach(r -> w.add(byRoot.get(r)));
        written = List.copyOf(w);
        if (ShapeObjects.constructor(method)) {
            w.addFirst(byRoot.get(Root.param(0)));
        }
        returned = List.copyOf(w);
    }

    /** The heap of a method that has no reference to follow: no entry of a resolution, no root, no written parameter. */
    static ShapeHeap none(Ir.Lifted method) {
        return new ShapeHeap(method, new MethodResolution(method.id(), new java.util.TreeMap<>()), List.of());
    }

    private void allocation(StatementFacts f, Ir.Type type) {
        if (f != null && f.allocates().isPresent()) {
            allocated.put(f.allocates().get().index(), type);
        }
    }

    /** Registers the root that a content access of {@code s} through {@code local} goes through, if the binding gives one. */
    private void reach(Ir.Code s, String local, TreeSet<Root> needed) {
        StatementFacts f = facts.get(s);
        Path path = bindingPath(f, local);
        if (path != null) {
            Root root = path.root();
            if (root.frozen()) {
                Ir.FieldKey key = root.constant().orElseThrow();
                byRoot.putIfAbsent(root, new RootVar(root, ShapeConstants.reference(key), key.type()));
            } else {
                needed.add(root);
            }
        }
    }

    // ---- the walk -------------------------------------------------------------------------------------------------------

    private void walk(List<Ir.Code> arr, StmtAddr list, MethodResolution res) {
        for (int i = 0; i < arr.size(); i++) {
            Ir.Code s = arr.get(i);
            StmtAddr a = list.at(i);
            if (seen.put(s, Boolean.TRUE) != null) {
                throw new IllegalStateException("internal: one node stands at two places of " + method.id() + ", and the resolution is found by node");
            }
            res.at(a).ifPresent(f -> facts.put(s, f));
            switch (s) {
                case Ir.If x -> {
                    walk(x.then(), a.in(0), res);
                    walk(x.els(), a.in(1), res);
                }
                case Ir.Switch x -> {
                    for (int k = 0; k < x.cases().size(); k++) {
                        walk(x.cases().get(k).body(), a.in(k), res);
                    }
                    walk(x.dflt(), a.in(x.cases().size()), res);
                }
                case Ir.Loop x -> walk(x.body(), a.in(0), res);
                case Ir.Block x -> walk(x.body(), a.in(0), res);
                default -> { }
            }
        }
    }

    /** Every statement of the body and of the outlines, compound statements and the statements inside them. */
    private static void forEachStatement(Ir.Lifted m, java.util.function.Consumer<Ir.Code> f) {
        each(m.code(), f);
        m.outlines().forEach(o -> each(o.body(), f));
    }

    private static void each(List<Ir.Code> arr, java.util.function.Consumer<Ir.Code> f) {
        for (Ir.Code s : arr) {
            f.accept(s);
            switch (s) {
                case Ir.If x -> {
                    each(x.then(), f);
                    each(x.els(), f);
                }
                case Ir.Switch x -> {
                    x.cases().forEach(c -> each(c.body(), f));
                    each(x.dflt(), f);
                }
                case Ir.Loop x -> each(x.body(), f);
                case Ir.Block x -> each(x.body(), f);
                default -> { }
            }
        }
    }

    // ---- what the translator asks ---------------------------------------------------------------------------------------

    static String base(Ir.Store st) {
        return switch (st.place()) {
            case Ir.ElemPlace e -> local(e.array());
            case Ir.FieldPlace f -> local(f.base());
            default -> throw new IllegalStateException("internal: no heap store: " + st.place());
        };
    }

    static Ir.ElemPlace elem(Ir.Store st) {
        return (Ir.ElemPlace) st.place();
    }

    private void callRoots(Ir.Code s, Ir.Call call, TreeSet<Root> needed) {
        for (Ir.Expr arg : call.args()) {
            if (arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(types.get(p.name()))) {
                reach(s, p.name(), needed);
            }
        }
    }

    /** Parameter indices returned for write-back, including a constructor's receiver. */
    List<Integer> callWrites(Ir.Call call) {
        Ir.Lifted callee = callees.get(call.target());
        if (callee == null) {
            var row = achates.ir.JdkModels.lookup(call.target());
            return row == null ? List.of() : row.writes();
        }
        List<Integer> out = new ArrayList<>();
        if (ShapeObjects.constructor(callee)) out.add(0);
        List<String> names = calleeWrites.getOrDefault(call.target(), List.of());
        for (int k = 0; k < callee.params().size(); k++) {
            if (names.contains(callee.params().get(k).name())) out.add(k);
        }
        return List.copyOf(out);
    }

    /** The name of the local that a place of the IR names (V-ELEM-1: the array of an {@code elem}, a check or an {@code alen} is a local). */
    static String local(Ir.Place p) {
        if (p instanceof Ir.LocalPlace l) {
            return l.name();
        }
        throw new IllegalStateException("internal: an array place that is not a local (V-ELEM-1): " + p);
    }

    /** The IR type of a parameter or local. */
    Ir.Type typeOf(String name) {
        Ir.Type t = types.get(name);
        if (t == null) {
            throw new IllegalStateException("internal: " + name + " is not a variable of " + method.id());
        }
        return t;
    }

    /**
     * How statement {@code s} reaches the array that {@code local} names: along the path of its binding, when the resolution shows a usable
     * {@code Ref} there, else through the local's own value. A statement in the unreachable state has no entry; it runs in no execution
     * (docs/ownership.md section 9), and what is written for it is typed and never run. A checked sibling narrowing can
     * also leave a path that the concrete root cannot have (ownership 3.1, ir-spec 10f); that access uses the same form.
     * Decide here so liveness, descent, stores and call write-backs all agree on whether a root is followed.
     */
    Access access(Ir.Code s, String local) {
        StatementFacts f = facts.get(s);
        Path path = bindingPath(f, local);
        if (path != null) {
            RootVar v = byRoot.get(path.root());
            if (v == null) {
                throw new ShapeVerdict("internal: " + method.id() + " follows a path of " + path.root() + ", which has no variable");
            }
            if (objects == null || objects.hasPathView(v.type(), path.parts(), typeOf(local))) {
                return new Via(v, path.parts());
            }
        }
        return new Own(local);
    }

    private static Path bindingPath(StatementFacts f, String local) {
        Bound binding = f == null ? null : f.use(local).orElse(null);
        if (binding instanceof Bound.Ref r) return r.path();
        if (binding instanceof Bound.Maybe m) return m.path();
        return null;
    }

    boolean maybe(Ir.Code s, String local) {
        StatementFacts f = facts.get(s);
        return f != null && f.use(local).orElse(null) instanceof Bound.Maybe;
    }

    /** The variable of the root that the allocation statement {@code s} makes, if the function keeps it. */
    Optional<RootVar> allocated(Ir.Code s) {
        StatementFacts f = facts.get(s);
        return f == null ? Optional.empty() : f.allocates().map(byRoot::get);
    }

    /** The variable of the root that the {@code store} {@code s} moves into a slot, if it is a move. */
    Optional<RootVar> moved(Ir.Code s) {
        StatementFacts f = facts.get(s);
        return f == null ? Optional.empty() : f.moves().map(byRoot::get);
    }

    /** Whether the resolution has an entry for {@code s} (the statement is reachable and uses a reference, allocates or moves). */
    boolean resolved(Ir.Code s) {
        return facts.containsKey(s);
    }
}
