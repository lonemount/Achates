// achates-fixture
// source: ownership-rule
// feature: OwnDispatchFinalMethod
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch, rule:type-classes
// method: run
// method: viaNew
// method: Gauge#<init>(I)V
// method: Gauge#read()I
// method: Gauge#raise(I)V

package ownership;

// A call of a `final` method of a class that is not final. The class is a leaf class, so it is a type; the method is final, so
// the one possible target is its own, and the lifter writes `dispatch: exact` (docs/ir-spec.md L34, step 2: the callee is private
// or final). The call needs no class-hierarchy analysis, but the method names a leaf class and lists `closed_world` all the same
// (docs/ownership.md section 6, `dispatch`; example 17's `tickExact`). `run` calls two final methods on a parameter, `viaNew` on an
// object that it builds.
public final class OwnDispatchFinalMethod {
    static int run(Gauge g, int d) {
        g.raise(d);
        return g.read();
    }
    static int viaNew(int d) {
        Gauge g = new Gauge(d);
        g.raise(1);
        return g.read();
    }
}

class Gauge {
    int level;

    Gauge(int level) { this.level = level; }

    final int read() { return level; }
    final void raise(int d) { level += d; }

    static Gauge gen(int seed) { return new Gauge(seed * 4 - 5); }
}
