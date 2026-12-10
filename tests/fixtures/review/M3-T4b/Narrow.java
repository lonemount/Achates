// achates-fixture
// source: promoted:review-M3-T4b
// feature: Narrow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, pitfall:boolean-array
// method: byteOps([BII)I
// method: shortOps([SII)I
// method: charOps([CI)I
// method: boolOps([ZI)Z
// method: mixed(SCB)S
// method: charRet(CI)C
// method: byteRet(BI)B
// method: longArr([JIJ)J
// method: longGrid(II)[[J
// bound: n in -2..4, m in -2..4
// method: cube(III)I
// bound: n in -1..3, m in -1..3, k in -1..3
// method: byteGrid(I)[[B
// bound: n in -2..4
// method: sumBytes([B)I
// method: countTrue([Z)I
// method: charGrid([[CII)I
// method: shortVoid([SS)V

package review;

// Reviewer fixture (M3-T4b, docs/naming.md "Types", "Statements" and "The entry and the registry"): the typed loads and stores
// (baload, bastore, saload, sastore, caload, castore, zaload, zastore, laload, lastore) chosen by the array's type, the narrowing of a
// compound assignment (i2b, i2s, i2c) and of a return (toByte, toShort, toChar, toBool), parameters of type S, C and B that cross the
// boundary with ofShort, ofChar, ofByte and need the `respondOn` entry (a `short` and a `char` are one Lean type), results and written
// parameters of narrow, long and two-dimensional array types in that entry, multianewarray of two and three dimensions with the counts
// checked in order, and a void method that writes a `short[]`.
public class Narrow {
    static int byteOps(byte[] b, int i, int v) { b[i] = (byte) v; b[i] += 1; b[i]++; return b[i]; }
    static int shortOps(short[] s, int i, int v) { s[i] = (short) (v * 3); s[i]--; return s[i] + s.length; }
    static int charOps(char[] c, int i) { c[i] = (char) (c[i] + 1); c[i]++; return c[i]; }
    static boolean boolOps(boolean[] z, int i) { z[i] = !z[i]; z[0] = z[i] & (i > 2); return z[i]; }
    static short mixed(short s, char c, byte b) { return (short) (s + c + b); }
    static char charRet(char c, int i) { return (char) (c + i); }
    static byte byteRet(byte b, int i) { return (byte) (b * i); }
    static long longArr(long[] l, int i, long v) { l[i] = v + l[i]; return l[i] * 2; }
    static long[][] longGrid(int n, int m) { long[][] g = new long[n][m]; g[0][0] = 1L; g[n - 1][m - 1] = -1L; return g; }
    static int cube(int n, int m, int k) { int[][][] c = new int[n][m][k]; c[0][0][0] = 1; c[n - 1][m - 1][k - 1] += 2; return c[0][0][0] * 100 + c[n - 1][m - 1][k - 1] * 10 + c[0].length + c[0][0].length; }
    static byte[][] byteGrid(int n) { byte[][] g = new byte[n][2]; g[0][1] = (byte) 200; g[0][0] = (byte) (g[0][1] + 1); return g; }
    static int sumBytes(byte[] b) { int s = 0; for (int i = 0; i < b.length; i++) { s += b[i]; } return s; }
    static int countTrue(boolean[] z) { int c = 0; for (int i = 0; i < z.length; i++) { if (z[i]) { c++; } } return c; }
    static int charGrid(char[][] g, int i, int j) { g[i][j] = (char) (g[i][j] - 1); return g[i][j] * 2 + g[i].length; }
    static void shortVoid(short[] s, short v) { s[0] = v; s[1] = (short) (v + 1); }
}
