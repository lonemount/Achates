// achates-fixture
// source: ownership-rule
// feature: OwnFreshDefensiveCopy
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations

package ownership;

// Copy a parameter's elements into a fresh array, element by element, and return or store the copy: every store is a scalar
// store into A(s), the read side is a read of the parameter (docs/ownership.md section 6, `fresh-allocations`, and the note
// after section 11 example 3). `replaceByCopy` moves the copy into the slot it was read from.
public final class OwnFreshDefensiveCopy {
    static int[] copy(int[] a) {
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        return c;
    }
    static void replaceByCopy(int[][] m, int i) {
        int[] src = m[i];
        int[] c = new int[src.length];
        for (int j = 0; j < src.length; j++) { c[j] = src[j]; }
        m[i] = c;
    }
    static long[] copyLong(long[] a) {
        long[] c = new long[a.length];
        for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        return c;
    }
}
