// achates-fixture
// source: jvm-spec
// feature: UnsupSynchronizedMethod
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: MONITOR
// evidence: none
// covers: rule:monitors
// method: inc
// method: Gauge#tick()I
// method: viaInc
// reason: UNKNOWN_EXTERNAL:spec.UnsupSynchronizedMethod#inc([I)I
// covers: rule:callee-models

package spec;

// A `synchronized` method: `ACC_SYNCHRONIZED` on the method (JVMS 4.6, 6.5 `invokevirtual`), static (`inc`) or of an object
// (`Gauge#tick`). The lifter refuses it with `MONITOR`, and nothing else: the body has no monitor instruction and no exception
// table (docs/ir-spec.md section 7). `viaInc` has no `synchronized` of its own: it calls `inc`, which has no model, so it is
// refused for the call, `UNKNOWN_EXTERNAL:spec.UnsupSynchronizedMethod#inc([I)I` (7.1).
public final class UnsupSynchronizedMethod {
    static synchronized int inc(int[] a) {
        a[0] += 1;
        return a[0];
    }
    static int viaInc(int[] a) { return inc(a) + 1; }
}

final class Gauge {
    int n;

    synchronized int tick() {
        n += 1;
        return n;
    }
}
