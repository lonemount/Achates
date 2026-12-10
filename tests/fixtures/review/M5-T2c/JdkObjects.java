// achates-fixture
// source: promoted:review-M5-T2c
// feature: JdkObjects
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: freshSelf(I)[I
// method: loopShift([II)V
// bound: n in -2..12
// method: recShift([II)V
// bound: n in -2..10
// method: replaceRow([[I[II)V
// bound: n in -3..40
// method: copyChain([I)[I
// method: inSwitch([II)I
// method: JHolder#shiftW(I)V
// method: JHolder#fillThenRead(I)I
// method: JHolder#copyVToNew(I)V
// bound: n in -3..40
// method: JHolder#crossFields(I)V
package review;

import java.util.Arrays;

// Reviewer fixture (M5-T2c, round 1): where the emitter writes back what a JDK model hands back (docs/naming.md, "Calls and imports":
// the updated array alone, written back once at the destination path) and where copyOf's fresh result goes (docs/ownership.md 5.2).
// freshSelf: one fresh root as source and destination; loopShift and recShift: the writer in a loop's function and in a recursion, the
// array carried through them; replaceRow: a fresh copy moved into a row; copyChain: copies of copies, then a fill of the first;
// inSwitch: the models in the arms of a switch. JHolder: a receiver whose array field is the source and destination (shiftW, a
// write-back through a field step), read again through an earlier local after a fill (fillThenRead), replaced by a fresh copy
// (copyVToNew, a move into a field), and copied into another field (crossFields: two field paths of one object, disjoint slots).
public class JdkObjects {
    public static int[] freshSelf(int n) { int[] f = new int[4]; f[0] = n; f[3] = -n; System.arraycopy(f, 0, f, 1, 3); return f; }
    public static void loopShift(int[] a, int n) { for (int i = 0; i < n; i++) System.arraycopy(a, 0, a, 1, a.length - 1); }
    public static void recShift(int[] a, int n) { if (n <= 0) return; System.arraycopy(a, 1, a, 0, a.length - 1); recShift(a, n - 1); }
    public static void replaceRow(int[][] m, int[] a, int n) { m[0] = Arrays.copyOf(a, n); }
    public static int[] copyChain(int[] a) { int[] c = Arrays.copyOf(a, a.length); int[] d = Arrays.copyOf(c, c.length + 2); Arrays.fill(c, 3); return d; }
    public static int inSwitch(int[] a, int k) {
        switch (k & 3) {
            case 0: Arrays.fill(a, k); break;
            case 1: System.arraycopy(a, 0, a, 1, a.length > 0 ? a.length - 1 : 0); break;
            case 2: return Arrays.copyOf(a, 3)[2];
            default: return Math.max(k, Integer.bitCount(k));
        }
        return a.length > 0 ? a[0] : -1;
    }
}

final class JHolder {
    int[] w;
    int[] u;
    long[] v;

    JHolder() { }

    void shiftW(int n) { System.arraycopy(w, 0, w, 1, n); }
    int fillThenRead(int x) { int[] r = w; Arrays.fill(w, x); return r.length > 0 ? r[0] + w.length : -1; }
    void copyVToNew(int n) { v = Arrays.copyOf(v, n); }
    void crossFields(int n) { System.arraycopy(w, 0, u, 0, n); }
}
