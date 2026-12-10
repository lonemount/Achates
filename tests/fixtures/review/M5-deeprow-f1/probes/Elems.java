// review probe (M5-deeprow-f1): run.sh puts the marker on line 1 in a scratch root
// source: promoted:review-M5-deeprow-f1
// feature: Elems
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: ints([I)I
// bound: elem(a) in -2..40
// method: grid([[II)I
// bound: elem(g) in -3..3
// method: chars([C)I
// bound: elem(c) in 65..90
// method: bytes([B)I
// bound: elem(b) in -128..-120
// method: shorts([[[S)I
// bound: elem(s) in 32700..32767
// method: longs([J)J
// bound: elem(a) in -5..5
// method: longFull([J)J
// bound: elem(a) in -9223372036854775808..9223372036854775807
// method: longNonNeg([J)J
// bound: elem(a) in 0..9223372036854775807
// method: longNeg([J)J
// bound: elem(a) in -9223372036854775808..-1
// method: afterLong(J[I)I
// bound: elem(#1) in 1..2, #0 in -3..3
// method: oneOfTwo([I[I)I
// bound: elem(b) in 7..9
// method: lenAndElem([II)I
// bound: len(a) in 0..3, elem(a) in 100..101
// method: withScalar([II)I
// bound: elem(a) in 0..1, n in 5..6
// method: hull([I)I
// bound: elem(a) in 0..5
// method: hull
// bound: elem(a) in 20..30
// method: half([I)I
// bound: elem(a) in 0..5
// method: half
// method: halfLen([I)I
// bound: elem(a) in 0..5
// method: halfLen
// bound: len(a) in 0..3
// method: inst([II)I
// bound: elem(#0) in 3..4
// method: <init>([II)V
// bound: elem(a) in -1..1, k in 0..2
// method: unbounded([I)I
// method: longScalar(J)J
// bound: x in 0..9223372036854775807

package review;

// M5-deeprow-f1's probes of `elem(p)` (docs/fixture-format.md 9.2; plan/M5-tasks.md "M5-deeprow-f1", E1 and E2). Every innermost element
// type that a header may bound (int, char, byte, short, long; one, two and three dimensions); a range at the edge of its type (bytes, shorts)
// and the whole long range (longFull); a long range of 2^63 values, half the type (longNonNeg, longNeg: finding F1, where the generator's
// fold overflows; longScalar is the same fold on a scalar, older than the branch); `#<i>` after a long (afterLong); one array of two
// bounded (oneOfTwo); `elem` beside `len` on one parameter (lenAndElem) and beside a scalar bound (withScalar); two parts that select one
// method: both bounded (hull), one unbounded (half), one with `len` only (halfLen); an instance method (inst: the receiver is input 0)
// and a constructor (`<init>`: no receiver among the inputs). tools/ranges.txt is the reviewer's reading of each part.
public class Elems {
    int v;

    public Elems() { v = 0; }
    public Elems(int[] a, int k) { v = a.length > 0 ? a[0] + k : k; }

    static int ints(int[] a) { int s = 0; for (int x : a) s += x; return s; }
    static int grid(int[][] g, int i) { return g.length > 0 && g[0].length > 0 ? g[0][0] + i : i; }
    static int chars(char[] c) { int s = 0; for (char x : c) s += x; return s; }
    static int bytes(byte[] b) { int s = 0; for (byte x : b) s += x; return s; }
    static int shorts(short[][][] s) { return s.length; }
    static long longs(long[] a) { long s = 0; for (long x : a) s += x; return s; }
    static long longFull(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long longNonNeg(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long longNeg(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static int afterLong(long n, int[] a) { return a.length + (int) n; }
    static int oneOfTwo(int[] a, int[] b) { return a.length + b.length; }
    static int lenAndElem(int[] a, int n) { return a.length + n; }
    static int withScalar(int[] a, int n) { return a.length + n; }
    static int hull(int[] a) { return a.length; }
    static int half(int[] a) { return a.length; }
    static int halfLen(int[] a) { return a.length; }
    int inst(int[] a, int n) { return a.length + n + v; }
    static int unbounded(int[] a) { return a.length; }
    static long longScalar(long x) { return x; }
}
