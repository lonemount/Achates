package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.Timeout;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** L12/E2(3): steps 1 and 2 refuse without analysis; only step 3 supplies arraycopy operand types. */
@Tag("fast")
@Tag("solo")
class RefusedCallAnalysisTest {
    private static final String COPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";
    private static final String BAD = "p.Bad#copy([I[I)V";

    /** No computed frames or limits: the tests deliberately supply bytecode that does not verify. */
    private static byte[] caller(int access, int version, int maxStack, int maxLocals, Consumer<MethodVisitor> tail) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "p/Bad", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | access, "copy", "([I[I)V", null, null);
        mv.visitCode();
        copy(mv);
        copy(mv); // Every site stays unknown in a caller refused before step 3, whatever comes after it.
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Math", "abs", "(I)I", false);
        mv.visitInsn(Opcodes.POP); // A scalar row needs no analysis type.
        tail.accept(mv);
        mv.visitMaxs(maxStack, maxLocals);
        mv.visitEnd();

        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_SYNCHRONIZED, "scalar", "(I)I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Math", "abs", "(I)I", false);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    private static void copy(MethodVisitor mv) {
        mv.visitVarInsn(Opcodes.ALOAD, 0);
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitVarInsn(Opcodes.ALOAD, 1);
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V", false);
    }

    private static ClassNode read(byte[] bytes) {
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
        return cn;
    }

    private static List<String> unknownCopies() {
        return List.of("UNKNOWN_EXTERNAL:" + COPY + "@5", "UNKNOWN_EXTERNAL:" + COPY + "@13");
    }

    private static List<String> monitorAndUnknownCopies() {
        return List.of("MONITOR", unknownCopies().get(0), unknownCopies().get(1));
    }

    private static Ir.Document expectRefusal(byte[] bytes, List<String> expected) throws Exception {
        Built built = Built.javac(Map.of("p.Bad", bytes));
        // Exercise the document entry point too. No refused caller is given to the structurer.
        Ir.Document doc = Lifter.liftDocument(built.classPath(), List.of(BAD, "p.Bad#scalar(I)I"), built.compiler(), true,
                m -> { throw new AssertionError("a refused method was translated: " + m.id()); });
        assertEquals(2, doc.methods().size());
        assertEquals(expected, assertInstanceOf(Ir.Refused.class, doc.methods().get(0)).reasons().stream()
                .map(r -> r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse("")).toList());
        assertEquals(List.of("MONITOR"), assertInstanceOf(Ir.Refused.class, doc.methods().get(1)).reasons().stream().map(Ir.Reason::code).toList());
        assertEquals(expected, BlockLift.reasonsOf(BlockLift.m4(built, true, BAD), BAD));

        Map<String, byte[]> classes = new LinkedHashMap<>(Listing.assemble("""
                .class p/Good 49
                .method public static id (I)I
                  iload_0
                  ireturn
                .end
                """));
        classes.put("p.Bad", bytes);
        var run = BlockLift.m4(Built.javac(classes), true, BAD, "p.Bad#scalar(I)I", "p.Good#id(I)I");
        assertEquals(3, run.size());
        assertEquals(expected, BlockLift.reasonsOf(run, BAD));
        assertEquals(List.of("MONITOR"), BlockLift.reasonsOf(run, "p.Bad#scalar(I)I"));
        assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(run, "p.Good#id(I)I"));
        return doc;
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void scanRefusalsKeepEveryArraycopyUnknownWhateverItsOperands(String compiler) throws Exception {
        Built b = Built.compile(compiler, "J.java", """
                package p;
                public final class J {
                    static synchronized void sync(int[] a, int[] b) { System.arraycopy(a, 0, b, 0, 1); }
                    static int floating(int[] a, int[] b, float n) { System.arraycopy(a, 0, b, 0, 1); return (int)n; }
                    static void handler(int[] a, int[] b) {
                        try { System.arraycopy(a, 0, b, 0, 1); } catch (IndexOutOfBoundsException e) { }
                    }
                    static synchronized void nullSource(int[] b) { System.arraycopy(null, 0, b, 0, 1); }
                    static synchronized void nullDest(int[] a) { System.arraycopy(a, 0, null, 0, 1); }
                    static synchronized void rows(int[][] a) { System.arraycopy(a[0], 0, a[1], 0, 1); }
                    static synchronized void mixed(int[] a, long[] b) { System.arraycopy(a, 0, b, 0, 1); }
                    static synchronized void nested(int[][] a) { System.arraycopy(a, 0, a, 0, 1); }
                    static synchronized void bothNull() { System.arraycopy(null, 0, null, 0, 1); }
                    static synchronized void merged(int[] a, long[] b, boolean flag) {
                        System.arraycopy(flag ? a : b, 0, a, 0, 1);
                    }
                }
                """);
        for (String signature : List.of("sync([I[I)V", "floating([I[IF)I", "handler([I[I)V",
                "nullSource([I)V", "nullDest([I)V", "rows([[I)V", "mixed([I[J)V", "nested([[I)V",
                "bothNull()V", "merged([I[JZ)V")) {
            String id = "p.J#" + signature;
            var reasons = assertInstanceOf(BlockForm.Refused.class, BlockLift.of(BlockLift.m4(b, true, id), id)).record().reasons();
            // The float descriptor and both float instructions are separate reasons; a handler follows the call by offset.
            List<String> expected = signature.startsWith("floating") ? List.of("FLOAT", "UNKNOWN_EXTERNAL", "FLOAT", "FLOAT")
                    : signature.startsWith("handler") ? List.of("UNKNOWN_EXTERNAL", "EXCEPTION_HANDLER")
                    : List.of("MONITOR", "UNKNOWN_EXTERNAL");
            assertEquals(expected, reasons.stream().map(Ir.Reason::code).toList(), id);
            Ir.Reason unknown = reasons.get(signature.startsWith("handler") ? 0 : 1);
            assertEquals(COPY, unknown.detail().orElseThrow(), id);
            assertTrue(unknown.at().isPresent(), id);
        }
    }

    @Test void deadCodeRefusalsGiveNeitherReachableNorDeadArraycopyAnAnalysisType() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/J 49
                .method public static after ([I[I)V
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
                  return
                  iconst_0
                  pop
                  return
                .end
                .method public static deadCall ([I[I)V
                  return
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
                  return
                .end
                .method public static synchronized wrongKind ([I[I)V
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V itf
                  return
                .end
                """));
        String after = "p.J#after([I[I)V";
        assertEquals(List.of("UNKNOWN_EXTERNAL:" + COPY + "@5", "UNSUPPORTED_INSN:iconst_0@9"), BlockLift.reasonsOf(BlockLift.m4(b, true, after), after));
        String dead = "p.J#deadCall([I[I)V";
        assertEquals(List.of("UNSUPPORTED_INSN:aload@1",
                "UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V@6"),
                BlockLift.reasonsOf(BlockLift.m4(b, true, dead), dead));
        String wrong = "p.J#wrongKind([I[I)V";
        assertEquals(List.of("MONITOR", "UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V@5"),
                BlockLift.reasonsOf(BlockLift.m4(b, true, wrong), wrong));
    }

    @ParameterizedTest
    @ValueSource(strings = {"arraylength", "underflow", "dup", "local", "maxStack", "maxLocals", "fallOff", "ret"})
    void malformedRefusedCallersKeepOwnReasonsAndEveryUnlinkedSite(String failure) throws Exception {
        byte[] bytes = caller(Opcodes.ACC_SYNCHRONIZED, Opcodes.V1_5,
                failure.equals("maxStack") ? 4 : 5, failure.equals("maxLocals") ? 1 : 2, mv -> {
                    switch (failure) {
                        case "arraylength" -> { mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ARRAYLENGTH); mv.visitInsn(Opcodes.POP); }
                        case "underflow" -> mv.visitInsn(Opcodes.POP);
                        case "dup" -> { mv.visitInsn(Opcodes.LCONST_0); mv.visitInsn(Opcodes.DUP); mv.visitInsn(Opcodes.POP2); }
                        case "local" -> { mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitInsn(Opcodes.POP); }
                        case "ret" -> mv.visitVarInsn(Opcodes.RET, 0);
                        default -> { }
                    }
                    if (!failure.equals("fallOff") && !failure.equals("ret")) {
                        mv.visitInsn(Opcodes.RETURN);
                    }
                });
        ClassNode cn = read(bytes);
        var mn = cn.methods.get(0);
        // Confirm the attack actually reaches a failure, rather than merely another successful refusal.
        assertThrows(LiftFailure.class, () -> TypeAnalysis.analyze(BAD, cn, mn, World.m3()), failure);
        expectRefusal(bytes, failure.equals("ret")
                ? List.of("MONITOR", unknownCopies().get(0), unknownCopies().get(1), "UNSUPPORTED_INSN:ret@21")
                : monitorAndUnknownCopies());
    }

    @Test void aRefusedCallerIsNotAnalysedOrCrossChecked() throws Exception {
        byte[] bytes = caller(Opcodes.ACC_SYNCHRONIZED, Opcodes.V1_8, 5, 2, mv -> {
            mv.visitFrame(Opcodes.F_FULL, 2, new Object[] {"[J", "[I"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.RETURN);
        });
        ClassNode cn = read(bytes);
        var mn = cn.methods.get(0);
        var frames = TypeAnalysis.analyze(BAD, cn, mn, World.m3());
        assertThrows(LiftFailure.class, () -> TypeAnalysis.crossCheck(BAD, cn, mn, frames, World.m3()));
        Built built = Built.javac(Map.of("p.Bad", bytes));
        LiftFailure unverified = assertThrows(LiftFailure.class,
                () -> new JvmVerifier(built.classPath(), built.classes()).require(BAD, "p.Bad", "copy", "([I[I)V", true));
        assertTrue(unverified.getMessage().contains("does not verify"), unverified.getMessage());
        expectRefusal(bytes, monitorAndUnknownCopies());
    }

    @Test void floatAndDeadCodeRefusalsSurviveAnAnalysisFailure() throws Exception {
        Built built = Built.javac(Listing.assemble("""
                .class p/B 49
                .method public static floating ([I[IF)V
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
                  pop
                  return
                .end
                .method public static dead ([I[I)V
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
                  pop
                  return
                  iconst_0
                  return
                .end
                """));
        var run = BlockLift.m4(built, true, "p.B#floating([I[IF)V", "p.B#dead([I[I)V");
        assertEquals(List.of("FLOAT:F", "UNKNOWN_EXTERNAL:" + COPY + "@5"), BlockLift.reasonsOf(run, "p.B#floating([I[IF)V"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:" + COPY + "@5", "UNSUPPORTED_INSN:iconst_0@10"), BlockLift.reasonsOf(run, "p.B#dead([I[I)V"));
    }

    @Test void aMethodNotPreviouslyRefusedStillFailsTheRunOnBadAnalysis() {
        byte[] bytes = caller(0, Opcodes.V1_5, 5, 2, mv -> {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.ARRAYLENGTH);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.RETURN);
        });
        LiftFailure e = assertThrows(LiftFailure.class, () -> BlockLift.m4(Built.javac(Map.of("p.Bad", bytes)), true, BAD));
        assertTrue(e.getMessage().contains("the method does not verify"), e.getMessage());
    }

    @Test void aTypeRowRefusalStillLinksArraycopyByStepThreeFrames() throws Exception {
        byte[] bytes = caller(0, Opcodes.V1_5, 5, 2, mv -> {
            Label end = new Label();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitJumpInsn(Opcodes.IF_ACMPEQ, end);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitLabel(end);
            mv.visitInsn(Opcodes.RETURN);
        });
        // IDENTITY is a type row: the scan lets this method reach a completed, checked step-3 analysis.
        Built built = Built.javac(Map.of("p.Bad", bytes));
        assertEquals(List.of("IDENTITY@23"), BlockLift.reasonsOf(BlockLift.m4(built, true, BAD), BAD));
        Ir.Document doc = Lifter.liftDocument(built.classPath(), List.of(BAD), built.compiler(), true,
                m -> { throw new AssertionError("a type-row refusal was translated: " + m.id()); });
        assertEquals(List.of("IDENTITY"), assertInstanceOf(Ir.Refused.class, doc.methods().getFirst()).reasons().stream()
                .map(Ir.Reason::code).toList());
    }

    @Test @Timeout(10)
    void cyclicFlowAndLegacySubroutinesAreRefusedWithoutAnalysis() throws Exception {
        Built built = Built.javac(Listing.assemble("""
                .class p/B 49
                .method public static synchronized loop ([I[I)V
                again:
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
                  goto again
                .end
                .method public static synchronized sub ([I[I)V
                  jsr body
                  return
                body:
                  astore_2
                  aload_0
                  iconst_0
                  aload_1
                  iconst_0
                  iconst_1
                  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
                  ret 2
                .end
                """));
        var run = BlockLift.m4(built, true, "p.B#loop([I[I)V", "p.B#sub([I[I)V");
        assertEquals(List.of("MONITOR", "UNKNOWN_EXTERNAL:" + COPY + "@5"), BlockLift.reasonsOf(run, "p.B#loop([I[I)V"));
        assertEquals(List.of("MONITOR", "UNSUPPORTED_INSN:jsr@0", "UNKNOWN_EXTERNAL:" + COPY + "@10", "UNSUPPORTED_INSN:ret@13"), BlockLift.reasonsOf(run, "p.B#sub([I[I)V"));
    }

    @ParameterizedTest @Timeout(10)
    @ValueSource(strings = {"stack", "heap"})
    void refusedRecordsAreIdenticalInDefaultAndExhaustedAnalysisJvms(String resource) throws Exception {
        byte[] expected = IrWriter.write(expectRefusal(resourceCaller(resource.equals("stack")), monitorAndUnknownCopies()));
        Path output = Files.createTempFile("achates-refused-analysis-", ".txt");
        Process child = null;
        try {
            child = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                    resource.equals("stack") ? "-Xss256k" : "-Xmx32m",
                    "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
                    "-cp", System.getProperty("java.class.path"), ResourceChild.class.getName(), resource)
                    .redirectErrorStream(true).redirectOutput(output.toFile()).start();
            assertTrue(child.waitFor(8, TimeUnit.SECONDS), "the refused caller did not finish");
            assertEquals(0, child.exitValue(), Files.readString(output));
            assertArrayEquals(expected, Files.readAllBytes(output), "the complete refused records must be independent of JVM resources");
        } finally {
            if (child != null && child.isAlive()) {
                child.destroyForcibly();
            }
            Files.deleteIfExists(output);
        }
    }

    private static byte[] resourceCaller(boolean stack) {
        return caller(Opcodes.ACC_SYNCHRONIZED, Opcodes.V1_5, 5, stack ? 2 : 65_535, mv -> {
            if (stack) {
                // Forward defaults fit in Code but recursively nest ASM 9.10.1's findSubroutine calls.
                for (int i = 0; i < 3_000; i++) {
                    Label next = new Label();
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitLookupSwitchInsn(next, new int[0], new Label[0]);
                    mv.visitLabel(next);
                }
            } else {
                // Subroutine discovery clones max_locals booleans at every instruction, before analysing values.
                for (int i = 0; i < 1_000; i++) {
                    mv.visitInsn(Opcodes.NOP);
                }
            }
            mv.visitInsn(Opcodes.RETURN);
        });
    }

    /** Keep exhaustion in a small child JVM, and prove the attack reaches the intended error before judging the repair. */
    public static final class ResourceChild {
        public static void main(String[] args) throws Exception {
            boolean stack = args[0].equals("stack");
            byte[] bytes = resourceCaller(stack);
            ClassNode cn = read(bytes);
            if (stack) {
                assertThrows(StackOverflowError.class, () -> TypeAnalysis.analyze(BAD, cn, cn.methods.get(0), World.m3()));
            } else {
                assertThrows(OutOfMemoryError.class, () -> TypeAnalysis.analyze(BAD, cn, cn.methods.get(0), World.m3()));
            }
            System.out.print(IrWriter.text(expectRefusal(bytes, monitorAndUnknownCopies())));
        }
    }
}
