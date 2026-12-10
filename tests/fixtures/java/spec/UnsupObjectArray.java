// achates-fixture
// source: jvm-spec
// feature: UnsupObjectArray
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none

package spec;

// anewarray makes an array of references, every element null: the model has no null elements (PLAN section 7). `new Object[n]`
// and `new String[n]` are refused with NULL_ELEMENTS; the array is used only for its length, so no other rule is broken
// (no parameter or return has a class type, and no local of that type is read).
public final class UnsupObjectArray {
    static int lenObjects(int n) { return new Object[n].length; }
    static int lenStrings(int n) { return new String[n].length; }
    static int lenObjectsConst() { return new Object[3].length; }
}
