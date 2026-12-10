package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * The type analysis and its cross-check against the StackMapTable ({@code docs/ir-spec.md} L1, L12; PLAN 3.3). M1's
 * methods have no frames, so the cross-check is tested directly on compiled classes with branches (M2 relies on it), on
 * frames that are changed to disagree, and, through the lifter, on assembled straight-line methods that carry a frame.
 */
@Tag("fast")
class AnalysisTest {
    private static final String SOURCE = """
            package p;
            public class B {
                public static int abs(int a) { if (a < 0) return -a; return a; }
                public static int loop(int n) { int s = 0; for (int i = 0; i < n; i++) { s += i; } return s; }
                public static long longs(long a, int b) { long x = a; if (b > 0) x = a + 1; while (x > 100) x = x / 2; return x; }
                public static int merge(int a) { int r; if (a > 0) r = 1; else r = 2; return r; }
                public static int ternary(int a) { return a > 0 ? 1 : 2; }
                public static int undefined(int a) { if (a > 0) { int q = 1; } return a; }
                public static int len(String s) { int n = 0; if (s != null) n = s.length(); return n; }
                public static boolean flag(boolean p, int a) { return p ? a > 0 : a < 0; }
            }
            """;

    private static ClassNode read(byte[] classFile) {
        ClassNode cn = new ClassNode();
        new ClassReader(classFile).accept(cn, ClassReader.EXPAND_FRAMES);
        return cn;
    }

    private static MethodNode method(ClassNode cn, String name) {
        return cn.methods.stream().filter(m -> m.name.equals(name)).findFirst().orElseThrow();
    }

    private static List<FrameNode> frames(MethodNode mn) {
        List<FrameNode> out = new ArrayList<>();
        for (AbstractInsnNode n : mn.instructions) {
            if (n instanceof FrameNode f) {
                out.add(f);
            }
        }
        return out;
    }

    @Test
    void theAnalysisAndTheStackMapTableAgreeOnEveryMethodWithBranches() throws Exception {
        byte[] classFile = Compile.java("p.B", SOURCE).get("p.B");
        ClassNode cn = read(classFile);
        int frames = 0;
        for (MethodNode mn : cn.methods) {
            if (mn.instructions.size() == 0 || mn.name.equals("<init>")) {
                continue;
            }
            String id = "p.B#" + mn.name + mn.desc;
            Frame<BasicValue>[] analysis = TypeAnalysis.analyze(id, cn, mn);
            TypeAnalysis.crossCheck(id, mn, analysis);
            frames += frames(mn).size();
        }
        assertTrue(frames >= 10, "frames: " + frames); // the cross-check had something to compare
    }

    @Test
    void aFrameThatNamesAnotherKindOfLocalIsADisagreement() throws Exception {
        ClassNode cn = read(Compile.java("p.B", SOURCE).get("p.B"));
        MethodNode mn = method(cn, "merge");
        Frame<BasicValue>[] analysis = TypeAnalysis.analyze("p.B#merge(I)I", cn, mn);
        FrameNode f = frames(mn).get(0);
        assertEquals(Opcodes.INTEGER, f.local.get(0)); // the parameter
        f.local.set(0, Opcodes.LONG);
        LiftFailure e = assertThrows(LiftFailure.class, () -> TypeAnalysis.crossCheck("p.B#merge(I)I", mn, analysis));
        assertTrue(e.getMessage().startsWith("p.B#merge(I)I: "), e.getMessage());
        assertTrue(e.getMessage().contains("local 0 is long") && e.getMessage().contains("analysis says int"), e.getMessage());
    }

    @Test
    void aFrameThatNamesALocalTheAnalysisCannotCallSetIsADisagreement() throws Exception {
        // On the path that skips the block, slot 1 is never assigned: the analysis merges it to "unset".
        ClassNode cn = read(Compile.java("p.B", SOURCE).get("p.B"));
        MethodNode mn = method(cn, "undefined");
        Frame<BasicValue>[] analysis = TypeAnalysis.analyze("p.B#undefined(I)I", cn, mn);
        FrameNode join = frames(mn).get(frames(mn).size() - 1);
        assertEquals(List.of(Opcodes.INTEGER), join.local);
        TypeAnalysis.crossCheck("p.B#undefined(I)I", mn, analysis); // javac's frame claims nothing about slot 1
        join.local.add(Opcodes.INTEGER);
        LiftFailure e = assertThrows(LiftFailure.class, () -> TypeAnalysis.crossCheck("p.B#undefined(I)I", mn, analysis));
        assertTrue(e.getMessage().contains("local 1 is int") && e.getMessage().contains("analysis says unset"), e.getMessage());
    }

    @Test
    void aFrameWhoseStackDiffersInSizeOrKindIsADisagreement() throws Exception {
        ClassNode cn = read(Compile.java("p.B", SOURCE).get("p.B"));
        MethodNode mn = method(cn, "ternary");
        Frame<BasicValue>[] analysis = TypeAnalysis.analyze("p.B#ternary(I)I", cn, mn);
        FrameNode join = frames(mn).stream().filter(f -> !f.stack.isEmpty()).findFirst().orElseThrow();
        assertEquals(List.of(Opcodes.INTEGER), join.stack); // the merge of the two arms of ?:
        join.stack.set(0, Opcodes.LONG);
        LiftFailure kind = assertThrows(LiftFailure.class, () -> TypeAnalysis.crossCheck("p.B#ternary(I)I", mn, analysis));
        assertTrue(kind.getMessage().contains("stack entry 0 is long") && kind.getMessage().contains("analysis says int"), kind.getMessage());
        join.stack.set(0, Opcodes.INTEGER);
        join.stack.add(Opcodes.INTEGER);
        LiftFailure size = assertThrows(LiftFailure.class, () -> TypeAnalysis.crossCheck("p.B#ternary(I)I", mn, analysis));
        assertTrue(size.getMessage().contains("the stack holds 2 values") && size.getMessage().contains("analysis says 1"), size.getMessage());
    }

    @Test
    void referencesAreComparedByKind() throws Exception {
        ClassNode cn = read(Compile.java("p.B", SOURCE).get("p.B"));
        MethodNode mn = method(cn, "len");
        Frame<BasicValue>[] analysis = TypeAnalysis.analyze("p.B#len(Ljava/lang/String;)I", cn, mn);
        TypeAnalysis.crossCheck("p.B#len(Ljava/lang/String;)I", mn, analysis);
        FrameNode f = frames(mn).get(0);
        assertEquals("java/lang/String", f.local.get(0));
        f.local.set(0, Opcodes.INTEGER); // a reference said to be an int
        assertThrows(LiftFailure.class, () -> TypeAnalysis.crossCheck("p.B#len(Ljava/lang/String;)I", mn, analysis));
    }

    // ---- through the lifter: straight-line methods that carry a frame, and methods that do not verify ----

    @Test
    void aConsistentFrameInStraightLineCodeIsAccepted() throws Exception {
        Asm asm = new Asm("a.F").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.INTEGER}, 1, new Object[] {Opcodes.INTEGER});
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
        assertEquals("return p0", Lift.show(m));
        assertEquals(1, Jvm.agree(asm.classes(), asm.id("m", "(I)I"), 1) > 0 ? 1 : 0);
    }

    @Test
    void anInconsistentFrameIsAFailureOfTheTool() {
        Asm asm = new Asm("a.F").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.LONG}, 1, new Object[] {Opcodes.INTEGER});
            mv.visitInsn(Opcodes.IRETURN);
        });
        LiftFailure e = assertThrows(LiftFailure.class, () -> Lift.method(asm.classes(), asm.id("m", "(I)I")));
        assertTrue(e.getMessage().startsWith("a.F#m(I)I: ") && e.getMessage().contains("StackMapTable"), e.getMessage());
        assertEquals("a.F#m(I)I", e.methodId());
    }

    @Test
    void aMethodThatDoesNotVerifyIsAFailureAndNotARefusal() {
        // iload of a long; return with nothing on the stack; falling off the end; ireturn in a method that returns a long
        Asm asm = new Asm("a.V")
                .method("loadLong", "(J)I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("empty", "()I", mv -> mv.visitInsn(Opcodes.IRETURN))
                .method("falls", "(I)I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 0);
                    mv.visitInsn(Opcodes.POP);
                })
                .method("wrongReturn", "()J", mv -> {
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("uninitialized", "()I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 3);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("wrongShiftOperands", "(JJ)J", mv -> {
                    mv.visitVarInsn(Opcodes.LLOAD, 0);
                    mv.visitVarInsn(Opcodes.LLOAD, 2);
                    mv.visitInsn(Opcodes.LSHL); // the count must be an int
                    mv.visitInsn(Opcodes.LRETURN);
                });
        for (String[] c : new String[][] {{"loadLong", "(J)I"}, {"empty", "()I"}, {"falls", "(I)I"}, {"wrongReturn", "()J"}, {"uninitialized", "()I"}, {"wrongShiftOperands", "(JJ)J"}}) {
            LiftFailure e = assertThrows(LiftFailure.class, () -> Lift.method(asm.classes(), asm.id(c[0], c[1])), c[0]);
            assertTrue(e.getMessage().startsWith(asm.id(c[0], c[1]) + ": "), e.getMessage());
        }
    }

    @Test
    void anUnverifiableMethodThatIsRefusedAnywayIsRefused() throws Exception {
        // A refusal needs no analysis: the record is about what the method contains.
        Asm asm = new Asm("a.U").method("m", "()I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 5);
            mv.visitInsn(Opcodes.NOP);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Lift.expectReasons(asm.classes(), "a.U#m()I", "UNSUPPORTED_INSN:nop@2");
        // (the iload of slot 5 is at offset 0 with a two-byte encoding)
        Map<String, byte[]> c = asm.classes();
        assertTrue(Lift.method(c, "a.U#m()I") instanceof Ir.Refused);
    }
}
