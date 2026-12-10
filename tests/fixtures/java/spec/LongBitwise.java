// achates-fixture
// source: jvm-spec
// feature: LongBitwise
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// land, lor, lxor on long, and ~x. The masks are long constants (ldc2_w); `andInt`, `orInt` and `xorInt` take an int operand that is
// sign-extended first (i2l, then the operation).
public final class LongBitwise {
    static long and(long a, long b) { return a & b; }
    static long or(long a, long b) { return a | b; }
    static long xor(long a, long b) { return a ^ b; }
    static long not(long a) { return ~a; }
    static long andNot(long a, long b) { return a & ~b; }
    static long maskLow32(long a) { return a & 0xFFFFFFFFL; }
    static long maskHigh32(long a) { return a & 0xFFFFFFFF00000000L; }
    static long setSign(long a) { return a | 0x8000000000000000L; }
    static long andInt(long a, int b) { return a & b; }
    static long orInt(int a, long b) { return a | b; }
    static long xorInt(long a, int b) { return a ^ b; }
    static long mixed(long a, long b, long c) { return (a & b) | (~a & c) ^ (b | c); }
}
