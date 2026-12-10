// achates-fixture
// source: ownership-rule
// feature: OwnStaticNonFinalRead
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// covers: rule:statics
// method: read()I
// method: readPlus(I)I
// method: readLong()J
// method: tableAt(I)I

package ownership;

// A reader of a static field that is not `final` and that no method writes. L38.2: a linked field that is not static or final is
// `MUTABLE_STATIC`, whether or not anything assigns it after `<clinit>`; the lifter has no writer to find, and the read alone is the
// reason. Nothing is written, so there is no witness and no `static-write`: the evidence is `static-read` (fixture-format 6.2, SR1 (a):
// the judged method holds a `getstatic` of a field of the class itself that lacks `ACC_FINAL`; and SR2: the method holds no `putstatic`).
// The fields have initializers, which `<clinit>` runs once and are not an assignment by any method of the class. The array is not
// final either, so reading it is `MUTABLE_STATIC` too and not one of the frozen tables of `StaticTableRead`.
public final class OwnStaticNonFinalRead {
    static int base = 7;
    static long wide = 1099511627776L;
    static int[] table = {3, 1, 4};

    static int read() { return base; }

    static int readPlus(int x) { return base + x; }

    static long readLong() { return wide; }

    static int tableAt(int i) { return table[i]; }
}
