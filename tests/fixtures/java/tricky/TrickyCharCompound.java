// achates-fixture
// source: tricky-source
// feature: TrickyCharCompound
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:narrow-compound, pitfall:char-width

package tricky;

// A char is unsigned: `c += 1` is `c = (char) (c + 1)` (iadd, i2c), so 0xFFFF becomes 0 and `c -= 1` at 0 becomes 0xFFFF
// (`c - 1` alone is the int -1). `c *= 2` and `c <<= 1` keep the low 16 bits. `c >>= 1` cannot meet a sign, since the char is
// zero-extended. `sumChars` wraps at 65536, and `shiftUpAll` does `a[i] += d` on a char[] (caload, iadd, i2c, castore).
// `incAsInt` reads the narrowed value back as an int, so the result is never negative.
public final class TrickyCharCompound {
    static char addOne(char c) { c += 1; return c; }
    static char addInt(char c, int x) { c += x; return c; }
    static char addLong(char c, long x) { c += x; return c; }
    static char subOne(char c) { c -= 1; return c; }
    static char mulTwo(char c) { c *= 2; return c; }
    static char shl1(char c) { c <<= 1; return c; }
    static char shr1(char c) { c >>= 1; return c; }
    static char xorMask(char c, int m) { c ^= m; return c; }
    static char incr(char c) { c++; return c; }
    static char decr(char c) { c--; return c; }
    static char postIncValue(char c) { return c++; }
    static char preIncValue(char c) { return ++c; }
    static char sumChars(char[] a) {
        char t = 0;
        for (int i = 0; i < a.length; i++) { t += a[i]; }
        return t;
    }
    static void shiftUpAll(char[] a, int d) {
        for (int i = 0; i < a.length; i++) { a[i] += d; }
    }
    static int incAsInt(char c) { c++; return c; }
}
