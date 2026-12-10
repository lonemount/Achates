import jdk.internal.org.objectweb.asm.*;
import java.lang.invoke.*;

public class CmpOracle {
    static final int[] INTS = {
        0, 1, -1, 2, -2, 3, -3, 7, -7, 10, -10, 31, 32, 33, 127, 128, -128, -129, 255, 256,
        32767, 32768, -32768, -32769, 65535, 65536, 2147483647, 2147483646, -2147483648, -2147483647,
        1431655765, -1431655766, 305419896, -559038737
    };
    static final long[] LONGS = {
        0L, 1L, -1L, 2L, -2L, 3L, -3L, 7L, -7L, 10L, -10L, 127L, -128L, 255L, 65535L,
        2147483647L, 2147483648L, -2147483648L, -2147483649L, 4294967295L, 4294967296L, -4294967296L,
        9223372036854775807L, 9223372036854775806L, -9223372036854775808L, -9223372036854775807L,
        6148914691236517205L, -6148914691236517206L, 1311768467463790320L, -2401053088876216593L
    };
    static final String[] CONDS = {"eq", "ne", "lt", "ge", "gt", "le"};
    static final int[] ICMP = {Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE,
                               Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE};
    static final int[] IF0 = {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE};
    static final long P = 0x100000001b3L;

    static String name;
    static long h;
    static StringBuilder out = new StringBuilder();

    static void begin(String n) { name = n; h = 0xcbf29ce484222325L; }
    static void row(String a, String b, long r) {
        out.append(name).append(' ').append(a).append(' ').append(b).append(' ').append(r).append('\n');
        h = (h ^ 0) * P;
        h = (h ^ r) * P;
    }
    static void end() {
        out.append("# checksum ").append(name).append(" 0x").append(String.format("%016x", h)).append('\n');
    }

    static void branch(ClassWriter cw, String n, String desc, int loads, int op) {
        MethodVisitor m = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, n, desc, null, null);
        Label t = new Label();
        m.visitCode();
        m.visitVarInsn(Opcodes.ILOAD, 0);
        if (loads == 2) m.visitVarInsn(Opcodes.ILOAD, 1);
        m.visitJumpInsn(op, t);
        m.visitInsn(Opcodes.ICONST_0); m.visitInsn(Opcodes.IRETURN);
        m.visitLabel(t);
        m.visitInsn(Opcodes.ICONST_1); m.visitInsn(Opcodes.IRETURN);
        m.visitMaxs(0, 0); m.visitEnd();
    }

    public static void main(String[] args) throws Throwable {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC, "Gen", null, "java/lang/Object", null);
        MethodVisitor l = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "lcmp", "(JJ)I", null, null);
        l.visitCode(); l.visitVarInsn(Opcodes.LLOAD, 0); l.visitVarInsn(Opcodes.LLOAD, 2);
        l.visitInsn(Opcodes.LCMP); l.visitInsn(Opcodes.IRETURN); l.visitMaxs(0, 0); l.visitEnd();
        for (int i = 0; i < 6; i++) {
            branch(cw, "if_icmp" + CONDS[i], "(II)I", 2, ICMP[i]);
            branch(cw, "if" + CONDS[i], "(I)I", 1, IF0[i]);
        }
        cw.visitEnd();
        MethodHandles.Lookup lk = MethodHandles.lookup();
        Class<?> c = lk.defineClass(cw.toByteArray());
        MethodType ll = MethodType.methodType(int.class, long.class, long.class);
        MethodType ii = MethodType.methodType(int.class, int.class, int.class);
        MethodType i1 = MethodType.methodType(int.class, int.class);
        int warm = args.length > 0 ? Integer.parseInt(args[0]) : 0;

        MethodHandle mlcmp = lk.findStatic(c, "lcmp", ll);
        for (int k = 0; k < warm; k++) { int x = (int) mlcmp.invokeExact((long) k, (long) -k); }
        begin("lcmp");
        for (long a : LONGS) for (long b : LONGS) row("" + a, "" + b, (int) mlcmp.invokeExact(a, b));
        end();
        for (int i = 0; i < 6; i++) {
            MethodHandle m2 = lk.findStatic(c, "if_icmp" + CONDS[i], ii);
            for (int k = 0; k < warm; k++) { int x = (int) m2.invokeExact(k, -k); }
            begin("if_icmp" + CONDS[i]);
            for (int a : INTS) for (int b : INTS) row("" + a, "" + b, (int) m2.invokeExact(a, b));
            end();
        }
        for (int i = 0; i < 6; i++) {
            MethodHandle m1 = lk.findStatic(c, "if" + CONDS[i], i1);
            for (int k = 0; k < warm; k++) { int x = (int) m1.invokeExact(k); }
            begin("if" + CONDS[i]);
            for (int a : INTS) row("" + a, "_", (int) m1.invokeExact(a));
            end();
        }
        System.out.print(out);
    }
}
