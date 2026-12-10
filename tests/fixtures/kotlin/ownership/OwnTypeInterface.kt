// achates-fixture
// source: ownership-rule
// feature: OwnTypeInterface
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Shape;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership

// Twin of the Java file: an interface as the type of a parameter. `Shape` is an object class, so the lifter lifts the method, and the
// checker sorts it as an open class (docs/ownership.md section 3, rule 3) and reports its descriptor.
fun f(s: Shape): Int = 1

interface Shape {
    fun area(): Int
}
