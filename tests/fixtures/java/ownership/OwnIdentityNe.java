// achates-fixture
// source: ownership-rule
// feature: OwnIdentityNe
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityNeDriver#run
// covers: rule:identity
// method: differ
// method: pickNe

package ownership;

// `a != b` on two objects of a final class: the same comparison of identity, over objects (docs/ownership.md section 6 `identity`;
// docs/ir-spec.md L37). Two `Box`es with equal fields are not the same object, and one `Box` passed twice is.
public final class OwnIdentityNe {
    static boolean differ(Box a, Box b) { return a != b; }

    static int pickNe(Box a, Box b) {
        if (a != b) { return 1; }
        return 0;
    }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class OwnIdentityNeDriver {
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
        return (OwnIdentityNe.differ(x, y) ? 2 : 0) + OwnIdentityNe.pickNe(x, y);
    }
}
