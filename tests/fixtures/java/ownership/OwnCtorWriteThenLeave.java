// achates-fixture
// source: ownership-rule
// feature: OwnCtorWriteThenLeave
// compilers: javac, ecj
// milestone: M7
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: <init>()V

package ownership;

// The mirror of `OwnCtorLeaveThenWrite`: both fields are written first, and `this` goes to `tag` last, so no store comes at a
// statement where `L` holds (docs/ownership.md section 4: "A store into a field of the receiver before the receiver leaves needs
// nothing"; a read of a field after the receiver left is fine). The callee `tag` only reads `p.x`. The Java twin of `LeftOk` in
// kotlin/ownership/OwnKtInitOrder.kt.
public final class OwnCtorWriteThenLeave {
    final int x;
    final int y;

    OwnCtorWriteThenLeave() {
        x = 1;
        y = 2;
        tag(this);
    }

    static int tag(OwnCtorWriteThenLeave p) { return p.x; }
}
