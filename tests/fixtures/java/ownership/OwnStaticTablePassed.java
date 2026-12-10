// achates-fixture
// source: ownership-rule
// feature: OwnStaticTablePassed
// compilers: javac, ecj
// milestone: M5
// covers: rule:statics
// method: passRead()I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passRow(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passScaled()I
// verdict: ACCEPT
// evidence: diff+monitor
// method: passWrite()V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticTablePassedDriver#run
// method: passRowWrite(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticTablePassedDriver#run

package ownership;

// A table or a row of one is passed to a callee (docs/ownership.md section 6, `statics`). A callee that only reads it is fine when
// its whole call closure reads no reference-valued static: `sumOf` (`passRead`, `passRow`), and `scaled`, which also reads the
// scalar constant `K` (`passScaled`; "a closure can still read scalar constants"). A callee that writes its argument makes the call
// `STATIC_ARRAY_WRITE` at the call (`passWrite` with the table, `passRowWrite` with a row), though `fill` itself is an ordinary
// method that writes its own parameter. `K` is assigned in the static block from the table's length, so it is read by `getstatic`.
public final class OwnStaticTablePassed {
    static final int[] T = {2, 3, 5, 7};
    static final int[][] M = {{1, 2}, {3, 4}};
    static final int K;

    static {
        K = T.length - 1;
    }

    static int sumOf(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }

    static int scaled(int[] a) { return sumOf(a) * K; }

    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) {
            a[i] = v;
        }
    }

    static int passRead() { return sumOf(T); }

    static int passRow(int i) { return sumOf(M[i]); }

    static int passScaled() { return scaled(T); }

    static void passWrite() { fill(T, 9); }

    static void passRowWrite(int i) { fill(M[i], 9); }
}

final class OwnStaticTablePassedDriver {
    static void run() {
        OwnStaticTablePassed.passWrite();
        OwnStaticTablePassed.passRowWrite(1);
    }
}
