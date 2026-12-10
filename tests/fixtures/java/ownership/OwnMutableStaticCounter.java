// achates-fixture
// source: ownership-rule
// feature: OwnMutableStaticCounter
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: static-write
// witness: OwnMutableStaticCounterDriver#run
// covers: rule:statics
// method: inc
// reason: MUTABLE_STATIC
// method: set
// reason: MUTABLE_STATIC

package ownership;

// A `putstatic` outside `<clinit>` is `MUTABLE_STATIC` (docs/ir-spec.md L38; docs/ownership.md section 6 `statics`). `counter++`
// also reads the static; the field is not final, so that `getstatic` is `MUTABLE_STATIC` as well (L38.2) and `inc` has the same one
// code as `set`. The witness changes the static in each activation, so a snapshot of the statics before and after differs.
public final class OwnMutableStaticCounter {
    static int counter;

    static void inc() { counter++; }

    static void set(int v) { counter = v; }
}

final class OwnMutableStaticCounterDriver {
    static void run() {
        OwnMutableStaticCounter.inc();
        OwnMutableStaticCounter.set(7);
    }
}
