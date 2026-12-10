// achates-fixture
// source: jvm-spec
// feature: JdkUnsignedInt
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@int, pitfall:compare-signed@int

package spec;

// `Integer.divideUnsigned`, `remainderUnsigned`, `compareUnsigned` and `toUnsignedLong` are four of the J rows of docs/ir-spec.md 7.2 (KU1),
// all `public static` in `java.lang.Integer`, called with `invokestatic` and a `Methodref`. Their meaning is the table of section 4: the
// division and the remainder throw `java.lang.ArithmeticException` when the divisor's 32 bits are zero (the row does the check; no
// `check.divisor` precedes it) and otherwise return `floor(u_32(x) / u_32(y))` and `u_32(x) mod u_32(y)` at width 32; `compareUnsigned`
// returns -1, 0 or 1 by the unsigned order; `toUnsignedLong` returns the 32 bits zero-extended. The values that tell them from the
// signed operations are the ones with the high bit set: a dividend and a divisor near 2^31 and 2^32, and the divisor -1 (the maximum).
// Every method is ACCEPT, with the exception raised by the JVM mirrored by the model; the rows are active since M6-T2c.
public final class JdkUnsignedInt {
    static int div(int a, int b) { return Integer.divideUnsigned(a, b); }
    static int rem(int a, int b) { return Integer.remainderUnsigned(a, b); }
    static int cmp(int a, int b) { return Integer.compareUnsigned(a, b); }
    static long wide(int a) { return Integer.toUnsignedLong(a); }
    static boolean less(int a, int b) { return Integer.compareUnsigned(a, b) < 0; }
    static boolean atLeast(int a, int b) { return Integer.compareUnsigned(a, b) >= 0; }
    static int divConst(int a) { return Integer.divideUnsigned(a, 10); }
    static int remConst(int a) { return Integer.remainderUnsigned(a, 1000000007); }
    static int divZero(int a) { return Integer.divideUnsigned(a, 0); }
    static int remZero(int a) { return Integer.remainderUnsigned(a, 0); }
    static int quotRem(int a, int b) { return Integer.divideUnsigned(a, b) * b + Integer.remainderUnsigned(a, b); }
    static long widenSum(int a, int b) { return Integer.toUnsignedLong(a) + Integer.toUnsignedLong(b); }
    static int minU(int a, int b) { return Integer.compareUnsigned(a, b) <= 0 ? a : b; }
    static int digits(int n) {
        int d = 0;
        int x = n;
        while (x != 0) {
            x = Integer.divideUnsigned(x, 10);
            d++;
        }
        return d;
    }
}
