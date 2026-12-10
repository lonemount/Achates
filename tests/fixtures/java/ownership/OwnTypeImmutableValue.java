// achates-fixture
// source: ownership-rule
// feature: OwnTypeImmutableValue
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: shift
// method: dot
// method: Pt#<init>(II)V

package ownership;

// A final class whose fields are all `final` and of a scalar type is a value class (docs/ownership.md section 3, rule 1): a Lean
// value, equal by its fields, in no footprint. It is a parameter (`shift`, `dot`) and a result (`shift`), and the model returns
// a copy of the tree. `Pt` has no no-argument constructor, so it has a `gen` hook for the inputs (docs/fixture-format.md 9.1).
public final class OwnTypeImmutableValue {
    static Pt shift(Pt p, int d) { return new Pt(p.x + d, p.y - d); }
    static int dot(Pt a, Pt b) { return a.x * b.x + a.y * b.y; }
}

final class Pt {
    final int x;
    final int y;
    Pt(int x, int y) { this.x = x; this.y = y; }
    static Pt gen(int seed) { return new Pt(seed - 4, seed * 3); }
}
