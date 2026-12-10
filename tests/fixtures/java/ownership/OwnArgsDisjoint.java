// achates-fixture
// source: ownership-rule
// feature: OwnArgsDisjoint
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: add
// method: addTo
// method: addRow

package ownership;

// `x.add(y)` on two parameters: the two roots are different objects (`disjoint(x, y)` is an assumption of the claim), so no place
// the callee writes through one is reached through the other (docs/ownership.md section 5.1 rule 3). `addRow` passes the arrays of
// two fields of one object.
public final class OwnArgsDisjoint {
    int[] w;
    int[] v;

    OwnArgsDisjoint() {
        this.w = new int[4];
        this.v = new int[4];
    }

    void add(OwnArgsDisjoint o, int i) { this.w[i] = this.w[i] + o.w[i]; }

    static void addTo(OwnArgsDisjoint x, OwnArgsDisjoint y, int i) { x.add(y, i); }

    static void addRow(OwnArgsDisjoint x, int i) { copy(x.w, x.v, i); }

    static void copy(int[] a, int[] b, int i) { a[i] = b[i]; }
}
