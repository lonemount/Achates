// achates-fixture
// source: promoted:review-M1-T2
// feature: CopyBound
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

// The bound on copies of docs/ir-spec.md L3: before `dup` copies an entry of more than 256 nodes (a `const` or a
// `load` counts 1, every other node 1 plus its operands), the lifter stores it to a temporary and copies the load.
// javac writes `int z = y = e;` as `<e>; dup; istore y; istore z`, so it does reach the bound. Since L13 (3.4) keeps
// every entry at depth 64 or less, a left-nested chain no longer reaches it: e is a balanced tree here, 8 or 9 deep,
// so L13 stores nothing and L3's count alone decides. at255: 128 loads and 127 iadd, 255 nodes, copied. at256: one
// leaf is `-x`, 256 nodes, copied (the rule says "more than 256"). at257: one leaf is `(x + x)`, 257 nodes, stored to
// t1 first, y := t1, z := t1. left129: the left-nested sum of 129 loads under the same statement: L13 stores t1 at
// the 64th iadd and t2 at the 127th (each a tree of depth 64), the entry `dup` copies is `(t2 + x) + x`, 5 nodes,
// and L3's bound has nothing to do (L3 counts nodes, L13 counts levels; neither changes the other).
// tools/Drive.java `copybound` checks each body against the reviewer's model of the rules, these shapes, and the JVM.
package p;

public class CopyBound {
    public static int at255(int x) {
        int y;
        int z = y = (((((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x))))) + (((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x)))))) + ((((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x))))) + (((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))))));
        return z + y;
    }

    public static int at256(int x) {
        int y;
        int z = y = (((((((-x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x))))) + (((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x) + (x
            + x)))))) + ((((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x))))) + (((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))))));
        return z + y;
    }

    public static int at257(int x) {
        int y;
        int z = y = ((((((((x + x) + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x))))) + (((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x + x)
            + (x + x)))))) + ((((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x
            + x) + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x
            + x) + (x + x))))) + (((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x
            + x) + (x + x)))) + ((((x + x) + (x + x)) + ((x + x) + (x + x))) + (((x + x) + (x + x)) + ((x
            + x) + (x + x)))))));
        return z + y;
    }

    public static int left129(int x) {
        int y;
        int z = y = x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x
            + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x
            + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x
            + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x
            + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x
            + x + x + x + x + x + x + x + x + x + x + x;
        return z + y;
    }

}
