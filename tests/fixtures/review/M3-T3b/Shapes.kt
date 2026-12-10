// achates-fixture
// source: promoted:review-M3-T3b
// feature: Shapes
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:merge-paths, rule:access-paths, rule:fresh-allocations
// method: whenRows([[II)V
// method: contOuterOk([[III)V
// bound: k in -2..6
// method: loopMove([[II)V
// bound: k in -2..6
// method: whenTwo([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: contOuter([[III)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: doWhileMove([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review

// Reviewer fixture (M3-T3b, the Kotlin twins of the switch, labeled-continue and do-while shapes; kotlinc writes Intrinsics.checkNotNullParameter for every array parameter, a check.nonnull of a Ref binding). `when` over an int becomes a tableswitch or a chain of ifs: the arms bind one slot (`whenRows`) or two (`whenTwo`). `continue@outer` (The `bound` lines of M3-T4b's review, fixture-format 9.2: the loop or the recursion is driven by an `int` parameter, and at 2^31 turns the model does not answer within the differential's 2 s; the bounds keep the empty loop, a few turns and a negative count. One header line was added per bound and this comment folded by as many lines, so the methods' lines, which expected/*/*.own.txt pins, stand.)
// past an inner loop that moves fresh rows: the reborrow remade after the inner loop (`contOuterOk`) or covered
// (`contOuter`). `do { } while` with a move each pass (`doWhileMove`), and a move each pass with the write through the
// moved local before the next (`loopMove`). run.sh judges this file under --deep or with KOTLIN_LIB set.

fun whenRows(m: Array<IntArray>, k: Int) {
    val t = when (k and 3) {
        0 -> m[0]
        1 -> m[0]
        2 -> m[0]
        else -> m[0]
    }
    t[0] = k
}

fun whenTwo(m: Array<IntArray>, k: Int) {
    val t = when (k and 1) {
        0 -> m[0]
        else -> m[1]
    }
    t[0] = k
}

fun contOuterOk(m: Array<IntArray>, k: Int, c: Int) {
    outer@ for (i in 0 until k) {
        var t = m[i and 1]
        t[0] = i
        for (j in 0 until k) {
            val g = IntArray(2)
            m[j and 1] = g
            if (c == j) {
                continue@outer
            }
            g[0] = j
        }
        t = m[i and 1]
        t[1] = i
    }
}

fun contOuter(m: Array<IntArray>, k: Int, c: Int) {
    outer@ for (i in 0 until k) {
        val t = m[i and 1]
        t[0] = i
        for (j in 0 until k) {
            val g = IntArray(2)
            m[j and 1] = g
            if (c == j) {
                continue@outer
            }
            g[0] = j
        }
        t[1] = i
    }
}

fun doWhileMove(m: Array<IntArray>, k: Int) {
    var i = 0
    var t = m[0]
    do {
        t[0] = i
        t = IntArray(2)
        m[i and 1] = t
        i++
    } while (i < k)
    t[1] = k
}

fun loopMove(m: Array<IntArray>, k: Int) {
    for (i in 0 until k) {
        val g = IntArray(2)
        m[i and 1] = g
        g[0] = i
    }
}
