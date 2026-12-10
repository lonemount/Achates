// achates-fixture
// source: tricky-source
// feature: KtTailrec
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:tailrec
// method: sumTo
// bound: n in -5..3000
// method: gcd
// method: power
// bound: e in -3..40
// method: collatzSteps
// bound: n in -3..3000
// method: lastDigit

package tricky

// `tailrec fun`: a function whose recursive call is its last act. kotlinc turns the call into a jump back to the start of the
// function (the parameters are overwritten, then `goto`): the bytecode has a loop and no `invokestatic` of the function
// itself. The functions that count down from `n` are bounded; the others end for every input.
tailrec fun sumTo(n: Int, acc: Int): Int =
    if (n <= 0) acc else sumTo(n - 1, acc + n)
tailrec fun gcd(a: Int, b: Int): Int =
    if (b == 0) a else gcd(b, a % b)
tailrec fun power(base: Int, e: Int, acc: Int): Int =
    if (e <= 0) acc else power(base, e - 1, acc * base)
tailrec fun collatzSteps(n: Int, steps: Int): Int =
    if (n <= 1) steps else if (n % 2 == 0) collatzSteps(n / 2, steps + 1) else collatzSteps(3 * n + 1, steps + 1)
tailrec fun lastDigit(x: Long): Int =
    if (x < 10L && x > -10L) (if (x < 0L) (-x).toInt() else x.toInt()) else lastDigit(x / 10L)
