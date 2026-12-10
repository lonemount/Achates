// achates-fixture
// source: ownership-rule
// feature: MutualBoundCheckedDivAt
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: a(III[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x0 in -50..50, d in -9..9, len(a) in 8..12, elem(a) in -9..9
// method: entry(III[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, d in -9..9, len(a) in 8..12, elem(a) in -9..9

package ownership

// Two methods that call each other; `a` holds 64 divisions and 70 array reads. `entry` is outside.
fun a(n: Int, x0: Int, d: Int, a: IntArray): Int {
    if (n <= 0) return x0
    var x = x0
    var dd = (d or 1)
    x = x / dd + 1
    x = x + a[(x and 7)] + 1
    x = x / dd + 2
    x = x + a[(x and 7)] + 2
    x = x / dd + 3
    x = x + a[(x and 7)] + 3
    x = x / dd + 4
    x = x + a[(x and 7)] + 4
    x = x / dd + 5
    x = x + a[(x and 7)] + 5
    x = x / dd + 6
    x = x + a[(x and 7)] + 6
    x = x / dd + 7
    x = x + a[(x and 7)] + 7
    x = x / dd + 8
    x = x + a[(x and 7)] + 8
    x = x / dd + 9
    x = x + a[(x and 7)] + 9
    x = x / dd + 10
    x = x + a[(x and 7)] + 10
    x = x / dd + 11
    x = x + a[(x and 7)] + 11
    x = x / dd + 12
    x = x + a[(x and 7)] + 12
    x = x / dd + 13
    x = x + a[(x and 7)] + 13
    x = x / dd + 14
    x = x + a[(x and 7)] + 14
    x = x / dd + 15
    x = x + a[(x and 7)] + 15
    x = x / dd + 16
    x = x + a[(x and 7)] + 16
    x = x / dd + 17
    x = x + a[(x and 7)] + 17
    x = x / dd + 18
    x = x + a[(x and 7)] + 18
    x = x / dd + 19
    x = x + a[(x and 7)] + 19
    x = x / dd + 20
    x = x + a[(x and 7)] + 20
    x = x / dd + 21
    x = x + a[(x and 7)] + 21
    x = x / dd + 22
    x = x + a[(x and 7)] + 22
    x = x / dd + 23
    x = x + a[(x and 7)] + 23
    x = x / dd + 24
    x = x + a[(x and 7)] + 24
    x = x / dd + 25
    x = x + a[(x and 7)] + 25
    x = x / dd + 26
    x = x + a[(x and 7)] + 26
    x = x / dd + 27
    x = x + a[(x and 7)] + 27
    x = x / dd + 28
    x = x + a[(x and 7)] + 28
    x = x / dd + 29
    x = x + a[(x and 7)] + 29
    x = x / dd + 30
    x = x + a[(x and 7)] + 30
    x = x / dd + 31
    x = x + a[(x and 7)] + 31
    x = x / dd + 32
    x = x + a[(x and 7)] + 32
    x = x / dd + 33
    x = x + a[(x and 7)] + 33
    x = x / dd + 34
    x = x + a[(x and 7)] + 34
    x = x / dd + 35
    x = x + a[(x and 7)] + 35
    x = x / dd + 36
    x = x + a[(x and 7)] + 36
    x = x / dd + 37
    x = x + a[(x and 7)] + 37
    x = x / dd + 38
    x = x + a[(x and 7)] + 38
    x = x / dd + 39
    x = x + a[(x and 7)] + 39
    x = x / dd + 40
    x = x + a[(x and 7)] + 40
    x = x / dd + 41
    x = x + a[(x and 7)] + 41
    x = x / dd + 42
    x = x + a[(x and 7)] + 42
    x = x / dd + 43
    x = x + a[(x and 7)] + 43
    x = x / dd + 44
    x = x + a[(x and 7)] + 44
    x = x / dd + 45
    x = x + a[(x and 7)] + 45
    x = x / dd + 46
    x = x + a[(x and 7)] + 46
    x = x / dd + 47
    x = x + a[(x and 7)] + 47
    x = x / dd + 48
    x = x + a[(x and 7)] + 48
    x = x / dd + 49
    x = x + a[(x and 7)] + 49
    x = x / dd + 50
    x = x + a[(x and 7)] + 50
    x = x / dd + 1
    x = x + a[(x and 7)] + 1
    x = x / dd + 2
    x = x + a[(x and 7)] + 2
    x = x / dd + 3
    x = x + a[(x and 7)] + 3
    x = x / dd + 4
    x = x + a[(x and 7)] + 4
    x = x / dd + 5
    x = x + a[(x and 7)] + 5
    x = x / dd + 6
    x = x + a[(x and 7)] + 6
    x = x / dd + 7
    x = x + a[(x and 7)] + 7
    x = x / dd + 8
    x = x + a[(x and 7)] + 8
    x = x / dd + 9
    x = x + a[(x and 7)] + 9
    x = x / dd + 10
    x = x + a[(x and 7)] + 10
    x = x / dd + 11
    x = x + a[(x and 7)] + 11
    x = x / dd + 12
    x = x + a[(x and 7)] + 12
    x = x / dd + 13
    x = x + a[(x and 7)] + 13
    x = x / dd + 14
    x = x + a[(x and 7)] + 14
    x = x + a[(x and 7)] + 15
    x = x + a[(x and 7)] + 16
    x = x + a[(x and 7)] + 17
    x = x + a[(x and 7)] + 18
    x = x + a[(x and 7)] + 19
    x = x + a[(x and 7)] + 20
    return b(n - 1, x, d, a)
}

fun b(n: Int, x: Int, d: Int, a: IntArray): Int {
    if (n <= 0) return x
    return a(n - 1, x + 1, d, a)
}

fun entry(n: Int, x: Int, d: Int, a: IntArray): Int {
    return a(n, x, d, a)
}
