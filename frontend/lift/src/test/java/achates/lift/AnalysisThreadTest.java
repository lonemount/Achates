package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/**
 * J1 of M5-T2-f1 (docs/ir-spec.md L41): every public entry runs its work on an analysis thread of its own and waits for it with no
 * limit; an entry called there runs where it is; what the work throws comes back unchanged, but a VirtualMachineError, which is
 * the tool's with the entry's id (J4); an interrupted wait is the tool's. The VM errors here are thrown objects, not the JVM's
 * own: the cases that make the JVM fail run in a child JVM ({@link AnalysisChildTest}, T2-N3).
 */
@Tag("fast")
class AnalysisThreadTest {
    private static final class Checked extends Exception {
        @java.io.Serial private static final long serialVersionUID = 1L;
        Checked() { super("the structurer's"); }
    }

    @Test void aNestedEntryRunsOnTheThreadItIsOn() throws Exception {
        assertFalse(AnalysisThread.onAnalysisThread());
        Thread caller = Thread.currentThread();
        Thread[] seen = new Thread[2];
        AnalysisThread.run("p.A#f()I", () -> {
            seen[0] = Thread.currentThread();
            assertTrue(AnalysisThread.onAnalysisThread());
            return AnalysisThread.run("p.A#g()I", () -> seen[1] = Thread.currentThread());
        });
        assertNotSame(caller, seen[0]);
        assertSame(seen[0], seen[1]);
        assertFalse(seen[0].isAlive(), "joined");
    }

    @Test void whatTheWorkThrowsComesBackUnchanged() {
        List<Throwable> thrown = List.of(new EntryException("usage"), new LiftFailure("p.A#f()I", "decided"),
                LiftFailure.internal("p.A#f()I", "crash", null), new IOException("io"), new IllegalStateException("runtime"),
                new AssertionError("error"), new LinkageError("linkage"), new Checked());
        for (Throwable t : thrown) {
            Throwable back = assertThrows(Throwable.class, () -> AnalysisThread.<Object, Checked>run("p.A#f()I", () -> {
                if (t instanceof EntryException e) { throw e; }
                if (t instanceof LiftFailure e) { throw e; }
                if (t instanceof IOException e) { throw e; }
                if (t instanceof RuntimeException e) { throw e; }
                if (t instanceof Error e) { throw e; }
                throw (Checked) t;
            }));
            assertSame(t, back, t.toString());
        }
        assertEquals("value", assertDoesNotThrow(() -> AnalysisThread.run("p.A#f()I", () -> "value")));
    }

    @Test void aVmErrorOfTheWorkIsTheToolsWithTheEntrysId() {
        for (VirtualMachineError e : List.of(new StackOverflowError(), new OutOfMemoryError("planted"), new InternalError("planted"),
                new UnknownError("planted"))) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> AnalysisThread.run("p.A#f()I", () -> { throw e; }));
            assertTrue(failure.internal());
            assertEquals("p.A#f()I", failure.methodId());
            assertSame(e, failure.getCause());
        }
    }

    @Test void anInterruptedCallerGetsTheToolsFailureAndKeepsItsInterrupt() {
        boolean[] ran = {false};
        Thread.currentThread().interrupt();
        try {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> AnalysisThread.run("p.A#f()I", () -> ran[0] = true));
            assertTrue(failure.internal());
            assertEquals("p.A#f()I", failure.methodId());
            assertInstanceOf(InterruptedException.class, failure.getCause());
            assertTrue(Thread.currentThread().isInterrupted(), "the caller's interrupt status is kept");
            assertFalse(ran[0], "no work starts for an interrupted caller");
        } finally {
            Thread.interrupted();
        }
    }

    @Test void noInheritableThreadLocalReachesTheWork() throws Exception {
        InheritableThreadLocal<String> local = new InheritableThreadLocal<>();
        local.set("caller");
        try {
            assertNull(AnalysisThread.run("p.A#f()I", local::get));
        } finally {
            local.remove();
        }
    }

    @Test void theRunIsNamedByItsLeastEntry() {
        assertEquals("p.A#a()I", AnalysisThread.label(List.of("p.B#b()I", "p.A#a()I")));
        assertEquals("(no entry)", AnalysisThread.label(List.of()));
    }

    /** A static {@code f()I} returning 0, in {@code p.T}. */
    private static byte[] plain() {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V1_5, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/T", null, "java/lang/Object", null);
        var m = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
        m.visitCode(); m.visitInsn(Opcodes.ICONST_0); m.visitInsn(Opcodes.IRETURN); m.visitMaxs(0, 0); m.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** A class path that records whether each question was asked on an analysis thread, and on which. */
    private static final class Watched implements ClassPath {
        final ClassPath inner = ClassPath.ofClasses(Map.of("p.T", plain()));
        final List<Thread> threads = new ArrayList<>();
        final List<Boolean> analysis = new ArrayList<>();

        private synchronized void seen() {
            threads.add(Thread.currentThread());
            analysis.add(AnalysisThread.onAnalysisThread());
        }

        @Override public Optional<byte[]> find(String binaryName) throws IOException { seen(); return inner.find(binaryName); }
        @Override public Set<String> classes() throws IOException { seen(); return inner.classes(); }
        @Override public boolean platform(String binaryName) throws IOException { seen(); return inner.platform(binaryName); }
    }

    private static void assertOnOneAnalysisThread(String entry, Watched cp) {
        assertFalse(cp.threads.isEmpty(), entry);
        assertTrue(cp.analysis.stream().allMatch(b -> b), entry + ": every question on an analysis thread");
        assertEquals(1, cp.threads.stream().distinct().count(), entry + ": one thread for the call");
        assertNotSame(Thread.currentThread(), cp.threads.get(0), entry);
    }

    @Test void everyPublicEntryRunsOnAnAnalysisThreadOfItsOwn() throws Exception {
        List<String> f = List.of("p.T#f()I");
        Watched methods = new Watched();
        Lifter.methods(methods, "p.T");
        assertOnOneAnalysisThread("methods", methods);
        Watched lift = new Watched();
        Lifter.lift(lift, f, Ir.Compiler.assembler);
        assertOnOneAnalysisThread("lift", lift);
        Watched blocks = new Watched();
        Lifter.liftBlocks(blocks, f, Ir.Compiler.assembler);
        assertOnOneAnalysisThread("liftBlocks", blocks);
        Watched closure = new Watched();
        Lifter.liftBlocks(closure, f, Ir.Compiler.assembler, true);
        assertOnOneAnalysisThread("liftBlocks closure", closure);
        Watched m3 = new Watched();
        Lifter.liftBlocks(m3, f, Ir.Compiler.assembler, false, Lifter.Dialect.M3);
        assertOnOneAnalysisThread("liftBlocks M3", m3);
        // the structurer runs on the call's analysis thread, and an entry it calls runs there too (a nested entry)
        Watched document = new Watched();
        Thread[] structurer = new Thread[1];
        Ir.Document doc = Lifter.liftDocument(document, f, Ir.Compiler.assembler, false, m -> {
            structurer[0] = Thread.currentThread();
            try {
                Lifter.methods(document, "p.T");
            } catch (EntryException | LiftFailure | IOException e) {
                throw new AssertionError(e);
            }
            return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().getFirst().statements());
        });
        assertInstanceOf(Ir.Lifted.class, doc.methods().get(0));
        assertOnOneAnalysisThread("liftDocument", document);
        assertSame(document.threads.get(0), structurer[0]);
        Watched m4 = new Watched();
        Lifter.liftDocument(m4, f, Ir.Compiler.assembler, true,
                m -> new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().getFirst().statements()),
                Lifter.Dialect.M4);
        assertOnOneAnalysisThread("liftDocument M4", m4);
    }

    @Test void theStructurersOwnExceptionComesBack() {
        Checked planted = new Checked();
        Checked back = assertThrows(Checked.class, () -> Lifter.liftDocument(ClassPath.ofClasses(Map.of("p.T", plain())), List.of("p.T#f()I"),
                Ir.Compiler.assembler, false, m -> { throw planted; }));
        assertSame(planted, back);
    }
}
