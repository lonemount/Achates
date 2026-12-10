// achates-fixture
// source: ownership-rule
// feature: OwnDispatchAbstract
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch
// method: run

package ownership

// Twin of the Java file: an abstract method with two concrete overrides, called through the abstract class. No abstract method is
// ever selected (JVMS 5.4.6) and the two subclasses give two selections: `UNRESOLVED_DISPATCH` (docs/ir-spec.md L34, step 2).
fun run(s: Shape): Int = s.area()

abstract class Shape {
    abstract fun area(): Int
}

class Sq : Shape() {
    @JvmField var side: Int = 0

    override fun area(): Int = side * side
}

class Circle : Shape() {
    @JvmField var r: Int = 0

    override fun area(): Int = 3 * r * r
}
