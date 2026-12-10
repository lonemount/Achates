// achates-fixture
// source: jvm-spec
// feature: ObjSealedParam
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: radius
// method: viaCallee
// method: tagOf
// method: bump
// method: bumpTwice
// method: bumpAndRead
// method: bumpBoth
// method: readBoth
// method: Shape#tag()I
// method: Circle#area()I
// method: Rect#area()I
// method: areaOf
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: tricky:sealed-class, rule:dispatch
// method: bumpChain
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-class
// method: callsChain
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: tricky:sealed-class

package spec

// The Kotlin twin of the Java file: a sealed class as the type of a parameter and of `this` (docs/ownership.md 3.1, promise v4). `Shape` has
// value-class variants, `Item` owned ones (`var` fields); `tag()` is final in the node and `area()` abstract, with an override in each variant.
// The same verdicts as in Java: tests, proved narrowings, calls with a node argument, in-place writes of a narrowed owned variant (with the write-back
// of the node) and `Shape#tag` and its caller ACCEPT; `areaOf` is `UNRESOLVED_DISPATCH` (two targets). The difference is in the form of the
// match: `bump` writes two separate `if`s, which kotlinc compiles to two `instanceof` tests (ACCEPT); the `if`/`else if` chain `bumpChain` is
// one `invokedynamic typeSwitch` (`INVOKEDYNAMIC`, 7.3), and its caller `callsChain` has no model for it: `UNKNOWN_EXTERNAL` (step 4).

sealed class Shape {
    fun tag(): Int = 7

    abstract fun area(): Int
}

class Circle(@JvmField val r: Int) : Shape() {
    override fun area(): Int = r * r * 3

    companion object {
        @JvmStatic
        fun gen(seed: Int): Circle = Circle(seed)
    }
}

class Rect(@JvmField val w: Int, @JvmField val h: Int) : Shape() {
    override fun area(): Int = w * h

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

fun radius(s: Shape): Int {
    if (s is Circle) return s.r
    return -1
}

fun viaCallee(s: Shape): Int = radius(s) + 1

fun tagOf(s: Shape): Int = s.tag()

fun areaOf(s: Shape): Int = s.area()

fun bump(i: Item) {
    if (i is Counter) i.n += 1
    if (i is Flag) i.on = !i.on
}

fun bumpChain(i: Item) {
    if (i is Counter) i.n += 1
    else if (i is Flag) i.on = !i.on
}

fun callsChain(i: Item): Int {
    bumpChain(i)
    return 0
}

fun bumpTwice(i: Item) {
    bump(i)
    bump(i)
}

fun bumpAndRead(i: Item): Int {
    bump(i)
    if (i is Counter) return i.n
    return 0
}

fun bumpBoth(a: Item, b: Item) {
    bump(a)
    bump(b)
}

fun readBoth(a: Shape, b: Shape): Int = radius(a) + radius(b)
