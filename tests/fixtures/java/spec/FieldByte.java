// achates-fixture
// source: jvm-spec
// feature: FieldByte
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: getInt
// method: setInt
// method: setByte
// method: inc
// method: addTo
// method: negate
// method: copy
// method: isNegative
// method: unsigned
// method: sum
// method: ByteBox#plus(I)I
// method: ByteBox#store(I)V

package spec;

// `putfield` and `getfield` of a `byte` field (descriptor `B`). A read gives the byte sign-extended; the write takes the
// low 8 bits of an int (docs/ir-spec.md section 1, "Objects"). javac writes `i2b` before `putfield` for `(byte) x` and for
// `b.v += d` and `b.v++`, so the truncation is visible in the values and in the instruction. `setByte` takes a `byte`
// parameter, already in range.
public final class FieldByte {
    static byte get(ByteBox b) { return b.v; }
    static int getInt(ByteBox b) { return b.v; }
    static void setInt(ByteBox b, int x) { b.v = (byte) x; }
    static void setByte(ByteBox b, byte x) { b.v = x; }
    static void inc(ByteBox b) { b.v++; }
    static void addTo(ByteBox b, int d) { b.v += d; }
    static void negate(ByteBox b) { b.v = (byte) -b.v; }
    static void copy(ByteBox dst, ByteBox src) { dst.v = src.v; }
    static boolean isNegative(ByteBox b) { return b.v < 0; }
    static int unsigned(ByteBox b) { return b.v & 0xFF; }
    static int sum(ByteBox a, ByteBox b) { return a.v + b.v; }
}

final class ByteBox {
    byte v;
    int plus(int d) { return this.v + d; }
    void store(int x) { this.v = (byte) x; }
}
