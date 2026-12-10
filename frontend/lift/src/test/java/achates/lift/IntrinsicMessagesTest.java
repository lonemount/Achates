package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;

/** M6-T1c F1: L29's message form, and section 7.1's refusals outside that form, including closure propagation. */
@Tag("fast")
class IntrinsicMessagesTest {
    private static final String OWNER = "kotlin/jvm/internal/Intrinsics";
    private static final String DESC = "(Ljava/lang/Object;Ljava/lang/String;)V";
    private static final String ARRAY = "([I)V";

    @ParameterizedTest
    @ValueSource(strings = {"checkNotNull", "checkNotNullParameter", "checkNotNullExpressionValue"})
    void messagesOutsideTheTextEntryFormAreRefusedWithoutStoppingTheRun(String name) throws Exception {
        Map<String, byte[]> classes = new Asm("a.Messages", true).method("direct", ARRAY, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, OWNER, name, DESC, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("local", ARRAY, mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, OWNER, name, DESC, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("block", ARRAY, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.ACONST_NULL);
            Label call = new Label();
            mv.visitJumpInsn(Opcodes.GOTO, call);
            mv.visitLabel(call);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, OWNER, name, DESC, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("parameter", "([ILjava/lang/String;)V", mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, OWNER, name, DESC, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("caller", ARRAY, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/Messages", "direct", ARRAY, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("literal", ARRAY, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn("message");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, OWNER, name, DESC, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("separatedLiteral", ARRAY, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitLdcInsn("message");
            mv.visitInsn(Opcodes.NOP);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, OWNER, name, DESC, false);
            mv.visitInsn(Opcodes.RETURN);
        }).method("plain", ARRAY, mv -> {
            mv.visitInsn(Opcodes.RETURN);
        }).classes();
        Built pinned = new Built("javac", Ir.Compiler.javac, classes, Compile.classPath("kotlinc", classes));
        String external = "UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#" + name + DESC;
        String direct = "a.Messages#direct" + ARRAY;
        String caller = "a.Messages#caller" + ARRAY;
        for (Lifter.Dialect dialect : List.of(Lifter.Dialect.M3, Lifter.Dialect.M4)) {
            for (boolean closure : List.of(false, true)) {
                List<BlockForm.Method> run = Lifter.liftBlocks(pinned.classPath(), List.of(direct, caller,
                        "a.Messages#local" + ARRAY, "a.Messages#block" + ARRAY, "a.Messages#literal" + ARRAY,
                        "a.Messages#parameter([ILjava/lang/String;)V", "a.Messages#separatedLiteral" + ARRAY,
                        "a.Messages#plain" + ARRAY), pinned.compiler(), closure, dialect);
                assertEquals(8, run.size(), "no platform intrinsic is added to the closure");
                assertEquals(List.of(external + "@2"), BlockLift.reasonsOf(run, direct));
                assertEquals(List.of(external + "@4"), BlockLift.reasonsOf(run, "a.Messages#local" + ARRAY));
                assertEquals(List.of(external + "@5"), BlockLift.reasonsOf(run, "a.Messages#block" + ARRAY));
                // Section 7: a step-1 refusal is never given the analysis-stage message row.
                assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/String;"),
                        BlockLift.reasonsOf(run, "a.Messages#parameter([ILjava/lang/String;)V"));
                assertEquals(List.of("UNSUPPORTED_INSN:ldc@1"),
                        BlockLift.reasonsOf(run, "a.Messages#separatedLiteral" + ARRAY));
                assertEquals(List.of("UNKNOWN_EXTERNAL:" + direct + "@1"), BlockLift.reasonsOf(run, caller));
                assertEquals("0: check.nonnull(p0); return -> exit\n",
                        BlockLift.show((BlockForm.Lifted) BlockLift.of(run, "a.Messages#literal" + ARRAY)));
                assertEquals("0: return -> exit\n",
                        BlockLift.show((BlockForm.Lifted) BlockLift.of(run, "a.Messages#plain" + ARRAY)));
            }
            // Only the caller is an entry: the unsupported callee must still become a refused record with --closure.
            List<BlockForm.Method> closure = Lifter.liftBlocks(pinned.classPath(), List.of(caller),
                    pinned.compiler(), true, dialect);
            assertEquals(2, closure.size());
            assertEquals(List.of(external + "@2"), BlockLift.reasonsOf(closure, direct));
            assertEquals(List.of("UNKNOWN_EXTERNAL:" + direct + "@1"), BlockLift.reasonsOf(closure, caller));
        }
    }
}
