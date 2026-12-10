package achates.own.fixpoint;

// Independent IR layout interpreter for FixpointCheck. This copy never writes a package.
// Keep its expansion rules synchronized with docs/notes/c2-t1w.md; the emitter checks its counts.


import achates.ir.Ir;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * Writes the functions of one method as {@link ShapeDoc}s: the function of the method, the function of each loop and the
 * function of each outlined block. This is the part of the emitter that decides what a {@code break}, a
 * {@code continue}, a {@code return} and the end of an array do; the rules are in {@code docs/naming.md}, "Control flow",
 * and the meaning they keep is {@code docs/ir-spec.md} section 4.
 *
 * <p><b>The scheme.</b> A function is a tail form (see {@link ShapeDoc}). Inside one function a jump of the IR is a tail
 * call: to the loop's own function for a {@code continue}; to a join point, or to the code itself when only one path
 * reaches it, for the end of a statement and for a {@code break} of a block; to the result for a {@code return}. A loop
 * and an outlined block are functions of their own, because Lean's loops are recursive definitions (D2) and because the
 * nest of a function has to stay shallow (decision "M2-plan", item 4). A function that is left from inside, by the end
 * of an outlined block, by a {@code break} or {@code continue} of a label that is outside it, or by a {@code return},
 * hands back the variables that the code it returns to reads, and which way it left (the exit tag).
 *
 * <p>Variables are Lean variables bound by {@code let}: an assignment is a new binding of the same name. A function
 * takes the variables it reads and returns the ones it writes that are read afterwards ({@link ShapeFlow}); a join point
 * takes the ones that the paths into it may have assigned and that the code after it reads.
 *
 * <p><b>Arrays</b> (M3-T4b; {@code docs/naming.md}, "Arrays, narrow types and the checker (M3)"). An array is a value and the function has no
 * heap. The roots of the checker's value model are variables ({@link ShapeHeap#roots}), carried by the scheme above like the locals. A reference
 * local is a variable too, a snapshot of the reference as it was assigned: it is read for its nullness and its length, which no write changes.
 * The contents are read and written through the root, along the path that the checker's resolution gives the statement ({@link #descent},
 * {@link #ascend}); a statement the checker found unreachable has no path and is written over the snapshot, and never runs.
 */
final class ShapeTranslator {
    /** A method that a call can name: the function that was made for it and the type it returns. */
    record Callee(ShapeFn fn, Ir.Lifted method) {
        Ir.Type ret() { return method.ret().type(); }
    }

    private final Ir.Lifted method;
    private final ShapeHeap heap;
    private final ShapeObjects objects;
    private final ShapeFlow flow;
    private final ShapeLayout.Scope scope;
    private final Map<String, Callee> callees;
    private final Set<String> jdkImports;
    private final ShapeFn methodFn;
    private final List<ShapeFn> fns = new ArrayList<>();
    private ShapeFn current;

    ShapeTranslator(Ir.Lifted method, ShapeHeap heap, ShapeFn methodFn, ShapeLayout.Scope scope, Map<String, Callee> callees, ShapeObjects objects,
            Set<String> jdkImports) throws ShapeException {
        this.method = method;
        this.heap = heap;
        this.objects = objects;
        this.methodFn = methodFn;
        this.scope = scope;
        this.callees = callees;
        this.jdkImports = jdkImports;
        this.flow = new ShapeFlow(method, heap);
        // The parameters, then the locals, in the order of the method (the order of the spellings of M1), then the roots.
        for (Ir.Param p : method.ordinaryParams()) {
            scope.bind(p.name());
        }
        for (Ir.Local l : method.locals()) {
            scope.bind(l.name());
        }
        for (ShapeHeap.RootVar r : heap.roots) {
            scope.bind(r.name());
        }
    }

    /** Whether the method returns a value: a method of type {@code V} has no component for one (PLAN §6.3). */
    private boolean returnsValue() {
        return method.ret().type() != Ir.Type.V;
    }

    /**
     * The type of what the function of the method gives, inside {@code JResult}: the result, then the final value of each written
     * parameter, as the components of one right-nested product (PLAN §6.3): none is {@code Unit}, one is itself.
     */
    private List<String> resultComponents() {
        List<String> parts = new ArrayList<>();
        if (returnsValue()) {
            parts.add(ShapeLayout.leanType(method.ret().type()));
        }
        for (ShapeHeap.RootVar w : heap.returned) {
            parts.add(ShapeLayout.leanType(w.type()));
        }
        return parts;
    }

    private static String resultType(List<String> parts) {
        return ShapeNames.ROOT + "JResult " + (parts.isEmpty() ? ShapeNames.ROOT + "Unit" : paren(String.join(" × ", parts)));
    }

    /**
     * Whether the function of {@code m} takes {@code ()} although the method has no parameter: a function without a
     * parameter is a constant of the compiled code, which Lean evaluates when the program starts, so a method that may
     * not terminate (it has a loop, a call or an outlined block) would stop the program before it reads a line.
     */
    static boolean takesUnit(Ir.Lifted m) {
        return m.ordinaryParams().isEmpty() && mayNotTerminate(m.code());
    }

    private static boolean mayNotTerminate(List<Ir.Code> arr) {
        for (Ir.Code c : arr) {
            boolean found = switch (c) {
                case Ir.Loop l -> true;
                case Ir.Outlined o -> true;
                case Ir.CallStmt k -> true;
                case Ir.AssignCall k -> true;
                case Ir.If i -> mayNotTerminate(i.then()) || mayNotTerminate(i.els());
                case Ir.Switch s -> {
                    boolean f = mayNotTerminate(s.dflt());
                    for (Ir.Case k : s.cases()) {
                        f = f || mayNotTerminate(k.body());
                    }
                    yield f;
                }
                case Ir.Block b -> mayNotTerminate(b.body());
                default -> false;
            };
            if (found) {
                return true;
            }
        }
        return false;
    }

    /** The functions of the method: its own first, then the loops and outlined blocks in the order they were met. */
    List<ShapeFn> translate() throws ShapeException {
        List<String> binders = new ArrayList<>();
        List<String> args = new ArrayList<>();
        for (Ir.Param p : method.ordinaryParams()) {
            binders.add("(" + scope.get(p.name()) + " : " + ShapeLayout.leanType(p.type()) + ")");
            args.add(scope.get(p.name()));
        }
        if (methodFn.unit) {
            binders = List.of("(_ : " + ShapeNames.ROOT + "Unit)");
        }
        methodFn.binders = binders;
        methodFn.args = args;
        List<String> result = resultComponents();
        methodFn.result = resultType(result);
        methodFn.resultWidth = Math.max(1, result.size());
        fns.add(methodFn);
        Kont k = new Kont(new Dead("the end of the body of " + method.id()), Map.of(), Map.of(), new MethodReturn());
        BitSet params = new BitSet();
        for (Ir.Param p : method.ordinaryParams()) {
            params.set(flow.var(p.name()));
        }
        // The root of a reference parameter starts as the argument; from then on the parameter's local and the root are two variables.
        List<Step> prologue = new ArrayList<>();
        for (ShapeHeap.RootVar r : heap.roots) {
            if (r.root().parameter()) {
                step(prologue, "let " + scope.get(r.name()) + " := " + scope.get(method.ordinaryParams().get(r.root().index()).name()), Optional.empty());
                params.set(flow.var(r.name()));
            } else if (heap.maybeUses) {
                // E3: on paths where the allocation has not run, no Ref can read this placeholder.
                step(prologue, "let " + scope.get(r.name()) + " := " + dummy(r.type()), Optional.empty());
                params.set(flow.var(r.name()));
            }
        }
        methodFn.body = inFn(methodFn, () -> stmts(method.code(), 0, k, params, prologue));
        return fns;
    }

    private <T> T inFn(ShapeFn f, ThrowingSupplier<T> body) throws ShapeException {
        ShapeFn saved = current;
        current = f;
        try {
            return body.get();
        } finally {
            current = saved;
        }
    }

    private interface ThrowingSupplier<T> {
        T get() throws ShapeException;
    }

    // ---- where a jump goes ----

    /** The code that a jump of the IR becomes in the function being written. */
    private interface Dest {
        ShapeDoc go();
    }

    /** What a {@code return} becomes: the result of the method, or an exit of the function of a region. */
    private interface RetDest {
        ShapeDoc go(Text value, Optional<Integer> line);
    }

    private record Kont(Dest normal, Map<Integer, Dest> brk, Map<Integer, Dest> cont, RetDest ret) {
        Kont withNormal(Dest d) {
            return new Kont(d, brk, cont, ret);
        }

        Kont withBrk(int id, Dest d) {
            Map<Integer, Dest> m = new HashMap<>(brk);
            m.put(id, d);
            return new Kont(normal, m, cont, ret);
        }

        Dest brk(int id) {
            Dest d = brk.get(id);
            if (d == null) {
                throw new IllegalStateException("internal: break of label " + id + " that is not in scope");
            }
            return d;
        }

        Dest cont(int id) {
            Dest d = cont.get(id);
            if (d == null) {
                throw new IllegalStateException("internal: continue of label " + id + " that is not in scope");
            }
            return d;
        }
    }

    private record Dead(String what) implements Dest {
        @Override
        public ShapeDoc go() {
            throw new IllegalStateException("internal: control reaches " + what + ", which cannot complete normally");
        }
    }

    /** Continue with the code after a statement: a continuation. */
    private record ToCont(ShapeDoc.Cont cont) implements Dest {
        @Override
        public ShapeDoc go() {
            return new ShapeDoc.Jump(cont);
        }
    }

    /** {@code continue} of the loop whose function is being written (and the end of its body): the call that repeats it. */
    private record LoopCall(ShapeFn fn) implements Dest {
        @Override
        public ShapeDoc go() {
            return new ShapeDoc.Done(ShapeDoc.Piece.call("", fn, fn.argsText()), Optional.empty());
        }
    }

    /** {@code .ok} of the result and the final values of the written parameters (their roots), or of the one of them, or {@code ()}. */
    private final class MethodReturn implements RetDest {
        @Override
        public ShapeDoc go(Text value, Optional<Integer> line) {
            List<String> parts = new ArrayList<>();
            if (value != null) {
                parts.add(value.s());
            }
            for (ShapeHeap.RootVar w : heap.returned) {
                parts.add(scope.get(w.name()));
            }
            String tuple = switch (parts.size()) {
                case 0 -> "()";
                case 1 -> value != null ? value.arg() : parts.get(0);
                default -> "(" + String.join(", ", parts) + ")";
            };
            return new ShapeDoc.Done(ShapeDoc.Piece.of(".ok " + tuple), line);
        }
    }

    // ---- the shape of what a region's function returns ----

    private final class Region {
        ShapeFn fn;
        List<ShapeFlow.Exit> exits;
        BitSet[] payload;
        List<Integer> comps;
        boolean hasRet;
        boolean tag;

        /** The text of the result of an exit: its payload, the value if it is the return, and the tag. */
        String tuple(int exit, Text retValue) {
            List<Text> parts = new ArrayList<>();
            for (int v : comps) {
                parts.add(new Text(payload[exit].get(v) ? scope.get(flow.vars.get(v)) : dummy(flow.types.get(v)), true));
            }
            if (hasRet && returnsValue()) {
                parts.add(exits.get(exit).kind() == ShapeFlow.Kind.RETURN ? retValue : new Text(dummy(method.ret().type()), true));
            }
            if (tag) {
                parts.add(new Text(Integer.toString(exit), true));
            }
            if (parts.size() == 1) {
                return parts.get(0).arg();
            }
            if (parts.isEmpty()) {
                return "()";
            }
            List<String> texts = new ArrayList<>();
            for (Text t : parts) {
                texts.add(t.s());
            }
            return "(" + String.join(", ", texts) + ")";
        }

        /** The component types of what the function hands back. */
        List<String> resultComponents() {
            List<String> parts = new ArrayList<>();
            for (int v : comps) {
                parts.add(ShapeLayout.leanType(flow.types.get(v)));
            }
            if (hasRet && returnsValue()) {
                parts.add(ShapeLayout.leanType(method.ret().type()));
            }
            if (tag) {
                parts.add(ShapeNames.ROOT + "Nat");
            }
            return parts;
        }
    }

    /** A value that no code reads: what an exit hands back for a variable that the code it returns to does not read. */
    private static String dummy(Ir.Type t) {
        return switch (t) {
            case Ir.Prim p -> switch (p) {
                case Z -> "false";
                case B -> "0#8";
                case S, C -> "0#16";
                case I -> "0#32";
                case J -> "0#64";
                case V -> throw new IllegalStateException("internal: no dummy value of type V");
            };
            case Ir.ArrayType a -> "(" + ShapeNames.ROOT + "Option.none : " + ShapeLayout.leanType(a) + ")";
            case Ir.ClassType c -> "(" + ShapeNames.ROOT + "Option.none : " + ShapeLayout.leanType(c) + ")";
        };
    }

    /** Leave the function of {@code region} by its exit number {@code exit}. */
    private record Leave(Region region, int exit) implements Dest, RetDest {
        @Override
        public ShapeDoc go() {
            return new ShapeDoc.Done(ShapeDoc.Piece.of(".ok " + region.tuple(exit, null)), Optional.empty());
        }

        @Override
        public ShapeDoc go(Text value, Optional<Integer> line) {
            return new ShapeDoc.Done(ShapeDoc.Piece.of(".ok " + region.tuple(exit, value)), line);
        }
    }

    private record NoReturn() implements RetDest {
        @Override
        public ShapeDoc go(Text value, Optional<Integer> line) {
            throw new IllegalStateException("internal: a return in a region that was found to have none");
        }
    }

    // ---- statements ----

    /** A step of a {@code do} block that is not yet a {@link ShapeDoc}. */
    private record Step(ShapeDoc.Piece text, Optional<Integer> line) {}

    private static ShapeDoc finish(List<Step> steps, ShapeDoc tail) {
        ShapeDoc d = tail;
        for (int i = steps.size() - 1; i >= 0; i--) {
            d = new ShapeDoc.Line(steps.get(i).text(), steps.get(i).line(), d);
        }
        return d;
    }

    private static BitSet with(BitSet set, int v) {
        BitSet r = (BitSet) set.clone();
        r.set(v);
        return r;
    }

    private static void step(List<Step> steps, String text, Optional<Integer> line) {
        steps.add(new Step(ShapeDoc.Piece.of(text), line));
    }

    /**
     * The code for {@code arr[from..]} in the context {@code k}: its steps, then where the end of the array goes.
     *
     * @param bound the variables that have a value in the function being written at the start of {@code arr[from]}, on
     *     every path to it: the parameters of the function, and what has been assigned since. (A variable that is live and
     *     not bound here is live only further out, and is not the business of the code that is written here.)
     */
    private ShapeDoc stmts(List<Ir.Code> arr, int from, Kont k, BitSet bound) throws ShapeException {
        return stmts(arr, from, k, bound, new ArrayList<>());
    }

    private ShapeDoc stmts(List<Ir.Code> arr, int from, Kont k, BitSet bound, List<Step> steps) throws ShapeException {
        for (int i = from; i < arr.size(); i++) {
            Ir.Code s = arr.get(i);
            Optional<Integer> line = s.line();
            switch (s) {
                case Ir.Assign a -> assign(a, steps, line);
                case Ir.Store st -> store(st, steps, line);
                case Ir.Throw t -> {
                    return finish(steps, new ShapeDoc.Done(ShapeDoc.Piece.of(".throw " + ShapeLayout.paren(objects.exception(t.className()))), line));
                }
                case Ir.CheckDivisor c -> {
                    Text d = expr(c.divisor(), steps, line);
                    step(steps, java("checkDivisor") + " " + d.arg(), line);
                }
                case Ir.CheckNonNull c -> step(steps, java("checkNonnull") + " " + scope.get(ShapeHeap.local(c.place())), line);
                case Ir.CheckIndex c -> {
                    String array = scope.get(ShapeHeap.local(c.array()));
                    Text index = expr(c.index(), steps, line);
                    step(steps, java("checkIndex") + " " + array + " " + index.arg(), line);
                }
                case Ir.CheckNewSize c -> {
                    Text n = expr(c.length(), steps, line);
                    step(steps, java("checkNewsize") + " " + n.arg(), line);
                }
                case Ir.CallStmt c -> call(s, null, c.call(), steps, line);
                case Ir.AssignCall c -> call(s, c.local(), c.call(), steps, line);
                case Ir.Return r -> {
                    Text v;
                    if (r.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(heap.typeOf(p.name()))) {
                        // the array that is returned is the tree at the path of the local, not its snapshot (a fresh array that was written)
                        v = array(s, p.name(), steps, line);
                    } else {
                        v = expr(r.value(), steps, line);
                    }
                    if (method.ret().type() instanceof Ir.ClassType) v = boundaryValue(r.value(), referenceType(r.value()), method.ret().type(), v);
                    return finish(steps, k.ret().go(v, line));
                }
                case Ir.ReturnVoid r -> {
                    return finish(steps, k.ret().go(null, line));
                }
                case Ir.Break b -> {
                    return finish(steps, k.brk(b.target()).go());
                }
                case Ir.Continue c -> {
                    return finish(steps, k.cont(c.target()).go());
                }
                case Ir.If f -> {
                    return compound(s, arr, i, k, steps, bound);
                }
                case Ir.Switch sw -> {
                    return compound(s, arr, i, k, steps, bound);
                }
                case Ir.Block b -> {
                    return compound(s, arr, i, k, steps, bound);
                }
                case Ir.Loop l -> {
                    return compound(s, arr, i, k, steps, bound);
                }
                case Ir.Outlined o -> {
                    return compound(s, arr, i, k, steps, bound);
                }
            }
            // only a simple statement gets here (the others return): what it assigned has a value from now on
            bound = union(bound, flow.defs(s));
        }
        return finish(steps, k.normal().go());
    }

    private static BitSet union(BitSet a, BitSet b) {
        BitSet r = (BitSet) a.clone();
        r.or(b);
        return r;
    }

    // ---- arrays: the value model of docs/ownership.md section 2, written as docs/naming.md "Arrays (M3)" says ----

    /** The Lean text of the option constructors, from the root like every global. */
    private static final String SOME = ShapeNames.ROOT + "Option.some";

    private static final String NONE = ShapeNames.ROOT + "Option.none";

    /** The type of the array that the IR local {@code name} holds. */
    private Ir.ArrayType arrayTypeOf(String name) {
        return (Ir.ArrayType) heap.typeOf(name);
    }

    /** The name of a runtime operation by the leaf of an array type: {@code Z}, {@code B}, {@code C}, {@code S}, {@code I} or {@code J}. */
    static String leaf(Ir.ArrayType t) {
        Ir.Type e = t.element();
        while (e instanceof Ir.ArrayType a) {
            e = a.element();
        }
        return ((Ir.Prim) e).name();
    }

    /** {@code iaload}, {@code laload}, {@code baload}, {@code zaload}, {@code caload}, {@code saload}, or {@code aaload} for a row. */
    static String loadOp(Ir.ArrayType t) {
        if (t.element() instanceof Ir.ArrayType) {
            return "aaload";
        }
        return switch ((Ir.Prim) t.element()) {
            case I -> "iaload";
            case J -> "laload";
            case B -> "baload";
            case Z -> "zaload";
            case C -> "caload";
            case S -> "saload";
            case V -> throw new IllegalStateException("internal: an array of V");
        };
    }

    static String storeOp(Ir.ArrayType t) {
        return loadOp(t).replace("load", "store");
    }

    /**
     * The array that statement {@code s} reads or writes through {@code local}: the path's rows read from the root (one {@code aaload}
     * for each step, the step's expression evaluated here), or the local's own value when no binding is followed.
     */
    private Text array(Ir.Code s, String local, List<Step> steps, Optional<Integer> line) throws ShapeException {
        if (!heap.maybe(s, local)) return descent(s, local, steps, line).array();
        List<Step> present = new ArrayList<>();
        Text value = descent(s, local, present, line).array();
        String target = scope.fresh("maybe");
        conditional(target, scope.get(local), NONE, present, value.s(), steps, line);
        return new Text(target, true);
    }

    /** E2: a snapshot decides presence; only the present arm reads or updates its current path. */
    private static void conditional(String target, String snapshot, String absent, List<Step> present,
            String result, List<Step> steps, Optional<Integer> line) {
        steps.add(new Step(names -> {
            StringBuilder body = new StringBuilder("let " + target + " ← if " + java("isnull") + " " + snapshot
                    + " then .ok " + absent + " else (do ");
            for (Step step : present) body.append(step.text().render(names)).append("; ");
            return body.append(".ok ").append(result).append(")").toString();
        }, line));
    }

    /** The rows along a path, from the root to the array that is used; {@code indexes} are the texts of the steps, for the way back up. */
    private record Descent(ShapeHeap.Access access, List<String> rows, List<Text> indexes,
                           List<Ir.Type> originalTypes, List<Ir.Type> viewTypes, boolean adapted, boolean branching) {
        Text array() {
            return new Text(rows.get(rows.size() - 1), true);
        }
    }

    private Descent descent(Ir.Code s, String local, List<Step> steps, Optional<Integer> line) throws ShapeException {
        return descent(heap.access(s, local), heap.typeOf(local), steps, line);
    }

    private Descent descent(ShapeHeap.Access access, List<Step> steps, Optional<Integer> line) throws ShapeException {
        return descent(access, null, steps, line);
    }

    private Descent descent(ShapeHeap.Access access, Ir.Type desired, List<Step> steps, Optional<Integer> line) throws ShapeException {
        if (access instanceof ShapeHeap.Via v && objects.nodeOnPath(v.root().type(), v.steps())) {
            if (desired == null) throw new IllegalStateException("a sum path requires its checked view type");
            List<Text> indexes = new ArrayList<>();
            List<String> indexTexts = new ArrayList<>();
            for (var part : v.steps()) {
                Text index = part instanceof achates.own.PathStep.Index i ? expr(i.expr(), steps, line) : null;
                indexes.add(index);
                indexTexts.add(index == null ? null : index.arg());
            }
            String root = v.root().root().frozen() ? v.root().name() : scope.get(v.root().name());
            String value = scope.fresh("view");
            step(steps, "let " + value + " ← " + objects.readPath(v.root().type(), v.steps(), desired, root, indexTexts, () -> scope.fresh("view")), line);
            return new Descent(access, List.of(value), indexes, List.of(v.root().type()), List.of(desired), true, true);
        }
        List<String> rows = new ArrayList<>();
        List<Text> indexes = new ArrayList<>();
        List<Ir.Type> originalTypes = new ArrayList<>();
        List<Ir.Type> viewTypes = new ArrayList<>();
        boolean adapted = false;
        switch (access) {
            case ShapeHeap.Own o -> rows.add(scope.get(o.local()));
            case ShapeHeap.Via v -> {
                String cur = v.root().root().frozen() ? v.root().name() : scope.get(v.root().name());
                Ir.Type type = v.root().type();
                rows.add(cur);
                for (achates.own.PathStep part : v.steps()) {
                    originalTypes.add(type);
                    // Roots and reference fields have concrete boundary types; only the final local can be a node view.
                    viewTypes.add(type);
                    String child;
                    Text index = null;
                    switch (part) {
                        case achates.own.PathStep.Index i -> {
                            index = expr(i.expr(), steps, line);
                            child = scope.fresh("row");
                            step(steps, "let " + child + " ← " + java("aaload") + " " + cur + " " + index.arg(), line);
                            type = ((Ir.ArrayType) type).element();
                        }
                        case achates.own.PathStep.Field f -> {
                            child = scope.fresh("fld");
                            step(steps, "let " + child + " ← " + java("getfield") + " " + cur + " (fun c => c." + ShapeObjects.field(f.name()) + ")", line);
                            type = objects.fieldType(((Ir.ClassType) type).name(), f.name());
                        }
                    }
                    cur = child;
                    rows.add(child);
                    indexes.add(index);
                }
                originalTypes.add(type);
                Ir.Type view = desired == null ? type : desired;
                viewTypes.add(view);
                if (!view.equals(type)) {
                    rows.set(rows.size() - 1, objects.convert(type, view, cur, true));
                    adapted = true;
                }
            }
        }
        return new Descent(access, rows, indexes, originalTypes, viewTypes, adapted, false);
    }

    /**
     * The way back up from a write: {@code written} is the new array (an array object) that replaces the one at the end of the path. Each
     * step's row is stored into the row above it, and the root's variable is bound to the new tree. A write with no path to follow changes
     * nothing that is read again: the statement is unreachable.
     */
    private void ascend(Descent d, String written, List<Step> steps, Optional<Integer> line) throws ShapeException {
        if (!(d.access() instanceof ShapeHeap.Via v)) {
            return;
        }
        if (d.adapted()) {
            ascendReference(d, SOME + " " + written, steps, line);
            return;
        }
        String cur = written;
        for (int j = v.steps().size(); j >= 1; j--) {
            achates.own.PathStep part = v.steps().get(j - 1);
            String up = scope.fresh(part instanceof achates.own.PathStep.Field ? "obj" : "arr");
            String value = "(" + SOME + " " + cur + ")";
            String operation = switch (part) {
                case achates.own.PathStep.Index i -> java("aastore") + " " + d.rows().get(j - 1) + " " + d.indexes().get(j - 1).arg() + " " + value;
                case achates.own.PathStep.Field f -> java("putfield") + " " + d.rows().get(j - 1) + " " + update(f.name()) + " " + value;
            };
            step(steps, "let " + up + " ← " + operation, line);
            cur = up;
        }
        step(steps, "let " + scope.get(v.root().name()) + " := " + SOME + " " + cur, line);
    }

    /** Reconstruct a path after a view of its last reference was updated, retaining the original variant at each level. */
    private void ascendReference(Descent d, String reference, List<Step> steps, Optional<Integer> line) throws ShapeException {
        ShapeHeap.Via v = (ShapeHeap.Via) d.access();
        if (d.branching()) {
            String root = scope.get(v.root().name());
            List<String> indexes = d.indexes().stream().map(i -> i == null ? null : i.arg()).toList();
            step(steps, "let " + root + " ← " + objects.writePath(v.root().type(), v.steps(), d.viewTypes().getFirst(), root,
                    indexes, reference, () -> scope.fresh("view")), line);
            return;
        }
        int last = v.steps().size();
        String cur = objects.convert(d.viewTypes().get(last), d.originalTypes().get(last), reference, true);
        for (int j = last - 1; j >= 0; j--) {
            achates.own.PathStep part = v.steps().get(j);
            String operation = switch (part) {
                case achates.own.PathStep.Index i -> java("aastore") + " " + ShapeLayout.paren(d.rows().get(j)) + " " + d.indexes().get(j).arg() + " " + ShapeLayout.paren(cur);
                case achates.own.PathStep.Field f -> java("putfield") + " " + ShapeLayout.paren(d.rows().get(j)) + " " + update(f.name()) + " " + ShapeLayout.paren(cur);
            };
            String made = scope.fresh(part instanceof achates.own.PathStep.Field ? "obj" : "arr");
            step(steps, "let " + made + " ← " + operation, line);
            cur = objects.convert(d.viewTypes().get(j), d.originalTypes().get(j), SOME + " " + made, true);
        }
        step(steps, "let " + scope.get(v.root().name()) + " := " + cur, line);
    }

    /** {@code assign x e}: an expression, a read of an element, or an allocation. */
    private void assign(Ir.Assign a, List<Step> steps, Optional<Integer> line) throws ShapeException {
        String x = scope.get(a.local());
        switch (a.value()) {
            case Ir.Load l when l.place() instanceof Ir.StaticPlace s ->
                step(steps, "let " + x + " := " + ShapeConstants.read(s.key()), line);
            case Ir.Load l when l.place() instanceof Ir.ElemPlace e -> {
                String array = ShapeHeap.local(e.array());
                Ir.ArrayType type = arrayTypeOf(array);
                Text where = array(a, array, steps, line);
                Text index = expr(e.index(), steps, line);
                step(steps, "let " + x + " ← " + java(loadOp(type)) + " " + where.arg() + " " + index.arg(), line);
            }
            case Ir.Load l when l.place() instanceof Ir.FieldPlace f -> {
                Text where = array(a, ShapeHeap.local(f.base()), steps, line);
                Ir.Type field = objects.fieldType(f.className(), f.name());
                boolean convert = field instanceof Ir.ClassType && !field.equals(heap.typeOf(a.local()));
                String read = convert ? scope.fresh("fld") : x;
                String op = fieldOp("getfield", field);
                step(steps, "let " + read + " ← " + java(op) + " " + where.arg() + " (fun c => c." + ShapeObjects.field(f.name()) + ")", line);
                if (convert) step(steps, "let " + x + " := " + objects.convert(field, heap.typeOf(a.local()), read, false), line);
            }
            case Ir.New n -> {
                born(a, x, ShapeNames.ROOT + ShapeObjects.name(n.className()) + ".«#zero»", steps, line);
            }
            case Ir.NewArray n -> {
                Text length = expr(n.length(), steps, line);
                String made = scope.fresh("arr");
                step(steps, "let " + made + " ← " + java("newarray" + leaf((Ir.ArrayType) n.type())) + " " + length.arg(), line);
                born(a, x, made, steps, line);
            }
            case Ir.MultiNewArray n -> {
                List<Text> counts = new ArrayList<>();
                for (Ir.Expr c : n.lengths()) {
                    counts.add(expr(c, steps, line));
                }
                List<String> rest = new ArrayList<>();
                for (Text c : counts.subList(1, counts.size())) {
                    rest.add(c.s());
                }
                String made = scope.fresh("arr");
                // The type is written: the result type is `JArray (JArrayRefN T rest.length)`, which Lean unfolds but instance search does not see through.
                step(steps, "let " + made + " : " + ShapeNames.ROOT + "JArray " + paren(elementType((Ir.ArrayType) n.type())) + " ← " + java("multianewarray" + leaf((Ir.ArrayType) n.type()))
                        + " " + counts.get(0).arg() + " [" + String.join(", ", rest) + "]", line);
                born(a, x, made, steps, line);
            }
            default -> {
                Text v = expr(a.value(), steps, line);
                if (heap.typeOf(a.local()) instanceof Ir.ClassType) {
                    Ir.Type from = referenceType(a.value());
                    String converted;
                    if (a.value() instanceof Ir.Const && !from.equals(heap.typeOf(a.local()))
                            && (objects.trees.root(((Ir.ClassType) from).name()).isPresent() || objects.trees.root(((Ir.ClassType) heap.typeOf(a.local())).name()).isPresent())) {
                        converted = "(" + NONE + " : " + ShapeLayout.leanType(heap.typeOf(a.local())) + ")";
                    } else converted = objects.convert(from, heap.typeOf(a.local()), v.s(), a.narrow());
                    v = new Text(converted, from.equals(heap.typeOf(a.local())) && v.atom());
                }
                step(steps, "let " + x + " := " + v.s(), line);
            }
        }
    }

    /** The array object {@code made} is the tree of a new root, and the local {@code x} holds a reference to it. */
    private void born(Ir.Assign a, String x, String made, List<Step> steps, Optional<Integer> line) throws ShapeException {
        heap.allocated(a).ifPresent(r -> step(steps, "let " + scope.get(r.name()) + " := " + SOME + " " + made, line));
        Ir.Type from = a.value() instanceof Ir.New n ? new Ir.ClassType(n.className()) : heap.typeOf(a.local());
        step(steps, "let " + x + " := " + objects.convert(from, heap.typeOf(a.local()), SOME + " " + made, false), line);
    }

    /** {@code store elem(a, i) := v}: a functional update of the root along the path, or the move of a fresh array into a slot. */
    static String fieldOp(String base, Ir.Type t) {
        return t == Ir.Type.Z || t == Ir.Type.B || t == Ir.Type.S || t == Ir.Type.C ? base + t.descriptor() : base;
    }

    private static String update(String field) throws ShapeException {
        return "(fun c v => { c with " + ShapeObjects.field(field) + " := v })";
    }

    private void store(Ir.Store st, List<Step> steps, Optional<Integer> line) throws ShapeException {
        String base = ShapeHeap.base(st);
        Descent d = descent(st, base, steps, line);
        Text index = st.place() instanceof Ir.ElemPlace e ? expr(e.index(), steps, line) : null;
        Text value;
        Ir.Type movedType = null;
        if (st.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && ShapeObjects.reference(heap.typeOf(p.name()))) {
            Optional<ShapeHeap.RootVar> moved = heap.moved(st).filter(r -> heap.access(st, p.name()) instanceof ShapeHeap.Via);
            boolean rootValue = moved.isPresent() && !heap.maybe(st, p.name());
            if (rootValue) {
                Ir.Type rootType = moved.get().type();
                movedType = heap.typeOf(p.name());
                value = new Text(objects.convert(rootType, movedType, scope.get(moved.get().name()), true), rootType.equals(movedType));
            } else value = array(st, p.name(), steps, line);
        } else value = expr(st.value(), steps, line);
        String operation;
        String prefix;
        if (st.place() instanceof Ir.FieldPlace f) {
            Ir.Type target = objects.fieldType(f.className(), f.name());
            if (target instanceof Ir.ClassType) {
                Ir.Type from = movedType == null ? referenceType(st.value()) : movedType;
                if (!from.equals(target)) {
                    String converted = st.value() instanceof Ir.Const ? "(" + NONE + " : " + ShapeLayout.leanType(target) + ")"
                            : objects.convert(from, target, value.s(), false);
                    value = new Text(converted, false);
                }
            }
            operation = java(fieldOp("putfield", objects.fieldType(f.className(), f.name()))) + " " + d.array().arg() + " " + update(f.name()) + " " + value.arg();
            prefix = "obj";
        } else {
            operation = java(storeOp(arrayTypeOf(base))) + " " + d.array().arg() + " " + index.arg() + " " + value.arg();
            prefix = "arr";
        }
        // M3 reserves the operation temporary even when an unreachable store discards it.
        String made = scope.fresh(prefix);
        if (d.access() instanceof ShapeHeap.Via) {
            step(steps, "let " + made + " ← " + operation, line);
            ascend(d, made, steps, line);
        } else step(steps, "let _ ← " + operation, line);
    }

    /** Replace the argument's tree using the root after all earlier write-backs. */
    private void writeBack(Ir.Code s, String local, String value, List<Step> steps, Optional<Integer> line) throws ShapeException {
        if (!(heap.access(s, local) instanceof ShapeHeap.Via v)) return;
        if (heap.maybe(s, local)) {
            List<Step> present = new ArrayList<>();
            writeBack(s, local, v, value, present, line);
            String root = scope.get(v.root().name());
            conditional(root, scope.get(local), root, present, root, steps, line);
        } else writeBack(s, local, v, value, steps, line);
    }

    private void writeBack(Ir.Code s, String local, ShapeHeap.Via v, String value, List<Step> steps, Optional<Integer> line) throws ShapeException {
        if (objects.nodeOnPath(v.root().type(), v.steps())) {
            List<String> indexes = new ArrayList<>();
            for (var part : v.steps()) {
                indexes.add(part instanceof achates.own.PathStep.Index i ? expr(i.expr(), steps, line).arg() : null);
            }
            String root = scope.get(v.root().name());
            step(steps, "let " + root + " ← " + objects.writePath(v.root().type(), v.steps(), heap.typeOf(local), root,
                    indexes, value, () -> scope.fresh("view")), line);
            return;
        }
        if (v.steps().isEmpty()) {
            value = objects.convert(heap.typeOf(local), v.root().type(), value, true);
            step(steps, "let " + scope.get(v.root().name()) + " := " + value, line);
            return;
        }
        int last = v.steps().size() - 1;
        Descent parents = descent(new ShapeHeap.Via(v.root(), v.steps().subList(0, last)), steps, line);
        achates.own.PathStep part = v.steps().get(last);
        Ir.Type parentType = parents.originalTypes().getLast();
        Ir.Type storedType = switch (part) {
            case achates.own.PathStep.Index i -> ((Ir.ArrayType) parentType).element();
            case achates.own.PathStep.Field f -> objects.fieldType(((Ir.ClassType) parentType).name(), f.name());
        };
        // Only the last parent is needed; converting the replacement needs no read of the old child.
        if (!heap.typeOf(local).equals(storedType)) {
            value = paren(objects.convert(heap.typeOf(local), storedType, value, true));
        }
        String operation = switch (part) {
            case achates.own.PathStep.Index i -> java("aastore") + " " + parents.array().arg() + " " + expr(i.expr(), steps, line).arg() + " " + value;
            case achates.own.PathStep.Field f -> java("putfield") + " " + parents.array().arg() + " " + update(f.name()) + " " + value;
        };
        String made = scope.fresh(part instanceof achates.own.PathStep.Field ? "obj" : "arr");
        step(steps, "let " + made + " ← " + operation, line);
        ascend(parents, made, steps, line);
    }

    /**
     * The code for the compound statement {@code arr[i]} and what follows it. What follows is the continuation of the
     * statement: the rest of the array when there is any, else the end of the array.
     */
    private ShapeDoc compound(Ir.Code s, List<Ir.Code> arr, int i, Kont k, List<Step> steps, BitSet bound) throws ShapeException {
        boolean last = i == arr.size() - 1;
        ShapeDoc.Cont cont = null;
        Dest next = k.normal();
        if (!last) {
            BitSet live = flow.liveAfter(arr, i);
            BitSet takes = (BitSet) flow.written(s).clone();
            takes.and(live);
            List<String> names = new ArrayList<>();
            List<String> types = new ArrayList<>();
            for (int v = takes.nextSetBit(0); v >= 0; v = takes.nextSetBit(v + 1)) {
                names.add(scope.get(flow.vars.get(v)));
                types.add(ShapeLayout.leanType(flow.types.get(v)));
            }
            // What a function made of the code after the statement takes: the live variables that this function has.
            BitSet have = (BitSet) bound.clone();
            have.or(takes);
            have.and(live);
            List<String> liveNames = new ArrayList<>();
            List<String> liveTypes = new ArrayList<>();
            for (int v = have.nextSetBit(0); v >= 0; v = have.nextSetBit(v + 1)) {
                liveNames.add(scope.get(flow.vars.get(v)));
                liveTypes.add(ShapeLayout.leanType(flow.types.get(v)));
            }
            cont = new ShapeDoc.Cont(names, types, liveNames, liveTypes, current.result, current.resultWidth);
            next = new ToCont(cont);
        }
        Kont kn = k.withNormal(next);
        ShapeDoc d = switch (s) {
            case Ir.If f -> {
                Text c = cond(f.cond(), steps, f.line());
                ShapeDoc t = stmts(f.then(), 0, kn, bound);
                ShapeDoc e = stmts(f.els(), 0, kn, bound);
                yield new ShapeDoc.If(c.s(), f.line(), t, e);
            }
            case Ir.Switch sw -> switchDoc(sw, steps, kn, bound);
            case Ir.Block b -> stmts(b.body(), 0, kn.withBrk(b.id(), next), bound);
            case Ir.Loop l -> region(s, l.body(), l.id(), true, l.id(), arr, i, next, k, steps);
            case Ir.Outlined o -> region(s, flow.outlines.get(o.outline()).body(), -1, false, o.outline(), arr, i, next, k, steps);
            default -> throw new IllegalStateException("internal: " + s + " is not a compound statement");
        };
        if (cont != null) {
            // After the statement, a variable that it assigns and that the code after it reads has a value on every path.
            BitSet after = (BitSet) bound.clone();
            BitSet got = (BitSet) flow.written(s).clone();
            got.and(flow.liveAfter(arr, i));
            after.or(got);
            cont.body = stmts(arr, i + 1, k, after);
            if (cont.uses == 0) {
                throw new IllegalStateException("internal: no path reaches the code after a statement of " + method.id()
                        + " that cannot complete normally");
            }
            d = new ShapeDoc.LetCont(cont, d);
        }
        return finish(steps, d);
    }

    /**
     * A switch is a chain of tests on the value of the selector, one for each case in the order of the IR, and the default
     * last: {@code if sel == k1 || sel == k2 then ... else if ... else <default>}. Each test is the runtime's own
     * {@code Java.icmpeq}, the comparison of the IR. (It is not a Lean {@code match}: a {@code match} inside a recursive
     * definition costs the kernel time and memory that grow with the nesting of the matches and with a constant in the
     * selector, 3 GB for a handful of cases (docs/naming.md, "Control flow"), where a chain of two hundred tests builds
     * in a few seconds.) A selector that is not a variable is held in a name first, so that it is computed once.
     */
    private ShapeDoc switchDoc(Ir.Switch sw, List<Step> steps, Kont kn, BitSet bound) throws ShapeException {
        Text sel = expr(sw.selector(), steps, sw.line());
        ShapeDoc dflt = stmts(sw.dflt(), 0, kn, bound);
        if (sw.cases().isEmpty()) {
            return dflt;
        }
        String selector = sel.s();
        if (!(sw.selector() instanceof Ir.Load) && !(sw.selector() instanceof Ir.Const)) {
            selector = scope.fresh("sel");
            step(steps, "let " + selector + " := " + sel.s(), sw.line());
        } else {
            selector = sel.arg();
        }
        List<String> conds = new ArrayList<>();
        List<ShapeDoc> arms = new ArrayList<>();
        for (Ir.Case c : sw.cases()) {
            StringBuilder test = new StringBuilder();
            for (Integer key : c.keys()) {
                if (test.length() > 0) {
                    test.append(" || ");
                }
                test.append(java("icmpeq")).append(' ').append(selector).append(' ')
                        .append(constant(new Ir.Const(Ir.Type.I, Integer.toString(key))).arg());
            }
            conds.add(test.toString());
            arms.add(stmts(c.body(), 0, kn, bound));
        }
        ShapeDoc d = dflt;
        for (int k = conds.size() - 1; k >= 0; k--) {
            d = new ShapeDoc.If(conds.get(k), k == 0 ? sw.line() : Optional.empty(), arms.get(k), d);
        }
        return d;
    }

    // ---- loops and outlined blocks ----

    /**
     * The call of the function of a loop or an outlined block, and the code that goes on with the way it was left.
     *
     * @param own the id of the loop (its {@code break} is a normal exit, its {@code continue} is the repeat), or -1
     * @param id the id of the loop or of the outline, for the name
     */
    private ShapeDoc region(Ir.Code s, List<Ir.Code> body, int own, boolean loop, int id, List<Ir.Code> arr, int i, Dest next,
            Kont k, List<Step> steps) throws ShapeException {
        Region r = new Region();

        // Which ways out of the body there are: a normal exit first (the loop's own break, or the end of an outlined
        // block that can complete), then the jumps to labels outside in the order they occur, the return last.
        BitSet inside = flow.labelsIn(body);
        List<ShapeFlow.Exit> found = flow.jumpsOut(body, inside, own);
        List<ShapeFlow.Exit> exits = new ArrayList<>();
        boolean normal = loop ? found.contains(new ShapeFlow.Exit(ShapeFlow.Kind.NORMAL, 0)) : flow.completes(body);
        if (normal) {
            exits.add(new ShapeFlow.Exit(ShapeFlow.Kind.NORMAL, 0));
        }
        boolean returns = false;
        for (ShapeFlow.Exit e : found) {
            if (e.kind() == ShapeFlow.Kind.RETURN) {
                returns = true;
            } else if (e.kind() != ShapeFlow.Kind.NORMAL) {
                exits.add(e);
            }
        }
        if (returns || exits.isEmpty()) {
            // A region with no way out never gives a result; it is given the type of the one that every function can
            // give, so that the code after it has a type (it is not run).
            exits.add(new ShapeFlow.Exit(ShapeFlow.Kind.RETURN, 0));
        }
        r.exits = exits;
        r.hasRet = exits.get(exits.size() - 1).kind() == ShapeFlow.Kind.RETURN;
        r.tag = exits.size() > 1;

        // What each exit hands back: the variables the region writes and the code it returns to reads.
        BitSet written = flow.written(body);
        r.payload = new BitSet[exits.size()];
        BitSet comps = new BitSet();
        for (int e = 0; e < exits.size(); e++) {
            ShapeFlow.Exit x = exits.get(e);
            BitSet live = switch (x.kind()) {
                case NORMAL -> flow.liveAfter(arr, i);
                case BREAK -> flow.brkLive(x.target());
                case CONTINUE -> flow.contLive(x.target());
                case RETURN -> returnLive();
            };
            BitSet p = (BitSet) live.clone();
            p.and(written);
            r.payload[e] = p;
            comps.or(p);
        }
        r.comps = new ArrayList<>();
        for (int v = comps.nextSetBit(0); v >= 0; v = comps.nextSetBit(v + 1)) {
            r.comps.add(v);
        }

        // What it takes: the variables that are live where it starts and that it mentions.
        BitSet takes = (BitSet) flow.liveIn(s).clone();
        takes.and(flow.mentioned(body));
        List<String> parts = new ArrayList<>(methodFn.parts);
        parts.add((loop ? "loop" : "outline") + id);
        ShapeFn fn = new ShapeFn(methodFn.method, loop ? ShapeFn.Kind.LOOP : ShapeFn.Kind.OUTLINE, id, parts,
                ShapeNames.comment(method.id()) + (loop ? " loop " : " outline ") + id);
        List<String> binders = new ArrayList<>();
        List<String> args = new ArrayList<>();
        for (int v = takes.nextSetBit(0); v >= 0; v = takes.nextSetBit(v + 1)) {
            String name = scope.get(flow.vars.get(v));
            binders.add("(" + name + " : " + ShapeLayout.leanType(flow.types.get(v)) + ")");
            args.add(name);
        }
        fn.unit = binders.isEmpty();
        if (fn.unit) {
            binders.add("(_ : " + ShapeNames.ROOT + "Unit)");
        }
        fn.binders = binders;
        fn.args = args;
        List<String> result = r.resultComponents();
        fn.result = resultType(result);
        fn.resultWidth = Math.max(1, result.size());
        r.fn = fn;
        fns.add(fn);

        // The function: the context in which its body is written.
        Map<Integer, Dest> brk = new HashMap<>();
        Map<Integer, Dest> cont = new HashMap<>();
        Dest normalDest = new Dead("the end of the function " + fn.name() + ", which cannot complete normally");
        RetDest ret = new NoReturn();
        for (int e = 0; e < exits.size(); e++) {
            ShapeFlow.Exit x = exits.get(e);
            Leave exit = new Leave(r, e);
            switch (x.kind()) {
                case NORMAL -> {
                    if (loop) {
                        brk.put(own, exit);
                    } else {
                        normalDest = exit;
                    }
                }
                case BREAK -> brk.put(x.target(), exit);
                case CONTINUE -> cont.put(x.target(), exit);
                case RETURN -> ret = exit;
            }
        }
        if (loop) {
            normalDest = new LoopCall(fn);
            cont.put(own, normalDest);
        }
        Kont kr = new Kont(normalDest, brk, cont, ret);
        BitSet inside2 = takes;
        fn.body = inFn(fn, () -> stmts(body, 0, kr, inside2));

        // The call, and then the code that goes on with the exit that was taken.
        String ret1 = r.hasRet && returnsValue() ? scope.fresh("ret") : null;
        String tag1 = r.tag ? scope.fresh("tag") : null;
        List<String> pattern = new ArrayList<>();
        for (int v : r.comps) {
            pattern.add(scope.get(flow.vars.get(v)));
        }
        if (ret1 != null) {
            pattern.add(ret1);
        }
        if (r.tag) {
            pattern.add(tag1);
        }
        String binder = switch (pattern.size()) {
            case 0 -> "_";
            case 1 -> pattern.get(0);
            default -> "(" + String.join(", ", pattern) + ")";
        };
        steps.add(new Step(ShapeDoc.Piece.call("let " + binder + " ← ", fn, fn.argsText()), Optional.empty()));

        List<ShapeDoc> outs = new ArrayList<>();
        for (int e = 0; e < exits.size(); e++) {
            ShapeFlow.Exit x = exits.get(e);
            outs.add(switch (x.kind()) {
                case NORMAL -> next.go();
                case BREAK -> k.brk(x.target()).go();
                case CONTINUE -> k.cont(x.target()).go();
                case RETURN -> k.ret().go(ret1 == null ? null : new Text(ret1, true), Optional.empty());
            });
        }
        // The exit that was taken, by its tag: a chain of tests, the last exit as the final else.
        ShapeDoc d = outs.get(outs.size() - 1);
        for (int e = outs.size() - 2; e >= 0; e--) {
            d = new ShapeDoc.If(tag1 + " = " + e, Optional.empty(), outs.get(e), d);
        }
        return d;
    }

    /** What is live at a {@code return}: the roots of the written parameters, which the function hands back. */
    private BitSet returnLive() {
        BitSet b = new BitSet();
        heap.returned.forEach(w -> b.set(flow.var(w.name())));
        return b;
    }

    private static String paren(String type) {
        return ShapeLayout.paren(type);
    }

    // ---- expressions ----

    /** Lean text for an expression, and whether it is one token or a parenthesized group (safe as an argument). */
    record Text(String s, boolean atom) {
        String arg() {
            return atom ? s : "(" + s + ")";
        }
    }

    private static String java(String op) {
        return ShapeNames.ROOT + "Java." + op;
    }

    private Callee callee(Ir.Call c) {
        Callee callee = callees.get(c.target());
        if (callee == null) {
            throw new ShapeVerdict("internal: " + method.id() + " calls " + c.target() + ", which is not a method of the document");
        }
        return callee;
    }

    private static String narrow(Ir.Type t, boolean out) {
        String stem = out ? "to" : "of";
        if (t == Ir.Type.Z) return java(stem + "Bool");
        if (t == Ir.Type.B) return java(stem + "Byte");
        if (t == Ir.Type.S) return java(stem + "Short");
        if (t == Ir.Type.C) return java(stem + "Char");
        return null;
    }

    private void call(Ir.Code s, String target, Ir.Call call, List<Step> steps, Optional<Integer> line) throws ShapeException {
        if (!callees.containsKey(call.target()) && achates.ir.JdkModels.lookup(call.target()) != null) {
            jdkCall(s, target, call, steps, line);
            return;
        }
        Callee callee = callee(call);
        // Evaluate scalar divisions first, then read argument paths in parameter order.
        List<Text> values = new ArrayList<>();
        for (Ir.Expr arg : call.args()) values.add(expr(arg, steps, line));
        StringBuilder args = new StringBuilder();
        for (int k = 0; k < values.size(); k++) {
            Ir.Expr arg = call.args().get(k);
            Ir.Type type = callee.method().ordinaryParams().get(k).type();
            Text value = values.get(k);
            if (ShapeObjects.reference(type) && arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                value = array(s, p.name(), steps, line);
            } else if (narrow(type, true) != null) value = app(narrow(type, true), value);
            if (type instanceof Ir.ClassType) value = boundaryValue(arg, referenceType(arg), type, value);
            args.append(' ').append(value.arg());
        }
        List<Integer> writes = heap.callWrites(call);
        boolean ctor = ShapeObjects.constructor(callee.method());
        boolean result = !ctor && callee.ret() != Ir.Type.V;
        String conversion = narrow(callee.ret(), false);
        boolean classConversion = target != null && callee.ret() instanceof Ir.ClassType && !callee.ret().equals(heap.typeOf(target));
        String res = null;
        List<String> binders = new ArrayList<>();
        if (result) {
            res = target == null ? "_" : writes.isEmpty() ? conversion == null && !classConversion ? scope.get(target) : scope.fresh("b") : scope.fresh("res");
            binders.add(res);
        }
        List<String> wbs = new ArrayList<>();
        for (int k : writes) {
            String wb = heap.resolved(s) ? scope.fresh("wb") : "_";
            wbs.add(wb);
            binders.add(wb);
        }
        String binder = binders.isEmpty() ? "_" : binders.size() == 1 ? binders.get(0) : "(" + String.join(", ", binders) + ")";
        // The binders have the callee's declared types; write-backs restore each caller view's type.
        for (int j = 0; j < writes.size(); j++) {
            Ir.Expr arg = call.args().get(writes.get(j));
            if (arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                Ir.Type parameter = callee.method().ordinaryParams().get(writes.get(j)).type();
                wbs.set(j, objects.convert(parameter, heap.typeOf(p.name()), wbs.get(j), true));
            }
        }
        steps.add(new Step(ShapeDoc.Piece.call("let " + binder + " ← ", callee.fn(), args.toString()), line));
        if (heap.resolved(s)) {
            for (int j = 0; j < writes.size(); j++) {
                Ir.Expr arg = call.args().get(writes.get(j));
                if (arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) writeBack(s, p.name(), wbs.get(j), steps, line);
            }
        }
        if (target != null && result) {
            if (!writes.isEmpty() || conversion != null || classConversion) {
                String value = classConversion ? objects.convert(callee.ret(), heap.typeOf(target), res, false) : conversion == null ? res : conversion + " " + res;
                step(steps, "let " + scope.get(target) + " := " + value, line);
            }
            // Keep the callee's concrete result in the root, before injection into a node-typed target.
            String held = writes.isEmpty() && !classConversion ? scope.get(target) : res;
            heap.allocated(s).ifPresent(r -> step(steps, "let " + scope.get(r.name()) + " := " + held, line));
        }
    }

    /** Ordinary class boundaries inject the same variant; a null constant carries no class. */
    private Text boundaryValue(Ir.Expr expr, Ir.Type from, Ir.Type to, Text value) throws ShapeException {
        if (from.equals(to)) return value;
        String converted = expr instanceof Ir.Const ? "(" + NONE + " : " + ShapeLayout.leanType(to) + ")"
                : objects.convert(from, to, value.s(), false);
        return new Text(converted, false);
    }

    /** Fixed runtime rows: a void write model returns the array alone, and copyOf returns only its fresh value. */
    private void jdkCall(Ir.Code s, String target, Ir.Call call, List<Step> steps, Optional<Integer> line) throws ShapeException {
        var row = achates.ir.JdkModels.lookup(call.target());
        jdkImports.add(row.module()); // The model's fixed body dependencies are internal to its runtime module.
        List<Text> values = new ArrayList<>();
        for (Ir.Expr arg : call.args()) values.add(expr(arg, steps, line));
        StringBuilder args = new StringBuilder();
        for (int k = 0; k < values.size(); k++) {
            Text value = values.get(k);
            Ir.Type type = row.params().get(k);
            Ir.Expr arg = call.args().get(k);
            if (type.isReference() && arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                value = array(s, p.name(), steps, line);
            } else if (narrow(type, true) != null) value = app(narrow(type, true), value);
            args.append(' ').append(value.arg());
        }
        // KU2/N6: bind the descriptor-width result before its JVM access conversion.
        String conversion = narrow(row.ret(), false);
        if (target != null && conversion != null) {
            String binder = scope.fresh("b");
            step(steps, "let " + binder + " ← " + ShapeNames.ROOT + row.model() + args, line);
            step(steps, "let " + scope.get(target) + " := " + conversion + " " + binder, line);
            return;
        }
        if (!row.writes().isEmpty()) {
            String wb = heap.resolved(s) ? scope.fresh("wb") : "_";
            step(steps, "let " + wb + " ← " + ShapeNames.ROOT + row.model() + args, line);
            if (heap.resolved(s)) {
                int k = row.writes().get(0);
                var local = (Ir.LocalPlace) ((Ir.Load) call.args().get(k)).place();
                writeBack(s, local.name(), wb, steps, line);
            }
        } else {
            String binder = target == null ? "_" : scope.get(target);
            step(steps, "let " + binder + " ← " + ShapeNames.ROOT + row.model() + args, line);
            if (target != null) heap.allocated(s).ifPresent(r -> step(steps, "let " + scope.get(r.name()) + " := " + binder, line));
        }
    }

    private Text cond(Ir.Cond c, List<Step> steps, Optional<Integer> line) throws ShapeException {
        return switch (c) {
            case Ir.Cmp cmp -> {
                Text left = expr(cmp.left(), steps, line);
                Text right = expr(cmp.right(), steps, line);
                yield new Text(java(cmp.op().name()) + " " + left.arg() + " " + right.arg(), false);
            }
            // a test of a reference reads no object (L27): the snapshot is null or it is not
            case Ir.NullCmp n -> app(java(n.op().name()), expr(n.arg(), steps, line));
        };
    }

    /**
     * Lean text for {@code e}. A division is a step, written before the text is used: its operands are rendered first,
     * left then right, so the steps come in the order in which the JVM evaluates the divisions.
     */
    private Text expr(Ir.Expr e, List<Step> steps, Optional<Integer> line) throws ShapeException {
        return switch (e) {
            case Ir.Test t -> new Text(objects.test(t.className(), referenceType(t.arg()), expr(t.arg(), steps, line).s()), false);
            case Ir.Const c -> constant(c);
            case Ir.New n -> throw new IllegalStateException("internal: new is a whole statement (V-HEAP-1)");
            case Ir.Load l -> {
                if (l.place() instanceof Ir.FieldPlace f) {
                    throw new IllegalStateException("internal: field reads are whole statements (V-HEAP-1)");
                }
                if (!(l.place() instanceof Ir.LocalPlace p)) {
                    throw new IllegalStateException("internal: " + method.id() + " reads an element inside an expression (V-HEAP-1 makes it a whole statement)");
                }
                yield new Text(scope.get(p.name()), true);
            }
            case Ir.Unop u -> app(java(u.op().name()), expr(u.arg(), steps, line));
            case Ir.Conv c -> app(java(c.op().name()), expr(c.arg(), steps, line));
            case Ir.Binop b -> {
                Text left = expr(b.left(), steps, line);
                Text right = expr(b.right(), steps, line);
                if (!b.op().needsDivisorCheck()) {
                    yield app(java(b.op().name()), left, right);
                }
                String base = b.op() == Ir.BinOp.idiv || b.op() == Ir.BinOp.ldiv ? "q" : "r";
                String name = scope.fresh(base);
                step(steps, "let " + name + " ← " + java(b.op().name()) + " " + left.arg() + " " + right.arg(), line);
                yield new Text(name, true);
            }
            case Ir.Alen a -> {
                // the length of the object the local names, which no write changes; the check.nonnull before it (V-NN-1) makes it total
                String name = scope.fresh("len");
                step(steps, "let " + name + " ← " + java("arraylength") + " " + scope.get(ShapeHeap.local(a.array())), line);
                yield new Text(name, true);
            }
            case Ir.NewArray n -> throw new IllegalStateException("internal: " + method.id() + " allocates inside an expression (V-HEAP-1 makes it a whole statement)");
            case Ir.MultiNewArray n -> throw new IllegalStateException("internal: " + method.id() + " allocates inside an expression (V-HEAP-1 makes it a whole statement)");
        };
    }

    private Ir.Type referenceType(Ir.Expr expr) {
        if (expr instanceof Ir.Const c) return c.type();
        if (expr instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) return heap.typeOf(p.name());
        throw new IllegalStateException("a pure reference expression is a local load or null (V-HEAP-1): " + expr);
    }

    private static Text app(String fn, Text... args) {
        StringBuilder sb = new StringBuilder(fn);
        for (Text a : args) {
            sb.append(' ').append(a.arg());
        }
        return new Text(sb.toString(), false);
    }

    private Text constant(Ir.Const c) throws ShapeException {
        if (ShapeObjects.reference(c.type())) {
            // the null reference of an array type (the only constant of one): the type is written, `Java.isnull` has no argument to infer it from
            return new Text("(" + NONE + " : " + ShapeLayout.leanType(c.type()) + ")", true);
        }
        String width = c.type() == Ir.Type.I ? "32" : "64";
        String v = c.value();
        // A negative constant is the negation of the bit vector of its magnitude: -MIN = MIN at the width, so the
        // values at both ends of the range are right (checked in the tests, by running them).
        return v.startsWith("-") ? new Text("(-" + v.substring(1) + "#" + width + ")", true) : new Text(v + "#" + width, true);
    }

    /** The Lean type of the elements of an array of type {@code t}. */
    private static String elementType(Ir.ArrayType t) {
        return ShapeLayout.leanType(t.element());
    }
}
