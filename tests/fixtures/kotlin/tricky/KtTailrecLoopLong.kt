// achates-fixture
// source: tricky-source
// feature: KtTailrecLoopLong
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:tailrec
// method: digitRoot
// method: countDownLong
// bound: n in -5..3000
// method: mixedSlots
// bound: n in -5..3000
// method: shrinkAndStep
// bound: n in -5..3000

package tricky

// `tailrec fun` with a loop of its own in the body and a `Long` among the parameters. kotlinc writes the tail call as an
// overwrite of the parameters and a `goto` to the start of the function. With a loop in the body the loop's header is not the
// first block, and the first block is a jump target of the tail call as well, so the function has two back edges: the loop's
// and the tail call's. A `Long` takes two local slots, so the parameters that follow it sit at slot 2 or 3, and the tail call
// stores them in the order that kotlinc picks.
// `digitRoot` ends for every `Long`: the digit sum has at most 19 digits, so it is smaller than the number until it has one digit.
tailrec fun digitRoot(x: Long): Long {
    var s = 0L
    var y = x
    while (y != 0L) {
        s += y % 10L
        y /= 10L
    }
    return if (s < 10L && s > -10L) s else digitRoot(s)
}
tailrec fun countDownLong(n: Long, acc: Long): Long {
    var k = n
    var s = acc
    while (k > 100L) {
        s += k % 7L
        k /= 10L
    }
    return if (n <= 0L) s + k else countDownLong(n - 1L, s + k)
}
tailrec fun mixedSlots(a: Long, n: Int, b: Long, acc: Int): Long {
    var t = 0
    while (t < 3) {
        t++
    }
    return if (n <= 0) a + b + acc + t else mixedSlots(b, n - 1, a + 1L, acc + t)
}
tailrec fun shrinkAndStep(n: Long, steps: Int): Int {
    var m = n
    var k = 0
    while (m > 1000L && k < 4) {
        m /= 2L
        k++
    }
    return if (m <= 0L) steps + k else shrinkAndStep(m - 1L, steps + 1 + k)
}
