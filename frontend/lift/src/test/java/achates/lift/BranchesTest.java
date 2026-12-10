package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * Branches, as {@code javac} writes them, lifted into the block form ({@code docs/ir-spec.md} L14 to L17) and run: every method of
 * the source below is lifted, passes {@link BlockCheck} (types, depth, V-DIV-1, V-USE-2) and gives, in {@link BlockInterp}, the
 * outcome of the JVM on edge values of its parameters. The source has every {@code if<cond>} and {@code if_icmp<cond>} in both
 * polarities ({@code javac} jumps on the negation of the source's test, so writing the test and its negation gives both
 * instructions of each pair; the test checks that the class has them all), {@code lcmp} with each condition, nested ternaries,
 * short circuits, {@code boolean} values made from comparisons, a value held on the stack across a join, divisions around
 * branches, and loops of every shape. Loops are bounded by a mask in the source, so that the interpreter ends (the masks are this
 * test's, not a fixture's).
 */
@Tag("fast")
class BranchesTest {
    static final String SOURCE = """
            package p;
            public class B {
                // if<cond> on zero; the second group is the negation of the first, which javac jumps on the other way
                public static int zeq(int a) { if (a == 0) { return 1; } return 2; }
                public static int zne(int a) { if (a != 0) { return 1; } return 2; }
                public static int zlt(int a) { if (a < 0) { return 1; } return 2; }
                public static int zge(int a) { if (a >= 0) { return 1; } return 2; }
                public static int zgt(int a) { if (a > 0) { return 1; } return 2; }
                public static int zle(int a) { if (a <= 0) { return 1; } return 2; }
                public static int nzeq(int a) { if (!(a == 0)) { return 1; } return 2; }
                public static int nzne(int a) { if (!(a != 0)) { return 1; } return 2; }
                public static int nzlt(int a) { if (!(a < 0)) { return 1; } return 2; }
                public static int nzge(int a) { if (!(a >= 0)) { return 1; } return 2; }
                public static int nzgt(int a) { if (!(a > 0)) { return 1; } return 2; }
                public static int nzle(int a) { if (!(a <= 0)) { return 1; } return 2; }
                // if_icmp<cond>
                public static int ieq(int a, int b) { if (a == b) { return 1; } return 2; }
                public static int ine(int a, int b) { if (a != b) { return 1; } return 2; }
                public static int ilt(int a, int b) { if (a < b) { return 1; } return 2; }
                public static int ige(int a, int b) { if (a >= b) { return 1; } return 2; }
                public static int igt(int a, int b) { if (a > b) { return 1; } return 2; }
                public static int ile(int a, int b) { if (a <= b) { return 1; } return 2; }
                public static int nieq(int a, int b) { if (!(a == b)) { return 1; } return 2; }
                public static int nine(int a, int b) { if (!(a != b)) { return 1; } return 2; }
                public static int nilt(int a, int b) { if (!(a < b)) { return 1; } return 2; }
                public static int nige(int a, int b) { if (!(a >= b)) { return 1; } return 2; }
                public static int nigt(int a, int b) { if (!(a > b)) { return 1; } return 2; }
                public static int nile(int a, int b) { if (!(a <= b)) { return 1; } return 2; }
                // lcmp, then if<cond>
                public static int leq(long a, long b) { if (a == b) { return 1; } return 2; }
                public static int lne(long a, long b) { if (a != b) { return 1; } return 2; }
                public static int llt(long a, long b) { if (a < b) { return 1; } return 2; }
                public static int lge(long a, long b) { if (a >= b) { return 1; } return 2; }
                public static int lgt(long a, long b) { if (a > b) { return 1; } return 2; }
                public static int lle(long a, long b) { if (a <= b) { return 1; } return 2; }
                public static int nleq(long a, long b) { if (!(a == b)) { return 1; } return 2; }
                public static int nlne(long a, long b) { if (!(a != b)) { return 1; } return 2; }
                public static int nllt(long a, long b) { if (!(a < b)) { return 1; } return 2; }
                public static int nlge(long a, long b) { if (!(a >= b)) { return 1; } return 2; }
                public static int nlgt(long a, long b) { if (!(a > b)) { return 1; } return 2; }
                public static int nlle(long a, long b) { if (!(a <= b)) { return 1; } return 2; }
                // ternaries; a value held on the stack across a join; an assignment in an arm
                public static int tern(int a, int b) { return a > b ? a - b : b - a; }
                public static int nested(int a, int b, int c) { return a > 0 ? (b > 0 ? 1 : (c > 0 ? 2 : 3)) : (c > 0 ? 4 : 5); }
                public static int heldAcross(int a, int b) { return a * 3 + (b > 0 ? a : b) * 5; }
                public static long ternLong(long a, long b) { return a < b ? a : b; }
                public static long mixedTern(int a, long b) { return a > 0 ? a : b; }
                public static int inCondition(int a, int b) { return (a > b ? a : b) > 10 ? 1 : 0; }
                public static int assignInArm(int a, int b) { int x = a; return x + (b > 0 ? (x = 7) : x); }
                public static int armAssign(int a, int b) { int x = a; int y = x + (b > 0 ? (x = 5) : 1); return y + x; }
                public static int twoHeld(int a, int b, int c) { return a * 7 - b + (c > 0 ? a : b) * (c < 5 ? b : a); }
                public static long longHeld(long a, int b) { return a * 3 + (b > 0 ? a : (long) b); }
                // short circuits, and boolean values made from comparisons
                public static boolean and(int a, int b) { return a > 0 && b > 0; }
                public static boolean or(int a, int b) { return a > 0 || b > 0; }
                public static boolean mix(int a, int b, int c) { return a > 0 && b > 0 || c > 0; }
                public static boolean mix2(int a, int b, int c) { return a > 0 || b > 0 && c > 0; }
                public static boolean not(int a) { return !(a > 0); }
                public static boolean cmpValue(int a, int b) { return a == b; }
                public static boolean longCmpValue(long a, long b) { return a >= b; }
                public static int boolArith(boolean p, boolean q) { return (p ? 1 : 0) + (q ? 2 : 0); }
                public static boolean boolParam(boolean p, int a) { return p ? a > 0 : a < 0; }
                public static boolean xorBool(boolean p, boolean q) { return p != q; }
                public static boolean boolAnd(boolean p, boolean q, int a) { return p && q || a > 3; }
                public static int boolLocal(int a) { boolean big = a > 100; boolean neg = a < 0; return big ? 1 : neg ? -1 : 0; }
                // divisions around branches
                public static int guard(int a, int b) { if (b != 0) { return a / b; } return -1; }
                public static int divInArm(int a, int b) { return a > 0 ? a / b : a % b; }
                public static int divCond(int a, int b) { if (a / b > 3) { return 1; } return 2; }
                public static int safeDiv(int a, int b) { return b != 0 && a / b > 1 ? 1 : 0; }
                public static long ldivArm(long a, long b) { return a != 0 ? b / a : a; }
                // loops, bounded by masks
                public static int forLoop(int n) { int s = 0; for (int i = 0; i < (n & 63); i++) { s += i * 3; } return s; }
                public static int whileLoop(int n) { int s = 1; int k = n & 31; while (k > 0) { s = s * 3 + k; k--; } return s; }
                public static int doWhile(int n) { int s = 0; int k = n & 15; do { s += k; k--; } while (k > 0); return s; }
                public static int breakContinue(int n) {
                    int s = 0;
                    for (int i = 0; i < 40; i++) { if (i == (n & 7)) { continue; } if (s > 500) { break; } s += i; }
                    return s;
                }
                public static int nested2(int n, int m) {
                    int s = 0;
                    for (int i = 0; i < (n & 7); i++) { for (int j = 0; j < (m & 7); j++) { if (j > i) { break; } s += i * j + 1; } }
                    return s;
                }
                public static long longCounter(long n) { long s = 0; for (long i = 0; i < (n & 31); i++) { s += i * i; } return s; }
                public static boolean boolLoop(boolean p, int n) { int k = n & 15; while (k > 0) { k--; p = !p; } return p; }
                public static int loopDiv(int a, int b) { int s = 0; for (int i = 0; i < 5; i++) { s += a / (b - i); } return s; }
                public static int whileTrue(int n) { int i = 0; while (true) { if (i * i > (n & 255)) { return i; } i++; } }
                public static int labeled(int n) {
                    int c = 0;
                    outer: for (int i = 0; i < 6; i++) {
                        for (int j = 0; j < 6; j++) { if (i + j > (n & 7)) { continue outer; } if (i * j > 9) { break outer; } c++; }
                    }
                    return c;
                }
                public static int manyReturns(int a, int b) {
                    if (a < 0) { return -1; }
                    for (int i = 0; i < 4; i++) { if (a == i) { return i * 10; } }
                    if (b > a) { return b; }
                    return a;
                }
            }
            """;

    private static Map<String, byte[]> classes;

    @BeforeAll
    static void compile() {
        classes = Compile.java("p.B", SOURCE);
    }

    @Test
    void theClassHasEveryBranchInstructionOfTheSubset() {
        ClassNode cn = new ClassNode();
        new ClassReader(classes.get("p.B")).accept(cn, 0);
        Set<Integer> seen = new HashSet<>();
        for (MethodNode mn : cn.methods) {
            for (AbstractInsnNode insn : mn.instructions) {
                seen.add(insn.getOpcode());
            }
        }
        for (int op : new int[] {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
            Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.LCMP, Opcodes.GOTO}) {
            assertTrue(seen.contains(op), "javac wrote no " + Refusal.mnemonic(op) + ": the source needs another method");
        }
    }

    @Test
    void everyMethodAgreesWithTheJvm() throws Exception {
        int runs = BlockLift.agreeAll(classes, "p.B", 300);
        assertTrue(runs > 10_000, "runs: " + runs);
    }

    @Test
    void conditionsAreTheJumpConditions() throws Exception {
        // L16: op is the condition under which the JVM jumps (javac jumps over `then`, so a < 0 is ifge), and the taken arm is the target
        assertEquals("""
                0:  -> branch (a >= 0) 2 1
                1: return 1 -> exit
                2: return 2 -> exit
                """, BlockLift.show(BlockLift.lifted(classes, "p.B#zlt(I)I")));
        assertEquals("""
                0:  -> branch (a < 0) 2 1
                1: return 1 -> exit
                2: return 2 -> exit
                """, BlockLift.show(BlockLift.lifted(classes, "p.B#nzlt(I)I")));
        // if<cond> compares with the constant 0 (L16); a long goes through lcmp, whose node is an operand of the cmp
        assertEquals("""
                0:  -> branch ((a <=> b) != 0) 2 1
                1: return 1 -> exit
                2: return 2 -> exit
                """, BlockLift.show(BlockLift.lifted(classes, "p.B#leq(JJ)I")));
    }

    @Test
    void aTernaryHoldsItsValueInAStackVariable() throws Exception {
        assertEquals("""
                0:  -> branch (a <= b) 2 1
                1: s0 := (a - b) -> goto 3
                2: s0 := (b - a) -> goto 3
                3: return s0 -> exit
                """, BlockLift.show(BlockLift.lifted(classes, "p.B#tern(II)I")));
    }

    @Test
    void aValueUnderATernaryIsStoredBeforeTheBranchAndReadAfterTheJoin() throws Exception {
        // a * 3 is pending under the ternary: the flush before the branch gives it s0, the ternary's value is s1 (a position, a type)
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.B#heldAcross(II)I");
        assertEquals("""
                0: s0 := (a * 3) -> branch (b <= 0) 2 1
                1: s1 := a -> goto 3
                2: s1 := b -> goto 3
                3: return (s0 + (s1 * 5)) -> exit
                """, BlockLift.show(m));
        assertEquals(List.of("s0:I", "s1:I"), m.locals().stream().map(l -> l.name() + ":" + l.type()).toList());
    }

    @Test
    void aShortCircuitIsBranchesToTwoConstants() throws Exception {
        assertEquals("""
                0:  -> branch (a <= 0) 3 1
                1:  -> branch (b <= 0) 3 2
                2: s0 := 1 -> goto 4
                3: s0 := 0 -> goto 4
                4: return toBool(s0) -> exit
                """, BlockLift.show(BlockLift.lifted(classes, "p.B#and(II)Z")));
    }

    @Test
    void aBooleanParameterIsCopiedInTheEntryBlockOnceAndNotInsideTheLoop() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.B#boolLoop(ZI)Z");
        assertEquals(0, m.blocks().get(0).statements().size() - 1, "the entry block holds the one copy");
        assertEquals("p_1 := ofBool(p)", BlockLift.statements(m.blocks().get(0)).get(0));
        assertTrue(m.blocks().get(0).terminator() instanceof BlockForm.Goto g && g.target() == 1);
        for (BlockForm.Block b : m.blocks().subList(1, m.blocks().size())) {
            assertTrue(!BlockLift.statements(b).contains("p_1 := ofBool(p)"), "the copy is not repeated in block " + b.number());
        }
        // the entry block has no instruction: it has the offset of the first instruction and no line
        assertEquals(0, m.blocks().get(0).at());
        assertTrue(m.blocks().get(0).line().isEmpty());
    }

    @Test
    void blocksAreNumberedByOffsetAndKnowTheirOffsetAndLine() throws Exception {
        BlockForm.Lifted m = BlockLift.lifted(classes, "p.B#manyReturns(II)I");
        int previous = -1;
        for (BlockForm.Block b : m.blocks()) {
            assertTrue(b.at() > previous, "ascending offsets: block " + b.number());
            previous = b.at();
            assertTrue(b.line().isPresent(), "javac -g wrote a line for block " + b.number());
        }
        assertEquals(0, m.blocks().get(0).at());
    }
}
