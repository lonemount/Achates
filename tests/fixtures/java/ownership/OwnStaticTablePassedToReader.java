// achates-fixture
// source: ownership-rule
// feature: OwnStaticTablePassedToReader
// compilers: javac, ecj
// milestone: M5
// covers: rule:statics
// method: passClean([I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passSame([I)I
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnStaticTablePassedToReaderDriver#run
// method: passOther([I)I
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnStaticTablePassedToReaderDriver#run

package ownership;

// A constant table may be passed to a callee only when the callee's whole call closure reads no reference-valued static field
// (docs/ownership.md section 6, `statics`); otherwise the call is `ALIAS_ARGS`, "even if the reflected fields were disjoint", and
// "`helper(T)` with `helper` reading T through `getstatic` is refused, even for a read-only helper". Each callee here writes its
// parameter `w` and returns the value, so that the sharing can be shown: a witness passes the table itself as `w`, and check (5)
// sees one array under two arguments whose cell differs at return.
//   passSame   `mixT` reads T through `getstatic` and receives T.
//   passOther  `mixM` reads the other table M through `getstatic`, and receives T: still refused, whatever the field.
//   passClean  `mix` reads no static at all: accepted. The call has the same shape as the refused ones.
public final class OwnStaticTablePassedToReader {
    static final int[] T = {2, 3, 5, 7};
    static final int[][] M = {{1, 2}, {3, 4}};

    static int mix(int[] a, int[] w) {
        w[0] = a[0] + 1;
        return w[0];
    }

    static int mixT(int[] a, int[] w) {
        w[0] = a[0] + T[1];
        return w[0];
    }

    static int mixM(int[] a, int[] w) {
        w[0] = a[0] + M[1][0];
        return w[0];
    }

    static int passClean(int[] w) { return mix(T, w); }

    static int passSame(int[] w) { return mixT(T, w); }

    static int passOther(int[] w) { return mixM(T, w); }
}

final class OwnStaticTablePassedToReaderDriver {
    static void run() {
        OwnStaticTablePassedToReader.passSame(OwnStaticTablePassedToReader.T);
        OwnStaticTablePassedToReader.passOther(OwnStaticTablePassedToReader.T);
    }
}
