// achates-fixture
// source: tricky-source
// feature: TrickyCompoundShift
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:compound-shift@int, tricky:compound-shift@long

package tricky;

// Compound shifts `<<=`, `>>=` and `>>>=` on int and long. The count is masked to 5 bits for an int and 6 for a long, and a
// `long` count on an `int` operand is narrowed with l2i first (JLS 15.19: the type of a shift is the type of the left operand
// alone).
public final class TrickyCompoundShift {
    static int shlConst(int x) { x <<= 33; return x; }
    static int shrN(int x, int n) { x >>= n; return x; }
    static int ushrN(int x, int n) { x >>>= n; return x; }
    static long shlConstLong(long x) { x <<= 65; return x; }
    static long shrNLong(long x, int n) { x >>= n; return x; }
    static long ushrNLong(long x, int n) { x >>>= n; return x; }
    static int shlByLong(int x, long n) { x <<= n; return x; }
    static long shlLongByLong(long x, long n) { x <<= n; return x; }
    static int combo(int x, int n) { x <<= n; x >>= n; x >>>= n; return x; }
    static int oneShl(int n) { int x = 1; x <<= n; return x; }
    static long ushrByLong(long x, long n) { x >>>= n; return x; }
}
