// achates-fixture
// source: ownership-rule
// feature: OwnIdentityHashCode
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityHashCodeDriver#run
// covers: rule:identity
// method: sameHash
// method: hash

package ownership;

// `System.identityHashCode(a)` is the object's identity as a number: one array passed twice has one hash, and a deep copy has
// another (docs/ir-spec.md L37, docs/ownership.md section 6 `identity`). The witness compares the two hashes; the chance that two
// live arrays have one identity hash is negligible and the run is deterministic in what it returns.
public final class OwnIdentityHashCode {
    static boolean sameHash(int[] a, int[] b) { return System.identityHashCode(a) == System.identityHashCode(b); }

    static int hash(int[] a) { return System.identityHashCode(a); }
}

final class OwnIdentityHashCodeDriver {
    static int run(boolean shared) {
        int[] x = new int[] { 1, 2, 3 };
        int[] y = shared ? x : x.clone();
        int h = OwnIdentityHashCode.hash(x);
        return OwnIdentityHashCode.sameHash(x, y) && h == OwnIdentityHashCode.hash(x) ? 1 : 0;
    }
}
