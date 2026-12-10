// achates-fixture
// source: pitfall
// feature: PitBoundsMinusOne
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks

package pitfall;

// Pitfall: index -1 is never valid. The index test is `0 <= i < length` as one signed-to-unsigned comparison on the JVM, so -1
// is out of range for every array type and every length, including 0: `a[i - 1]` throws ArrayIndexOutOfBoundsException for
// i = 0, and `a[a.length - 1]` throws for an empty array (`lastOfEmpty`). `prev` reads `a[i]` first, so an out-of-range `i`
// throws there, and a valid `i` of 0 throws on the second read.
public final class PitBoundsMinusOne {
    static int loadConst(int[] a) { return a[-1]; }
    static void storeConst(int[] a) { a[-1] = 1; }
    static int loadBefore(int[] a, int i) { return a[i - 1]; }
    static long loadBeforeLong(long[] a, int i) { return a[i - 1]; }
    static int loadBeforeByte(byte[] a, int i) { return a[i - 1]; }
    static int loadBeforeShort(short[] a, int i) { return a[i - 1]; }
    static int loadBeforeChar(char[] a, int i) { return a[i - 1]; }
    static boolean loadBeforeBool(boolean[] a, int i) { return a[i - 1]; }
    static void storeBefore(int[] a, int i, int v) { a[i - 1] = v; }
    static int lastOfEmpty(int[] a) { return a[a.length - 1]; }
    static int fromEnd(int[] a, int k) { return a[a.length - k]; }
    static int prev(int[] a, int i) { return a[i] + a[i - 1]; }
}
