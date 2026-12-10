package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * A chain of {@code dup} and arithmetic doubles a pending tree at each step: thirty steps would be a tree of 2^30 nodes. The
 * lifter stores a tree of more than {@link Translator#MAX_COPY} nodes to a temporary before {@code dup} copies it (L3
 * allows it: storing earlier is sound), so the output stays small and means the same.
 */
@Tag("fast")
class BlowupTest {
    private static void chain(MethodVisitor mv, int steps, boolean longs) {
        mv.visitVarInsn(longs ? Opcodes.LLOAD : Opcodes.ILOAD, 0);
        for (int i = 0; i < steps; i++) {
            mv.visitInsn(longs ? Opcodes.DUP2 : Opcodes.DUP);
            mv.visitInsn(longs ? Opcodes.LADD : Opcodes.IADD);
        }
        mv.visitInsn(longs ? Opcodes.LRETURN : Opcodes.IRETURN);
    }

    @Test
    void aDupChainHasALinearOutput() throws Exception {
        // Each statement that stores a tree holds at most twice MAX_COPY nodes, so the output grows with the number of steps.
        for (boolean longs : new boolean[] {false, true}) {
            int[] size = new int[3];
            int k = 0;
            for (int steps : new int[] {20, 40, 80}) {
                String desc = longs ? "(J)J" : "(I)I";
                Asm asm = new Asm("a.B").method("m", desc, mv -> chain(mv, steps, longs));
                Ir.Document doc = Lifter.lift(ClassPath.ofClasses(asm.classes()), List.of(asm.id("m", desc)), Ir.Compiler.assembler);
                size[k++] = IrWriter.write(doc).length;
                Jvm.agree(asm.classes(), asm.id("m", desc), 300);
            }
            assertTrue(size[1] < 2.5 * size[0] && size[2] < 2.5 * size[1], java.util.Arrays.toString(size));
            assertTrue(size[2] < 1_000_000, java.util.Arrays.toString(size));
        }
    }

    /**
     * A balanced tree of exactly {@code nodes} nodes over {@code x}: a load, an {@code ineg} (2 nodes), or an {@code iadd} of
     * two smaller trees. Its depth is about log2(nodes), so L13 (levels) never stores it and L3's bound on copies (nodes)
     * alone decides.
     */
    private static void tree(MethodVisitor mv, int nodes) {
        if (nodes == 1) {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
        } else if (nodes == 2) {
            tree(mv, 1);
            mv.visitInsn(Opcodes.INEG);
        } else {
            int left = (nodes - 1) / 2;
            tree(mv, left);
            tree(mv, nodes - 1 - left);
            mv.visitInsn(Opcodes.IADD);
        }
    }

    /** The boundary: a tree of 257 nodes is stored before it is copied; one of 256 is not. */
    @Test
    void theBoundaryIsMoreThan256Nodes() throws Exception {
        for (int nodes : new int[] {254, 255, 256, 257, 258}) {
            Asm asm = new Asm("a.B").method("m", "(I)I", mv -> {
                tree(mv, nodes);
                mv.visitInsn(Opcodes.DUP);
                mv.visitInsn(Opcodes.IMUL);
                mv.visitInsn(Opcodes.IRETURN);
            });
            Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
            assertEquals(nodes > 256 ? 2 : 1, m.body().size(), "nodes: " + nodes);
            assertEquals(nodes > 256 ? List.of("t1:I") : List.<String>of(), Lift.locals(m));
            assertTrue(Depth.max(m) < 12, "a balanced tree: depth " + Depth.max(m) + " for " + nodes + " nodes");
            Jvm.agree(asm.classes(), asm.id("m", "(I)I"), 100);
        }
    }

    /**
     * L3's bound counts nodes and L13's counts levels, and neither changes the other: a chain of {@code ineg} that is 129
     * deep has two stores for depth (at the 64th {@code ineg} and the 127th) and a tree of 3 nodes left, so {@code dup}
     * copies it and stores nothing for its size; a balanced tree of 300 nodes has no store for depth and one for size.
     */
    @Test
    void theTwoBoundsAreIndependent() throws Exception {
        Asm asm = new Asm("a.B").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            for (int i = 0; i < 128; i++) {
                mv.visitInsn(Opcodes.INEG);
            }
            mv.visitInsn(Opcodes.DUP);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(I)I"));
        // 128 ineg: t1 at the 64th, t2 at the 127th; the entry that dup copies is ineg(ineg(load t2)): 3 nodes
        assertEquals(List.of("t1:I", "t2:I"), Lift.locals(m));
        assertEquals(3, m.body().size());
        assertTrue(Lift.show(m).endsWith("; return (ineg(ineg(t2)) * ineg(ineg(t2)))"), Lift.show(m));
        Jvm.agree(asm.classes(), asm.id("m", "(I)I"), 100);
    }

    @Test
    void theStoredTreeKeepsItsChecks() throws Exception {
        // a division inside a large tree that dup copies: the check stays one statement before the store of the tree
        Asm asm = new Asm("a.B").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IDIV);
            for (int i = 0; i < 200; i++) {
                mv.visitInsn(Opcodes.ICONST_1);
                mv.visitInsn(Opcodes.IADD);
            }
            mv.visitInsn(Opcodes.DUP);
            mv.visitInsn(Opcodes.IXOR);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = Lift.lifted(asm.classes(), asm.id("m", "(II)I"));
        assertTrue(m.body().get(0) instanceof Ir.CheckDivisor);
        assertTrue(m.body().get(1) instanceof Ir.Assign);
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 500);
        Jvm.assertArithmetic(asm.classes(), asm.id("m", "(II)I"), 5, 0);
    }
}
