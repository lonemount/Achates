package achates.conformance;

import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Direct {@code invokestatic} programs for the admitted JDK and pinned Kotlin-library rows; no model semantics are reimplemented. */
final class JdkInstruction {
  private JdkInstruction() {}

  static final int WARM_CALLS = 1500;
  private static final Map<String, String> METHODS = Map.of(
      "abs", "abs", "min", "min", "max", "max", "nlz", "numberOfLeadingZeros", "ntz", "numberOfTrailingZeros",
      "bitcount", "bitCount", "rotl", "rotateLeft", "rotr", "rotateRight", "fill", "fill", "copyof", "copyOf");
  private static final Map<String, Target> UNSIGNED = Map.ofEntries(
      Map.entry("jdk_integer_divide_unsigned", new Target("java/lang/Integer", "divideUnsigned")),
      Map.entry("jdk_integer_remainder_unsigned", new Target("java/lang/Integer", "remainderUnsigned")),
      Map.entry("jdk_integer_compare_unsigned", new Target("java/lang/Integer", "compareUnsigned")),
      Map.entry("jdk_integer_to_unsigned_long", new Target("java/lang/Integer", "toUnsignedLong")),
      Map.entry("jdk_long_divide_unsigned", new Target("java/lang/Long", "divideUnsigned")),
      Map.entry("jdk_long_remainder_unsigned", new Target("java/lang/Long", "remainderUnsigned")),
      Map.entry("jdk_long_compare_unsigned", new Target("java/lang/Long", "compareUnsigned")),
      Map.entry("kotlin_uint_constructor", new Target("kotlin/UInt", "constructor-impl")),
      Map.entry("kotlin_ulong_constructor", new Target("kotlin/ULong", "constructor-impl")),
      Map.entry("kotlin_ubyte_constructor", new Target("kotlin/UByte", "constructor-impl")),
      Map.entry("kotlin_ushort_constructor", new Target("kotlin/UShort", "constructor-impl")),
      Map.entry("kotlin_intrinsics_compare_i", new Target("kotlin/jvm/internal/Intrinsics", "compare")),
      Map.entry("kotlin_uint_compare", new Target("kotlin/UnsignedKt", "uintCompare")),
      Map.entry("kotlin_ulong_compare", new Target("kotlin/UnsignedKt", "ulongCompare")));

  private record Target(String owner, String method) {}

  static boolean supports(Op op) {
    return op.name().startsWith("jdk_") || UNSIGNED.containsKey(op.name());
  }

  static byte[] write(Op op) {
    String[] parts = op.name().split("_");
    boolean copy = parts[1].equals("arraycopy");
    Target special = UNSIGNED.get(op.name());
    String owner = special != null ? special.owner() : copy ? "java/lang/System" : parts[1].equals("arrays") ? "java/util/Arrays"
        : "java/lang/" + switch (parts[1]) {
          case "math" -> "Math";
          case "integer" -> "Integer";
          case "long" -> "Long";
          default -> throw new IllegalArgumentException("no external holder: " + op.name());
        };
    String method = special != null ? special.method() : copy ? "arraycopy" : METHODS.get(parts[2]);
    String desc = Instruction.descriptor(op);
    String result = op.result().valueType().descriptor();
    boolean fill = !copy && method.equals("fill");
    String callee = copy ? "(Ljava/lang/Object;ILjava/lang/Object;II)V"
        : fill ? desc.substring(0, desc.indexOf(')') + 1) + "V" : desc;
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | ClassWriter.COMPUTE_FRAMES);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "Conf", null, "java/lang/Object", null);
    cw.visitField(Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC | Opcodes.ACC_VOLATILE, "sink", result, null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", desc, null, null);
    mv.visitCode();
    if (copy) {
      Label distinct = new Label();
      mv.visitVarInsn(Opcodes.ILOAD, 5);
      mv.visitJumpInsn(Opcodes.IFEQ, distinct);
      mv.visitVarInsn(Opcodes.ALOAD, 0);
      mv.visitVarInsn(Opcodes.ASTORE, 2);
      mv.visitLabel(distinct);
    }
    int slot = 0;
    int operands = copy ? 5 : op.operands().size();
    for (int k = 0; k < operands; k++) {
      char d = op.operands().get(k).valueType().descriptor().charAt(0);
      mv.visitVarInsn(d == '[' ? Opcodes.ALOAD : d == 'J' ? Opcodes.LLOAD : Opcodes.ILOAD, slot);
      slot += d == 'J' ? 2 : 1;
    }
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, owner, method, callee, false);
    if (copy || fill) {
      mv.visitVarInsn(Opcodes.ALOAD, copy ? 2 : 0);
    }
    mv.visitInsn(result.charAt(0) == '[' ? Opcodes.ARETURN : result.equals("J") ? Opcodes.LRETURN : Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    // A direct typed call site, warmed independently of the rows. The volatile result prevents dead-code elimination.
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "warm", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(Opcodes.ICONST_0);
    mv.visitVarInsn(Opcodes.ISTORE, 0);
    Label loop = new Label();
    mv.visitLabel(loop);
    for (int k = 0; k < op.operands().size(); k++) {
      Ty t = op.operands().get(k);
      if (t.isArray()) {
        warmArray(mv, t.valueType().descriptor().charAt(1));
      } else if (t == Ty.LONG) {
        mv.visitInsn(Opcodes.LCONST_1);
      } else if (copy && k == 5) {
        // Both identity branches must be hot before C2 compiles the wrapper.
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IAND);
      } else {
        mv.visitLdcInsn(copy ? switch (k) { case 1, 5 -> 0; case 4 -> 2; default -> 1; } : 1);
      }
    }
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "Conf", "run", desc, false);
    mv.visitFieldInsn(Opcodes.PUTSTATIC, "Conf", "sink", result);
    mv.visitIincInsn(0, 1);
    mv.visitVarInsn(Opcodes.ILOAD, 0);
    mv.visitLdcInsn(WARM_CALLS);
    mv.visitJumpInsn(Opcodes.IF_ICMPLT, loop);
    mv.visitInsn(Opcodes.RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static void warmArray(MethodVisitor mv, char element) {
    int kind = switch (element) {
      case 'I' -> Opcodes.T_INT;
      case 'J' -> Opcodes.T_LONG;
      case 'B' -> Opcodes.T_BYTE;
      case 'S' -> Opcodes.T_SHORT;
      case 'C' -> Opcodes.T_CHAR;
      case 'Z' -> Opcodes.T_BOOLEAN;
      default -> throw new IllegalArgumentException("not a primitive array");
    };
    int store = switch (element) {
      case 'I' -> Opcodes.IASTORE;
      case 'J' -> Opcodes.LASTORE;
      case 'B', 'Z' -> Opcodes.BASTORE;
      case 'S' -> Opcodes.SASTORE;
      case 'C' -> Opcodes.CASTORE;
      default -> throw new IllegalArgumentException("not a primitive array");
    };
    mv.visitInsn(Opcodes.ICONST_4);
    mv.visitIntInsn(Opcodes.NEWARRAY, kind);
    for (int k = 0; k < 4; k++) {
      mv.visitInsn(Opcodes.DUP);
      mv.visitLdcInsn(k);
      if (element == 'J') {
        mv.visitLdcInsn((long) k + 1);
      } else {
        mv.visitLdcInsn(element == 'Z' ? k % 2 : k + 1);
      }
      mv.visitInsn(store);
    }
  }
}
