// achates-fixture
// source: ownership-rule
// feature: OwnParamReadOnly
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

package ownership;

// Reads only: no parameter is written, so `writes` is empty and the monitor's rule (4) (a parameter the summary marks as
// unwritten is deep-equal after the call) is the check on the model's claim.
public final class OwnParamReadOnly {
    static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
    static int sumRows(int[][] m) {
        int s = 0;
        for (int i = 0; i < m.length; i++) {
            for (int j = 0; j < m[i].length; j++) { s += m[i][j]; }
        }
        return s;
    }
    static long sumLong(long[] a) {
        long s = 0;
        for (int i = 0; i < a.length; i++) { s += a[i]; }
        return s;
    }
}
