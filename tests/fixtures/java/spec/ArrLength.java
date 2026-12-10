// achates-fixture
// source: jvm-spec
// feature: ArrLength
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// arraylength on an array of each element type, on a row of an int[][] (`lenInner`: aaload then arraylength) and on the
// outer array. The length is the length of the array object and nothing else: it does not change when elements are written.
public final class ArrLength {
    static int lenI(int[] a) { return a.length; }
    static int lenJ(long[] a) { return a.length; }
    static int lenB(byte[] a) { return a.length; }
    static int lenS(short[] a) { return a.length; }
    static int lenC(char[] a) { return a.length; }
    static int lenZ(boolean[] a) { return a.length; }
    static int lenRows(int[][] m) { return m.length; }
    static int lenInner(int[][] m, int i) { return m[i].length; }
    static int lastIndex(int[] a) { return a.length - 1; }
    static boolean isEmpty(int[] a) { return a.length == 0; }
    static int lenAfterWrite(int[] a) { a[0] = a.length; return a.length; }
    static int lenSum(int[] a, long[] b, byte[] c) { return a.length + b.length + c.length; }
}
