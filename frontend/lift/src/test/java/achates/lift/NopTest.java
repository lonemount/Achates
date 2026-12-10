package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * {@code nop} (M2-T2b, {@code docs/ir-spec.md} L21): the block form has no statement for it, and it is an instruction like any other
 * for the cut of the blocks, for their offsets and lines, for the instruction that follows a call, and for the code that no path
 * reaches. kotlinc's own layouts are in {@link OtherCompilersTest}; here the instruction is written where each rule of L21 can be
 * seen. {@code Lifter.lift} (M1's subset, frozen until M2-T2c) still refuses it, as {@code RefusalTest} pins.
 */
@Tag("fast")
class NopTest {
    private static final String F = "(I)I";

    private static void line(MethodVisitor mv, Label at, int line) {
        mv.visitLabel(at);
        mv.visitLineNumber(line, at);
    }

    @Test
    void aNopHasNoStatementAndNoEntry() throws Exception {
        Asm asm = new Asm("a.N").method("f", F, mv -> {
            mv.visitInsn(Opcodes.NOP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.NOP);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.NOP);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.NOP);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", F));
        assertEquals("0: return (p0 + 1) -> exit\n", BlockLift.show(m));
        assertTrue(BlockLift.agree(asm.classes(), asm.id("f", F), 50) > 0);
    }

    /** The loop's header is the {@code nop}: its block starts at the nop's offset, with the nop's line (not the {@code iinc}'s). */
    @Test
    void aBlockThatStartsWithANopHasItsOffsetAndItsLine() throws Exception {
        Asm asm = new Asm("a.N", true).method("f", F, mv -> {
            Label start = new Label();
            Label head = new Label();
            Label step = new Label();
            Label tail = new Label();
            line(mv, start, 4);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            line(mv, head, 5);
            mv.visitInsn(Opcodes.NOP);
            line(mv, step, 6);
            mv.visitIincInsn(1, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitIntInsn(Opcodes.BIPUSH, 15);
            mv.visitInsn(Opcodes.IAND);
            mv.visitJumpInsn(Opcodes.IF_ICMPLT, head);
            line(mv, tail, 7);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", F));
        assertEquals("""
                0: l1 := 0 -> goto 1
                1: l1 := (l1 + 1) -> branch (l1 < (p0 & 15)) 1 2
                2: return l1 -> exit
                """, BlockLift.show(m));
        BlockForm.Block header = m.blocks().get(1);
        assertEquals(2, header.at()); // iconst_0 0, istore_1 1, nop 2
        assertEquals(Optional.of(5), header.line()); // the nop's line, not the iinc's (6)
        assertEquals(Optional.of(6), ((Ir.Assign) header.statements().get(0)).line());
        assertEquals(14, m.blocks().get(2).at()); // iinc 3, iload_1 6, iload_0 7, bipush 8, iand 10, if_icmplt 11
        BlockLift.agree(asm.classes(), asm.id("f", F), 100);
    }

    /**
     * {@code ifeq J; ...; J: nop; K: iload; ireturn} with another jump to K: the nop is a block of its own, with no statement, that
     * goes on into the next. It has the nop's offset and the nop's line; the structurer drops it (13.1).
     */
    @Test
    void aNopThatIsAJumpTargetBesideAnotherTargetIsATrivialBlock() throws Exception {
        Asm asm = new Asm("a.N", true).method("f", "(II)I", mv -> {
            Label j = new Label();
            Label k = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, j);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitJumpInsn(Opcodes.IFGT, k);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.INEG);
            mv.visitInsn(Opcodes.IRETURN);
            line(mv, j, 8);
            mv.visitInsn(Opcodes.NOP);
            line(mv, k, 9);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
        assertEquals("""
                0:  -> branch (p0 == 0) 3 1
                1:  -> branch (p1 > 0) 4 2
                2: return ineg(p1) -> exit
                3:  -> goto 4
                4: return p0 -> exit
                """, BlockLift.show(m));
        BlockForm.Block nop = m.blocks().get(3);
        assertEquals(Optional.of(8), nop.line());
        assertEquals(m.blocks().get(4).at() - 1, nop.at()); // one byte, and no statement
        assertEquals(List.of(), nop.statements());
        BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 200);
    }

    /**
     * {@code iload; nop; goto}: a nop in the middle of a value that crosses a block. The nop is the last instruction of the block
     * before the join, which falls into it, so the flush of L15 takes the nop's line (L21).
     */
    @Test
    void aFlushAfterANopAtTheEndOfABlockTakesTheLineOfTheNop() throws Exception {
        Asm asm = new Asm("a.N", true).method("f", F, mv -> {
            Label other = new Label();
            Label join = new Label();
            Label first = new Label();
            line(mv, first, 3);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, other);
            Label one = new Label();
            line(mv, one, 4);
            mv.visitInsn(Opcodes.ICONST_1);
            Label nop = new Label();
            line(mv, nop, 5);
            mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(join);
            mv.visitInsn(Opcodes.IRETURN);
            line(mv, other, 6);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitJumpInsn(Opcodes.GOTO, join);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", F));
        assertEquals("""
                0:  -> branch (p0 == 0) 3 1
                1: s0 := 1 -> goto 2
                2: return s0 -> exit
                3: s0 := 2 -> goto 2
                """, BlockLift.show(m));
        assertEquals(Optional.of(5), ((Ir.Assign) m.blocks().get(1).statements().get(0)).line()); // the last instruction of the block is the nop
        assertEquals(Optional.of(6), ((Ir.Assign) m.blocks().get(3).statements().get(0)).line()); // the goto
        BlockLift.agree(asm.classes(), asm.id("f", F), 50);
    }

    /** L19 looks at the next instruction of the code: with a nop in between, the result is kept and the {@code pop} drops it. */
    @Test
    void aNopBetweenACallAndItsPopKeepsTheCallResult() throws Exception {
        Asm asm = new Asm("a.C").method("g", F, mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("withNop", F, mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/C", "g", F, false);
            mv.visitInsn(Opcodes.NOP);
            mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("withoutNop", F, mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/C", "g", F, false);
            mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> classes = asm.classes();
        List<BlockForm.Method> with = BlockLift.closure(classes, asm.id("withNop", F));
        assertEquals("0: t1 := call a.C#g(I)I(p0); return p0 -> exit\n", BlockLift.show((BlockForm.Lifted) BlockLift.of(with, asm.id("withNop", F))));
        List<BlockForm.Method> without = BlockLift.closure(classes, asm.id("withoutNop", F));
        assertEquals("0: call a.C#g(I)I(p0); return p0 -> exit\n", BlockLift.show((BlockForm.Lifted) BlockLift.of(without, asm.id("withoutNop", F))));
        assertTrue(BlockLift.agreeWithCalls(classes, asm.id("withNop", F), 100) > 0);
    }

    /** A nop between the operands of a comparison and before its jump: the operands cross it as entries, and the cut is the same. */
    @Test
    void aNopBetweenTheOperandsOfAComparisonChangesNothing() throws Exception {
        Asm asm = new Asm("a.N", true).method("f", "(II)I", mv -> {
            Label taken = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.NOP);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.NOP);
            mv.visitJumpInsn(Opcodes.IF_ICMPLT, taken);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(taken);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
        assertEquals("""
                0:  -> branch (p0 < p1) 2 1
                1: return 0 -> exit
                2: return 1 -> exit
                """, BlockLift.show(m));
        assertTrue(BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 200) > 0);
    }

    /** The padding of a switch depends on its offset: with 0 to 3 nops in front, each alignment lifts to the same blocks and agrees with the JVM. */
    @Test
    void aSwitchAfterAnyNumberOfNopsHasItsPaddingAndTheSameBlocks() throws Exception {
        String expected = null;
        for (int nops = 0; nops < 4; nops++) {
            int count = nops;
            Asm asm = new Asm("a.N", true).method("f", F, mv -> {
                Label one = new Label();
                Label two = new Label();
                Label other = new Label();
                for (int i = 0; i < count; i++) {
                    mv.visitInsn(Opcodes.NOP);
                }
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitTableSwitchInsn(1, 2, other, one, two);
                mv.visitLabel(one);
                mv.visitInsn(Opcodes.ICONST_5);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitLabel(two);
                mv.visitInsn(Opcodes.ICONST_M1);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitLabel(other);
                mv.visitInsn(Opcodes.ICONST_0);
                mv.visitInsn(Opcodes.IRETURN);
            });
            String shown = BlockLift.show(BlockLift.lifted(asm.classes(), asm.id("f", F)));
            if (expected == null) {
                expected = shown;
            }
            assertEquals(expected, shown, nops + " nops");
            assertTrue(BlockLift.agree(asm.classes(), asm.id("f", F), 100) > 0, nops + " nops");
        }
    }

    /** Step 2 (section 7): a nop that nothing reaches is dead code, and is the reason when it is the lowest dead instruction. */
    @Test
    void aNopThatNoPathReachesIsUnreachableCode() throws Exception {
        Asm asm = new Asm("o.O", false, Opcodes.V1_5) // version 49: no frames, so dead code stays
                .method("deadNop", "()I", mv -> {
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                    mv.visitInsn(Opcodes.NOP);
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("deadBeforeNop", "()I", mv -> {
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                    mv.visitInsn(Opcodes.ICONST_1);
                    mv.visitInsn(Opcodes.NOP);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("liveNop", "()I", mv -> {
                    mv.visitInsn(Opcodes.NOP);
                    mv.visitInsn(Opcodes.ICONST_0);
                    mv.visitInsn(Opcodes.IRETURN);
                });
        BlockLift.expectReasons(asm.classes(), asm.id("deadNop", "()I"), "UNSUPPORTED_INSN:nop@2");
        // a nop that something reaches is no reason: the reason is the lowest dead instruction, here the iconst_1 and not the nop
        BlockLift.expectReasons(asm.classes(), asm.id("deadBeforeNop", "()I"), "UNSUPPORTED_INSN:iconst_1@2");
        assertEquals("0: return 0 -> exit\n", BlockLift.show(BlockLift.lifted(asm.classes(), asm.id("liveNop", "()I"))));
    }

    /** A nop does not hide the other reasons of step 1, and is not one of them. */
    @Test
    void aNopBesideAnotherRefusedInstructionGivesOnlyTheOtherReason() throws Exception {
        Asm asm = new Asm("a.R").method("f", F, mv -> {
            mv.visitInsn(Opcodes.NOP);
            mv.visitLdcInsn("x"); // a String that no Kotlin test for null takes (L29): refused
            mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockLift.expectReasons(asm.classes(), asm.id("f", F), "UNSUPPORTED_INSN:ldc@1");
    }
}
