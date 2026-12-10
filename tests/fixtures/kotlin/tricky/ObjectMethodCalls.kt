// achates-fixture
// source: tricky-source
// feature: ObjectMethodCalls
// compilers: kotlinc
// milestone: M4
// method: len
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: at
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: put
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: push
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: total
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: pushPair
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: scaleAll
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: sumFrom
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch, tricky:recursion-bounded
// bound: i in -3..40
// method: addInto
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries
// method: addToCount
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries
// method: countOwn
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: selfAdd
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: ObjectMethodCallsDriver#run
// covers: rule:call-sites
// method: raw
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ObjectMethodCallsDriver#run
// covers: rule:params-borrowed
// method: viaRaw
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package tricky

// Twin of the Java file: a final (default) class with an array property and two scalar properties, `@JvmField` so that kotlinc
// writes the field accesses and no accessors. Calls between its methods are `invokevirtual` on `this` of a final class (`exact`).
// `countOwn` passes the object's own array to a method that writes `count` and only reads the array (accepted); `selfAdd` passes it
// to a method that writes the array and reads `w` through the receiver (`ALIAS_ARGS`). `raw` returns the field (`ALIAS_RETURN`)
// and `viaRaw` calls it (`UNKNOWN_EXTERNAL`: no reason of its own). The parameter checks (`Intrinsics.checkNotNullParameter`) are
// `check.nonnull`.
class ObjectMethodCalls {
    @JvmField var w: IntArray = IntArray(4)
    @JvmField var pos: Int = 0
    @JvmField var count: Int = 0

    fun len(): Int = w.size

    fun at(i: Int): Int = w[i]

    fun put(i: Int, v: Int) {
        w[i] = v
    }

    fun push(v: Int) {
        put(pos, v)
        pos = pos + 1
    }

    fun total(): Int {
        var s = 0
        var i = 0
        while (i < len()) {
            s += at(i)
            i++
        }
        return s
    }

    fun pushPair(a: Int, b: Int): Int {
        push(a)
        push(b)
        return total()
    }

    fun scaleAll(k: Int) {
        var i = 0
        while (i < len()) {
            put(i, at(i) * k)
            i++
        }
    }

    fun sumFrom(i: Int): Int {
        if (i >= len()) return 0
        return at(i) + sumFrom(i + 1)
    }

    fun addInto(a: IntArray, i: Int) {
        a[i] = a[i] + w[i]
    }

    fun addToCount(a: IntArray, i: Int) {
        count = count + a[i]
    }

    fun countOwn(i: Int): Int {
        addToCount(this.w, i)
        return count
    }

    fun selfAdd(i: Int) {
        addInto(this.w, i)
    }

    fun raw(): IntArray = w

    fun viaRaw(): IntArray = raw()

    companion object {
        @JvmStatic
        fun gen(seed: Int): ObjectMethodCalls {
            val o = ObjectMethodCalls()
            o.w = IntArray(1 + (seed and 3))
            var i = 0
            while (i < o.w.size) {
                o.w[i] = seed * 3 + i
                i++
            }
            o.pos = seed and 1
            o.count = seed
            return o
        }
    }
}

object ObjectMethodCallsDriver {
    @JvmStatic
    fun run() {
        val o = ObjectMethodCalls()
        o.w[1] = 4
        o.selfAdd(1)
        if (o.w[1] != 8) throw IllegalStateException("selfAdd")
        val r = o.raw()
        r[2] = 9
        if (o.w[2] != 9) throw IllegalStateException("not shared")
    }
}
