// achates-fixture
// source: ownership-rule
// feature: OwnAmbigTernary
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:merge-paths
// method: pickThis
// method: OwnAmbigTernaryKt#pick
// method: OwnAmbigTernaryKt#pickBox

package ownership

// Twin of the Java file: `if (c) a.w else b.w` is the path `(P(0), .w)` on one arm and `(P(1), .w)` on the other, and the local
// that holds the join is used by a write. `pickBox` joins the objects themselves, `pickThis` a path through `this` and one through a parameter.
class OwnAmbigTernary {
    @JvmField var w: IntArray = IntArray(4)

    fun pickThis(o: Box, c: Boolean) {
        val t = if (c) this.w else o.w
        t[0] = 1
    }
}

fun pick(a: Box, b: Box, c: Boolean) {
    val t = if (c) a.w else b.w
    t[0] = 1
}

fun pickBox(a: Box, b: Box, c: Boolean) {
    val t = if (c) a else b
    t.x = 1
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}
