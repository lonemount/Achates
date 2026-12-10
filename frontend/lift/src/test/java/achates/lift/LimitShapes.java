package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

/**
 * F1's frames shape and the chain of locals (step 0's rounds 1 and 2 of M5-T2-f1, the reviewer's {@code Probe2f1} and
 * {@code Bound2f1}; docs/notes/m5-t2-f1-bound.md, section 3), written again for J7's module tests at its limits.
 */
final class LimitShapes {
    private LimitShapes() {}

    /** {@code public class name extends sup { public name() { super(); } }} at 65. */
    static byte[] plain(String name, String sup) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, sup, null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, sup, "<init>", "()V", false);
        mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** The id of the frames shape's method for {@code e} parameters and a chain of {@code h}. */
    static String framesId(int e, int h) {
        return "q.W#m(" + ("Lq/C" + h + ";").repeat(e) + ")I";
    }

    /**
     * F1's frames: the chain {@code q.C0 <- ... <- q.Ch} and {@code static int m(Ch p0, ..., Ch p(e-1))} of {@code f} times
     * {@code goto L; L:} with a frame whose e locals are C0, then {@code return 1}. The analysis has Ch in each local, and the check
     * walks from Ch to C0 for each local of each frame.
     */
    static Map<String, byte[]> frames(int f, int e, int h) {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        String prev = "java/lang/Object";
        for (int k = 0; k <= h; k++) {
            classes.put("q.C" + k, plain("q/C" + k, prev));
            prev = "q/C" + k;
        }
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(65, ACC_PUBLIC | ACC_SUPER, "q/W", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(" + ("Lq/C" + h + ";").repeat(e) + ")I", null, null);
        mv.visitCode();
        Object[] locals = new Object[e];
        Arrays.fill(locals, "q/C0");
        for (int i = 0; i < f; i++) {
            Label l = new Label();
            mv.visitJumpInsn(GOTO, l);
            mv.visitLabel(l);
            mv.visitFrame(F_NEW, e, locals, 0, new Object[0]);
        }
        mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        cw.visitEnd();
        classes.put("q.W", cw.toByteArray());
        return classes;
    }

    /**
     * The chain of locals: {@code static int m(int[] p0)} with l locals; locals 1 to l-1 are {@code aconst_null}; then a loop, with a
     * frame that types every local {@code [I}, that moves local k to k + 1 for k = l-2 down to 0; {@code aload 0; ifnonnull loop;
     * iconst_1; ireturn}. The merge at the loop's head turns one more local from null to {@code [I} on each pass: about l passes.
     */
    static byte[] chain(int l) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(65, ACC_PUBLIC | ACC_SUPER, "q/Chain", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "([I)I", null, null);
        mv.visitCode();
        for (int k = 1; k < l; k++) {
            mv.visitInsn(ACONST_NULL);
            mv.visitVarInsn(ASTORE, k);
        }
        Label loop = new Label();
        mv.visitLabel(loop);
        Object[] locals = new Object[l];
        Arrays.fill(locals, "[I");
        mv.visitFrame(F_NEW, l, locals, 0, new Object[0]);
        for (int k = l - 2; k >= 0; k--) {
            mv.visitVarInsn(ALOAD, k);
            mv.visitVarInsn(ASTORE, k + 1);
        }
        mv.visitVarInsn(ALOAD, 0);
        mv.visitJumpInsn(IFNONNULL, loop);
        mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
        mv.visitMaxs(1, l);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }
}
