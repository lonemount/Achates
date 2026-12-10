// achates-fixture
// source: jvm-spec
// feature: FieldLong
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: setGet
// method: fromInt
// method: inc
// method: addTo
// method: scale
// method: high
// method: shiftIn
// method: copy
// method: LongBox#twice()J
// method: LongBox#reset()V

package spec;

// `putfield` and `getfield` of a `long` field: a value of two words (the instructions take and give a category 2
// entry). `fromInt` widens an int into the field (`i2l`, sign extension), `high` takes the upper half back (`l2i`), `scale`
// multiplies by an int, `shiftIn` runs shifts and a bit-or on the field in place.
public final class FieldLong {
    static long get(LongBox b) { return b.v; }
    static void set(LongBox b, long v) { b.v = v; }
    static long setGet(LongBox b, long v) { b.v = v; return b.v; }
    static void fromInt(LongBox b, int x) { b.v = x; }
    static void inc(LongBox b) { b.v++; }
    static void addTo(LongBox b, long d) { b.v += d; }
    static void scale(LongBox b, int k) { b.v *= k; }
    static int high(LongBox b) { return (int) (b.v >>> 32); }
    static void shiftIn(LongBox b, int s, long x) { b.v = (b.v << s) | x; b.v ^= b.v >> 7; }
    static void copy(LongBox dst, LongBox src) { dst.v = src.v; }
}

final class LongBox {
    long v;
    long twice() { return this.v * 2; }
    void reset() { this.v = 0L; }
}
