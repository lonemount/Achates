package p

// The layouts in which kotlinc writes a `nop` (M2-T2b), found by compiling code in the natural style and by the random Kotlin
// generator of frontend/structure. docs/ir-spec.md L21 translates a `nop` as no statement, so the lifter lifts each method below
// and its statements are those of the same method with the nops taken out (OtherCompilersTest, `everyLayoutInWhichKotlincWritesANopIsLifted…`).
// kotlinc writes it for a source line that has no code of its own, to keep the line in the table: a `{` that opens a loop or a `when`
// alone on its line, the closing line of an inline lambda, a `break` or `continue` that nothing needs, and a branch that it folds away.
// The same logic written so that every line has code (frontend/structure `Shapes.kt`) has none.

// `while (true) {` with the body on the next lines
fun whileTrueOwnLine(n: Int): Int {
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

// `when {` with no subject, and a `when` that is only its `else`
fun whenNoSubjectOwnLines(a: Int, b: Int): Int = when {
    a < 0 -> -1
    a == b -> 0
    else -> 1
}

fun whenOnlyElse(a: Int): Int {
    when (a) {
        else -> return a + 1
    }
}

// the end of an inline lambda: `run` with a label, `repeat` over several lines, an inline call inside an inline call
fun labeledBlock(n: Int): Int {
    var s = 1
    run found@{
        for (i in 0 until 8) {
            if (i * i == (n and 63)) {
                s = i
                return@found
            }
        }
        s = -1
    }
    return s * 2
}

fun repeatTwoLines(n: Int): Int {
    var s = 0
    repeat(3) {
        s += it + n
    }
    return s
}

fun nestedInline(n: Int): Int {
    var s = 0
    repeat(3) { a ->
        repeat(2) { b -> s += a * b + n }
    }
    return s
}

inline fun twice(x: Int) = x * 2 + 1

fun callsInline(n: Int): Int = twice(twice(n))

// a `continue` or `break` that is the last statement of its loop body, or that does not skip anything
fun continueFirst(n: Int): Int {
    var s = 0
    for (i in 0 until 5) {
        continue
    }
    return s + n
}

fun continueLast(n: Int): Int {
    var s = 0
    for (i in 0 until 5) {
        s += i + n
        continue
    }
    return s
}

fun continueAfterIfBlock(n: Int): Int {
    var s = 0
    for (i in 0 until 5) {
        if (i == n) {
            s += 3
        }
        continue
    }
    return s
}

fun breakFirstInWhile(n: Int): Int {
    var s = 0
    while (s < 100 + n) {
        break
    }
    return s
}

fun breakLabeledAfterStatement(n: Int): Int {
    var s = 0
    outer@ for (i in 0 until 5) {
        for (j in 0 until 5) {
            s += i + n
            break@outer
        }
    }
    return s
}

// a test or a `when` that kotlinc can fold, and so drops a branch
fun constantWhen(n: Int): Int {
    var s = n
    when (0 and 7) {
        0 -> s = 1
        else -> s = 2
    }
    return s
}

fun constantIf(n: Int): Int {
    var s = n
    if (5 < 3) {
        s = 1
    }
    return s
}

fun constantVariableIf(n: Int): Int {
    var s = n
    var never = false
    if (never) {
        s = 1
    }
    return s
}

// a `do`/`while (false)` on its own line
fun doWhileFalse(n: Int): Int {
    var s = 0
    do {
        s += n
    } while (false)
    return s
}
