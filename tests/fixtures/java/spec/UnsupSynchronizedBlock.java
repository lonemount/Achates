// achates-fixture
// source: jvm-spec
// feature: UnsupSynchronizedBlock
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: MONITOR, EXCEPTION_HANDLER
// evidence: none
// covers: rule:monitors
// method: guarded
// method: bump
// method: Lock#tick()I

package spec;

// A `synchronized` block: `monitorenter` and `monitorexit` (JVMS 6.5), and the exception table that releases the lock when the
// body throws. The lifter refuses the monitor instructions with `MONITOR` and the table with `EXCEPTION_HANDLER` (docs/ir-spec.md
// section 7, L39; docs/ownership.md section 6, `monitors`: no construct of M4 accepts it). A held lock is not witnessed (PLAN
// 9.4), so the evidence is `none`. `guarded` returns from inside the block, `bump` leaves it normally, and `Lock#tick` locks `this`.
public final class UnsupSynchronizedBlock {
    static int guarded(int[] a) {
        synchronized (a) {
            a[0] += 1;
            return a[0];
        }
    }
    static void bump(int[] a) {
        synchronized (a) {
            a[0]++;
        }
    }
}

final class Lock {
    int n;

    int tick() {
        synchronized (this) {
            n += 1;
            return n;
        }
    }
}
