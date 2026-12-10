// achates-fixture
// source: jvm-spec
// feature: TvDivTwice
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-effect-order, pitfall:div-zero

package spec;

// Translation validation (M12-F1): a divisor checked twice, and two throwing checks in one expression (docs/ir-spec.md section 5, rules 1, 3 and 6).
// The lifter writes one check.divisor for each executed division, so `a / b + c % b` carries two checks of `b`; the checks keep the bytecode order,
// so with both divisors zero the first division throws, and in both cases the exception is ArithmeticException.
public final class TvDivTwice {
    static int twice(int a, int c, int b) { return a / b + c % b; }
    static int thrice(int a, int b) { return a / b / b; }
    static int two(int a, int b, int c, int d) { return a / b + c / d; }
    static long twoLong(long a, long b, long c, long d) { return a / b - c % d; }
    static int mixed(int a, long b, int c) { return (int) (a / c + b / c); }
    static int viaCond(int a, int b) { return a / b > 0 ? a % b : 0; }
    static int dropped(int a, int b) {
        int unused = a / b;
        return 7;
    }
    static int constant(int a) { return a / 2 + a % 3; }
    static int guarded(int a, int b) { return b != 0 && a / b > 1 ? 1 : 0; }
}
