// achates-fixture
// source: ownership-rule
// feature: OwnNullStoreRow
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership;

// A null stored into a slot: the tree would hold a null, which the value model has no way to say (docs/ownership.md section 6,
// `null-elements`; section 11 example 6: `clear`).
public final class OwnNullStoreRow {
    static void clear(int[][] m) { m[0] = null; }
    static void clearAt(int[][] m, int i) { m[i] = null; }
}
