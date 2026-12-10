// achates-fixture
// source: pitfall
// feature: PitByteSignedLoad
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, corner:byte-array-load

package pitfall;

// Pitfall: baload sign-extends, so a byte 0x80..0xff reads as -128..-1 and everything built on it carries the sign. `a[i] & 0xff`
// is the unsigned value. A long made from a byte (`toLong`) is i2l of the sign-extended int: ones all the way up. `a[i] >>> 4`
// shifts the sign-extended int, not the byte, and so leaves a huge positive number for a negative byte; `highNibble` uses `>>`
// and a mask, and `ushiftMasked` masks first. `maxSigned` of an array of 0x80..0xff bytes is negative.
public final class PitByteSignedLoad {
    static int loadAt(byte[] a, int i) { return a[i]; }
    static int unsignedAt(byte[] a, int i) { return a[i] & 0xff; }
    static boolean isNegative(byte[] a, int i) { return a[i] < 0; }
    static long toLong(byte[] a, int i) { return a[i]; }
    static long toLongUnsigned(byte[] a, int i) { return a[i] & 0xffL; }
    static int shiftRight(byte[] a, int i) { return a[i] >> 4; }
    static int ushiftRight(byte[] a, int i) { return a[i] >>> 4; }
    static int ushiftMasked(byte[] a, int i) { return (a[i] & 0xff) >>> 4; }
    static int highNibble(byte[] a, int i) { return (a[i] >> 4) & 0xf; }
    static int sumSigned(byte[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int maxSigned(byte[] a) {
        int m = Integer.MIN_VALUE;
        for (int i = 0; i < a.length; i++) { if (a[i] > m) { m = a[i]; } }
        return m;
    }
}
