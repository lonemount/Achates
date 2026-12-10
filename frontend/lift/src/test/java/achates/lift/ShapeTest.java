package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * {@link Translator#shape}: the block form that section 7 step 3 asks the structurer about for a method that is not translated
 * (a call whose callee cannot have a model, L19). It is the translation with each call given the stack effect of its descriptor
 * alone, so that the blocks, their terminators and the blocks without a statement (13.1: the trivial ones, which jump threading
 * drops) are those the method would have if its callees had models. The structurer's verdict on it is a reason of the method
 * (the real structurer's, in {@code frontend/structure}: {@code UntranslatedCallerTest}).
 */
@Tag("fast")
class ShapeTest {
    private static final String SOURCE = """
            package p;
            public class S {
                static int g(int x) { return x * 3 + 1; }
                static long w(long x, int y) { return x + y; }
                static int branchy(int n) { int s = 0; for (int i = 0; i < n; i++) { if ((i & 1) == 0) s += g(i); else s -= g(s); } return s; }
                static int sw(int n) { switch (n) { case 1: return g(1); case 2: n = g(n); break; case 7: n = (int) w(n, n); default: n++; } return n; }
                static long mixed(long a, int b) { long r = w(a, b); g(b); return r + w(r, g(b)); }
                static int pending(int a, int b) { return (a > 0 ? 1 : g(b)) + (b > 0 ? g(a) : 2); }
                static int selfRec(int n) { return n <= 0 ? 0 : 1 + selfRec(n - 1); }
            }
            """;

    private record Input(ClassNode cn, MethodNode mn, byte[] bytes, String id) {}

    private static Input input(Map<String, byte[]> classes, String className, String id) throws Exception {
        byte[] bytes = classes.get(className);
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String desc = id.substring(id.indexOf('('));
        MethodNode mn = cn.methods.stream().filter(m -> m.name.equals(name) && m.desc.equals(desc)).findFirst().orElseThrow();
        return new Input(cn, mn, bytes, id);
    }

    private static BlockForm.Method translate(Input in, boolean shape) throws Exception {
        Code code = Code.read(in.id(), in.bytes(), in.mn());
        Frame<BasicValue>[] frames = TypeAnalysis.analyze(in.id(), in.cn(), in.mn());
        return shape ? Translator.shape(in.id(), Ir.Compiler.javac, in.mn(), code, frames)
                : Translator.liftBlocks(in.id(), Ir.Compiler.javac, in.mn(), code, frames);
    }

    private static BlockForm.Lifted shape(Map<String, byte[]> classes, String className, String id) throws Exception {
        return assertInstanceOf(BlockForm.Lifted.class, translate(input(classes, className, id), true), id);
    }

    /** A class {@code a.S} of public static methods over {@code Object}-returning helpers, one method assembled by {@code body}. */
    private static BlockForm.Lifted assembled(String desc, java.util.function.Consumer<MethodVisitor> body) throws Exception {
        Asm asm = new Asm("a.S", true).method("m", desc, body);
        return shape(asm.classes(), "a.S", asm.id("m", desc));
    }

    private static List<List<Class<?>>> statements(BlockForm.Lifted m) {
        List<List<Class<?>>> out = new ArrayList<>();
        for (BlockForm.Block b : m.blocks()) {
            out.add(b.statements().stream().<Class<?>>map(Object::getClass).toList());
        }
        return out;
    }

    private static void call(MethodVisitor mv, String name, String desc) {
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/S", name, desc, false);
    }

    // ---- a method that is translated has the shape of its translation ----

    @Test
    void theShapeOfAMethodWhoseCallsAllHaveModelsIsItsTranslationBlockForBlock() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.S", SOURCE);
        int compared = 0;
        for (String name : List.of("branchy(I)I", "sw(I)I", "mixed(JI)J", "pending(II)I", "selfRec(I)I", "g(I)I", "w(JI)J")) {
            String id = "p.S#" + name;
            BlockForm.Method real = translate(input(classes, "p.S", id), false);
            BlockForm.Method shaped = translate(input(classes, "p.S", id), true);
            assertTrue(real instanceof BlockForm.Lifted, id);
            assertEquals(real, shaped, id + ": a shape differs from the translation of a method whose callees have models");
            compared += ((BlockForm.Lifted) real).blocks().size();
        }
        assertTrue(compared > 20, "the sample has branches, loops and a switch: " + compared + " blocks");
    }

    // ---- a call of any signature has the stack effect of its descriptor ----

    @Test
    void aVoidCalleeLeavesNothingOnTheStackAndIsOneStatement() throws Exception {
        BlockForm.Lifted m = assembled("(I)I", mv -> {
            call(mv, "v", "()V");
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            call(mv, "u", "(I)V");
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals(List.of(List.of(Ir.CallStmt.class, Ir.CallStmt.class, Ir.Return.class)), statements(m));
        Ir.CallStmt second = (Ir.CallStmt) m.blocks().get(0).statements().get(1);
        assertEquals(1, second.call().args().size(), "the argument is popped: the entry that iload_0 pushed");
        assertEquals("a.S#u(I)V", second.call().target());
        assertEquals(List.of(), m.locals(), "no temporary: a void call has no result");
    }

    @Test
    void aResultThatIsNotAnIntOrALongIsAnEntryOfItsSizeAndADroppedOneIsNoTemporary() throws Exception {
        BlockForm.Lifted m = assembled("(I)I", mv -> {
            call(mv, "f", "()F");        // a float: one word
            call(mv, "g", "(F)F");       // taken as an argument, a float again
            mv.visitInsn(Opcodes.POP);   // dropped by the next instruction of the block: the statement call
            call(mv, "d", "()D");        // a double: two words, one entry
            mv.visitInsn(Opcodes.POP2);  // dropped: the statement call
            call(mv, "r", "()Ljava/lang/Object;");
            call(mv, "r", "()Ljava/lang/Object;");
            mv.visitInsn(Opcodes.SWAP);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.POP);   // two references swapped and dropped: no statement
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals(List.of(List.of(Ir.AssignCall.class, Ir.CallStmt.class, Ir.CallStmt.class, Ir.AssignCall.class, Ir.AssignCall.class, Ir.Return.class)), statements(m));
        assertEquals(List.of("t1", "t2", "t3"), m.locals().stream().map(Ir.Local::name).toList());
        assertEquals(List.of(Ir.Type.I, Ir.Type.I, Ir.Type.I), m.locals().stream().map(Ir.Local::type).toList());
    }

    @Test
    void aDoubleIsOneEntryOfTwoWordsLikeALongForTheStackInstructions() throws Exception {
        BlockForm.Lifted m = assembled("(I)I", mv -> {
            call(mv, "d", "()D");
            mv.visitInsn(Opcodes.DUP2);  // copies the double: one entry of two words
            mv.visitInsn(Opcodes.POP2);  // drops the copy
            call(mv, "e", "(D)J");       // takes the double and leaves a long
            mv.visitInsn(Opcodes.POP2);  // drops the long: the statement call
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals(List.of(List.of(Ir.AssignCall.class, Ir.CallStmt.class, Ir.Return.class)), statements(m));
        Ir.AssignCall first = (Ir.AssignCall) m.blocks().get(0).statements().get(0);
        assertEquals(Ir.Type.J, m.locals().stream().filter(l -> l.name().equals(first.local())).findFirst().orElseThrow().type(), "a double is typed by its size: J");
        assertEquals(List.of(new Ir.Load(new Ir.LocalPlace(first.local()))), ((Ir.CallStmt) m.blocks().get(0).statements().get(1)).call().args());
    }

    @Test
    void aNarrowResultIsAnIntEntryThatAStoreAndACallCanTake() throws Exception {
        BlockForm.Lifted m = assembled("(I)I", mv -> {
            call(mv, "c", "()C");
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            call(mv, "b", "(B)S");
            mv.visitVarInsn(Opcodes.ISTORE, 2);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 2);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals(List.of(List.of(Ir.AssignCall.class, Ir.Assign.class, Ir.AssignCall.class, Ir.Assign.class, Ir.Return.class)), statements(m));
    }

    @Test
    void aReferenceBelowTheValueReturnedIsDroppedWithoutAFlush() throws Exception {
        BlockForm.Lifted m = assembled("(I)I", mv -> {
            call(mv, "r", "()Ljava/lang/Object;");
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals(List.of(List.of(Ir.AssignCall.class, Ir.Return.class)), statements(m));
        assertTrue(m.blocks().get(0).terminator() instanceof BlockForm.Exit);
    }

    @Test
    void aBranchAroundACallGivesTheBlocksOfTheMethodAndABlockWithNoStatementStaysTrivial() throws Exception {
        BlockForm.Lifted m = assembled("(I)I", mv -> {
            Label other = new Label();
            Label join = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, other);
            call(mv, "v", "()V");
            mv.visitJumpInsn(Opcodes.GOTO, join);
            mv.visitLabel(other);
            mv.visitJumpInsn(Opcodes.GOTO, join);
            mv.visitLabel(join);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        // the block of the call has a statement, so it is not trivial (13.1); the block that is only a goto has none, and is
        assertEquals(List.of(List.of(), List.of(Ir.CallStmt.class), List.of(), List.of(Ir.Return.class)), statements(m));
        assertEquals(List.of(new BlockForm.Goto(3)), List.of(m.blocks().get(2).terminator()));
    }

    // ---- what a shape does not accept ----

    @Test
    void aCallThatIsNotACallOfL19IsAFailureEvenInAShape() throws Exception {
        // a boolean parameter is step 1's: the method would have been refused before any translation
        Asm asm = new Asm("a.S", true).method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            call(mv, "z", "(Z)V");
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        LiftFailure e = assertThrows(LiftFailure.class, () -> translate(input(asm.classes(), "a.S", asm.id("m", "(I)I")), true));
        assertTrue(e.getMessage().contains("reached the translator"), e.getMessage());
    }

    @Test
    void theTranslationOfAMethodStillRefusesACalleeThatHasNoModelSignature() throws Exception {
        Asm asm = new Asm("a.S", true).method("m", "(I)I", mv -> {
            call(mv, "v", "()V");
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Input in = input(asm.classes(), "a.S", asm.id("m", "(I)I"));
        LiftFailure e = assertThrows(LiftFailure.class, () -> translate(in, false));
        assertTrue(e.getMessage().contains("reached the translator"), e.getMessage());
        // and with the same instructions a shape is lifted
        assertInstanceOf(BlockForm.Lifted.class, translate(in, true));
    }

    @Test
    void aMethodEnteredWithAReferenceIsRefusedByTheTypeRowAndTheTranslatorFailsOnIt() throws Exception {
        // a reference on the stack across a branch: L15's row, which the lifter reads before it asks for a shape
        Asm asm = new Asm("a.S", true).method("m", "(I)I", mv -> {
            Label l = new Label();
            call(mv, "r", "()Ljava/lang/Object;");
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, l);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Input in = input(asm.classes(), "a.S", asm.id("m", "(I)I"));
        Code code = Code.read(in.id(), in.bytes(), in.mn());
        Frame<BasicValue>[] frames = TypeAnalysis.analyze(in.id(), in.cn(), in.mn());
        assertEquals(List.of(7, 10), TypeRows.reasons(in.id(), in.cn(), in.mn(), code, frames).stream().map(r -> r.at().orElseThrow()).toList());
        // the translator is not asked about such a method; if it is, it fails and does not write a form with an entry it cannot hold
        assertThrows(LiftFailure.class, () -> translate(in, true));
    }
}
