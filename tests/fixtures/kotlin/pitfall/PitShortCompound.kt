// achates-fixture
// source: pitfall
// feature: PitShortCompound
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:narrow-cast, tricky:narrow-compound
// method: plusOneAssign
// method: plusOneCast
// method: times2
// method: incPost
// method: at32767
// method: atMin
// method: loopWrap
// bound: n in 0..120
// method: loopInc
// bound: n in 0..300

package pitfall

// Twin of the Java file; `(s + 1).toShort()` is the written-out compound, `s++` on a Short local narrows with an i2s.
fun plusOneAssign(s: Short): Short = (s + 1).toShort()

fun plusOneCast(s: Short): Short {
    val r = (s + 1).toShort()
    return r
}

fun times2(s: Short): Short = (s * 2).toShort()

fun incPost(s: Short): Short {
    var x = s
    x++
    return x
}

fun at32767(): Int {
    var s: Short = 32767
    s++
    return s.toInt()
}

fun atMin(): Int {
    var s: Short = -32768
    s--
    return s.toInt()
}

fun loopWrap(n: Int, step: Int): Int {
    var s: Short = 0
    var i = 0
    while (i < n) {
        s = (s + step).toShort()
        i++
    }
    return s.toInt()
}

fun loopInc(n: Int): Int {
    var s: Short = 0
    var i = 0
    while (i < n) {
        s++
        i++
    }
    return s.toInt()
}
