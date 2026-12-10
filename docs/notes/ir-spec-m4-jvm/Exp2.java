import org.objectweb.asm.*;
import java.lang.reflect.*;
import static org.objectweb.asm.Opcodes.*;

/**
 * E2 (M4-T1a): what the pinned JVM does at putfield/getfield for the four narrow field types, and the order of the
 * null check of a receiver against the evaluation of its operands. Same method as Exp1: a class assembled with ASM, each
 * method called from bytecode n times, run with -Xint, with -XX:TieredStopAtLevel=1 and in the default tiered mode.
 */
public class Exp2 {
    static byte[] build() {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(V21, ACC_PUBLIC, "X", null, "java/lang/Object", null);
        String[] kinds = {"Z", "B", "S", "C"};
        for (String k : kinds) {
            cw.visitField(ACC_PUBLIC, "f" + k, k, null, null).visitEnd();
        }
        cw.visitField(ACC_PUBLIC, "fi", "I", null, null).visitEnd();
        cw.visitField(ACC_PUBLIC | ACC_STATIC, "cnt", "I", null, null).visitEnd();
        MethodVisitor m = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        m.visitInsn(RETURN); m.visitMaxs(0, 0); m.visitEnd();
        for (String k : kinds) {
            // static int setget<k>(int v): X x = new X(); x.f<k> = v; return x.f<k>;   (the value read goes out as an int)
            m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "setget" + k, "(I)I", null, null);
            m.visitCode();
            m.visitTypeInsn(NEW, "X"); m.visitInsn(DUP); m.visitMethodInsn(INVOKESPECIAL, "X", "<init>", "()V", false);
            m.visitVarInsn(ASTORE, 1);
            m.visitVarInsn(ALOAD, 1); m.visitVarInsn(ILOAD, 0); m.visitFieldInsn(PUTFIELD, "X", "f" + k, k);
            m.visitVarInsn(ALOAD, 1); m.visitFieldInsn(GETFIELD, "X", "f" + k, k); m.visitInsn(IRETURN);
            m.visitMaxs(0, 0); m.visitEnd();
            m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "drive" + k, "(II)I", null, null);
            m.visitCode(); Label top = new Label(), end = new Label();
            m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 2); m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 3);
            m.visitLabel(top); m.visitVarInsn(ILOAD, 3); m.visitVarInsn(ILOAD, 0); m.visitJumpInsn(IF_ICMPGE, end);
            m.visitVarInsn(ILOAD, 1); m.visitMethodInsn(INVOKESTATIC, "X", "setget" + k, "(I)I", false); m.visitVarInsn(ISTORE, 2);
            m.visitIincInsn(3, 1); m.visitJumpInsn(GOTO, top);
            m.visitLabel(end); m.visitVarInsn(ILOAD, 2); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        }
        // static int bump(): cnt = cnt + 1; return 1;  static int zero(): return 0;  void touch(int): nothing
        m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "bump", "()I", null, null);
        m.visitCode(); m.visitFieldInsn(GETSTATIC, "X", "cnt", "I"); m.visitInsn(ICONST_1); m.visitInsn(IADD);
        m.visitFieldInsn(PUTSTATIC, "X", "cnt", "I"); m.visitInsn(ICONST_1); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "zero", "()I", null, null);
        m.visitCode(); m.visitInsn(ICONST_0); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        m = cw.visitMethod(ACC_PUBLIC, "touch", "(I)V", null, null);
        m.visitCode(); m.visitInsn(RETURN); m.visitMaxs(0, 0); m.visitEnd();
        // static void callOrder(X x): x.touch(bump())            -- the argument is evaluated, then the null receiver throws
        m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "callOrder", "(LX;)V", null, null);
        m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitMethodInsn(INVOKESTATIC, "X", "bump", "()I", false);
        m.visitMethodInsn(INVOKEVIRTUAL, "X", "touch", "(I)V", false); m.visitInsn(RETURN); m.visitMaxs(0, 0); m.visitEnd();
        // static void putOrder(X x): x.fi = 1 / zero()           -- the division throws before the null receiver does
        m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "putOrder", "(LX;)V", null, null);
        m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitInsn(ICONST_1); m.visitMethodInsn(INVOKESTATIC, "X", "zero", "()I", false);
        m.visitInsn(IDIV); m.visitFieldInsn(PUTFIELD, "X", "fi", "I"); m.visitInsn(RETURN); m.visitMaxs(0, 0); m.visitEnd();
        // static int getNull(X x): return x.fi                  -- NullPointerException
        m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "getNull", "(LX;)I", null, null);
        m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitFieldInsn(GETFIELD, "X", "fi", "I"); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        // static int fresh(): X x = new X(); return x.fi + x.fB + x.fZ + x.fS + x.fC   -- every field of a new object is 0
        m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "fresh", "()I", null, null);
        m.visitCode();
        m.visitTypeInsn(NEW, "X"); m.visitInsn(DUP); m.visitMethodInsn(INVOKESPECIAL, "X", "<init>", "()V", false); m.visitVarInsn(ASTORE, 0);
        String[] fs = {"fi:I", "fB:B", "fZ:Z", "fS:S", "fC:C"};
        boolean first = true;
        for (String f : fs) {
            String[] p = f.split(":");
            m.visitVarInsn(ALOAD, 0); m.visitFieldInsn(GETFIELD, "X", p[0], p[1]);
            if (!first) m.visitInsn(IADD);
            first = false;
        }
        m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static String npe(Method m, Object arg) throws Exception {
        try { m.invoke(null, arg); return "returned"; }
        catch (InvocationTargetException e) { return e.getCause().getClass().getName(); }
    }

    public static void main(String[] a) throws Exception {
        byte[] b = build();
        ClassLoader l = new ClassLoader() { { } protected Class<?> findClass(String n) { return defineClass(n, b, 0, b.length); } };
        Class<?> c = l.loadClass("X");
        int[] vals = {0, 1, 2, 3, -1, 127, 128, 255, 256, 300, 32767, 32768, 65535, 65536, -129, -32769, Integer.MAX_VALUE, Integer.MIN_VALUE};
        int n = Integer.parseInt(a[0]);
        for (String k : new String[]{"Z", "B", "S", "C"}) {
            Method d = c.getMethod("drive" + k, int.class, int.class);
            StringBuilder sb = new StringBuilder("putfield/getfield " + k + ": ");
            for (int v : vals) sb.append(v).append("->").append((int) d.invoke(null, n, v)).append(' ');
            System.out.println(sb);
        }
        Class<?> x = c;
        Field cnt = x.getField("cnt");
        System.out.println("fresh object, every field: " + c.getMethod("fresh").invoke(null));
        cnt.setInt(null, 0);
        System.out.println("x.touch(bump()) with x == null: " + npe(c.getMethod("callOrder", c), null) + ", bump ran " + cnt.getInt(null) + " time(s)");
        System.out.println("x.fi = 1 / zero() with x == null: " + npe(c.getMethod("putOrder", c), null));
        System.out.println("return x.fi with x == null: " + npe(c.getMethod("getNull", c), null));
    }
}
