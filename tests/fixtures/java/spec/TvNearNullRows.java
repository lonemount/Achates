// achates-fixture
// source: jvm-spec
// feature: TvNearNullRows
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: corner:tv-near-miss, rule:null-elements
// method: rowsOnly

package spec;

// Near-miss (M12-F1): `new int[n][]` makes an array whose elements are null. Arrays of arrays whose rows can be null are outside the rules
// (docs/ownership.md section 3.5): NULL_ELEMENTS. `TvArrays.zeroBelow` and `twoDim` allocate every row and are accepted.
public final class TvNearNullRows {
    static int rowsOnly(int n) {
        int[][] g = new int[n][];
        return g.length;
    }
}
