// Reviewer program for M2-T3a (the 13 comparison instructions on operands outside the edge grid:
// the JDK side of the differential). See README.md next to this file.
//
// Not an `achates fixtures` fixture: no `// achates-fixture` marker, so under tests/fixtures/review/
// it is the reviewer's own file (docs/fixture-format.md section 1), run by run.sh only. It is a
// driver with a `main` and no judged method. What a v2 header would say: source review (M2-T3a);
// verdict ACCEPT; the evidence is the byte-for-byte comparison of its rows with RandCmp.lean's
// (the JIT, -Xint and C2 warmed must agree); JDK 21 only.
//
// The methods are assembled with the JDK's own ASM, exactly as CmpOracle.java does (one instruction
// each: `lcmp`, `if_icmp<c>` and `if<c>` turned into the 0 or 1 of "the jump was taken"), so no
// compiler decides how a comparison is written. The operands come from a SplitMix64 stream (seed
// 42, restarted for each row kind; the same stream is in RandCmp.lean). Row kinds, N rows each:
//   lcmp a b            two random longs
//   lcmp_lo a b         b has a's low 32 bits and random high bits (a low-32-bit compare says equal)
//   lcmp_near a b       b = a + d, d in {-1, 0, 1, 2} (wrapping)
//   if_icmp<c> a b      two random ints
//   if_icmp<c>_near a b b = a + d, d in {-1, 0, 1, 2} (wrapping)
//   if<c> a _           one random int
//   if<c>_small a _     a in -3..4
// Needs --add-exports java.base/jdk.internal.org.objectweb.asm=ALL-UNNAMED. An optional second
// argument warms each method with that many calls first (C2).
import jdk.internal.org.objectweb.asm.*;
import java.lang.invoke.*;

public class RandCmp {
    static long s;
    static long next() {
        s += 0x9E3779B97F4A7C15L;
        long z = s;
        z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
        z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
        return z ^ (z >>> 31);
    }
    static int ni() { return (int) next(); }
    static long nl() { return next(); }
    static final String[] CONDS = {"eq", "ne", "lt", "ge", "gt", "le"};
    static final int[] ICMP = {Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE,
                               Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE};
    static final int[] IF0 = {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE};
    static StringBuilder out = new StringBuilder();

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
    static void row(String op, String a, String b, int r) {
        out.append(op).append(' ').append(a).append(' ').append(b).append(' ').append(r).append('\n');
    }

    public static void main(String[] args) throws Throwable {
        int n = Integer.parseInt(args[0]);
        int warm = args.length > 1 ? Integer.parseInt(args[1]) : 0;
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC, "GenR", null, "java/lang/Object", null);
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

        MethodHandle mlcmp = lk.findStatic(c, "lcmp", ll);
        for (int k = 0; k < warm; k++) { int x = (int) mlcmp.invokeExact((long) k, (long) -k); }
        s = 42;
        for (int k = 0; k < n; k++) { long a = nl(), b = nl(); row("lcmp", "" + a, "" + b, (int) mlcmp.invokeExact(a, b)); }
        s = 42;
        for (int k = 0; k < n; k++) {
            long a = nl(), c2 = nl();
            long b = (a & 0xFFFFFFFFL) | (c2 & 0xFFFFFFFF00000000L);
            row("lcmp_lo", "" + a, "" + b, (int) mlcmp.invokeExact(a, b));
        }
        s = 42;
        for (int k = 0; k < n; k++) {
            long a = nl(); int x = ni();
            long b = a + (long) (x & 3) - 1L;
            row("lcmp_near", "" + a, "" + b, (int) mlcmp.invokeExact(a, b));
        }
        for (int i = 0; i < 6; i++) {
            MethodHandle m2 = lk.findStatic(c, "if_icmp" + CONDS[i], ii);
            for (int k = 0; k < warm; k++) { int x = (int) m2.invokeExact(k, -k); }
            s = 42;
            for (int k = 0; k < n; k++) { int a = ni(), b = ni(); row("if_icmp" + CONDS[i], "" + a, "" + b, (int) m2.invokeExact(a, b)); }
            s = 42;
            for (int k = 0; k < n; k++) {
                int a = ni(), x = ni();
                int b = a + (x & 3) - 1;
                row("if_icmp" + CONDS[i] + "_near", "" + a, "" + b, (int) m2.invokeExact(a, b));
            }
        }
        for (int i = 0; i < 6; i++) {
            MethodHandle m1 = lk.findStatic(c, "if" + CONDS[i], i1);
            for (int k = 0; k < warm; k++) { int x = (int) m1.invokeExact(k); }
            s = 42;
            for (int k = 0; k < n; k++) { int a = ni(); row("if" + CONDS[i], "" + a, "_", (int) m1.invokeExact(a)); }
            s = 42;
            for (int k = 0; k < n; k++) {
                int x = ni();
                int a = (x & 7) - 3;
                row("if" + CONDS[i] + "_small", "" + a, "_", (int) m1.invokeExact(a));
            }
        }
        System.out.print(out);
    }
}
