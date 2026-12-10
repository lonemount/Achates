// achates-fixture
// source: jvm-spec
// feature: IfNull
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// ifnull and ifnonnull on an array parameter: a comparison with null is a test of the reference and compares no identity (no
// if_acmp). The parameters are assumed non-null (`nonnull`), so the null arm never runs in the differential run; the model
// still keeps the test. No local is assigned a new array in a null arm: that would join two paths (docs/ownership.md,
// section 12).
public final class IfNull {
    static int isNull(int[] a) { return a == null ? 1 : 0; }
    static int notNull(int[] a) { return a != null ? 1 : 0; }
    static int lengthOrZero(int[] a) { if (a == null) { return 0; } return a.length; }
    static int firstOrMinusOne(int[] a) { if (a != null && a.length > 0) { return a[0]; } return -1; }
    static int twoNull(int[] a, int[] b) { if (a == null || b == null) { return -1; } return a.length + b.length; }
    static int rowsOrMinusOne(int[][] m) { return m == null ? -1 : m.length; }
    static int longNull(long[] a) { return a == null ? 0 : (int) a[0]; }
    static int byteNull(byte[] a) { if (a == null) { return 0; } return a.length; }
}
