// achates-fixture
// source: ownership-rule
// feature: MutualBoundTvLoopResultsPast
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50
// method: entry(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50

package ownership

// One method: a loop that sets 48 locals each round and leaves by `break`; its functions hand back 49 components, one past the validation's limit on a function's result (ACCEPT by the checker, no theorem). `entry` is outside the block.
fun run(n: Int, a: Int): Int {
    var o0 = 0
    var o1 = 0
    var o2 = 0
    var o3 = 0
    var o4 = 0
    var o5 = 0
    var o6 = 0
    var o7 = 0
    var o8 = 0
    var o9 = 0
    var o10 = 0
    var o11 = 0
    var o12 = 0
    var o13 = 0
    var o14 = 0
    var o15 = 0
    var o16 = 0
    var o17 = 0
    var o18 = 0
    var o19 = 0
    var o20 = 0
    var o21 = 0
    var o22 = 0
    var o23 = 0
    var o24 = 0
    var o25 = 0
    var o26 = 0
    var o27 = 0
    var o28 = 0
    var o29 = 0
    var o30 = 0
    var o31 = 0
    var o32 = 0
    var o33 = 0
    var o34 = 0
    var o35 = 0
    var o36 = 0
    var o37 = 0
    var o38 = 0
    var o39 = 0
    var o40 = 0
    var o41 = 0
    var o42 = 0
    var o43 = 0
    var o44 = 0
    var o45 = 0
    var o46 = 0
    var o47 = 0
    var s = a
    var i = 0
    while (true) {
        if (((i xor s) and 1) == 0) {
            s = s + 1
        } else {
            s = s xor 5
        }
        o0 = s + 0
        o1 = s + 1
        o2 = s + 2
        o3 = s + 3
        o4 = s + 4
        o5 = s + 5
        o6 = s + 6
        o7 = s + 7
        o8 = s + 8
        o9 = s + 9
        o10 = s + 10
        o11 = s + 11
        o12 = s + 12
        o13 = s + 13
        o14 = s + 14
        o15 = s + 15
        o16 = s + 16
        o17 = s + 17
        o18 = s + 18
        o19 = s + 19
        o20 = s + 20
        o21 = s + 21
        o22 = s + 22
        o23 = s + 23
        o24 = s + 24
        o25 = s + 25
        o26 = s + 26
        o27 = s + 27
        o28 = s + 28
        o29 = s + 29
        o30 = s + 30
        o31 = s + 31
        o32 = s + 32
        o33 = s + 33
        o34 = s + 34
        o35 = s + 35
        o36 = s + 36
        o37 = s + 37
        o38 = s + 38
        o39 = s + 39
        o40 = s + 40
        o41 = s + 41
        o42 = s + 42
        o43 = s + 43
        o44 = s + 44
        o45 = s + 45
        o46 = s + 46
        o47 = s + 47
        if (i >= n) break
        i++
    }
    return s + o0 + o1 + o2 + o3 + o4 + o5 + o6 + o7 + o8 + o9 + o10 + o11 + o12 + o13 + o14 + o15 + o16 + o17 + o18 + o19 + o20 + o21 + o22 + o23 + o24 + o25 + o26 + o27 + o28 + o29 + o30 + o31 + o32 + o33 + o34 + o35 + o36 + o37 + o38 + o39 + o40 + o41 + o42 + o43 + o44 + o45 + o46 + o47
}

fun entry(n: Int, a: Int): Int {
    return run(n, a)
}
