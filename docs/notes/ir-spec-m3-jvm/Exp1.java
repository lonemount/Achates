import org.objectweb.asm.*;
import java.lang.reflect.*;
import java.util.*;
import static org.objectweb.asm.Opcodes.*;

/** E1: what the JVM does at ireturn for B/S/C/Z, at bastore/castore/sastore, baload on boolean[], multianewarray counts. */
public class Exp1 {
    static byte[] build() {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(V21, ACC_PUBLIC, "X", null, "java/lang/Object", null);
        String[] kinds = {"B", "S", "C", "Z"};
        for (String k : kinds) {
            MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "ret" + k, "(I)" + k, null, null);
            m.visitCode(); m.visitVarInsn(ILOAD, 0); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
            // caller: sees the invoker's stack value as an int; sums n calls
            m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "drive" + k, "(II)I", null, null);
            m.visitCode();
            Label top = new Label(), end = new Label();
            m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 2);           // acc
            m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 3);           // i
            m.visitLabel(top);
            m.visitVarInsn(ILOAD, 3); m.visitVarInsn(ILOAD, 0); m.visitJumpInsn(IF_ICMPGE, end);
            m.visitVarInsn(ILOAD, 1); m.visitMethodInsn(INVOKESTATIC, "X", "ret" + k, "(I)" + k, false);
            m.visitVarInsn(ISTORE, 2);                                   // acc := last result (as int)
            m.visitIincInsn(3, 1); m.visitJumpInsn(GOTO, top);
            m.visitLabel(end); m.visitVarInsn(ILOAD, 2); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        }
        // array stores / loads, through a driver that repeats n times
        String[][] arr = {{"B", "BASTORE", "BALOAD"}, {"Z", "BASTORE", "BALOAD"}, {"C", "CASTORE", "CALOAD"}, {"S", "SASTORE", "SALOAD"}};
        for (String[] a : arr) {
            String k = a[0]; int st = a[1].equals("BASTORE") ? BASTORE : a[1].equals("CASTORE") ? CASTORE : SASTORE;
            int ld = a[2].equals("BALOAD") ? BALOAD : a[2].equals("CALOAD") ? CALOAD : SALOAD;
            MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "st" + k, "(I)I", null, null);   // new T[1]; a[0] = v; return a[0]
            m.visitCode();
            m.visitInsn(ICONST_1);
            int T = k.equals("B") ? T_BYTE : k.equals("Z") ? T_BOOLEAN : k.equals("C") ? T_CHAR : T_SHORT;
            m.visitIntInsn(NEWARRAY, T); m.visitVarInsn(ASTORE, 1);
            m.visitVarInsn(ALOAD, 1); m.visitInsn(ICONST_0); m.visitVarInsn(ILOAD, 0); m.visitInsn(st);
            m.visitVarInsn(ALOAD, 1); m.visitInsn(ICONST_0); m.visitInsn(ld); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
            m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "drvSt" + k, "(II)I", null, null);
            m.visitCode(); Label top = new Label(), end = new Label();
            m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 2); m.visitInsn(ICONST_0); m.visitVarInsn(ISTORE, 3);
            m.visitLabel(top); m.visitVarInsn(ILOAD, 3); m.visitVarInsn(ILOAD, 0); m.visitJumpInsn(IF_ICMPGE, end);
            m.visitVarInsn(ILOAD, 1); m.visitMethodInsn(INVOKESTATIC, "X", "st" + k, "(I)I", false); m.visitVarInsn(ISTORE, 2);
            m.visitIincInsn(3, 1); m.visitJumpInsn(GOTO, top);
            m.visitLabel(end); m.visitVarInsn(ILOAD, 2); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        }
        // multi(II)I : new int[a][b] ; returns outer length (or throws)
        MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "multi", "(II)I", null, null);
        m.visitCode(); m.visitVarInsn(ILOAD, 0); m.visitVarInsn(ILOAD, 1); m.visitMultiANewArrayInsn("[[I", 2);
        m.visitInsn(ARRAYLENGTH); m.visitInsn(IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    public static void main(String[] a) throws Exception {
        byte[] b = build();
        ClassLoader l = new ClassLoader() { { } protected Class<?> findClass(String n) { return defineClass(n, b, 0, b.length); } };
        Class<?> c = l.loadClass("X");
        int[] vals = {0, 1, 2, 3, -1, 127, 128, 255, 256, 300, 32767, 32768, 65535, 65536, -129, -32769, Integer.MAX_VALUE, Integer.MIN_VALUE};
        int n = Integer.parseInt(a[0]);
        for (String k : new String[]{"B", "S", "C", "Z"}) {
            Method d = c.getMethod("drive" + k, int.class, int.class);
            StringBuilder sb = new StringBuilder("ireturn narrowing " + k + ": ");
            for (int v : vals) sb.append(v).append("->").append((int) d.invoke(null, n, v)).append(' ');
            System.out.println(sb);
        }
        for (String k : new String[]{"B", "Z", "C", "S"}) {
            Method d = c.getMethod("drvSt" + k, int.class, int.class);
            StringBuilder sb = new StringBuilder("store/load " + k + ": ");
            for (int v : vals) sb.append(v).append("->").append((int) d.invoke(null, n, v)).append(' ');
            System.out.println(sb);
        }
        Method mu = c.getMethod("multi", int.class, int.class);
        int[][] dims = {{0, -1}, {3, -1}, {-1, 0}, {-1, -1}, {0, 0}, {2, 0}, {2, 3}};
        for (int[] d : dims) {
            String r;
            try { r = "length " + mu.invoke(null, d[0], d[1]); }
            catch (InvocationTargetException e) { r = e.getCause().getClass().getName(); }
            System.out.println("multianewarray [" + d[0] + "][" + d[1] + "] -> " + r);
        }
    }
}
