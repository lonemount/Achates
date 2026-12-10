// achates-fixture
// source: ownership-rule
// feature: MutualBoundRefLoopBefore
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: run([III)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, c in -5..5
// method: entry([III)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, c in -5..5

package ownership;

// One method: a loop that carries two references (the parameter array and a local one); two branches merge before the loop's head (`if`/`else` on `c`, outside the loop). `entry` is outside.
public final class MutualBoundRefLoopBefore {
    static int run(int[] a, int n, int c) {
        int s;
        if (c > 0) {
            a[2] = c;
            s = c;
        } else {
            s = 1 - c;
        }
        int[] t = new int[4];
        int i = 0;
        while (i < n) {
            t[i & 3] = t[i & 3] + a[0] + s;
            a[1] = a[1] + t[0];
            i = i + 1;
        }
        return s + t[0] + a[1];
    }
    static int entry(int[] a, int n, int c) {
        return run(a, n, c);
    }
}
