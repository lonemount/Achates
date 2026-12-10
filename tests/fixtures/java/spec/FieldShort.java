// achates-fixture
// source: jvm-spec
// feature: FieldShort
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: getInt
// method: setInt
// method: setShort
// method: inc
// method: addTo
// method: negate
// method: copy
// method: isNegative
// method: unsigned
// method: sum
// method: ShortBox#plus(I)I
// method: ShortBox#store(I)V

package spec;

// `putfield` and `getfield` of a `short` field (descriptor `S`): sign-extended on a read, the low 16 bits on a write, as
// `FieldByte` has them for 8 bits.
public final class FieldShort {
    static short get(ShortBox b) { return b.v; }
    static int getInt(ShortBox b) { return b.v; }
    static void setInt(ShortBox b, int x) { b.v = (short) x; }
    static void setShort(ShortBox b, short x) { b.v = x; }
    static void inc(ShortBox b) { b.v++; }
    static void addTo(ShortBox b, int d) { b.v += d; }
    static void negate(ShortBox b) { b.v = (short) -b.v; }
    static void copy(ShortBox dst, ShortBox src) { dst.v = src.v; }
    static boolean isNegative(ShortBox b) { return b.v < 0; }
    static int unsigned(ShortBox b) { return b.v & 0xFFFF; }
    static int sum(ShortBox a, ShortBox b) { return a.v + b.v; }
}

final class ShortBox {
    short v;
    int plus(int d) { return this.v + d; }
    void store(int x) { this.v = (short) x; }
}
