package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;

/**
 * J2 (c) of M5-T2-f1 ({@code docs/ir-spec.md} L41): a walk whose depth the class path or the run sets is a work list, so its depth
 * costs no stack. Step 0's probe, a hierarchy and a call chain of 10,000, runs here on an analysis thread of 256 KiB, a thousandth of
 * S ({@link AnalysisThread#run(String, long, AnalysisThread.Work)}, the size J3 measures with), where a recursion of a frame per class
 * or per call would overflow.
 */
@Tag("gate")
class DeepWalksTest {
    private static final long SMALL = 256L * 1024;
    private static final int DEPTH = 10_000;

    private static <T> T onSmallStack(String id, AnalysisThread.Work<T, RuntimeException> work) throws Exception {
        return AnalysisThread.run(id, SMALL, work);
    }

    @Test void aCastUpAHierarchyOf10000IsAWorkList() throws Exception {
        // p.C0 <- p.C1 <- ... <- p.C9999; static int m(p.C9999) casts its argument to p.C0: L36's walk (World.assignable) climbs every class
        Map<String, byte[]> classes = new TreeMap<>();
        String sup = "java/lang/Object";
        for (int i = 0; i < DEPTH; i++) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/C" + i, null, sup, null);
            if (i == DEPTH - 1) {
                MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(Lp/C" + i + ";)I", null, null);
                m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitTypeInsn(CHECKCAST, "p/C0"); m.visitInsn(POP);
                m.visitInsn(ICONST_0); m.visitInsn(IRETURN); m.visitMaxs(1, 1); m.visitEnd();
            }
            cw.visitEnd();
            classes.put("p.C" + i, cw.toByteArray());
            sup = "p/C" + i;
        }
        String id = "p.C" + (DEPTH - 1) + "#m(Lp/C" + (DEPTH - 1) + ";)I";
        ClassPath cp = ClassPath.ofClasses(classes);
        // Step 3 (the analysis, its check and the cast's walk up all 10,000 classes) completes on the small stack; L12's link then
        // loads the 10,000 superclasses, past G4's W_L: a failure of the tool that the link decides, not an overflow.
        LiftFailure failure = assertThrows(LiftFailure.class, () -> onSmallStack(id, () -> Lifter.liftBlocks(cp, List.of(id), Ir.Compiler.assembler)));
        assertFalse(failure.internal(), failure::getMessage);
        assertTrue(failure.getMessage().contains("cannot be linked") && failure.getMessage().contains("W exceeds 65536"), failure.getMessage());
        for (Throwable t = failure; t != null; t = t.getCause()) {
            assertFalse(t instanceof StackOverflowError, failure::getMessage);
        }
    }

    @Test void aCallChainOf10000IsClosedAsAWorkList() throws Exception {
        // p.K0.m() calls p.K1.m(), ..., p.K9998.m() calls p.K9999.m(), which returns 1: 7.1's closure and M* over a chain of 10,000
        // callees. One class each, since Code.read checks a method's whole class file again (J2's audit: time in the class's size).
        Map<String, byte[]> classes = new TreeMap<>();
        for (int i = 0; i < DEPTH; i++) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/K" + i, null, "java/lang/Object", null);
            MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
            m.visitCode();
            if (i < DEPTH - 1) {
                m.visitMethodInsn(INVOKESTATIC, "p/K" + (i + 1), "m", "()I", false);
            } else {
                m.visitInsn(ICONST_1);
            }
            m.visitInsn(IRETURN); m.visitMaxs(1, 0); m.visitEnd();
            cw.visitEnd();
            classes.put("p.K" + i, cw.toByteArray());
        }
        ClassPath cp = ClassPath.ofClasses(classes);
        List<BlockForm.Method> out = onSmallStack("p.K0#m()I", () -> Lifter.liftBlocks(cp, List.of("p.K0#m()I"), Ir.Compiler.assembler, true));
        assertEquals(DEPTH, out.size());
        assertTrue(out.stream().allMatch(m -> m instanceof BlockForm.Lifted), "every method of the chain has a model");
    }
}
