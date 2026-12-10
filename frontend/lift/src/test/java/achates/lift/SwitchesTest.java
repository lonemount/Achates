package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Label;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * {@code tableswitch} and {@code lookupswitch} (L18, 13.1), dense and sparse, with negative keys and keys at the ends of the
 * {@code int} range, fall-through, a default written first, a switch in a loop and in a condition, a selector with a division, and
 * blocks that only a switch's default reaches. {@code javac} writes the first group; ASM writes the keys that {@code javac}'s
 * ranges cannot reach and the shapes it does not write. Each method is run in the block interpreter against the JVM on the keys,
 * the keys on both sides of each, and the edge values.
 */
@Tag("fast")
class SwitchesTest {
    static final String SOURCE = """
            package p;
            public class W {
                public static int dense(int k) { switch (k) { case 0: return 10; case 1: return 11; case 2: return 12; case 3: return 13; default: return -1; } }
                public static int sparse(int k) { switch (k) { case 1: return 1; case 100: return 2; case 10000: return 3; default: return 0; } }
                public static int negative(int k) { switch (k) { case -3: return 1; case -2: return 2; case -1: return 3; case 0: return 4; default: return 5; } }
                public static int negSparse(int k) { switch (k) { case -1000000: return 1; case -5: return 2; case 7: return 3; case 2000000: return 4; default: return 0; } }
                public static int extremes(int k) { switch (k) { case Integer.MIN_VALUE: return 1; case -1: return 2; case 0: return 3; case Integer.MAX_VALUE: return 4; default: return 5; } }
                public static int minRun(int k) { switch (k) { case Integer.MIN_VALUE: return 1; case Integer.MIN_VALUE + 1: return 2; case Integer.MIN_VALUE + 2: return 3; default: return 0; } }
                public static int maxRun(int k) { switch (k) { case Integer.MAX_VALUE - 2: return 1; case Integer.MAX_VALUE - 1: return 2; case Integer.MAX_VALUE: return 3; default: return 0; } }
                public static int fall(int k) { int r = 0; switch (k) { case 1: r += 1; case 2: r += 2; break; case 3: r += 4; default: r += 8; } return r; }
                public static int defaultFirst(int k) { int r = 0; switch (k) { default: r += 100; case 5: r += 5; break; case 6: r += 6; } return r; }
                public static int sharedTargets(int k) { switch (k) { case 1: case 2: case 3: return 1; case 4: case 6: return 2; default: return 0; } }
                public static int defaultSharesCase(int k) { switch (k) { case 1: case 2: default: return 9; case 3: return 3; } }
                public static int onlyDefault(int k) { switch (k) { default: return k + 1; } }
                public static int empty(int k) { switch (k) { } return k; }
                public static int inLoop(int n) {
                    int s = 0;
                    for (int i = 0; i < (n & 15); i++) { switch (i % 4) { case 0: s += 1; continue; case 1: s += 10; break; case 2: s += 100; default: s += 1000; } s++; }
                    return s;
                }
                public static int selectorExpr(int a, int b) { switch (a * 2 + b) { case 3: return 1; case 4: return 2; case 7: return 3; default: return 0; } }
                public static int selectorDiv(int a, int b) { switch (a / b) { case 0: return 1; case 1: return 2; default: return 3; } }
                public static int selectorCond(int a, int b) { switch (a > b ? 1 : 2) { case 1: return 10; default: return 20; } }
                public static int nestedSwitch(int a, int b) { switch (a) { case 0: switch (b) { case 0: return 1; case 1: return 2; default: return 3; } case 1: return 4; default: return 5; } }
                public static int switchExpr(int k) { return switch (k) { case 1, 2 -> 10; case 3 -> { int t = k * 4; yield t + 1; } default -> -k; }; }
                public static int heldUnderSwitch(int a, int k) { return a * 5 + switch (k) { case 0 -> 1; case 1 -> 2; default -> 3; }; }
                public static long longInSwitch(long a, int k) { long r = a; switch (k) { case 0: r += 1; break; case 2: r *= 3; break; } return r; }
            }
            """;

    /** The keys that matter, the neighbours of each, and the edge values. */
    static final List<Object[]> KEYS = keys();

    private static List<Object[]> keys() {
        List<Object[]> out = new ArrayList<>();
        Set<Integer> keys = new TreeSet<>();
        for (int k = -20; k <= 20; k++) {
            keys.add(k);
        }
        for (int c : new int[] {100, 10000, -1000000, 2000000, Integer.MIN_VALUE, Integer.MAX_VALUE}) {
            for (int d = -3; d <= 3; d++) {
                keys.add(c + d);
            }
        }
        for (int v : Jvm.INTS) {
            keys.add(v);
        }
        keys.forEach(k -> out.add(new Object[] {k}));
        return out;
    }

    private static Map<String, byte[]> classes;

    @BeforeAll
    static void compile() {
        classes = Compile.java("p.W", SOURCE);
    }

    @Test
    void theClassHasBothSwitchInstructions() {
        ClassNode cn = new ClassNode();
        new ClassReader(classes.get("p.W")).accept(cn, 0);
        Set<Integer> seen = new HashSet<>();
        for (MethodNode mn : cn.methods) {
            for (AbstractInsnNode insn : mn.instructions) {
                seen.add(insn.getOpcode());
            }
        }
        assertTrue(seen.contains(Opcodes.TABLESWITCH) && seen.contains(Opcodes.LOOKUPSWITCH), "javac wrote both: " + seen);
    }

    @Test
    void everySwitchMethodAgreesWithTheJvm() throws Exception {
        int runs = agreeEverySwitchMethod(Built.javac(classes));
        assertTrue(runs > 3_000, "runs: " + runs);
    }

    /** Every method of {@link #SOURCE} against the JVM, in the classes of any compiler (M2-T2b); the number of runs. */
    static int agreeEverySwitchMethod(Built built) throws Exception {
        int runs = 0;
        for (String id : List.of("dense(I)I", "sparse(I)I", "negative(I)I", "negSparse(I)I", "extremes(I)I", "minRun(I)I", "maxRun(I)I", "fall(I)I",
                "defaultFirst(I)I", "sharedTargets(I)I", "defaultSharesCase(I)I", "onlyDefault(I)I", "empty(I)I", "inLoop(I)I", "switchExpr(I)I")) {
            runs += BlockLift.agreeOn(built, "p.W#" + id, KEYS);
        }
        for (String id : List.of("selectorExpr(II)I", "selectorDiv(II)I", "selectorCond(II)I", "nestedSwitch(II)I", "heldUnderSwitch(II)I", "longInSwitch(JI)J")) {
            runs += BlockLift.agree(built, "p.W#" + id, 400);
        }
        return runs;
    }

    @Test
    void aTableswitchGivesEveryKeyItsBlock() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.W#dense(I)I");
        BlockForm.Switch s = (BlockForm.Switch) m.blocks().get(0).terminator();
        assertEquals(List.of(0, 1, 2, 3), s.keys().stream().map(BlockForm.Key::key).toList());
        assertEquals(4, s.groups().size());
        assertEquals(5, s.arms().size(), "one arm for each group, and the default's");
        assertEquals("k", Lift.show(s.selector()));
    }

    @Test
    void keysThatShareABlockAreOneGroupAndKeysOfTheDefaultAreLeftOut() throws Exception {
        BlockForm.Switch shared = (BlockForm.Switch) BlockLift.lifted(classes, "p.W#sharedTargets(I)I").blocks().get(0).terminator();
        assertEquals(List.of(List.of(1, 2, 3), List.of(4, 6)), shared.groups().stream().map(BlockForm.Group::keys).toList());
        BlockForm.Switch withDefault = (BlockForm.Switch) BlockLift.lifted(classes, "p.W#defaultSharesCase(I)I").blocks().get(0).terminator();
        // keys 1 and 2 go where the default goes: the lifter keeps them, groups() leaves them out (13.1)
        assertEquals(List.of(1, 2, 3), withDefault.keys().stream().map(BlockForm.Key::key).toList());
        assertEquals(List.of(List.of(3)), withDefault.groups().stream().map(BlockForm.Group::keys).toList());
    }

    @Test
    void aSwitchWithNoKeyIsOnlyItsDefault() throws Exception {
        for (String id : List.of("p.W#onlyDefault(I)I", "p.W#empty(I)I")) {
            BlockForm.Lifted m = BlockLift.lifted(classes, id);
            for (BlockForm.Block b : m.blocks()) {
                if (b.terminator() instanceof BlockForm.Switch s) {
                    assertEquals(List.of(), s.groups(), id);
                    assertEquals(List.of(s.dflt()), s.arms(), id);
                }
            }
        }
    }

    @Test
    void theSelectorIsNotNarrowedAndAdivisionInItIsCheckedFirst() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.W#selectorDiv(II)I");
        assertEquals(List.of("check.divisor(b)"), BlockLift.statements(m.blocks().get(0)));
        assertEquals("switch (a / b) [0:1, 1:2] 3", BlockLift.show(m.blocks().get(0).terminator()));
    }

    // ---- ASM: keys at the ends of the range, and shapes javac does not write

    private static final List<Object[]> ENDS = new ArrayList<>();

    static {
        for (long k = Integer.MIN_VALUE; k <= Integer.MIN_VALUE + 6L; k++) {
            ENDS.add(new Object[] {(int) k});
        }
        for (long k = Integer.MAX_VALUE - 6L; k <= Integer.MAX_VALUE; k++) {
            ENDS.add(new Object[] {(int) k});
        }
        for (int k = -4; k <= 4; k++) {
            ENDS.add(new Object[] {k});
        }
    }

    /** A static method {@code int f(int k)}: {@code switch} over {@code k}, every case {@code return value}, the default {@code return -1}. */
    private static Asm switchOver(boolean table, int low, int... keys) {
        Asm asm = new Asm("a.S", true);
        asm.method("f", "(I)I", mv -> {
            Label dflt = new Label();
            Label[] labels = new Label[keys.length];
            for (int i = 0; i < keys.length; i++) {
                labels[i] = new Label();
            }
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            if (table) {
                mv.visitTableSwitchInsn(low, low + keys.length - 1, dflt, labels);
            } else {
                mv.visitLookupSwitchInsn(dflt, keys, labels);
            }
            for (int i = 0; i < keys.length; i++) {
                mv.visitLabel(labels[i]);
                mv.visitIntInsn(Opcodes.SIPUSH, 100 + i);
                mv.visitInsn(Opcodes.IRETURN);
            }
            mv.visitLabel(dflt);
            mv.visitInsn(Opcodes.ICONST_M1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        return asm;
    }

    @Test
    void aTableswitchThatStartsAtMinAndOneThatEndsAtMax() throws Exception {
        for (Asm asm : List.of(switchOver(true, Integer.MIN_VALUE, 0, 0, 0, 0), switchOver(true, Integer.MAX_VALUE - 3, 0, 0, 0, 0))) {
            Map<String, byte[]> c = asm.classes();
            BlockForm.Lifted m = BlockLift.lifted(c, asm.id("f", "(I)I"));
            BlockForm.Switch s = (BlockForm.Switch) m.blocks().get(0).terminator();
            assertEquals(4, s.keys().size());
            assertEquals(3L, (long) s.keys().get(3).key() - s.keys().get(0).key(), "the keys are low to high, one by one, without wrapping");
            BlockLift.agreeOn(c, asm.id("f", "(I)I"), ENDS);
        }
    }

    @Test
    void aLookupswitchWithMinAndMaxKeys() throws Exception {
        Asm asm = switchOver(false, 0, Integer.MIN_VALUE, -1, 0, Integer.MAX_VALUE);
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        BlockForm.Switch s = (BlockForm.Switch) m.blocks().get(0).terminator();
        assertEquals(List.of(Integer.MIN_VALUE, -1, 0, Integer.MAX_VALUE), s.keys().stream().map(BlockForm.Key::key).toList());
        assertEquals(5, s.arms().size());
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), ENDS);
    }

    @Test
    void aSwitchWithNoKeysAtAll() throws Exception {
        Asm asm = new Asm("a.E", true).method("f", "(I)I", mv -> {
            Label dflt = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitLookupSwitchInsn(dflt, new int[0], new Label[0]);
            mv.visitLabel(dflt);
            mv.visitIntInsn(Opcodes.BIPUSH, 7);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(2, m.blocks().size());
        assertEquals("switch p0 [] 1", BlockLift.show(m.blocks().get(0).terminator()));
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), ENDS);
    }

    @Test
    void aBlockThatOnlyTheDefaultReaches() throws Exception {
        // switch (k) { case 1: return 10; case 2: return 20; } return 30 + k;   with the default at the end, after the returns
        Asm asm = new Asm("a.D", true).method("f", "(I)I", mv -> {
            Label one = new Label();
            Label two = new Label();
            Label dflt = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitLookupSwitchInsn(dflt, new int[] {1, 2}, new Label[] {one, two});
            mv.visitLabel(one);
            mv.visitIntInsn(Opcodes.BIPUSH, 10);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(two);
            mv.visitIntInsn(Opcodes.BIPUSH, 20);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(dflt); // no instruction jumps here but the switch
            mv.visitIntInsn(Opcodes.BIPUSH, 30);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        assertEquals(4, m.blocks().size());
        assertEquals("""
                0:  -> switch p0 [1:1, 2:2] 3
                1: return 10 -> exit
                2: return 20 -> exit
                3: return (30 + p0) -> exit
                """, BlockLift.show(m));
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), ENDS);
    }

    @Test
    void aHugeTableswitchIsLinear() throws Exception {
        int n = 5_000; // 20 KB of table
        int[] keys = new int[n];
        Asm asm = switchOver(true, -2_500, keys);
        BlockForm.Lifted m = BlockLift.lifted(asm.classes(), asm.id("f", "(I)I"));
        BlockForm.Switch s = (BlockForm.Switch) m.blocks().get(0).terminator();
        assertEquals(n, s.keys().size());
        assertEquals(n + 1, s.arms().size());
        assertEquals(n + 2, m.blocks().size());
        BlockLift.agreeOn(asm.classes(), asm.id("f", "(I)I"), List.of(new Object[] {-2_500}, new Object[] {-2_501}, new Object[] {0}, new Object[] {2_499}, new Object[] {2_500}));
    }
}
