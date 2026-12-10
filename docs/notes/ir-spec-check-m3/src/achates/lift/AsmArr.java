package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

/** SCRATCH, M3-T1a: hand-assembled shapes of references that javac does not write (a null across a branch whose successors disagree). */
final class AsmArr {
    static Path write(java.util.function.Consumer<ClassWriter> body) throws Exception {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
            @Override
            protected String getCommonSuperClass(String a, String b) {
                return "java/lang/Object";
            }
        };
        cw.visit(V21, ACC_PUBLIC, "p/A", null, "java/lang/Object", null);
        body.accept(cw);
        cw.visitEnd();
        Path dir = Files.createTempDirectory("m3spec-asm");
        Files.createDirectories(dir.resolve("p"));
        Files.write(dir.resolve("p/A.class"), cw.toByteArray());
        return dir;
    }

    static MethodVisitor m(ClassWriter cw, String name, String desc) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        return mv;
    }

    static void end(MethodVisitor mv) {
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    /**
     * A null on the stack at the end of a block with two successors that disagree on its array type (L15): the block
     * {@code aconst_null; iload 1; ifeq L1} falls into L2 (where another path brings an {@code int[]}) and jumps to L1 (where
     * another path brings a {@code long[]}). With {@code twoKinds == false} both successors give {@code [I}.
     */
    static Path nullAcrossBranch(boolean twoKinds) throws Exception {
        return write(cw -> {
            MethodVisitor mv = m(cw, "m", "(II[I[J)I");
            Label p = new Label(), q = new Label(), l1 = new Label(), l2 = new Label(), end = new Label();
            mv.visitVarInsn(ILOAD, 0);
            mv.visitJumpInsn(IFEQ, p);
            mv.visitInsn(ACONST_NULL);
            mv.visitVarInsn(ILOAD, 1);
            mv.visitJumpInsn(IFEQ, l1);
            // L2 follows the branch directly: the fall arm
            mv.visitLabel(l2);
            mv.visitVarInsn(ASTORE, 4);
            mv.visitInsn(ICONST_1);
            mv.visitJumpInsn(GOTO, end);
            // P: the other path into L1 and L2
            mv.visitLabel(p);
            mv.visitVarInsn(ILOAD, 1);
            mv.visitJumpInsn(IFEQ, q);
            mv.visitVarInsn(ALOAD, twoKinds ? 3 : 2);
            mv.visitJumpInsn(GOTO, l1);
            mv.visitLabel(q);
            mv.visitVarInsn(ALOAD, 2);
            mv.visitJumpInsn(GOTO, l2);
            mv.visitLabel(l1);
            mv.visitVarInsn(ASTORE, 5);
            mv.visitInsn(ICONST_2);
            mv.visitLabel(end);
            mv.visitInsn(IRETURN);
            end(mv);
        });
    }

    public static void main(String[] args) throws Exception {
        for (boolean two : new boolean[] {true, false}) {
            Path dir = nullAcrossBranch(two);
            Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "assembler", null);
            System.out.println("== null across a branch, successors disagree=" + two + ": lifted " + run.lifted.size());
            if (System.getenv("PRINT") != null) {
                System.out.print(Json.write(run.doc));
            }
        }
    }
}
