// achates-fixture
// source: promoted:review-M2-S1
// feature: EcjShapes
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M2-S1): the code shapes ECJ writes and javac does not, inside M1's straight-line subset, so that the
// lifter is judged on both (docs/ir-spec.md L2, L9, 2.5; docs/notes/compilers.md). ECJ drops a store to a local that is never
// read and pops the value instead (`pop`, `pop2`: the division's check must stay, L9), folds `& 0`, `& 1`, `| 0`, `^ 0` and
// their boolean forms, inlines a `final` local constant, writes `iinc` for `a = a + 1`, and orders its LocalVariableTable
// differently. javac keeps every store and every operator. Both variants are ACCEPT; the JVM throws at a zero divisor in
// both, and the model must too.
public class EcjShapes {
    // a dead division: ECJ pops the quotient, javac stores it
    static int divDead(int a, int b) { int q = a / b; return 0; }
    static int remDead(int a, int b) { int r = a % b; return a; }
    static long divDeadLong(long a, long b) { long q = a / b; return 0L; }
    static long remDeadLong(long a, long b) { long r = a % b; return 1L; }
    // two dead divisions: both checks, in order
    static int twoDead(int a, int b, int c) { int q = a / b; int r = a % c; return a; }
    // a dead division after a used store
    static int deadAfterUsed(int a, int b) { int r = a * b; int u = a / b; return r; }
    // the first store is dead, the local is read later
    static int deadOverwritten(int a, int b, int c) { int x = a / b; x = c; return x; }
    // a dead quotient feeding a dead quotient
    static int deadDivChain(int a, int b, int c) { int q = a / b; int r = q / c; return a; }
    // a division whose value an operator with a constant discards
    static int divAndZero(int a, int b) { return (a / b) & 0; }
    static int divTimesZero(int a, int b) { return (a / b) * 0; }
    static int remOrZero(int a, int b) { return (a % b) | 0; }
    static long divAndZeroLong(long a, long b) { return (a / b) & 0L; }
    // a final local constant: ECJ inlines it, javac stores it
    static int finalLocal(int a) { final int K = 7; return a * K; }
    static long finalDivisor(long a) { final long K = 0x100000000L; return a / K; }
    static int finalZeroDivisor(int a) { final int Z = 0; return a / Z; }
    // iinc for a = a + 1 (ECJ), iadd and istore (javac)
    static int plusOne(int a) { a = a + 1; return a; }
    static int minusOne(int a) { a = a - 1; return a; }
    static int plusBig(int a) { a = a + 200; return a; }
    static int plusHuge(int a) { a = a + 70000; return a; }
    // boolean operators with a constant: ECJ folds them
    static boolean boolAndTrue(boolean b) { return b & true; }
    static boolean boolAndFalse(boolean b) { return b & false; }
    static boolean boolOrTrue(boolean b) { return b | true; }
    static boolean boolOrFalse(boolean b) { return b | false; }
    static boolean boolXorFalse(boolean b) { return b ^ false; }
    static boolean boolLocal(boolean b) { boolean c = b & true; return c | false; }
    // int and long operators with a neutral or absorbing constant
    static int intAndZero(int a) { return a & 0; }
    static int intOrZero(int a) { return a | 0; }
    static int intXorZero(int a) { return a ^ 0; }
    static int intShiftZero(int a) { return a << 0; }
    static long longAndZero(long a) { return a & 0L; }
    static long longOrZero(long a) { return a | 0L; }
    // locals whose slots and names ECJ orders differently
    static long slotReuse(int a, long b) { int r; { int t = a * 2; r = t + 1; } long s; { long t = b * 3; s = t + r; } return s; }
    static int chain(int a) { int x, y; x = y = a + 1; return x * y; }
    static int dupStore(int a) { int x = a; int y = x; int z = y; return z; }
    static int postInc(int a) { int b = a++; return a + b; }
    static int unusedParam(int a, int b) { return a + 1; }
    static int deadConst(int a) { int k = 5; return a; }
    static long deadConstLong(long a) { long k = 5L; return a; }
}
