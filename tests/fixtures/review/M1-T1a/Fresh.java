// achates-fixture
// source: promoted:review-M1-T1a
// feature: Fresh
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): shapes that break a lifter which ignores L3 (freshness), L4 (the
// divisor as popped) or L9 (one check per division). `expected/Fresh.ir.json` is the IR that
// sections 6 and 7 of docs/ir-spec.md give for javac's bytecode of this file; every method is on
// one line so that each statement's `line` is the method's line. javac only: the temporaries
// depend on the stack shape, and ECJ's is not pinned before M2.
public class Fresh {
    public static int mulEmbed(int x) { int y = (x = x + 1) * x; return y; }
    public static int postTwice(int x) { return x++ + x++; }
    public static int divPost(int a, int b) { return a / b++; }
    public static int divThenPost(int a, int b) { return a / b + b++; }
    public static int remZero(int a, int b) { return a % (b = 0); }
    public static int divAssign(int a, int b, int c) { return a / (b = c); }
    public static int divSelf(int a, int b) { return (a = a / b) / a; }
    public static int nestedDiv(int a, int b, int c) { return a / (b / c) + (c = 0); }
    public static int addSelf(int x) { return x + (x = 5); }
    public static int dupDiv(int a, int b) { int y; int z = y = a / b; return z + y; }
    public static int twoChecks(int a, int b) { return a / b + a / b; }
    public static long ldivLate(long a, long b) { return a / b + (b = 0); }
    public static int shiftPost(int a, long n) { return a << n++; }
    public static long widenPost(int x) { return (long) x + x++; }
    public static long lmulEmbed(long l) { long y = (l = l + 1) * l; return y; }
    public static int divByL2i(int a, long b) { return a / (int) b; }
    public static int selfPost(int x) { x = x++; return x; }
    public static int addPost(int x) { x += x++; return x; }
    public static long chain3(long a, long b, long c, long e) { a = b = c = e + 1; return a + b + c; }
}
