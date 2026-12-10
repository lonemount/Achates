// achates-fixture
// source: jvm-spec
// feature: ArithNested
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: expression trees that mix the operations, so that stack elimination and the order of evaluation show. A
// zero divisor is allowed in the functions named *Div. The *Order functions change a local inside the expression (iinc): the left
// operand is evaluated first. Kotlin has no assignment as a value, so `orderAssign` writes the assignment as a statement.
fun tree(a: Int, b: Int, c: Int, d: Int): Int =
    (a + b) * (c - d) - (a * c) + -(b - d) * (a + c * d)

fun treeL(a: Long, b: Long, c: Long, d: Long): Long =
    (a + b) * (c - d) - (a * c) + -(b - d) * (a + c * d)

fun treeDiv(a: Int, b: Int, c: Int, d: Int): Int =
    (a + b) / (c - d) + (a * b) % (c + d or 1) - a / (b or 1)

fun treeDivL(a: Long, b: Long, c: Long, d: Long): Long =
    (a + b) / (c - d) + (a * b) % (c + d or 1L) - a / (b or 1L)

fun deep(a: Int, b: Int): Int =
    ((((a + 1) * 2 - b) * 3 + a) * 4 - ((b - 5) * (a + 6))) + (((a xor b) - (a and b)) + ((a or b) * 2))

fun mixedWidth(a: Int, b: Long, c: Int): Long =
    a * c.toLong() + b * a - (b + c) * (a - c).toLong()

fun orderPost(p: Int): Int { var x = p; return x++ * 10 + x++ }
fun orderPre(p: Int): Int { var x = p; return ++x * 10 + ++x }
fun orderMixed(p: Int): Int { var x = p; return x + x++ + x }
fun orderAssign(p: Int): Int {
    var x = p
    x = x + 1
    return x * 2 + x
}
fun orderAssignL(p: Long): Long {
    var x = p
    x = x * 3
    return x - x
}
