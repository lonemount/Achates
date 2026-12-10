// achates-fixture
// source: ownership-rule
// feature: OwnCalleeAccepted
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: twice
// method: callsTwice
// method: lenOfNew
// bound: n in -3..40
// method: callsLenOfNew
// bound: n in -3..40
// method: isEven
// bound: n in 0..60
// method: isOdd
// bound: n in 0..60

package ownership

// Twin of the Java file: calls of methods that have a model, one with an array of its own inside, and a cycle of two.
fun twice(x: Int): Int = x * 2

fun callsTwice(x: Int): Int = twice(x) + 1

fun lenOfNew(n: Int): Int {
    val t = IntArray(n)
    t[0] = n
    return t.size + t[0]
}

fun callsLenOfNew(n: Int): Int = lenOfNew(n) + lenOfNew(n + 1)

fun isEven(n: Int): Int = if (n == 0) 1 else isOdd(n - 1)

fun isOdd(n: Int): Int = if (n == 0) 0 else isEven(n - 1)
