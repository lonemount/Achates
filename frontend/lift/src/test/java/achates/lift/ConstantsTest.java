package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.CountDownLatch;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** L38/D1–D5: exact stages and fixed-batch extraction, independently expected values, and valid documents. */
@Tag("fast")
class ConstantsTest implements Opcodes {
    static Ir.Document document(Map<String, byte[]> classes, String... entries) throws Exception {
        return Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(entries), Ir.Compiler.assembler, true, m -> {
            if (m.blocks().size() != 1) {
                return new Ir.Refused(m.id(), m.compiler(), List.of(new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(0), Optional.empty())));
            }
            return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().getFirst().statements());
        });
    }

    static List<String> reasons(Ir.Document doc, String id) {
        Ir.Method method = doc.methods().stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow();
        assertInstanceOf(Ir.Refused.class, method, id);
        return ((Ir.Refused) method).reasons().stream().map(r -> r.code() + r.detail().map(d -> ":" + d).orElse("")).distinct().toList();
    }

    static void refused(Map<String, byte[]> classes, String id, String... expected) throws Exception {
        Ir.Document doc = document(classes, id);
        assertEquals(List.of(expected), reasons(doc, id), id);
        assertTrue(doc.constants().isEmpty());
        Ir.Refused r = (Ir.Refused) doc.methods().getFirst();
        assertTrue(r.reasons().stream().allMatch(x -> x.at().isPresent()), "the reason belongs to a getstatic instruction");
    }

    static Map<String, byte[]> table(int version, int fieldFlags, String desc, String superName, String[] interfaces, Consumer<MethodVisitor> initializer) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(version, ACC_PUBLIC, "p/T", null, superName, interfaces);
        cw.visitField(fieldFlags, "T", desc, null, null).visitEnd();
        if (initializer != null) {
            MethodVisitor m = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
            m.visitCode();
            initializer.accept(m);
            m.visitInsn(RETURN);
            m.visitMaxs(0, 0);
            m.visitEnd();
        }
        MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
        m.visitCode();
        m.visitFieldInsn(GETSTATIC, "p/T", "T", desc);
        m.visitInsn(desc.equals("J") || desc.equals("D") ? POP2 : POP);
        m.visitInsn(ICONST_0);
        m.visitInsn(IRETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
        cw.visitEnd();
        return Map.of("p.T", cw.toByteArray());
    }

    static Map<String, byte[]> table(Consumer<MethodVisitor> body) {
        return table(V1_5, ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "[I", "java/lang/Object", null, body);
    }

    @Test
    void stagesHaveTheSpecifiedPrecedence() throws Exception {
        refused(table(V21, ACC_PUBLIC | ACC_STATIC, "F", "Missing", null, m -> m.visitInsn(NOP)), "p.T#f()I", "MUTABLE_STATIC");
        refused(table(V21, ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "Missing", null, m -> m.visitInsn(NOP)), "p.T#f()I", "FLOAT:F");
        refused(table(V21, ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "Ljava/lang/String;", "Missing", null, m -> m.visitInsn(NOP)), "p.T#f()I", "UNSUPPORTED_TYPE:Ljava/lang/String;");
        refused(table(V21, ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "[I", "Missing", null, m -> m.visitInsn(NOP)), "p.T#f()I", "CLINIT_SIDE_EFFECT");
        refused(table(V21, ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "[I", "java/lang/Object", new String[]{"java/lang/Cloneable"}, null), "p.T#f()I", "CLINIT_SIDE_EFFECT");
        // No <clinit> means the default null value is walked, not a failed grammar.
        refused(table(null), "p.T#f()I", "NULL_ELEMENTS");
    }

    @Test
    void scalarWidthsAndPostorderAreExactAndPruningDoesNotChangeTheBatch() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.T", """
                package p;
                public class T {
                    static final boolean z; static final byte b; static final short s; static final char c;
                    static final int i; static final long j;
                    static final int[][] a = {{3, 4}, {5}};
                    static { z = true; b = -128; s = -32768; c = 65535; i = -2147483648; j = -9223372036854775808L; }
                    public static long f() { return j + zAsInt() + b + s + c + i + a[0][1]; }
                    public static int zAsInt() { return z ? 1 : 0; }
                    public static long only() { return j; }
                }
                """);
        // A method whose structurer refuses it still extracts the fixed batch, but contributes no record.
        Ir.Document doc = document(classes, "p.T#only()J");
        assertEquals(List.of(new Ir.ScalarConstant(new Ir.FieldKey("p.T", "j", Ir.Type.J), "-9223372036854775808")), doc.constants());
        Ir.Document arr = document(classes, "p.T#f()J");
        // f calls zAsInt, which our stand-in structurer refuses: closure pruning must remove all its constants.
        assertTrue(arr.constants().isEmpty());
        Map<Ir.FieldKey, ConstantValues.Result> values = ConstantValues.walk(List.of(new ConstantValues.Value(key("[[I"), new int[][]{{3,4},{5}})));
        assertEquals(new Ir.ArrayConstant(key("[[I"), 2, List.of(
                new Ir.ConstantArray(0, (Ir.ArrayType) Ir.Type.of("[I").orElseThrow(), List.of(new Ir.ScalarElement("3"), new Ir.ScalarElement("4"))),
                new Ir.ConstantArray(1, (Ir.ArrayType) Ir.Type.of("[I").orElseThrow(), List.of(new Ir.ScalarElement("5"))),
                new Ir.ConstantArray(2, (Ir.ArrayType) Ir.Type.of("[[I").orElseThrow(), List.of(new Ir.ArrayElement(0), new Ir.ArrayElement(1))))), values.get(key("[[I")).constant());
        assertTrue(IrValidator.validate(IrWriter.write(doc)).isEmpty());
    }

    private static Ir.FieldKey key(String descriptor) {
        return new Ir.FieldKey("p.T", "T", Ir.Type.of(descriptor).orElseThrow());
    }

    @Test
    void sharingAndNullsAreAttributedAfterTheEntireGraphIsKnown() {
        int[] row = {1};
        Ir.FieldKey a = new Ir.FieldKey("p.T", "A", Ir.Type.of("[[I").orElseThrow());
        Ir.FieldKey b = new Ir.FieldKey("p.T", "B", Ir.Type.of("[I").orElseThrow());
        Ir.FieldKey c = new Ir.FieldKey("p.T", "C", Ir.Type.of("[I").orElseThrow());
        var result = ConstantValues.walk(List.of(new ConstantValues.Value(a, new int[][]{row, null}), new ConstantValues.Value(b, row), new ConstantValues.Value(c, new int[]{1})));
        assertEquals(List.of("CLINIT_SIDE_EFFECT", "NULL_ELEMENTS"), result.get(a).reasons());
        assertEquals(List.of("CLINIT_SIDE_EFFECT"), result.get(b).reasons());
        assertTrue(result.get(c).reasons().isEmpty(), "equal contents with distinct identity is allowed");
        assertEquals(List.of("NULL_ELEMENTS"), ConstantValues.walk(List.of(new ConstantValues.Value(b, null))).get(b).reasons());
    }

    @Test
    void a255DimensionalSharedGraphIsInspectedWithoutTreeExpansion() {
        Object graph = new int[]{7};
        for (int i = 1; i < 255; i++) {
            Object parent = java.lang.reflect.Array.newInstance(graph.getClass(), 2);
            java.lang.reflect.Array.set(parent, 0, graph);
            java.lang.reflect.Array.set(parent, 1, graph);
            graph = parent;
        }
        Ir.FieldKey key = key("[".repeat(255) + "I");
        assertEquals(List.of("CLINIT_SIDE_EFFECT"), ConstantValues.walk(List.of(new ConstantValues.Value(key, graph))).get(key).reasons());
    }

    @Test
    void anUnusedOrUnwritableFieldStillParticipatesInSharing() throws Exception {
        ClassWriter cw = ConstantProbes.table("p/T", V21, ACC_PUBLIC, "T");
        cw.visitField(ACC_PRIVATE | ACC_STATIC | ACC_FINAL, "has space", "[I", null, null).visitEnd();
        // Use a second initializer name/descriptor at version 49 is not needed: append to the actual initializer.
        ClassNode cn = ClassFiles.parse("p.T", cw.toByteArray());
        var clinit = cn.methods.stream().filter(m -> m.name.equals("<clinit>")).findFirst().orElseThrow();
        var ret = clinit.instructions.getLast();
        clinit.instructions.insertBefore(ret, new org.objectweb.asm.tree.FieldInsnNode(GETSTATIC, "p/T", "T", "[I"));
        clinit.instructions.insertBefore(ret, new org.objectweb.asm.tree.FieldInsnNode(PUTSTATIC, "p/T", "has space", "[I"));
        cw = new ClassWriter(ClassWriter.COMPUTE_MAXS); cn.accept(cw);
        Asm reader = new Asm("p.R").method("f", "()I", m -> {
            m.visitFieldInsn(GETSTATIC, "p/T", "T", "[I"); m.visitInsn(ARRAYLENGTH); m.visitInsn(IRETURN);
        });
        Map<String, byte[]> classes = new LinkedHashMap<>(reader.classes());
        classes.put("p.T", cw.toByteArray());
        refused(classes, "p.R#f()I", "CLINIT_SIDE_EFFECT");
    }

    @Test
    void theElementCountUsesNaturalNumberProductsAndSumsIncludingZeroPrefixes() throws Exception {
        for (int dims : List.of(3, 65, 255)) {
            String desc = "[".repeat(dims) + "I";
            refused(table(m -> {
                for (int i = 0; i < dims; i++) { m.visitLdcInsn(Integer.MAX_VALUE); }
                m.visitMultiANewArrayInsn(desc, dims); m.visitInsn(POP);
            }), "p.T#f()I", "CLINIT_SIDE_EFFECT");
        }
        Map<String, byte[]> zero = table(m -> {
            m.visitInsn(ICONST_0); m.visitLdcInsn(Integer.MAX_VALUE); m.visitLdcInsn(Integer.MAX_VALUE);
            m.visitMultiANewArrayInsn("[[[I", 3); m.visitInsn(POP);
            m.visitInsn(ICONST_0); m.visitIntInsn(NEWARRAY,T_INT); m.visitFieldInsn(PUTSTATIC,"p/T","T","[I");
        });
        assertInstanceOf(Ir.Lifted.class, document(zero,"p.T#f()I").methods().getFirst());
        for (int size : List.of(1024,1025)) {
            Map<String, byte[]> classes = table(m -> { m.visitIntInsn(SIPUSH,size); m.visitIntInsn(NEWARRAY,T_INT); m.visitFieldInsn(PUTSTATIC,"p/T","T","[I"); });
            if (size == 1024) {
                Ir.Document d = document(classes,"p.T#f()I");
                assertEquals(1024,((Ir.ArrayConstant)d.constants().getFirst()).arrays().getFirst().elements().size());
            } else { refused(classes,"p.T#f()I","CLINIT_SIDE_EFFECT"); }
        }
    }

    @Test
    void allocationCountsAreAdjacentNonnegativeAndCannotBeEnteredPartway() throws Exception {
        refused(table(m -> { m.visitInsn(ICONST_M1); m.visitIntInsn(NEWARRAY,T_INT); m.visitInsn(POP); }),"p.T#f()I","CLINIT_SIDE_EFFECT");
        refused(table(m -> { m.visitInsn(ICONST_1); m.visitVarInsn(ISTORE,0); m.visitVarInsn(ILOAD,0); m.visitIntInsn(NEWARRAY,T_INT); m.visitInsn(POP); }),"p.T#f()I","CLINIT_SIDE_EFFECT");
        for (boolean atAllocation : List.of(false,true)) {
            refused(table(m -> {
                Label target = new Label(); m.visitInsn(ICONST_1); m.visitJumpInsn(GOTO,target);
                if (!atAllocation) { m.visitLabel(target); }
                m.visitInsn(ICONST_1);
                if (atAllocation) { m.visitLabel(target); }
                m.visitMultiANewArrayInsn("[[I",2); m.visitInsn(POP);
            }),"p.T#f()I","CLINIT_SIDE_EFFECT");
        }
        refused(table(m -> { Label back = new Label(); m.visitLabel(back); m.visitJumpInsn(GOTO,back); }),"p.T#f()I","CLINIT_SIDE_EFFECT");
    }

    @ParameterizedTest
    @ValueSource(ints={50,65586,196658})
    void major50IsRefusedForEveryMinorBeforeDefinition(int version) throws Exception {
        Ir.Document doc = document(table(version,ACC_PUBLIC|ACC_STATIC|ACC_FINAL,"I","java/lang/Object",null,null),"p.T#f()I");
        assertEquals(List.of("VERIFIER_CHOICE"), reasons(doc,"p.T#f()I"));
        var rs = ((Ir.Refused) doc.methods().getFirst()).reasons();
        assertEquals(2, rs.size()); // the independent class row and the constant read
        assertTrue(rs.getFirst().at().isEmpty());
        assertEquals(Optional.of(0), rs.getLast().at());
    }

    @Test
    void aReadThatThrowsRefusesTheWholeBatch() throws Exception {
        // Legal JVM field names that the method-handle API rejects, plus an otherwise good field.
        ClassWriter cw = ConstantProbes.table("p/T",V21,ACC_PUBLIC,"T");
        cw.visitField(ACC_PUBLIC|ACC_STATIC|ACC_FINAL,"<clinit>","I",null,null).visitEnd();
        ConstantProbes.readerOf(cw,"p/T","T");
        refused(Map.of("p.T",cw.toByteArray()),"p.T#f()I","CLINIT_SIDE_EFFECT");
        refused(table(m -> { m.visitInsn(ICONST_1);m.visitInsn(ICONST_0);m.visitInsn(IDIV);m.visitInsn(POP); }),"p.T#f()I","CLINIT_SIDE_EFFECT");
    }

    @Test
    void theFreshThreadDoesNotReuseCallerStateAndVmErrorsCannotBecomeReasons() throws Exception {
        Thread caller = Thread.currentThread();
        InheritableThreadLocal<String> local = new InheritableThreadLocal<>(); local.set("caller");
        try {
            assertNull(ConstantExtraction.thread("p.T#f()I", () -> { assertNotSame(caller,Thread.currentThread()); assertNull(local.get()); }));
        } finally { local.remove(); }
        for (VirtualMachineError failure : List.of(new OutOfMemoryError("test"),new StackOverflowError("test"),new InternalError("test"))) {
            Throwable caught = ConstantExtraction.thread("p.T#f()I", () -> { throw new java.lang.reflect.InvocationTargetException(failure); });
            LiftFailure lifted = assertThrows(LiftFailure.class,() -> ConstantExtraction.vmFailure("p.T#f()I",caught));
            assertTrue(lifted.getMessage().contains("p.T#f()I"));
            assertSame(failure,lifted.getCause());
        }
        CountDownLatch releaseWorker = new CountDownLatch(1);
        CountDownLatch workerFinished = new CountDownLatch(1);
        // Keep the worker alive until join has observed the caller's interrupt.
        caller.interrupt();
        try {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ConstantExtraction.thread("p.T#f()I", () -> {
                try { releaseWorker.await(); }
                finally { workerFinished.countDown(); }
            }));
            assertInstanceOf(InterruptedException.class, failure.getCause());
            assertTrue(failure.getMessage().contains("p.T#f()I"));
            assertTrue(caller.isInterrupted(), "the tool failure preserves the caller's interrupt");
        } finally {
            Thread.interrupted();
            releaseWorker.countDown();
            workerFinished.await();
        }
    }
}
