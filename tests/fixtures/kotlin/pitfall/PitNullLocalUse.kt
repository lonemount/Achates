// achates-fixture
// source: pitfall
// feature: PitNullLocalUse
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params, pitfall:bounds-checks
// method: loadNull
// method: lengthNull
// method: storeNull
// method: divideFirst
// method: copyThenUse
// method: writeThenNull
// method: afterLoop
// bound: n in -5..2000
// method: loadNullLong
// method: loadNullByte

package pitfall

// Twin of the Java file. A null local is a nullable `IntArray?` asserted with `!!`, which kotlinc writes as
// `Intrinsics.checkNotNull` (a null test that throws NullPointerException where the `!!` stands). In `divideFirst` the `!!` comes
// after the division, as Java's null test does, so the exception is ArithmeticException for d = 0 and NullPointerException
// otherwise. (In `PitBoundsOrder` the `!!` came *before* a right side that Java would evaluate first.) `renulled` and
// `fromParamThenNull` have no twin: after `t = null` kotlinc types `t` as `Nothing?` and writes `!!` as `new
// KotlinNothingValueException; athrow`, a constructor call that the model has no rule for.
fun loadNull(): Int {
    val t: IntArray? = null
    return t!![0]
}

fun lengthNull(): Int {
    val t: IntArray? = null
    return t!!.size
}

fun storeNull(i: Int) {
    val t: IntArray? = null
    t!![i] = 1
}

fun divideFirst(d: Int): Int {
    val t: IntArray? = null
    return 100 / d + t!![0]
}

fun copyThenUse(n: Int): Int {
    var t: IntArray? = null
    val u = t
    t = IntArray(2)
    return t.size + u!!.size + n
}

fun writeThenNull(a: IntArray): Int {
    a[0] = 5
    val t: IntArray? = null
    return t!!.size
}

fun afterLoop(n: Int): Int {
    val t: IntArray? = null
    var s = 0
    var i = 0
    while (i < n) {
        s += i
        i++
    }
    return s + t!![0]
}

fun loadNullLong(i: Int): Long {
    val t: LongArray? = null
    return t!![i]
}

fun loadNullByte(): Int {
    val t: ByteArray? = null
    return t!![0].toInt()
}
