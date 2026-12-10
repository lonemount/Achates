import org.objectweb.asm.*;
import java.nio.file.*;
import static org.objectweb.asm.Opcodes.*;
/**
 * Facts 7 to 10 of docs/notes/ownership-m4.md (round 2 of M4-T3a): what the verifier lets a constructor do with `this` before and after its
 * initialization, assembled with ASM (no branches, so no frames). Needs the pinned asm jar; run in a fresh directory (it writes ./out):
 *   javac -cp asm.jar -d cls FactsInit.java && java -Xverify:all -cp asm.jar:cls FactsInit
 */
public class FactsInit {
    static ClassWriter cls(String name, String... fields) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(V17, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, name, null, "java/lang/Object", null);
        for (String f : fields) { String[] p = f.split(":"); cw.visitField(p[0].equals("final") ? ACC_FINAL : 0, p[1], p[2], null, null).visitEnd(); }
        return cw;
    }
    static MethodVisitor init(ClassWriter cw, String desc) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", desc, null, null); mv.visitCode(); return mv;
    }
    static void objInit(MethodVisitor mv) { mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); }
    static void end(MethodVisitor mv) { mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd(); }
    static Path out = Path.of("out");
    static void write(ClassWriter cw, String name) throws Exception { cw.visitEnd(); Path f = out.resolve(name + ".class"); Files.createDirectories(f.getParent()); Files.write(f, cw.toByteArray()); }
    static Class<?> load(java.net.URLClassLoader cl, String name) throws Exception { return Class.forName(name, true, cl); }
    static void verifies(java.net.URLClassLoader cl, String what, String name) {
        try { load(cl, name); System.out.println(what + ": verifies"); }
        catch (VerifyError e) { System.out.println(what + ": VerifyError (" + e.getMessage().split("\n")[0].replaceAll(" in class.*", "") + ")"); }
        catch (Throwable e) { System.out.println(what + ": " + e); }
    }
    public static void main(String[] args) throws Exception {
        // W: a holder with an Object field `o` and a field `pt` of type f/C5
        ClassWriter w = cls("f/W", "x:o:Ljava/lang/Object;", "x:pt:Lf/C5;"); MethodVisitor m = init(w, "()V"); objInit(m); end(m); write(w, "f/W");
        // C1: C1(W w) { w.o = this; super(); }  the receiver stored before its initialization
        ClassWriter c = cls("f/C1"); m = init(c, "(Lf/W;)V");
        m.visitVarInsn(ALOAD, 1); m.visitVarInsn(ALOAD, 0); m.visitFieldInsn(PUTFIELD, "f/W", "o", "Ljava/lang/Object;"); objInit(m); end(m); write(c, "f/C1");
        // C2: C2() { this(0); this(0); }  two initializations on one path
        c = cls("f/C2"); m = init(c, "(I)V"); objInit(m); end(m);
        m = init(c, "()V"); for (int i = 0; i < 2; i++) { m.visitVarInsn(ALOAD, 0); m.visitInsn(ICONST_0); m.visitMethodInsn(INVOKESPECIAL, "f/C2", "<init>", "(I)V", false); } end(m); write(c, "f/C2");
        // C3: C3() { this.x = 5; super(); }  a putfield of the class's own field before the initialization
        c = cls("f/C3", "final:x:I"); m = init(c, "()V"); m.visitVarInsn(ALOAD, 0); m.visitInsn(ICONST_5); m.visitFieldInsn(PUTFIELD, "f/C3", "x", "I"); objInit(m); end(m); write(c, "f/C3");
        // C4: C4() { id(this); super(); }  the receiver passed to a method before its initialization
        c = cls("f/C4"); m = c.visitMethod(ACC_STATIC, "id", "(Ljava/lang/Object;)Ljava/lang/Object;", null, null); m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitInsn(ARETURN); m.visitMaxs(0, 0); m.visitEnd();
        m = init(c, "()V"); m.visitVarInsn(ALOAD, 0); m.visitMethodInsn(INVOKESTATIC, "f/C4", "id", "(Ljava/lang/Object;)Ljava/lang/Object;", false); m.visitInsn(POP); objInit(m); end(m); write(c, "f/C4");
        // C5: final class with a final x; C5(int v, W w, long z) { super(); this.x = v; w.pt = this; }  (a leak after the field is assigned)
        //     C5(int v, W w) { this(v, w, 0L); this.x = 5; }  (a final field written after the callee leaked the receiver: verifiable)
        c = cls("f/C5", "final:x:I");
        m = init(c, "(ILf/W;J)V"); objInit(m);
        m.visitVarInsn(ALOAD, 0); m.visitVarInsn(ILOAD, 1); m.visitFieldInsn(PUTFIELD, "f/C5", "x", "I");
        m.visitVarInsn(ALOAD, 2); m.visitVarInsn(ALOAD, 0); m.visitFieldInsn(PUTFIELD, "f/W", "pt", "Lf/C5;"); end(m);
        m = init(c, "(ILf/W;)V"); m.visitVarInsn(ALOAD, 0); m.visitVarInsn(ILOAD, 1); m.visitVarInsn(ALOAD, 2); m.visitInsn(LCONST_0);
        m.visitMethodInsn(INVOKESPECIAL, "f/C5", "<init>", "(ILf/W;J)V", false);
        m.visitVarInsn(ALOAD, 0); m.visitInsn(ICONST_5); m.visitFieldInsn(PUTFIELD, "f/C5", "x", "I"); end(m); write(c, "f/C5");
        var cl = new java.net.URLClassLoader(new java.net.URL[]{out.toUri().toURL()}, null);
        verifies(cl, "7  C1 (the receiver stored into a field before the initialization)", "f.C1");
        verifies(cl, "8  C2 (two initializations on one path)", "f.C2");
        verifies(cl, "9a C3 (a putfield of the class's own final field before the initialization)", "f.C3");
        verifies(cl, "9b C4 (the receiver passed to a method before the initialization)", "f.C4");
        Class<?> W = load(cl, "f.W"), C5 = load(cl, "f.C5");
        Object wrap = W.getConstructor().newInstance();
        Object o = C5.getConstructor(int.class, W).newInstance(3, wrap);
        var fpt = W.getDeclaredField("pt"); fpt.setAccessible(true); var fx = C5.getDeclaredField("x"); fx.setAccessible(true);
        Object pt = fpt.get(wrap);
        System.out.println("10 C5(3, w) = this(3, w, 0L) that leaks this into w.pt, then this.x = 5: w.pt is the object " + (pt == o) + ", w.pt.x = " + fx.get(pt) + " (verifies and runs; the callee's copy at the leak would say 3)");
    }
}
