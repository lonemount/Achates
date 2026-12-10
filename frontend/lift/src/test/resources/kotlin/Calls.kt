package p

// The Kotlin counterpart of CallsTest's source (M2-T2b): top-level functions are static methods of `CallsKt`, so a call between them
// is an `invokestatic` of the same class. Chains, argument order, a dropped result (`pop` and `pop2`), a Boolean result, divisions
// around a call, a callee that throws, direct and mutual recursion, and a `tailrec` function (a loop, no call of itself).

fun g(x: Int): Int = x * 3 + 1
fun h(x: Int): Int = x - 2
fun lg(x: Long): Long = x * 5L
fun pos(x: Int): Boolean = x > 0
fun two(a: Int, b: Int): Int = a - b
fun thr(a: Int, b: Long, c: Int): Int = a + b.toInt() * c
fun div(a: Int, b: Int): Int = a / b
fun none(): Int = 7
fun lnone(): Long = 1L shl 40

fun chain(a: Int): Int = g(h(g(a)))
fun order(a: Int, b: Int): Int = two(g(a), h(b))
fun dropped(x: Int): Int { g(x); return x }
fun droppedLong(x: Long): Int { lg(x); return x.toInt() }
fun droppedBoolean(x: Int): Int { pos(x); return x }
fun longResult(x: Long): Long = lg(x) + lg(x + 1L)
fun mixed(a: Int, b: Long): Int = thr(a, b, a)
fun noArguments(a: Int): Int = a + none() + lnone().toInt()
fun boolCallee(x: Int): Int { if (pos(x)) { return 1 }; return if (pos(-x)) 2 else 3 }
fun boolOut(x: Int): Boolean = pos(x)
fun boolBoth(x: Int, y: Int): Boolean = pos(x) and !pos(y)
fun inCondition(n: Int): Int { var i = 0; while (i < (n and 15) && g(i) < n) { i++ }; return i }
fun asSelector(x: Int): Int = when (g(x)) { 1 -> 1; 4 -> 4; else -> 0 }
fun inLoopBody(n: Int): Int { var s = 0; for (i in 0 until (n and 15)) { s += g(i) }; return s }
fun divInArgument(a: Int, b: Int): Int = g(a / b)
fun callThenDivide(a: Int, b: Int): Int = g(a) / b
fun divideThenCall(a: Int, b: Int): Int = a / b + g(a)
fun longDivInArgument(a: Long, b: Long): Long = lg(a / b)
fun calleeThrows(a: Int): Int = h(div(a, 0))
fun throwOrder(a: Int, b: Int): Int = g(a) + div(a, b) + g(b)
fun twoThrows(a: Int, b: Int): Int = div(a, b) + div(b, a)
fun heldAcrossCall(a: Int, b: Int): Int { val t = a * b; return t + g(a) + t }
fun nestedArgs(a: Int, b: Int): Int = two(two(a, b), two(b, g(a)))
fun selfInArgument(a: Int): Int = g(g(g(g(a))))
fun ternaryArgument(a: Int, b: Int): Int = two(if (a > b) a else b, if (a < b) g(a) else h(b))
fun shortCircuitArgument(a: Int, b: Int): Int = g(if (a > 0 && b > 0) 1 else 0)

fun rec(n: Int): Int = if (n <= 0) 0 else 1 + rec(n - 1)
fun boundedRec(n: Int): Int = rec(n and 63)
fun fib(n: Int): Int = if (n < 2) n else fib(n - 1) + fib(n - 2)
fun boundedFib(n: Int): Int = fib(n and 15)
fun even(n: Int): Boolean = n == 0 || odd(n - 1)
fun odd(n: Int): Boolean = n != 0 && even(n - 1)
fun boundedEven(n: Int): Boolean = even(n and 63)
fun gcd(a: Int, b: Int): Int = if (b == 0) a else gcd(b, a % b)
fun boundedGcd(a: Int, b: Int): Int = gcd(a and 0xffff, b and 0xffff)
fun power(b: Long, e: Int): Long = if (e <= 0) 1L else b * power(b, e - 1)
fun boundedPower(b: Long, e: Int): Long = power(b, e and 31)

// tailrec: kotlinc writes a loop whose header is the first instruction; the function does not call itself
tailrec fun tailSum(n: Int, acc: Int): Int = if (n <= 0) acc else tailSum(n - 1, acc + n)
fun boundedTailSum(n: Int): Int = tailSum(n and 255, 0)
tailrec fun tailGcd(a: Int, b: Int): Int = if (b == 0) a else tailGcd(b, a % b)
fun callsTailGcd(a: Int, b: Int): Int = tailGcd(a and 0xffff, b and 0xffff) + g(a and 7)

// tailrec with a Boolean parameter: the lifter's entry block (the copy of a Z parameter) comes before the loop's header
tailrec fun tailFlip(p: Boolean, n: Int): Boolean = if (n <= 0 || n > 300) p else tailFlip(!p, n - 1)
