// achates-fixture
// source: ownership-rule
// feature: OwnTypeFinalFieldMutableObj
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Holder;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership

// Twin of the Java file: a final class with a field of a type that the model has no structure for (`StringBuilder`) is an open class
// (docs/ownership.md section 3, rule 3); the method reads only the `Int` field and is refused for the type of its parameter all the same.
fun f(h: Holder): Int = h.n

class Holder {
    @JvmField var n: Int = 0
    @JvmField var sb: StringBuilder? = null
}
