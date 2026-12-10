// achates-fixture
// source: jvm-spec
// feature: UnsupInterfaceMulti
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Square#<init>(I)V
// method: Square#size()I
// method: Tri#<init>(II)V
// method: Tri#size()I
// method: callSized
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch

package spec

// Twin of the Java file: `invokeinterface` of an interface that two analysed classes implement has two selections and no single
// target (docs/ir-spec.md L34, step 2), so `callSized` is refused with `UNRESOLVED_DISPATCH`.
fun callSized(s: Shape): Int = s.size()

interface Shape {
    fun size(): Int
}

class Square(@JvmField var side: Int) : Shape {
    override fun size(): Int = side * side

    companion object {
        @JvmStatic
        fun gen(seed: Int): Square = Square(seed + 1)
    }
}

class Tri(@JvmField var base: Int, @JvmField var height: Int) : Shape {
    override fun size(): Int = base * height / 2

    companion object {
        @JvmStatic
        fun gen(seed: Int): Tri = Tri(seed + 2, seed * 3)
    }
}
