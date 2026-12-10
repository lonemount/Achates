// achates-fixture
// source: jvm-spec
// feature: UnsupDoubleArith
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// `double` arithmetic: `dadd`, `dsub`, `dmul`, `ddiv`, `drem`, `dneg` (JVMS 6.5). Five methods take and return `double`; two take
// `int` or `long` and use `double` locals, so the instruction alone (`l2d`, `ddiv`, `d2l`) is what the lifter refuses.
// Every reason is FLOAT.
public final class UnsupDoubleArith {
    static double add(double a, double b) { return a + b; }
    static double sub(double a, double b) { return a - b; }
    static double mul(double a, double b) { return a * b; }
    static double div(double a, double b) { return a / b; }
    static double rem(double a, double b) { return a % b; }
    static double neg(double a) { return -a; }
    static long divViaLocals(long a, long b) { double x = a; double y = b; return (long) (x / y); }
    static int addViaLocals(int a, int b) { double x = a; double y = b; return (int) (x + y); }
}
