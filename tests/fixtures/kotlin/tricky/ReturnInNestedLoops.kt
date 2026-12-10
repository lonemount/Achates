// achates-fixture
// source: tricky-source
// feature: ReturnInNestedLoops
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:return-in-nested-loops

package tricky

// Twin of the Java file: `return` from inside two and three nested loops, from inside a `while` nested in a `while`, with a
// long result. The function has several exits and the code after the loops is reached only when no return fired.
fun findFirst(target: Int): Int {
    for (i in 0 until 10) {
        for (j in 0 until 10) {
            if (i * j + i == target) return i * 10 + j
        }
    }
    return -1
}
fun threeDeep(t: Int): Int {
    for (i in 0 until 5) {
        for (j in 0 until 5) {
            for (k in 0 until 5) {
                if (i * 25 + j * 5 + k == t) return i + j + k
            }
        }
    }
    return -1
}
fun whileInWhile(a: Int): Int {
    var i = 0
    while (i < 50) {
        var j = i
        while (j > 0) {
            if (j * i == a) return j
            j--
        }
        i++
    }
    return 0
}
fun longResult(t: Long): Long {
    for (i in 0 until 8) {
        for (j in 0 until 8) {
            if (i.toLong() * j == t) return (i.toLong() shl 32) or j.toLong()
        }
    }
    return t
}
