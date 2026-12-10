// achates-fixture
// source: ownership-rule
// feature: OwnArgsSameArray
// compilers: kotlinc
// milestone: M4
// covers: rule:call-sites
// method: OwnArgsSameArrayKt#copy
// verdict: ACCEPT
// evidence: diff+monitor
// method: OwnArgsSameArrayKt#copySame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameArrayDriver#run
// method: selfCopy
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameArrayDriver#run

package ownership

// Twin of the Java file: `copy(a, a)` where `copy` writes its first argument and reads its second. `selfCopy` passes the array of
// one field twice. `copy` stores the second cell plus one, so the shared array changes (a cell copied onto itself would not).
class OwnArgsSameArray {
    @JvmField var w: IntArray = IntArray(4)

    fun selfCopy(i: Int) {
        copy(this.w, this.w, i)
    }
}

fun copy(a: IntArray, b: IntArray, i: Int) {
    a[i] = b[i] + 1
}

fun copySame(a: IntArray, i: Int) {
    copy(a, a, i)
}

object OwnArgsSameArrayDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(4)
        a[1] = 5
        copySame(a, 1)
        if (a[1] != 6) throw IllegalStateException("copySame")
        val o = OwnArgsSameArray()
        o.w[2] = 6
        o.selfCopy(2)
        if (o.w[2] != 7) throw IllegalStateException("selfCopy")
    }
}
