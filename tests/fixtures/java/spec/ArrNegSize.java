// achates-fixture
// source: jvm-spec
// feature: ArrNegSize
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:negative-array-size
// method: lenI
// bound: n in -5..20
// method: lenJ
// bound: n in -5..20
// method: lenB
// bound: n in -5..20
// method: lenS
// bound: n in -5..20
// method: lenC
// bound: n in -5..20
// method: lenZ
// bound: n in -5..20
// method: sizeSum
// bound: a in -10..10, b in -10..10
// method: multiNegInner
// bound: n in -3..5
// method: multiNegOuter
// method: multiNegBoth
// bound: n in -3..5, m in -3..5
// method: negConst
// method: minSize

package spec;

// newarray with a negative count throws NegativeArraySizeException (JVMS 6.5), for every element type (the six atypes), for a
// count computed as a sum, for the constant -1 and for MIN. multianewarray throws when any count is negative: `multiNegInner`
// whatever the outer count is (also 0, when nothing would be allocated), `multiNegOuter` and `multiNegBoth` too. Each method
// returns a length, so a count that is not negative gives that count back.
public final class ArrNegSize {
    static int lenI(int n) { return new int[n].length; }
    static int lenJ(int n) { return new long[n].length; }
    static int lenB(int n) { return new byte[n].length; }
    static int lenS(int n) { return new short[n].length; }
    static int lenC(int n) { return new char[n].length; }
    static int lenZ(int n) { return new boolean[n].length; }
    static int sizeSum(int a, int b) { return new int[a + b].length; }
    static int multiNegInner(int n) { return new int[n][-1].length; }
    static int multiNegOuter(int m) { return new int[-1][m].length; }
    static int multiNegBoth(int n, int m) { return new int[n][m].length; }
    static int negConst() { int[] a = new int[-1]; return a.length; }
    static int minSize() { return new int[Integer.MIN_VALUE].length; }
}
