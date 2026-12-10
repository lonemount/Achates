package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;

/**
 * Every row of the table in {@code docs/ir-spec.md} section 7, on {@code javac}'s bytecode and on assembled classes. A
 * reason is written {@code CODE[:detail][@offset]}. The offsets are those of {@code javap -c}, worked out by hand from the
 * instruction sizes: the expected values here are not the lifter's output.
 */
@Tag("fast")
class RefusalTest {
    private static final String SOURCE = """
            package p;
            public class R {
                public static int ok(int a) { return a; }
                public static float f(float a) { return a; }
                public static double d(double a, long b) { return a; }
                public static void v() { }
                public static byte b(byte a) { return a; }
                public static short s(short a) { return a; }
                public static char c(char a) { return a; }
                public static int[] arr(int[] a) { return a; }
                public int inst(int a) { return a; }
                public static synchronized int sync(int a) { return a; }
                public static int block(Object o) { synchronized (o) { return 1; } }
                public static int lambda(int a) { java.util.function.IntSupplier s = () -> a; return s.getAsInt(); }
                public static int branch(int a) { if (a > 0) return 1; return 2; }
                public static int sw(int a) { switch (a) { case 1: return 1; case 100: return 2; default: return 3; } }
                public static int tsw(int a) { switch (a) { case 1: return 1; case 2: return 2; case 3: return 5; default: return 3; } }
                public static int call(int a) { return Math.abs(a); }
                public static int str(int a) { return "x".length() + a; }
                public static long cmp(long a, long b) { return a < b ? 1 : 2; }
                public static int narrowing(int a) { return (byte) a; }
                public static int thrower(int a) { throw new IllegalStateException(); }
                public static int tryCatch(int a, int b) { try { return a / b; } catch (ArithmeticException e) { return 0; } }
                static int counter = 5;
                static int field(int a) { return a + counter; }
            }
            """;

    private static List<String> reasons(Map<String, byte[]> classes, String id) throws Exception {
        return Lift.reasons(classes, id);
    }

    private static void expect(Map<String, byte[]> classes, String id, String... expected) throws Exception {
        Lift.expectReasons(classes, id, expected);
    }

    @Test
    void signatures() throws Exception {
        Map<String, byte[]> c = Compile.java("p.R", SOURCE);
        // float: the type as detail, once, then the instructions (by mnemonic, normalized) in offset order
        expect(c, "p.R#f(F)F", "FLOAT:F", "FLOAT:fload@0", "FLOAT:freturn@1");
        expect(c, "p.R#d(DJ)D", "FLOAT:D", "FLOAT:dload@0", "FLOAT:dreturn@1");
        // void, narrow types, arrays, `this`
        expect(c, "p.R#v()V", "UNSUPPORTED_TYPE:V", "UNSUPPORTED_INSN:return@0");
        expect(c, "p.R#b(B)B", "UNSUPPORTED_TYPE:B");
        expect(c, "p.R#s(S)S", "UNSUPPORTED_TYPE:S");
        expect(c, "p.R#c(C)C", "UNSUPPORTED_TYPE:C");
        expect(c, "p.R#arr([I)[I", "UNSUPPORTED_TYPE:[I", "UNSUPPORTED_INSN:aload@0", "UNSUPPORTED_INSN:areturn@1");
        expect(c, "p.R#inst(I)I", "UNSUPPORTED_TYPE:Lp/R;");
        // a constructor: `this`, void, and its instructions
        expect(c, "p.R#<init>()V", "UNSUPPORTED_TYPE:Lp/R;", "UNSUPPORTED_TYPE:V", "UNSUPPORTED_INSN:aload@0", "UNSUPPORTED_INSN:invokespecial@1", "UNSUPPORTED_INSN:return@4");
    }

    @Test
    void monitorsDynamicCallsAndHandlers() throws Exception {
        Map<String, byte[]> c = Compile.java("p.R", SOURCE);
        expect(c, "p.R#sync(I)I", "MONITOR");
        // aload_0 astore_1 aload_1 dup astore_2 monitorenter ...: a monitor reason at the instruction, among others
        List<String> block = reasons(c, "p.R#block(Ljava/lang/Object;)I");
        assertTrue(block.contains("UNSUPPORTED_TYPE:Ljava/lang/Object;"));
        assertTrue(block.stream().anyMatch(r -> r.startsWith("MONITOR@")), block.toString());
        assertTrue(block.stream().anyMatch(r -> r.startsWith("EXCEPTION_HANDLER@")), block.toString());
        // iload_0 (0), invokedynamic (1, five bytes), astore_1 (6), aload_1 (7), invokeinterface (8, five bytes), ireturn (13)
        expect(c, "p.R#lambda(I)I", "INVOKEDYNAMIC@1", "UNSUPPORTED_INSN:astore@6", "UNSUPPORTED_INSN:aload@7", "UNSUPPORTED_INSN:invokeinterface@8");
        // iload_0 (0), iload_1 (1), idiv (2), ireturn (3), astore_2 (4) is the handler, iconst_0 (5), ireturn (6)
        expect(c, "p.R#tryCatch(II)I", "EXCEPTION_HANDLER@4", "UNSUPPORTED_INSN:astore@4");
    }

    @Test
    void otherInstructions() throws Exception {
        Map<String, byte[]> c = Compile.java("p.R", SOURCE);
        // iload_0 (0), ifle (1, three bytes), iconst_1 (4), ireturn (5), iconst_2 (6), ireturn (7)
        expect(c, "p.R#branch(I)I", "UNSUPPORTED_INSN:ifle@1");
        // iload_0 (0), lookupswitch (1) padded to a multiple of four
        assertTrue(reasons(c, "p.R#sw(I)I").contains("UNSUPPORTED_INSN:lookupswitch@1"));
        assertTrue(reasons(c, "p.R#tsw(I)I").contains("UNSUPPORTED_INSN:tableswitch@1"));
        // iload_0 (0), invokestatic (1), ireturn (4)
        expect(c, "p.R#call(I)I", "UNSUPPORTED_INSN:invokestatic@1");
        // ldc "x" (0, two bytes), invokevirtual (2, three bytes), iload_0 (5), iadd (6), ireturn (7)
        expect(c, "p.R#str(I)I", "UNSUPPORTED_INSN:ldc@0", "UNSUPPORTED_INSN:invokevirtual@2");
        // lload_0 (0), lload_2 (1), lcmp (2), ifge (3)
        List<String> cmp = reasons(c, "p.R#cmp(JJ)J");
        assertTrue(cmp.contains("UNSUPPORTED_INSN:lcmp@2") && cmp.contains("UNSUPPORTED_INSN:ifge@3"), cmp.toString());
        // iload_0 (0), i2b (1), ireturn (2)
        expect(c, "p.R#narrowing(I)I", "UNSUPPORTED_INSN:i2b@1");
        // new (0), dup (3), invokespecial (4), athrow (7): `dup` is translated, so it gives no reason
        expect(c, "p.R#thrower(I)I", "UNSUPPORTED_INSN:new@0", "UNSUPPORTED_INSN:invokespecial@4", "UNSUPPORTED_INSN:athrow@7");
        // a class initializer: void, putstatic
        List<String> clinit = reasons(c, "p.R#<clinit>()V");
        assertTrue(clinit.contains("UNSUPPORTED_TYPE:V") && clinit.contains("UNSUPPORTED_INSN:putstatic@1"), clinit.toString());
        // iload_0 (0), getstatic (1): a field read
        assertTrue(reasons(c, "p.R#field(I)I").contains("UNSUPPORTED_INSN:getstatic@1"), reasons(c, "p.R#field(I)I").toString());
    }

    @Test
    void assembledInstructionsThatJavacDoesNotWrite() throws Exception {
        Asm asm = new Asm("a.A")
                .method("monitors", "()I", mv -> {
                    mv.visitInsn(Opcodes.ACONST_NULL);
                    mv.visitInsn(Opcodes.MONITORENTER);
                    mv.visitInsn(Opcodes.ACONST_NULL);
                    mv.visitInsn(Opcodes.MONITOREXIT);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("nop", "()I", mv -> {
                    mv.visitInsn(Opcodes.NOP);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("subroutine", "()I", mv -> {
                    Label l = new Label();
                    mv.visitJumpInsn(Opcodes.JSR, l);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                    mv.visitLabel(l);
                    mv.visitVarInsn(Opcodes.ASTORE, 0);
                    mv.visitVarInsn(Opcodes.RET, 0);
                })
                .method("constants", "()I", mv -> {
                    mv.visitLdcInsn("s");
                    mv.visitInsn(Opcodes.POP);
                    mv.visitLdcInsn(1.5f);
                    mv.visitInsn(Opcodes.POP);
                    mv.visitLdcInsn(1.5d);
                    mv.visitInsn(Opcodes.POP2);
                    mv.visitLdcInsn(Type.getType(String.class));
                    mv.visitInsn(Opcodes.POP);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("deadCode", "()I", mv -> {
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("deadCodeAndAReason", "()I", mv -> {
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitInsn(Opcodes.NOP);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("returnsFirst", "()J", mv -> {
                    mv.visitInsn(Opcodes.LCONST_0);
                    mv.visitInsn(Opcodes.LRETURN);
                    mv.visitInsn(Opcodes.LCONST_1);
                    mv.visitInsn(Opcodes.LRETURN);
                });
        Map<String, byte[]> c = asm.classes();
        expect(c, "a.A#monitors()I", "UNSUPPORTED_INSN:aconst_null@0", "MONITOR@1", "UNSUPPORTED_INSN:aconst_null@2", "MONITOR@3");
        expect(c, "a.A#nop()I", "UNSUPPORTED_INSN:nop@0"); // Lifter.lift, M1's subset, is frozen until M2-T2c; the block form translates nop (L21, NopTest)
        expect(c, "a.A#subroutine()I", "UNSUPPORTED_INSN:jsr@0", "UNSUPPORTED_INSN:astore@5", "UNSUPPORTED_INSN:ret@6");
        // ldc of a String, a float, a double and a class: each by its kind, at the instruction
        expect(c, "a.A#constants()I", "UNSUPPORTED_INSN:ldc@0", "FLOAT:ldc@3", "FLOAT:ldc@6", "UNSUPPORTED_INSN:ldc@10");
        // the last row: only when nothing else is found; the detail is the mnemonic of the first instruction after the return
        expect(c, "a.A#deadCode()I", "UNSUPPORTED_INSN:iconst_1@2");
        expect(c, "a.A#returnsFirst()J", "UNSUPPORTED_INSN:lconst_1@2");
        expect(c, "a.A#deadCodeAndAReason()I", "UNSUPPORTED_INSN:nop@3"); // not iconst_1@2: a reason was found, so the last row is not applied
    }

    @Test
    void lineNumbersOfReasonsOnlyWhenTheyHaveAnOffset() throws Exception {
        Map<String, byte[]> c = Compile.java("p.R", SOURCE);
        Ir.Refused f = (Ir.Refused) Lifter.lift(ClassPath.ofClasses(c), List.of("p.R#f(F)F"), Ir.Compiler.javac).methods().get(0);
        assertEquals(java.util.Optional.empty(), f.reasons().get(0).line()); // FLOAT:F has no offset, so no line
        assertEquals(java.util.Optional.of(4), f.reasons().get(1).line());
        // without a LineNumberTable: no line anywhere
        Map<String, byte[]> noLines = Compile.java("p.R", SOURCE, "-g:none");
        Ir.Refused g = (Ir.Refused) Lifter.lift(ClassPath.ofClasses(noLines), List.of("p.R#f(F)F"), Ir.Compiler.javac).methods().get(0);
        assertTrue(g.reasons().stream().allMatch(r -> r.line().isEmpty()));
    }

    @Test
    void aRefusalNeverStopsTheOtherMethods() throws Exception {
        Map<String, byte[]> c = Compile.java("p.R", SOURCE);
        Ir.Document doc = Lifter.lift(ClassPath.ofClasses(c), List.of("p.R#branch(I)I", "p.R#ok(I)I", "p.R#f(F)F", "p.R#thrower(I)I"), Ir.Compiler.javac);
        assertEquals(List.of("p.R#branch(I)I", "p.R#f(F)F", "p.R#ok(I)I", "p.R#thrower(I)I"), doc.methods().stream().map(Ir.Method::id).toList());
        assertTrue(doc.methods().get(2) instanceof Ir.Lifted);
        assertEquals(3, doc.methods().stream().filter(m -> m instanceof Ir.Refused).count());
    }
}
