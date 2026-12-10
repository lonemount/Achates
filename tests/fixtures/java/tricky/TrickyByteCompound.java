// achates-fixture
// source: tricky-source
// feature: TrickyByteCompound
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound, pitfall:narrow-cast, pitfall:signed-bytes

package tricky;

// A compound assignment to a byte is `b = (byte) (b op x)`: the operation runs in int (or long, for a long right side), and an
// i2b puts the result back, so `b += 1` at 127 gives -128 and `b >>>= 1` of a negative byte shifts the sign-extended int (the
// bits that come in are cut off again by the i2b). `postIncValue` returns the old value, `preIncValue` the new one, both as a byte.
// `sumBytes` and `addAll` run the same narrowing in a loop over a byte[] (the sum wraps; `a[i] += x` is baload, iadd, i2b,
// bastore). Kotlin has no compound assignment on a Byte (`b += 1` is an Int and does not compile), so the twin writes the
// `toByte()` out; `x++` on a Byte local is the one compound form it has.
public final class TrickyByteCompound {
    static byte addOne(byte b) { b += 1; return b; }
    static byte addInt(byte b, int x) { b += x; return b; }
    static byte addLong(byte b, long x) { b += x; return b; }
    static byte subOne(byte b) { b -= 1; return b; }
    static byte mulTwo(byte b) { b *= 2; return b; }
    static byte shl1(byte b) { b <<= 1; return b; }
    static byte shr1(byte b) { b >>= 1; return b; }
    static byte ushr1(byte b) { b >>>= 1; return b; }
    static byte ushrN(byte b, int n) { b >>>= n; return b; }
    static byte xorMask(byte b, int m) { b ^= m; return b; }
    static byte incr(byte b) { b++; return b; }
    static byte decr(byte b) { b--; return b; }
    static byte postIncValue(byte b) { return b++; }
    static byte preIncValue(byte b) { return ++b; }
    static byte sumBytes(byte[] a) {
        byte s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static void addAll(byte[] a, int x) {
        for (int i = 0; i < a.length; i++) { a[i] += x; }
    }
}
