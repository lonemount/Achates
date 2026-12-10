// achates-fixture
// source: ownership-rule
// feature: MutualBoundRefLoopHead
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

// One method: a `do`/`while` loop that carries two references; two branches merge at the loop's head itself (the merge point of the `if`/`else` on `c` is the repeat's target). `entry` is outside.
public final class MutualBoundRefLoopHead {
    static int run(int[] a, int n, int c) {
        int s;
        int[] t = new int[4];
        int i = 0;
        if (c > 0) {
            a[2] = c;
            s = c;
        } else {
            s = 1 - c;
        }
        do {
            t[i & 3] = t[i & 3] + a[0] + s;
            a[1] = a[1] + t[0];
            i = i + 1;
        } while (i < n);
        return s + t[0] + a[1];
    }
    static int entry(int[] a, int n, int c) {
        return run(a, n, c);
    }
}
