package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Helpers for reading what {@link Lifter#liftBlocks} wrote. */
final class BlockLift {
    private BlockLift() {}

    /** Lifts the entries into the block form, compiler {@code javac}; every lifted method passes {@link BlockCheck}. */
    static List<BlockForm.Method> run(Map<String, byte[]> classes, String... ids) throws Exception {
        return run(Built.javac(classes), ids);
    }

    /** {@link #run(Map, String...)} for the classes of any compiler (M2-T2b). */
    static List<BlockForm.Method> run(Built built, String... ids) throws Exception {
        List<BlockForm.Method> methods = Lifter.liftBlocks(built.classPath(), List.of(ids), built.compiler(), false, Lifter.Dialect.M3);
        for (BlockForm.Method m : methods) {
            if (m instanceof BlockForm.Lifted l) {
                BlockCheck.assertSound(l);
            }
        }
        return methods;
    }

    /**
     * The run in the dialect of M4 (objects and calls), with or without the closure; every lifted method passes {@link BlockCheck}.
     * M4 stays explicit until the pipeline prerequisites and active goldens are ready.
     */
    static List<BlockForm.Method> m4(Built built, boolean closure, String... ids) throws Exception {
        List<BlockForm.Method> methods = Lifter.liftBlocks(built.classPath(), List.of(ids), built.compiler(), closure, Lifter.Dialect.M4);
        for (BlockForm.Method m : methods) {
            if (m instanceof BlockForm.Lifted l) {
                BlockCheck.assertSound(l);
            }
        }
        return methods;
    }

    /** The run of 7.1 with the closure; every lifted method passes {@link BlockCheck}. */
    static List<BlockForm.Method> closure(Map<String, byte[]> classes, String... ids) throws Exception {
        return closure(Built.javac(classes), ids);
    }

    /** {@link #closure(Map, String...)} for the classes of any compiler. */
    static List<BlockForm.Method> closure(Built built, String... ids) throws Exception {
        List<BlockForm.Method> methods = Lifter.liftBlocks(built.classPath(), List.of(ids), built.compiler(), true, Lifter.Dialect.M3);
        for (BlockForm.Method m : methods) {
            if (m instanceof BlockForm.Lifted l) {
                BlockCheck.assertSound(l);
            }
        }
        return methods;
    }

    /** The method of the id in a run's result. */
    static BlockForm.Method of(List<BlockForm.Method> run, String id) {
        return run.stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow(() -> new AssertionError("no record of " + id + " in " + run.stream().map(BlockForm.Method::id).toList()));
    }

    /** The reasons of a method of a run, each as {@code CODE[:detail][@offset]}; the method must be refused. */
    static List<String> reasonsOf(List<BlockForm.Method> run, String id) {
        BlockForm.Method m = of(run, id);
        assertTrue(m instanceof BlockForm.Refused, id + " should be refused, got " + m);
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : ((BlockForm.Refused) m).record().reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    /**
     * Lifts {@code id} and what it calls (the closure), and compares the blocks with the JVM on the inputs of {@link Jvm#inputs},
     * the callees run in the interpreter as the blocks that were lifted for them; returns the number of runs.
     */
    static int agreeWithCalls(Map<String, byte[]> classes, String id, int cap) throws Exception {
        return agreeWithCalls(Built.javac(classes), id, cap);
    }

    /** {@link #agreeWithCalls(Map, String, int)} for the classes of any compiler. */
    static int agreeWithCalls(Built built, String id, int cap) throws Exception {
        Map<String, byte[]> classes = built.classes();
        List<BlockForm.Method> run = closure(built, id);
        BlockForm.Lifted m = (BlockForm.Lifted) of(run, id);
        Map<String, BlockForm.Lifted> program = new java.util.HashMap<>();
        run.forEach(x -> {
            if (x instanceof BlockForm.Lifted l) {
                program.put(l.id(), l);
            }
        });
        java.lang.reflect.Method jvm = Jvm.method(classes, id);
        int runs = 0;
        for (Object[] args : Jvm.inputs(m.params(), cap, id.hashCode())) {
            IrInterp.Outcome want = Jvm.invoke(jvm, args);
            IrInterp.Outcome got = BlockInterp.run(program, m, FUEL, args);
            if (!want.equals(got)) {
                throw new AssertionError(built + ": " + id + " on " + java.util.Arrays.toString(args) + ": the JVM " + want + ", the blocks " + got + "\n" + show(m));
            }
            runs++;
        }
        return runs;
    }

    static BlockForm.Lifted lifted(Map<String, byte[]> classes, String id) throws Exception {
        return lifted(Built.javac(classes), id);
    }

    /** {@link #lifted(Map, String)} for the classes of any compiler. */
    static BlockForm.Lifted lifted(Built built, String id) throws Exception {
        BlockForm.Method m = run(built, id).get(0);
        assertTrue(m instanceof BlockForm.Lifted, built + ": " + id + " should be lifted, got " + m);
        return (BlockForm.Lifted) m;
    }

    /** The reasons of a refused method, each as {@code CODE[:detail][@offset]}. */
    static List<String> reasons(Map<String, byte[]> classes, String id) throws Exception {
        return reasons(Built.javac(classes), id);
    }

    /** {@link #reasons(Map, String)} for the classes of any compiler. */
    static List<String> reasons(Built built, String id) throws Exception {
        BlockForm.Method m = run(built, id).get(0);
        assertTrue(m instanceof BlockForm.Refused, built + ": " + id + " should be refused, got " + m);
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : ((BlockForm.Refused) m).record().reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    static void expectReasons(Map<String, byte[]> classes, String id, String... expected) throws Exception {
        assertEquals(List.of(expected), reasons(classes, id), id);
    }

    /** Block steps one run may take: the programs the tests give the interpreter end well before it. */
    static final long FUEL = 2_000_000;

    /**
     * Lifts {@code id} into blocks and compares the block form with the JVM on the inputs of {@link Jvm#inputs}; returns the number
     * of runs. Fails with the first input on which they differ, and when the method is refused or a block form is not sound.
     */
    static int agree(Map<String, byte[]> classes, String id, int cap) throws Exception {
        return agree(Built.javac(classes), id, cap);
    }

    /** {@link #agree(Map, String, int)} for the classes of any compiler. */
    static int agree(Built built, String id, int cap) throws Exception {
        BlockForm.Lifted m = lifted(built, id);
        java.lang.reflect.Method jvm = Jvm.method(built.classes(), id);
        int runs = 0;
        for (Object[] args : Jvm.inputs(m.params(), cap, id.hashCode())) {
            IrInterp.Outcome want = Jvm.invoke(jvm, args);
            IrInterp.Outcome got = BlockInterp.run(m, FUEL, args);
            if (!want.equals(got)) {
                throw new AssertionError(built + ": " + id + " on " + java.util.Arrays.toString(args) + ": the JVM " + want + ", the blocks " + got + "\n" + show(m));
            }
            runs++;
        }
        return runs;
    }

    /** {@link #agree} on the given inputs. */
    static int agreeOn(Map<String, byte[]> classes, String id, List<Object[]> inputs) throws Exception {
        return agreeOn(Built.javac(classes), id, inputs);
    }

    /** {@link #agreeOn(Map, String, List)} for the classes of any compiler. */
    static int agreeOn(Built built, String id, List<Object[]> inputs) throws Exception {
        BlockForm.Lifted m = lifted(built, id);
        java.lang.reflect.Method jvm = Jvm.method(built.classes(), id);
        for (Object[] args : inputs) {
            IrInterp.Outcome want = Jvm.invoke(jvm, args);
            IrInterp.Outcome got = BlockInterp.run(m, FUEL, args);
            if (!want.equals(got)) {
                throw new AssertionError(built + ": " + id + " on " + java.util.Arrays.toString(args) + ": the JVM " + want + ", the blocks " + got + "\n" + show(m));
            }
        }
        return inputs.size();
    }

    /** {@link #agree} for every static method of the source's class that has a body, with the given cap. */
    static int agreeAll(Map<String, byte[]> classes, String className, int cap) throws Exception {
        return agreeAll(Built.javac(classes), className, cap);
    }

    /** {@link #agreeAll(Map, String, int)} for the classes of any compiler. */
    static int agreeAll(Built built, String className, int cap) throws Exception {
        int runs = 0;
        for (Lifter.MethodInfo m : Lifter.methods(built.classPath(), className)) {
            if (m.isStatic() && !m.isSyntheticOrBridge() && !m.id().contains("#<clinit>")) {
                runs += agree(built, m.id(), cap);
            }
        }
        return runs;
    }

    /** The statements of a block, one string each, in the notation of {@link Lift#show(Ir.Expr)}. */
    static List<String> statements(BlockForm.Block b) {
        List<String> out = new ArrayList<>();
        for (Ir.Code c : b.statements()) {
            out.add(show(c));
        }
        return out;
    }

    static String show(Ir.Code c) {
        return switch (c) {
            case Ir.Assign a -> a.local() + " := " + Lift.show(a.value());
            case Ir.CheckDivisor d -> "check.divisor(" + Lift.show(d.divisor()) + ")";
            case Ir.Return r -> "return " + Lift.show(r.value());
            case Ir.ReturnVoid r -> "return";
            case Ir.Store s -> Lift.show(s.place()) + " := " + Lift.show(s.value());
            case Ir.CheckNonNull k -> "check.nonnull(" + Lift.show(k.place()) + ")";
            case Ir.CheckIndex k -> "check.index(" + Lift.show(k.array()) + ", " + Lift.show(k.index()) + ")";
            case Ir.CheckNewSize k -> "check.newsize(" + Lift.show(k.length()) + ")";
            case Ir.Throw t -> "throw " + t.className();
            case Ir.CallStmt k -> "call " + show(k.call());
            case Ir.AssignCall a -> a.local() + " := call " + show(a.call());
            default -> c.toString();
        };
    }

    /** A call as {@code target(arg, arg)}. */
    static String show(Ir.Call c) {
        return c.target() + c.args().stream().map(Lift::show).collect(java.util.stream.Collectors.joining(", ", "(", ")"));
    }

    /** A terminator as one string: {@code exit}, {@code goto 3}, {@code branch (a < b) 2 3}, {@code switch s [1:2, 5:3] 4}. */
    static String show(BlockForm.Terminator t) {
        return switch (t) {
            case BlockForm.Exit e -> "exit";
            case BlockForm.Goto g -> "goto " + g.target();
            case BlockForm.Branch b -> "branch " + show(b.cond()) + " " + b.taken() + " " + b.fall();
            case BlockForm.Switch s -> {
                StringBuilder sb = new StringBuilder("switch " + Lift.show(s.selector()) + " [");
                for (int i = 0; i < s.keys().size(); i++) {
                    sb.append(i > 0 ? ", " : "").append(s.keys().get(i).key()).append(':').append(s.keys().get(i).target());
                }
                yield sb.append("] ").append(s.dflt()).toString();
            }
        };
    }

    static String show(Ir.Cond cond) {
        if (cond instanceof Ir.NullCmp n) {
            return "(" + Lift.show(n.arg()) + (n.op() == Ir.NullOp.isnull ? " == null)" : " != null)");
        }
        Ir.Cmp c = (Ir.Cmp) cond;
        String op = switch (c.op()) {
            case icmpeq -> "==";
            case icmpne -> "!=";
            case icmplt -> "<";
            case icmpge -> ">=";
            case icmpgt -> ">";
            case icmple -> "<=";
        };
        return "(" + Lift.show(c.left()) + " " + op + " " + Lift.show(c.right()) + ")";
    }

    /** The whole method, one line for each block: {@code 0: stmt; stmt -> terminator}. */
    static String show(BlockForm.Lifted m) {
        StringBuilder sb = new StringBuilder();
        for (BlockForm.Block b : m.blocks()) {
            sb.append(b.number()).append(": ").append(String.join("; ", statements(b))).append(" -> ").append(show(b.terminator())).append('\n');
        }
        return sb.toString();
    }
}
