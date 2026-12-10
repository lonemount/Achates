import achates.jvmrun.HeapMonitor;
import java.util.Set;

/**
 * The form's token at a JDK call, run by hand: `HeapMonitor.callEntry` with the call's reference arguments (the same call as at a
 * fixture call, decision "C1-S5, second pass", item 2), the JDK call, then `after()`. No owned class: the arrays alone are tracked.
 * Prints each case's findings. Run: java -cp <install lib>/*:<dir> Token5
 */
public final class Token5 {
    public static void main(String[] args) {
        int[] x = { 1, 2, 3, 4 };
        var t = HeapMonitor.callEntry(new Object[] { x, x }, Set.of());
        System.arraycopy(x, 0, x, 1, 2);   // the equal-path row, allowed by 5.2: src and dst are one path
        System.out.println("equal-path shift arraycopy(a,0,a,1,2): " + t.after());

        int[] y = { 1, 2, 3, 4 };
        t = HeapMonitor.callEntry(new Object[] { y, y }, Set.of());
        System.arraycopy(y, 2, y, 2, 2);   // the equal-path row at equal positions: nothing changes
        System.out.println("equal-path same positions arraycopy(a,2,a,2,2): " + t.after());

        int[][] m = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 } };
        t = HeapMonitor.callEntry(new Object[] { m[0], m[1] }, Set.of());
        System.arraycopy(m[0], 0, m[1], 1, 2);   // two rows, distinct objects: no overlap
        System.out.println("distinct rows arraycopy(m[0],0,m[1],1,2): " + t.after());

        int[][] k = { { 1, 2, 3, 4 }, null };
        k[1] = k[0];
        t = HeapMonitor.callEntry(new Object[] { k[0], k[1] }, Set.of());
        System.arraycopy(k[0], 0, k[1], 1, 2);   // two paths, one object (i == j at runtime): the rejected shape
        System.out.println("one object under two paths arraycopy(m[i],0,m[j],1,2): " + t.after());

        String s = new String(new char[] { 'a', 'b' });   // its hash is not computed yet
        t = HeapMonitor.callEntry(new Object[] { s, s }, Set.of());
        s.hashCode();                       // writes String.hash, a JDK-internal lazily filled field
        System.out.println("String.hashCode() on a String passed twice: " + t.after());

        StringBuilder sb = new StringBuilder("ab");
        t = HeapMonitor.callEntry(new Object[] { sb, sb }, Set.of());
        sb.append(sb);                      // a JDK object passed twice and written: not tracked (not an array, not owned)
        System.out.println("StringBuilder.append(self): " + t.after());

        Object[] o = { null, null };
        t = HeapMonitor.callEntry(new Object[] { o, o }, Set.of());
        java.util.Arrays.fill(o, o);        // fill(Object[] a, Object v) with v == a: one array under two arguments, written
        System.out.println("Arrays.fill(o, o): " + t.after());

        int[] z = { 3, 1, 2 };
        t = HeapMonitor.callEntry(new Object[] { z, z }, Set.of());
        boolean eq = java.util.Arrays.equals(z, z);   // read-only JDK call on one array twice
        System.out.println("Arrays.equals(z, z) (" + eq + "): " + t.after());
    }
}
