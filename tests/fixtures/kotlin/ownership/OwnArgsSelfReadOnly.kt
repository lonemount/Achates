// achates-fixture
// source: ownership-rule
// feature: OwnArgsSelfReadOnly
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: dot
// method: twice
// method: OwnArgsSelfReadOnlyKt#sq

package ownership

// Twin of the Java file: `x.dot(x)` where `dot` only reads both is accepted.
class OwnArgsSelfReadOnly {
    @JvmField var w: IntArray = IntArray(4)

    fun dot(o: OwnArgsSelfReadOnly, i: Int): Int = this.w[i] * o.w[i]

    fun twice(i: Int): Int = this.dot(this, i)
}

fun sq(x: OwnArgsSelfReadOnly, i: Int): Int = x.dot(x, i)
