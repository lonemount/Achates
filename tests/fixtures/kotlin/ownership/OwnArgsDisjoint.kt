// achates-fixture
// source: ownership-rule
// feature: OwnArgsDisjoint
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: add
// method: OwnArgsDisjointKt#addTo
// method: OwnArgsDisjointKt#addRow

package ownership

// Twin of the Java file: `x.add(y)` on two parameters, and the arrays of two fields of one object passed to a copy.
class OwnArgsDisjoint {
    @JvmField var w: IntArray = IntArray(4)
    @JvmField var v: IntArray = IntArray(4)

    fun add(o: OwnArgsDisjoint, i: Int) {
        this.w[i] = this.w[i] + o.w[i]
    }
}

fun addTo(x: OwnArgsDisjoint, y: OwnArgsDisjoint, i: Int) {
    x.add(y, i)
}

fun addRow(x: OwnArgsDisjoint, i: Int) {
    copy(x.w, x.v, i)
}

fun copy(a: IntArray, b: IntArray, i: Int) {
    a[i] = b[i]
}
