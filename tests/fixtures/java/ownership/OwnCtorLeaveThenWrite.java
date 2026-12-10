// achates-fixture
// source: ownership-rule
// feature: OwnCtorLeaveThenWrite
// compilers: javac, ecj
// milestone: M7
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>()V

package ownership;

// A value class (a final class whose fields are all `final` and scalar). The constructor writes `x`, passes `this` to `tag`, and
// only then writes `y` from the result. The receiver has left at the call (docs/ownership.md section 4, "The receiver of a value
// class": the flag `L` becomes true after a `call` that has the receiver among its reference arguments), and the store into `y`
// is a write of a field of the receiver at a statement where `L` holds: rule 5, `NULLABLE_FIELD`. The callee could have kept a copy
// of the object, and the model's copy would not see `y`. javac and ECJ accept the program (`this` may go to a call in a
// constructor, and `y` is still unassigned there). The Java twin of `Left` in kotlin/ownership/OwnKtInitOrder.kt; the mirror
// that passes `this` last is `OwnCtorWriteThenLeave`.
public final class OwnCtorLeaveThenWrite {
    final int x;
    final int y;

    OwnCtorLeaveThenWrite() {
        x = 1;
        y = tag(this);
    }

    static int tag(OwnCtorLeaveThenWrite p) { return p.x; }
}
