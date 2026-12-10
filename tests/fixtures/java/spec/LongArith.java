// achates-fixture
// source: jvm-spec
// feature: LongArith
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// ladd, lsub, lmul, lneg on long, one method each.
public final class LongArith {
    static long add(long a, long b) { return a + b; }
    static long sub(long a, long b) { return a - b; }
    static long mul(long a, long b) { return a * b; }
    static long neg(long a) { return -a; }
}
