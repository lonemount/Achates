// achates-fixture
// source: ownership-rule
// feature: OwnMutableStaticClinitOk
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: scale(I)I
// method: widen(J)J
// method: narrow(I)I

package ownership;

// A `static final` field that is not a constant variable is written by `putstatic` in `<clinit>`, and a method reads it. That write
// belongs to the initializer, which L38.3 reads for the extraction (docs/ir-spec.md L38); the readers are accepted and list
// `extracted_constants` (docs/ownership.md section 6, `statics`). `N`, `BIG` and `B` are assigned in the static block, so javac
// cannot inline them: each read is a `getstatic`. `B` is a `byte`: the read has the access width of section 3.1 (value -56).
public final class OwnMutableStaticClinitOk {
    static final int N;
    static final long BIG;
    static final byte B;

    static {
        N = 12;
        BIG = 1L << 40;
        B = (byte) 200;
    }

    static int scale(int x) { return x * N; }

    static long widen(long x) { return x + BIG; }

    static int narrow(int x) { return x + B; }
}
