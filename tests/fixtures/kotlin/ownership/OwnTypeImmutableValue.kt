// achates-fixture
// source: ownership-rule
// feature: OwnTypeImmutableValue
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: shift
// method: dot
// method: Pt#<init>(II)V

package ownership

// Twin of the Java file: a final class whose fields are all `final` and scalar is a value class (docs/ownership.md section 3,
// rule 1). It is a parameter (`shift`, `dot`) and a result (`shift`). `@JvmField val` makes the fields plain public final ones, so no
// accessor is called. `Pt` has a `gen` hook in its companion object for the inputs (docs/fixture-format.md 9.1).
fun shift(p: Pt, d: Int): Pt = Pt(p.x + d, p.y - d)

fun dot(a: Pt, b: Pt): Int = a.x * b.x + a.y * b.y

class Pt(@JvmField val x: Int, @JvmField val y: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Pt = Pt(seed - 4, seed * 3)
    }
}
