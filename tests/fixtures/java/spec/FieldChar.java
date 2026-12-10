// achates-fixture
// source: jvm-spec
// feature: FieldChar
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: getInt
// method: setInt
// method: setChar
// method: inc
// method: dec
// method: addTo
// method: copy
// method: isUpper
// method: sum
// method: CharBox#plus(I)I
// method: CharBox#store(I)V

package spec;

// `putfield` and `getfield` of a `char` field (descriptor `C`): zero-extended on a read (65535 stays 65535, never
// negative), the low 16 bits on a write. `inc` runs the field from 65535 to 0 and `dec` the other way.
public final class FieldChar {
    static char get(CharBox b) { return b.v; }
    static int getInt(CharBox b) { return b.v; }
    static void setInt(CharBox b, int x) { b.v = (char) x; }
    static void setChar(CharBox b, char x) { b.v = x; }
    static void inc(CharBox b) { b.v++; }
    static void dec(CharBox b) { b.v--; }
    static void addTo(CharBox b, int d) { b.v += d; }
    static void copy(CharBox dst, CharBox src) { dst.v = src.v; }
    static boolean isUpper(CharBox b) { return b.v >= 'A' && b.v <= 'Z'; }
    static int sum(CharBox a, CharBox b) { return a.v + b.v; }
}

final class CharBox {
    char v;
    int plus(int d) { return this.v + d; }
    void store(int x) { this.v = (char) x; }
}
