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
import org.objectweb.asm.Opcodes;

/**
 * Names (2.5), the order in which the translation needs its variables, and lines (L10, L15, L16) in the block form: a local read
 * before its lowest-offset store takes its name from that store; stack variables and temporaries take the next free name when a
 * source variable has theirs; the flush and the branch have the line of the last instruction of their block; a block has the
 * offset and the line of its first instruction.
 */
@Tag("fast")
class NamesAndLinesTest {
    // ---- a local that a jump reads before its first store (the layout of ECJ's loops)

    /**
     * {@code goto L; A: iload 1; iload 0; iadd; ireturn; L: iload 0; iconst_2; imul; istore 1; goto A}: slot 1 is read at A
     * (offset 3) and first stored at offset 11; the LocalVariableTable entry for slot 1 starts at the instruction after that store.
     */
    private static Asm loadBeforeStore(boolean debugNames) {
        return new Asm("n.L", true).method("f", "(I)I", mv -> {
            Label start = new Label();
            Label a = new Label();
            Label l = new Label();
            Label afterStore = new Label();
            Label end = new Label();
            mv.visitLabel(start);
            mv.visitJumpInsn(Opcodes.GOTO, l);
            mv.visitLabel(a);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitLabel(afterStore);
            mv.visitJumpInsn(Opcodes.GOTO, a);
            mv.visitLabel(end);
            if (debugNames) {
                mv.visitLocalVariable("n", "I", null, start, end, 0);
                mv.visitLocalVariable("twice", "I", null, afterStore, end, 1);
            }
        });
    }

    @Test
    void aLocalReadBeforeItsFirstStoreIsNamedAfterThatStore() throws Exception {
        Asm asm = loadBeforeStore(true);
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("n", m.params().get(0).name());
        assertEquals(List.of("twice:I"), m.locals().stream().map(x -> x.name() + ":" + x.type()).toList());
        assertEquals("""
                0:  -> goto 2
                1: return (twice + n) -> exit
                2: twice := (n * 2) -> goto 1
                """, BlockLift.show(m));
        BlockLift.agree(asm.classes(), asm.id("f", "(I)I"), 100);
    }

    @Test
    void withoutADebugNameItIsTheSlot() throws Exception {
        Asm asm = loadBeforeStore(false);
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(List.of("l1:I"), m.locals().stream().map(x -> x.name() + ":" + x.type()).toList());
    }

    @Test
    void anEntryThatReadsTheLocalIsStoredBeforeItsFirstStoreInTheSameBlock() throws Exception {
        // A: iload 1 (pending); iconst_5; istore 1; iload 1; iadd; ireturn  -- the load comes before the store in the text, in one block
        // L: iconst_1; istore 1; goto A
        Asm asm = new Asm("n.P", true).method("f", "(I)I", mv -> {
            Label a = new Label();
            Label l = new Label();
            mv.visitJumpInsn(Opcodes.GOTO, l);
            mv.visitLabel(a);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.ICONST_5);
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitJumpInsn(Opcodes.GOTO, a);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals("""
                0:  -> goto 2
                1: t1 := l1; l1 := 5; return (t1 + l1) -> exit
                2: l1 := p0 -> goto 1
                """, BlockLift.show(m));
        BlockLift.agree(asm.classes(), asm.id("f", "(I)I"), 100);
    }

    // ---- names that source variables already have

    private static final String SOURCE = """
            package p;
            public class N {
                public static int clash(int a, int b) {
                    int s0 = a * 2;
                    return s0 + (a > b ? s0 : b);
                }
                public static int clashTemp(int a) {
                    int t1 = a;
                    return t1++ + t1;
                }
                public static int clashBoth(int a, int b) {
                    int s0 = a;
                    int t1 = b;
                    return t1++ + (s0 > t1 ? s0 : t1) + s0;
                }
                public static int lines(int a, int b) {
                    return a * 3
                        + (b > 0
                            ? a
                            : b);
                }
                public static int branchLines(int a) {
                    if (a > 10) {
                        a = 1;
                    }
                    return a;
                }
            }
            """;

    private static int line(String marker) {
        String[] lines = SOURCE.split("\n");
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].contains(marker)) {
                return i + 1;
            }
        }
        throw new IllegalArgumentException(marker);
    }

    @Test
    void aStackVariableTakesTheNextFreeNameWhenASourceVariableHasIt() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.N", SOURCE);
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.N#clash(II)I");
        // s0 is the source variable; position 0 of the stack is s0_1; the ternary's value, position 1, is s1
        assertEquals("""
                0: s0 := (a * 2); s0_1 := s0 -> branch (a <= b) 2 1
                1: s1 := s0 -> goto 3
                2: s1 := b -> goto 3
                3: return (s0_1 + s1) -> exit
                """, BlockLift.show(m));
        assertEquals(List.of("s0:I", "s0_1:I", "s1:I"), m.locals().stream().map(x -> x.name() + ":" + x.type()).toList());
        BlockLift.agree(classes, "p.N#clash(II)I", 300);
    }

    @Test
    void aTemporaryTakesTheNextFreeNameWhenASourceVariableHasIt() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.N", SOURCE);
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.N#clashTemp(I)I");
        // the source variable is t1; L3's temporary for the old value is t1_1
        assertEquals("0: t1 := a; t1_1 := t1; t1 := (t1 + 1); return (t1_1 + t1) -> exit\n", BlockLift.show(m));
        BlockLift.agree(classes, "p.N#clashTemp(I)I", 100);
    }

    @Test
    void bothClashAtOnceAgreeWithTheJvm() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.N", SOURCE);
        BlockLift.agree(classes, "p.N#clashBoth(II)I", 300);
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.N#clashBoth(II)I");
        assertEquals(m.locals().size(), m.locals().stream().map(Ir.Local::name).distinct().count(), "names are unique");
    }

    // ---- lines

    @Test
    void theFlushAndTheBranchHaveTheLineOfTheLastInstructionOfTheirBlock() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.N", SOURCE);
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.N#lines(II)I");
        BlockForm.Block first = m.blocks().get(0);
        // a * 3 is on the first line of the return, the test of the ternary on the next: the branch is the last instruction of block 0
        int conditionLine = line("+ (b > 0");
        assertEquals(1, first.statements().size(), BlockLift.statements(first).toString());
        Ir.Assign flush = (Ir.Assign) first.statements().get(0);
        assertEquals("s0", flush.local());
        assertEquals(Optional.of(conditionLine), flush.line(), "the flush has the line of the block's last instruction");
        assertEquals(Optional.of(conditionLine), ((BlockForm.Branch) first.terminator()).line());
        assertEquals(Optional.of(line("return a * 3")), first.line(), "the block has the line of its first instruction");
    }

    @Test
    void aBlockHasTheOffsetAndTheLineOfItsFirstInstruction() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.N", SOURCE);
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.N#branchLines(I)I");
        // iload_0; bipush 10; if_icmple L; iconst_1; istore_0; L: iload_0; ireturn
        assertEquals(List.of(0, 6, 8), m.blocks().stream().map(BlockForm.Block::at).toList());
        assertEquals(List.of(Optional.of(line("if (a > 10)")), Optional.of(line("a = 1;")), Optional.of(line("return a;"))), m.blocks().stream().map(BlockForm.Block::line).toList());
        assertEquals(Optional.of(line("if (a > 10)")), ((BlockForm.Branch) m.blocks().get(0).terminator()).line());
    }
}
