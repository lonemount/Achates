// achates-fixture
// source: ownership-rule
// feature: OwnDispatchInterfaceTwo
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch
// method: run

package ownership

// Twin of the Java file: an interface with two implementations, called through the interface. Two selections, two methods: no
// single target, `UNRESOLVED_DISPATCH` (docs/ir-spec.md L34, step 2).
fun run(s: Shape): Int = s.area()

interface Shape {
    fun area(): Int
}

class Sq : Shape {
    @JvmField var side: Int = 0

    override fun area(): Int = side * side
}

class Circle : Shape {
    @JvmField var r: Int = 0

    override fun area(): Int = 3 * r * r
}
