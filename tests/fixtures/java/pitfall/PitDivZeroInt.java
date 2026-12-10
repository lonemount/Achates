// achates-fixture
// source: pitfall
// feature: PitDivZeroInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@int

package pitfall;

// Corner (JVMS 6.5 idiv, irem): a zero divisor throws ArithmeticException, also when the dividend is 0
// (`0 / 0`) and also for `%`. The exception class is what the comparison sees (D11).
public final class PitDivZeroInt {
    public static int div(int a, int b) { return a / b; }
    public static int rem(int a, int b) { return a % b; }
    public static int divByZero(int a) { return a / 0; }
    public static int remByZero(int a) { return a % 0; }
    public static int zeroDiv(int b) { return 0 / b; }
    public static int zeroRem(int b) { return 0 % b; }
}
