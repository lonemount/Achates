package achates.lift;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;

/** L33's early stores (M12): a predicate over every constructor's instructions, without receiver or reachability analysis. */
final class EarlyStores {
    private EarlyStores() {}

    /**
     * The step-4 reasons shared by every constructor of the object class {@code cn}. A constructor stores early when it holds both
     * a putfield naming this class and a reference field, and an invokespecial of this class's constructor, in any order and on any
     * receivers, reachable or not. In particular, the storing constructor need not belong to the run or have a model.
     *
     * <p>JVMS 4.10.1.9 permits stores on uninitializedThis only in its own class's constructors, into fields that class declares;
     * initializing that receiver by this(...) names the same class. Reading the references alone therefore includes every early store,
     * even through copies of this. It deliberately also includes stores after the call and calls on a fresh receiver (Self).
     */
    static List<Ir.Reason> reasons(ClassNode cn) {
        List<Ir.Reason> reasons = new ArrayList<>();
        for (MethodNode mn : cn.methods) {
            if (!mn.name.equals("<init>")) {
                continue;
            }
            boolean store = false;
            boolean call = false;
            for (AbstractInsnNode insn : mn.instructions) {
                if (insn instanceof FieldInsnNode field && insn.getOpcode() == Opcodes.PUTFIELD
                        && field.owner.equals(cn.name) && (field.desc.startsWith("[") || field.desc.startsWith("L"))) {
                    store = true;
                }
                if (insn instanceof MethodInsnNode method && insn.getOpcode() == Opcodes.INVOKESPECIAL
                        && method.owner.equals(cn.name) && method.name.equals("<init>")) {
                    call = true;
                }
            }
            if (store && call) {
                String id = cn.name.replace('/', '.') + "#<init>" + mn.desc;
                reasons.add(new Ir.Reason("CTOR_EARLY_STORE", Optional.of(Refusal.detail(id)), Optional.empty(), Optional.empty()));
            }
        }
        return Refusal.ordered(reasons);
    }
}
