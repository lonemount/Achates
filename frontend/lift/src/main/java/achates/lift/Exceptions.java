package achates.lift;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicInterpreter;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.Interpreter;
import org.objectweb.asm.tree.analysis.Value;

/**
 * The type rows of {@code docs/ir-spec.md} L35 and section 7 (step 3) that are about an <em>exception entry</em>: where the lifter can
 * keep one. An exception has no IR value, and in the lifter it is an entry of the abstract stack that only a few instructions touch
 * ({@code new} of a modeled exception class makes it; {@code dup} and the other stack instructions copy, move and drop it; its own
 * modeled constructor initializes it; {@code athrow} ends the method with its class; {@code pop} drops it). Everything else that
 * uses one is refused, and so is one that is still on the stack where a block starts or ends, and an {@code athrow} of anything that
 * is not an initialized exception entry:
 * <ul>
 *   <li>{@code UNSUPPORTED_INSN:athrow} at an {@code athrow} whose operand is not an initialized exception entry (a parameter, a local, a
 *       field, a call's result, a {@code null}, an exception that no modeled constructor has run on);
 *   <li>{@code UNSUPPORTED_INSN:<mnemonic>} at an instruction that uses an exception entry in any other way (an {@code astore}, an argument
 *       of a call or a constructor, a {@code putfield}, an {@code areturn}, a test, a cast, an array or a monitor), and at the first and at
 *       the last instruction of a block that starts or ends with one on its stack.
 * </ul>
 *
 * <p>The analysis runs on each block alone, from a stack of entries that are not exception entries (L15: no exception entry crosses a
 * block, so there is none at a block's start in a method that is lifted, and the end-of-block check reports it where it is made). It
 * is a straight-line walk of ASM's {@link Frame} over the block's instructions with an interpreter whose value is a size and, for an
 * exception entry, the class of its {@code new}; the frame is the one of ASM except that a modeled constructor initializes every copy
 * of its receiver (one {@code dup} makes two). It reads no class but through the {@link World}, and it is asked before the JVM's verifier
 * is (L12), so it makes no assumption that the code verifies: an {@code athrow} of an uninitialized entry is a row, not an error.
 */
final class Exceptions {
    private Exceptions() {}

    /** A stack or local value: its size and, for an exception entry, its class, the instruction of its {@code new} and whether it is initialized. */
    private record Tag(int size, String exn, int site, boolean init) implements Value {
        static Tag other(int size) {
            return new Tag(size, null, 0, false);
        }

        @Override
        public int getSize() {
            return size;
        }

        boolean entry() {
            return exn != null;
        }
    }

    /**
     * The rows of L35 for {@code mn}, whose analysis is {@code frames} and whose blocks start where {@code leader} says (L14), in no
     * order (the caller puts them in the order of V-RSN-2).
     */
    static List<Ir.Reason> rows(String id, ClassNode cn, MethodNode mn, Code code, Frame<BasicValue>[] frames, boolean[] leader, World world) throws LiftFailure {
        List<Ir.Reason> found = new ArrayList<>();
        int[] starts = TypeRows.starts(leader, code.size());
        for (int b = 0; b < starts.length; b++) {
            int first = starts[b];
            int last = b + 1 < starts.length ? starts[b + 1] - 1 : code.size() - 1;
            Frame<BasicValue> entry = frames[code.listIndex[first]];
            if (entry == null) {
                continue; // unreachable: step 2 says so
            }
            Walk walk = new Walk(cn, mn, code, world, found);
            ExnFrame frame = new ExnFrame(mn.maxLocals, mn.maxStack, cn, world);
            for (int k = 0; k < entry.getLocals(); k++) {
                frame.setLocal(k, Tag.other(entry.getLocal(k).getSize()));
            }
            try {
                for (int k = 0; k < entry.getStackSize(); k++) {
                    frame.push(Tag.other(entry.getStack(k).getSize()));
                }
                for (int i = first; i <= last; i++) {
                    walk.at = i;
                    frame.execute(code.insns[i], walk);
                }
            } catch (AnalyzerException | RuntimeException e) {
                LiftFailure limit = Meter.failure(e);
                throw limit != null ? limit : LiftFailure.internal(id, "internal error: " + e, e);
            }
            if (walk.failure != null) {
                throw walk.failure;
            }
            if (frame.failure != null) {
                throw frame.failure;
            }
            if (Flow.successors(id, code, last).length > 0) {
                for (int k = 0; k < frame.getStackSize(); k++) {
                    if (frame.getStack(k).entry()) {
                        found.add(Refusal.unsupported(code, last));
                    }
                }
            }
        }
        return found;
    }

    /** ASM's frame, except that a modeled constructor initializes every copy of its receiver (L35). */
    private static final class ExnFrame extends Frame<Tag> {
        private final ClassNode caller;
        private final World world;
        LiftFailure failure;

        ExnFrame(int numLocals, int maxStack, ClassNode caller, World world) {
            super(numLocals, maxStack);
            this.caller = caller;
            this.world = world;
            Meter.current().work((long) numLocals + maxStack); // J7: a frame made counts its size
        }

        @Override
        public void execute(AbstractInsnNode insn, Interpreter<Tag> interpreter) throws AnalyzerException {
            Tag receiver = null;
            MethodInsnNode call = null;
            if (insn.getOpcode() == Opcodes.INVOKESPECIAL && insn instanceof MethodInsnNode m && m.name.equals("<init>")) {
                int args = Type.getArgumentTypes(m.desc).length;
                if (getStackSize() > args) {
                    receiver = getStack(getStackSize() - 1 - args);
                    call = m;
                }
            }
            Meter.current().work(1); // J7: an instruction executed
            super.execute(insn, interpreter);
            if (receiver != null && receiver.entry() && !receiver.init && receiver.exn.equals(call.owner) && modeledConstructor(call)) {
                Meter.current().work((long) getLocals() + getMaxStackSize()); // J7: the frame's every value is read and may be set
                Tag done = new Tag(receiver.size, receiver.exn, receiver.site, true);
                for (int k = 0; k < getLocals(); k++) {
                    if (receiver.equals(getLocal(k))) {
                        setLocal(k, done);
                    }
                }
                for (int k = 0; k < getStackSize(); k++) {
                    if (receiver.equals(getStack(k))) {
                        setStack(k, done);
                    }
                }
            }
        }

        private boolean modeledConstructor(MethodInsnNode call) {
            try {
                return Constructors.modeledException(world, caller, call.owner, call.desc, call.itf);
            } catch (LiftFailure e) {
                failure = e;
                return false;
            }
        }
    }

    /** The interpreter of a block: it records a row where an exception entry is used in a way that L35 does not allow. */
    private static final class Walk extends Interpreter<Tag> {
        private final BasicInterpreter sizes = new BasicInterpreter();
        private final ClassNode cn;
        private final MethodNode mn;
        private final Code code;
        private final World world;
        private final List<Ir.Reason> found;
        int at;
        LiftFailure failure;

        Walk(ClassNode cn, MethodNode mn, Code code, World world, List<Ir.Reason> found) {
            super(Opcodes.ASM9);
            this.cn = cn;
            this.mn = mn;
            this.code = code;
            this.world = world;
            this.found = found;
        }

        private void use() {
            found.add(Refusal.unsupported(code, at));
        }

        private static Tag wrap(BasicValue sized) {
            return sized == null ? null : Tag.other(sized.getSize());
        }

        @Override
        public Tag newValue(Type type) {
            return type != null && type.getSort() == Type.VOID ? null : Tag.other(type == null ? 1 : type.getSize());
        }

        @Override
        public Tag newOperation(AbstractInsnNode insn) throws AnalyzerException {
            if (insn.getOpcode() == Opcodes.NEW) {
                try {
                    String desc = ((TypeInsnNode) insn).desc;
                    if (world.newException(cn.name, desc)) {
                        return new Tag(1, desc, mn.instructions.indexOf(insn), false);
                    }
                } catch (LiftFailure e) {
                    failure = e;
                }
                return Tag.other(1);
            }
            return wrap(sizes.newOperation(insn));
        }

        @Override
        public Tag copyOperation(AbstractInsnNode insn, Tag value) {
            if (insn.getOpcode() == Opcodes.ASTORE && value.entry()) {
                use(); // an exception entry stored in a local: no IR local holds one
                return Tag.other(value.size);
            }
            return value; // load, dup and swap copy and move it
        }

        @Override
        public Tag unaryOperation(AbstractInsnNode insn, Tag value) throws AnalyzerException {
            if (insn.getOpcode() == Opcodes.ATHROW) {
                if (!(value.entry() && value.init)) {
                    use();
                }
            } else if (value.entry()) {
                use();
            }
            return wrap(sizes.unaryOperation(insn, BasicValue.INT_VALUE));
        }

        @Override
        public Tag binaryOperation(AbstractInsnNode insn, Tag a, Tag b) throws AnalyzerException {
            if (a.entry() || b.entry()) {
                use();
            }
            return wrap(sizes.binaryOperation(insn, BasicValue.INT_VALUE, BasicValue.INT_VALUE));
        }

        @Override
        public Tag ternaryOperation(AbstractInsnNode insn, Tag a, Tag b, Tag c) {
            if (a.entry() || b.entry() || c.entry()) {
                use();
            }
            return null;
        }

        @Override
        public Tag naryOperation(AbstractInsnNode insn, List<? extends Tag> values) throws AnalyzerException {
            boolean init = insn.getOpcode() == Opcodes.INVOKESPECIAL && insn instanceof MethodInsnNode m && m.name.equals("<init>");
            for (int k = init ? 1 : 0; k < values.size(); k++) { // the receiver of a constructor is the one use of an entry that a call may make
                if (values.get(k).entry()) {
                    use();
                }
            }
            return wrap(sizes.naryOperation(insn, List.of()));
        }

        @Override
        public void returnOperation(AbstractInsnNode insn, Tag value, Tag expected) { }

        @Override
        public Tag merge(Tag v, Tag w) {
            return v.equals(w) ? v : Tag.other(v.size);
        }
    }
}
