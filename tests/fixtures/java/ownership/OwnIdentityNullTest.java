// achates-fixture
// source: ownership-rule
// feature: OwnIdentityNullTest
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:identity
// method: isNull
// method: isSet
// method: guard
// method: boxNull
// method: boxSet

package ownership;

// A comparison with `null` is a test of a value, not of identity (`ifnull`, `ifnonnull`: a `nullcmp` in the IR; docs/ir-spec.md L37,
// docs/ownership.md section 6 `identity`, section 11 example 18: `isNil`). The reference parameters are never `null` in the
// claim, so both arms are analysed as they stand (section 12).
public final class OwnIdentityNullTest {
    static int isNull(int[] a) {
        if (a == null) { return 1; }
        return 0;
    }

    static int isSet(int[] a) {
        if (a != null) { return 1; }
        return 0;
    }

    static int guard(int[] a) {
        if (a == null) { return -1; }
        return a.length;
    }

    static boolean boxNull(Box b) { return b == null; }

    static boolean boxSet(Box b) { return b != null; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}
