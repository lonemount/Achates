// achates-fixture
// source: promoted:review-M3-T1a
// feature: Narrow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: inc(B)B
// method: plus(B)B
// method: charLoop(CI)I
// bound: n in -5..300
// method: cmp(SS)S
// method: noCast(B)B
// method: fromArr([II)B
// method: upper(C)C
// method: byteArr([BII)I
// method: charArr([CII)I
// method: shortArr([SII)I
// method: boolArr([ZIZ)Z
// method: boolArrInt([ZI)I
// method: zRet(I)Z
// method: mixed(BCSZ)S
// method: widenAll(BSC)I
// method: longOf(B)J
// method: retLong(J)B
// method: chained(I)C
package review;

// Reviewer fixture (M3-T1a, "where to push" 4: L7, L28, section 1). Narrow parameters that are assigned (`inc`, `plus`,
// `charLoop`: the `istore` assigns the copy, never the parameter), the copies' names (the parameter's name with `_1`, as
// 2.5 gives for a `Z` and the example `m3-narrow` for the others), narrow returns with and without a cast (`toByte` over
// `i2b`, `toByte` over a bare load), the typed element reads and writes of `[B`, `[C`, `[S` and `[Z` (sign, zero, bit), and
// the chain `(char) (byte) x` (`i2c` over `i2b`, nothing dropped: L9).
public class Narrow {
    public static byte inc(byte b) {
        b = (byte) (b + 1);
        return b;
    }

    public static byte plus(byte b) {
        b++;
        return b;
    }

    public static int charLoop(char c, int n) {
        int s = 0;
        for (char d = c; d < n; d++) {
            s += d;
        }
        return s;
    }

    public static short cmp(short s, short t) {
        return s < t ? s : t;
    }

    public static byte noCast(byte b) {
        return b;
    }

    public static byte fromArr(int[] a, int i) {
        return (byte) a[i];
    }

    public static char upper(char c) {
        return (char) (c & ~32);
    }

    public static int byteArr(byte[] a, int i, int v) {
        a[i] = (byte) v;
        return a[i];
    }

    public static int charArr(char[] a, int i, int v) {
        a[i] = (char) v;
        return a[i];
    }

    public static int shortArr(short[] a, int i, int v) {
        a[i] = (short) v;
        return a[i];
    }

    public static boolean boolArr(boolean[] a, int i, boolean v) {
        a[i] = v;
        return a[i] & !v;
    }

    public static int boolArrInt(boolean[] a, int i) {
        return a[i] ? 2 : 3;
    }

    public static boolean zRet(int x) {
        return (x & 2) != 0;
    }

    public static short mixed(byte b, char c, short s, boolean z) {
        return (short) (z ? b + c : s - c);
    }

    public static int widenAll(byte b, short s, char c) {
        return b * 65536 + s * 256 + c;
    }

    public static long longOf(byte b) {
        return b;
    }

    public static byte retLong(long l) {
        return (byte) l;
    }

    public static char chained(int x) {
        return (char) (byte) x;
    }
}
