package achates.lift;

import achates.ir.Ir;
import java.util.HashMap;
import java.util.Map;

/**
 * An interpreter for the block form, written from {@code docs/ir-spec.md} 13.1 and section 4: a block runs its statements in
 * order, then its terminator says where to go next. It uses {@link IrInterp}'s evaluation of expressions (Java's own arithmetic
 * for each operation), so it checks the lifter's blocks and not the operations. An outcome is that of {@link IrInterp}.
 *
 * <p>A run that takes more than {@code fuel} block steps is a failure of the test (the programs the tests give it end).
 */
final class BlockInterp {
    private BlockInterp() {}

    /** A method with no calls: a call is an error of the test. */
    static IrInterp.Outcome run(BlockForm.Lifted m, long fuel, Object... args) {
        return run(Map.of(), m, fuel, args);
    }

    /**
     * {@code m} on {@code args}, with the methods of {@code program} (by id) for its calls, which run on a state of their own
     * (section 4, "Calls"): a callee that throws ends the caller with the same exception, and a call that does not end uses the
     * fuel of the whole run. A call to a method that is not in the program is an error of the test.
     */
    static IrInterp.Outcome run(Map<String, BlockForm.Lifted> program, BlockForm.Lifted m, long fuel, Object... args) {
        long[] left = {fuel};
        return run(program, m, left, args);
    }

    private static IrInterp.Outcome run(Map<String, BlockForm.Lifted> program, BlockForm.Lifted m, long[] fuel, Object... args) {
        Map<String, Object> state = new HashMap<>();
        for (int i = 0; i < m.params().size(); i++) {
            state.put(m.params().get(i).name(), args[i]);
        }
        int at = 0;
        while (true) {
            if (--fuel[0] < 0) {
                throw new IllegalStateException("the run took more block steps than its fuel without ending");
            }
            BlockForm.Block block = m.blocks().get(at);
            for (Ir.Code c : block.statements()) {
                switch (c) {
                    case Ir.Assign a -> state.put(a.local(), IrInterp.eval(a.value(), state));
                    case Ir.CheckDivisor d -> {
                        Object v = IrInterp.eval(d.divisor(), state);
                        if ((v instanceof Integer i && i == 0) || (v instanceof Long l && l == 0L)) {
                            return IrInterp.Outcome.throwsClass("java.lang.ArithmeticException");
                        }
                    }
                    case Ir.Return r -> {
                        return IrInterp.Outcome.returns(IrInterp.eval(r.value(), state));
                    }
                    case Ir.ReturnVoid r -> {
                        return IrInterp.Outcome.returns(null);
                    }
                    case Ir.CheckNonNull k -> {
                        if (IrInterp.eval(new Ir.Load(k.place()), state) == null) {
                            return IrInterp.Outcome.throwsClass("java.lang.NullPointerException");
                        }
                    }
                    case Ir.CheckIndex k -> {
                        Object array = IrInterp.eval(new Ir.Load(k.array()), state);
                        if (array == null) {
                            throw new IllegalStateException("check.index of null: its check.nonnull was missing or too early");
                        }
                        int index = (Integer) IrInterp.eval(k.index(), state);
                        if (index < 0 || index >= java.lang.reflect.Array.getLength(array)) {
                            return IrInterp.Outcome.throwsClass("java.lang.ArrayIndexOutOfBoundsException");
                        }
                    }
                    case Ir.CheckNewSize k -> {
                        if ((Integer) IrInterp.eval(k.length(), state) < 0) {
                            return IrInterp.Outcome.throwsClass("java.lang.NegativeArraySizeException");
                        }
                    }
                    case Ir.Store st -> IrInterp.write(IrInterp.eval(new Ir.Load(((Ir.ElemPlace) st.place()).array()), state), (Integer) IrInterp.eval(((Ir.ElemPlace) st.place()).index(), state),
                            IrInterp.eval(st.value(), state));
                    case Ir.CallStmt k -> {
                        IrInterp.Outcome o = call(program, k.call(), state, fuel);
                        if (o.thrown() != null) {
                            return o;
                        }
                    }
                    case Ir.AssignCall a -> {
                        IrInterp.Outcome o = call(program, a.call(), state, fuel);
                        if (o.thrown() != null) {
                            return o;
                        }
                        state.put(a.local(), o.value() instanceof Boolean b ? (Object) (b ? 1 : 0) : o.value());
                    }
                    default -> throw new IllegalStateException("a statement the block interpreter does not run: " + c);
                }
            }
            switch (block.terminator()) {
                case BlockForm.Exit e -> throw new IllegalStateException("block " + at + " ends with exit and no return statement");
                case BlockForm.Goto g -> at = g.target();
                case BlockForm.Branch b -> at = IrInterp.holds(b.cond(), state) ? b.taken() : b.fall();
                case BlockForm.Switch s -> {
                    int selector = (Integer) IrInterp.eval(s.selector(), state);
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

    /** The arguments evaluated in the caller's state, left to right, and the callee run on them: its outcome. */
    private static IrInterp.Outcome call(Map<String, BlockForm.Lifted> program, Ir.Call call, Map<String, Object> state, long[] fuel) {
        BlockForm.Lifted callee = program.get(call.target());
        if (callee == null) {
            throw new IllegalStateException("a call to " + call.target() + ", which is not in the program");
        }
        Object[] args = new Object[call.args().size()];
        for (int k = 0; k < args.length; k++) {
            args[k] = IrInterp.eval(call.args().get(k), state);
        }
        return run(program, callee, fuel, args);
    }
}
