// achates-fixture
// source: promoted:review-M1-T1a
// feature: Consts
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): L5, one `const` per constant instruction at the ends of each range:
// `iconst_m1`, `iconst_5`, `bipush` (6, -128, 127), `sipush` (-129, 128, -32768, 32767), `ldc`
// (-32769, 32768, MAX, MIN), `lconst_0`, `lconst_1`, `ldc2_w` (2, -1, MAX, MIN, 2^32). The chain is
// left-associative, so the tree nests to the left and nothing is folded (L9).
public class Consts {
    public static int ints(int a) { return a + -1 + 5 + 6 + -128 + 127 + -129 + 128 + -32768 + 32767 + -32769 + 32768 + 2147483647 + -2147483648; }
    public static long longs(long a) { return a + 0L + 1L + 2L + -1L + 9223372036854775807L + -9223372036854775808L + 4294967296L; }
}
