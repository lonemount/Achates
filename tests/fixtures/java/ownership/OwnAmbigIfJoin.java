// achates-fixture
// source: ownership-rule
// feature: OwnAmbigIfJoin
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths

package ownership;

// Two paths assigned in the arms of an `if` and used after it (docs/ownership.md section 11 example 5: `ifjoin`).
public final class OwnAmbigIfJoin {
    static void ifJoin(int[] a, int[] b, boolean c) {
        int[] t;
        if (c) { t = a; } else { t = b; }
        t[0] = 1;
    }
}
