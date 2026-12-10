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
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** A caller that verifies can fail at new; refusal precedes analysis and never emits an invalid class record. */
@Tag("fast")
class ClassLoadingTest {
    private static final String ENTRY = "p.Entry#pop()I";

    @ParameterizedTest
    @ValueSource(strings = {"duplicate", "verify", "future"})
    void allocationErrorsRefuseTheCallerInsteadOfFailingTheDocument(String problem) throws Exception {
        Map<String, byte[]> classes = classes(problem, false, false);
        String error = switch (problem) {
            case "duplicate" -> "java.lang.ClassFormatError";
            case "verify" -> "java.lang.VerifyError";
            case "future" -> "java.lang.UnsupportedClassVersionError";
            default -> throw new AssertionError(problem);
        };
        assertEquals(IrInterp.Outcome.throwsClass(error), Jvm.invoke(Jvm.method(classes, ENTRY)));
        if (problem.equals("duplicate")) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> assertRefusedDocument(classes));
            assertEquals("p.C", failure.methodId());
            assertTrue(failure.getMessage().contains("CF2: duplicate field x:I"));
        } else {
            assertRefusedDocument(classes);
        }
    }

    @ParameterizedTest
    @ValueSource(booleans = {false, true})
    void aModeledExceptionMustLoadEvenWhenDroppedBeforeOrAfterItsConstructor(boolean callConstructor) throws Exception {
        Map<String, byte[]> classes = classes("future", true, callConstructor);
        assertEquals(IrInterp.Outcome.throwsClass("java.lang.UnsupportedClassVersionError"), Jvm.invoke(Jvm.method(classes, ENTRY)));
        assertRefusedDocument(classes);
    }

    @Test
    void aValidClassNeedsNoConstructorAndItsInitializerNeverRunsDuringLifting() throws Exception {
        Map<String, byte[]> classes = classes("good", false, false);
        String key = "m4t1c.classloading.good"; // a private observation key, not an achates.* test-location input
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/C", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        mv.visitCode();
        mv.visitLdcInsn(key);
        mv.visitLdcInsn("ran");
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
        mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(2, 0);
        mv.visitEnd();
        cw.visitEnd();
        classes.put("p.C", cw.toByteArray()); // no <init>: new C; pop is valid without one
        System.clearProperty(key);
        try {
            assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(Built.javac(classes), true, ENTRY), ENTRY));
            assertNull(System.getProperty(key));
            assertEquals(IrInterp.Outcome.returns(1), Jvm.invoke(Jvm.method(classes, ENTRY)));
            assertEquals("ran", System.getProperty(key)); // the control actually initializes C when executed
        } finally {
            System.clearProperty(key);
        }
    }

    private static void assertRefusedDocument(Map<String, byte[]> classes) throws Exception {
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(ENTRY), Ir.Compiler.javac, true,
                method -> { throw new AssertionError("a rejected allocation must not reach the structurer"); }, Lifter.Dialect.M4);
        Ir.Refused refused = assertInstanceOf(Ir.Refused.class, doc.methods().get(0));
        assertEquals(List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("new"), Optional.of(0), Optional.empty())), refused.reasons());
        assertEquals(List.of(), doc.classes());
    }

    private static Map<String, byte[]> classes(String problem, boolean exception, boolean callConstructor) {
        String superclass = exception ? "java/lang/RuntimeException" : "java/lang/Object";
        ClassWriter cw = new ClassWriter(0);
        cw.visit(problem.equals("future") ? Opcodes.V22 : Opcodes.V21, Opcodes.ACC_PUBLIC, "p/C", null, superclass, null);
        if (problem.equals("duplicate")) {
            cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
            cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        }
        if (problem.equals("verify")) {
            MethodVisitor bad = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bad", "()I", null, null);
            bad.visitCode();
            bad.visitVarInsn(Opcodes.ILOAD, 0); // no locals: ASM parses it but the JVM must reject the holder
            bad.visitInsn(Opcodes.IRETURN);
            bad.visitMaxs(1, 0);
            bad.visitEnd();
        }
        if (exception) {
            MethodVisitor init = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
            init.visitCode();
            init.visitVarInsn(Opcodes.ALOAD, 0);
            init.visitMethodInsn(Opcodes.INVOKESPECIAL, superclass, "<init>", "()V", false);
            init.visitInsn(Opcodes.RETURN);
            init.visitMaxs(1, 1);
            init.visitEnd();
        }
        cw.visitEnd();
        Map<String, byte[]> classes = new HashMap<>();
        classes.put("p.C", cw.toByteArray());
        cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/Entry", null, "java/lang/Object", null);
        MethodVisitor pop = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "pop", "()I", null, null);
        pop.visitCode();
        pop.visitTypeInsn(Opcodes.NEW, "p/C");
        if (callConstructor) {
            pop.visitInsn(Opcodes.DUP);
            pop.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/C", "<init>", "()V", false);
        }
        pop.visitInsn(Opcodes.POP);
        pop.visitInsn(Opcodes.ICONST_1);
        pop.visitInsn(Opcodes.IRETURN);
        pop.visitMaxs(2, 0);
        pop.visitEnd();
        cw.visitEnd();
        classes.put("p.Entry", cw.toByteArray());
        return classes;
    }
}
