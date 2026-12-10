package achates.own;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.SortedMap;
import java.util.SortedSet;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * The flow analysis of {@code docs/ownership.md} sections 4 and 5, for one lifted method: the bindings of its reference locals at every statement, the
 * reasons that a use of an unusable binding or a rule of section 6 gives, the parameters read and written, and the resolution of section 9.
 *
 * <p>From M4-T1d the analysis covers objects: a path goes through fields as well as elements ({@link PathStep}), a {@code new} makes a root, a store into a
 * field is a move, a copy or a write of a scalar, and the state of a constructor holds {@code DA} and {@code L} (section 4). Calls use the current
 * summaries of the callee's SCC and the final summaries of other callees (section 5.1).
 *
 * <p>It follows the text as written: every statement is judged in the state before it, a statement in the unreachable state {@link State#BOT} is
 * judged by nothing, a loop is iterated to its fixpoint and judged once more in it ("The iteration"), and the states that a {@code break} or a
 * {@code continue} sends are those of the last pass over the loop that holds them. Nothing here depends on the order in which a map is iterated.
 *
 * <p>The analysis recurses with the nesting of the statements and, through an {@code outlined} statement, into the outline's body in place, so a
 * chain of outlines is as deep as the sum of its levels. It runs on a thread with a large stack ({@link OwnChecker}) and gives up, with a
 * {@link LimitException}, at {@link #MAX_DEPTH} levels, and when it has judged {@link #MAX_STEPS} statements (a nest of loops is judged twice or
 * more for each pass of the loop around it). At the same dispatcher, {@link #checkPathLimit} checks the third limit: paths of the state and
 * shapes of the method's summary have at most {@code maxPathSteps} steps. These are section 1's "Limits"; a document that meets one gets no manifest.
 */
final class MethodAnalysis {
    /** The most statements that the analysis of one method judges, passes of a loop counted (section 1, "Limits"). */
    static final long MAX_STEPS = 1_000_000L;

    /** The most levels of statements that the analysis nests, an outline's body counted where it stands (section 1, "Limits"). */
    static final int MAX_DEPTH = 100_000;

    /** One method's counter, shared by all its SCC rounds (section 1, Limits). */
    static final class Budget {
        final long maxSteps;
        private long steps;

        Budget(long maxSteps) {
            this.maxSteps = maxSteps;
        }

        void take(String id) {
            if (++steps > maxSteps) {
                throw new LimitException(id + " needs more than " + maxSteps + " statement judgements (a nest of loops is judged again for each pass of the loop around it)");
            }
        }
    }

    /** The analysis of a method went past one of its limits. */
    static final class LimitException extends RuntimeException {
        private static final long serialVersionUID = 1L;

        LimitException(String message) {
            super(message);
        }
    }

    /**
     * What the analysis found: the checker's own reasons (empty when the method is in {@code S}), the summary of section 5.1 as the two sets of shapes
     * {@code R} and {@code W}, the resolution.
     */
    record Judgement(Set<Ir.Reason> reasons, SortedSet<Shape> readShapes, SortedSet<Shape> writeShapes, SortedMap<StmtAddr, StatementFacts> facts) {
        /** The parameters that occur in {@code R}: the manifest's {@code reads} (section 8), by position. */
        SortedSet<Integer> reads() {
            return params(readShapes);
        }

        /** The parameters that occur in {@code W}: the manifest's {@code writes}, by position. */
        SortedSet<Integer> writes() {
            return params(writeShapes);
        }

        private static SortedSet<Integer> params(Set<Shape> shapes) {
            SortedSet<Integer> out = new TreeSet<>();
            shapes.forEach(sh -> out.add(sh.param()));
            return out;
        }
    }

    private static final class Facts {
        final SortedMap<String, Bound> uses = new TreeMap<>();
        Root allocates;
        Root moves;
        boolean copies;
    }

    private final Ir.Lifted method;
    private final Map<String, Ir.Type> types;
    private final Map<Integer, List<Ir.Code>> outlines = new TreeMap<>();
    private final Map<StmtAddr, Integer> allocations;
    private final TypeClasses classes;
    private final Map<String, Ir.Lifted> callees;
    private final Map<String, Summary> summaries;
    private final boolean returnsRef;
    /** Section 4, "Definite assignment": the method is a constructor, so its state holds {@code DA}. */
    private final boolean ctor;
    /** Section 4, "The receiver of a value class": the method is a constructor of a value class, so its state holds {@code L} too. */
    private final boolean valueCtor;
    /** The class of the receiver of a constructor, and the fields of that class that have an array or class type (the ones {@code DA} is about). */
    private final String thisClass;
    private final List<String> refFields;
    /** The path of the receiver itself, {@code (P(0))}. */
    private static final Path THIS = new Path(Root.param(0), List.of());
    private final Budget budget;
    private final int maxDepth;
    /** Diagnostics for a method already rejected for open types: nullness only, never ownership paths or effects. */
    private final boolean classFlowsOnly;
    /** In that pass a path is only a non-null marker, with no identity or field/index steps. */
    private static final Binding NONNULL = Binding.ref(new Path(Root.param(0), List.of()));

    /** True in the judged pass only: a report, a read, a write and a resolution entry are made there and nowhere else. */
    private boolean report = true;
    private int depth;
    private final Map<Integer, State> brk = new TreeMap<>();
    /** TJ0: the type that allocation statement n makes, recorded where it runs (a root with no entry has every class). */
    private final Map<Integer, Ir.Type> allocTypes = new TreeMap<>();
    /** TB: L. */
    private final int maxPathSteps;
    /** TB: the method's own summary as its round began. */
    private final Summary ownSummary;
    /** TJ2: the store's moved value path. Keep move's reviewed signature and patch preimages; its root alone loses the value's type (O9). */
    private Path movedValue;
    private final Map<Integer, State> cont = new TreeMap<>();
    private final Set<Ir.Reason> reasons = new TreeSet<>(Reasons.ORDER);
    private final SortedSet<Shape> reads = new TreeSet<>();
    private final SortedSet<Shape> writes = new TreeSet<>();
    private final SortedMap<StmtAddr, Facts> facts = new TreeMap<>();

    private MethodAnalysis(Ir.Lifted method, Map<String, Ir.Type> types, Map<StmtAddr, Integer> allocations, TypeClasses classes,
            Map<String, Ir.Lifted> callees, Map<String, Summary> summaries, Budget budget, int maxDepth, boolean classFlowsOnly) {
        this.method = method;
        this.types = types;
        this.allocations = allocations;
        this.classes = classes;
        this.callees = callees;
        this.summaries = summaries;
        this.budget = budget;
        this.maxDepth = maxDepth;
        this.classFlowsOnly = classFlowsOnly;
        this.returnsRef = method.ret().type().isReference();
        method.outlines().forEach(o -> outlines.put(o.id(), o.body()));
        this.ctor = isConstructor(method);
        Ir.Type receiver = ctor ? method.ordinaryParams().get(0).type() : null;
        this.thisClass = receiver instanceof Ir.ClassType c ? c.name() : null;
        this.valueCtor = ctor && classes.isValueClass(receiver);
        this.refFields = ctor ? classes.referenceFields(thisClass) : List.of();
        this.maxPathSteps = computeL();
        this.ownSummary = summaries.get(method.id());
    }

    /**
     * A constructor: an instance method (it has a receiver, by the count of its parameters, never by the name {@code this}) whose name is {@code <init>}.
     * The receiver is its first parameter (V-SIG-1), the object that is being built.
     */
    static boolean isConstructor(Ir.Lifted m) {
        return FunctionNames.split(m.id()).name().equals("<init>") && m.hasReceiver();
    }

    /** Judges {@code m}; {@code types} and {@code allocations} are those of {@link Scan}. */
    static Judgement judge(Ir.Lifted m, Map<String, Ir.Type> types, Map<StmtAddr, Integer> allocations, TypeClasses classes) {
        return judge(m, types, allocations, classes, MAX_STEPS, MAX_DEPTH);
    }

    /** As {@link #judge(Ir.Lifted, Map, Map, TypeClasses)} with the limits of the caller's choice (the tests use small ones). */
    static Judgement judge(Ir.Lifted m, Map<String, Ir.Type> types, Map<StmtAddr, Integer> allocations, TypeClasses classes, long maxSteps, int maxDepth) {
        return judge(m, types, allocations, classes, Map.of(), Map.of(), new Budget(maxSteps), maxDepth);
    }

    /** Judges one SCC round with the caller's summaries and the counter for all rounds of this method. */
    static Judgement judge(Ir.Lifted m, Map<String, Ir.Type> types, Map<StmtAddr, Integer> allocations, TypeClasses classes,
            Map<String, Ir.Lifted> callees, Map<String, Summary> summaries, Budget budget, int maxDepth) {
        MethodAnalysis a = new MethodAnalysis(m, types, allocations, classes, callees, summaries, budget, maxDepth, false);
        a.run();
        SortedMap<StmtAddr, StatementFacts> out = new TreeMap<>();
        a.facts.forEach((addr, f) -> out.put(addr, new StatementFacts(f.uses, Optional.ofNullable(f.allocates), Optional.ofNullable(f.moves), f.copies)));
        return new Judgement(Collections.unmodifiableSet(a.reasons), a.reads, a.writes, out);
    }

    /**
     * Section 3's class-flow reasons for a method already rejected by {@link #unsupportedTypes}. The shared control-flow
     * engine keeps the null pruning, loop iteration, break/continue and outlines of section 5. Each reference binding is
     * unassigned, null, non-null or their join; it has no ownership path. Field loads therefore cannot grow paths around
     * a cycle of open field types. Only reasons are returned, never a judgement, summary or emitter resolution.
     */
    static Set<Ir.Reason> classFlowReasons(Ir.Lifted m, Map<String, Ir.Type> types, TypeClasses classes,
            Map<String, Ir.Lifted> callees, Budget budget, int maxDepth) {
        MethodAnalysis a = new MethodAnalysis(m, types, Map.of(), classes, callees, Map.of(), budget, maxDepth, true);
        a.run();
        Set<Ir.Reason> out = new TreeSet<>(Reasons.ORDER);
        a.reasons.stream().filter(r -> r.code().equals("UNSUPPORTED_TYPE")).forEach(out::add);
        return Collections.unmodifiableSet(out);
    }

    /**
     * Section 3: a parameter ({@code this} included), a local, the result and a {@code const} of the method must have a type that the type classes have a
     * rule for: a scalar, a primitive array, the type of a value class or of an owned class. One of an open class is
     * {@code UNSUPPORTED_TYPE:<descriptor>}, once for each distinct descriptor and with no line. {@code consts} are the class types of the method's
     * constants ({@link Scan#constClasses}).
     */
    static List<Ir.Reason> unsupportedTypes(Ir.Lifted m, TypeClasses classes, Set<Ir.ClassType> consts) {
        Set<Ir.Reason> out = new TreeSet<>(Reasons.ORDER);
        for (Ir.Param p : m.ordinaryParams()) {
            if (!classes.supported(p.type(), false)) {
                out.add(Reasons.of("UNSUPPORTED_TYPE", p.type().descriptor(), Optional.empty()));
            }
        }
        for (Ir.Local l : m.locals()) {
            if (!classes.supported(l.type(), false)) {
                out.add(Reasons.of("UNSUPPORTED_TYPE", l.type().descriptor(), Optional.empty()));
            }
        }
        if (!classes.supported(m.ret().type(), true)) {
            out.add(Reasons.of("UNSUPPORTED_TYPE", m.ret().type().descriptor(), Optional.empty()));
        }
        String owner = m.id().substring(0, m.id().indexOf('#'));
        if (isConstructor(m) && classes.trees.isNode(owner)) out.add(Reasons.of("UNSUPPORTED_TYPE", new Ir.ClassType(owner).descriptor(), Optional.empty()));
        for (Ir.ClassType c : consts) {
            if (!classes.supported(c, false)) {
                out.add(Reasons.of("UNSUPPORTED_TYPE", c.descriptor(), Optional.empty()));
            }
        }
        return new ArrayList<>(out);
    }

    /** A reference local: a parameter or local of an array type or of a class type (the methods that name an open class were refused before). */
    private boolean isRef(String x) {
        return types.get(x).isReference();
    }

    private void run() {
        // Initial state (section 5): a reference parameter of position k, `this` included, is Ref((P(k))); no other local has a binding. In a constructor the
        // receiver is Ref((P(0))) too, the object being built, and DA is empty (section 4, "Definite assignment").
        Map<String, Binding> init = new TreeMap<>();
        for (int k = 0; k < method.ordinaryParams().size(); k++) {
            Ir.Param p = method.ordinaryParams().get(k);
            if (p.type().isReference()) {
                Binding b = classFlowsOnly ? NONNULL : Binding.ref(new Path(Root.param(k), List.of()));
                init.put(p.name(), SlotFlags.nullable(p) ? b.join(Binding.NULL) : b);
            }
        }
        State entry = ctor ? State.ofConstructor(init) : State.of(init);
        if (!classFlowsOnly) {
            for (var param : init.entrySet()) entry = entry.read(param.getKey(), param.getValue());
        }
        seq(method.code(), StmtAddr.list(-1), entry);
    }

    // ---- what a judged pass records ----------------------------------------------------------------------------------------

    private void rep(String code, Optional<Integer> line) {
        if (report && !classFlowsOnly) {
            reasons.add(Reasons.of(code, line));
        }
    }

    private void rep(String code, String detail, Optional<Integer> line) {
        if (report && (!classFlowsOnly || code.equals("UNSUPPORTED_TYPE"))) {
            reasons.add(Reasons.of(code, detail, line));
        }
    }

    /**
     * Section 3, "Class flow": where a value of a class type flows into a place of a class type, the two descriptors must be equal, else the method is
     * {@code UNSUPPORTED_TYPE} with the descriptor of the place that receives the value. A {@code null} has no class and flows anywhere (it is no flow
     * of a local); two array types are equal by V-ASG-1 and V-STORE-1, so only class types are compared.
     */
    private void flow(Ir.Type place, Ir.Type value, Optional<Integer> line) {
        if (place instanceof Ir.ClassType p && value instanceof Ir.ClassType v && !p.equals(v)
                && !(classes.trees.isNode(p.name()) && classes.trees.below(v.name(), p.name()))) {
            rep("UNSUPPORTED_TYPE", p.descriptor(), line);
        }
    }

    private Facts facts(StmtAddr a) {
        return facts.computeIfAbsent(a, k -> new Facts());
    }

    /** {@code read(q)} of section 5: the shape of {@code q} joins {@code R} when {@code q} is rooted at a parameter. */
    private void read(Path p) {
        if (report && !classFlowsOnly && p.root().parameter()) {
            reads.add(Shape.of(p));
        }
    }

    /** KN4 (a′): every store and callee write, independent of its value and reports. */
    private State write(State st, CallAccess slot, Optional<Integer> line) {
        if (slot.argument().root().frozen()) rep("STATIC_ARRAY_WRITE", line);
        Shape shape = slot.shape();
        if (report && !classFlowsOnly && shape != null) writes.add(shape);
        return st.invalidate(slot::covers);
    }

    // ---- uses (section 4) --------------------------------------------------------------------------------------------------

    /**
     * A use of {@code x}: classified, and an unusable binding reported. Returns the binding as it is: after a report the state goes on as it was, so
     * that the reasons do not depend on the order in which the analysis meets the statements.
     */
    private Binding use(String x, State st, StmtAddr a, Optional<Integer> line) {
        return use(x, st, a, line, "NULL_ELEMENTS", false);
    }

    /**
     * As {@link #use(String, State, StmtAddr, Optional)}, with the code for a maybe-null binding: {@code NULL_ELEMENTS} for every use but the value that a
     * {@code store} writes into a field of an array or class type, for which it is {@code NULLABLE_FIELD} (section 4, "Uses").
     */
    private Binding use(String x, State st, StmtAddr a, Optional<Integer> line, String maybeNullCode, boolean permitsNull) {
        Binding b = st.get(x);
        if (b.isUnassigned()) {
            // V-USE-2 guarantees that a local is assigned on every path to a use of it, and the analysis only prunes paths, so this is the validator's
            // failure and not a verdict: the checker gives no manifest rather than a verdict on a binding it does not have.
            throw new IllegalStateException(method.id() + ": the local " + x + " is used before it is assigned (V-USE-2)");
        }
        if (b.isRef() || b.isNull() || b.isMaybe() && permitsNull) {
            if (report && !classFlowsOnly) {
                facts(a).uses.put(x, b.bound());
            }
            return b;
        }
        if (b.stale() || b.paths().size() >= 2) {
            rep("AMBIGUOUS_PATH", line);
        }
        if (!permitsNull && b.nullable() && !b.paths().isEmpty()) {
            rep(maybeNullCode, line);
        }
        return b;
    }

    /** Every {@code alen(x)} of {@code e} is a use of {@code x} and a read of its root (section 5: "the locals in alens"). */
    private void alens(Ir.Expr e, State st, StmtAddr a, Optional<Integer> line) {
        Exprs.forEachAlen(e, x -> {
            Binding b = use(x, st, a, line);
            if (b.isRef()) {
                read(b.path());
            }
        });
    }

    /**
     * Section 4, "Index expressions": a path may read the length of a parameter's own array only, {@code alen(x)} with {@code x} bound to
     * {@code Ref((P(k)))} with no step. The length of that object never changes and depends on nothing else, so the expression keeps its meaning.
     */
    private static boolean indexOk(Ir.Expr e, State st) {
        boolean[] ok = {true};
        Exprs.forEachAlen(e, x -> {
            Binding b = st.get(x);
            if (!(b.isRef() && b.path().root().parameter() && b.path().parts().isEmpty())) {
                ok[0] = false;
            }
        });
        return ok[0];
    }

    // ---- statements --------------------------------------------------------------------------------------------------------

    private State seq(List<Ir.Code> stmts, StmtAddr list, State st) {
        if (++depth > maxDepth) {
            throw new LimitException(method.id() + " nests statements more than " + maxDepth + " levels deep (an outline's body counted where it stands)");
        }
        try {
            State s = st;
            for (int i = 0; i < stmts.size(); i++) {
                s = stmt(stmts.get(i), list.at(i), s);
            }
            return s;
        } finally {
            depth--;
        }
    }

    private State stmt(Ir.Code s, StmtAddr a, State st) {
        if (st.bot()) {
            return st;
        }
        budget.take(method.id());
        checkPathLimit(st);
        Integer allocation = allocations.get(a);
        if (allocation != null) {
            if (s instanceof Ir.Assign x && x.value() instanceof Ir.New e) {
                allocTypes.put(allocation, new Ir.ClassType(e.className()));
            } else if (s instanceof Ir.Assign x) {
                allocTypes.put(allocation, types.get(x.local()));
            } else if (s instanceof Ir.AssignCall x) {
                allocTypes.put(allocation, callResult(x.call()));
            }
        }
        if (classFlowsOnly) {
            State out = classFlowStmt(s, st);
            if (out != null) {
                return out;
            }
        }
        return switch (s) {
            case Ir.Assign x -> assign(x, a, st);
            case Ir.Store x -> store(x, a, st);
            case Ir.CheckNonNull x -> {
                String local = Exprs.local(x.place());
                Binding b = use(local, st, a, x.line(), "NULL_ELEMENTS", true);
                yield b.isNull() ? State.BOT : b.isMaybe() ? st.refine(local, true) : st;
            }
            case Ir.CheckIndex x -> {
                alens(x.index(), st, a, x.line());
                Binding b = use(Exprs.local(x.array()), st, a, x.line());
                if (b.isRef()) {
                    read(b.path());
                }
                yield b.isNull() ? State.BOT : st;
            }
            case Ir.CheckNewSize x -> {
                alens(x.length(), st, a, x.line());
                yield st;
            }
            case Ir.CheckDivisor x -> {
                alens(x.divisor(), st, a, x.line());
                yield st;
            }
            case Ir.CallStmt x -> call(x.call(), a, st, x.line());
            case Ir.AssignCall x -> {
                State out = call(x.call(), a, st, x.line());
                Ir.Type result = callResult(x.call());
                flow(types.get(x.local()), result, x.line());
                if (isRef(x.local())) {
                    Ir.Lifted callee = callees.get(x.call().target());
                    out = allocate(x.local(), List.of(), x.line(), a, out, SlotFlags.nullable(callee == null ? null : callee.ret()));
                }
                yield killAfterAssign(out, x.local());
            }
            case Ir.Return x -> ret(x, a, st);
            case Ir.ReturnVoid x -> {
                constructorExit(st, x.line());
                yield State.BOT;
            }
            // A throw ends the run, and the model needs nothing of it but the class that the IR names: the lifter has shown that the class is modeled
            // (L35, V-THROW-1). The state after it is ⊥, and DA is not asked at a throw: only a return has to leave every field assigned.
            case Ir.Throw x -> State.BOT;
            case Ir.If x -> ifStmt(x, a, st);
            case Ir.Switch x -> {
                alens(x.selector(), st, a, x.line());
                State out = State.BOT;
                for (int k = 0; k < x.cases().size(); k++) {
                    out = out.join(seq(x.cases().get(k).body(), a.in(k), st));
                }
                yield out.join(seq(x.dflt(), a.in(x.cases().size()), st));
            }
            case Ir.Loop x -> loop(x, a, st);
            case Ir.Block x -> {
                brk.remove(x.id());
                State end = seq(x.body(), a.in(0), st);
                State out = end.join(brk.getOrDefault(x.id(), State.BOT));
                brk.remove(x.id());
                yield out;
            }
            case Ir.Break x -> {
                brk.merge(x.target(), st, State::join);
                yield State.BOT;
            }
            case Ir.Continue x -> {
                cont.merge(x.target(), st, State::join);
                yield State.BOT;
            }
            case Ir.Outlined x -> seq(outlines.get(x.outline()), StmtAddr.list(x.outline()), st);
        };
    }

    /** The data transfers of the finite diagnostic pass; null means use the shared control-flow/check transfer. */
    private State classFlowStmt(Ir.Code s, State st) {
        return switch (s) {
            case Ir.Assign x -> {
                Ir.Type place = types.get(x.local());
                Binding binding = NONNULL;
                switch (x.value()) {
                    case Ir.Const c -> binding = Binding.NULL;
                    case Ir.Load l -> {
                        switch (l.place()) {
                            case Ir.LocalPlace p -> {
                                if (!x.narrow()) flow(place, types.get(p.name()), x.line());
                                if (place.isReference()) {
                                    binding = st.get(p.name());
                                }
                            }
                            case Ir.FieldPlace f -> {
                                flow(place, classes.fieldType(f.className(), f.name()), x.line());
                                if (SlotFlags.nullable(fieldSlot(f))) binding = NONNULL.join(Binding.NULL);
                            }
                            case Ir.StaticPlace p -> { } // Constant types cannot contain classes.
                            case Ir.ElemPlace e -> { } // Arrays have equal types by V-ASG-1.
                        }
                    }
                    case Ir.New n -> flow(place, new Ir.ClassType(n.className()), x.line());
                    default -> { } // A reference allocation is non-null; a scalar changes no binding.
                }
                if (place.isReference() && x.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                    yield st.copy(x.local(), p.name());
                }
                yield place.isReference() ? st.with(x.local(), binding) : st;
            }
            case Ir.Store x -> {
                if (x.place() instanceof Ir.FieldPlace f && x.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                    flow(classes.fieldType(f.className(), f.name()), types.get(p.name()), x.line());
                }
                yield st; // Ownership moves and invalidation do not change diagnostic nullness.
            }
            case Ir.CallStmt x -> {
                classFlowCall(x.call(), x.line());
                yield st;
            }
            case Ir.AssignCall x -> {
                classFlowCall(x.call(), x.line());
                flow(types.get(x.local()), callResult(x.call()), x.line());
                Ir.Lifted callee = callees.get(x.call().target());
                Binding binding = SlotFlags.nullable(callee == null ? null : callee.ret()) ? NONNULL.join(Binding.NULL) : NONNULL;
                yield isRef(x.local()) ? st.with(x.local(), binding) : st;
            }
            case Ir.Return x -> {
                if (x.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                    flow(method.ret().type(), types.get(p.name()), x.line());
                }
                yield State.BOT;
            }
            case Ir.ReturnVoid x -> State.BOT;
            default -> null;
        };
    }

    private void classFlowCall(Ir.Call c, Optional<Integer> line) {
        List<Ir.Type> params = callParams(c);
        for (int k = 0; k < c.args().size(); k++) {
            if (c.args().get(k) instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                flow(params.get(k), types.get(p.name()), line);
            }
        }
    }

    private Ir.Type callResult(Ir.Call call) {
        Ir.Lifted callee = callees.get(call.target());
        if (callee != null) return callee.ret().type();
        var row = achates.ir.JdkModels.lookup(call.target());
        if (row == null) throw new IllegalStateException("a call without its method (V-CALL-2): " + call.target());
        return row.ret();
    }

    private List<Ir.Type> callParams(Ir.Call call) {
        Ir.Lifted callee = callees.get(call.target());
        if (callee != null) return callee.ordinaryParams().stream().map(Ir.Param::type).toList();
        var row = achates.ir.JdkModels.lookup(call.target());
        if (row == null) throw new IllegalStateException("a call without its method (V-CALL-2): " + call.target());
        if (!row.arraycopy()) return row.params();
        var src = (Ir.LocalPlace) ((Ir.Load) call.args().get(0)).place();
        Ir.Type type = types.get(src.name());
        return List.of(type, Ir.Type.I, type, Ir.Type.I, Ir.Type.I);
    }

    /** Section 5.1: arguments are judged before any write kills a binding, and effects use those same paths. */
    private State call(Ir.Call c, StmtAddr a, State st, Optional<Integer> line) {
        Ir.Lifted callee = callees.get(c.target());
        Summary summary = summaries.get(c.target());
        var row = callee == null ? achates.ir.JdkModels.lookup(c.target()) : null;
        if (row != null) summary = JdkSummaries.of(row);
        List<Ir.Type> params = callParams(c);
        if (summary == null) {
            throw new IllegalStateException("a call without its method and summary (V-CALL-2): " + c.target());
        }
        // TJ4(b) sees only Ref operands; effects and reports also see M (section 10, O17).
        Map<Integer, Path> definiteRefs = new TreeMap<>();
        Map<Integer, Path> refs = new TreeMap<>();
        for (int k = 0; k < c.args().size(); k++) {
            Ir.Expr e = c.args().get(k);
            Ir.Type param = params.get(k);
            if (!param.isReference()) {
                // Narrow arguments need no new check: L19 links them only when 3.2.3 establishes in_range.
                alens(e, st, a, line);
            } else if (e instanceof Ir.Const) {
                if (!SlotFlags.nullable(callee == null ? null : callee.ordinaryParams().get(k))) rep("NULL_ELEMENTS", line);
            } else if (e instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace x) {
                boolean nullable = SlotFlags.nullable(callee == null ? null : callee.ordinaryParams().get(k));
                Binding b = use(x.name(), st, a, line, "NULL_ELEMENTS", nullable);
                flow(param, types.get(x.name()), line);
                if (b.isNull()) {
                    if (!nullable) rep("NULL_ELEMENTS", line);
                } else if (b.isRef() || b.isMaybe()) {
                    refs.put(k, b.path());
                    if (b.isRef()) definiteRefs.put(k, b.path());
                }
            } else {
                throw new IllegalStateException("a reference argument that is not null or a local (V-HEAP-1): " + e);
            }
        }
        boolean chain = ctor && callee != null && isConstructor(callee) && FunctionNames.split(callee.id()).cls().equals(thisClass)
                && THIS.equals(refs.get(0));
        boolean leaves = false;
        for (var arg : refs.entrySet()) {
            if (ctor && arg.getValue().equals(THIS)) {
                if (!(chain && arg.getKey() == 0) && !st.da().containsAll(refFields)) {
                    rep("NULLABLE_FIELD", line); // rule 2: a callee's nonnull includes the fields
                }
                leaves |= valueCtor;
            }
        }
        if (chain && valueCtor && st.left()) {
            rep("NULLABLE_FIELD", line); // rule 5: this(...) would write a receiver that already left
        }
        for (var arg : refs.entrySet()) {
            if (arg.getValue().root().frozen()) {
                if (summary.writes(arg.getKey())) { rep("STATIC_ARRAY_WRITE", line); }
                if (summary.staticReads().stream().anyMatch(key -> key.type().isArray())) { rep("ALIAS_ARGS", line); }
            }
        }
        independence(params, summary, refs, row != null && row.arraycopy(), line);
        State out = st;
        for (Shape r : summary.reads()) {
            Path p = refs.get(r.param());
            if (p != null && formedAt(params, r.param(), p, r.steps())) {
                Shape effect = new CallAccess(p, r.steps()).shape();
                if (report && effect != null) {
                    reads.add(effect);
                }
            }
        }
        for (Shape w : summary.writes()) {
            Path p = refs.get(w.param());
            if (p != null && formedAt(params, w.param(), p, w.steps())) {
                CallAccess effect = new CallAccess(p, w.steps());
                out = write(out, effect, line);
            }
        }
        if (chain) {
            for (String field : refFields) {
                out = out.assigned(field);
            }
        }
        if (callBot(params, definiteRefs)) {
            return State.BOT; // TJ4 (b): an untyped Ref argument in scope; the statement was judged as its rows say
        }
        return leaves ? out.leaves() : out;
    }

    /** TJ3 (a): an effect p ++ w of a call is formed only when the argument is typed at its parameter and the effect's path is typed. */
    private boolean formedAt(List<Ir.Type> params, int k, Path p, List<Shape.Step> w) {
        return argTyped(params.get(k), p) && effectTyped(p, w);
    }

    /** TJ4 (b) at a call: a Ref argument that is not typed at its parameter, inside the reference-type scope. */
    private boolean callBot(List<Ir.Type> params, Map<Integer, Path> refs) {
        for (var arg : refs.entrySet()) {
            Ir.Type pk = params.get(arg.getKey());
            if (!argTyped(pk, arg.getValue()) && inScope(expand(pk), classesOf(arg.getValue()))) {
                return true;
            }
        }
        return false;
    }

    /** Both clauses of section 5.1, rule 3: writes vs another argument's reads/writes, and overlapping written trees. */
    private void independence(List<Ir.Type> params, Summary summary, Map<Integer, Path> refs, boolean arraycopy, Optional<Integer> line) {
        for (var first : refs.entrySet()) {
            int k = first.getKey();
            if (!classes.isTracked(params.get(k)) || !summary.writes(k)) {
                continue;
            }
            for (var second : refs.entrySet()) {
                int j = second.getKey();
                if (j == k || !classes.isTracked(params.get(j))) {
                    continue;
                }
                if (arraycopy && first.getValue().equals(second.getValue())) continue; // 5.2: one destination write-back, saved source value.
                if (summary.writes(j) && new CallAccess(first.getValue(), List.of()).overlaps(new CallAccess(second.getValue(), List.of()))) {
                    rep("ALIAS_ARGS", line); // 3b: two overlapping write-backs
                }
                for (Shape w : summary.writes()) {
                    if (w.param() != k) {
                        continue;
                    }
                    CallAccess written = new CallAccess(first.getValue(), w.steps());
                    for (Shape reached : summary.reads()) {
                        alias(written, reached, j, second.getValue(), line);
                    }
                    for (Shape reached : summary.writes()) {
                        alias(written, reached, j, second.getValue(), line);
                    }
                }
            }
        }
    }

    private void alias(CallAccess written, Shape reached, int param, Path argument, Optional<Integer> line) {
        if (reached.param() == param && written.overlaps(new CallAccess(argument, reached.steps()))) {
            rep("ALIAS_ARGS", line); // 3a: a written place is reached through another parameter
        }
    }

    /**
     * Section 4, "Definite assignment", the third rule: a {@code return} of a constructor while some field of an array or class type is not in
     * {@code DA} is {@code NULLABLE_FIELD}. The method returns the object that it built, and a field that holds no value is one that nothing may see.
     */
    private void constructorExit(State st, Optional<Integer> line) {
        if (ctor && !st.da().containsAll(refFields)) {
            rep("NULLABLE_FIELD", line);
        }
    }

    /**
     * A loop ({@code docs/ownership.md} section 5, "The iteration"): iterated from the state before it, {@code h₀}, retaining each earlier head
     * in the join until {@code hₙ₊₁ = hₙ}, with no
     * report; then the body is judged once more in {@code h}, and that pass alone reports and records. A pass sends what it sends and no earlier
     * pass does: the sends to a block or a loop outside this one are put back to what they were before the loop before every pass, this loop's own
     * head and exit removed (the structurer hoists a {@code return} out of a loop behind a {@code break}, and it is judged in the state that the
     * last pass sent). A loop inside a pass of another is iterated again, and reports only when the outer loop is in its judged pass.
     */
    private State loop(Ir.Loop x, StmtAddr a, State in) {
        boolean saved = report;
        Map<Integer, State> brk0 = new TreeMap<>(brk);
        Map<Integer, State> cont0 = new TreeMap<>(cont);
        State head = in;
        report = false;
        while (true) {
            restore(brk, brk0);
            restore(cont, cont0);
            brk.remove(x.id());
            cont.remove(x.id());
            State end = seq(x.body(), a.in(0), head);
            State back = end.join(cont.getOrDefault(x.id(), State.BOT));
            // KN4's null refinements (and a refused move) need not be monotone. Ascend even if a back edge disappears.
            State next = head.join(in).join(back);
            if (next.equals(head)) {
                break;
            }
            head = next;
        }
        report = saved;
        restore(brk, brk0);
        restore(cont, cont0);
        brk.remove(x.id());
        cont.remove(x.id());
        seq(x.body(), a.in(0), head);
        State out = brk.getOrDefault(x.id(), State.BOT);
        brk.remove(x.id());
        cont.remove(x.id());
        return out;
    }

    private static void restore(Map<Integer, State> target, Map<Integer, State> snapshot) {
        target.clear();
        target.putAll(snapshot);
    }

    private State ifStmt(Ir.If x, StmtAddr a, State st) {
        State thenState = st;
        State elseState = st;
        switch (x.cond()) {
            case Ir.Cmp c -> {
                alens(c.left(), st, a, x.line());
                alens(c.right(), st, a, x.line());
            }
            case Ir.NullCmp c -> {
                // The arm in which the argument is null keeps the state; the other is unreachable when the argument is null on every path.
                boolean definitelyNull = switch (c.arg()) {
                    case Ir.Const k -> true;
                    case Ir.Load l when l.place() instanceof Ir.LocalPlace p -> {
                        Binding binding = use(p.name(), st, a, x.line(), "NULL_ELEMENTS", true);
                        yield binding.isNull();
                    }
                    default -> throw new IllegalStateException("a nullcmp of an expression that is neither const null nor a local (V-NULL-1): " + c.arg());
                };
                if (c.arg() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && st.get(p.name()).isMaybe()) {
                    thenState = st.refine(p.name(), c.op() == Ir.NullOp.notnull);
                    elseState = st.refine(p.name(), c.op() == Ir.NullOp.isnull);
                }
                if (definitelyNull) {
                    if (c.op() == Ir.NullOp.isnull) {
                        elseState = State.BOT;
                    } else {
                        thenState = State.BOT;
                    }
                }
            }
        }
        State t = seq(x.then(), a.in(0), thenState);
        State e = seq(x.els(), a.in(1), elseState);
        return t.join(e);
    }

    private State ret(Ir.Return x, StmtAddr a, State st) {
        if (!returnsRef) {
            alens(x.value(), st, a, x.line());
            constructorExit(st, x.line());
            return State.BOT;
        }
        Ir.Type result = method.ret().type();
        switch (x.value()) {
            case Ir.Const k -> { if (!SlotFlags.nullable(method.ret())) rep("NULL_ELEMENTS", x.line()); }
            case Ir.Load l when l.place() instanceof Ir.LocalPlace p -> {
                boolean nullable = SlotFlags.nullable(method.ret());
                Binding b = use(p.name(), st, a, x.line(), "NULL_ELEMENTS", nullable);
                flow(result, types.get(p.name()), x.line());
                // A value class is a value: the result is a copy of the tree at its path, so only the types of the footprint are ALIAS_RETURN.
                if ((b.isRef() || b.isMaybe()) && (b.path().root().parameter() || b.path().root().frozen()) && classes.isTracked(result)) {
                    rep("ALIAS_RETURN", x.line());
                } else if (b.isNull() && !nullable) {
                    rep("NULL_ELEMENTS", x.line());
                }
            }
            default -> throw new IllegalStateException("a return of a reference that is neither const null nor a local (V-HEAP-1): " + x.value());
        }
        constructorExit(st, x.line());
        return State.BOT;
    }

    // ---- assignments -------------------------------------------------------------------------------------------------------

    private State assign(Ir.Assign s, StmtAddr a, State st) {
        String x = s.local();
        State out = st;
        switch (s.value()) {
            case Ir.Const c -> {
                if (isRef(x)) {
                    out = st.with(x, Binding.NULL);
                }
            }
            case Ir.Load l -> out = assignLoad(x, l, s.narrow(), s.line(), a, st);
            case Ir.NewArray n -> out = allocate(x, List.of(n.length()), s.line(), a, st);
            case Ir.MultiNewArray n -> out = allocate(x, n.lengths(), s.line(), a, st);
            case Ir.Unop e -> alens(e, st, a, s.line());
            case Ir.Binop e -> alens(e, st, a, s.line());
            case Ir.Conv e -> alens(e, st, a, s.line());
            case Ir.Alen e -> alens(e, st, a, s.line());
            case Ir.Test e -> alens(e, st, a, s.line());
            case Ir.New e -> {
                // The class type of the new object flows into the target (section 3, "Class flow"); the object is a default object that its
                // constructor builds (section 2): a root A(s) of its own.
                flow(types.get(x), new Ir.ClassType(e.className()), s.line());
                out = allocate(x, List.of(), s.line(), a, st);
            }
        }
        return killAfterAssign(out, x);
    }

    /** {@code assign x (load …)}: the copy of a reference, the read of an element, the read of a row. */
    private State assignLoad(String x, Ir.Load l, boolean narrow, Optional<Integer> line, StmtAddr a, State st) {
        switch (l.place()) {
            case Ir.LocalPlace y -> {
                // A copy of a reference is no use: x gets the binding of y, usable or not.
                if (!isRef(x)) {
                    return st;
                }
                if (!narrow) flow(types.get(x), types.get(y.name()), line);
                return st.copy(x, y.name());
            }
            case Ir.ElemPlace e -> {
                String array = Exprs.local(e.array());
                Ir.Expr index = e.index();
                alens(index, st, a, line);
                Binding ba = use(array, st, a, line);
                if (!(((Ir.ArrayType) types.get(array)).element() instanceof Ir.ArrayType)) {
                    if (ba.isRef()) {
                        read(ba.path().plus(PathStep.index(index)));
                    }
                    return st;
                }
                // A row: x is the binding of the array with the index added to every path, not nullable.
                Binding nb;
                if (ba.isRef()) {
                    read(ba.path().plus(PathStep.index(index)));
                    nb = Binding.ref(ba.path().plus(PathStep.index(index)));
                } else {
                    Set<Path> ps = new LinkedHashSet<>();
                    ba.paths().forEach(p -> ps.add(p.plus(PathStep.index(index))));
                    // A binding with no path that is not Null has no use of its own here (V-NN-1 puts a check.nonnull before the read, and a Null
                    // array ends the path there); if there is none, the row has no object to name and is stale, so that a use of it is reported.
                    nb = new Binding(false, ps, ba.stale() || ps.isEmpty());
                }
                if (!indexOk(index, st)) {
                    nb = nb.makeStale();
                }
                return st.read(x, nb);
            }
            case Ir.StaticPlace s -> {
                return s.key().type().isArray() ? st.with(x, Binding.ref(new Path(Root.frozen(s.key()), List.of()))) : st;
            }
            case Ir.FieldPlace f -> {
                return loadField(x, f, line, a, st);
            }
        }
    }

    /**
     * {@code assign x (load field(b, C, f))} (section 5, the two rows for a field). The base {@code b} is a use, and the read is {@code read(p ++ [.f])}
     * for the path {@code p} of {@code b}. A scalar field gives no binding. A field of an array or class type gives {@code x} the binding of {@code b}
     * with the step {@code .f} added to every path (a {@code Ref(p ++ [.f])} when {@code b} is {@code Ref(p)}), not nullable, stale as {@code b} is.
     * In a constructor the field of the receiver that is read while it is not in {@code DA} is unset: {@code NULLABLE_FIELD} (rule 1 of "Definite
     * assignment").
     */
    private PathStep fieldStep(Ir.FieldPlace field) {
        return PathStep.field(field.name());
    }

    private State loadField(String x, Ir.FieldPlace f, Optional<Integer> line, StmtAddr a, State st) {
        String base = Exprs.local(f.base());
        Binding bb = use(base, st, a, line);
        PathStep step = fieldStep(f);
        if (bb.isRef() && !placeTyped(bb.path(), f.className())) {
            return untypedRead(x, f, bb, line, st);
        }
        if (bb.isRef()) {
            read(bb.path().plus(step));
        }
        Ir.Type ft = classes.fieldType(f.className(), f.name());
        if (!ft.isReference()) {
            return st;
        }
        boolean nullable = SlotFlags.nullable(fieldSlot(f));
        if (!nullable && ctor && bb.isRef() && bb.path().equals(THIS) && !st.da().contains(f.name())) {
            rep("NULLABLE_FIELD", line);
        }
        flow(types.get(x), ft, line);
        Set<Path> ps = new LinkedHashSet<>();
        bb.paths().forEach(p -> ps.add(p.plus(step)));
        boolean leftOut = ps.removeIf(p -> !placeTyped(new Path(p.root(), p.parts().subList(0, p.parts().size() - 1)), f.className()));
        // As for a row: a binding with no path that is not Null has no object to name, so the field is stale and a use of it is reported.
        return st.read(x, new Binding(nullable, ps, bb.stale() || ps.isEmpty() || leftOut));
    }

    /** TJ1 at a usable base that is not typed at its place: the row's reports, no path and no read; (b) in scope: BOT; (a) outside it. */
    private State untypedRead(String x, Ir.FieldPlace f, Binding bb, Optional<Integer> line, State st) {
        boolean scoped = inScope(expand(new Ir.ClassType(f.className())), classesOf(bb.path()));
        Ir.Type ft = classes.fieldType(f.className(), f.name());
        if (!ft.isReference()) {
            return scoped ? State.BOT : st;
        }
        if (!SlotFlags.nullable(fieldSlot(f)) && ctor && bb.path().equals(THIS) && !st.da().contains(f.name())) {
            rep("NULLABLE_FIELD", line); // rule 1, as the row says
        }
        flow(types.get(x), ft, line);
        return scoped ? State.BOT : st.with(x, new Binding(SlotFlags.nullable(fieldSlot(f)), Set.of(), true));
    }

    private State allocate(String x, List<Ir.Expr> counts, Optional<Integer> line, StmtAddr a, State st) {
        return allocate(x, counts, line, a, st, false);
    }

    private State allocate(String x, List<Ir.Expr> counts, Optional<Integer> line, StmtAddr a, State st, boolean nullable) {
        counts.forEach(c -> alens(c, st, a, line));
        Integer n = allocations.get(a);
        if (n == null) {
            throw new IllegalStateException("an allocation with no number at " + a);
        }
        Root root = Root.alloc(n);
        if (report) {
            facts(a).allocates = root;
        }
        Binding binding = Binding.ref(new Path(root, List.of()));
        return st.invalidate(p -> p.root().equals(root)).read(x, nullable ? binding.join(Binding.NULL) : binding);
    }

    /**
     * After every {@code assign z …}, once its own effect is applied: every binding that has a path with an index expression that mentions {@code z}
     * is stale (section 4, event 1), the new binding of {@code z} itself included.
     */
    private static State killAfterAssign(State st, String z) {
        return st.invalidate(p -> stepsMention(Binding.ref(p), z));
    }

    private static boolean stepsMention(Binding b, String z) {
        for (Path p : b.paths()) {
            for (PathStep step : p.parts()) {
                // a field step has no expression, so no assignment to a local ends it (section 4, "Index expressions")
                if (step instanceof PathStep.Index i && Exprs.mentions(i.expr(), z)) {
                    return true;
                }
            }
        }
        return false;
    }

    // ---- stores, the move and the copy -------------------------------------------------------------------------------------

    private State store(Ir.Store s, StmtAddr a, State st) {
        return switch (s.place()) {
            case Ir.ElemPlace place -> storeElem(s, place, a, st);
            case Ir.FieldPlace place -> storeField(s, place, a, st);
            case Ir.StaticPlace place -> throw new IllegalStateException("a store to a static (V-STATIC-1): " + place);
            case Ir.LocalPlace place -> throw new IllegalStateException("a store to a local (V-HEAP-1, V-STORE-1): " + place);
        };
    }

    private State storeElem(Ir.Store s, Ir.ElemPlace place, StmtAddr a, State st) {
        String array = Exprs.local(place.array());
        Ir.Expr index = place.index();
        Optional<Integer> line = s.line();
        alens(index, st, a, line);
        Binding base = use(array, st, a, line);
        boolean reference = ((Ir.ArrayType) types.get(array)).element().isReference();
        Binding value = reference ? storeValue(s.value(), st, a, line, false, "NULL_ELEMENTS") : null;
        if (!reference) alens(s.value(), st, a, line);
        Path slot = base.isRef() ? base.path().plus(PathStep.index(index)) : null;
        State out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);
        if (!reference || value.isNull() || !value.isRef()) return out;
        Path p = value.path();
        if (!p.root().allocation() || !p.parts().isEmpty()) {
            rep("ALIAS_STORE", line);
            return out;
        }
        movedValue = p;
        return slot == null ? out : move(slot, p.root(), a, out, indexOk(index, st));
    }

    /** Operands are classified before write(q), even for a refused value (ownership 4, R3-N4). */
    private Binding storeValue(Ir.Expr value, State st, StmtAddr a, Optional<Integer> line, boolean nullable, String code) {
        if (value instanceof Ir.Const) {
            if (!nullable) rep(code, line);
            return Binding.NULL;
        }
        if (value instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
            Binding binding = use(p.name(), st, a, line, code, nullable);
            if (binding.isNull() && !nullable) rep(code, line);
            return binding;
        }
        throw new IllegalStateException("a reference store value that is neither null nor a local (V-HEAP-1): " + value);
    }

    private Ir.FieldRecord fieldSlot(Ir.FieldPlace place) {
        return classes.record(place.className()).flatMap(c -> c.field(place.name())).orElseThrow();
    }

    private State storeField(Ir.Store s, Ir.FieldPlace place, StmtAddr a, State st) {
        Optional<Integer> line = s.line();
        Binding base = use(Exprs.local(place.base()), st, a, line);
        Ir.Type type = classes.fieldType(place.className(), place.name());
        PathStep step = fieldStep(place);
        boolean nullable = SlotFlags.nullable(fieldSlot(place));
        if (base.isRef() && classes.kind(place.className()) == TypeClasses.Kind.VALUE) {
            boolean receiver = valueCtor && place.className().equals(thisClass) && base.path().equals(THIS);
            if (!receiver || st.left()) rep("NULLABLE_FIELD", line);
        }
        if (base.isRef() && !placeTyped(base.path(), place.className())) {
            return untypedStore(s, place, base, type, a, st, line);
        }
        Binding value = type.isReference() ? storeValue(s.value(), st, a, line, nullable, "NULLABLE_FIELD") : null;
        if (type.isReference() && s.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
            flow(type, types.get(p.name()), line);
        }
        if (!type.isReference()) alens(s.value(), st, a, line);
        Path slot = base.isRef() ? base.path().plus(step) : null;
        State out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);
        if (!type.isReference() || value.isNull() || !(value.isRef() || value.isMaybe() && nullable) || slot == null) return out;
        Path p = value.path();
        movedValue = p;
        if (classes.isValueClass(type)) {
            if (report) facts(a).copies = true;
            if (valueCtor && p.equals(THIS)) {
                if (!st.da().containsAll(refFields)) rep("NULLABLE_FIELD", line);
                out = out.leaves();
            }
        } else if (p.root().allocation() && p.parts().isEmpty()) {
            if (slot != null) {
                if (report) facts(a).moves = p.root();
                if (value.isMaybe()) {
                    String local = ((Ir.LocalPlace) ((Ir.Load) s.value()).place()).name();
                    out = out.maybeMove(local, p.root(), slot);
                } else out = move(slot, p.root(), a, out, true);
            }
        } else rep("ALIAS_STORE", line);
        return ctor && !nullable && base.isRef() && base.path().equals(THIS) && value.isRef()
                ? out.assigned(place.name()) : out;
    }

    /** TJ1 leaves out the slot, while retaining all row reports and move/copy facts, including KN4's nullable cases. */
    private State untypedStore(Ir.Store s, Ir.FieldPlace place, Binding base, Ir.Type type, StmtAddr a, State st, Optional<Integer> line) {
        boolean scoped = inScope(expand(new Ir.ClassType(place.className())), classesOf(base.path()));
        boolean nullable = SlotFlags.nullable(fieldSlot(place));
        State out = st;
        if (!type.isReference()) {
            alens(s.value(), st, a, line);
        } else {
            Binding value = storeValue(s.value(), st, a, line, nullable, "NULLABLE_FIELD");
            if (s.value() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p) {
                flow(type, types.get(p.name()), line);
            }
            if (value.isRef() || value.isMaybe() && nullable) {
                Path p = value.path();
                if (classes.isValueClass(type)) {
                    if (report) facts(a).copies = true;
                    if (valueCtor && p.equals(THIS)) {
                        if (!st.da().containsAll(refFields)) rep("NULLABLE_FIELD", line);
                        out = out.leaves();
                    }
                } else if (p.root().allocation() && p.parts().isEmpty()) {
                    if (report) facts(a).moves = p.root();
                    out = out.transform(b -> b.paths().stream().anyMatch(q -> q.root().equals(p.root())) ? leaveOut(b, p.root()) : b,
                            q -> q.root().equals(p.root()) ? null : q);
                } else rep("ALIAS_STORE", line);
                if (ctor && !nullable && base.path().equals(THIS) && value.isRef()) out = out.assigned(place.name());
            }
        }
        return scoped ? State.BOT : out;
    }

    /** After the universal write, a definite move rewrites paths and slot holds together. */
    private State move(Path slot, Root moved, StmtAddr a, State st, boolean indexOk) {
        return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);
    }

    /** Keep the move's mutation sites intact; TJ2 surrounds this transfer. */
    private State rewriteMove(Path slot, Root moved, StmtAddr a, State st, boolean indexOk) {
        if (report) facts(a).moves = moved;
        return st.transform(b -> {
            Set<Path> paths = new LinkedHashSet<>();
            boolean rewritten = false;
            for (Path p : b.paths()) {
                boolean rewrite = p.root().equals(moved);
                rewritten |= rewrite;
                paths.add(rewrite ? slot.append(p.parts()) : p);
            }
            return new Binding(b.nullable(), paths, b.stale() || rewritten && !indexOk);
        }, p -> p.root().equals(moved) ? (indexOk ? slot.append(p.parts()) : null) : p);
    }

    /** TJ2 filters rewritten group bindings and held slots; the universal write has already happened. */
    private State tj2(State rewritten, State before, Path q, Root moved) {
        Path mv = movedValue == null || !movedValue.root().equals(moved) ? new Path(moved, List.of()) : movedValue;
        movedValue = null;
        if (!moveTyped(mv, q)) {
            if (inScope(classesOf(q), classesOf(mv))) return State.BOT;
            return before.transform(b -> b.paths().stream().anyMatch(p -> p.root().equals(moved)) ? leaveOut(b, moved) : b,
                    p -> p.root().equals(moved) ? null : p);
        }
        Set<Ir.Type> qc = classesOf(q);
        java.util.function.Predicate<Path> omitted = p -> p.root().equals(q.root()) && p.parts().size() >= q.parts().size()
                && p.parts().subList(0, q.parts().size()).equals(q.parts())
                && !typedSteps(qc, p.parts().subList(q.parts().size(), p.parts().size()));
        return rewritten.transform(b -> {
            Set<Path> paths = new LinkedHashSet<>(b.paths());
            return paths.removeIf(omitted) ? new Binding(b.nullable(), paths, true) : b;
        }, p -> omitted.test(p) ? null : p);
    }

    // ---- TJ0: the classes of a path (null: a root with no type, every class) ------------------------------------------------
    Set<Ir.Type> classesOf(Path p) {
        Set<Ir.Type> cls = rootClasses(p.root());
        for (PathStep s : p.parts()) {
            if (cls == null) {
                return null;
            }
            cls = stepClasses(cls, s);
        }
        return cls;
    }

    private Set<Ir.Type> rootClasses(Root r) {
        Ir.Type t;
        if (r.frozen()) {
            t = r.constant().get().type();
        } else if (r.parameter()) {
            t = r.index() < method.params().size() ? method.params().get(r.index()).type() : null;
        } else {
            t = allocTypes.get(r.index());
        }
        return t == null ? null : expand(t);
    }

    private Set<Ir.Type> expand(Ir.Type t) {
        Set<Ir.Type> out = new LinkedHashSet<>();
        if (t instanceof Ir.ClassType c && classes.trees.isNode(c.name())) {
            for (String v : classes.trees.variants(c.name())) {
                out.add(new Ir.ClassType(v));
            }
        } else {
            out.add(t);
        }
        return out;
    }

    private Set<Ir.Type> stepClasses(Set<Ir.Type> cls, PathStep s) {
        Set<Ir.Type> out = new LinkedHashSet<>();
        for (Ir.Type t : cls) {
            if (!refType(t)) continue; // TJ0: an open class contributes no step's classes.
            switch (s) {
                case PathStep.Field f -> {
                    if (t instanceof Ir.ClassType c) {
                        var rec = classes.record(c.name());
                        if (rec.isPresent()) {
                            var fr = rec.get().field(f.name());
                            if (fr.isPresent()) {
                                Ir.Type ft = Ir.Type.of(fr.get().type()).orElse(null);
                                if (ft != null) {
                                    out.addAll(expand(ft));
                                }
                            }
                        }
                    }
                }
                case PathStep.Index i -> {
                    if (t instanceof Ir.ArrayType ar) {
                        out.addAll(expand(ar.element()));
                    }
                }
            }
        }
        return out;
    }

    /** TJ0: each step a step of a class of the path before it that is a reference type (from the classes {@code start}). */
    boolean typedSteps(Set<Ir.Type> start, List<PathStep> steps) {
        Set<Ir.Type> cls = start;
        for (PathStep s : steps) {
            if (cls == null) {
                return true;
            }
            cls = stepClasses(cls, s);
            if (cls.isEmpty()) return false;
        }
        return true;
    }

    /** A reference type of section 3: a primitive array type, a value class or an owned class (a node is expanded to its variants first). */
    boolean refType(Ir.Type t) {
        return switch (t) {
            case Ir.Prim p -> false;
            case Ir.ArrayType ar -> classes.supported(ar, false);
            case Ir.ClassType c -> !classes.trees.isNode(c.name()) && classes.kind(c.name()) != TypeClasses.Kind.OPEN;
        };
    }

    /** TJ4 (b)'s scope: the classes of the place and of the path are reference types (null, a root with no type: never in scope). */
    private boolean inScope(Set<Ir.Type> place, Set<Ir.Type> path) {
        if (place == null || path == null || place.isEmpty() || path.isEmpty()) {
            return false;
        }
        return place.stream().allMatch(this::refType) && path.stream().allMatch(this::refType);
    }

    /** (a): the paths rooted at the moved root are left out of a binding, which is then stale. */
    private static Binding leaveOut(Binding b, Root moved) {
        Set<Path> ps = new LinkedHashSet<>();
        for (Path p : b.paths()) {
            if (!p.root().equals(moved)) {
                ps.add(p);
            }
        }
        return new Binding(b.nullable(), ps, true);
    }

    /** (a) at a typed argument: the effect p ++ w is formed only when it is typed. */
    private boolean effectTyped(Path p, List<Shape.Step> w) {
        Set<Ir.Type> c = classesOf(p);
        if (c == null) {
            return true;
        }
        List<PathStep> steps = new java.util.ArrayList<>();
        for (Shape.Step s : w) {
            steps.add(s instanceof Shape.Field f ? PathStep.field(f.name()) : PathStep.index(new Ir.Const(Ir.Type.I, "0")));
        }
        return typedSteps(c, steps);
    }

    /** TJ1: a field place of class {@code cls} at the path {@code p}. */
    private boolean placeTyped(Path p, String cls) {
        Set<Ir.Type> c = classesOf(p);
        return c == null || c.contains(new Ir.ClassType(cls));
    }

    /** TJ2: a class of the moved value's path is a class of the slot. */
    private boolean moveTyped(Path moved, Path slot) {
        Set<Ir.Type> m = classesOf(moved);
        Set<Ir.Type> q = classesOf(slot);
        if (m == null || q == null) {
            return true;
        }
        for (Ir.Type t : m) {
            if (q.contains(t)) {
                return true;
            }
        }
        return false;
    }

    /** TJ3: a class of the parameter is a class of the argument's path (an array argument always is). */
    private boolean argTyped(Ir.Type param, Path p) {
        if (!(param instanceof Ir.ClassType)) {
            return true;
        }
        Set<Ir.Type> c = classesOf(p);
        if (c == null) {
            return true;
        }
        for (Ir.Type t : expand(param)) {
            if (c.contains(t)) {
                return true;
            }
        }
        return false;
    }

    // ---- TB: the levels and L ------------------------------------------------------------------------------------------------
    int levels(Ir.Type t) {
        return levels(t, new java.util.HashSet<>());
    }

    private int levels(Ir.Type t, Set<String> chain) {
        switch (t) {
            case Ir.Prim p -> {
                return 0;
            }
            case Ir.ArrayType ar -> {
                return 1 + levels(ar.element(), chain);
            }
            case Ir.ClassType c -> {
                if (classes.trees.isNode(c.name())) { // a node, whether or not it is a type, has the most of its variants' levels
                    int m = 0;
                    for (String v : classes.trees.variants(c.name())) {
                        m = Math.max(m, levels(new Ir.ClassType(v), chain));
                    }
                    return m;
                }
                if (classes.kind(c.name()) == TypeClasses.Kind.OPEN) {
                    return 0; // neither a type of section 3 nor a node
                }
                if (!chain.add(c.name())) {
                    return 0; // a class met again on its own chain adds none
                }
                try {
                    var rec = classes.record(c.name());
                    if (rec.isEmpty() || rec.get().fields().isEmpty()) {
                        return 0;
                    }
                    int m = 0;
                    for (var f : rec.get().fields()) {
                        Ir.Type ft = Ir.Type.of(f.type()).orElse(null);
                        m = Math.max(m, ft == null ? 0 : levels(ft, chain));
                    }
                    return 1 + m;
                } finally {
                    chain.remove(c.name());
                }
            }
        }
    }

    private int computeL() {
        int l = 0;
        for (Ir.Param p : method.params()) {
            l = Math.max(l, levels(p.type()));
        }
        for (Ir.Local x : method.locals()) {
            l = Math.max(l, levels(x.type()));
        }
        int[] m = {l};
        walkL(method.code(), m);
        method.outlines().forEach(o -> walkL(o.body(), m));
        return m[0];
    }

    private void walkL(List<Ir.Code> list, int[] maximum) {
        var pending = new java.util.ArrayDeque<Ir.Code>(list);
        while (!pending.isEmpty()) {
            switch (pending.removeFirst()) {
                case Ir.Assign x -> {
                    if (x.value() instanceof Ir.New n) {
                        maximum[0] = Math.max(maximum[0], levels(new Ir.ClassType(n.className())));
                    }
                }
                case Ir.AssignCall x -> maximum[0] = Math.max(maximum[0], levels(callResult(x.call())));
                case Ir.If x -> { pending.addAll(x.then()); pending.addAll(x.els()); }
                case Ir.Switch x -> {
                    x.cases().forEach(k -> pending.addAll(k.body()));
                    pending.addAll(x.dflt());
                }
                case Ir.Loop x -> pending.addAll(x.body());
                case Ir.Block x -> pending.addAll(x.body());
                default -> { } // An outline is read separately, never followed here.
            }
        }
    }

    /** TB, at the dispatcher: no path of the state and no shape of the method's own summary as its round began has more than L steps. */
    private void checkPathLimit(State st) {
        for (Path p : st.paths()) {
            if (p.parts().size() > maxPathSteps) {
                throw new LimitException(method.id() + ": the " + (p.parts().stream().allMatch(x -> x instanceof PathStep.Index) ? "array path " : "path ") + p
                        + " has " + p.parts().size() + " steps, more than L = " + maxPathSteps + " (the limit on paths)");
            }
        }
        if (ownSummary != null) {
            for (var set : List.of(ownSummary.reads(), ownSummary.writes())) {
                for (Shape sh : set) {
                    if (sh.steps().size() > maxPathSteps) {
                        throw new LimitException(method.id() + ": the shape " + sh + " has " + sh.steps().size() + " steps, more than L = " + maxPathSteps + " (the limit on paths)");
                    }
                }
            }
        }
    }

    int maxPathSteps() {
        return maxPathSteps;
    }

    /**
     * Section 4, "Covering": {@code p} is covered by the slot {@code q} when it has the same root, at least as many steps, and each of the first
     * {@code |q|} of them may equal the same step of {@code q}: the store may have replaced the object that {@code p} denotes.
     */
    static boolean covered(Path q, Path p) {
        if (!q.root().equals(p.root()) || p.parts().size() < q.parts().size()) {
            return false;
        }
        for (int i = 0; i < q.parts().size(); i++) {
            if (!mayEqual(q.parts().get(i), p.parts().get(i))) {
                return false;
            }
        }
        return true;
    }

    /**
     * Two steps may be equal when they are two index steps, unless both are constants of type {@code I} with different values, or two field steps of
     * the same name. An index step and a field step never are: the nodes that two paths with equal prefixes reach have one type.
     */
    static boolean mayEqual(PathStep s1, PathStep s2) {
        if (s1 instanceof PathStep.Index i1 && s2 instanceof PathStep.Index i2) {
            if (i1.expr() instanceof Ir.Const c1 && i2.expr() instanceof Ir.Const c2 && c1.type() == Ir.Type.I && c2.type() == Ir.Type.I) {
                return c1.value().equals(c2.value());
            }
            return true;
        }
        return s1 instanceof PathStep.Field f1 && s2 instanceof PathStep.Field f2 && f1.name().equals(f2.name());
    }
}
