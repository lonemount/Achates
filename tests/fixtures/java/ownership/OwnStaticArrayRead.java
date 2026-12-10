// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayRead
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: at(I)I
// method: sumTo(I)I
// method: size()I

package ownership;

// `TABLE[i]` is read and never written: the table is an extracted constant, the read is `Ref(S(F))` and an element read
// (docs/ownership.md section 6, `statics`). `at` reads one cell, `sumTo` reads a cell per iteration, and `size` reads the length.
// An index outside the table throws on both sides; `sumTo` needs no `bound` because its loop throws at index 5.
public final class OwnStaticArrayRead {
    static final int[] TABLE = {2, 3, 5, 7, 11};

    static int at(int i) { return TABLE[i]; }

    static int sumTo(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += TABLE[i];
        }
        return s;
    }

    static int size() { return TABLE.length; }
}
