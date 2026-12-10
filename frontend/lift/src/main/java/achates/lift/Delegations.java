package achates.lift;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/** L33's delegation grammar and its per-call links (KS2.5); ordinary constructor linking is unchanged. */
final class Delegations {
    private final World world;
    private final JvmVerifier verifier;
    private final Map<String, Boolean> bodies = new HashMap<>();

    Delegations(World world) { this.world = world; verifier = new JvmVerifier(world); }

    boolean call(String id, ClassNode caller, MethodInsnNode call) throws LiftFailure {
        return linked(id, caller, call) && body(id, call.owner, call.desc);
    }

    private boolean linked(String id, ClassNode caller, MethodInsnNode call) throws LiftFailure {
        if (call.itf || !call.name.equals("<init>") || call.getOpcode() != Opcodes.INVOKESPECIAL
                || !call.owner.equals(caller.name) && !call.owner.equals(caller.superName)) return false;
        if (call.owner.equals(World.OBJECT)) return call.desc.equals("()V");
        World.Known target = world.known(call.owner);
        if (target == null || !world.accessible(caller.name, call.owner)) return false;
        MethodNode ctor = declared(target.node(), call.desc);
        if (ctor == null) return false;
        if (Linking.linkedConstructor(caller, target.node(), ctor, false)) return true;
        return (ctor.access & Opcodes.ACC_PRIVATE) != 0 && !caller.name.equals(call.owner)
                && (ctor.access & (Opcodes.ACC_STATIC | Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) == 0
                && ctor.instructions.size() != 0 && verifier.nest(id, caller.name, call.owner);
    }

    private boolean body(String id, String owner, String desc) throws LiftFailure {
        Set<String> chain = new HashSet<>();
        boolean result;
        while (true) {
            if (owner.equals(World.OBJECT)) { result = desc.equals("()V"); break; }
            String key = owner + "#<init>" + desc;
            Boolean cached = bodies.get(key);
            if (cached != null) { result = cached; break; }
            if (!chain.add(key)) { result = false; break; }
            World.Known known = world.known(owner);
            MethodNode ctor = known == null ? null : declared(known.node(), desc);
            if (ctor == null || !world.trees().node(owner)) { result = false; break; }
            Code code = Code.read(World.binary(owner) + "#<init>" + desc, known.bytes(), ctor);
            if (code.handlerPc >= 0 || code.size() < 3 || !loadThis(code.insns[0])
                    || code.insns[code.size() - 1].getOpcode() != Opcodes.RETURN
                    || !(code.insns[code.size() - 2] instanceof MethodInsnNode next)
                    || !linked(id, known.node(), next)) { result = false; break; }
            Map<Integer, Integer> parameters = new HashMap<>();
            int slot = 1;
            for (Type type : Type.getArgumentTypes(desc)) {
                parameters.put(slot, type.getOpcode(Opcodes.ILOAD));
                slot += type.getSize();
            }
            boolean pushes = true;
            for (int i = 1; i < code.size() - 2; i++) {
                AbstractInsnNode instruction = code.insns[i];
                int op = instruction.getOpcode();
                if (instruction instanceof VarInsnNode v && (op == Opcodes.ILOAD || op == Opcodes.LLOAD || op == Opcodes.ALOAD)) {
                    pushes &= Integer.valueOf(op).equals(parameters.get(v.var));
                } else {
                    pushes &= op >= Opcodes.ICONST_M1 && op <= Opcodes.LCONST_1 || op == Opcodes.ACONST_NULL
                            || op == Opcodes.BIPUSH || op == Opcodes.SIPUSH
                            || op == Opcodes.LDC && (code.poolTag[i] == 3 || code.poolTag[i] == 5);
                }
            }
            if (!pushes) { result = false; break; }
            owner = next.owner;
            desc = next.desc;
        }
        for (String key : chain) bodies.put(key, result);
        return result;
    }

    private static boolean loadThis(AbstractInsnNode node) {
        return node instanceof VarInsnNode v && v.getOpcode() == Opcodes.ALOAD && v.var == 0;
    }

    private static MethodNode declared(ClassNode owner, String desc) {
        for (MethodNode method : owner.methods) if (method.name.equals("<init>") && method.desc.equals(desc)) return method;
        return null;
    }
}
