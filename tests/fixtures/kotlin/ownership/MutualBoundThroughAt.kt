// achates-fixture
// source: ownership-rule
// feature: MutualBoundThroughAt
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: f0(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x0 in -50..50, len(a) in 8..12, elem(a) in -9..9
// method: mid(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9
// method: entry(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9

package ownership

// A call cycle of 3 methods, each holding 58 array reads; `mid` calls a member and `entry` calls `mid` (outside the cycle).
fun f0(n: Int, x0: Int, a: IntArray): Int {
    if (n <= 0) return x0
    var x = x0
    x = x + a[(x and 7)] + 1
    x = x + a[(x and 7)] + 2
    x = x + a[(x and 7)] + 3
    x = x + a[(x and 7)] + 4
    x = x + a[(x and 7)] + 5
    x = x + a[(x and 7)] + 6
    x = x + a[(x and 7)] + 7
    x = x + a[(x and 7)] + 8
    x = x + a[(x and 7)] + 9
    x = x + a[(x and 7)] + 10
    x = x + a[(x and 7)] + 11
    x = x + a[(x and 7)] + 12
    x = x + a[(x and 7)] + 13
    x = x + a[(x and 7)] + 14
    x = x + a[(x and 7)] + 15
    x = x + a[(x and 7)] + 16
    x = x + a[(x and 7)] + 17
    x = x + a[(x and 7)] + 18
    x = x + a[(x and 7)] + 19
    x = x + a[(x and 7)] + 20
    x = x + a[(x and 7)] + 21
    x = x + a[(x and 7)] + 22
    x = x + a[(x and 7)] + 23
    x = x + a[(x and 7)] + 24
    x = x + a[(x and 7)] + 25
    x = x + a[(x and 7)] + 26
    x = x + a[(x and 7)] + 27
    x = x + a[(x and 7)] + 28
    x = x + a[(x and 7)] + 29
    x = x + a[(x and 7)] + 30
    x = x + a[(x and 7)] + 31
    x = x + a[(x and 7)] + 32
    x = x + a[(x and 7)] + 33
    x = x + a[(x and 7)] + 34
    x = x + a[(x and 7)] + 35
    x = x + a[(x and 7)] + 36
    x = x + a[(x and 7)] + 37
    x = x + a[(x and 7)] + 38
    x = x + a[(x and 7)] + 39
    x = x + a[(x and 7)] + 40
    x = x + a[(x and 7)] + 41
    x = x + a[(x and 7)] + 42
    x = x + a[(x and 7)] + 43
    x = x + a[(x and 7)] + 44
    x = x + a[(x and 7)] + 45
    x = x + a[(x and 7)] + 46
    x = x + a[(x and 7)] + 47
    x = x + a[(x and 7)] + 48
    x = x + a[(x and 7)] + 49
    x = x + a[(x and 7)] + 50
    x = x + a[(x and 7)] + 1
    x = x + a[(x and 7)] + 2
    x = x + a[(x and 7)] + 3
    x = x + a[(x and 7)] + 4
    x = x + a[(x and 7)] + 5
    x = x + a[(x and 7)] + 6
    x = x + a[(x and 7)] + 7
    x = x + a[(x and 7)] + 8
    return f1(n - 1, x, a)
}

fun f1(n: Int, x0: Int, a: IntArray): Int {
    if (n <= 0) return x0
    var x = x0
    x = x + a[(x and 7)] + 2
    x = x + a[(x and 7)] + 3
    x = x + a[(x and 7)] + 4
    x = x + a[(x and 7)] + 5
    x = x + a[(x and 7)] + 6
    x = x + a[(x and 7)] + 7
    x = x + a[(x and 7)] + 8
    x = x + a[(x and 7)] + 9
    x = x + a[(x and 7)] + 10
    x = x + a[(x and 7)] + 11
    x = x + a[(x and 7)] + 12
    x = x + a[(x and 7)] + 13
    x = x + a[(x and 7)] + 14
    x = x + a[(x and 7)] + 15
    x = x + a[(x and 7)] + 16
    x = x + a[(x and 7)] + 17
    x = x + a[(x and 7)] + 18
    x = x + a[(x and 7)] + 19
    x = x + a[(x and 7)] + 20
    x = x + a[(x and 7)] + 21
    x = x + a[(x and 7)] + 22
    x = x + a[(x and 7)] + 23
    x = x + a[(x and 7)] + 24
    x = x + a[(x and 7)] + 25
    x = x + a[(x and 7)] + 26
    x = x + a[(x and 7)] + 27
    x = x + a[(x and 7)] + 28
    x = x + a[(x and 7)] + 29
    x = x + a[(x and 7)] + 30
    x = x + a[(x and 7)] + 31
    x = x + a[(x and 7)] + 32
    x = x + a[(x and 7)] + 33
    x = x + a[(x and 7)] + 34
    x = x + a[(x and 7)] + 35
    x = x + a[(x and 7)] + 36
    x = x + a[(x and 7)] + 37
    x = x + a[(x and 7)] + 38
    x = x + a[(x and 7)] + 39
    x = x + a[(x and 7)] + 40
    x = x + a[(x and 7)] + 41
    x = x + a[(x and 7)] + 42
    x = x + a[(x and 7)] + 43
    x = x + a[(x and 7)] + 44
    x = x + a[(x and 7)] + 45
    x = x + a[(x and 7)] + 46
    x = x + a[(x and 7)] + 47
    x = x + a[(x and 7)] + 48
    x = x + a[(x and 7)] + 49
    x = x + a[(x and 7)] + 50
    x = x + a[(x and 7)] + 1
    x = x + a[(x and 7)] + 2
    x = x + a[(x and 7)] + 3
    x = x + a[(x and 7)] + 4
    x = x + a[(x and 7)] + 5
    x = x + a[(x and 7)] + 6
    x = x + a[(x and 7)] + 7
    x = x + a[(x and 7)] + 8
    x = x + a[(x and 7)] + 9
    return f2(n - 1, x, a)
}

fun f2(n: Int, x0: Int, a: IntArray): Int {
    if (n <= 0) return x0
    var x = x0
    x = x + a[(x and 7)] + 3
    x = x + a[(x and 7)] + 4
    x = x + a[(x and 7)] + 5
    x = x + a[(x and 7)] + 6
    x = x + a[(x and 7)] + 7
    x = x + a[(x and 7)] + 8
    x = x + a[(x and 7)] + 9
    x = x + a[(x and 7)] + 10
    x = x + a[(x and 7)] + 11
    x = x + a[(x and 7)] + 12
    x = x + a[(x and 7)] + 13
    x = x + a[(x and 7)] + 14
    x = x + a[(x and 7)] + 15
    x = x + a[(x and 7)] + 16
    x = x + a[(x and 7)] + 17
    x = x + a[(x and 7)] + 18
    x = x + a[(x and 7)] + 19
    x = x + a[(x and 7)] + 20
    x = x + a[(x and 7)] + 21
    x = x + a[(x and 7)] + 22
    x = x + a[(x and 7)] + 23
    x = x + a[(x and 7)] + 24
    x = x + a[(x and 7)] + 25
    x = x + a[(x and 7)] + 26
    x = x + a[(x and 7)] + 27
    x = x + a[(x and 7)] + 28
    x = x + a[(x and 7)] + 29
    x = x + a[(x and 7)] + 30
    x = x + a[(x and 7)] + 31
    x = x + a[(x and 7)] + 32
    x = x + a[(x and 7)] + 33
    x = x + a[(x and 7)] + 34
    x = x + a[(x and 7)] + 35
    x = x + a[(x and 7)] + 36
    x = x + a[(x and 7)] + 37
    x = x + a[(x and 7)] + 38
    x = x + a[(x and 7)] + 39
    x = x + a[(x and 7)] + 40
    x = x + a[(x and 7)] + 41
    x = x + a[(x and 7)] + 42
    x = x + a[(x and 7)] + 43
    x = x + a[(x and 7)] + 44
    x = x + a[(x and 7)] + 45
    x = x + a[(x and 7)] + 46
    x = x + a[(x and 7)] + 47
    x = x + a[(x and 7)] + 48
    x = x + a[(x and 7)] + 49
    x = x + a[(x and 7)] + 50
    x = x + a[(x and 7)] + 1
    x = x + a[(x and 7)] + 2
    x = x + a[(x and 7)] + 3
    x = x + a[(x and 7)] + 4
    x = x + a[(x and 7)] + 5
    x = x + a[(x and 7)] + 6
    x = x + a[(x and 7)] + 7
    x = x + a[(x and 7)] + 8
    x = x + a[(x and 7)] + 9
    x = x + a[(x and 7)] + 10
    return f0(n - 1, x, a)
}

fun mid(n: Int, x: Int, a: IntArray): Int {
    return f0(n, x, a) + 1
}

fun entry(n: Int, x: Int, a: IntArray): Int {
    return mid(n, x, a) * 2
}
