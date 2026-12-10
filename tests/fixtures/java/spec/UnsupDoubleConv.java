// achates-fixture
// source: jvm-spec
// feature: UnsupDoubleConv
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// Conversions to and from `double` and `float`: `i2d` and `d2i`, `l2f` and `f2i`, `l2d` and `d2l`, `i2f` and `f2l` (JVMS 6.5).
// The signatures use `int` and `long` only, so every reason is the FLOAT of an instruction (`FLOAT:i2d`, `FLOAT:d2i`, ...).
public final class UnsupDoubleConv {
    static int intViaDouble(int x) { return (int) (double) x; }
    static int longViaFloat(long x) { return (int) (float) x; }
    static long longViaDouble(long x) { return (long) (double) x; }
    static long intViaFloatToLong(int x) { return (long) (float) x; }
}
