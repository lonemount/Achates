// achates-fixture
// source: ownership-rule
// feature: OwnAmbigTernary
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths
// method: pick
// method: pickBox
// method: pickThis

package ownership;

// `c ? a.w : b.w` is the path `(P(0), .w)` on one arm and `(P(1), .w)` on the other, and the local that holds the join is used by a
// write: the model would have to know which parameter's object to update (the field form of `OwnAmbigParamTernary`;
// docs/ownership.md section 11 example 12: `ambig`). `pickBox` is the same for the objects themselves, and `pickThis` for a
// path through `this` against one through a parameter.
public final class OwnAmbigTernary {
    int[] w;

    OwnAmbigTernary() { this.w = new int[4]; }

    static void pick(Box a, Box b, boolean c) {
        int[] t = c ? a.w : b.w;
        t[0] = 1;
    }

    static void pickBox(Box a, Box b, boolean c) {
        Box t = c ? a : b;
        t.x = 1;
    }

    void pickThis(Box o, boolean c) {
        int[] t = c ? this.w : o.w;
        t[0] = 1;
    }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}
