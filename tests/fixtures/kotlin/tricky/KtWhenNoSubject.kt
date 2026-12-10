// achates-fixture
// source: tricky-source
// feature: KtWhenNoSubject
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:when-no-subject
// method: sign
// method: classify
// method: firstTrue
// method: sideConditions
// method: asStatement
// method: signOwnLines

package tricky

// `when { cond -> … }` with no subject: an if-else chain whose conditions are any Boolean expressions, tested in order.
// Layout: kotlinc writes a `nop` for a source line that has no code of its own, such as `while (true) {` or `when {` with the first
// condition on the next line, and docs/ir-spec.md section 6 translates it as an instruction with no effect (L21: no statement, no
// block of its own). So `signOwnLines` has the natural layout and is an ACCEPT like the others, which put the first condition on
// the line of `when {` (a layout from the time when `nop` was refused).
fun sign(x: Int): Int = when { x > 0 -> 1
    x < 0 -> -1
    else -> 0
}
fun classify(a: Int, b: Int): Int = when { a == b -> 0
    a < 0 && b < 0 -> 1
    a < 0 || b < 0 -> 2
    a > b -> 3
    else -> 4
}
fun firstTrue(a: Boolean, b: Boolean, c: Boolean): Int = when { a -> 1
    b -> 2
    c -> 3
    else -> 0
}
// The conditions overlap, so the order matters; a later one is reached only when the earlier ones are false.
fun sideConditions(x: Long, y: Int): Long = when { x > 100L -> x
    y > 10 -> x + y
    x < -100L -> -x
    else -> 0L
}
fun asStatement(x: Int): Int {
    var r = 0
    when { x > 10 -> r += 1
        x > 5 -> r += 10
    }
    when { x % 2 == 0 -> r += 100
    }
    return r
}
// The natural layout: `when {` alone on its line. kotlinc writes a `nop` for that line, the first instruction of the method.
fun signOwnLines(x: Int): Int =
    when {
        x > 0 -> 1
        x < 0 -> -1
        else -> 0
    }
