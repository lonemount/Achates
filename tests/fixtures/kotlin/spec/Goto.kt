// achates-fixture
// source: jvm-spec
// feature: Goto
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: breakOut
// bound: n in -5..2000
// method: backEdge
// bound: n in -5..2000
// method: skipElse
// method: jumpOverChain
// method: nestedGoto
// bound: n in -5..2000
// method: longLoop
// bound: n in -5..2000

package spec

// Twin of the Java file: `goto` in a `while (true)` with `break` (a back edge and an exit), in a counted loop, over an `else`
// arm, and at the end of each arm of an `else if` chain. Layout: the first statement of a `while (true)` shares its line, so that
// kotlinc writes no `nop` (see `tests/fixtures/CATALOG.md`, "Notes on the M2-F2 files"). The loops that count to `n` are bounded.
fun breakOut(n: Int): Int {
    var i = 0
    var s = 0
    while (true) { if (i >= n) break
        s += i * 2 + 1
        i++
    }
    return s
}
fun backEdge(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        s = s xor i
        s += 3
    }
    return s
}
fun skipElse(x: Int): Int {
    val r: Int
    if (x > 0) {
        r = x * 2
    } else {
        r = -x
    }
    return r + 1
}
fun jumpOverChain(x: Int): Int {
    val r: Int
    if (x < -10) r = 1
    else if (x < 0) r = 2
    else if (x == 0) r = 3
    else if (x < 10) r = 4
    else r = 5
    return r * 100 + x
}
fun nestedGoto(n: Int, k: Int): Int {
    var s = 0
    var i = 0
    while (true) { if (i >= n) break
        if (i % k == 0) {
            s += 10
        } else {
            s += 1
        }
        i++
    }
    return s
}
fun longLoop(n: Int): Long {
    var s = 0L
    var i = 0
    while (true) { if (i >= n) break
        s += i.toLong() * i
        i++
    }
    return s
}
