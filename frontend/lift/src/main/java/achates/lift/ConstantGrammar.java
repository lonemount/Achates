package achates.lift;

import java.math.BigInteger;
import java.util.HashSet;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;

/** L38.3: a closed grammar over every initializer's real instructions, including unreachable ones. */
final class ConstantGrammar {
    static final int ELEMENT_BOUND = 1024;
    private ConstantGrammar() {}

    /** The exact scalar and primitive-array descriptors of 2.7, without asking about any program type. */
    static boolean type(String descriptor) {
        int d = 0;
        while (d < descriptor.length() && descriptor.charAt(d) == '[') {
            d++;
        }
        return d <= 255 && descriptor.length() == d + 1 && "ZBSCIJ".indexOf(descriptor.charAt(d)) >= 0;
    }

    static boolean field(FieldNode f) {
        return (f.access & (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) == (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL) && type(f.desc);
    }

    static boolean permits(String id, ClassNode cn, byte[] bytes) throws LiftFailure {
        return inspect(id, cn, bytes, name -> null).permitted();
    }

    record Result(boolean permitted, World.Known companion) {}
    @FunctionalInterface interface Indexed { World.Known get(String name) throws LiftFailure; }

    static Result inspect(String id, ClassNode cn, byte[] bytes, Indexed indexed) throws LiftFailure {
        java.util.List<World.Known> companions = new java.util.ArrayList<>();
        boolean permitted = permits(id, cn, bytes, indexed, companions);
        return new Result(permitted, companions.isEmpty() ? null : companions.getFirst());
    }

    private static boolean permits(String id, ClassNode cn, byte[] bytes, Indexed indexed, java.util.List<World.Known> companions) throws LiftFailure {
        World.Known companion = null;
        for (MethodNode mn : cn.methods) {
            if (!mn.name.equals("<clinit>")) {
                continue;
            }
            if (mn.instructions.size() == 0 || !mn.tryCatchBlocks.isEmpty()) {
                return false;
            }
            Code code;
            try {
                code = Code.readInitializer(id, bytes, mn);
            } catch (LiftFailure failure) {
                if (failure.internal()) { throw failure; }
                // A decided unreadable stream cannot establish D3.
                return false;
            } catch (RuntimeException failure) {
                throw LiftFailure.internal(id, "internal error: " + failure, failure);
            }
            if (code.handlerPc >= 0) {
                return false;
            }
            Set<Integer> targets = new HashSet<>();
            for (int i = 0; i < code.size(); i++) {
                AbstractInsnNode n = code.insns[i];
                if (n instanceof JumpInsnNode j) {
                    if (!target(code, i, j.label, targets)) {
                        return false;
                    }
                } else if (n instanceof TableSwitchInsnNode s) {
                    if (!target(code, i, s.dflt, targets)) {
                        return false;
                    }
                    for (LabelNode l : s.labels) {
                        if (!target(code, i, l, targets)) {
                            return false;
                        }
                    }
                } else if (n instanceof LookupSwitchInsnNode s) {
                    if (!target(code, i, s.dflt, targets)) {
                        return false;
                    }
                    for (LabelNode l : s.labels) {
                        if (!target(code, i, l, targets)) {
                            return false;
                        }
                    }
                }
            }
            BigInteger total = BigInteger.ZERO;
            for (int i = 0; i < code.size(); i++) {
                AbstractInsnNode n = code.insns[i];
                if (n.getOpcode() == Opcodes.NEW) {
                    if (companion != null || i + 4 >= code.size()) return false;
                    String name = ((TypeInsnNode) n).desc;
                    if (name.equals(cn.name) || code.insns[i + 1].getOpcode() != Opcodes.DUP
                            || code.insns[i + 2].getOpcode() != Opcodes.ACONST_NULL
                            || !(code.insns[i + 3] instanceof MethodInsnNode call) || call.getOpcode() != Opcodes.INVOKESPECIAL
                            || !call.owner.equals(name) || !call.name.equals("<init>") || !call.desc.equals(Markers.CONSTRUCTOR) || call.itf
                            || !(code.insns[i + 4] instanceof FieldInsnNode field) || field.getOpcode() != Opcodes.PUTSTATIC
                            || !field.owner.equals(cn.name) || !field.desc.equals("L" + name + ";")
                            || cn.fields.stream().noneMatch(f -> f.name.equals(field.name) && f.desc.equals(field.desc)
                                    && (f.access & (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) == (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL))) {
                        return false;
                    }
                    for (int j = i + 1; j <= i + 4; j++) if (targets.contains(j)) return false;
                    World.Known candidate = indexed.get(name);
                    if (candidate == null || candidate.origin() != World.Origin.ANALYSED || !companion(id, candidate)) return false;
                    companion = candidate;
                    i += 4;
                    continue;
                }
                if (code.rawOpcode[i] == 0xc4 || !instruction(cn, code, i)) {
                    return false;
                }
                int k = switch (n.getOpcode()) {
                    case Opcodes.NEWARRAY, Opcodes.ANEWARRAY -> 1;
                    case Opcodes.MULTIANEWARRAY -> ((MultiANewArrayInsnNode) n).dims;
                    default -> 0;
                };
                if (k == 0) {
                    continue;
                }
                if (k < 1 || i < k || targets.contains(i)) {
                    return false;
                }
                BigInteger product = BigInteger.ONE;
                for (int j = i - k; j < i; j++) {
                    Integer count = integer(code.insns[j]);
                    if (count == null || count < 0 || (j != i - k && targets.contains(j))) {
                        return false;
                    }
                    product = product.multiply(BigInteger.valueOf(count));
                    total = total.add(product);
                }
                if (total.compareTo(BigInteger.valueOf(ELEMENT_BOUND)) > 0) {
                    return false;
                }
            }
        }
        if (companion != null) companions.add(companion);
        return true;
    }

    private static boolean companion(String id, World.Known known) throws LiftFailure {
        ClassNode c = known.node();
        if ((c.access & Opcodes.ACC_FINAL) == 0 || (c.access & Opcodes.ACC_INTERFACE) != 0
                || !World.OBJECT.equals(c.superName) || !c.interfaces.isEmpty() || !c.fields.isEmpty()
                || c.methods.stream().anyMatch(m -> m.name.equals("<clinit>"))) return false;
        var constructors = c.methods.stream().filter(m -> m.name.equals("<init>")).toList();
        if (constructors.size() != 2) return false;
        boolean plain = false;
        boolean marker = false;
        for (MethodNode m : constructors) {
            if (!m.tryCatchBlocks.isEmpty()) return false;
            Code code;
            try { code = Code.readInitializer(id, known.bytes(), m); }
            catch (LiftFailure failure) { if (failure.internal()) throw failure; return false; }
            if (code.handlerPc >= 0 || code.size() != 3 || !(code.insns[0] instanceof VarInsnNode load)
                    || load.getOpcode() != Opcodes.ALOAD || load.var != 0 || code.insns[2].getOpcode() != Opcodes.RETURN
                    || !(code.insns[1] instanceof MethodInsnNode call) || call.getOpcode() != Opcodes.INVOKESPECIAL
                    || !call.name.equals("<init>") || !call.desc.equals("()V") || call.itf) return false;
            if (m.desc.equals("()V") && call.owner.equals(World.OBJECT) && !plain) plain = true;
            else if (m.desc.equals(Markers.CONSTRUCTOR) && call.owner.equals(c.name) && !marker) marker = true;
            else return false;
        }
        return plain && marker;
    }

    private static boolean target(Code code, int branch, LabelNode label, Set<Integer> targets) {
        int t = code.position(label);
        if (t <= branch || t >= code.size()) {
            return false;
        }
        targets.add(t);
        return true;
    }

    private static boolean instruction(ClassNode cn, Code code, int i) {
        AbstractInsnNode n = code.insns[i];
        return switch (n.getOpcode()) {
            case Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5,
                    Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.BIPUSH, Opcodes.SIPUSH,
                    Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC,
                    Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
                    Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IDIV, Opcodes.IREM, Opcodes.INEG,
                    Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LNEG,
                    Opcodes.IAND, Opcodes.IOR, Opcodes.IXOR, Opcodes.ISHL, Opcodes.ISHR, Opcodes.IUSHR,
                    Opcodes.LAND, Opcodes.LOR, Opcodes.LXOR, Opcodes.LSHL, Opcodes.LSHR, Opcodes.LUSHR,
                    Opcodes.LCMP, Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S,
                    Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFLE, Opcodes.IFGT, Opcodes.IFGE,
                    Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPLE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPGE,
                    Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE, Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
                    Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.AALOAD,
                    Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE,
                    Opcodes.ARRAYLENGTH, Opcodes.RETURN -> true;
            case Opcodes.LDC -> (code.rawOpcode[i] == 0x12 || code.rawOpcode[i] == 0x13) && code.poolTag[i] == 3
                    || code.rawOpcode[i] == 0x14 && code.poolTag[i] == 5;
            case Opcodes.NEWARRAY -> switch (((IntInsnNode) n).operand) {
                case Opcodes.T_BOOLEAN, Opcodes.T_BYTE, Opcodes.T_SHORT, Opcodes.T_CHAR, Opcodes.T_INT, Opcodes.T_LONG -> true;
                default -> false;
            };
            case Opcodes.ANEWARRAY -> type(((TypeInsnNode) n).desc) && ((TypeInsnNode) n).desc.startsWith("[")
                    && ((TypeInsnNode) n).desc.length() < 256;
            case Opcodes.MULTIANEWARRAY -> {
                MultiANewArrayInsnNode m = (MultiANewArrayInsnNode) n;
                yield type(m.desc) && m.desc.startsWith("[") && m.dims >= 1 && m.dims < m.desc.length();
            }
            case Opcodes.GETSTATIC, Opcodes.PUTSTATIC -> {
                FieldInsnNode f = (FieldInsnNode) n;
                yield f.owner.equals(cn.name) && cn.fields.stream().anyMatch(d -> d.name.equals(f.name) && d.desc.equals(f.desc) && field(d));
            }
            default -> false;
        };
    }

    private static Integer integer(AbstractInsnNode n) {
        int op = n.getOpcode();
        if (op >= Opcodes.ICONST_M1 && op <= Opcodes.ICONST_5) {
            return op - Opcodes.ICONST_0;
        }
        if (op == Opcodes.BIPUSH || op == Opcodes.SIPUSH) {
            return ((IntInsnNode) n).operand;
        }
        return n instanceof LdcInsnNode l && l.cst instanceof Integer value ? value : null;
    }
}
