package achates.structure;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Two interpreters, written from {@code docs/ir-spec.md} section 4 (the structured statements) and 13.1 (the block form), that
 * record what runs. A <em>trace</em> has one event for each {@code assign} (the local and the value), each {@code check.divisor}
 * (the divisor), each call and each {@code return}, in the order they run; two forms of one method are the same program when
 * their traces and outcomes are equal. The structurer moves no statement (13.8), so this is exactly what it must preserve, and
 * it is stronger than agreeing on the returned value: a statement run twice, early, late or not at all shows.
 *
 * <p>A run stops after {@code maxEvents} events (the outcome is then {@link Outcome#CAP}) or {@code maxSteps} steps, a step being
 * a statement, a block or a loop iteration (the outcome is then {@link Outcome#SPIN}: a loop that runs no event for a long time).
 */
final class Interp {
    /** How a run ended. */
    record Outcome(String kind, Object value) {
        static final Outcome CAP = new Outcome("cap", null);
        static final Outcome SPIN = new Outcome("spin", null);

        /**
         * A returned value as the comparison reads it: a {@code byte}, a {@code short} and a {@code char} are the {@code int} they widen
         * to (the IR has no such value in a body, and the JVM's reflection boxes them as their own types), and an array is its text, so that
         * two outcomes are equal when the arrays have equal contents.
         */
        static Outcome returns(Object v) {
            Object normal = v instanceof Byte b ? (Object) (int) b
                    : v instanceof Short sh ? (Object) (int) sh
                    : v instanceof Character c ? (Object) (int) c
                    : v != null && v.getClass().isArray() ? (Object) Eval.show(v)
                    : v;
            return new Outcome("returns", normal);
        }

        static Outcome throwsClass(String c) {
            return new Outcome("throws", c);
        }

        @Override
        public String toString() {
            return value == null ? kind : kind + " " + value + (value instanceof Number ? " (" + value.getClass().getSimpleName() + ")" : "");
        }
    }

    record Run(List<String> trace, Outcome outcome) {}

    private static final class Stop extends RuntimeException {
        private static final long serialVersionUID = 1L;
        final transient Outcome outcome;

        Stop(Outcome outcome) {
            super(outcome.kind(), null, false, false);
            this.outcome = outcome;
        }
    }

    /** What a statement or an array completed with (4): normal is {@code null}. */
    private sealed interface Completion permits Break, Continue, Return, Throws {}

    private record Break(int target) implements Completion {}

    private record Continue(int target) implements Completion {}

    private record Return(Object value) implements Completion {}

    private record Throws(String cls) implements Completion {}

    private final long maxEvents;
    private final long maxSteps;
    private final Map<String, Ir.Lifted> callees;
    private final Map<String, BlockForm.Lifted> forms;
    private final List<String> trace = new ArrayList<>();
    private long steps;
    private int depth;

    private Interp(long maxEvents, long maxSteps, Map<String, Ir.Lifted> callees) {
        this(maxEvents, maxSteps, callees, Map.of());
    }

    private Interp(long maxEvents, long maxSteps, Map<String, Ir.Lifted> callees, Map<String, BlockForm.Lifted> forms) {
        this.maxEvents = maxEvents;
        this.maxSteps = maxSteps;
        this.callees = callees;
        this.forms = forms;
    }

    /** A call node's value in the caller: a {@code boolean} result is 0 or 1 (section 3.3). */
    private static Object asInt(Object v) {
        return v instanceof Boolean b ? (Object) (b ? 1 : 0) : v;
    }

    /** A call's in-range {@code I} argument as the callee's descriptor value (3.2.3, 3.3). */
    private static Object asParameter(Ir.Type type, Object value) {
        if (type == Ir.Type.Z && value instanceof Integer n) {
            if (n != 0 && n != 1) {
                throw new IllegalStateException("a call argument outside the range of Z: " + n);
            }
            return n == 1;
        }
        // Entry booleans are already Boolean; B, S and C use widened Integers in Eval.
        return value;
    }

    private void event(String e) {
        if (trace.size() >= maxEvents) {
            throw new Stop(Outcome.CAP);
        }
        trace.add(e);
    }

    private void step() {
        if (++steps > maxSteps) {
            throw new Stop(Outcome.SPIN);
        }
    }

    // ---- the structured form (section 4)

    static Run run(Ir.Lifted m, long maxEvents, long maxSteps, Object... args) {
        return run(m, Map.of(), maxEvents, maxSteps, args);
    }

    /** {@code callees} are the lifted methods of the document, by id, for the calls (4: a callee runs in a state of its own). */
    static Run run(Ir.Lifted m, Map<String, Ir.Lifted> callees, long maxEvents, long maxSteps, Object... args) {
        Interp in = new Interp(maxEvents, maxSteps, callees);
        return largeStack(() -> {
            try {
                return new Run(in.trace, in.call(m, args));
            } catch (Stop s) {
                return new Run(in.trace, s.outcome);
            }
        });
    }

    /** A nest of thousands of levels is run recursively: on a thread with a stack for it, as the validator does. */
    private static <T> T largeStack(java.util.function.Supplier<T> task) {
        java.util.concurrent.atomic.AtomicReference<T> result = new java.util.concurrent.atomic.AtomicReference<>();
        java.util.concurrent.atomic.AtomicReference<Throwable> failure = new java.util.concurrent.atomic.AtomicReference<>();
        Thread t = new Thread(null, () -> {
            try {
                result.set(task.get());
            } catch (Throwable e) {
                failure.set(e);
            }
        }, "interp", 256L << 20);
        t.start();
        try {
            t.join();
        } catch (InterruptedException e) {
            throw new IllegalStateException(e);
        }
        if (failure.get() instanceof RuntimeException e) {
            throw e;
        } else if (failure.get() instanceof Error e) {
            throw e;
        }
        return result.get();
    }

    private Outcome call(Ir.Lifted m, Object[] args) {
        if (++depth > 200) {
            throw new Stop(Outcome.SPIN); // a deep recursion: the model has no stack overflow (A8)
        }
        try {
            Map<String, Object> state = new HashMap<>();
            for (int i = 0; i < m.params().size(); i++) {
                state.put(m.params().get(i).name(), asParameter(m.params().get(i).type(), args[i]));
            }
            Map<Integer, List<Ir.Code>> outlines = new HashMap<>();
            m.outlines().forEach(o -> outlines.put(o.id(), o.body()));
            Completion c = array(m.code(), state, outlines);
            return switch (c) {
                case Return r -> Outcome.returns(r.value());
                case Throws t -> Outcome.throwsClass(t.cls());
                case null -> throw new IllegalStateException(m.id() + ": the body completed normally (V-BODY-1)");
                default -> throw new IllegalStateException(m.id() + ": the body completed with " + c);
            };
        } finally {
            depth--;
        }
    }

    private Completion array(List<Ir.Code> statements, Map<String, Object> state, Map<Integer, List<Ir.Code>> outlines) {
        for (Ir.Code s : statements) {
            Completion c = statement(s, state, outlines);
            if (c != null) {
                return c;
            }
        }
        return null;
    }

    private Completion statement(Ir.Code s, Map<String, Object> state, Map<Integer, List<Ir.Code>> outlines) {
        step();
        switch (s) {
            case Ir.Assign a -> {
                Object v = Eval.eval(a.value(), state);
                state.put(a.local(), v);
                event(a.local() + "=" + Eval.show(v));
                return null;
            }
            case Ir.CheckDivisor d -> {
                Object v = Eval.eval(d.divisor(), state);
                event("div " + v);
                return Eval.zero(v) ? new Throws("java.lang.ArithmeticException") : null;
            }
            case Ir.Return r -> {
                Object v = Eval.eval(r.value(), state);
                event("return " + Eval.show(v));
                return new Return(v);
            }
            case Ir.ReturnVoid r -> {
                event("return");
                return new Return(null);
            }
            case Ir.Store st -> {
                event("store " + Eval.show(Eval.eval(new Ir.Load(((Ir.ElemPlace) st.place()).array()), state)) + " " + Eval.eval(((Ir.ElemPlace) st.place()).index(), state) + " " + Eval.show(Eval.eval(st.value(), state)));
                Eval.check(st, state);
                return null;
            }
            case Ir.CheckNonNull k -> {
                event("nonnull");
                String thrown = Eval.check(k, state);
                return thrown == null ? null : new Throws(thrown);
            }
            case Ir.CheckIndex k -> {
                event("index " + Eval.eval(k.index(), state));
                String thrown = Eval.check(k, state);
                return thrown == null ? null : new Throws(thrown);
            }
            case Ir.CheckNewSize k -> {
                event("newsize " + Eval.eval(k.length(), state));
                String thrown = Eval.check(k, state);
                return thrown == null ? null : new Throws(thrown);
            }
            case Ir.CallStmt c -> {
                Outcome o = invoke(c.call(), state);
                return o.kind().equals("throws") ? new Throws((String) o.value()) : null;
            }
            case Ir.AssignCall a -> {
                Outcome o = invoke(a.call(), state);
                if (o.kind().equals("throws")) {
                    return new Throws((String) o.value());
                }
                state.put(a.local(), asInt(o.value()));
                event(a.local() + "=" + asInt(o.value()));
                return null;
            }
            case Ir.If i -> {
                return array(Eval.holds(i.cond(), state) ? i.then() : i.els(), state, outlines);
            }
            case Ir.Switch sw -> {
                int selector = (Integer) Eval.eval(sw.selector(), state);
                for (Ir.Case c : sw.cases()) {
                    if (c.keys().contains(selector)) {
                        return array(c.body(), state, outlines);
                    }
                }
                return array(sw.dflt(), state, outlines);
            }
            case Ir.Loop l -> {
                while (true) {
                    step();
                    Completion c = array(l.body(), state, outlines);
                    if (c == null || (c instanceof Continue k && k.target() == l.id())) {
                        continue;
                    }
                    if (c instanceof Break b && b.target() == l.id()) {
                        return null;
                    }
                    return c;
                }
            }
            case Ir.Block b -> {
                Completion c = array(b.body(), state, outlines);
                return c instanceof Break k && k.target() == b.id() ? null : c;
            }
            case Ir.Break b -> {
                return new Break(b.target());
            }
            case Ir.Continue c -> {
                return new Continue(c.target());
            }
            case Ir.Outlined o -> {
                return array(outlines.get(o.outline()), state, outlines);
            }
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + s);
        }
    }

    private Outcome invoke(Ir.Call call, Map<String, Object> state) {
        Ir.Lifted callee = callees.get(call.target());
        if (callee == null) {
            throw new IllegalStateException("no callee " + call.target());
        }
        Object[] args = new Object[call.args().size()];
        for (int i = 0; i < args.length; i++) {
            args[i] = Eval.eval(call.args().get(i), state);
        }
        event("call " + call.target() + " " + java.util.Arrays.toString(args));
        Outcome o = call(callee, args);
        event("callee " + o);
        return o;
    }

    // ---- the block form (13.1)

    static Run run(BlockForm.Lifted m, long maxEvents, long maxSteps, Object... args) {
        return run(m, Map.of(), maxEvents, maxSteps, args);
    }

    /** {@code callees} are the block forms of the run's lifted methods, by id: a call runs the callee's blocks in a state of its own. */
    static Run runBlocks(BlockForm.Lifted m, Map<String, BlockForm.Lifted> callees, long maxEvents, long maxSteps, Object... args) {
        return run(m, callees, maxEvents, maxSteps, args);
    }

    private static Run run(BlockForm.Lifted m, Map<String, BlockForm.Lifted> callees, long maxEvents, long maxSteps, Object... args) {
        Interp in = new Interp(maxEvents, maxSteps, Map.of(), callees);
        try {
            return new Run(in.trace, in.callBlocks(m, args));
        } catch (Stop s) {
            return new Run(in.trace, s.outcome);
        }
    }

    private Outcome callBlocks(BlockForm.Lifted m, Object[] args) {
        if (++depth > 200) {
            throw new Stop(Outcome.SPIN); // a deep recursion: the model has no stack overflow (A8)
        }
        try {
            return blocks(m, args);
        } finally {
            depth--;
        }
    }

    private Outcome invokeBlocks(Ir.Call call, Map<String, Object> state) {
        BlockForm.Lifted callee = forms.get(call.target());
        if (callee == null) {
            throw new IllegalStateException("no callee " + call.target());
        }
        Object[] args = new Object[call.args().size()];
        for (int i = 0; i < args.length; i++) {
            args[i] = Eval.eval(call.args().get(i), state);
        }
        event("call " + call.target() + " " + java.util.Arrays.toString(args));
        Outcome o = callBlocks(callee, args);
        event("callee " + o);
        return o;
    }

    private Outcome blocks(BlockForm.Lifted m, Object[] args) {
        Map<String, Object> state = new HashMap<>();
        for (int i = 0; i < m.params().size(); i++) {
            state.put(m.params().get(i).name(), asParameter(m.params().get(i).type(), args[i]));
        }
        int at = 0;
        while (true) {
            step();
            BlockForm.Block block = m.blocks().get(at);
            for (Ir.Code c : block.statements()) {
                switch (c) {
                    case Ir.Assign a -> {
                        Object v = Eval.eval(a.value(), state);
                        state.put(a.local(), v);
                        event(a.local() + "=" + Eval.show(v));
                    }
                    case Ir.CheckDivisor d -> {
                        Object v = Eval.eval(d.divisor(), state);
                        event("div " + v);
                        if (Eval.zero(v)) {
                            return Outcome.throwsClass("java.lang.ArithmeticException");
                        }
                    }
                    case Ir.Return r -> {
                        Object v = Eval.eval(r.value(), state);
                        event("return " + Eval.show(v));
                        return Outcome.returns(v);
                    }
                    case Ir.ReturnVoid r -> {
                        event("return");
                        return Outcome.returns(null);
                    }
                    case Ir.Store st -> {
                        event("store " + Eval.show(Eval.eval(new Ir.Load(((Ir.ElemPlace) st.place()).array()), state)) + " " + Eval.eval(((Ir.ElemPlace) st.place()).index(), state) + " " + Eval.show(Eval.eval(st.value(), state)));
                        Eval.check(st, state);
                    }
                    case Ir.CheckNonNull k -> {
                        event("nonnull");
                        String thrown = Eval.check(k, state);
                        if (thrown != null) {
                            return Outcome.throwsClass(thrown);
                        }
                    }
                    case Ir.CheckIndex k -> {
                        event("index " + Eval.eval(k.index(), state));
                        String thrown = Eval.check(k, state);
                        if (thrown != null) {
                            return Outcome.throwsClass(thrown);
                        }
                    }
                    case Ir.CheckNewSize k -> {
                        event("newsize " + Eval.eval(k.length(), state));
                        String thrown = Eval.check(k, state);
                        if (thrown != null) {
                            return Outcome.throwsClass(thrown);
                        }
                    }
                    case Ir.CallStmt k -> {
                        Outcome o = invokeBlocks(k.call(), state);
                        if (o.kind().equals("throws")) {
                            return o;
                        }
                    }
                    case Ir.AssignCall a -> {
                        Outcome o = invokeBlocks(a.call(), state);
                        if (o.kind().equals("throws")) {
                            return o;
                        }
                        state.put(a.local(), asInt(o.value()));
                        event(a.local() + "=" + asInt(o.value()));
                    }
                    default -> throw new IllegalStateException("a statement this interpreter does not run in a block: " + c);
                }
            }
            switch (block.terminator()) {
                case BlockForm.Exit e -> throw new IllegalStateException("block " + at + " ends with exit and no return statement");
                case BlockForm.Goto g -> at = g.target();
                case BlockForm.Branch b -> at = Eval.holds(b.cond(), state) ? b.taken() : b.fall();
                case BlockForm.Switch s -> {
                    int selector = (Integer) Eval.eval(s.selector(), state);
                    at = s.dflt();
                    for (BlockForm.Key k : s.keys()) {
                        if (k.key() == selector) {
                            at = k.target();
                            break;
                        }
                    }
                }
            }
        }
    }
}
