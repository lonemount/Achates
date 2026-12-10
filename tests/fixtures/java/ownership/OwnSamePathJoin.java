// achates-fixture
// source: ownership-rule
// feature: OwnSamePathJoin
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths

package ownership;

// Both arms assign the same path, so the join is one path and the use is fine (docs/ownership.md section 11 example 5: `same`).
public final class OwnSamePathJoin {
    static void same(int[] a, boolean c) {
        int[] t;
        if (c) { t = a; } else { t = a; }
        t[0] = 1;
    }
    static void sameTernary(int[] a, boolean c) { int[] t = c ? a : a; t[1] = 2; }
}
