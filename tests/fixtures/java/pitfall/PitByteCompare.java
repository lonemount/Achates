// achates-fixture
// source: pitfall
// feature: PitByteCompare
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes

package pitfall;

// Pitfall: a byte is compared as the int it widens to, and that int is signed. `b == 0x80` and `b == 0xff` are never true
// (no byte widens to 128 or 255); `b == (byte) 0xff` is true for -1. `(b & 0xff) == 0x80` is how the unsigned test is written.
// `less` orders -1 below 1; `lessUnsigned` orders 0xff above 1. Both comparisons run on ints, so the result of a mistaken
// zero-extension would flip them.
public final class PitByteCompare {
    static boolean eq128(byte b) { return b == 0x80; }
    static boolean eq128Masked(byte b) { return (b & 0xff) == 0x80; }
    static boolean eqMinus128(byte b) { return b == -128; }
    static boolean eq255(byte b) { return b == 0xff; }
    static boolean eqCastFF(byte b) { return b == (byte) 0xff; }
    static boolean positive(byte b) { return b > 0; }
    static boolean atLeastHalf(byte b) { return (b & 0xff) >= 0x80; }
    static boolean less(byte a, byte b) { return a < b; }
    static boolean lessUnsigned(byte a, byte b) { return (a & 0xff) < (b & 0xff); }
    static int compare(byte a, byte b) { return a < b ? -1 : (a == b ? 0 : 1); }
    static int compareUnsigned(byte a, byte b) {
        int x = a & 0xff;
        int y = b & 0xff;
        return x < y ? -1 : (x == y ? 0 : 1);
    }
    static boolean sameBit(byte[] a, int i, int j) { return a[i] == a[j]; }
}
