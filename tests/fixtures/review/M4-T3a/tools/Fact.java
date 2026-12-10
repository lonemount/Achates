import org.objectweb.asm.*;
import java.nio.file.*;
import static org.objectweb.asm.Opcodes.*;
/** Assembles review/Pt (final; final int x; Pt(I)V; Pt(Lreview/Pt;)V that writes o.x and this.x) and review/Wrap, then runs G.g. */
public class Fact {
    public static void main(String[] args) throws Exception {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(V17, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/Pt", null, "java/lang/Object", null);
        cw.visitField(ACC_FINAL, "x", "I", null, null).visitEnd();
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "(I)V", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitFieldInsn(PUTFIELD, "review/Pt", "x", "I"); mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        mv = cw.visitMethod(ACC_PUBLIC, "<init>", "(Lreview/Pt;)V", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        mv.visitVarInsn(ALOAD, 1); mv.visitIntInsn(BIPUSH, 7); mv.visitFieldInsn(PUTFIELD, "review/Pt", "x", "I");   // o.x = 7: a final field of another instance
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_0); mv.visitFieldInsn(PUTFIELD, "review/Pt", "x", "I");
        mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        // double write of this.x around a leak: Pt(Lreview/Wrap;)V { this.x = 1; w.pt = this; this.x = 2; }
        mv = cw.visitMethod(ACC_PUBLIC, "<init>", "(Lreview/Wrap;)V", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_1); mv.visitFieldInsn(PUTFIELD, "review/Pt", "x", "I");
        mv.visitVarInsn(ALOAD, 1); mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(PUTFIELD, "review/Wrap", "pt", "Lreview/Pt;");
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_2); mv.visitFieldInsn(PUTFIELD, "review/Pt", "x", "I");
        mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        cw.visitEnd();
        Files.createDirectories(Path.of("out/review")); Files.write(Path.of("out/review/Pt.class"), cw.toByteArray());
        ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        w.visit(V17, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/Wrap", null, "java/lang/Object", null);
        w.visitField(0, "pt", "Lreview/Pt;", null, null).visitEnd(); w.visitField(0, "n", "I", null, null).visitEnd();
        mv = w.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        w.visitEnd(); Files.write(Path.of("out/review/Wrap.class"), w.toByteArray());
        ClassWriter g = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        g.visit(V17, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/G", null, "java/lang/Object", null);
        // static int g(Wrap w, Pt p) { w.pt = p; new Pt(p); return w.pt.x; }
        mv = g.visitMethod(ACC_PUBLIC | ACC_STATIC, "g", "(Lreview/Wrap;Lreview/Pt;)I", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitFieldInsn(PUTFIELD, "review/Wrap", "pt", "Lreview/Pt;");
        mv.visitTypeInsn(NEW, "review/Pt"); mv.visitInsn(DUP); mv.visitVarInsn(ALOAD, 1); mv.visitMethodInsn(INVOKESPECIAL, "review/Pt", "<init>", "(Lreview/Pt;)V", false); mv.visitInsn(POP);
        mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "review/Wrap", "pt", "Lreview/Pt;"); mv.visitFieldInsn(GETFIELD, "review/Pt", "x", "I"); mv.visitInsn(IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        // static int h(Wrap w) { new Pt(w); return w.pt.x; }
        mv = g.visitMethod(ACC_PUBLIC | ACC_STATIC, "h", "(Lreview/Wrap;)I", null, null);
        mv.visitCode(); mv.visitTypeInsn(NEW, "review/Pt"); mv.visitInsn(DUP); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, "review/Pt", "<init>", "(Lreview/Wrap;)V", false); mv.visitInsn(POP);
        mv.visitVarInsn(ALOAD, 0); mv.visitFieldInsn(GETFIELD, "review/Wrap", "pt", "Lreview/Pt;"); mv.visitFieldInsn(GETFIELD, "review/Pt", "x", "I"); mv.visitInsn(IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        g.visitEnd(); Files.write(Path.of("out/review/G.class"), g.toByteArray());
        var cl = new java.net.URLClassLoader(new java.net.URL[]{Path.of("out").toUri().toURL()}, null);
        Class<?> P = cl.loadClass("review.Pt"), W = cl.loadClass("review.Wrap"), G = cl.loadClass("review.G");
        Object wrap = W.getConstructor().newInstance(); Object p = P.getConstructor(int.class).newInstance(3);
        System.out.println("g = " + G.getMethod("g", W, P).invoke(null, wrap, p) + " (JVM; the model says 3)");
        System.out.println("h = " + G.getMethod("h", W).invoke(null, W.getConstructor().newInstance()) + " (JVM; a copy at the leak says 1)");
    }
}
