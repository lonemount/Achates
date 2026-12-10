// achates-fixture
// source: ownership-rule
// feature: OwnKtCtorPropParam
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtCtorPropParamDriver#run
// covers: rule:params-borrowed
// method: <init>([I)V

package ownership;

// Java twin of the Kotlin file: a constructor that keeps its array parameter in a final field. The caller's array and the field
// are one array: `ALIAS_STORE` (docs/ownership.md section 6, `params-borrowed`). The twin is rejected as the Kotlin class is.
public final class OwnKtCtorPropParam {
    final int[] cells;

    OwnKtCtorPropParam(int[] cells) { this.cells = cells; }
}

final class OwnKtCtorPropParamDriver {
    static void run() {
        int[] a = new int[3];
        OwnKtCtorPropParam t = new OwnKtCtorPropParam(a);
        a[0] = 7;
        if (t.cells[0] != 7) { throw new IllegalStateException("not shared"); }
    }
}
