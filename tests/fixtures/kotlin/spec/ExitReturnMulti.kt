// achates-fixture
// source: jvm-spec
// feature: ExitReturnMulti
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: firstNeg
// method: threeWay
// method: longMulti
// method: boolMulti
// method: inLoop
// bound: n in -5..2000
// method: inNestedLoop
// bound: n in -3..60
// method: inSwitch
// bound: x in -3..8
// method: afterWrite
// method: mixedExits
// bound: n in -3..2000

package spec

// Twin of the Java file: `ireturn` and `lreturn` from several places of one function, from `if` arms, from inside loops and from
// `when` branches. `inSwitch` has a branch that does not return (the `when` is a statement), so the code after it runs for key 2
// and for the keys that no branch has.
fun firstNeg(a: Int, b: Int): Int {
    if (a < 0) return a
    if (b < 0) return b
    return a + b
}
fun threeWay(x: Int): Int {
    if (x > 100) return 3
    if (x > 10) return 2
    if (x > 0) return 1
    return 0
}
fun longMulti(x: Long, y: Long): Long {
    if (x == y) return 0L
    if (x < y) return y - x
    return x - y + 1000000000000L
}
fun boolMulti(x: Int, y: Int): Boolean {
    if (x == y) return true
    if (x > y) return false
    return y - x < 10
}
fun inLoop(n: Int): Int {
    for (i in 0 until n) {
        if (i * i > 500) return i
    }
    return -1
}
fun inNestedLoop(n: Int): Int {
    for (i in 0 until n) {
        for (j in 0 until i) {
            if (i * j == 42) return i * 100 + j
        }
    }
    return -1
}
fun inSwitch(x: Int): Int {
    when (x) {
        0 -> return 10
        1 -> return 11
        3 -> return 13
    }
    return 99
}
fun afterWrite(x: Int): Int {
    var r = x
    if (r > 5) {
        r = r * 2
        return r
    }
    r = r + 100
    return r
}
fun mixedExits(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        s += i
        if (s > 1000) return s
    }
    if (s < 0) return -s
    return s
}
