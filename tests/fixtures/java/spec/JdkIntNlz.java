// achates-fixture
// source: jvm-spec
// feature: JdkIntNlz
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `Integer.numberOfLeadingZeros(I)I` (docs/ir-spec.md 7.2 E1; docs/naming.md `Jdk.Integer.numberOfLeadingZeros`). It counts the
// zero bits above the highest set bit of the 32-bit pattern: 32 for 0, 0 for every negative value (`MIN` and -1 included), 31 for 1.
// `bitLength` and `log2Floor` are the usual uses (`log2Floor(0)` is -1 because of the 32). `nlzSingleBits` sweeps the 32 single-bit
// inputs `1 << i`, whose count is `31 - i`, and weights each so that a wrong answer at any bit changes the sum.
public final class JdkIntNlz {
    static int nlz(int x) { return Integer.numberOfLeadingZeros(x); }
    static int nlzZero() { return Integer.numberOfLeadingZeros(0); }
    static int nlzMin() { return Integer.numberOfLeadingZeros(Integer.MIN_VALUE); }
    static int nlzMax() { return Integer.numberOfLeadingZeros(Integer.MAX_VALUE); }
    static int nlzMinusOne() { return Integer.numberOfLeadingZeros(-1); }
    static int bitLength(int x) { return 32 - Integer.numberOfLeadingZeros(x); }
    static int log2Floor(int x) { return 31 - Integer.numberOfLeadingZeros(x); }
    static int nlzSingleBits() {
        int s = 0;
        for (int i = 0; i < 32; i++) { s += (i + 1) * Integer.numberOfLeadingZeros(1 << i); }
        return s;
    }
    static int nlzSum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += Integer.numberOfLeadingZeros(a[i]); }
        return s;
    }
}
