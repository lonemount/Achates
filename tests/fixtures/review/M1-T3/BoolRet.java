// Reviewer program for M1-T3 (D10: the boolean boundary on HotSpot). See README.md next to this file.
//
// Not an `achates fixtures` fixture: it does not start with the `// achates-fixture` marker, so under
// tests/fixtures/review/ it is the reviewer's own file (docs/fixture-format.md section 1) and only
// run.sh reads it, with `java` in source-file mode and the JDK's internal ASM exported. It has no
// judged methods: it is a driver whose `main` assembles a class at run time and prints what HotSpot
// does with it. What a v2 header would say: source review (M1-T3); verdict ACCEPT; the evidence is the
// pinned text that run.sh compares (the "ret" lines must equal BoolRet.lean's, the "param" lines the
// text in run.sh) under the JIT, -Xint and C2 warmed; javac 21 only.
//
// Assembles, with the JDK's own copy of ASM (jdk.internal.org.objectweb.asm, exported on the
// command line), a class with
//   static boolean f(int x)  { iload 0; ireturn }        -- an int leaves as a Z return
//   static int     g(int x)  { iload 0; invokestatic f(I)Z; ireturn }   -- what the invoker gets
//   static int     h(boolean b) { iload 0; ireturn }      -- a Z parameter read as an int
//   static int     k(int x)  { iload 0; invokestatic h(Z)I; ireturn }   -- a raw int passed to Z
// and prints, for ints that are not 0 or 1, what f returns to reflection, what g receives, and
// what h sees in its Z parameter. The JVMS §6.5 ireturn rule (AND 1) is what Java.toBool does;
// no rule narrows a Z parameter, so h sees the raw int, which Java.ofBool cannot carry.
import jdk.internal.org.objectweb.asm.*;
import java.lang.invoke.*;

public class BoolRet {
    public static void main(String[] a) throws Throwable {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC, "Gen", null, "java/lang/Object", null);
        MethodVisitor f = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(I)Z", null, null);
        f.visitCode(); f.visitVarInsn(Opcodes.ILOAD, 0); f.visitInsn(Opcodes.IRETURN); f.visitMaxs(0, 0); f.visitEnd();
        MethodVisitor g = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "g", "(I)I", null, null);
        g.visitCode(); g.visitVarInsn(Opcodes.ILOAD, 0);
        g.visitMethodInsn(Opcodes.INVOKESTATIC, "Gen", "f", "(I)Z", false);
        g.visitInsn(Opcodes.IRETURN); g.visitMaxs(0, 0); g.visitEnd();
        MethodVisitor h = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "h", "(Z)I", null, null);
        h.visitCode(); h.visitVarInsn(Opcodes.ILOAD, 0); h.visitInsn(Opcodes.IRETURN); h.visitMaxs(0, 0); h.visitEnd();
        MethodVisitor k = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "k", "(I)I", null, null);
        k.visitCode(); k.visitVarInsn(Opcodes.ILOAD, 0);
        k.visitMethodInsn(Opcodes.INVOKESTATIC, "Gen", "h", "(Z)I", false);
        k.visitInsn(Opcodes.IRETURN); k.visitMaxs(0, 0); k.visitEnd();
        cw.visitEnd();
        Class<?> c = MethodHandles.lookup().defineClass(cw.toByteArray());
        MethodHandles.Lookup l = MethodHandles.lookup();
        MethodHandle mf = l.findStatic(c, "f", MethodType.methodType(boolean.class, int.class));
        MethodHandle mg = l.findStatic(c, "g", MethodType.methodType(int.class, int.class));
        MethodHandle mk = l.findStatic(c, "k", MethodType.methodType(int.class, int.class));
        int warm = a.length > 0 ? Integer.parseInt(a[0]) : 0;
        for (int i = 0; i < warm; i++) { mf.invoke(i); mg.invoke(i); mk.invoke(i); }
        int[] xs = {0, 1, 2, 3, -1, -2, 256, 257, 65536, 65537, 0x7fffffff, 0x80000000, 0x80000001};
        for (int x : xs) System.out.println("ret x=" + x + " f=" + (boolean) mf.invoke(x) + " g=" + (int) mg.invoke(x));
        for (int x : xs) System.out.println("param x=" + x + " h=" + (int) mk.invoke(x));
    }
}
