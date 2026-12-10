// achates-fixture
// source: ownership-rule
// feature: OwnNullElemsObjects
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership;

// `new Box[n]` of a final class's objects is an `anewarray`: every element is null. The array is used only for its length, so no
// other rule is broken (no parameter, local read or return has a class type; docs/ir-spec.md section 7).
public final class OwnNullElemsObjects {
    static int lenBoxes(int n) { return new Box[n].length; }
    static int lenBoxesConst() { return new Box[4].length; }
}

final class Box {
    int v;
}
