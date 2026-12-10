// achates-fixture
// source: jvm-spec
// feature: StaticClinitOrder
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec;

// Two static finals, one computed from the other in `<clinit>`, in straight-line code. `BASE` is a blank final assigned in the
// static block, so it is not a constant variable and the reads of it are `getstatic`, in `<clinit>` as in the methods. The grammar
// of docs/ir-spec.md L38.3 allows `getstatic` and `putstatic` of a static final field that the class declares itself, so the
// initializer is in the form, and extraction reads BASE = 10 and TABLE = {10, 11, 20}. The order is the order of the statements:
// TABLE reads BASE after BASE is written.
public final class StaticClinitOrder {
    static final int BASE;
    static final int[] TABLE;

    static {
        BASE = 10;
        TABLE = new int[3];
        TABLE[0] = BASE;
        TABLE[1] = BASE + 1;
        TABLE[2] = BASE * 2;
    }

    static int base() {
        return BASE;
    }

    static int at(int i) {
        return TABLE[i];
    }

    static int sumPlusBase() {
        return TABLE[0] + TABLE[1] + TABLE[2] + BASE;
    }
}
