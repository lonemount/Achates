// achates-fixture
// source: ownership-rule
// feature: OwnDispatchInterfaceOne
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: run
// method: Sq#<init>(I)V
// method: Sq#area()I

package ownership

// Twin of the Java file: a call through an interface that one class implements. The selections of the only concrete class that
// implements `Shape` give `Sq.area`, so the lifter finds one target and writes `dispatch: cha` (docs/ir-spec.md L34, step 2); the
// manifest of `run` lists `closed_world`. `Sq` is final, so it is a type; `Shape` is the name in the instruction only.
fun run(n: Int): Int {
    val s = Sq(n)
    val sh: Shape = s
    return sh.area() + 1
}

interface Shape {
    fun area(): Int
}

class Sq(@JvmField val side: Int) : Shape {
    override fun area(): Int = side * side

    companion object {
        @JvmStatic
        fun gen(seed: Int): Sq = Sq(seed - 2)
    }
}
