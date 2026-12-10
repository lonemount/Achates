// achates-fixture
// source: ownership-rule
// feature: OwnIdentityEq
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityEqDriver#run
// covers: rule:identity
// method: same
// method: pick

package ownership;

// `a == b` on two arrays compares identity (`if_acmpne` or `if_acmpeq` with no `null` operand): the model has no identity, and the
// answer depends on whether the caller passed one array twice or two equal arrays (docs/ownership.md section 6 `identity`,
// docs/ir-spec.md L37). The witness passes one array twice (`shared`) and then a deep copy, and returns different results.
public final class OwnIdentityEq {
    static boolean same(int[] a, int[] b) { return a == b; }

    static int pick(int[] a, int[] b) {
        if (a == b) { return 1; }
        return 0;
    }
}

final class OwnIdentityEqDriver {
    static int run(boolean shared) {
        int[] x = new int[] { 1, 2, 3 };
        int[] y = shared ? x : x.clone();
        return (OwnIdentityEq.same(x, y) ? 2 : 0) + OwnIdentityEq.pick(x, y);
    }
}
