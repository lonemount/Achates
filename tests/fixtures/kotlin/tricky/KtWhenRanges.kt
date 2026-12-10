// achates-fixture
// source: tricky-source
// feature: KtWhenRanges
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:when-ranges
// method: bucket
// method: grade
// method: inOut
// method: mixedBranches
// method: longRange
// method: atEnds
// method: subjectUsed

package tricky

// `when` with range branches: `in 1..5` is the test `1 <= x && x <= 5`, which kotlinc writes as two comparisons of the
// subject (no `IntRange` object for a literal range), so the code is an if-chain, not a switch. `!in` negates the test.
// Ranges and constants mix in one `when`; the first branch that matches wins, so overlapping ranges are tested in order.
fun bucket(x: Int): Int =
    when (x) {
        in 1..5 -> 1
        in 6..10 -> 2
        in 11..100 -> 3
        else -> 0
    }
// (A `when` with no subject has its first condition on the line of `when {`: see KtWhenNoSubject for the `nop` that kotlinc writes otherwise.)
fun grade(score: Int): Int = when { score >= 90 -> 4
    score >= 80 -> 3
    score >= 70 -> 2
    score >= 60 -> 1
    else -> 0
}
fun inOut(x: Int): Int =
    when (x) {
        !in 0..9 -> -1
        in 0..4 -> 0
        else -> 1
    }
fun mixedBranches(x: Int): Int =
    when (x) {
        0 -> 100
        in 1..3 -> 200
        7 -> 300
        in -5..-1 -> 400
        else -> 0
    }
fun longRange(x: Long): Int =
    when (x) {
        in 0L..9L -> 1
        in 10L..4294967296L -> 2
        else -> 3
    }
// A range at the ends of Int: `in 0..Int.MAX_VALUE` is `x >= 0`, and `in Int.MIN_VALUE..-1` is `x < 0`; the tests must not
// compute `hi + 1` in Int.
fun atEnds(x: Int): Int =
    when (x) {
        in Int.MIN_VALUE..-1 -> -1
        in 0..Int.MAX_VALUE -> 1
        else -> 0
    }
fun subjectUsed(x: Int): Int {
    val r = when (val y = x * 2) {
        in 0..9 -> y
        in 10..19 -> y - 10
        else -> -y
    }
    return r + 1
}
