// achates-fixture
// source: pitfall
// feature: PitFloorDivMod
// compilers: javac, ecj
// milestone: M5
// covers: pitfall:division-rounding@int, pitfall:remainder-sign@int, corner:floor-div-mod@int
// method: truncDiv
// verdict: ACCEPT
// evidence: diff+monitor
// method: truncRem
// verdict: ACCEPT
// evidence: diff+monitor
// method: floorDivHand
// verdict: ACCEPT
// evidence: diff+monitor
// method: floorModHand
// verdict: ACCEPT
// evidence: diff+monitor
// method: floorDivLib
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorDiv(II)I
// evidence: none
// method: floorModLib
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I
// evidence: none

package pitfall;

// Java's `/` and `%` round toward zero and `%` takes the sign of the dividend; `Math.floorDiv` and `Math.floorMod` round toward
// negative infinity (`floorMod` takes the sign of the divisor). The two library methods are not rows of docs/ir-spec.md 7.2's table
// (E1), so a call has no model: `UNKNOWN_EXTERNAL:<callee id>`. The accept side writes the same functions by hand with `/`, `%`,
// `^` and a branch, which the pipeline models: `floorDivHand(-7, 2) == -4` where `truncDiv(-7, 2) == -3`, `floorModHand(-7, 2) == 1`
// where `truncRem(-7, 2) == -1`, and `floorModHand(7, -2) == -1`. `MIN / -1` is `MIN` in both and a zero divisor throws
// `ArithmeticException`, which the edge values reach.
public final class PitFloorDivMod {
    static int truncDiv(int a, int b) { return a / b; }

    static int truncRem(int a, int b) { return a % b; }

    static int floorDivHand(int a, int b) {
        int q = a / b;
        if (a % b != 0 && (a ^ b) < 0) { q--; }
        return q;
    }

    static int floorModHand(int a, int b) {
        int r = a % b;
        if (r != 0 && (r ^ b) < 0) { r += b; }
        return r;
    }

    static int floorDivLib(int a, int b) { return Math.floorDiv(a, b); }

    static int floorModLib(int a, int b) { return Math.floorMod(a, b); }
}
