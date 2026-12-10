// achates-fixture
// source: jvm-spec
// feature: LongShift
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// lshl, lshr, lushr on long with an int count: only the low six bits of the count are used. A long count and an int shifted by a
// long count belong to the pitfall fixtures.
public final class LongShift {
    static long shl(long a, int n) { return a << n; }
    static long shr(long a, int n) { return a >> n; }
    static long ushr(long a, int n) { return a >>> n; }
    static long rotl(long a, int n) { return (a << n) | (a >>> -n); }
    static long rotr(long a, int n) { return (a >>> n) | (a << -n); }
    static long shiftOfSum(long a, int n, int m) { return a >> (n + m); }
    static long highWord(long a) { return a >>> 32; }
}
