// achates-fixture
// source: promoted:review-M2-T2b
// feature: Nops
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: whileTrueFirst(I)I
// bound: #0 in -6..40
// method: whileTrueInLong(JZ)J
// bound: #0 in -6..40
// method: whenNoSubject(II)I
// method: whenMixedInLoop(II)I
// bound: #0 in -6..40
// method: whenBreakOuter(II)I
// bound: #0 in -6..40, #1 in -6..40
// method: half(I)I
// method: triple(I)I
// method: ifExpressionWithCalls(II)I
// method: repeatReturnAt(I)I
// bound: #0 in -6..40
// method: runLabeled(I)I
// method: nestedInline(I)I
// bound: #0 in -6..40
// method: continueInDoWhile(I)I
// bound: #0 in -6..40
// method: emptyThen(I)I
// bound: #0 in -6..40
// method: tailrecWithLoop(IIZ)I
// bound: #0 in -6..40, #1 in -6..40
// method: untilEmpty(II)I
// bound: #0 in -6..40, #1 in -6..40
// method: downToNegative(I)I
// bound: #0 in -6..40
// method: closedRangeEnds(I)I
// bound: #0 in 2147483600..2147483647
// method: ifThenBlankLines(I)I
// method: callThenIgnore(I)I
// method: sq(I)I
// method: usesInline(I)I
// bound: #0 in -6..40
// method: usesMaxOf(II)I
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
package review

// Reviewer fixture (M2-T2b): the layouts in which the pinned kotlinc (2.4.20, -jvm-target 21) writes a `nop` for a source line
// that has no code of its own, pushed past the builder's list: a `while (true) {` that opens the function (the nop is the first
// instruction and the loop header), one in a function of Long and Boolean parameters, `when {` without a subject, a `when` that
// mixes constants and ranges inside a loop with break and continue, `break@outer` from a `when`, an `if` expression whose arms
// call functions of the file, `repeat` with `return@repeat`, a labeled `run`, one inline call inside another, `continue` in a
// `do`/`while`, an empty `then`, `tailrec` with a loop and a Boolean parameter, empty and negative ranges, a closed range that
// ends at Int.MAX_VALUE, blank lines between `if` and its block, a call whose result is ignored, a call of the standard
// library beside a nop (refused UNKNOWN_EXTERNAL, the nop no reason), and a user's inline function called inside a loop (the
// inlined body keeps its `$i$f$sq` marker local and its lines; the function's own method is lifted too). Each lifted function is judged against the second reading (Relift2 with L21, then 7.1), Spec2's
// rules and the JVM, and the whole class against the same class with its nops taken out (tools/Nop.java strip).

fun whileTrueFirst(n: Int): Int {
    var k = n
    while (true) {
        if (k <= 0) return k
        k -= 3
    }
}

fun whileTrueInLong(n: Long, up: Boolean): Long {
    var k = n
    var acc = 0L
    while (true) {
        if (k <= 0L || acc > 1000L) break
        acc += if (up) k else -k
        k -= 7L
    }
    return acc
}

fun whenNoSubject(a: Int, b: Int): Int {
    val r = when {
        a > b -> a - b
        a == b -> 0
        else -> b - a
    }
    return r * 2
}

fun whenMixedInLoop(n: Int, m: Int): Int {
    var acc = 0
    var i = 0
    while (i < n) {
        i++
        when (i % 7) {
            0 -> continue
            1, 2 -> acc += m
            in 3..4 -> acc -= 1
            6 -> break
            else -> {
                acc += i
            }
        }
        acc += 1
    }
    return acc
}

fun whenBreakOuter(n: Int, m: Int): Int {
    var acc = 0
    outer@ for (i in 0 until n) {
        for (j in 0 until m) {
            when (i + j) {
                5 -> break@outer
                3 -> continue@outer
                else -> acc += i * j
            }
        }
        acc += 100
    }
    return acc
}

fun half(x: Int): Int = x / 2
fun triple(x: Int): Int = x * 3

fun ifExpressionWithCalls(a: Int, b: Int): Int {
    val v = if (a > b) {
        half(a)
    } else {
        triple(b)
    }
    return v + 1
}

fun repeatReturnAt(n: Int): Int {
    var acc = 0
    repeat(n) {
        if (it % 3 == 0) return@repeat
        acc += it
    }
    return acc
}

fun runLabeled(n: Int): Int {
    val r = run lbl@{
        if (n < 0) return@lbl -1
        n + 10
    }
    return r
}

fun nestedInline(n: Int): Int {
    var acc = 0
    repeat(n) { i ->
        repeat(i) { j ->
            acc += j
        }
    }
    return acc
}

fun continueInDoWhile(n: Int): Int {
    var k = n
    var acc = 0
    do {
        k--
        if (k % 2 == 0) continue
        acc += k
    } while (k > 0)
    return acc
}

fun emptyThen(n: Int): Int {
    var k = n
    if (k > 10) {
    }
    k += 1
    while (k > 0) {
        if (k == 5) {
        } else {
            k -= 2
        }
        k -= 1
    }
    return k
}

tailrec fun tailrecWithLoop(n: Int, acc: Int, odd: Boolean): Int {
    if (n <= 0) return acc
    var s = acc
    var i = 0
    while (i < n) {
        s += if (odd) i else -i
        i++
    }
    return tailrecWithLoop(n - 2, s, !odd)
}

fun untilEmpty(a: Int, b: Int): Int {
    var acc = 1
    for (i in a until b) {
        acc = acc * 2 + i
    }
    return acc
}

fun downToNegative(n: Int): Int {
    var acc = 0
    for (i in n downTo -3) {
        acc += i
    }
    return acc
}

fun closedRangeEnds(n: Int): Int {
    var acc = 0
    for (i in n..Int.MAX_VALUE) {
        acc = acc xor i
    }
    return acc
}

fun ifThenBlankLines(n: Int): Int {
    var k = n

    if (k > 3)

    {
        k = k - 1
    }

    return k
}

fun callThenIgnore(n: Int): Int {
    half(n)
    triple(n)
    return n
}

fun usesMaxOf(a: Int, b: Int): Int {
    while (true) {
        if (a > 0) return maxOf(a, b)
        return b
    }
}

inline fun sq(x: Int): Int {
    val y = x * x
    return y
}

fun usesInline(n: Int): Int {
    var acc = 0
    var i = n
    while (i > 0) {
        acc += sq(i)
        i -= 2
    }
    return acc
}
