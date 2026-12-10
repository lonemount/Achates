// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Discount
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: DiscountDriver#run
// covers: rule:params-borrowed

package probe;

// Round 2 of F1: what the discount of the findings already there at entry does to a sharing the method makes on top of them.
//   fill:     the witness aliases m[0] and m[1] first; the method stores one fresh row into both: a new sharing with the same finding text.
//   fillF:    the same body on a forest: the sharing is the method's.
//   swap:     the witness aliases m[0] and m[2] first; the method only permutes rows 0 and 1, so the same row is still shared twice,
//             now reached as m[1] and m[2]: no violation happened during the activation, the finding only has a new path.
//   addAlias: the witness aliases m[0] and m[1] first; the method stores m[0] into m[2] too: a sharing the method made (a third reach).
public final class Discount {
    static void fill(int[][] m) { int[] r = new int[1]; m[0] = r; m[1] = r; }
    static void fillF(int[][] m) { int[] r = new int[1]; m[0] = r; m[1] = r; }
    static void swap(int[][] m) { int[] t = m[0]; m[0] = m[1]; m[1] = t; }
    static void addAlias(int[][] m) { m[2] = m[0]; }
}
final class DiscountDriver {
    static void run() {
        int[][] a = new int[2][1]; a[0] = a[1]; Discount.fill(a);
        Discount.fillF(new int[2][1]);
        int[][] s = new int[3][1]; s[0] = s[2]; Discount.swap(s);
        int[][] d = new int[3][1]; d[0] = d[1]; Discount.addAlias(d);
    }
}
