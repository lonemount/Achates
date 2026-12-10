// achates-fixture
// source: ownership-rule
// feature: OwnNullElemsObjects
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership

// Twin of the Java file: `arrayOfNulls<Box>(n)` of a final class's objects is an anewarray. The array is used only for its length.
fun lenBoxes(n: Int): Int = arrayOfNulls<Box>(n).size

fun lenBoxesConst(): Int = arrayOfNulls<Box>(4).size

class Box {
    var v: Int = 0
}
