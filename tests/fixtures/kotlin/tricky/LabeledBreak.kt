// achates-fixture
// source: tricky-source
// feature: LabeledBreak
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-break

package tricky

// Twin of the Java file: `break@outer` leaves two loops at once. Every loop has a constant bound, so no input needs a `bound`
// field. Kotlin has no labeled block to `break` out of, so `labeledBlock` uses a `do { … } while (false)` that `break` leaves,
// which is the nearest thing (the Java file's `blk:` block). `while (false)` and the first `break` share lines with code, or
// kotlinc writes a `nop` for them, which the lifter refuses (WhileTrueBreak, `ownLine`).
fun firstProduct(target: Int): Int {
    var found = -1
    outer@ for (i in 1 until 10) {
        for (j in 1 until 10) {
            if (i * j == target) {
                found = i * 10 + j
                break@outer
            }
        }
    }
    return found
}
fun countUntil(limit: Int): Int {
    var c = 0
    outer@ for (i in 0 until 6) {
        for (j in 0 until 6) {
            if (i + j > limit) break@outer
            c++
        }
    }
    return c
}
fun whileOuter(a: Int): Int {
    var s = 0
    var i = 0
    outer@ while (i < 8) {
        var j = 0
        while (j < 8) {
            if ((i xor j) == a) break@outer
            s += j
            j++
        }
        i++
    }
    return s * 100 + i
}
fun labeledBlock(x: Int): Int {
    var r = 0
    do { if (x > 10) break
        r = 5
        if (x < 0) break
        r = 7 } while (false)
    return r
}
fun threeDeep(t: Long): Long {
    var found = -1L
    outer@ for (i in 0 until 4) {
        for (j in 0 until 4) {
            for (k in 0 until 4) {
                if ((i * 16 + j * 4 + k).toLong() == t) {
                    found = i * 100L + j * 10 + k
                    break@outer
                }
            }
        }
    }
    return found
}
