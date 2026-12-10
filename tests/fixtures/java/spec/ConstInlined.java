// achates-fixture
// source: jvm-spec
// feature: ConstInlined
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// static final int, long and boolean compile-time constants. The compiler inlines each at the use site (there is a
// ConstantValue attribute and no getstatic, no <clinit>), so the methods below have no static-field access.
public final class ConstInlined {
    static final int K = 40000;
    static final int NEG = -7;
    static final int DERIVED = K * 2 + NEG;
    static final long BIG = 1L << 40;
    static final long DERIVED_L = BIG + K;
    static final boolean YES = true;
    static final boolean NO = false;
    static final boolean BOTH = YES & NO;

    static int k() { return K; }
    static int neg() { return NEG; }
    static int derived() { return DERIVED; }
    static long big() { return BIG; }
    static long derivedL() { return DERIVED_L; }
    static boolean yes() { return YES; }
    static boolean no() { return NO; }
    static boolean both() { return BOTH; }
    static int addK(int x) { return x + K; }
    static long addBig(long x) { return x + BIG; }
    static long widenK(int x) { return x + (long) K; }
    static boolean andYes(boolean b) { return b & YES; }
    static boolean orNo(boolean b) { return b | NO; }
}
