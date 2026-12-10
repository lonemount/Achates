// achates-fixture
// source: promoted:review-M2-T1a
// feature: Joins
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M2-T1a): the stack at a join (docs/ir-spec.md L15, question 1 of the review). Every method leaves a
// value on the operand stack where two paths meet, and then reads it after something it depends on has changed.
// heldAcrossStore: the ternary's value (a or b) is flushed into s0 in each arm; `a = 7` after the join must not reach it.
// armAssign: the pending `a` below the ternary is read after the arm assigned `a`: L3 stores it before the store (t1), and
// the arm's own value goes through s0. twoLevels: a local assigned in both arms of the ternary and read on both sides.
// nested: two joins, one stack variable per position (s0 twice). asInt: booleans made from comparisons are ints 0/1 that
// go through s0. chain: a short circuit of three terms, two jumps to one target (a block with breaks). longUnder: a long
// below an int at the join (one entry each, L15). condDiv: a division inside an arm, checked in the arm (V-DIV-1).
public class Joins {
    public static int heldAcrossStore(int a, int b) { return (a > b ? a : b) + (a = 7); }
    public static int armAssign(int a, int b) { return a + (a > 0 ? (a = b) : b) + a; }
    public static int twoLevels(int a, int b) { int r = a; return r + (a > b ? (r = b) : (r = -b)) + r; }
    public static int nested(int a, int b, int c) { return a > 0 ? (b > 0 ? a + b : a - b) : (c > 0 ? c : -c); }
    public static int asInt(int a, int b) { int r = (a > b ? 1 : 0) + (a == b ? 1 : 0); return r; }
    public static boolean chain(int a, int b, int c) { return a > 0 && b > 0 || c > 0; }
    public static long longUnder(long x, int k) { return x + (k > 0 ? 1L : 2L) * k; }
    public static int condDiv(int a, int b) { return (b > 1 ? a / b : a) + (a > 1 ? b / a : b); }
}
