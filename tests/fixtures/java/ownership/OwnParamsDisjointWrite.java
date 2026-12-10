// achates-fixture
// source: ownership-rule
// feature: OwnParamsDisjointWrite
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership;

// Writes to two different array parameters. The two arguments are disjoint (`disjoint(a, b)` is in the manifest's assumptions),
// so a write through one never shows through the other, on the JVM or in the model.
public final class OwnParamsDisjointWrite {
    static void copyFirst(int[] a, int[] b) { a[0] = b[0]; b[1] = a[1]; }
    static void swapAt(int[] a, int[] b, int i) {
        int t = a[i];
        a[i] = b[i];
        b[i] = t;
    }
    static void addInto(int[] a, int[] b) {
        for (int i = 0; i < a.length && i < b.length; i++) { a[i] += b[i]; }
    }
}
