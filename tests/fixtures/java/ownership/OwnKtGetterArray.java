// achates-fixture
// source: ownership-rule
// feature: OwnKtGetterArray
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnKtGetterArrayDriver#run
// covers: rule:params-borrowed
// method: getCells()[I

package ownership;

// Java twin of the Kotlin file: the getter that returns the array of a `final` field. `return this.cells` returns a part of
// `this`: `ALIAS_RETURN` (docs/ownership.md section 6, `params-borrowed`).
public final class OwnKtGetterArray {
    final int[] cells;

    OwnKtGetterArray(int n) { this.cells = new int[(n & 7) + 1]; }

    int[] getCells() { return cells; }
}

final class OwnKtGetterArrayDriver {
    static void run() {
        OwnKtGetterArray b = new OwnKtGetterArray(3);
        int[] c = b.getCells();
        c[0] = 9;
        if (b.getCells()[0] != 9) { throw new IllegalStateException("not shared"); }
    }
}
