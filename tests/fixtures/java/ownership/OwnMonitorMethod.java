// achates-fixture
// source: ownership-rule
// feature: OwnMonitorMethod
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: MONITOR
// evidence: none
// covers: rule:monitors
// method: bump
// method: peek

package ownership;

// A `synchronized` method: the flag `ACC_SYNCHRONIZED` is `MONITOR` with no instruction and no exception table (docs/ir-spec.md
// section 7: "The method is `synchronized`"; docs/ownership.md section 6 `monitors`). `peek` is the `static synchronized` form.
public final class OwnMonitorMethod {
    int x;

    synchronized int bump() {
        this.x = this.x + 1;
        return this.x;
    }

    static synchronized int peek(Box b) { return b.x; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}
