// achates-fixture
// source: tricky-source
// feature: LoopInfiniteBounded
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:loop-return-exit
// method: countBits
// method: searchDown
// bound: n in 0..3000
// method: firstBitSet
// method: gcdLoop
// method: lastSet

package tricky

// Twin of the Java file. Loops with no test whose only exit is a `return` in the body: `while (true)` (Kotlin has no
// `for (;;)`). The function has no code after the loop, so the loop is the end of the function. Each loop ends after a bounded
// number of turns for every input, except `searchDown`, which counts down from the bounded `n`.
// Layout: kotlinc writes a `nop` for a `while (true) {` line that has no code of its own, and docs/ir-spec.md section 6 refuses
// `nop`, so the first test of each loop shares the line (see WhileTrueBreak, `ownLine`).
fun countBits(x: Int): Int {
    var y = x
    var c = 0
    while (true) { if (y == 0) return c
        c++
        y = y and (y - 1)
    }
}
fun searchDown(n: Int): Int {
    var i = n
    while (true) { if (i <= 0) return n - i
        i -= 5
    }
}
fun firstBitSet(x: Int): Int {
    var i = 0
    while (true) { if (((x ushr i) and 1) != 0) return i
        if (i == 31) return -1
        i++
    }
}
fun gcdLoop(a: Int, b: Int): Int {
    var x = a
    var y = b
    while (true) { if (y == 0) return x
        val t = x % y
        x = y
        y = t
    }
}
fun lastSet(x: Long): Long {
    var i = 63
    while (true) { if (i < 0) return -1L
        if (((x shr i) and 1L) != 0L) return i.toLong()
        i--
    }
}
