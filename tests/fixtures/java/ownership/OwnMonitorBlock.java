// achates-fixture
// source: ownership-rule
// feature: OwnMonitorBlock
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: MONITOR, EXCEPTION_HANDLER
// evidence: none
// covers: rule:monitors
// method: bump
// method: read

package ownership;

// `synchronized (this) { ... }` is `monitorenter` and `monitorexit`, and the exception table that the compiler writes so that the
// lock is released on a throw is `EXCEPTION_HANDLER` beside it (docs/ir-spec.md L39 and section 7; docs/ownership.md section 6
// `monitors`, section 11 example 18: `sync`). A held lock is not witnessed (PLAN section 9.4): the evidence is none.
public final class OwnMonitorBlock {
    int x;

    int bump() {
        synchronized (this) {
            this.x = this.x + 1;
            return this.x;
        }
    }

    static int read(Box b) {
        synchronized (b) {
            return b.x;
        }
    }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}
