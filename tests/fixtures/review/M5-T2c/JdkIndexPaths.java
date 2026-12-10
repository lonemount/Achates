// achates-fixture
// source: promoted:review-M5-T2c
// feature: JdkIndexPaths
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: fillDivRow([[IIII)V
// method: selfDivRow([[IIII)V
// method: fillAlenRow([[I[II)V
// method: fillNestedRow([[[II)V
// method: copyAcrossLevels([[[II)V
// method: copyToSameDeep([[[JI)V
// method: copyOfRowIntoRow([[II)V
package review;

import java.util.Arrays;

// Reviewer fixture (M5-T2c, round 1): the path a JDK model's write-back goes to (docs/naming.md, "Calls and imports"; docs/ownership.md 4
// and 5.2) when its index holds a division (fillDivRow, selfDivRow: guarded at the idiv, read again for the write-back; selfDivRow's two
// reads are one path, the equal-path copy) or the length of a parameter (fillAlenRow), and when it is two steps deep (fillNestedRow;
// copyAcrossLevels: two rows that differ in a constant step are two slots; copyToSameDeep: one deep row as source and destination).
// copyOfRowIntoRow: a fresh copy of one row moved into another row of the same array.
public class JdkIndexPaths {
    public static void fillDivRow(int[][] m, int i, int k, int v) { Arrays.fill(m[i / k], v); }
    public static void selfDivRow(int[][] m, int i, int k, int n) { System.arraycopy(m[i / k], 0, m[i / k], 1, n); }
    public static void fillAlenRow(int[][] m, int[] a, int v) { Arrays.fill(m[a.length & 1], v); }
    public static void fillNestedRow(int[][][] c, int v) { Arrays.fill(c[0][1], v); }
    public static void copyAcrossLevels(int[][][] c, int n) { System.arraycopy(c[0][0], 0, c[0][1], 0, n); }
    public static void copyToSameDeep(long[][][] c, int n) { System.arraycopy(c[1][0], 0, c[1][0], 2, n); }
    public static void copyOfRowIntoRow(int[][] m, int n) { m[1] = Arrays.copyOf(m[0], m[0].length + (n & 3)); }
}
