// achates-fixture
// source: ownership-rule
// feature: OwnArgsSelf
// compilers: kotlinc
// milestone: M4
// covers: rule:call-sites
// method: add
// verdict: ACCEPT
// evidence: diff+monitor
// method: twice
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSelfDriver#run
// method: OwnArgsSelfKt#doubleIt
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSelfDriver#run

package ownership

// Twin of the Java file: `x.add(x)` where `add` writes `this` and reads its argument is one object under two names. `add` is
// accepted by itself; `twice` passes `this` as the argument and `doubleIt` passes a parameter twice.
class OwnArgsSelf {
    @JvmField var w: IntArray = IntArray(4)

    fun add(o: OwnArgsSelf, i: Int) {
        this.w[i] = this.w[i] + o.w[i]
    }

    fun twice(i: Int) {
        this.add(this, i)
    }
}

fun doubleIt(x: OwnArgsSelf, i: Int) {
    x.add(x, i)
}

object OwnArgsSelfDriver {
    @JvmStatic
    fun run() {
        val x = OwnArgsSelf()
        x.w[0] = 3
        x.twice(0)
        if (x.w[0] != 6) throw IllegalStateException("twice")
        doubleIt(x, 0)
        if (x.w[0] != 12) throw IllegalStateException("doubleIt")
    }
}
