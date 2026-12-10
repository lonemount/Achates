// achates-fixture
// source: ownership-rule
// feature: OwnConstantArrayWritten
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnConstantArrayWrittenDriver#run
// covers: rule:statics
// method: write(II)V
// method: viaLocal(II)V
// method: writeCell(III)V
// method: replaceRow(I)V

package ownership;

// A `static final` array is a constant only while nothing writes it. Each method stores through a path rooted at the table:
// an element (`write`), an element through a local alias (`viaLocal`), a cell of a row (`writeCell`), and a whole row replaced
// (`replaceRow`). Each is `STATIC_ARRAY_WRITE` and nothing else (docs/ir-spec.md L38; docs/ownership.md section 6, `statics`).
// The table is extracted, so unlike the M4 fixtures `OwnStaticArrayWrite` the read is not `UNSUPPORTED_INSN:getstatic`. The witness
// writes values the table does not hold, so a snapshot of the statics changes in every activation.
public final class OwnConstantArrayWritten {
    static final int[] TABLE = {1, 2, 3, 4};
    static final int[][] GRID = {{1, 2, 3}, {4, 5, 6}};

    static void write(int i, int x) { TABLE[i] = x; }

    static void viaLocal(int i, int x) {
        int[] t = TABLE;
        t[i] = x;
    }

    static void writeCell(int i, int j, int x) { GRID[i][j] = x; }

    static void replaceRow(int i) { GRID[i] = new int[3]; }
}

final class OwnConstantArrayWrittenDriver {
    static void run() {
        OwnConstantArrayWritten.write(1, 50);
        OwnConstantArrayWritten.viaLocal(2, 77);
        OwnConstantArrayWritten.writeCell(1, 2, 99);
        OwnConstantArrayWritten.replaceRow(0);
    }
}
