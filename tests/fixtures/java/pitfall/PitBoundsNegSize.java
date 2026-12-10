// achates-fixture
// source: pitfall
// feature: PitBoundsNegSize
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:bounds-checks
// method: shrink
// method: sizeFromDiff
// bound: a in 0..30, b in 0..30
// method: sizeFromLong
// bound: n in -5..30
// method: sizeOverflow
// bound: n in 2..4
// method: sizeOverflowByte
// bound: n in 2..4
// method: sizeFromByte
// method: sizeFromChar
// method: sizeFromShort
// method: fill
// bound: n in -4..30
// method: minusOneConst
// method: negThenCatchless
// bound: n in -4..30

package pitfall;

// Pitfall: a negative size throws NegativeArraySizeException before anything is allocated. The size is often not a literal:
// `new int[a.length - 1]` of an empty array is -1 (`shrink`); `new int[n * 0x40000000]` wraps the int product (n = 2 gives
// MIN_VALUE and n = 3 gives -2^30, both negative; n = 4 gives 0: the bound n in 2..4 keeps the one size that is not negative
// from allocating anything large); a byte (`sizeFromByte`) is negative for a negative byte, a char never is (up to 65535 elements),
// a short is negative above 0x7fff, so `sizeFromShort` takes a negative one. The size that is cast from a long keeps the low 32
// bits (`sizeFromLong`). `negThenCatchless` makes the array of size n and writes element 0: it throws
// NegativeArraySizeException for n < 0 and ArrayIndexOutOfBoundsException for n = 0.
public final class PitBoundsNegSize {
    static int shrink(int[] a) { int[] b = new int[a.length - 1]; return b.length; }
    static int sizeFromDiff(int a, int b) { return new int[a - b].length; }
    static int sizeFromLong(long n) { return new int[(int) n].length; }
    static int sizeOverflow(int n) { return new int[n * 0x40000000].length; }
    static int sizeOverflowByte(int n) { return new byte[n * 0x40000000].length; }
    static int sizeFromByte(byte b) { return new int[b].length; }
    static int sizeFromChar(char c) { return new int[c].length; }
    static int sizeFromShort(short s) { return new long[s].length; }
    static int fill(int n) {
        int[] a = new int[n];
        for (int i = 0; i < n; i++) { a[i] = i; }
        return a.length;
    }
    static int minusOneConst() { int[] a = new int[-1]; return a.length; }
    static int negThenCatchless(int n) { int[] a = new int[n]; a[0] = 1; return a[0]; }
}
