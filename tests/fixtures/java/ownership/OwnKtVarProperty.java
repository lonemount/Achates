// achates-fixture
// source: ownership-rule
// feature: OwnKtVarProperty
// compilers: javac, ecj
// milestone: M6
// covers: rule:params-borrowed
// method: getW()[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnKtVarPropertyDriver#run
// method: setW([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtVarPropertyDriver#run

package ownership;

// Java twin of the Kotlin file: the getter and the setter of an array field, written by hand. The same two rejections, for the
// same two rules (docs/ownership.md section 6, `params-borrowed`).
public final class OwnKtVarProperty {
    private int[] w = new int[4];

    int[] getW() { return w; }

    void setW(int[] w) { this.w = w; }
}

final class OwnKtVarPropertyDriver {
    static void run() {
        OwnKtVarProperty o = new OwnKtVarProperty();
        int[] r = o.getW();
        r[0] = 9;
        if (o.getW()[0] != 9) { throw new IllegalStateException("not shared"); }
        int[] a = new int[4];
        o.setW(a);
        a[1] = 5;
        if (o.getW()[1] != 5) { throw new IllegalStateException("not shared"); }
    }
}
