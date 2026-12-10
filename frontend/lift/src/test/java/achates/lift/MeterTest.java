package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;

/**
 * J7 of M5-T2-f1 (docs/ir-spec.md L41): V(m) before the first analysis; A and H shared by a method's analyses, as the text counts
 * them; a memo never changes a count; a count past its limit is the tool's failure with the method's id and the limit's name.
 * The shapes at the limits themselves are {@link MeterLimitsTest}.
 */
@Tag("fast")
class MeterTest {
    /** The counts of a method's step 3 (the four analyses, in Lifter's order), on {@code world}. */
    record Counts(long a, long h) {}

    static Counts step3(World world, String id, byte[] bytes, String name) throws LiftFailure {
        ClassNode cn = ClassFiles.parse(id, bytes);
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals(name)).findFirst().orElseThrow();
        Code code = Code.read(id, bytes, mn);
        Meter meter = Meter.start(id, mn);
        try {
            var frames = TypeAnalysis.analyze(id, cn, mn, world);
            TypeAnalysis.crossCheck(id, cn, mn, frames, world);
            TypeRows.reasons(id, cn, mn, code, frames, world);
            if (world.objects()) {
                Refusal.staticArrayWrites(cn, mn, code, Statics::writes);
            }
            return new Counts(meter.values(), meter.walks());
        } finally {
            meter.stop();
        }
    }

    private static byte[] one() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V1_5, ACC_PUBLIC | ACC_SUPER, "p/T", null, "java/lang/Object", null);
        MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
        m.visitCode(); m.visitInsn(ICONST_1); m.visitInsn(IRETURN); m.visitMaxs(1, 0); m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    @Test void aCountsEachFrameOperationOnceAndEachInstruction() throws Exception {
        byte[] b = one();
        // L1's analysis on {iconst_1, ireturn} with L = 0 + 1: the initial frame made (1), its copy into frames[0] (1); at each
        // instruction the current frame copied (1) and the instruction executed (1); the copy into frames[1] (1): 7 in all.
        assertEquals(new Counts(7, 0), step3(World.m3(), "p.T#m()I", b, "m"));
        // in the world of M4 the exception walk adds its block's frame (1) and two instructions executed (2)
        World m4 = new World(ClassPath.ofClasses(Map.of("p.T", b)), true);
        assertEquals(new Counts(10, 0), step3(m4, "p.T#m()I", b, "m"));
    }

    /** {@code static int m()} with {@code locals} locals: {@code n} times {@code nop}, then {@code return 1}. */
    static byte[] slots(int n, int locals) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/W", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
        mv.visitCode();
        for (int i = 0; i < n; i++) { mv.visitInsn(NOP); }
        mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN); mv.visitMaxs(1, locals); mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    @Test void theSizeIsCheckedBeforeTheFirstAnalysis() throws Exception {
        // F1's slots shape just above V_L: (17,002 + 1)(2,000 + 1 + 1) = 34,040,006 > 2^25, a failure before any frame is made
        byte[] b = slots(17_000, 2_000);
        ClassNode cn = ClassFiles.parse("p.W", b);
        assertEquals(34_040_006L, Meter.size(cn.methods.get(0)));
        ClassPath cp = ClassPath.ofClasses(Map.of("p.W", b));
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            LiftFailure failure = assertThrows(LiftFailure.class,
                    () -> Lifter.liftBlocks(cp, List.of("p.W#m()I"), Ir.Compiler.assembler, false, dialect));
            assertEquals("p.W#m()I", failure.methodId());
            assertFalse(failure.internal(), "a limit of the text, not a crash");
            assertTrue(failure.getMessage().contains("J7: the method's size V(m) = (N + 1)(L + 1) = 34040006 passes V_L = 2^25"),
                    failure.getMessage());
        }
        // M1 has no nop (its scan refuses it, and no analysis runs): the same size of iconst_1, pop pairs, which M1 lets through
        ClassWriter pairs = new ClassWriter(0);
        pairs.visit(49, ACC_PUBLIC | ACC_SUPER, "p/W", null, "java/lang/Object", null);
        MethodVisitor pm = pairs.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
        pm.visitCode();
        for (int i = 0; i < 8_500; i++) { pm.visitInsn(ICONST_1); pm.visitInsn(POP); }
        pm.visitInsn(ICONST_1); pm.visitInsn(IRETURN); pm.visitMaxs(1, 2_000); pm.visitEnd();
        pairs.visitEnd();
        ClassPath m1Path = ClassPath.ofClasses(Map.of("p.W", pairs.toByteArray()));
        LiftFailure m1 = assertThrows(LiftFailure.class, () -> Lifter.lift(m1Path, List.of("p.W#m()I"), Ir.Compiler.assembler));
        assertTrue(m1.getMessage().contains("V(m) = (N + 1)(L + 1) = 34040006 passes V_L = 2^25"), m1.getMessage());
        // a method that steps 1 and 2 refuse is not measured: no analysis runs on it
        byte[] refused = slots(17_000, 2_000);
        ClassNode rn = ClassFiles.parse("p.W", refused);
        rn.methods.get(0).access |= ACC_SYNCHRONIZED;
        ClassWriter cw = new ClassWriter(0);
        rn.accept(cw);
        List<BlockForm.Method> out = Lifter.liftBlocks(ClassPath.ofClasses(Map.of("p.W", cw.toByteArray())), List.of("p.W#m()I"),
                Ir.Compiler.assembler);
        assertEquals("MONITOR", assertInstanceOf(BlockForm.Refused.class, out.get(0)).record().reasons().get(0).code());
    }

    /** {@code p.C0 <- p.C1 <- p.C2}, and {@code static int m(p.C2)} that casts its argument to {@code p.C0}. */
    static Map<String, byte[]> hierarchy() {
        Map<String, byte[]> classes = new java.util.TreeMap<>();
        String sup = "java/lang/Object";
        for (int i = 0; i < 3; i++) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/C" + i, null, sup, null);
            if (i == 2) {
                MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(Lp/C2;)I", null, null);
                m.visitCode(); m.visitVarInsn(ALOAD, 0); m.visitTypeInsn(CHECKCAST, "p/C0"); m.visitInsn(POP);
                m.visitInsn(ICONST_0); m.visitInsn(IRETURN); m.visitMaxs(1, 1); m.visitEnd();
            }
            cw.visitEnd();
            classes.put("p.C" + i, cw.toByteArray());
            sup = "p/C" + i;
        }
        return classes;
    }

    @Test void aMemoNeverChangesACount() throws Exception {
        Map<String, byte[]> classes = hierarchy();
        String id = "p.C2#m(Lp/C2;)I";
        Counts fresh = step3(new World(ClassPath.ofClasses(classes), true), id, classes.get("p.C2"), "m");
        assertTrue(fresh.h() > 0, "the cast's walks visit the hierarchy");
        // the same method again on the same world, whose memos now hold every walk's answer
        World warm = new World(ClassPath.ofClasses(classes), true);
        for (String c : List.of("p/C0", "p/C1", "p/C2")) {
            warm.objectClass(c);
            warm.modeledException(c);
        }
        assertEquals(fresh, step3(warm, id, classes.get("p.C2"), "m"));
        assertEquals(fresh, step3(warm, id, classes.get("p.C2"), "m"));
        // and the lifter's own outcome is the same whatever the run asked before (the cast cannot throw: lifted)
        ClassPath cp = ClassPath.ofClasses(classes);
        assertInstanceOf(BlockForm.Lifted.class, Lifter.liftBlocks(cp, List.of(id), Ir.Compiler.assembler).get(0));
    }

    @Test void aCountPastItsLimitIsTheToolsFailureWithTheMethodAndTheLimit() throws Exception {
        MethodNode small = ClassFiles.parse("p.T", one()).methods.get(0);
        Meter meter = Meter.start("p.T#m()I", small);
        try {
            meter.work(Meter.A_LIMIT);
            Meter.Exceeded a = assertThrows(Meter.Exceeded.class, () -> meter.work(1));
            assertEquals("p.T#m()I", a.failure.methodId());
            assertFalse(a.failure.internal());
            assertTrue(a.failure.getMessage().contains("J7: the method's analyses pass M_A = 2^30 (1073741825)"), a.failure.getMessage());
            Meter.visited(Meter.H_LIMIT);
            Meter.Exceeded h = assertThrows(Meter.Exceeded.class, () -> Meter.visited(1));
            assertTrue(h.failure.getMessage().contains("M_H = 2^24 classes (16777217)"), h.failure.getMessage());
            // ASM wraps what its interpreter throws; the limit's failure is found under any wrapping, never "does not verify"
            assertSame(h.failure, Meter.failure(new AnalyzerException(null, "Error at instruction 3", new RuntimeException(h))));
            assertNull(Meter.failure(new AnalyzerException(null, "a real one")));
        } finally {
            meter.stop();
        }
        // no meter outside a method's analyses: nothing counts, and no limit applies
        Meter.visited(Meter.H_LIMIT + 1);
        Meter.current().work(Meter.A_LIMIT + 1);
    }

    /**
     * {@code static int m()}: {@code sipush 1000; istore_1}, then {@code iload_i; istore_(i+1)} for i = 1 to k - 1, then {@code return 1}:
     * k int locals, each assigned once, the first from a constant that is out of range for Z and B and the others each from the one before.
     */
    static byte[] rangeChain(int k) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/K", null, "java/lang/Object", null);
        MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
        m.visitCode();
        m.visitIntInsn(SIPUSH, 1000); m.visitVarInsn(ISTORE, 1);
        for (int i = 1; i < k; i++) { m.visitVarInsn(ILOAD, i); m.visitVarInsn(ISTORE, i + 1); }
        m.visitInsn(ICONST_1); m.visitInsn(IRETURN); m.visitMaxs(1, k + 1); m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    @Test void theRangesFixpointCountsInA() throws Exception {
        // L19(d)'s greatest fixpoint takes a pass per local of the chain, each reading every assignment still in the set: superlinear in
        // N, so each node it reads counts one in A (J2's audit). For Z and B the constant is out of range: passes of k, k - 1, ..., 1
        // reads and an empty one, k(k + 1)/2 each; for S and C it is in range: one pass of k reads. In all k^2 + 3k.
        for (int k : List.of(20, 40)) {
            byte[] b = rangeChain(k);
            ClassPath cp = ClassPath.ofClasses(Map.of("p.K", b));
            BlockForm.Lifted body = assertInstanceOf(BlockForm.Lifted.class, Lifter.liftBlocks(cp, List.of("p.K#m()I"), Ir.Compiler.assembler).get(0));
            MethodNode mn = ClassFiles.parse("p.K", b).methods.get(0);
            Meter meter = Meter.start("p.K#m()I", mn);
            meter.stop(); // the ranges count into the method's meter itself, not into the thread's
            new CallRanges(new World(cp, true), body, meter);
            assertEquals((long) k * k + 3L * k, meter.values(), "k = " + k);
        }
    }

    @Test void theStructurersWorkCountsInTheMethodsA() throws Exception {
        // liftDocument runs the structurer with the method's meter again: what it counts (Lifter.countWork) adds to the method's A, and a
        // count past M_A is J7's failure with the method's id, however the structurer reports it (here wrapped in its own checked exception)
        ClassPath cp = ClassPath.ofClasses(Map.of("p.T", one()));
        final class Wrapped extends Exception {
            @java.io.Serial private static final long serialVersionUID = 1L;
            Wrapped(Throwable cause) { super(cause); }
        }
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.liftDocument(cp, List.of("p.T#m()I"), Ir.Compiler.assembler, false,
                (BlockForm.Lifted m) -> {
                    try {
                        Lifter.countWork(Meter.A_LIMIT);
                        throw new AssertionError("A holds the analyses' count too: one more than M_A - 10 fails");
                    } catch (RuntimeException e) {
                        throw new Wrapped(e);
                    }
                }));
        assertEquals("p.T#m()I", failure.methodId());
        assertFalse(failure.internal(), "a limit of the text, not a crash");
        assertTrue(failure.getMessage().contains("J7: the method's analyses pass M_A = 2^30 (1073741834)"), failure.getMessage());
        // the analyses' 10 of the world of M4 (aCountsEachFrameOperationOnceAndEachInstruction) and the structurer's 2^30
        // no meter outside a lift call, or on another thread: nothing is counted
        Lifter.countWork(Meter.A_LIMIT + 1);
        Ir.Document doc = Lifter.liftDocument(cp, List.of("p.T#m()I"), Ir.Compiler.assembler, false, (BlockForm.Lifted m) -> {
            Thread other = new Thread(() -> Lifter.countWork(Meter.A_LIMIT + 1));
            other.start();
            try { other.join(); } catch (InterruptedException e) { throw new AssertionError(e); }
            return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "1"), Optional.empty())));
        });
        assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
    }

    @Test void deferredRangesShareTheStructurersMeterOnlyAfterItsAcceptance() throws Exception {
        ClassPath cp = ClassPath.ofClasses(Map.of("p.K", rangeChain(20)));
        String id = "p.K#m()I";
        // The structurer fills this method's remaining A exactly. L19(d)'s first node then passes M_A,
        // and its deferred wrapper must preserve J7's failure rather than report an internal crash.
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.liftDocument(cp, List.of(id), Ir.Compiler.assembler, false,
                (BlockForm.Lifted m) -> {
                    Lifter.countWork(Meter.A_LIMIT - Meter.current().values());
                    return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(),
                            List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "1"), Optional.empty())));
                }));
        assertEquals(id, failure.methodId());
        assertFalse(failure.internal());
        assertTrue(failure.getMessage().contains("M_A = 2^30 (1073741825)"), failure.getMessage());
        // A caller that the structurer refuses gets no L19(d), even with no count left for it.
        Ir.Reason reason = new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(0), Optional.empty());
        Ir.Document refused = Lifter.liftDocument(cp, List.of(id), Ir.Compiler.assembler, false, (BlockForm.Lifted m) -> {
            Lifter.countWork(Meter.A_LIMIT - Meter.current().values());
            return new Ir.Refused(m.id(), m.compiler(), List.of(reason));
        });
        assertEquals(List.of(reason), assertInstanceOf(Ir.Refused.class, refused.methods().get(0)).reasons());
    }

    @Test void oneMeterAtATimeOnAThread() throws Exception {
        MethodNode small = ClassFiles.parse("p.T", one()).methods.get(0);
        Meter meter = Meter.start("p.T#m()I", small);
        try {
            assertThrows(IllegalStateException.class, () -> Meter.start("p.T#n()I", small));
        } finally {
            meter.stop();
        }
        Meter.start("p.T#n()I", small).stop();
        // a meter resumed for the structurer is one meter too
        Meter stopped = Meter.start("p.T#m()I", small);
        stopped.stop();
        Meter other = Meter.start("p.T#n()I", small);
        try {
            assertThrows(IllegalStateException.class, stopped::resume);
        } finally {
            other.stop();
        }
        stopped.resume();
        stopped.stop();
    }
}
