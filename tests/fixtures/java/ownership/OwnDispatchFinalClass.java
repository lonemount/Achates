// achates-fixture
// source: ownership-rule
// feature: OwnDispatchFinalClass
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: run
// method: Counter#bump(I)I

package ownership;

// A call on an object of a final class: `Counter` has no subclass, so `invokevirtual Counter.bump` runs `bump` on every execution
// and the lifter writes `dispatch: exact` (docs/ir-spec.md L34, step 2: the class that the instruction names is final). No
// `closed_world` is needed, and the callee's summary (it writes `this.n`) is the call site's only input (docs/ownership.md section 5.1).
// `run` calls it twice on the one object.
public final class OwnDispatchFinalClass {
    static int run(Counter c, int d) { return c.bump(d) + c.bump(d); }
}

final class Counter {
    int n;
    int bump(int d) {
        n += d;
        return n;
    }
}
