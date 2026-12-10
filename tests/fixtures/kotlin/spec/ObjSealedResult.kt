// achates-fixture
// source: jvm-spec
// feature: ObjSealedResult
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: makeCircle
// method: makeRect
// method: makeLocal
// method: makeCounter
// method: same
// method: useResult
// method: viaCallee
// method: makeTwo
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:sealed-class, rule:merge-paths
// method: pick
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: tricky:sealed-class, rule:merge-paths
// method: sameItem
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ObjSealedResultDriver#run
// covers: tricky:sealed-class, rule:params-borrowed

package spec

// The Kotlin twin of the Java file: a sealed class as a result. A fresh variant (or a call's result, or a local) returned where the node is
// declared is the ordinary flow of 3.1 and is ACCEPT, and so is a value-variant parameter returned as it is (`same`); the choice of two
// fresh variants (`makeTwo`) or of two parameters (`pick`) is `AMBIGUOUS_PATH`; an owned-variant parameter returned (`sameItem`) is `ALIAS_RETURN`,
// shown by the monitor through `ObjSealedResultDriver#run`.

sealed class Shape

class Circle(@JvmField val r: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Circle = Circle(seed)
    }
}

class Rect(@JvmField val w: Int, @JvmField val h: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Rect = Rect(seed, seed + 1)
    }
}

sealed class Item

class Counter(@JvmField var n: Int) : Item() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Counter = Counter(seed)
    }
}

class Flag(@JvmField var on: Boolean) : Item() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Flag = Flag(seed > 1)
    }
}

fun makeCircle(n: Int): Shape = Circle(n)

fun makeRect(w: Int, h: Int): Shape = Rect(w, h)

fun makeLocal(n: Int): Shape {
    val s: Shape = Circle(n)
    return s
}

fun makeCounter(n: Int): Item = Counter(n)

fun same(a: Shape): Shape = a

fun useResult(n: Int): Int {
    val s = makeCircle(n)
    if (s is Circle) return s.r
    return -1
}

fun viaCallee(n: Int): Shape = makeCircle(n + 1)

fun makeTwo(n: Int, f: Boolean): Shape = if (f) Circle(n) else Rect(n, n)

fun pick(a: Shape, b: Shape, f: Boolean): Shape = if (f) a else b

fun sameItem(i: Item): Item = i

object ObjSealedResultDriver {
    @JvmStatic
    fun run() {
        val c = Counter(1)
        val r = sameItem(c)
        (r as Counter).n = 9
        if (c.n != 9) throw IllegalStateException("not shared")
    }
}
