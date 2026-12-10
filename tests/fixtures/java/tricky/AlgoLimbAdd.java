// achates-fixture
// source: tricky-source
// feature: AlgoLimbAdd
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:carry-chain, tricky:in-place-update, pitfall:compare-signed, pitfall:overflow@long

package tricky;

// Multi-limb addition over `long[]`, least significant limb first, each limb an unsigned 64-bit number. A carry out of a limb
// is found without `Long.compareUnsigned` (a call): `s < x` as unsigned is `(s ^ MIN) < (x ^ MIN)` with MIN = 0x8000...L, which
// turns the unsigned order into the signed one. `addLimbs` writes `out`, and returns the carry out of the top limb; `addInPlace`
// adds `b` into `a`; an `a` longer than `b` throws ArrayIndexOutOfBoundsException when the loop reaches the missing limb. A
// carry can arise twice in one limb (the limbs' sum and the sum plus the carry in): the two are or-ed, never both set.
// `incrementLimbs` adds one with a carry that stops early, `halfLimbs` keeps 32-bit digits in the low half of each limb and
// moves the carry with `>>> 32`, `isZero` and `compareLimbs` read the limbs only (an unsigned comparison from the top).
public final class AlgoLimbAdd {
    static long addLimbs(long[] a, long[] b, long[] out) {
        long carry = 0;
        for (int i = 0; i < a.length; i++) {
            long x = a[i];
            long y = b[i];
            long s = x + y;
            long c1 = (s ^ 0x8000000000000000L) < (x ^ 0x8000000000000000L) ? 1 : 0;
            long t = s + carry;
            long c2 = (t ^ 0x8000000000000000L) < (s ^ 0x8000000000000000L) ? 1 : 0;
            out[i] = t;
            carry = c1 | c2;
        }
        return carry;
    }
    static long addInPlace(long[] a, long[] b) {
        long carry = 0;
        for (int i = 0; i < a.length; i++) {
            long x = a[i];
            long s = x + b[i] + carry;
            carry = (s ^ 0x8000000000000000L) < (x ^ 0x8000000000000000L) ? 1 : (carry == 1 && s == x ? 1 : 0);
            a[i] = s;
        }
        return carry;
    }
    static long incrementLimbs(long[] a) {
        int i = 0;
        while (i < a.length) {
            a[i]++;
            if (a[i] != 0) { return 0; }
            i++;
        }
        return 1;
    }
    static long halfLimbs(long[] a, long[] b) {
        long carry = 0;
        for (int i = 0; i < a.length; i++) {
            long s = (a[i] & 0xffffffffL) + (b[i] & 0xffffffffL) + carry;
            a[i] = s & 0xffffffffL;
            carry = s >>> 32;
        }
        return carry;
    }
    static boolean isZero(long[] a) {
        for (int i = 0; i < a.length; i++) { if (a[i] != 0) { return false; } }
        return true;
    }
    static int compareLimbs(long[] a, long[] b) {
        for (int i = a.length - 1; i >= 0; i--) {
            long x = a[i] ^ 0x8000000000000000L;
            long y = b[i] ^ 0x8000000000000000L;
            if (x != y) { return x < y ? -1 : 1; }
        }
        return 0;
    }
}
