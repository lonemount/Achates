// achates-fixture
// source: pitfall
// feature: PitUnsignedHelper
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:unsigned-helper@int, pitfall:unsigned-helper@long, pitfall:compare-signed@int, pitfall:compare-signed@long

package pitfall;

// Pitfall: code that needs an unsigned compare, quotient or remainder on the JVM, which has only signed ones, writes them as source
// arithmetic instead of calling `Integer.compareUnsigned` and its neighbours: flip the sign bit and compare (`(a ^ MIN) < (b ^ MIN)`), widen to
// `long` and mask (`a & 0xFFFFFFFFL`), or for 64 bits the shift-and-correct division of Hacker's Delight. These are plain `int` and
// `long` instructions with no call, so they are ACCEPT whatever the unsigned types are; the pitfall is that a mistake in a mask, a sign
// bit or the correction step shows only for values with the high bit set, which the model must get exactly as the JVM does. The
// hand-written long division and remainder use signed `ldiv`/`lrem` and an `>>>` and so divide by zero as the JVM does
// (`ArithmeticException` from the signed division when the divisor is 0).
public final class PitUnsignedHelper {
    static int cmpInt(int a, int b) {
        int x = a ^ Integer.MIN_VALUE;
        int y = b ^ Integer.MIN_VALUE;
        return x < y ? -1 : (x == y ? 0 : 1);
    }
    static boolean ltInt(int a, int b) { return (a ^ Integer.MIN_VALUE) < (b ^ Integer.MIN_VALUE); }
    static int divInt(int a, int b) { return (int) ((a & 0xFFFFFFFFL) / (b & 0xFFFFFFFFL)); }
    static int remInt(int a, int b) { return (int) ((a & 0xFFFFFFFFL) % (b & 0xFFFFFFFFL)); }
    static long toLong(int a) { return a & 0xFFFFFFFFL; }
    static int cmpLong(long a, long b) {
        long x = a ^ Long.MIN_VALUE;
        long y = b ^ Long.MIN_VALUE;
        return x < y ? -1 : (x == y ? 0 : 1);
    }
    static long divLong(long a, long b) {
        if (b < 0) {
            return cmpLong(a, b) < 0 ? 0L : 1L;
        }
        if (a >= 0) {
            return a / b;
        }
        long q = ((a >>> 1) / b) << 1;
        long r = a - q * b;
        return cmpLong(r, b) >= 0 ? q + 1 : q;
    }
    static long remLong(long a, long b) { return a - divLong(a, b) * b; }
    static int clampInt(int a) { return cmpInt(a, 255) > 0 ? 255 : a; }
}
