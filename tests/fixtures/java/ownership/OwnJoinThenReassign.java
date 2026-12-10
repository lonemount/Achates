// achates-fixture
// source: ownership-rule
// feature: OwnJoinThenReassign
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths

package ownership;

// The rule is on uses: a join that is harmless when the local is assigned again before it is read (docs/ownership.md section 6,
// `merge-paths`). `rejoined` joins {P(0)} and {P(1)} into `t`, assigns `t` again, and only then writes through it. `unusedJoin`
// never reads the joined local.
public final class OwnJoinThenReassign {
    static void rejoined(int[] a, int[] b, boolean c) {
        int[] t = c ? a : b;
        t = a;
        t[0] = 1;
    }
    static int unusedJoin(int[] a, int[] b, boolean c) {
        int[] t = c ? a : b;
        return c ? 1 : 0;
    }
}
