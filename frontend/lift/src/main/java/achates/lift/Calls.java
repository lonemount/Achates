package achates.lift;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * L19, L33, L34 and 7.1: the scanned call sites, their resolved targets and descriptor shapes.
 * M3 retains its original static-call subset. M4 includes every IR signature, constructors and
 * selected instance targets, except the Kotlin null checks and identity hashes.
 */
final class Calls {
    private Calls() {}

    /**
     * An ordinary call of the run (L19, L33, L34): its bytecode position, symbolic owner, and selected callee.
     * {@code constructor} distinguishes the L33 form from other instance calls.
     */
    record Site(String callee, String owner, String name, String desc, boolean itf, boolean constructor, int at, int line,
            int opcode, String referenceOwner, Dispatch.Result resolution) {
        /**
         * The descriptor can have a model: M3's original numeric signature, or in M4 every IR parameter type
         * and an IR result type or {@code void}.
         */
        boolean modelable(World world) throws LiftFailure {
            if (world.objects() && opcode == Opcodes.INVOKESTATIC && achates.ir.JdkModels.lookup(callee) != null) {
                return true;
            }
            if (!world.objects()) {
                return Calls.modelable(desc);
            }
            Type[] parameters = Type.getArgumentTypes(desc);
            boolean marker = Markers.target(world, owner, name, desc);
            for (int i = 0; i < parameters.length - (marker ? 1 : 0); i++) {
                if (world.irType(parameters[i]).isEmpty()) {
                    return false;
                }
            }
            Type ret = Type.getReturnType(desc);
            return ret.getSort() == Type.VOID || world.irType(ret).isPresent();
        }

        boolean instance() { return opcode != Opcodes.INVOKESTATIC; }
        boolean unresolved() { return resolution != null && resolution.unresolved(); }
        boolean suppressExternal() { return unresolved() || (resolution != null && resolution.dynamicRecord()); }
    }

    /** The class of the three Kotlin functions that test for {@code null} (L29). */
    static final String INTRINSICS = "kotlin/jvm/internal/Intrinsics";

    private static final String WITH_TEXT = "(Ljava/lang/Object;Ljava/lang/String;)V";
    private static final String WITHOUT_TEXT = "(Ljava/lang/Object;)V";

    /**
     * L29: an {@code invokestatic} of {@code Intrinsics.checkNotNullParameter} or {@code checkNotNullExpressionValue}, each with the
     * descriptor {@code (Ljava/lang/Object;Ljava/lang/String;)V}, or of {@code Intrinsics.checkNotNull} with
     * {@code (Ljava/lang/Object;)V} or {@code (Ljava/lang/Object;Ljava/lang/String;)V} (M6's N7 row), and no other function of the class
     * and no other descriptor of these names. Such a call is
     * the statement {@code check.nonnull} (it has no callee of the run, 7.1).
     */
    static boolean isIntrinsic(AbstractInsnNode insn, World world) throws LiftFailure {
        if (!isStatic(insn)) {
            return false;
        }
        MethodInsnNode call = (MethodInsnNode) insn;
        if (!call.owner.equals(INTRINSICS) || call.itf || !world.platform(call.owner)) {
            return false;
        }
        return switch (call.name) {
            case "checkNotNullParameter", "checkNotNullExpressionValue" -> call.desc.equals(WITH_TEXT);
            case "checkNotNull" -> call.desc.equals(WITHOUT_TEXT) || call.desc.equals(WITH_TEXT);
            default -> false;
        };
    }

    /** Whether an intrinsic of {@link #isIntrinsic} takes the text of its message: the {@code ldc} before it is a text entry (L29). */
    static boolean takesText(MethodInsnNode intrinsic) {
        return intrinsic.desc.equals(WITH_TEXT);
    }

    /** True when {@code insn} is an {@code invokestatic}. */
    static boolean isStatic(AbstractInsnNode insn) {
        return insn.getOpcode() == Opcodes.INVOKESTATIC && insn instanceof MethodInsnNode;
    }

    /** The id of the callee of an {@code invokestatic} (2.2, L19), or empty when it does not fit 2.2. */
    static Optional<MethodIds.Parsed> callee(MethodInsnNode insn) {
        return MethodIds.parse(insn.owner.replace('/', '.') + "#" + insn.name + insn.desc);
    }

    /** L19: a call that the lifter translates. A callee named {@code <init>} or {@code <clinit>} is one no instruction may invoke. */
    static boolean translatable(MethodInsnNode insn) {
        return callee(insn).isPresent() && !insn.name.startsWith("<") && !hasBooleanParameter(insn.desc);
    }

    static boolean translatable(MethodInsnNode insn, World world) {
        return world.objects() ? callee(insn).isPresent() && !insn.name.startsWith("<") : translatable(insn);
    }

    static boolean identityHash(MethodInsnNode insn) {
        return insn.getOpcode() == Opcodes.INVOKESTATIC && insn.owner.equals("java/lang/System")
                && insn.name.equals("identityHashCode") && insn.desc.equals("(Ljava/lang/Object;)I");
    }

    static boolean hasBooleanParameter(String desc) {
        for (Type t : Type.getArgumentTypes(desc)) {
            if (t.getSort() == Type.BOOLEAN) {
                return true;
            }
        }
        return false;
    }

    /**
     * The signature of a method that can have a model (section 1): {@code int}, {@code long} and {@code boolean} parameters, and an
     * {@code int}, {@code long} or {@code boolean} return. A method with a {@code boolean} parameter has one; a call to it that
     * passes an argument is still refused ({@link #translatable}), which is why a call is built only over {@code int} and
     * {@code long} entries.
     */
    static boolean modelable(String desc) {
        for (Type t : Type.getArgumentTypes(desc)) {
            if (t.getSort() != Type.INT && t.getSort() != Type.LONG && t.getSort() != Type.BOOLEAN) {
                return false;
            }
        }
        int ret = Type.getReturnType(desc).getSort();
        return ret == Type.INT || ret == Type.LONG || ret == Type.BOOLEAN;
    }

    /**
     * Every ordinary call of {@code code}, reachable or not, in instruction order. M3 lists static calls;
     * M4 also lists L33 constructors and L34 instance calls, with their selected targets. The L29 intrinsics
     * and identity hashes have no callee of the run. An unresolved dispatch is retained for its own reason,
     * without an external link.
     */
    static List<Site> sites(Code code, ClassNode cn, MethodNode mn, World world, Refusal.Leaders leaders) throws LiftFailure {
        List<Site> out = new ArrayList<>();
        for (int i = 0; i < code.size(); i++) {
            if (isStatic(code.insns[i]) && !isIntrinsic(code.insns[i], world)) { // the intrinsics of L29 are callees of no run
                MethodInsnNode insn = (MethodInsnNode) code.insns[i];
                if (callee(insn).isPresent() && !insn.name.startsWith("<") && !(world.objects() && identityHash(insn))) {
                    out.add(site(insn, false, code.offset[i], code.line[i], null));
                }
            } else if (world.objects() && Constructors.isConstructorCall(code.insns[i])) {
                MethodInsnNode insn = (MethodInsnNode) code.insns[i];
                boolean[] leader = leaders.get();
                if (leader != null && Constructors.classify(world, cn, mn, code, leader, i) == Constructors.Kind.CALL) {
                    out.add(site(insn, true, code.offset[i], code.line[i], null));
                }
            } else if (world.objects() && code.insns[i] instanceof MethodInsnNode insn && insn.getOpcode() != Opcodes.INVOKESTATIC && translatable(insn, world)) {
                Dispatch.Result result = Dispatch.resolve(world, cn, insn);
                if (!result.identity()) {
                    out.add(site(insn, false, code.offset[i], code.line[i], result));
                }
            }
        }
        return out;
    }

    private static Site site(MethodInsnNode insn, boolean constructor, int at, int line, Dispatch.Result result) {
        String owner = result != null && result.target() != null ? result.target().owner().name : insn.owner;
        return new Site(World.binary(owner) + "#" + insn.name + insn.desc, owner, insn.name, insn.desc, insn.itf,
                constructor, at, line, insn.getOpcode(), insn.owner, result);
    }
}
