// achates-fixture
// source: jvm-spec
// feature: ObjSiblingRowsWrite
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// One call that writes two sibling parts of a parameter's tree, `b.left.w[0]` and `b.right.w[0]`, and a caller that reads both
// afterwards. The callee's `writes` names the parameter `b`; the model returns the whole updated `b`, so a write-back of one sibling
// that overwrites the other, or loses it, shows as a wrong read (docs/ownership.md section 2, the call; section 5.1). `putBoth` is the
// callee, `run` the caller whose reads decide, `viaLocals` writes through two locals that name the two rows (reborrows, section 2),
// then reads through the parameter, and `swapRows` moves a value between a sibling of `a` and a sibling of `b`: two parameters,
// disjoint by the promise, each written in a different row.
public final class ObjSiblingRowsWrite {
    static void putBoth(Box b, int x) {
        b.left.w[0] = x;
        b.right.w[0] = x + 1;
    }

    static int run(Box b, int x) {
        putBoth(b, x);
        return b.left.w[0] * 31 + b.right.w[0];
    }

    static int viaLocals(Box b, int x) {
        Side l = b.left;
        Side r = b.right;
        l.w[0] = x;
        r.w[0] = x * 2;
        return b.left.w[0] - b.right.w[0];
    }

    static int swapRows(Box a, Box b) {
        int t = a.left.w[0];
        a.left.w[0] = b.right.w[0];
        b.right.w[0] = t;
        return a.left.w[0] * 31 + b.right.w[0];
    }
}

final class Side {
    int[] w = new int[3];
}

final class Box {
    Side left = new Side();
    Side right = new Side();
}
