package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import achates.ir.IrError;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.CountDownLatch;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ByteVector;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/** M5-F3b-f3: checks keep their messages; a crash cannot become a decided failure or a refusal. */
@Tag("fast")
class InternalFailuresTest {
    private static final String ID = "p.T#f()I";
    @TempDir Path scratch;

    @Test void theFactoryAloneChangesTheForm() {
        Throwable cause = new IllegalStateException("tool");
        LiftFailure decided = new LiftFailure(ID, "message", cause);
        LiftFailure crash = LiftFailure.internal(ID, "message", cause);
        assertFalse(decided.internal());
        assertFalse(new LiftFailure(ID, "message").internal());
        assertTrue(crash.internal());
        assertEquals(decided.getMessage(), crash.getMessage());
        assertEquals(decided.methodId(), crash.methodId());
        assertSame(cause, crash.getCause());
    }

    private static byte[] bytes() {
        return new Asm("p.T").method("f", "()I", m -> { m.visitInsn(ICONST_0); m.visitInsn(IRETURN); }).classes().get("p.T");
    }

    @Test void l1CfChecksAreDecidedAndAnAsmVersionExceptionIsInternal() {
        Asm duplicate = new Asm("p.T");
        duplicate.writer().visitField(ACC_STATIC, "x", "I", null, null).visitEnd();
        duplicate.writer().visitField(ACC_STATIC, "x", "I", null, null).visitEnd();
        LiftFailure cf = assertThrows(LiftFailure.class, () -> ClassFiles.reader(ID, duplicate.classes().get("p.T")));
        assertFalse(cf.internal());
        assertTrue(cf.getMessage().contains("CF2: duplicate field x:I"));
        byte[] future = bytes();
        future[6] = (byte) 0x7f;
        future[7] = (byte) 0xff;
        LiftFailure asm = assertThrows(LiftFailure.class, () -> ClassFiles.reader(ID, future));
        assertTrue(asm.internal());
        assertTrue(asm.getMessage().contains("Unsupported class file major version"));
    }

    private static Attribute payload(String name, boolean code, byte[] contents) {
        return new Attribute(name) {
            @Override public boolean isCodeAttribute() { return code; }
            @Override protected ByteVector write(ClassWriter writer, byte[] bytecode, int length, int stack, int locals) {
                return new ByteVector().putByteArray(contents, 0, contents.length);
            }
        };
    }

    @Test void l2AnAsmPayloadCrashAfterCfAcceptanceIsInternal() throws Exception {
        Asm asm = new Asm("p.T");
        // Annotation payloads are now walked by CF5; use a payload that remains ASM's to read.
        asm.writer().visitAttribute(payload("InnerClasses", false, new byte[] {0, 1}));
        byte[] b = asm.classes().get("p.T");
        ClassFiles.reader(ID, b); // CF ignores this payload, as specified.
        LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.parse(ID, b));
        assertTrue(failure.internal());
        assertTrue(failure.getMessage().startsWith(ID + ": the class file cannot be read: "));
    }

    @Test void l3TheUncheckedMetadataBoundsAreExplicitDecisions() throws Exception {
        Asm asm = new Asm("p.T").method("f", "()I", m -> {
            m.visitInsn(ICONST_0); m.visitInsn(IRETURN);
            m.visitAttribute(payload("LineNumberTable", true, new byte[] {(byte) 0xff, (byte) 0xff}));
        });
        byte[] b = asm.classes().get("p.T");
        ClassFiles.reader(ID, b);
        MethodNode method = ClassFiles.parse(ID, bytes()).methods.get(0);
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Code.read(ID, b, method));
        assertFalse(failure.internal());
        assertEquals(ID + ": the Code attribute is cut short or its lengths are inconsistent", failure.getMessage());
    }

    @Test void l3AnIndexExceptionOfTheToolIsInternal() throws Exception {
        byte[] b = bytes();
        MethodNode method = ClassFiles.parse(ID, b).methods.get(0);
        method.instructions = new InsnList() {
            @Override public int size() { throw new IndexOutOfBoundsException("tool index"); }
        };
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Code.read(ID, b, method));
        assertTrue(failure.internal());
        assertEquals(ID + ": the Code attribute is cut short or its lengths are inconsistent", failure.getMessage());
    }

    private static Ir.Document doc() {
        return new Ir.Document(List.of(new Ir.Lifted(ID, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty())))));
    }

    @Test void l7ReturnedValidatorErrorsAreDecidedAndThrownErrorsAreInternal() {
        IrError error = new IrError("V-TYPE-1", ID, "/methods/0", "check");
        assertFalse(assertThrows(LiftFailure.class, () -> Lifter.validate(doc(), d -> List.of(error))).internal());
        RuntimeException thrown = new IllegalStateException("writer");
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.validate(doc(), d -> { throw thrown; }));
        assertTrue(failure.internal());
        assertSame(thrown, failure.getCause());
    }

    @Test void l8ACrashDuringCulpritSelectionCannotMarkTheReturnedErrorDecided() {
        Ir.Document pair = new Ir.Document(List.of(doc().methods().get(0), doc().methods().get(0)));
        IrError error = new IrError("V-SYN-1", "-", "", "whole document");
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.validate(pair, d -> {
            if (d.methods().size() == 1) { throw new IllegalStateException("solo check"); }
            return List.of(error);
        }));
        assertTrue(failure.internal());
        assertEquals(ID, failure.methodId());
        assertEquals(ID + ": the lifted document is invalid (a bug of the lifter): " + error, failure.getMessage());
    }

    @Test void l9AndL10OnlyAnalyzerExceptionChainsAreDecided() {
        AnalyzerException check = new AnalyzerException(null, "check");
        assertTrue(TypeAnalysis.decidedAnalysis(check));
        assertTrue(TypeAnalysis.decidedAnalysis(new AnalyzerException(null, "wrapped check", check)));
        for (Throwable crash : List.of(new IllegalStateException(), new AssertionError(), new StackOverflowError())) {
            assertFalse(TypeAnalysis.decidedAnalysis(new AnalyzerException(null, "wrapped crash", crash)));
        }
        AnalyzerException cycle = new AnalyzerException(null, "cycle");
        cycle.initCause(check);
        check.initCause(cycle);
        assertFalse(TypeAnalysis.decidedAnalysis(cycle));
        AnalyzerException suppressedVm = new AnalyzerException(null, "check with VM failure");
        suppressedVm.addSuppressed(new StackOverflowError());
        assertFalse(TypeAnalysis.decidedAnalysis(suppressedVm));
    }

    private static byte[] badDup() {
        return new Asm("p.T").method("f", "()J", m -> {
            m.visitInsn(LCONST_0); m.visitInsn(DUP); m.visitInsn(POP2); m.visitInsn(LRETURN);
        }).classes().get("p.T");
    }

    @Test void l10AsmPreservesChecksAndWrapsItsOwnBoundsCrashes() throws Exception {
        ClassNode bad = ClassFiles.parse(ID, badDup());
        assertFalse(assertThrows(LiftFailure.class, () -> TypeAnalysis.analyze(ID, bad, bad.methods.get(0), World.m3())).internal());
        ClassNode sound = ClassFiles.parse(ID, bytes());
        sound.methods.get(0).maxStack = 0;
        LiftFailure failure = assertThrows(LiftFailure.class, () -> TypeAnalysis.analyze(ID, sound, sound.methods.get(0), World.m3()));
        assertTrue(failure.internal());
        assertInstanceOf(AnalyzerException.class, failure.getCause());
        assertInstanceOf(IndexOutOfBoundsException.class, failure.getCause().getCause());
    }

    @Test void l10WorldFailureKeepsBothFormsIncludingAnAlreadyInternalVmFailure() throws Exception {
        Class<?> carrierType = java.util.Arrays.stream(TypeAnalysis.class.getDeclaredClasses())
                .filter(c -> c.getSimpleName().equals("WorldFailure")).findFirst().orElseThrow();
        var constructor = carrierType.getDeclaredConstructor(LiftFailure.class); constructor.setAccessible(true);
        for (LiftFailure original : List.of(new LiftFailure(ID, "world check"),
                LiftFailure.internal(ID, "world tool", new IllegalStateException()),
                LiftFailure.internal(ID, "world VM", new StackOverflowError()))) {
            RuntimeException carrier = (RuntimeException) constructor.newInstance(original);
            ClassNode cn = ClassFiles.parse(ID, bytes());
            cn.methods.get(0).instructions = new InsnList() {
                @Override public int size() { return 1; }
                @Override public org.objectweb.asm.tree.AbstractInsnNode get(int index) { throw carrier; }
            };
            LiftFailure failure = assertThrows(LiftFailure.class, () -> TypeAnalysis.analyze(ID, cn, cn.methods.get(0), World.m3()));
            assertSame(original, failure);
        }
    }

    @Test void l9FrameExecuteDoesNotWrapItsBoundsCrashes() throws Exception {
        byte[] b = badDup();
        ClassNode cn = ClassFiles.parse(ID, b);
        Code code = Code.read(ID, b, cn.methods.get(0));
        Method target = TypeRows.class.getDeclaredMethod("endsWithDisagreeingNull", String.class, TypeAnalysis.Verifier.class,
                Code.class, Frame[].class, int.class, World.class);
        target.setAccessible(true);
        Frame<BasicValue> stack = new Frame<>(0, 2);
        stack.push(BasicValue.LONG_VALUE);
        Frame<?>[] frames = new Frame<?>[cn.methods.get(0).instructions.size()];
        frames[code.listIndex[1]] = stack;
        InvocationTargetException check = assertThrows(InvocationTargetException.class, () -> target.invoke(null, ID,
                new TypeAnalysis.Verifier(Type.getObjectType("p/T"), World.m3()), code, frames, 1, World.m3()));
        assertFalse(assertInstanceOf(LiftFailure.class, check.getCause()).internal());
        frames[code.listIndex[1]] = new Frame<BasicValue>(0, 2);
        InvocationTargetException crash = assertThrows(InvocationTargetException.class, () -> target.invoke(null, ID,
                new TypeAnalysis.Verifier(Type.getObjectType("p/T"), World.m3()), code, frames, 1, World.m3()));
        assertTrue(assertInstanceOf(LiftFailure.class, crash.getCause()).internal());
    }

    @Test void l11RetainedMeasurementProblemsKeepTheirOrigin() throws Exception {
        Field measured = ConstantExtraction.class.getDeclaredField("measured");
        Field problem = ConstantExtraction.class.getDeclaredField("problem");
        measured.setAccessible(true); problem.setAccessible(true);
        Object oldMeasured = measured.get(null), oldProblem = problem.get(null);
        try {
            measured.set(null, true);
            problem.set(null, JvmVerifier.Problem.decided("measurement check"));
            LiftFailure decided = assertThrows(LiftFailure.class, () -> ConstantExtraction.requireMeasurements(ID));
            assertFalse(decided.internal());
            RuntimeException cause = new IllegalStateException("measurement bug");
            problem.set(null, JvmVerifier.Problem.crash("measurement check", cause));
            LiftFailure crash = assertThrows(LiftFailure.class, () -> ConstantExtraction.requireMeasurements(ID));
            assertTrue(crash.internal());
            assertEquals(decided.getMessage(), crash.getMessage());
            assertSame(cause, crash.getCause());
        } finally { measured.set(null, oldMeasured); problem.set(null, oldProblem); }
    }

    @Test void l12AnInterruptedWaitAndAWrappedVmFailureAreInternal() throws Exception {
        CountDownLatch release = new CountDownLatch(1), done = new CountDownLatch(1);
        try {
            Thread.currentThread().interrupt();
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ConstantExtraction.thread(ID, () -> {
                try { release.await(); } finally { done.countDown(); }
            }));
            assertTrue(failure.internal());
            assertInstanceOf(InterruptedException.class, failure.getCause());
        } finally { Thread.interrupted(); release.countDown(); done.await(); }
        StackOverflowError vm = new StackOverflowError("VM");
        LiftFailure failure = assertThrows(LiftFailure.class, () -> ConstantExtraction.vmFailure(ID, new ExceptionInInitializerError(vm)));
        assertTrue(failure.internal());
        assertSame(vm, failure.getCause());
        LinkageError suppressed = new LinkageError("link");
        suppressed.addSuppressed(vm);
        assertTrue(assertThrows(LiftFailure.class, () -> ConstantExtraction.vmFailure(ID, suppressed)).internal());
    }

    private static byte[] holder(boolean fail, boolean error) {
        Asm asm = new Asm("p.T");
        asm.writer().visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, 7).visitEnd();
        if (fail) {
            asm.method(ACC_STATIC, "<clinit>", "()V", m -> {
                String type = error ? "java/lang/Error" : "java/lang/RuntimeException";
                m.visitTypeInsn(NEW, type); m.visitInsn(DUP); m.visitMethodInsn(INVOKESPECIAL, type, "<init>", "()V", false); m.visitInsn(ATHROW);
            });
        }
        return asm.classes().get("p.T");
    }

    @Test void l13TheInitializersAnswersRefuseAndTheToolWalkCrashes() throws Exception {
        Ir.FieldKey key = new Ir.FieldKey("p.T", "F", Ir.Type.I);
        for (boolean error : List.of(false, true)) {
            var result = ConstantExtraction.read(ID, "p.T", holder(true, error), List.of(key));
            assertEquals(List.of("CLINIT_SIDE_EFFECT"), result.get(key).reasons());
        }
        for (Throwable thrown : List.of(new IllegalStateException("walk"), new AssertionError("walk"))) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ConstantExtraction.read(ID, "p.T", holder(false, false), List.of(key), values -> {
                if (thrown instanceof RuntimeException runtime) { throw runtime; }
                throw (Error) thrown;
            }));
            assertTrue(failure.internal());
            assertSame(thrown, failure.getCause());
            assertEquals(ID + ": internal error: " + thrown, failure.getMessage());
        }
    }

    @Test void l13ABookkeepingErrorIsNotAnInitializerAnswer() {
        Ir.FieldKey key = new Ir.FieldKey("p.T", "F", Ir.Type.I);
        AssertionError error = new AssertionError("worker bookkeeping");
        List<Ir.FieldKey> keys = new java.util.AbstractList<>() {
            private boolean first = true;
            @Override public Ir.FieldKey get(int index) { return key; }
            @Override public int size() { return 1; }
            @Override public java.util.Iterator<Ir.FieldKey> iterator() {
                if (first) { first = false; throw error; }
                return super.iterator();
            }
        };
        LiftFailure failure = assertThrows(LiftFailure.class, () -> ConstantExtraction.read(ID, "p.T", holder(false, false), keys));
        assertTrue(failure.internal()); assertSame(error, failure.getCause());
        assertEquals(ID + ": internal error: " + error, failure.getMessage());
    }

    @Test void l13ANamedGetterAnswerStillRefusesTheBatch() throws Exception {
        Ir.FieldKey missing = new Ir.FieldKey("p.T", "missing", Ir.Type.I);
        var result = ConstantExtraction.read(ID, "p.T", holder(false, false), List.of(missing));
        assertEquals(List.of("CLINIT_SIDE_EFFECT"), result.get(missing).reasons());
    }

    @Test void l14AVmErrorInTheClosureIsInternalAndChoiceIsStillARefusal() throws Exception {
        ClassNode cn = ClassFiles.parse(ID, bytes());
        StackOverflowError vm = new StackOverflowError("closure");
        ClassPath broken = name -> { throw vm; };
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Refusal.classReason(cn, cn.methods.get(0), List.of(),
                new JvmVerifier(new World(broken, false))));
        assertTrue(failure.internal()); assertSame(vm, failure.getCause());
        byte[] old = bytes(); old[6] = 0; old[7] = 50;
        ClassNode choice = ClassFiles.parse(ID, old);
        var reasons = Refusal.classReason(choice, choice.methods.get(0), List.of(),
                new JvmVerifier(ClassPath.ofClasses(java.util.Map.of("p.T", old)), java.util.Map.of("p.T", old)));
        assertEquals("VERIFIER_CHOICE", reasons.get(0).code());
    }

    @Test void l15AMeasurementFailureRetainsTheProblemsOrigin() throws Exception {
        Class<?> type = java.util.Arrays.stream(JvmVerifier.class.getDeclaredClasses())
                .filter(c -> c.getSimpleName().equals("MeasurementFailure")).findFirst().orElseThrow();
        var constructor = type.getDeclaredConstructor(JvmVerifier.Problem.class); constructor.setAccessible(true);
        Method fail = JvmVerifier.class.getDeclaredMethod("fail", String.class, String.class, JvmVerifier.Result.class); fail.setAccessible(true);
        for (JvmVerifier.Problem problem : List.of(JvmVerifier.Problem.decided("measurement"),
                JvmVerifier.Problem.crash("measurement", new IllegalStateException("measurement bug")))) {
            Throwable cause = (Throwable) constructor.newInstance(problem);
            InvocationTargetException thrown = assertThrows(InvocationTargetException.class, () -> fail.invoke(null, ID, "p.T",
                    new JvmVerifier.Result(JvmVerifier.Outcome.TOOL, cause)));
            LiftFailure failure = assertInstanceOf(LiftFailure.class, thrown.getCause());
            assertEquals(problem.internal(), failure.internal());
            assertEquals(ID + ": measurement", failure.getMessage());
            assertSame(cause, failure.getCause());
        }
    }

    @Test void l15ToolAndDecidedLinkResultsKeepTheirForms() throws Exception {
        JvmVerifier verifier = new JvmVerifier(ClassPath.ofClasses(java.util.Map.of("p.T", bytes())), java.util.Map.of("p.T", bytes()));
        Method fail = JvmVerifier.class.getDeclaredMethod("fail", String.class, String.class, JvmVerifier.Result.class);
        fail.setAccessible(true);
        Throwable cause = new VerifyError("verifier check");
        InvocationTargetException decided = assertThrows(InvocationTargetException.class, () -> fail.invoke(null, ID, "p.T", new JvmVerifier.Result(JvmVerifier.Outcome.NOT_LINKED, cause)));
        InvocationTargetException crash = assertThrows(InvocationTargetException.class, () -> fail.invoke(null, ID, "p.T", new JvmVerifier.Result(JvmVerifier.Outcome.TOOL, cause)));
        LiftFailure checked = assertInstanceOf(LiftFailure.class, decided.getCause());
        LiftFailure internal = assertInstanceOf(LiftFailure.class, crash.getCause());
        assertFalse(checked.internal()); assertTrue(internal.internal());
        assertEquals(checked.getMessage(), internal.getMessage());
        assertSame(cause, internal.getCause());
        assertEquals(JvmVerifier.Outcome.LINKED, verifier.link("p.T").outcome());
    }

    @Test void l16OnlyTheNamedFormatAnswerPasses() {
        assertNull(JvmVerifier.linkNameMeasurement(new ClassFormatError()));
        assertFalse(JvmVerifier.linkNameMeasurement(null).internal());
        assertTrue(JvmVerifier.linkNameMeasurement(new IllegalStateException()).internal());
        ClassFormatError format = new ClassFormatError();
        format.addSuppressed(new StackOverflowError());
        assertTrue(JvmVerifier.linkNameMeasurement(format).internal());
    }

    @Test void l18TheIndexCannotTurnAnInternalReaderFailureIntoIo() throws Exception {
        byte[] future = bytes(); future[6] = 0x7f; future[7] = (byte) 0xff;
        Files.write(scratch.resolve("module-info.class"), future);
        // The index reads the file when it is made (2.6) and stops there; every lookup raises CF3's failure of the class, unchanged.
        ClassPath stopped = ClassPath.of(List.of(scratch));
        LiftFailure crash = assertThrows(LiftFailure.class, () -> new World(stopped, false).index());
        assertTrue(crash.internal());
        assertEquals("module-info", crash.methodId());
        assertTrue(crash.getMessage().startsWith("module-info: the class file cannot be read: "), crash.getMessage());
        assertInstanceOf(IllegalArgumentException.class, crash.getCause());
        assertSame(crash, assertThrows(World.IndexFailure.class, () -> stopped.find("p.Other")).failure);
        // The refused file itself is answered, so that its reader's own read refuses it the same way, under the reader's name.
        LiftFailure reread = assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.T#f()I", stopped.find("module-info").orElseThrow()));
        assertTrue(reread.internal());
        assertEquals("p.T#f()I", reread.methodId());
        Asm duplicate = new Asm("module-info");
        duplicate.writer().visitField(ACC_STATIC, "x", "I", null, null).visitEnd();
        duplicate.writer().visitField(ACC_STATIC, "x", "I", null, null).visitEnd();
        Files.write(scratch.resolve("module-info.class"), duplicate.classes().get("module-info"));
        ClassPath unreadable = ClassPath.of(List.of(scratch));
        LiftFailure decided = assertThrows(LiftFailure.class, () -> new World(unreadable, false).index());
        assertFalse(decided.internal());
        assertTrue(decided.getMessage().startsWith("module-info: the class file cannot be read: CF2: "), decided.getMessage());
        assertFalse(decided.getCause() instanceof java.io.IOException);
        // The decided failure crosses ClassPath's interface as its checked I/O, and stays the class's failure.
        assertSame(decided, assertThrows(java.io.IOException.class, unreadable::classes).getCause());
    }

    @Test void l20ADecidedLeaderFailureStillYieldsNoTextBlocks() throws Exception {
        Asm asm = new Asm("p.T").method("f", "()I", m -> {
            var label = new org.objectweb.asm.Label();
            m.visitJumpInsn(GOTO, label); m.visitLabel(label); m.visitInsn(ICONST_0); m.visitInsn(IRETURN);
        });
        byte[] b = asm.classes().get("p.T");
        MethodNode method = ClassFiles.parse(ID, b).methods.get(0);
        Code code = Code.read(ID, b, method);
        ((org.objectweb.asm.tree.JumpInsnNode) code.insns[0]).label = new org.objectweb.asm.tree.LabelNode();
        assertNull(new Refusal.Leaders(ID, code).get());
    }

    @Test void l19AnAsmListCrashCannotBecomeAGrammarRefusal() throws Exception {
        Asm asm = new Asm("p.T").method(ACC_STATIC, "<clinit>", "()V", m -> m.visitInsn(RETURN));
        byte[] b = asm.classes().get("p.T");
        ClassNode cn = ClassFiles.parse(ID, b);
        MethodNode method = cn.methods.get(0);
        method.instructions = new InsnList() {
            @Override public org.objectweb.asm.tree.AbstractInsnNode get(int i) { throw new IllegalStateException("instructions"); }
            @Override public int size() { return 1; }
        };
        assertTrue(assertThrows(LiftFailure.class, () -> ConstantGrammar.permits(ID, cn, b)).internal());
        method.instructions = new InsnList() {
            @Override public org.objectweb.asm.tree.AbstractInsnNode get(int i) { throw new IndexOutOfBoundsException("instructions"); }
            @Override public int size() { return 1; }
        };
        LiftFailure rethrown = assertThrows(LiftFailure.class, () -> ConstantGrammar.permits(ID, cn, b));
        assertTrue(rethrown.internal());
        assertEquals(ID + ": the Code attribute is cut short or its lengths are inconsistent", rethrown.getMessage());
        ClassNode invalid = ClassFiles.parse(ID, b);
        invalid.methods.get(0).name = "<clinit>";
        invalid.methods.get(0).desc = "(I)V";
        assertFalse(ConstantGrammar.permits(ID, invalid, b));
    }
}
