package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Field resolution loads its owner before the null check; a refusal must precede class-record emission. */
@Tag("fast")
class NullFieldLoadingTest {
    private static final String ENTRY = "p.FieldEntry#access()I";
    private static final String KEY = "m4t1c.fieldloading.good";

    @ParameterizedTest
    @CsvSource({"duplicate,false", "duplicate,true", "future,false", "future,true", "hierarchy,false", "hierarchy,true"})
    void nullFieldAccessRefusesAnUnloadableOwnerWithoutFailingTheDocument(String problem, boolean put) throws Exception {
        Map<String, byte[]> classes = classes(problem, put);
        String error = switch (problem) {
            case "duplicate" -> "java.lang.ClassFormatError";
            case "future" -> "java.lang.UnsupportedClassVersionError";
            case "hierarchy" -> "java.lang.IncompatibleClassChangeError";
            default -> throw new AssertionError(problem);
        };
        assertEquals(IrInterp.Outcome.throwsClass(error), Jvm.invoke(Jvm.method(classes, ENTRY)));
        if (problem.equals("duplicate")) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> assertRefusedDocument(classes, put));
            assertEquals("p.FieldOwner", failure.methodId());
            assertTrue(failure.getMessage().contains("CF2: duplicate field x:I"));
        } else {
            assertRefusedDocument(classes, put);
        }
    }

    @ParameterizedTest
    @ValueSource(booleans = {false, true})
    void theSharedAllocationCheckConservativelyRefusesAnOwnerThatLoadsButDoesNotVerify(boolean put) throws Exception {
        Map<String, byte[]> classes = classes("verify", put);
        // Field resolution does not verify the owner. The same round-4 check also requires linking, so this refusal is conservative.
        assertEquals(IrInterp.Outcome.throwsClass("java.lang.NullPointerException"), Jvm.invoke(Jvm.method(classes, ENTRY)));
        assertRefusedDocument(classes, put);
    }

    @ParameterizedTest
    @ValueSource(booleans = {false, true})
    void aValidOwnerStillLiftsAndItsInitializerDoesNotRun(boolean put) throws Exception {
        Map<String, byte[]> classes = classes("good", put);
        System.clearProperty(KEY);
        try {
            BlockForm.Lifted lifted = assertInstanceOf(BlockForm.Lifted.class,
                    BlockLift.of(BlockLift.m4(Built.javac(classes), true, ENTRY), ENTRY));
            assertNull(System.getProperty(KEY));
            var entry = Jvm.method(classes, ENTRY);
            var npe = IrInterp.Outcome.throwsClass("java.lang.NullPointerException");
            assertEquals(npe, Jvm.invoke(entry));
            assertEquals(npe, BlockInterp.run(lifted, 100));
            assertNull(System.getProperty(KEY));
            Class.forName("p.FieldOwner", true, entry.getDeclaringClass().getClassLoader());
            assertEquals("ran", System.getProperty(KEY)); // confirm the observation actually detects initialization
        } finally {
            System.clearProperty(KEY);
        }
    }

    private static void assertRefusedDocument(Map<String, byte[]> classes, boolean put) throws Exception {
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(ENTRY), Ir.Compiler.javac, true,
                method -> { throw new AssertionError("a refused field instruction must not reach the structurer"); }, Lifter.Dialect.M4);
        Ir.Refused refused = assertInstanceOf(Ir.Refused.class, doc.methods().get(0));
        assertEquals(List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of(put ? "putfield" : "getfield"),
                Optional.of(put ? 2 : 1), Optional.of(7))), refused.reasons());
        assertEquals(List.of(), doc.classes());
    }

    private static Map<String, byte[]> classes(String problem, boolean put) {
        Map<String, byte[]> classes = new HashMap<>();
        ClassWriter cw = new ClassWriter(0);
        if (problem.equals("hierarchy")) {
            cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/NotInterface", null, "java/lang/Object", null);
            cw.visitEnd();
            classes.put("p.NotInterface", cw.toByteArray());
            cw = new ClassWriter(0);
        }
        cw.visit(problem.equals("future") ? Opcodes.V22 : Opcodes.V21, Opcodes.ACC_PUBLIC, "p/FieldOwner", null,
                "java/lang/Object", problem.equals("hierarchy") ? new String[]{"p/NotInterface"} : null);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        if (problem.equals("duplicate")) {
            cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        }
        if (problem.equals("verify")) {
            MethodVisitor bad = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bad", "()I", null, null);
            bad.visitCode();
            bad.visitVarInsn(Opcodes.ILOAD, 0);
            bad.visitInsn(Opcodes.IRETURN);
            bad.visitMaxs(1, 0); // ASM can parse this; loading succeeds, linking fails verification
            bad.visitEnd();
        }
        if (problem.equals("good")) {
            MethodVisitor init = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
            init.visitCode();
            init.visitLdcInsn(KEY);
            init.visitLdcInsn("ran");
            init.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty",
                    "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
            init.visitInsn(Opcodes.POP);
            init.visitInsn(Opcodes.RETURN);
            init.visitMaxs(2, 0);
            init.visitEnd();
        }
        cw.visitEnd();
        classes.put("p.FieldOwner", cw.toByteArray());
        cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/FieldEntry", null, "java/lang/Object", null);
        MethodVisitor access = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "access", "()I", null, null);
        access.visitCode();
        access.visitInsn(Opcodes.ACONST_NULL);
        if (put) {
            access.visitInsn(Opcodes.ICONST_1);
        }
        Label field = new Label();
        access.visitLabel(field);
        access.visitLineNumber(7, field);
        access.visitFieldInsn(put ? Opcodes.PUTFIELD : Opcodes.GETFIELD, "p/FieldOwner", "x", "I");
        if (put) {
            access.visitInsn(Opcodes.ICONST_1);
        }
        access.visitInsn(Opcodes.IRETURN);
        access.visitMaxs(2, 0);
        access.visitEnd();
        cw.visitEnd();
        classes.put("p.FieldEntry", cw.toByteArray());
        return classes;
    }
}
