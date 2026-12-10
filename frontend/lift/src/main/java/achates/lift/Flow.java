package achates.lift;

import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;

/**
 * The control flow between the instructions of one method ({@code docs/ir-spec.md} L14, section 7 step 2): where each
 * instruction can go next, as indexes into {@link Code}. It reads only the instructions, so it can run before the JVM's
 * verifier has accepted the class, and a target that is not the start of an instruction is a {@link LiftFailure} (a class that
 * does not verify, A6) and never an {@code ArrayIndexOutOfBoundsException}.
 */
final class Flow {
    private Flow() {}

    /** True for the instructions of the block form that return: {@code ireturn}, {@code lreturn}, {@code areturn} and {@code return} (L8). */
    static boolean isReturn(int opcode) {
        return opcode == Opcodes.IRETURN || opcode == Opcodes.LRETURN || opcode == Opcodes.ARETURN || opcode == Opcodes.RETURN;
    }

    /** True for the instructions after which no instruction of the method runs: a return (L8) and {@code athrow} (L35, which ends its block like a return). */
    static boolean leavesMethod(int opcode) {
        return isReturn(opcode) || opcode == Opcodes.ATHROW;
    }

    /** True for the instructions that end a block of the block form: a jump, a switch, a return or an {@code athrow} (L14, L35). */
    static boolean endsBlock(AbstractInsnNode insn) {
        return switch (insn.getOpcode()) {
            case Opcodes.GOTO, Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
                    Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE,
                    Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE,
                    Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH, Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN, Opcodes.ATHROW -> true;
            default -> false;
        };
    }

    /**
     * The instructions that can run right after instruction {@code i}, for a method in the subset of the block form: the target
     * of a {@code goto}; the target and then the next instruction for a conditional branch; the target of every key and the
     * default for a switch (a target listed once for each key); none for a return and for an {@code athrow}; the next instruction otherwise. The next
     * instruction of the last one does not exist, and a method that falls off its end is not listed with a successor there (the
     * verifier rejects it).
     */
    static int[] successors(String id, Code code, int i) throws LiftFailure {
        AbstractInsnNode insn = code.insns[i];
        int op = insn.getOpcode();
        if (insn instanceof JumpInsnNode j) {
            int target = target(id, code, i, j.label);
            if (op == Opcodes.GOTO) {
                return new int[] {target};
            }
            return i + 1 < code.size() ? new int[] {target, i + 1} : new int[] {target};
        }
        if (insn instanceof TableSwitchInsnNode ts) {
            int[] out = new int[ts.labels.size() + 1];
            for (int k = 0; k < ts.labels.size(); k++) {
                out[k] = target(id, code, i, ts.labels.get(k));
            }
            out[out.length - 1] = target(id, code, i, ts.dflt);
            return out;
        }
        if (insn instanceof LookupSwitchInsnNode ls) {
            int[] out = new int[ls.labels.size() + 1];
            for (int k = 0; k < ls.labels.size(); k++) {
                out[k] = target(id, code, i, ls.labels.get(k));
            }
            out[out.length - 1] = target(id, code, i, ls.dflt);
            return out;
        }
        if (leavesMethod(op)) {
            return new int[0];
        }
        return i + 1 < code.size() ? new int[] {i + 1} : new int[0];
    }

    /**
     * L14: which instructions start a block. The first instruction does; so does the target of a jump, every target of a switch
     * (each key's and the default's), and the instruction after a jump, a switch or a return. The array has one more entry than
     * the method has instructions: the last is true when the code ends with such an instruction, and no block starts there (a method
     * that falls off its end does not verify).
     */
    static boolean[] leaders(String id, Code code) throws LiftFailure {
        int n = code.size();
        boolean[] leader = new boolean[n + 1];
        leader[0] = true;
        for (int i = 0; i < n; i++) {
            if (endsBlock(code.insns[i])) {
                for (int successor : successors(id, code, i)) {
                    leader[successor] = true;
                }
                leader[i + 1] = true;
            }
        }
        return leader;
    }

    /** The index of the instruction that {@code label} stands before; the label must be the start of an instruction. */
    static int target(String id, Code code, int from, LabelNode label) throws LiftFailure {
        int p = code.position(label);
        if (p < 0 || p >= code.size()) {
            throw new LiftFailure(id, "at offset " + code.offset[from] + " a jump goes to a place that is not the start of an instruction");
        }
        return p;
    }

    /** Which instructions some path from the first instruction reaches (L14): a depth-first search, no recursion. */
    static boolean[] reachable(String id, Code code) throws LiftFailure {
        boolean[] seen = new boolean[code.size()];
        int[] todo = new int[code.size() + 1];
        int n = 0;
        todo[n++] = 0;
        seen[0] = true;
        while (n > 0) {
            int i = todo[--n];
            for (int s : successors(id, code, i)) {
                if (!seen[s]) {
                    seen[s] = true;
                    todo[n++] = s;
                }
            }
        }
        return seen;
    }
}
