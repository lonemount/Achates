// achates-fixture
// source: pitfall
// feature: PitShortSignedLoad
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:signed-bytes, pitfall:narrow-cast

package pitfall;

// Pitfall: saload sign-extends a short, so an element 0x8000..0xffff reads as -32768..-1. `a[i] & 0xffff` is the unsigned value;
// `toLong` has ones all the way up for a negative element; `a[i] >>> 8` shifts the sign-extended int (a negative element gives
// a number with eight 1 bits above the byte). `minSigned` of an array with a 0x8000 element is -32768.
public final class PitShortSignedLoad {
    static int loadAt(short[] a, int i) { return a[i]; }
    static int unsignedAt(short[] a, int i) { return a[i] & 0xffff; }
    static boolean isNegative(short[] a, int i) { return a[i] < 0; }
    static long toLong(short[] a, int i) { return a[i]; }
    static long toLongUnsigned(short[] a, int i) { return a[i] & 0xffffL; }
    static int ushiftRight(short[] a, int i) { return a[i] >>> 8; }
    static int ushiftMasked(short[] a, int i) { return (a[i] & 0xffff) >>> 8; }
    static int highByte(short[] a, int i) { return (a[i] >> 8) & 0xff; }
    static int sumSigned(short[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int minSigned(short[] a) {
        int m = Integer.MAX_VALUE;
        for (int i = 0; i < a.length; i++) { if (a[i] < m) { m = a[i]; } }
        return m;
    }
}
