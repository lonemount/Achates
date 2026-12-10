// achates-fixture
// source: tricky-source
// feature: TrickyShortCompound
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound, pitfall:narrow-cast

package tricky;

// The same as TrickyByteCompound for a short: `s += 1` is `s = (short) (s + 1)` (iadd, i2s), so it wraps at 32767, and
// `s *= 2` keeps the low 16 bits of the int product, so it can flip the sign. `s *= k` with an int `k` multiplies in int and then
// narrows (the product of two shorts and an int can leave the short range by far, and can wrap the int too). `s >>>= 1` of a
// negative short shifts the sign-extended int and cuts it to 16 bits again.
public final class TrickyShortCompound {
    static short addOne(short s) { s += 1; return s; }
    static short addInt(short s, int x) { s += x; return s; }
    static short addLong(short s, long x) { s += x; return s; }
    static short subOne(short s) { s -= 1; return s; }
    static short mulTwo(short s) { s *= 2; return s; }
    static short mulInt(short s, int k) { s *= k; return s; }
    static short shl1(short s) { s <<= 1; return s; }
    static short shr1(short s) { s >>= 1; return s; }
    static short ushr1(short s) { s >>>= 1; return s; }
    static short xorMask(short s, int m) { s ^= m; return s; }
    static short incr(short s) { s++; return s; }
    static short decr(short s) { s--; return s; }
    static short postIncValue(short s) { return s++; }
    static short preIncValue(short s) { return ++s; }
    static short sumShorts(short[] a) {
        short t = 0;
        for (int i = 0; i < a.length; i++) { t += a[i]; }
        return t;
    }
    static void scaleAll(short[] a, int k) {
        for (int i = 0; i < a.length; i++) { a[i] *= k; }
    }
}
