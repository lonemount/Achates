// achates-fixture
// source: pitfall
// feature: PitLoopCounterOverflow
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:loop-counter-overflow@int, pitfall:overflow@int
// method: sumFrom
// bound: count in -5..300
// method: countInclusive
// bound: limit in -5..300
// method: lessThanSum
// bound: start in 2147483300..2147483647, count in -5..300
// method: downFrom
// bound: count in -5..300
// method: lastValue
// bound: count in -5..300

package pitfall

// Twin of the Java file: a counter run past MAX wraps to MIN. The start value is a parameter and the number of turns is limited by
// `count` or `limit`, so the wrap is reachable and no bound hides it (`lessThanSum` bounds `start` near MAX, where the sum wraps). `lessThanSum` is a `while` (a Kotlin `for` over a range
// whose end wrapped would be empty, which is not the Java loop).
fun sumFrom(start: Int, count: Int): Int {
    var s = 0
    var i = start
    var k = 0
    while (k < count) {
        s += i
        i++
        k++
    }
    return s
}
fun countInclusive(start: Int, end: Int, limit: Int): Int {
    var c = 0
    var i = start
    while (i <= end && c < limit) {
        c++
        i++
    }
    return c * 1000 + (if (i < start) 1 else 0)
}
fun lessThanSum(start: Int, count: Int): Int {
    var c = 0
    var i = start
    while (i < start + count) {
        c++
        i++
    }
    return c
}
fun downFrom(start: Int, count: Int): Int {
    var c = 0
    var i = start
    while (c < count) {
        if (i < start) c += 100
        c++
        i--
    }
    return c
}
fun lastValue(start: Int, count: Int): Int {
    var i = start
    var k = 0
    while (k < count) {
        i++
        k++
    }
    return i
}
