// M6-T1c reviewer, round 3 (run.sh check 7, --deep; no fixture marker: a helper program). Java's M(p): javac writes no flag (KN1), but
// the null test and check.nonnull admit Null joined with Ref(p) (docs/ownership.md 4, KN4 (b)), so docs/naming.md's "Allocation-root
// placeholders (M6, E3)" applies to javac documents too: a multianewarray root (T is a row type), an object root made in a loop, a long[] root.
package review1c3j;

public final class Act1c3J {
    // E3 on a multianewarray root, M(A(0)) at a null test only (Java has no flags: KN1; the test is admitted, KN4 (b))
    public static int multi(int n) {
        int[][] a = null;
        if (n > 0) a = new int[n][2];
        if (a != null) {
            a[0][1] = 5;
            return a[0][1] + a.length;
        }
        return -1;
    }

    // E3: an object root made in a loop, tested after it
    public static int objLoop(int n) {
        Pt p = null;
        for (int i = 0; i < n; i++) {
            p = new Pt();
            p.x = i;
        }
        if (p != null) return p.x;
        return -7;
    }

    // E3 + check.nonnull refinement: a long[] root, a maybe after a join, then a dereference that throws on null
    public static long nn(int n) {
        long[] a = null;
        if (n > 1) a = new long[n];
        a[0] = 3L;
        return a[0];
    }

    public static final class Pt {
        public int x;
    }
}
