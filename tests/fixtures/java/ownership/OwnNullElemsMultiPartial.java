// achates-fixture
// source: ownership-rule
// feature: OwnNullElemsMultiPartial
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership;

// `new int[2][3][]` is a multianewarray with two counts for an array of three dimensions: the third dimension's arrays are null.
// The lifter refuses a multianewarray with fewer counts than dimensions (docs/ir-spec.md section 7, L26).
public final class OwnNullElemsMultiPartial {
    static int partial(int a, int b) { return new int[a][b][].length; }
    static int partialConst() { return new int[2][3][].length; }
}
