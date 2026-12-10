package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.fixture.Compilers;
import achates.ir.Ir;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.CodeSource;
import java.security.ProtectionDomain;
import java.security.cert.Certificate;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BiFunction;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;

/**
 * M5-F3b-f3 step 1c: a caught crash never supplies a value on an acceptance path. The V2 tests read L38's flow where J6 of
 * M5-T2-f1 asks it, at step 3 beside the type rows; J6 replaces M5-F3b-f3's guard, which kept a failure of the flow at step 1
 * until L12 had linked the class.
 */
@Tag("fast")
class ValueSitesTest {
    private static final String ID = "p.T#f()I";
    @TempDir Path scratch;

    @Test void v1ACompletedWalkStillChecksTheLastInstructionOfEveryBlock() throws Exception {
        byte[] bytes = new Asm("p.T", true).method("f", "()V", m -> {
            Label next = new Label();
            m.visitTypeInsn(NEW, "java/lang/IllegalStateException");
            m.visitJumpInsn(GOTO, next);
            m.visitLabel(next); m.visitInsn(POP); m.visitInsn(RETURN);
        }).classes().get("p.T");
        String id = "p.T#f()V";
        ClassNode cn = ClassFiles.parse(id, bytes);
        MethodNode mn = cn.methods.get(0);
        Code code = Code.read(id, bytes, mn);
        World world = new World(ClassPath.ofClasses(Map.of("p.T", bytes)), true);
        world.adopt("p/T", bytes, cn);
        var frames = TypeAnalysis.analyze(id, cn, mn, world);
        TypeAnalysis.crossCheck(id, cn, mn, frames, world);
        List<Ir.Reason> rows = Exceptions.rows(id, cn, mn, code, frames, Flow.leaders(id, code), world);
        assertEquals(List.of(new Ir.Reason("UNSUPPORTED_INSN", java.util.Optional.of("goto"),
                java.util.Optional.of(code.offset[1]), java.util.Optional.empty())), rows);
    }

    @Test void v1EveryCaughtWalkThrowableIsInternalAndNoRowsReturn() throws Exception {
        byte[] bytes = new Asm("p.T").method("f", "()I", m -> {
            m.visitInsn(LCONST_0); m.visitInsn(POP2); m.visitInsn(ICONST_0); m.visitInsn(IRETURN);
        }).classes().get("p.T");
        for (String mode : List.of("runtime", "bounds", "checked")) {
            ClassNode cn = ClassFiles.parse(ID, bytes);
            MethodNode mn = cn.methods.get(0);
            Code code = Code.read(ID, bytes, mn);
            var frames = TypeAnalysis.analyze(ID, cn, mn, World.m3());
            boolean[] leaders = Flow.leaders(ID, code);
            RuntimeException thrown = new IllegalStateException("exception walk");
            if (mode.equals("bounds")) {
                code.insns[0] = new InsnNode(POP); // ASM's bounds exception; the preceding analysis already completed.
            } else if (mode.equals("checked")) {
                code.insns[1] = new InsnNode(DUP); // ASM's AnalyzerException for dup of a category-2 value.
            } else {
                code.insns[0] = new InsnNode(ICONST_0) {
                    @Override public int getOpcode() { throw thrown; }
                };
            }
            LiftFailure failure = assertThrows(LiftFailure.class,
                    () -> Exceptions.rows(ID, cn, mn, code, frames, leaders, World.m3()));
            assertTrue(failure.internal());
            if (mode.equals("bounds")) { assertInstanceOf(IndexOutOfBoundsException.class, failure.getCause()); }
            else if (mode.equals("checked")) { assertInstanceOf(AnalyzerException.class, failure.getCause()); }
            else { assertSame(thrown, failure.getCause()); }
            assertEquals(ID + ": internal error: " + failure.getCause(), failure.getMessage());
        }
    }

    private static byte[] staticRead(boolean refused, boolean badStack, boolean badOtherMethod) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V21, ACC_PUBLIC, "p/T", null, "java/lang/Object", null);
        cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, 7).visitEnd();
        var m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC | (refused ? ACC_SYNCHRONIZED : 0), "f", "()I", null, null);
        m.visitCode(); m.visitFieldInsn(GETSTATIC, "p/H", "F", "I"); m.visitInsn(IRETURN);
        m.visitMaxs(badStack ? 0 : 1, 0); m.visitEnd();
        if (badOtherMethod) {
            var bad = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "broken", "()I", null, null);
            bad.visitCode(); bad.visitInsn(IRETURN); bad.visitMaxs(1, 0); bad.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    private static List<?> candidates(byte[] bytes, BiFunction<String, MethodNode, Statics.Writes> flow) throws Exception {
        Asm holder = new Asm("p.H");
        holder.writer().visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, 7).visitEnd();
        ClassPath cp = ClassPath.ofClasses(Map.of("p.T", bytes, "p.H", holder.classes().get("p.H")));
        return Lifter.candidates(cp, List.of(ID), Ir.Compiler.assembler, false, new World(cp, true), flow);
    }

    private static Closure.Candidate<?> candidate(List<?> stages) throws Exception {
        assertEquals(1, stages.size());
        var accessor = stages.get(0).getClass().getDeclaredMethod("candidate");
        accessor.setAccessible(true);
        return (Closure.Candidate<?>) accessor.invoke(stages.get(0));
    }

    @Test void v2ACompletedFlowGivesItsRowAndTheScanAsksItNot() throws Exception {
        byte[] bytes = new Asm("p.T").method("f", "()I", m -> {
            m.visitFieldInsn(GETSTATIC, "p/T", "A", "[I");
            m.visitInsn(ICONST_0); m.visitInsn(ICONST_1); m.visitInsn(IASTORE);
            m.visitInsn(ICONST_0); m.visitInsn(IRETURN);
        }).classes().get("p.T");
        ClassNode cn = ClassFiles.parse(ID, bytes);
        MethodNode mn = cn.methods.get(0);
        Code code = Code.read(ID, bytes, mn);
        Statics.Writes writes = Statics.writes(cn.name, mn);
        assertNull(writes.failure());
        assertEquals(List.of(code.insns[3]), writes.instructions());
        assertEquals(List.of(new Ir.Reason("STATIC_ARRAY_WRITE", java.util.Optional.empty(),
                java.util.Optional.of(code.offset[3]), java.util.Optional.empty())), Refusal.staticArrayWrites(cn, mn, code, Statics::writes));
        // J6: step 1's scan does not ask the flow (here the unlinked getstatic is step 1's reason, and the method gets no other)
        List<Ir.Reason> rows = Refusal.reasons(cn, mn, code, Refusal.Subset.BLOCKS, new World(ClassPath.ofClasses(Map.of("p.T", bytes)), true));
        assertEquals(List.of(), rows.stream().filter(r -> r.code().equals("STATIC_ARRAY_WRITE")).toList());
        assertEquals(List.of("UNSUPPORTED_INSN"), rows.stream().map(Ir.Reason::code).toList());
    }

    @Test void v2TheFlowKeepsTheExactCaughtObjectWithItsEmptyRows() throws Exception {
        ClassNode cn = ClassFiles.parse(ID, staticRead(false, false, false));
        AssertionError thrown = new AssertionError("static flow");
        cn.methods.get(0).instructions = new InsnList() {
            @Override public int size() { throw thrown; }
        };
        Statics.Writes writes = Statics.writes(cn.name, cn.methods.get(0));
        assertEquals(List.of(), writes.instructions()); assertSame(thrown, writes.failure());
    }

    @Test void v2ARefusedMethodIsNotGivenTheFlow() throws Exception {
        byte[] bytes = staticRead(true, false, false);
        var before = candidate(candidates(bytes, Statics::writes));
        AtomicInteger calls = new AtomicInteger();
        AssertionError thrown = new AssertionError("static flow");
        var after = candidate(candidates(bytes, (owner, method) -> {
            calls.incrementAndGet(); return new Statics.Writes(List.of(), thrown);
        }));
        assertEquals(List.of("MONITOR"), before.reasons().stream().map(Ir.Reason::code).toList());
        assertEquals(before.reasons(), after.reasons()); assertNull(after.body()); assertEquals(0, calls.get());
    }

    @Test void v2AFlowCrashAtStep3IsInternalWithoutReadingItsTypeOrRerunning() throws Exception {
        byte[] bytes = staticRead(false, false, false);
        assertNotNull(candidate(candidates(bytes, Statics::writes)).body());
        for (Throwable thrown : List.of(new AnalyzerException(null, "checked flow"), new IllegalStateException("flow"),
                new AssertionError("flow"), new java.io.IOException("flow"))) {
            AtomicInteger calls = new AtomicInteger();
            LiftFailure failure = assertThrows(LiftFailure.class, () -> candidates(bytes, (owner, method) -> {
                calls.incrementAndGet(); return new Statics.Writes(List.of(), thrown);
            }));
            assertTrue(failure.internal()); assertSame(thrown, failure.getCause());
            assertEquals(ID + ": internal error: " + thrown, failure.getMessage()); assertEquals(1, calls.get());
        }
    }

    @Test void v2UnverifiableCodeKeepsTheRefusalOrTheAnalysisFailureByteForByte() throws Exception {
        byte[] refused = staticRead(true, true, false);
        ClassNode cn = ClassFiles.parse(ID, refused);
        assertNotNull(Statics.writes(cn.name, cn.methods.get(0)).failure()); // the actual flow reaches its catch.
        var before = candidate(candidates(refused, Statics::writes));
        AtomicInteger refusedCalls = new AtomicInteger();
        var after = candidate(candidates(refused, (owner, method) -> {
            refusedCalls.incrementAndGet(); return new Statics.Writes(List.of(), new AssertionError("kept"));
        }));
        assertEquals(before.reasons(), after.reasons()); assertNull(after.body()); assertEquals(0, refusedCalls.get());
        // Bad max_stack fails L10, the analysis, which J6 asks before the flow: the flow never runs.
        byte[] bytes = staticRead(false, true, false);
        LiftFailure original = assertThrows(LiftFailure.class, () -> candidates(bytes, Statics::writes));
        AtomicInteger calls = new AtomicInteger();
        Throwable kept = new AssertionError("must not replace the earlier failure");
        LiftFailure current = assertThrows(LiftFailure.class, () -> candidates(bytes, (owner, method) -> {
            calls.incrementAndGet(); return new Statics.Writes(List.of(), kept);
        }));
        assertEquals(original.methodId(), current.methodId()); assertEquals(original.getMessage(), current.getMessage());
        assertEquals(original.internal(), current.internal()); assertEquals(original.getCause().getClass(), current.getCause().getClass());
        assertNotSame(kept, current.getCause()); assertEquals(0, calls.get());
    }

    @Test void v2AFlowCrashAtStep3PrecedesL12sLink() throws Exception {
        // The unrelated invalid method fails L12's class link; the actual flow completes on f, so L12's failure is the run's.
        byte[] bytes = staticRead(false, false, true);
        LiftFailure original = assertThrows(LiftFailure.class, () -> candidates(bytes, Statics::writes));
        assertFalse(original.internal(), original.getMessage());
        // J6: a failure of the flow is the crash form where it is caught, at step 3, before L12 is asked.
        AtomicInteger calls = new AtomicInteger();
        Throwable thrown = new AssertionError("flow");
        LiftFailure current = assertThrows(LiftFailure.class, () -> candidates(bytes, (owner, method) -> {
            calls.incrementAndGet(); return new Statics.Writes(List.of(), thrown);
        }));
        assertTrue(current.internal()); assertSame(thrown, current.getCause()); assertEquals(1, calls.get());
        assertEquals(ID + ": internal error: " + thrown, current.getMessage());
    }

    @Test void j6AWriteThroughAnExtractedConstantIsARowOfStep3() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.K", """
                package p;
                public class K {
                    static final int[] A = {1, 2, 3};
                    public static void put(int i) { A[i] = 1; }
                    public static void viaLocal(int i) { int[] a = A; a[i] = 2; }
                    public static int read(int i) { return A[i]; }
                    public static synchronized void refused(int i) { A[i] = 1; }
                }
                """);
        // steps 1 and 2 let these through (the getstatic is an extracted constant's), and step 3's flow finds the store
        assertEquals(List.of("STATIC_ARRAY_WRITE"), ConstantsTest.reasons(ConstantsTest.document(classes, "p.K#put(I)V"), "p.K#put(I)V"));
        assertEquals(List.of("STATIC_ARRAY_WRITE"), ConstantsTest.reasons(ConstantsTest.document(classes, "p.K#viaLocal(I)V"), "p.K#viaLocal(I)V"));
        assertInstanceOf(Ir.Lifted.class, ConstantsTest.document(classes, "p.K#read(I)I").methods().get(0));
        // a method that step 1 refuses is not given the flow: its record keeps step 1's reason alone
        assertEquals(List.of("MONITOR"), ConstantsTest.reasons(ConstantsTest.document(classes, "p.K#refused(I)V"), "p.K#refused(I)V"));
    }

    @Test void v3ThePinIsTheSameRegularFileTheCompilersUse() {
        assertEquals(java.util.Optional.of(Compilers.kotlinStdlib()), ClassPath.pinnedKotlinStdlib());
        assertTrue(Files.isRegularFile(ClassPath.pinnedKotlinStdlib().orElseThrow()));
    }

    @Test void v3MissingUnitAndLoaderThrowablesGiveTheToolErrorWithTheCause() {
        IllegalStateException absent = assertThrows(IllegalStateException.class, () -> KotlinPin.pinnedKotlinStdlib(new ClassLoader(null) {}));
        assertInstanceOf(ClassNotFoundException.class, absent.getCause());
        for (Throwable thrown : List.of(new LinkageError("loader"), new AssertionError("loader"), new IllegalStateException("loader"))) {
            ClassLoader loader = new ClassLoader(null) {
                @Override protected Class<?> findClass(String name) {
                    if (thrown instanceof Error error) { throw error; }
                    throw (RuntimeException) thrown;
                }
            };
            IllegalStateException failure = assertThrows(IllegalStateException.class, () -> KotlinPin.pinnedKotlinStdlib(loader));
            assertSame(thrown, failure.getCause());
        }
    }

    private static ClassLoader unitLoader(CodeSource source) {
        byte[] unit = new Asm("kotlin.Unit").classes().get("kotlin.Unit");
        return new ClassLoader(null) {
            @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
                if (!name.equals("kotlin.Unit")) { throw new ClassNotFoundException(name); }
                return defineClass(name, unit, 0, unit.length, new ProtectionDomain(source, null));
            }
        };
    }

    @Test void v3MissingCodeSourceOrLocationAndNonFileLocationsNeverGiveAnEmptyPin() throws Exception {
        IllegalStateException noSource = assertThrows(IllegalStateException.class, () -> KotlinPin.pinnedKotlinStdlib(unitLoader(null)));
        assertInstanceOf(IllegalStateException.class, noSource.getCause());
        for (URL url : java.util.Arrays.asList(null, java.net.URI.create("https://example.invalid/kotlin.jar").toURL(),
                scratch.toUri().toURL(), scratch.resolve("missing.jar").toUri().toURL())) {
            IllegalStateException failure = assertThrows(IllegalStateException.class,
                    () -> KotlinPin.pinnedKotlinStdlib(unitLoader(new CodeSource(url, (Certificate[]) null))));
            assertNotNull(failure.getCause()); assertFalse(failure.getCause() instanceof java.io.IOException);
        }
    }
}
