// achates-fixture
// source: ownership-rule
// feature: OwnKtDataClassCopy
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: moveRight
// method: swapped
// method: sumParts
// method: Seg#copy(II)Lownership/Seg;
// method: Seg#component1()I
// method: Seg#component2()I

package ownership

// A Kotlin `data class` of two `val` scalars is a final class whose fields are final and scalar: a value class (docs/ownership.md
// section 3, rule 1). The members that the compiler generates for it are ordinary methods of that class: `component1`,
// `component2` (getfield) and `copy(II)` (a `new` with its constructor), so they are accepted like a hand-written accessor and
// a hand-written constructor call. `moveRight` is `p.copy(x = ...)`, which kotlinc writes as a call of the static `copy$default`
// (that method takes a marker of type `Object`, an open class, so no part names it, and the calls here pass every argument:
// `copy(p.x + d, p.y)`). The hook `gen` is for the inputs (docs/fixture-format.md 9.1).
fun moveRight(p: Seg, d: Int): Seg = p.copy(p.component1() + d, p.component2())

fun swapped(p: Seg): Seg {
    val (a, b) = p
    return Seg(b, a)
}

fun sumParts(p: Seg): Int = p.component1() + p.component2()

data class Seg(val lo: Int, val hi: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Seg = Seg(seed - 3, seed * 5)
    }
}
