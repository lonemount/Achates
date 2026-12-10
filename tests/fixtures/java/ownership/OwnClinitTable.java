// achates-fixture
// source: ownership-rule
// feature: OwnClinitTable
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: fib(I)I
// method: last()I
// method: wide(I)J

package ownership;

// A `<clinit>` that fills a `static final int[]` by stores of literals and by cells it has already stored, with no loop and no call:
// inside L38.3's closed list (a `getstatic` of the class's own final field, `iaload`, `iadd`, `iastore`, constant counts). The same for
// a `long[]`. The readers are accepted.
public final class OwnClinitTable {
    static final int[] T = new int[8];
    static final long[] W = new long[3];

    static {
        T[0] = 1;
        T[1] = 1;
        T[2] = T[0] + T[1];
        T[3] = T[1] + T[2];
        T[4] = T[2] + T[3];
        T[5] = T[3] + T[4];
        T[6] = 13;
        T[7] = T[5] + T[6];
        W[0] = 1L << 33;
        W[1] = -7L;
        W[2] = W[0] + W[1];
    }

    static int fib(int i) { return T[i]; }

    static int last() { return T[T.length - 1]; }

    static long wide(int x) { return W[2] + x; }
}
