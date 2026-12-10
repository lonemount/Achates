package achates.structure;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

/**
 * J1 of M5-T2-f1 ({@code docs/ir-spec.md} L41): the structurer that {@code Lifter.liftDocument} is given runs on the lift call's
 * analysis thread, in place, so that the stack J3 measures holds the whole call; called outside a lift, it runs on a thread of its
 * own. A failure's stack trace says where it was made.
 */
class AnalysisThreadTest {
    private static byte[] one() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V1_5, ACC_PUBLIC | ACC_SUPER, "p/T", null, "java/lang/Object", null);
        MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
        m.visitCode(); m.visitInsn(ICONST_1); m.visitInsn(IRETURN); m.visitMaxs(1, 0); m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    private static boolean madeInALift(Throwable t) {
        return Arrays.stream(t.getStackTrace()).anyMatch(f -> f.getClassName().equals("achates.lift.Lifter"));
    }

    /** A block form with no block: the structurer's Graph refuses it with a decided failure (InternalFailuresTest, S1). */
    private static BlockForm.Lifted empty(BlockForm.Lifted m) {
        return new BlockForm.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), List.of());
    }

    @Tag("fast")
    @Test void insideALiftTheStructurerRunsOnTheAnalysisThread() throws Exception {
        ClassPath cp = ClassPath.ofClasses(Map.of("p.T", one()));
        boolean[] on = new boolean[1];
        StructureFailure inLift = assertThrows(StructureFailure.class, () -> Lifter.liftDocument(cp, List.of("p.T#m()I"), Ir.Compiler.assembler, false,
                (BlockForm.Lifted m) -> {
                    on[0] = Lifter.onAnalysisThread();
                    return Structurer.structure(empty(m));
                }));
        assertTrue(on[0], "liftDocument calls its structurer on the analysis thread");
        assertFalse(inLift.internal());
        assertTrue(madeInALift(inLift), "made under the lifter's frames, on its thread: " + Arrays.toString(inLift.getStackTrace()));
        // outside a lift call the structurer has a thread of its own: the failure is made there
        assertFalse(Lifter.onAnalysisThread());
        BlockForm.Lifted alone = new BlockForm.Lifted("p.T#m()I", Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of());
        StructureFailure outside = assertThrows(StructureFailure.class, () -> Structurer.structure(alone));
        assertFalse(madeInALift(outside));
        assertTrue(Arrays.stream(outside.getStackTrace()).noneMatch(f -> f.getClassName().equals(AnalysisThreadTest.class.getName())),
                "made on the structurer's own thread, below no frame of this test");
    }

    @Tag("gate")
    @Test void theDeepestNestingStructuresInPlaceFromASmallCaller() throws Exception {
        // the deepest nesting of statements in 65,535 bytes of code (J3): iload_0; ifeq END as often as fits (ASM writes the far ones as
        // ifne +8; goto_w END), each test's continuing arm the rest of the code, so the ifs nest about 11,800 deep before outlining. The
        // lifter's caller is a thread of 256 KiB; the structurer runs on the analysis thread (S), not on a thread of its own.
        int n = 11_832;
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/F", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
        mv.visitCode();
        Label end = new Label();
        for (int i = 0; i < n; i++) { mv.visitVarInsn(ILOAD, 0); mv.visitJumpInsn(IFEQ, end); }
        mv.visitLabel(end); mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        cw.visitEnd();
        ClassPath cp = ClassPath.ofClasses(Map.of("p.F", cw.toByteArray()));
        Object[] result = new Object[1];
        Thread small = new Thread(null, () -> {
            try {
                result[0] = Lifter.liftDocument(cp, List.of("p.F#m(I)I"), Ir.Compiler.assembler, false, (BlockForm.Lifted m) -> {
                    if (!Lifter.onAnalysisThread()) { throw new AssertionError("not on the analysis thread"); }
                    return Structurer.structure(m);
                });
            } catch (Throwable t) {
                result[0] = t;
            }
        }, "small-caller", 256L * 1024, false);
        small.start();
        small.join();
        Ir.Document doc = assertInstanceOf(Ir.Document.class, result[0], () -> String.valueOf(result[0]));
        Ir.Lifted m = assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
        assertEquals(381, m.outlines().size(), "cut every 31 levels (13.6)");
    }
}
