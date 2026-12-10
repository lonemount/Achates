// achates-fixture
// source: ownership-rule
// feature: OwnJdkStaticFill
// compilers: javac, ecj
// milestone: M6
// covers: rule:statics, rule:callee-models
// method: fillTable(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: fillRow(II)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: copyInto(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: shiftTable(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: shiftRow(II)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: clearViaWrapper(I)V
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnJdkStaticFillDriver#run
// method: fillAny([II)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: readInto([II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership;

import java.util.Arrays;

// A JDK model that writes through an extracted static array, or through a row of one, is `STATIC_ARRAY_WRITE` (docs/ownership.md
// 5.2, "Writes into statics": "Every shape in W is a write for `statics`"; the passage names an empty fill, zero length and equal
// copy positions, and a lifted wrapper's W). The `getstatic`s that read the tables pass L38 (static final arrays of the class itself,
// straight-line `<clinit>`), so the only code is the write.
//   fillTable   `Arrays.fill(TABLE, v)`: the whole array is frozen.
//   fillRow     `Arrays.fill(GRID[r], v)`: a row of a frozen two-dimensional table.
//   copyInto    `System.arraycopy(SRC, 0, TABLE, 0, n)`: the destination is the frozen array (the source alone would be a read).
//   shiftTable  `System.arraycopy(TABLE, 0, TABLE, 1, n)`: source and destination are one path, which is allowed for the JDK row
//               (the equal-path exception) but is still a write to the static. The witness calls it with n = 0 and n = 2: the
//               length is a parameter because evidence `static-write` needs a call that changes the table, which a constant
//               length of zero cannot do (the zero-length case is the first call and has the verdict too).
//   shiftRow    the same on `GRID[r]`, one path twice.
//   clearViaWrapper  `fillAny(TABLE, v)`: `fillAny` is a lifted method with the summary W = {a[*]}; a call that hands it the frozen
//               array writes the static transitively. `fillAny` itself is accepted (its parameter is borrowed and written in place).
//   readInto    `System.arraycopy(TABLE, 0, dst, 0, n)`: the frozen array as the source only is a read, accepted.
// The witness changes the table by each judged method in turn (fixture-format 6.2, `static-write`: the snapshot of the statics
// after an activation differs from the one before it).
public final class OwnJdkStaticFill {
    static final int[] TABLE = {1, 2, 3, 4};
    static final int[] SRC = {5, 6, 7, 8};
    static final int[][] GRID = {{1, 2}, {3, 4}};

    static void fillTable(int v) { Arrays.fill(TABLE, v); }

    static void fillRow(int r, int v) { Arrays.fill(GRID[r], v); }

    static void copyInto(int n) { System.arraycopy(SRC, 0, TABLE, 0, n); }

    static void shiftTable(int n) { System.arraycopy(TABLE, 0, TABLE, 1, n); }

    static void shiftRow(int r, int n) { System.arraycopy(GRID[r], 0, GRID[r], 1, n); }

    static void fillAny(int[] a, int v) { Arrays.fill(a, v); }

    static void clearViaWrapper(int v) { fillAny(TABLE, v); }

    static void readInto(int[] dst, int n) { System.arraycopy(TABLE, 0, dst, 0, n); }
}

final class OwnJdkStaticFillDriver {
    static void run() {
        OwnJdkStaticFill.fillTable(9);       // TABLE 1 2 3 4 -> 9 9 9 9
        OwnJdkStaticFill.copyInto(2);        // 5 6 9 9
        OwnJdkStaticFill.shiftTable(0);      // zero length, equal paths: nothing changes
        OwnJdkStaticFill.shiftTable(2);      // 5 5 6 9
        OwnJdkStaticFill.fillRow(1, 4);      // GRID[1] 3 4 -> 4 4
        OwnJdkStaticFill.shiftRow(0, 1);     // GRID[0] 1 2 -> 1 1
        OwnJdkStaticFill.clearViaWrapper(3); // TABLE -> 3 3 3 3
    }
}
