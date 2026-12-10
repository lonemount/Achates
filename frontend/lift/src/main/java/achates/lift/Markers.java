package achates.lift;

import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/** L40's bytecode-only form. ASM preserves every local index, including short and wide encodings. */
final class Markers {
    static final String CONSTRUCTOR = "(Lkotlin/jvm/internal/DefaultConstructorMarker;)V";
    private Markers() {}

    static boolean method(MethodNode m) {
        Type[] args = Type.getArgumentTypes(m.desc);
        if ((m.access & Opcodes.ACC_SYNTHETIC) == 0 || args.length == 0) return false;
        boolean isStatic = (m.access & Opcodes.ACC_STATIC) != 0;
        String last = args[args.length - 1].getDescriptor();
        if (!(isStatic ? m.name.endsWith("$default") && last.equals("Ljava/lang/Object;")
                : m.name.equals("<init>") && last.equals("Lkotlin/jvm/internal/DefaultConstructorMarker;"))) return false;
        int slot = isStatic ? 0 : 1;
        for (int i = 0; i < args.length - 1; i++) slot += args[i].getSize();
        for (AbstractInsnNode n : m.instructions) {
            if (n instanceof VarInsnNode v) {
                int op = n.getOpcode();
                boolean two = op == Opcodes.LLOAD || op == Opcodes.DLOAD || op == Opcodes.LSTORE || op == Opcodes.DSTORE;
                if (v.var == slot || two && v.var == slot - 1) return false;
            } else if (n instanceof IincInsnNode inc && inc.var == slot) return false;
        }
        return true;
    }

    static boolean target(World world, String owner, String name, String desc) throws LiftFailure {
        World.Known known = world.classFile(owner);
        if (known == null || known.origin() != World.Origin.ANALYSED) return false;
        for (MethodNode m : known.node().methods) {
            if (m.name.equals(name) && m.desc.equals(desc)) return method(m);
        }
        return false;
    }

    static boolean target(World world, MethodInsnNode call) throws LiftFailure {
        return target(world, call.owner, call.name, call.desc);
    }

    static boolean callAllowed(String id, Code code, int i) throws LiftFailure {
        if (i == 0 || code.insns[i - 1].getOpcode() != Opcodes.ACONST_NULL) return false;
        return !Flow.leaders(id, code)[i];
    }
}
