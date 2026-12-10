// achates-fixture
// source: tricky-source
// feature: KtRangeEmpty
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:range-until, tricky:range-downto, tricky:loop-zero-iterations
// method: emptyUntil
// method: emptyDownTo
// bound: a in -1000..1000
// method: reversedBounds
// method: untilMax
// method: toMax
// method: downToMin
// method: untilMaxLong
// method: closedMax

package tricky

// Empty ranges and ranges at the ends of Int. `5 until 5`, `0 until 0` and `3 downTo 7` are empty: the body does not run. A
// range whose last element is `MAX_VALUE` must stop there and not wrap: `for (i in a..Int.MAX_VALUE)` visits `MAX_VALUE` once and
// ends, where the Java loop `for (int i = a; i <= MAX; i++)` never ends. kotlinc guards the loop with a test of the last
// element before the counter is bumped, so the counter never wraps. `a until Int.MIN_VALUE` is empty. The loops that
// reach MAX start near it, and run a few turns only. `emptyDownTo` has `a downTo a + 1`, which is not empty for `a` = MAX_VALUE
// (`a + 1` wraps to MIN_VALUE and the range has 2^32 elements), so `a` is bounded.
fun emptyUntil(a: Int): Int {
    var c = 0
    for (i in 5 until 5) c += 100
    for (i in 0 until 0) c += 100
    for (i in a until a) c += 100
    return c + a
}
fun emptyDownTo(a: Int): Int {
    var c = 0
    for (i in 3 downTo 7) c += 100
    for (i in a downTo a + 1) c += 100
    return c + a
}
fun reversedBounds(lo: Int, hi: Int): Int {
    var c = 0
    if (lo > hi) {
        for (i in lo until hi) c += 1
        for (i in lo..hi) c += 1
    }
    return c
}
fun untilMax(a: Int): Int {
    var c = 0
    for (i in a until Int.MAX_VALUE) {
        c++
        if (c > 9) break
    }
    return c
}
fun toMax(a: Int): Int {
    var c = 0
    var s = 0
    for (i in (Int.MAX_VALUE - 3)..Int.MAX_VALUE) {
        c++
        s += i - a
    }
    return c * 1000 + (s and 255)
}
fun downToMin(a: Int): Int {
    var c = 0
    for (i in (Int.MIN_VALUE + 3) downTo Int.MIN_VALUE) {
        c++
    }
    return c + a
}
fun untilMaxLong(a: Long): Int {
    var c = 0
    for (i in (Long.MAX_VALUE - 2L)..Long.MAX_VALUE) {
        c++
    }
    return c + (a and 1L).toInt()
}
// The last element is a parameter: it may be MAX_VALUE, where the loop must still end after a bounded number of turns.
fun closedMax(start: Int, end: Int): Int {
    var c = 0
    for (i in start..end) {
        c++
        if (c > 20) break
    }
    return c
}
