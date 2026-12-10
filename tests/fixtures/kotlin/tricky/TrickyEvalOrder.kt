// achates-fixture
// source: tricky-source
// feature: TrickyEvalOrder
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:eval-order, pitfall:bounds-checks

package tricky

// Twin of the Java file. Kotlin has no assignment expression, so a side effect inside an operand is written as an inline
// `run { ...; value }` (inlined by kotlinc: no call remains) and a parameter is copied into a `var`. The order is the same,
// left to right, and `a[j] = e` evaluates `j` before `e`; `x++` and `++x` are expressions in Kotlin too.
fun assignIndex(a: IntArray, i: Int): Int {
    var j = i
    a[j] = run { j = 2; 2 }
    return j
}

fun indexThenRhs(a: IntArray, i: Int): Int {
    var j = i
    a[j] = a[run { j = 1; j }] + j
    return j
}

fun postPost(i: Int): Int {
    var x = i
    return x++ - x++
}

fun prePost(i: Int): Int {
    var x = i
    return ++x * 10 + x++
}

fun plusAssignOrder(i: Int): Int {
    var x = i
    x += x++ + ++x
    return x
}

fun assignInOperand(i: Int): Int {
    var x = i
    return x + run { x = 3; x } + x
}

fun assignThenUse(i: Int): Int {
    var x = i
    return run { x = 3; x } + x
}

fun selfAssign(i: Int): Int {
    var x = i
    x = x++
    return x
}

fun chain(a: Int, b: Int): Int {
    var x = a
    var y = b
    val c: Int
    y = x + 1
    x = y
    c = x
    return x * 100 + y * 10 + c
}

fun compoundArray(a: IntArray, i: Int): Int {
    a[i] += run { a[i] = 3; 3 }
    return a[i]
}

fun compoundIndexInc(a: IntArray, i: Int): Int {
    var j = i
    a[j++] += 10
    return j
}

fun longOrder(v: Long): Long {
    var x = v
    return x++ + x
}

fun xorChain(a: IntArray, i: Int, j: Int) {
    a[i] = a[i] xor run { a[j] = a[j] xor run { a[i] = a[i] xor a[j]; a[i] }; a[j] }
}
