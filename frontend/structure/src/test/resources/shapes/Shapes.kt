package p

// Control flow as kotlinc lays it out, for the structurer's tests (M2-T2b): the Kotlin counterpart of Shapes.java. Ranges
// (`until`, `downTo`, `..`: a test before the loop and, for `..`, the condition at the bottom), `repeat` (an inline function whose body
// is copied in), `tailrec` (a jump back to offset 0), `when` on an Int (a switch, or a chain of tests when it has ranges or no
// subject), `if` as an expression, labeled `break` and `continue`, `break` and `continue` inside `when`. Every method ends on
// every argument that the tests give it (the loops are bounded by a mask or a counter), and every parameter is Int, Long or
// Boolean. Until the last section a line that holds the `{` of a `while (true)`, of a `when {` or of an inline call's lambda also
// holds the first statement or condition, so that kotlinc writes no `nop`. The last section ("nop") is laid out the natural way,
// with a `nop` for each line that has no code of its own: docs/ir-spec.md L21 translates it as no statement, and ShapesTest
// (`aNopOfKotlincIsNoStatementAndNoBlock`) compares each of those methods with the same class file with its nops taken out.

// ---- ranges: a test before the loop
fun untilLoop(n: Int): Int {
    var s = 0
    for (i in 0 until (n and 63)) {
        s += i * 3
    }
    return s
}

fun downToLoop(n: Int): Int {
    var s = 0
    for (i in (n and 63) downTo 0) {
        s += i * 3
    }
    return s
}

fun downToNegative(n: Int): Int {
    var s = 1
    for (i in 5 downTo (n and 7) - 8) {
        s = s * 3 + i
    }
    return s
}

fun untilConstant(n: Int): Int {
    var s = n
    for (i in 0 until 8) {
        s = s * 31 + i
    }
    return s
}

fun untilEmpty(n: Int): Int {
    var s = 7
    for (i in (n and 7) until 0) {
        s += i
    }
    return s
}

fun untilLong(n: Long): Long {
    var s = 0L
    for (i in 0L until (n and 31L)) {
        s += i * i
    }
    return s
}

fun downToLong(n: Long): Long {
    var s = 0L
    for (i in (n and 31L) downTo 1L) {
        s = s * 3L + i
    }
    return s
}

// ---- ranges: the condition at the bottom, for a closed range, which must not step past the last element
fun closedRange(n: Int): Int {
    var s = 0
    for (i in 0..(n and 63)) {
        s += i
    }
    return s
}

fun closedRangeToMax(n: Int): Int {
    // the last element is Int.MAX_VALUE: the loop is entered and left by the test at the bottom, not by an overflow
    var s = 0
    var c = 0
    for (i in Int.MAX_VALUE - (n and 3)..Int.MAX_VALUE) {
        s += i and 15
        c++
    }
    return s * 8 + c
}

fun closedRangeLong(n: Long): Long {
    var s = 0L
    for (i in 1L..(n and 31L)) {
        s += i
    }
    return s
}

fun closedEmpty(n: Int): Int {
    var s = 3
    for (i in 5..(n and 3)) {
        s += i
    }
    return s
}

// ---- repeat, and loops that name their variable and use it
fun repeatLoop(n: Int): Int {
    var s = 0
    repeat(n and 31) { s += it * 2 }
    return s
}

fun repeatNested(n: Int): Int {
    var s = 0
    for (j in 0 until (n and 3)) { repeat(3) { s += it + j } }
    return s
}

fun repeatLong(n: Long): Long {
    var s = 0L
    repeat((n and 15L).toInt()) { s = s * 3L + it }
    return s
}

// ---- while, do/while, while (true), break and continue
fun whileLoop(n: Int): Int {
    var s = 0
    var i = n and 63
    while (i > 0) {
        s += i
        i--
    }
    return s
}

fun doWhile(n: Int): Int {
    var s = 0
    var i = n and 31
    do {
        s += i
        i--
    } while (i > 0)
    return s
}

fun whileTrue(n: Int): Int {
    var s = 0
    var i = 0
    while (true) { s += i
        i++
        if (i > (n and 15)) {
            break
        }
    }
    return s
}

fun whileTrueReturn(n: Int): Int {
    var i = 0
    while (true) { if ((i + 3) > (n and 63)) return i
        i += 3
    }
}

fun breakContinue(n: Int): Int {
    var s = 0
    for (i in 0 until 40) {
        if ((i and 1) == 0) {
            continue
        }
        if (i > (n and 31)) {
            break
        }
        s += i
    }
    return s
}

fun doContinue(n: Int): Int {
    var i = 0
    var s = 0
    do {
        i++
        if ((i and 1) == 1) {
            continue
        }
        s += i
    } while (i < (n and 31))
    return s
}

fun labeledBreak(n: Int): Int {
    var s = 0
    outer@ for (i in 0 until 10) {
        for (j in 0 until 10) {
            if (i * j > (n and 63)) {
                break@outer
            }
            s += i + j
        }
    }
    return s
}

fun labeledContinue(n: Int): Int {
    var s = 0
    outer@ for (i in 0 until 10) {
        for (j in 0 until 10) {
            if (j > (n and 7)) {
                continue@outer
            }
            s += i * j
        }
    }
    return s
}

fun returnInNested(n: Int): Int {
    for (i in 0 until 10) {
        for (j in 0 until 10) {
            if (i * j == (n and 31)) {
                return i * 100 + j
            }
        }
    }
    return -1
}

fun twoExits(n: Int): Int {
    var i = 0
    var s = 0
    while (i < 50) {
        if (i == (n and 15)) {
            break
        }
        if (s > 200) {
            return -s
        }
        s += i * 7
        i++
    }
    return s + i
}

fun threeExitsAndContinue(a: Int, b: Int): Int {
    var s = 0
    for (i in 0 until 30) {
        if (i == (a and 31)) {
            return s
        }
        if ((i xor b) % 5 == 0) {
            continue
        }
        if (s > 1000) {
            break
        }
        s += i * (b and 7)
    }
    return -s
}

fun collatz(n: Int): Int {
    var steps = 0
    var x = (n and 255) + 1
    while (x != 1 && steps < 300) {
        if ((x and 1) == 0) {
            x /= 2
        } else {
            x = 3 * x + 1
        }
        steps++
    }
    return steps
}

fun gcd(a: Int, b: Int): Int {
    var x = a and 1023
    var y = b and 1023
    while (y != 0) {
        val t = x % y
        x = y
        y = t
    }
    return x
}

// ---- tailrec: a loop whose header is the first instruction of the method
tailrec fun sumTo(n: Int, acc: Int): Int = if (n <= 0 || n > 300) acc else sumTo(n - 1, acc + n)

tailrec fun gcdRec(a: Int, b: Int): Int = if (b == 0) a else gcdRec(b, a % b)

tailrec fun collatzSteps(n: Int, steps: Int): Int =
    if (n <= 1 || steps > 300) steps else if (n % 2 == 0) collatzSteps(n / 2, steps + 1) else collatzSteps(3 * n + 1, steps + 1)

tailrec fun lastDigit(x: Long): Int =
    if (x < 10L && x > -10L) (if (x < 0L) (-x).toInt() else x.toInt()) else lastDigit(x / 10L)

tailrec fun swapping(a: Int, b: Int, k: Int): Int = if (k <= 0 || k > 300) a * 31 + b else swapping(b, a + b, k - 1)

// ---- values that meet at a join: `if` as an expression, short circuits
fun ternary(a: Int, b: Int): Int = if (a > b) (if (a > 0) a else -a) else (if (b > 0) b else -b)

fun nestedTernary(a: Int): Int = if (a < 0) -1 else if (a == 0) 0 else if (a < 10) 1 else if (a < 100) 2 else 3

fun shortCircuit(a: Int, b: Int): Boolean = (a > 0 && b > 0) || (a < 0 && b < 0)

fun shortCircuitIf(a: Int, b: Int, c: Int): Int {
    if (a > 0 && (b > 0 || c > 0) && !(b == c)) {
        return 1
    }
    return if (a > b || b > c) 2 else 3
}

fun boolMix(p: Boolean, q: Boolean, a: Int): Boolean = (p xor q) or ((a > 3) and p)

fun boolValue(a: Int, b: Int): Int {
    val big = a > 100
    val neg = b < 0
    return if (big && neg) 1 else if (big || neg) 2 else 3
}

fun ternaryInLoop(n: Int): Int {
    var s = 0
    for (i in 0 until 20) {
        s += if ((i and 1) == 0) i else (if (s > n) -1 else 1)
    }
    return s
}

fun ifAsStatementValue(a: Int): Int {
    val r = if (a > 5) { val t = a * 2; t + 1 } else a - 1
    return r + a
}

// ---- when on an Int: a switch for constants, a chain of tests for ranges or no subject
fun denseWhen(a: Int): Int =
    when (a) {
        0 -> 10
        1 -> 11
        2 -> 12
        3 -> 13
        4 -> 14
        else -> -1
    }

fun sparseWhen(a: Int): Int =
    when (a) {
        -100 -> 1
        7 -> 2
        1000 -> 3
        100000 -> 4
        else -> 0
    }

fun sharedArms(a: Int): Int =
    when (a and 15) {
        0, 1, 2 -> 5
        3 -> a * 2 + 1
        4, 5 -> a
        6, 7, 8, 9 -> 6
        else -> -a
    }

fun whenStatement(a: Int): Int {
    var r = 0
    when (a and 7) {
        1 -> r = 11
        2 -> r = 22
        3 -> r = 33
    }
    return r
}

fun whenNoElseValue(a: Int): Int {
    var r = a
    when (a and 3) {
        0 -> r += 1
        1 -> r += 2
    }
    return r
}

fun whenRanges(a: Int): Int =
    when (a) {
        in 0..9 -> 1
        in 10..99 -> 2
        in 100..999 -> 3
        in -9..-1 -> 4
        else -> 5
    }

fun whenNoSubject(a: Int, b: Int): Int = when { a < 0 -> -1
    a == b -> 0
    a > 100 && b > 100 -> 100
    b < 0 || a < b -> 1
    else -> 2
}

fun whenMixed(a: Int): Int =
    when (a) {
        1, 2, 3 -> 1
        in 4..9 -> 2
        20 -> 3
        else -> if (a < 0) -1 else 0
    }

fun whenNested(a: Int, b: Int): Int =
    when (a and 3) {
        0 -> when (b and 3) { 0 -> 1; 1 -> 2; else -> 3 }
        1 -> when (b and 1) { 0 -> 4; else -> 5 }
        2 -> 6
        else -> -1
    }

fun whenInLoop(n: Int): Int {
    var s = 0
    for (i in 0 until 20) {
        when ((i + n) and 7) {
            0 -> continue
            1 -> s += 1
            2 -> s += 2
            3 -> s += 3
            7 -> return s
            else -> s += 100
        }
        s++
    }
    return s
}

fun whenBreakInLoop(n: Int): Int {
    var s = 0
    var i = 0
    while (i < 30) {
        when ((i + n) and 7) {
            0 -> break
            1, 2 -> s += 2
            else -> s += 7
        }
        i++
    }
    return s * 100 + i
}

fun loopInWhen(a: Int, n: Int): Int {
    var s = 0
    when (a and 3) {
        0 -> for (i in 0 until (n and 7)) { s += i }
        1 -> { while (s < (n and 31)) { s += 3 }; s += 1000 }
        2 -> s += 1000
        else -> s = -1
    }
    return s
}

fun whenLong(a: Int): Long =
    when (a and 3) {
        0 -> 1L
        1 -> 4294967296L
        2 -> -1L
        else -> Long.MIN_VALUE
    }

// ---- early returns and plain sequences
fun guards(a: Int, b: Int): Int {
    if (a < 0) {
        return -1
    }
    if (b < 0) {
        return -2
    }
    if (a == b) {
        return 0
    }
    if (a > 100) {
        return 100
    }
    return a + b
}

fun nestedIfs(a: Int, b: Int): Int {
    val r = if (a > 0) {
        if (b > 0) 1 else 2
    } else {
        if (b > 0) 3 else 4
    }
    return r * 10 + (if (a > b) 1 else 0)
}

fun longIfElse(a: Int): Int {
    val r: Int
    if (a == 0) {
        r = 5
    } else if (a == 1) {
        r = 6
    } else if (a == 2) {
        r = 7
    } else if (a < 0) {
        r = 8
    } else if (a > 1000) {
        r = 9
    } else {
        r = 10
    }
    return r
}

// ---- divisions around branches and in loops (V-DIV-1 across the structure)
fun divInLoop(a: Int, b: Int): Int {
    var s = 0
    for (i in 1 until 6) {
        s += a / (b + i - 3)
    }
    return s
}

fun divInBranch(a: Int, b: Int): Int {
    if (b != 0 && a / b > 1) {
        return a / b
    }
    return if (b == 0) 0 else a % b
}

fun divInWhenSubject(a: Int, b: Int): Int =
    when (a / (b or 1)) {
        0 -> 7
        1 -> a % (b or 1)
        else -> -1
    }

// ---- long
fun longLoop(n: Long): Long {
    var s = 0L
    var i = 0L
    while (i < (n and 31L)) {
        s += i * i
        i++
    }
    return s
}

fun longCmp(a: Long, b: Long): Int =
    if (a < b) -1 else if (a == b) 0 else 1

fun longBranches(a: Long, b: Int): Long {
    var x = a
    var r = 0L
    while (x != 0L && r < 100L) {
        x = x ushr ((b and 7) + 1)
        r += if (x > 100L) 3L else 1L
    }
    return r
}

fun longWhen(a: Long): Int =
    when { a < -5L -> 0
        a == 0L -> 1
        a > 4294967296L -> 2
        else -> 3
    }

// ---- nop: lines that have no code of their own (docs/ir-spec.md L21)
fun nopWhileTrue(n: Int): Int {
    var s = 0
    var i = 0
    while (true) {
        s += i
        i++
        if (i > (n and 15)) {
            break
        }
    }
    return s
}

fun nopWhenNoSubject(a: Int, b: Int): Int = when {
    a < 0 -> -1
    a == b -> 0
    else -> 1
}

fun nopContinueAlone(n: Int): Int {
    var s = 0
    for (i in 0 until (n and 7)) {
        if (i == 3) {
            s += 2
        }
        continue
    }
    return s
}

fun nopDoWhileFalse(n: Int): Int {
    var s = 0
    do {
        s += n
    } while (false)
    return s
}

fun nopInlineInInline(n: Int): Int {
    var s = 0
    repeat(3) { a ->
        repeat(2) { b -> s += a * b + n }
    }
    return s
}

// a `while (true)` and a `when {` of their own, nested, with a labeled `break` and a `continue` alone
fun nopNested(n: Int): Int {
    var s = 0
    var i = 0
    outer@ while (true) {
        i++
        if (i > 4) {
            break
        }
        var j = 0
        while (true) {
            j++
            when {
                j > (n and 3) -> {
                    break
                }
                (i + j) % 3 == 0 -> {
                    s += i
                    continue
                }
                i > 3 -> {
                    break@outer
                }
                else -> {
                    s += j
                }
            }
        }
    }
    return s
}

// the nop is the target of a jump, the first instruction of the loop's header, and falls into the next block with a value on the stack
fun nopInExpression(a: Int, b: Int): Int {
    var s = 0
    for (i in 0 until (a and 7)) {
        s += if (i > b) {
            1
        } else {
            2
        }
        continue
    }
    return s
}
