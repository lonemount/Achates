// achates-fixture
// source: tricky-source
// feature: TrickyCompoundLongInt
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:compound-widening@int, tricky:compound-widening@long

package tricky;

// `i += l` with `int i` and `long l` is `i = (int) (i + l)` (JLS 15.26.2): the compilers widen `i` with i2l, add in long, and
// narrow with l2i. `l += i` widens `i` only. The same holds for the other compound operators. No branch, no call: straight-line
// code.
public final class TrickyCompoundLongInt {
    static int addLongToInt(int i, long l) { i += l; return i; }
    static long addIntToLong(long l, int i) { l += i; return l; }
    static int subLongFromInt(int i, long l) { i -= l; return i; }
    static int mulByLong(int i, long l) { i *= l; return i; }
    static int divByLong(int i, long l) { i /= l; return i; }
    static int remByLong(int i, long l) { i %= l; return i; }
    static int andLong(int i, long l) { i &= l; return i; }
    static int orLong(int i, long l) { i |= l; return i; }
    static int xorLong(int i, long l) { i ^= l; return i; }
    static int chain(int i, long l, int j) { i += l + j; return i; }
    static long intOperandsWiden(long l, int a, int b) { l += a * b; return l; }
    static long longMulInt(long l, int i) { l *= i; return l; }
    static long longXorInt(long l, int i) { l ^= i; return l; }
}
