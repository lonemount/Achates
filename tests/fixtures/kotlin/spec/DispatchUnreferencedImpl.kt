// achates-fixture
// source: jvm-spec
// feature: DispatchUnreferencedImpl
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaClass
// method: viaAbstractOnly
// method: viaIface
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none

package spec

// Twin of the Java file: an interface call whose second implementation (`Circle`) is mentioned by no method of the run is refused
// with `UNRESOLVED_DISPATCH` (docs/ir-spec.md L34 step 2: every analysed class on the class path counts); a call through the final
// class is exact; an abstract class that implements the interface adds no selection.
fun viaIface(n: Int): Int {
    val s: Shape = Sq(n)
    return s.area()
}

fun viaClass(n: Int): Int {
    val s = Sq(n)
    return s.area()
}

fun viaAbstractOnly(n: Int): Int {
    val s: Shape2 = Sq2(n)
    return s.area()
}

interface Shape {
    fun area(): Int
}

class Sq(@JvmField val side: Int) : Shape {
    override fun area(): Int = side * side
}

class Circle(@JvmField val r: Int) : Shape {
    override fun area(): Int = 3 * r * r
}

interface Shape2 {
    fun area(): Int
}

class Sq2(@JvmField val side: Int) : Shape2 {
    override fun area(): Int = side * side
}

abstract class Abs2 : Shape2
