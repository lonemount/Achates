// achates-fixture
// source: jvm-spec
// feature: IntDivRem
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@int

package spec;

// idiv and irem on int, including a zero divisor (ArithmeticException, the lifter's check.divisor) and MIN / -1, which does not
// throw and wraps to MIN (MIN % -1 is 0). Rounding toward zero and the sign of the remainder come from the generated
// inputs; the pitfalls have their own fixtures.
public final class IntDivRem {
    static int div(int a, int b) { return a / b; }
    static int rem(int a, int b) { return a % b; }
    static int divConst(int a) { return a / 7; }
    static int remConst(int a) { return a % 7; }
    static int divMinusOne(int a) { return a / -1; }
    static int remMinusOne(int a) { return a % -1; }
    static int divZero(int a) { return a / 0; }
    static int remZero(int a) { return a % 0; }
}
