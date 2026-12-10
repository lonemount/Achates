// achates-fixture
// source: tricky-source
// feature: RecursionMutualParity
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual
// method: isEven(I)Z
// bound: n in 0..1023
// method: isOdd(I)Z
// bound: n in 0..1023
// method: cycle0(I)I
// bound: n in -3..300
// method: cycle1(I)I
// bound: n in -3..300
// method: cycle2(I)I
// bound: n in -3..300

package tricky

// Twin of the Java file: `isEven` and `isOdd` call each other, and three functions form a cycle of three.
fun isEven(n: Int): Boolean {
    if (n == 0) return true
    return isOdd(n - 1)
}

fun isOdd(n: Int): Boolean {
    if (n == 0) return false
    return isEven(n - 1)
}

fun cycle0(n: Int): Int {
    if (n <= 0) return 0
    return 1 + cycle1(n - 1)
}

fun cycle1(n: Int): Int {
    if (n <= 0) return 10
    return 20 + cycle2(n - 1)
}

fun cycle2(n: Int): Int {
    if (n <= 0) return 100
    return 300 + cycle0(n - 1)
}
