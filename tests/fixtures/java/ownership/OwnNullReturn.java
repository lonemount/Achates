// achates-fixture
// source: ownership-rule
// feature: OwnNullReturn
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership;

// A null returned, and a maybe-null returned: `return null` is the binding `Null`; `r` in `maybe` is `Null` joined with a fresh
// array at the return, a maybe-null reference (docs/ownership.md section 4 and section 11 example 6: `mk`). Both are
// NULL_ELEMENTS, with no detail.
public final class OwnNullReturn {
    static int[] nothing() { return null; }
    static int[] maybe(int n) {
        int[] r = null;
        if (n > 0) { r = new int[n]; }
        return r;
    }
}
