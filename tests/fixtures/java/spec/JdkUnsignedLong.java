// achates-fixture
// source: jvm-spec
// feature: JdkUnsignedLong
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:divide-by-zero@long, pitfall:compare-signed@long

package spec;

// `Long.divideUnsigned`, `remainderUnsigned` and `compareUnsigned`, three of the J rows of docs/ir-spec.md 7.2 (KU1): the 64-bit twins of
// `JdkUnsignedInt`. Division and remainder throw `java.lang.ArithmeticException` when the divisor's 64 bits are zero and otherwise
// return `floor(u_64(x) / u_64(y))` and `u_64(x) mod u_64(y)`; `compareUnsigned` returns -1, 0 or 1 by the unsigned order. The cases that
// tell them from the signed operations: a dividend or a divisor with bit 63 set (near 2^63 and 2^64) and the divisor -1 (the maximum).
// Every method is ACCEPT.
public final class JdkUnsignedLong {
    static long div(long a, long b) { return Long.divideUnsigned(a, b); }
    static long rem(long a, long b) { return Long.remainderUnsigned(a, b); }
    static int cmp(long a, long b) { return Long.compareUnsigned(a, b); }
    static boolean less(long a, long b) { return Long.compareUnsigned(a, b) < 0; }
    static boolean atLeast(long a, long b) { return Long.compareUnsigned(a, b) >= 0; }
    static long divConst(long a) { return Long.divideUnsigned(a, 10L); }
    static long remConst(long a) { return Long.remainderUnsigned(a, 1000000007L); }
    static long divZero(long a) { return Long.divideUnsigned(a, 0L); }
    static long remZero(long a) { return Long.remainderUnsigned(a, 0L); }
    static long quotRem(long a, long b) { return Long.divideUnsigned(a, b) * b + Long.remainderUnsigned(a, b); }
    static long maxU(long a, long b) { return Long.compareUnsigned(a, b) >= 0 ? a : b; }
    static int digitSum(long n) {
        int s = 0;
        long x = n;
        while (x != 0L) {
            s += (int) Long.remainderUnsigned(x, 10L);
            x = Long.divideUnsigned(x, 10L);
        }
        return s;
    }
}
