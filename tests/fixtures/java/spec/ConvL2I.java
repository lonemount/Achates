// achates-fixture
// source: jvm-spec
// feature: ConvL2I
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// l2i: truncation to the low 32 bits, which can change the sign. `roundTrip` goes int to long to int.
public final class ConvL2I {
    static int narrow(long x) { return (int) x; }
    static int narrowSum(long a, long b) { return (int) (a + b); }
    static int sumNarrow(long a, long b) { return (int) a + (int) b; }
    static int highWord(long x) { return (int) (x >>> 32); }
    static int highWordSigned(long x) { return (int) (x >> 32); }
    static int roundTrip(int x) { return (int) (long) x; }
    static int narrowConst(long x) { return (int) (x | 0x1_0000_0000L); }
    static int narrowMul(long a, int b) { return (int) (a * b); }
}
