// achates-fixture
// source: ownership-rule
// feature: OwnJdkCopyOfFresh
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, rule:callee-models
// method: snapshot(I)[I
// bound: n in -3..40
// method: snapshotRow(II)[I
// bound: n in -3..40
// method: dropped(I)I
// bound: n in -3..40
// method: independent(I)I
// method: sameLength(I)I
// method: emptyCopy()[I
// method: twoCopies(I)I

package ownership;

import java.util.Arrays;

// `Arrays.copyOf` of an extracted static array: the result is a fresh array at every length, so it shares nothing with the frozen
// table (docs/ownership.md 5.2, "Fresh copyOf results": "no path rooted at a static"; the equal length and zero length included).
// Reading the table as the source is the constants task's read, so every method is accepted and returns a value or a fresh array.
//   snapshot     the copy at length n (negative: NegativeArraySizeException; shorter: truncated; longer: zero-filled).
//   snapshotRow  the copy of a row of the two-dimensional table, a one-dimensional primitive array.
//   dropped      the result is not used, which is still an allocation site; the method returns n.
//   independent  writes the copy and reads the table: the answer differs from the model's if the copy were the table itself.
//   sameLength   the same at the table's own length; `emptyCopy` returns the copy at length 0.
//   twoCopies    two copies are two arrays: writing one leaves the other.
// The requested length is bounded in the header, as in JdkArraysCopyOf: the harness would otherwise ask for an array of MAX_VALUE
// cells, an `OutOfMemoryError` that `no_oom` leaves outside the promise.
public final class OwnJdkCopyOfFresh {
    static final int[] TABLE = {2, 3, 5, 7};
    static final int[][] GRID = {{1, 2, 3}, {4, 5, 6}};

    static int[] snapshot(int n) { return Arrays.copyOf(TABLE, n); }

    static int[] snapshotRow(int r, int n) { return Arrays.copyOf(GRID[r], n); }

    static int dropped(int n) {
        Arrays.copyOf(TABLE, n);
        return n;
    }

    static int independent(int v) {
        int[] c = Arrays.copyOf(TABLE, 4);
        c[0] = v;
        return c[0] * 16 + TABLE[0];
    }

    static int sameLength(int v) {
        int[] c = Arrays.copyOf(TABLE, TABLE.length);
        c[1] = v;
        return c[1] * 16 + TABLE[1];
    }

    static int[] emptyCopy() { return Arrays.copyOf(TABLE, 0); }

    static int twoCopies(int v) {
        int[] a = Arrays.copyOf(TABLE, 4);
        int[] b = Arrays.copyOf(TABLE, 4);
        a[2] = v;
        return a[2] * 16 + b[2];
    }
}
