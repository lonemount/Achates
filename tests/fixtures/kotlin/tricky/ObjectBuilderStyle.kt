// achates-fixture
// source: tricky-source
// feature: ObjectBuilderStyle
// compilers: kotlinc
// milestone: M4
// method: low
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: high
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: mark
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: range
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: width
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: build
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:type-classes
// method: snapshot
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:call-sites
// method: run
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites, rule:fresh-allocations
// method: fluentLow
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ObjectBuilderStyleDriver#run
// covers: rule:params-borrowed
// method: fluentRange
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package tricky

// Twin of the Java file: a builder whose methods update properties and return `Unit` (`void`), `build` makes a new `Span` (two
// `val` ints, a value class), `snapshot` returns a fresh copy of the array, and the fluent forms `fluentLow` (returns `this`:
// `ALIAS_RETURN`) and `fluentRange` (calls it: `UNKNOWN_EXTERNAL`) are the near misses. The properties are `@JvmField` so that
// kotlinc writes field accesses; the parameter checks are `check.nonnull`.
class ObjectBuilderStyle {
    @JvmField var lo: Int = 0
    @JvmField var hi: Int = 0
    @JvmField var marks: IntArray = IntArray(4)

    fun low(v: Int) {
        this.lo = v
    }

    fun high(v: Int) {
        this.hi = v
    }

    fun mark(i: Int, v: Int) {
        this.marks[i] = v
    }

    fun range(a: Int, b: Int) {
        low(a)
        high(b)
    }

    fun width(): Int = hi - lo

    fun build(): Span = Span(lo, hi)

    fun snapshot(): IntArray {
        val c = IntArray(marks.size)
        var i = 0
        while (i < marks.size) {
            c[i] = marks[i]
            i++
        }
        return c
    }

    fun run(a: Int, b: Int, i: Int, v: Int): Int {
        range(a, b)
        mark(i, v)
        return width() + marks[i]
    }

    fun fluentLow(v: Int): ObjectBuilderStyle {
        this.lo = v
        return this
    }

    fun fluentRange(a: Int, b: Int): ObjectBuilderStyle = fluentLow(a)

    companion object {
        @JvmStatic
        fun gen(seed: Int): ObjectBuilderStyle {
            val o = ObjectBuilderStyle()
            o.marks = IntArray(1 + (seed and 3))
            var i = 0
            while (i < o.marks.size) {
                o.marks[i] = seed + i
                i++
            }
            o.lo = seed
            o.hi = seed * 5
            return o
        }
    }
}

class Span(@JvmField val lo: Int, @JvmField val hi: Int)

object ObjectBuilderStyleDriver {
    @JvmStatic
    fun run() {
        val b = ObjectBuilderStyle()
        val r = b.fluentLow(3)
        r.lo = 11
        if (b.lo != 11) throw IllegalStateException("not shared")
    }
}
