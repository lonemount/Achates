// achates-fixture
// source: ownership-rule
// feature: OwnAmbigLoopRebind
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership;

// A reference rebound to another path inside a loop: at the head of the loop `t` is {P(0), P(1)} (the entry and the back edge
// meet), and `t[0]++` uses it there (docs/ownership.md section 11 example 5: `loopRebind`).
public final class OwnAmbigLoopRebind {
    static void loopRebind(int[] a, int[] b, int n) {
        int[] t = a;
        for (int i = 0; i < n; i++) {
            t[0]++;
            t = b;
        }
    }
}
