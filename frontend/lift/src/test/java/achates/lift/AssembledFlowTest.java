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
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Control flow written directly as bytecode: each {@code if<cond>} and {@code if_icmp<cond>} on its own, with both outcomes;
 * {@code lcmp} under each condition; {@code goto_w} (a jump over more than 32 KB makes ASM write it); {@code wide} variables and
 * increments in a loop; methods that never return; code after a {@code return} that a jump reaches; and the refusals and failures of
 * the block form (section 7: {@code ifnull}, {@code if_acmp<cond>}, {@code jsr}, code that nothing reaches, a call; L12: a jump that
 * goes where no instruction starts, a method that falls off its end).
 */
@Tag("fast")
class AssembledFlowTest {
    private static final int[] IF_ZERO = {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE};
    private static final int[] IF_ICMP = {Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE};
    private static final String[] COND = {"==", "!=", "<", ">=", ">", "<="};

    /** {@code return (<jump>) ? 1 : 0}, for a jump instruction that pops what the callback pushed. */
    private static Asm jumping(String name, String desc, java.util.function.Consumer<MethodVisitor> operands, int jump) {
        return new Asm("a.J", true).method(name, desc, mv -> {
            Label taken = new Label();
            operands.accept(mv);
            mv.visitJumpInsn(jump, taken);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(taken);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
        });
    }

    @Test
    void everyIfOnZeroTakesAndFalls() throws Exception {
        for (int k = 0; k < 6; k++) {
            Asm asm = jumping("f", "(I)I", mv -> mv.visitVarInsn(Opcodes.ILOAD, 0), IF_ZERO[k]);
            BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
            assertEquals("0:  -> branch (p0 " + COND[k] + " 0) 2 1", BlockLift.show(m).lines().findFirst().get(), "if" + COND[k]);
            assertEquals("""
                    1: return 0 -> exit
                    2: return 1 -> exit
                    """, BlockLift.show(m).lines().skip(1).collect(java.util.stream.Collectors.joining("\n", "", "\n")));
            BlockLift.agree(asm.classes(), asm.id("f", "(I)I"), 100);
        }
    }

    @Test
    void everyIfIcmpTakesAndFalls() throws Exception {
        for (int k = 0; k < 6; k++) {
            Asm asm = jumping("f", "(II)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitVarInsn(Opcodes.ILOAD, 1);
            }, IF_ICMP[k]);
            BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
            assertEquals("0:  -> branch (p0 " + COND[k] + " p1) 2 1", BlockLift.show(m).lines().findFirst().get(), "if_icmp" + COND[k]);
            assertTrue(BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 1000) >= 784);
        }
    }

    @Test
    void lcmpUnderEveryCondition() throws Exception {
        for (int k = 0; k < 6; k++) {
            Asm asm = jumping("f", "(JJ)I", mv -> {
                mv.visitVarInsn(Opcodes.LLOAD, 0);
                mv.visitVarInsn(Opcodes.LLOAD, 2);
                mv.visitInsn(Opcodes.LCMP);
            }, IF_ZERO[k]);
            BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(JJ)I"));
            assertEquals("0:  -> branch ((p0 <=> p1) " + COND[k] + " 0) 2 1", BlockLift.show(m).lines().findFirst().get(), "lcmp, if" + COND[k]);
            assertTrue(BlockLift.agree(asm.classes(), asm.id("f", "(JJ)I"), 1000) >= 729);
        }
    }

    @Test
    void aDeepOperandOfACmpIsStoredFirstTheLeftOneBeforeTheRight() throws Exception {
        // L13, L16: each operand of depth 64 is stored to a temporary before the flush; the left one first. Both operands are
        // -(-(…x)) 63 deep, so each has depth 64 and the cmp over them would be 65.
        Asm asm = new Asm("a.Deep", true).method("f", "(II)I", mv -> {
            Label taken = new Label();
            for (int slot = 0; slot < 2; slot++) {
                mv.visitVarInsn(Opcodes.ILOAD, slot);
                for (int i = 0; i < 63; i++) {
                    mv.visitInsn(Opcodes.INEG);
                }
            }
            mv.visitJumpInsn(Opcodes.IF_ICMPLT, taken);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(taken);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
        List<String> first = BlockLift.statements(m.blocks().get(0));
        assertEquals(2, first.size(), first.toString());
        assertTrue(first.get(0).startsWith("t1 := ") && first.get(1).startsWith("t2 := "), first.toString());
        assertEquals("branch (t1 < t2) 2 1", BlockLift.show(m.blocks().get(0).terminator()));
        BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 300);
    }

    @Test
    void aSelectorOfDepth64IsNotStored() throws Exception {
        // L18: no node is built over the selector, so L13 stores nothing
        Asm asm = new Asm("a.DeepSel", true).method("f", "(I)I", mv -> {
            Label a = new Label();
            Label d = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            for (int i = 0; i < 63; i++) {
                mv.visitInsn(Opcodes.INEG);
            }
            mv.visitLookupSwitchInsn(d, new int[] {5}, new Label[] {a});
            mv.visitLabel(a);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(d);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(List.of(), BlockLift.statements(m.blocks().get(0)));
        assertEquals(64, Depth.of(((BlockForm.Switch) m.blocks().get(0).terminator()).selector()));
        BlockLift.agree(asm.classes(), asm.id("f", "(I)I"), 100);
    }

    // ---- the flush against the operands of its terminator, and against entries that a return leaves behind

    /**
     * {@code push p0; push p1; if (p0 == 0) goto L; L: swap; <switch on the top> ...}: both values reach the join through {@code s0}
     * and {@code s1}; after the {@code swap} the selector is {@code s0} and the entry that stays is {@code s1}, which the flush must
     * give to {@code s0}. So the selector has to be stored to a temporary before {@code s0} changes (L15: the operands of the
     * terminator are counted as entries above the top).
     */
    private static Asm selectorThatReadsWhatTheFlushAssigns(boolean table) {
        return new Asm("a.Sel", true).method("f", "(II)I", mv -> {
            Label join = new Label();
            Label zero = new Label();
            Label one = new Label();
            Label other = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, join);
            mv.visitLabel(join);
            mv.visitInsn(Opcodes.SWAP);
            if (table) {
                mv.visitTableSwitchInsn(0, 1, other, zero, one);
            } else {
                mv.visitLookupSwitchInsn(other, new int[] {0, 1}, new Label[] {zero, one});
            }
            mv.visitLabel(zero);
            mv.visitInsn(Opcodes.IRETURN); // the entry that stayed
            mv.visitLabel(one);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(other);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitInsn(Opcodes.IRETURN);
        });
    }

    @Test
    void aSwitchSelectorThatReadsTheVariableTheFlushAssignsIsStoredFirst() throws Exception {
        for (boolean table : new boolean[] {true, false}) {
            Asm asm = selectorThatReadsWhatTheFlushAssigns(table);
            BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
            // block 1 (the join): t1 := s0 (the selector), s0 := s1 (the entry that stays), then the switch on t1
            assertEquals(List.of("t1 := s0", "s0 := s1"), BlockLift.statements(m.blocks().get(1)), BlockLift.show(m));
            assertEquals("switch t1 [0:2, 1:3] 4", BlockLift.show(m.blocks().get(1).terminator()));
            BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 784);
        }
    }

    @Test
    void aBranchOperandThatReadsTheVariableTheFlushAssignsIsStoredFirst() throws Exception {
        // the same with a conditional branch: after swap the left operand is s0 and the entry that stays is s1
        Asm asm = new Asm("a.Cmp", true).method("f", "(II)I", mv -> {
            Label join = new Label();
            Label taken = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, join);
            mv.visitLabel(join);
            mv.visitInsn(Opcodes.SWAP);          // [s1, s0]
            mv.visitIntInsn(Opcodes.BIPUSH, 5);  // [s1, s0, 5]
            mv.visitJumpInsn(Opcodes.IF_ICMPLT, taken); // pops 5 and s0: operands s0 and 5; s1 stays
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(taken);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
        assertEquals(List.of("t1 := s0", "s0 := s1"), BlockLift.statements(m.blocks().get(1)), BlockLift.show(m));
        BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 784);
    }

    @Test
    void anEntryThatReadsTwoVariablesTheFlushAssignsIsStoredOnce() throws Exception {
        // the join block has [s0, s1]; swap and dup2 and iadd make [s1, s0, s1 + s0]; the flush gives s0 and s1 new values, and the
        // third entry reads both: it is stored to a temporary when s0 changes, and is then no longer a reader of s1
        Asm asm = new Asm("a.Two", true).method("f", "(II)I", mv -> {
            Label join = new Label();
            Label next = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, join);
            mv.visitLabel(join);
            mv.visitInsn(Opcodes.SWAP);
            mv.visitInsn(Opcodes.DUP2);
            mv.visitInsn(Opcodes.IADD);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, next);
            mv.visitLabel(next);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(II)I"));
        assertEquals(List.of("t1 := s0", "t2 := (s1 + s0)", "s0 := s1", "s1 := t1", "s2 := t2"), BlockLift.statements(m.blocks().get(1)), BlockLift.show(m));
        BlockLift.agree(asm.classes(), asm.id("f", "(II)I"), 784);
    }

    @Test
    void entriesBelowAReturnedValueAreDroppedAndTheNextBlockStartsClean() throws Exception {
        // iload 0; ifeq L; iconst_1; iconst_2; ireturn (the 1 stays on the stack); L: iconst_3; ireturn
        Asm asm = new Asm("a.Drop", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, l);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("""
                0:  -> branch (p0 == 0) 2 1
                1: return 2 -> exit
                2: return 3 -> exit
                """, BlockLift.show(m), "no flush before a return: the 1 is dropped, not stored");
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), List.of(new Object[] {0}, new Object[] {1}));
    }

    // ---- goto_w, wide

    /** {@code count} pairs of {@code iconst_0; pop}: 2 bytes each, and nothing but a stack no-op, so that the lifter has to read them. */
    private static void filler(MethodVisitor mv, int count) {
        for (int i = 0; i < count; i++) {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.POP);
        }
    }

    private static boolean has(byte[] classFile, int opcode, Map<String, byte[]> classes, String className) throws Exception {
        org.objectweb.asm.tree.ClassNode cn = new org.objectweb.asm.tree.ClassNode();
        new org.objectweb.asm.ClassReader(classFile).accept(cn, 0);
        // ASM's tree reads goto_w as GOTO; count the raw opcode in the code instead, through the offsets of Code
        for (org.objectweb.asm.tree.MethodNode mn : cn.methods) {
            if (mn.name.equals("f")) {
                int pc = 0;
                byte[] raw = rawCode(classFile, mn);
                for (; pc < raw.length; ) {
                    if ((raw[pc] & 0xFF) == opcode) {
                        return true;
                    }
                    pc += lengthAt(raw, pc);
                }
            }
        }
        return false;
    }

    private static byte[] rawCode(byte[] classFile, org.objectweb.asm.tree.MethodNode mn) {
        // find the Code attribute of f through ASM's own reader of the attribute (a Code walk is in Code.java; here only the bytes matter)
        org.objectweb.asm.ClassReader cr = new org.objectweb.asm.ClassReader(classFile);
        char[] buf = new char[cr.getMaxStringLength()];
        int p = cr.header + 6;
        p += 2 + 2 * cr.readUnsignedShort(p);
        int fields = cr.readUnsignedShort(p);
        p += 2;
        for (int i = 0; i < fields; i++) {
            int count = cr.readUnsignedShort(p + 6);
            int a = p + 8;
            for (int k = 0; k < count; k++) {
                a += 6 + cr.readInt(a + 2);
            }
            p = a;
        }
        int methods = cr.readUnsignedShort(p);
        p += 2;
        for (int i = 0; i < methods; i++) {
            boolean mine = cr.readUTF8(p + 2, buf).equals(mn.name);
            int count = cr.readUnsignedShort(p + 6);
            int a = p + 8;
            for (int k = 0; k < count; k++) {
                if (mine && cr.readUTF8(a, buf).equals("Code")) {
                    int len = cr.readInt(a + 6 + 4);
                    byte[] out = new byte[len];
                    System.arraycopy(classFile, a + 6 + 8, out, 0, len);
                    return out;
                }
                a += 6 + cr.readInt(a + 2);
            }
            p = a;
        }
        throw new IllegalStateException("no Code");
    }

    /** Instruction lengths for the opcodes the goto_w tests use. */
    private static int lengthAt(byte[] code, int pc) {
        int op = code[pc] & 0xFF;
        return switch (op) {
            case 0x10 -> 2; // bipush
            case 0x11, 0x84 -> 3; // sipush, iinc
            case 0x99, 0x9a, 0x9b, 0x9c, 0x9d, 0x9e, 0x9f, 0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa7 -> 3; // branches
            case 0x15, 0x36 -> 2; // iload, istore
            case 0xc8 -> 5; // goto_w
            case 0xc4 -> (code[pc + 1] & 0xFF) == 0x84 ? 6 : 4; // wide
            default -> 1;
        };
    }

    @Test
    void aFarForwardGotoAndAFarConditionalBranchAreGotoW() throws Exception {
        // 17,000 pairs (34,000 bytes) that the code before reaches by falling through, and the code after reaches by a jump over them:
        // the jump is wider than 16 bits, so ASM writes goto_w (for the conditional branch, an inverted branch over a goto_w)
        Asm asm = new Asm("a.Far", true).method("f", "(I)I", mv -> {
            Label notZero = new Label();
            Label middle = new Label();
            Label far = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFNE, notZero);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(notZero);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitIntInsn(Opcodes.BIPUSH, 10);
            mv.visitJumpInsn(Opcodes.IF_ICMPLT, middle);
            mv.visitJumpInsn(Opcodes.GOTO, far); // forward over the filler: goto_w
            mv.visitLabel(middle);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitIntInsn(Opcodes.BIPUSH, 5);
            mv.visitJumpInsn(Opcodes.IF_ICMPGT, far); // forward over the filler, conditional: an inverted branch over a goto_w
            filler(mv, 17_000);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(far);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
        });
        byte[] classFile = asm.classes().get("a.Far");
        assertTrue(has(classFile, 0xc8, asm.classes(), "a.Far"), "the class has a goto_w");
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        // the goto_w is a goto like any other (L17)
        assertTrue(m.blocks().stream().anyMatch(b -> b.terminator() instanceof BlockForm.Goto), BlockLift.show(m));
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), List.of(new Object[] {0}, new Object[] {1}, new Object[] {4}, new Object[] {5}, new Object[] {6}, new Object[] {9}, new Object[] {10}, new Object[] {11}, new Object[] {-1}));
    }

    @Test
    void aFarConditionalBranchAndABackwardGotoW() throws Exception {
        // a loop whose body is more than 32 KB: ASM turns the conditional branch into an inverted branch over a goto_w, and the back edge is a goto_w
        Asm asm = new Asm("a.Loop", true).method("f", "(I)I", mv -> {
            Label head = new Label();
            Label exit = new Label();
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitLabel(head);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IF_ICMPGE, exit);
            filler(mv, 17_000);
            mv.visitIincInsn(1, 1);
            mv.visitJumpInsn(Opcodes.GOTO, head);
            mv.visitLabel(exit);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertTrue(has(asm.classes().get("a.Loop"), 0xc8, asm.classes(), "a.Loop"), "the class has a goto_w");
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), List.of(new Object[] {-3}, new Object[] {0}, new Object[] {1}, new Object[] {4}));
    }

    @Test
    void wideVariablesAndAWideIncrementInALoop() throws Exception {
        Asm asm = new Asm("a.Wide", true).method("f", "(I)I", mv -> {
            Label head = new Label();
            Label exit = new Label();
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitVarInsn(Opcodes.ISTORE, 300); // wide istore
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitVarInsn(Opcodes.ISTORE, 299);
            mv.visitLabel(head);
            mv.visitVarInsn(Opcodes.ILOAD, 299); // wide iload
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IF_ICMPGE, exit);
            mv.visitIincInsn(300, 1000); // wide iinc, delta outside a byte
            mv.visitIincInsn(299, 1);
            mv.visitJumpInsn(Opcodes.GOTO, head);
            mv.visitLabel(exit);
            mv.visitVarInsn(Opcodes.ILOAD, 300);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertTrue(has(asm.classes().get("a.Wide"), 0xc4, asm.classes(), "a.Wide"), "the class has a wide instruction");
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(List.of("l300:I", "l299:I"), m.locals().stream().map(l -> l.name() + ":" + l.type()).toList());
        List<Object[]> inputs = new ArrayList<>();
        for (int n = -2; n <= 40; n++) {
            inputs.add(new Object[] {n});
        }
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), inputs);
    }

    // ---- shapes of control flow

    @Test
    void aMethodThatNeverReturns() throws Exception {
        Asm asm = new Asm("a.Spin", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitLabel(l);
            mv.visitJumpInsn(Opcodes.GOTO, l);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("0:  -> goto 0\n", BlockLift.show(m));
    }

    @Test
    void aLoopThatOnlyAJumpLeaves() throws Exception {
        // spin until p0 is 0; a self loop with a test: the header is its own predecessor
        Asm asm = new Asm("a.Until", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitLabel(l);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFNE, l);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("""
                0:  -> branch (p0 != 0) 0 1
                1: return 0 -> exit
                """, BlockLift.show(m));
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), List.<Object[]>of(new Object[] {0}));
    }

    @Test
    void codeAfterAReturnThatAJumpReachesIsNotDead() throws Exception {
        Asm asm = new Asm("a.After", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFNE, l);
            mv.visitInsn(Opcodes.ICONST_5);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l); // after a return, reached by the jump
            mv.visitInsn(Opcodes.ICONST_M1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        assertEquals("""
                0:  -> branch (p0 != 0) 2 1
                1: return 5 -> exit
                2: return -1 -> exit
                """, BlockLift.show(BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"))));
    }

    @Test
    void aBranchWhoseTwoArmsAreTheSameBlock() throws Exception {
        Asm asm = new Asm("a.Same", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, l);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.ICONST_4);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("0:  -> branch (p0 == 0) 1 1\n1: return 4 -> exit\n", BlockLift.show(m));
        assertEquals(List.of(1, 1), m.blocks().get(0).terminator().arms(), "two arms to one block are two edges");
    }

    // ---- refusals (section 7) and failures (L12), in the block form

    private static Asm old(String name, String desc, java.util.function.Consumer<MethodVisitor> body) {
        return new Asm("o.O", false, Opcodes.V1_5).method(name, desc, body); // version 49: no frames, so dead code and jsr stay
    }

    @Test
    void aNullAndItsTestAreLiftedAndTheIdentityOfTwoReferencesIsStillRefused() throws Exception {
        Asm asm = new Asm("a.Refs", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitJumpInsn(Opcodes.IFNULL, l);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(I)I", mv -> {
            Label l = new Label();
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitJumpInsn(Opcodes.IF_ACMPEQ, l);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        // M3 (L22, L27) translates a null and the test of one; the identity of two references is M4's (section 7: IDENTITY)
        BlockLift.expectReasons(asm.classes(), asm.id("g", "(I)I"), "UNSUPPORTED_INSN:if_acmpeq@2");
        BlockForm.Lifted f = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(List.of(new BlockForm.Branch(new Ir.NullCmp(Ir.NullOp.isnull, new Ir.Const(new Ir.ArrayType(Ir.Type.I), "null")), 2, 1, java.util.Optional.empty())),
                List.of(f.blocks().get(0).terminator()), "ifnull of an aconst_null is a nullcmp of the constant null of type [I (L22, L27)");
    }

    @Test
    void jsrAndRetAreRefused() throws Exception {
        Asm asm = old("f", "(I)I", mv -> {
            Label sub = new Label();
            mv.visitJumpInsn(Opcodes.JSR, sub);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(sub);
            mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitVarInsn(Opcodes.RET, 1);
        });
        BlockLift.expectReasons(asm.classes(), asm.id("f", "(I)I"), "UNSUPPORTED_INSN:jsr@0", "UNSUPPORTED_INSN:ret@6"); // the astore of the return address is translatable since M3 (L22)
    }

    @Test
    void codeThatNoPathReachesIsRefusedAtTheLowestOffsetAndOnlyWhenNothingElseWas() throws Exception {
        // version 49 keeps dead code. 0: iload_0; 1: ifne 8 (to the iconst_2); 4: iconst_1; 5: ireturn; 6: iconst_3 (dead); 7: ireturn (dead); 8: iconst_2; 9: ireturn
        Asm dead = old("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFNE, l);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockLift.expectReasons(dead.classes(), dead.id("f", "(I)I"), "UNSUPPORTED_INSN:iconst_3@6");
        // the same dead code, and an instruction the subset does not translate: only the second is reported (step 2 comes after step 1)
        Asm both = old("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFNE, l);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitLdcInsn("x"); // a String that no Kotlin test for null takes (L29): refused by step 1
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockLift.expectReasons(both.classes(), both.id("f", "(I)I"), "UNSUPPORTED_INSN:ldc@8");
    }

    @Test
    void lcmpAndTheBranchesAreStillRefusedByTheStraightLineLifter() throws Exception {
        // Lifter.lift keeps today's bytes until M2-T2c: every untranslatable instruction is a reason, as in M1
        Asm asm = new Asm("a.Old", true).method("f", "(JI)I", mv -> {
            Label l = new Label();
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitInsn(Opcodes.LCONST_0);
            mv.visitInsn(Opcodes.LCMP);
            mv.visitJumpInsn(Opcodes.IFGE, l);
            mv.visitVarInsn(Opcodes.ILOAD, 2);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Map<String, byte[]> c = asm.classes();
        Lift.expectReasons(c, asm.id("f", "(JI)I"), "UNSUPPORTED_INSN:lcmp@2", "UNSUPPORTED_INSN:ifge@3");
        // and the block form lifts it
        assertTrue(BlockLift.run(c, asm.id("f", "(JI)I")).get(0) instanceof BlockForm.Lifted);
    }

    @Test
    void aSwitchAndAGotoAreStillRefusedByTheStraightLineLifter() throws Exception {
        Asm asm = new Asm("a.OldSwitch", true).method("f", "(I)I", mv -> {
            Label a = new Label();
            Label d = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitTableSwitchInsn(1, 1, d, a);
            mv.visitLabel(a);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(d);
            mv.visitJumpInsn(Opcodes.GOTO, a);
        });
        Lift.expectReasons(asm.classes(), asm.id("f", "(I)I"), "UNSUPPORTED_INSN:tableswitch@1", "UNSUPPORTED_INSN:goto@22");
    }

    @Test
    void aJumpIntoTheMiddleOfAnInstructionIsAFailureOfTheTool() throws Exception {
        // 0: iconst_0; 1: goto +6 (to 7); 4: sipush 1 (4,5,6); 7: ireturn. Patch the goto to +4, which is inside the sipush.
        Asm asm = old("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitJumpInsn(Opcodes.GOTO, l);
            mv.visitIntInsn(Opcodes.SIPUSH, 1);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.IRETURN);
        });
        byte[] c = asm.classes().get("o.O");
        int at = -1;
        for (int i = 0; i + 2 < c.length; i++) {
            if ((c[i] & 0xFF) == 0xa7 && c[i + 1] == 0 && c[i + 2] == 6) {
                at = i;
            }
        }
        assertTrue(at >= 0);
        c[at + 2] = 4;
        LiftFailure e = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(ClassPath.ofClasses(Map.of("o.O", c)), List.of("o.O#f(I)I"), Ir.Compiler.javac));
        assertTrue(e.getMessage().contains("not the start of an instruction"), e.getMessage());
        assertTrue(e.getMessage().startsWith("o.O#f(I)I: "), e.getMessage());
    }

    @Test
    void aMethodThatFallsOffItsEndDoesNotVerify() throws Exception {
        Asm asm = old("f", "(I)I", mv -> {
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.POP);
        });
        LiftFailure e = assertThrows(LiftFailure.class, () -> BlockLift.run(asm.classes(), asm.id("f", "(I)I")));
        assertTrue(e.getMessage().contains("does not verify"), e.getMessage());
    }

    @Test
    void aLookupswitchWithRepeatedOrUnsortedKeysDoesNotVerify() throws Exception {
        for (int[] keys : new int[][] {{1, 1}, {2, 1}}) {
            Asm asm = new Asm("a.Dup", true).method("f", "(I)I", mv -> {
                Label d = new Label();
                Label[] ls = {new Label(), new Label()};
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitLookupSwitchInsn(d, keys, ls);
                mv.visitLabel(ls[0]);
                mv.visitInsn(Opcodes.ICONST_1);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitLabel(ls[1]);
                mv.visitInsn(Opcodes.ICONST_2);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitLabel(d);
                mv.visitInsn(Opcodes.ICONST_3);
                mv.visitInsn(Opcodes.IRETURN);
            });
            LiftFailure e = assertThrows(LiftFailure.class, () -> BlockLift.run(asm.classes(), asm.id("f", "(I)I")));
            assertTrue(e.getMessage().contains("Bad lookupswitch"), e.getMessage()); // HotSpot's verifier, before the translator's own check
        }
    }

    @Test
    void aMethodThatCallsItselfIsLifted() throws Exception {
        Asm asm = new Asm("a.Call", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/Call", "f", "(I)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("0: t1 := call a.Call#f(I)I(p0); return t1 -> exit\n", BlockLift.show(m));
    }
}
