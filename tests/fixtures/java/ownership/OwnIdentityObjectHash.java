// achates-fixture
// source: ownership-rule
// feature: OwnIdentityObjectHash
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityObjectHashDriver#run
// covers: rule:identity
// method: sameHash
// method: hash

package ownership;

// `hashCode()` of a final class that does not override it resolves to `Object.hashCode()`, the identity hash (docs/ir-spec.md L37:
// "a call whose resolved method is `java.lang.Object.hashCode()`"). One `Box` passed twice has one hash; an equal `Box` has another.
public final class OwnIdentityObjectHash {
    static boolean sameHash(Box a, Box b) { return a.hashCode() == b.hashCode(); }

    static int hash(Box a) { return a.hashCode(); }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class OwnIdentityObjectHashDriver {
    static int run(boolean shared) {
        Box x = new Box();
        x.x = 5;
        Box y;
        if (shared) {
            y = x;
        } else {
            y = new Box();
            y.x = 5;
        }
        int h = OwnIdentityObjectHash.hash(x);
        return OwnIdentityObjectHash.sameHash(x, y) && h == OwnIdentityObjectHash.hash(x) ? 1 : 0;
    }
}
