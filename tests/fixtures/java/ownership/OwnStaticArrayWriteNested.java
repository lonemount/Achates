// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayWriteNested
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticArrayWriteNestedDriver#run
// covers: rule:statics
// method: write

package ownership;

// `TABLE2[i][j] = x`: the row is an `aaload` of the static's array, so it derives from the static, and the `iastore` into it is
// `STATIC_ARRAY_WRITE` (docs/ir-spec.md L38: "the value of an `aaload` derives when the array does").
public final class OwnStaticArrayWriteNested {
    static final int[][] TABLE2 = new int[2][3];

    static void write(int i, int j, int x) { TABLE2[i][j] = x; }
}

final class OwnStaticArrayWriteNestedDriver {
    static void run() {
        OwnStaticArrayWriteNested.write(1, 2, 5);
    }
}
