package achates.lift;

import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicInterpreter;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Interpreter;
import org.objectweb.asm.tree.analysis.Value;

/**
 * L38: which array stores and {@code putfield}s write through a value that derives from a static ({@code docs/ir-spec.md} section 7,
 * {@code STATIC_ARRAY_WRITE}). A forward flow on the bytecode of the method, over the reachable instructions, that reads no type:
 * <ul>
 *   <li>a value derives from a static when it is the value of a {@code getstatic} of a field whose descriptor is an array or a class;
 *   <li>a value that an {@code aload}, {@code dup}, {@code dup_x1}, {@code dup_x2}, {@code dup2}, {@code dup2_x1}, {@code dup2_x2},
 *       {@code swap} or {@code checkcast} copies derives when what it copies does, and so does a slot that an {@code astore} stored it in;
 *   <li>the value of an {@code aaload} derives when the array does, and that of a {@code getfield} of an array or class field when the object
 *       does;
 *   <li>nothing else derives ({@code aconst_null}, {@code new}, {@code newarray}, {@code ldc}, the result of a call);
 *   <li>at a join a slot or an entry derives when it does on one of the paths.
 * </ul>
 * A write through a static that goes through a call (a static array passed to a method that fills it) is not reported here: the callee's
 * writes are the checker's. With lifted constants the checker also enforces direct stores on the IR's S(F) paths; an accepted activation
 * cannot write, return or move a constant-derived tree into another owned tree.
 *
 * <p>The flow is ASM's {@link org.objectweb.asm.tree.analysis.Analyzer} over an interpreter whose value is a size and a flag. The flag only grows (a join is an {@code or}),
 * so an instruction reached with the flag set in any state of the analysis is reached so in the fixpoint.
 */
final class Statics {
    private Statics() {}

    /** The flow's rows, or the throwable that ended it: step 3 makes that the tool's failure where it is caught (J6). */
    record Writes(List<AbstractInsnNode> instructions, Throwable failure) {}

    private record Derived(int size, boolean derived) implements Value {
        @Override
        public int getSize() {
            return size;
        }
    }

    /**
     * The instructions of {@code mn} (positions in the list of its instructions) that store into an array, or {@code putfield}, through a
     * value that derives from a static, ascending. A caught throwable comes back with no rows; the caller, at step 3 after the analysis
     * of the same method has completed, makes it the tool's failure (J6 of M5-T2-f1).
     */
    static Writes writes(String owner, MethodNode mn) {
        TreeSet<Integer> found = new TreeSet<>();
        Flow flow = new Flow(found, mn);
        try {
            new Meter.MeteredAnalyzer<>(flow, Meter.current()).analyze(owner, mn); // its work counts in the method's meter (J7)
        } catch (AnalyzerException | RuntimeException | AssertionError e) {
            return new Writes(List.of(), e);
        }
        List<AbstractInsnNode> out = new ArrayList<>();
        for (int i : found) {
            out.add(mn.instructions.get(i));
        }
        return new Writes(out, null);
    }

    private static boolean reference(String desc) {
        return desc.startsWith("[") || desc.startsWith("L");
    }

    private static final class Flow extends Interpreter<Derived> {
        private final BasicInterpreter sizes = new BasicInterpreter();
        private final TreeSet<Integer> found;
        private final MethodNode mn;

        Flow(TreeSet<Integer> found, MethodNode mn) {
            super(Opcodes.ASM9);
            this.found = found;
            this.mn = mn;
        }

        private static Derived wrap(BasicValue sized, boolean derived) {
            return sized == null ? null : new Derived(sized.getSize(), derived);
        }

        @Override
        public Derived newValue(org.objectweb.asm.Type type) {
            return type != null && type.getSort() == org.objectweb.asm.Type.VOID ? null : new Derived(type == null ? 1 : type.getSize(), false);
        }

        @Override
        public Derived newOperation(AbstractInsnNode insn) throws AnalyzerException {
            boolean derived = insn.getOpcode() == Opcodes.GETSTATIC && reference(((FieldInsnNode) insn).desc);
            return wrap(sizes.newOperation(insn), derived);
        }

        @Override
        public Derived copyOperation(AbstractInsnNode insn, Derived value) {
            return value; // load, store, dup and swap move the value, and with it whether it derives
        }

        @Override
        public Derived unaryOperation(AbstractInsnNode insn, Derived value) throws AnalyzerException {
            int op = insn.getOpcode();
            boolean derived = op == Opcodes.CHECKCAST ? value.derived
                    : op == Opcodes.GETFIELD && value.derived && reference(((FieldInsnNode) insn).desc);
            return wrap(sizes.unaryOperation(insn, BasicValue.INT_VALUE), derived);
        }

        @Override
        public Derived binaryOperation(AbstractInsnNode insn, Derived a, Derived b) throws AnalyzerException {
            int op = insn.getOpcode();
            if (op == Opcodes.PUTFIELD && a.derived) {
                found.add(mn.instructions.indexOf(insn));
            }
            return wrap(sizes.binaryOperation(insn, BasicValue.INT_VALUE, BasicValue.INT_VALUE), op == Opcodes.AALOAD && a.derived);
        }

        @Override
        public Derived ternaryOperation(AbstractInsnNode insn, Derived array, Derived index, Derived value) {
            switch (insn.getOpcode()) {
                case Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE -> {
                    if (array.derived) {
                        found.add(mn.instructions.indexOf(insn));
                    }
                }
                default -> { }
            }
            return null;
        }

        @Override
        public Derived naryOperation(AbstractInsnNode insn, List<? extends Derived> values) throws AnalyzerException {
            return wrap(sizes.naryOperation(insn, List.of()), false);
        }

        @Override
        public void returnOperation(AbstractInsnNode insn, Derived value, Derived expected) { }

        @Override
        public Derived merge(Derived v, Derived w) {
            return v.derived || !w.derived ? v : w;
        }
    }
}
