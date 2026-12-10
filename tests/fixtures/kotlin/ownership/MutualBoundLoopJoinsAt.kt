// achates-fixture
// source: ownership-rule
// feature: MutualBoundLoopJoinsAt
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, x in -50..50, len(a) in 8..12, elem(a) in -9..9

package ownership

// One method: a loop over 36 locals that it reads and does not change, whose body holds 30 two-armed branches in a row, each arm 1 array read; each merge leads on, the last back to the repeat.
fun run(n: Int, x: Int, a: IntArray): Int {
    var x0 = x + 0
    var x1 = x + 1
    var x2 = x + 2
    var x3 = x + 3
    var x4 = x + 4
    var x5 = x + 5
    var x6 = x + 6
    var x7 = x + 7
    var x8 = x + 8
    var x9 = x + 9
    var x10 = x + 10
    var x11 = x + 11
    var x12 = x + 12
    var x13 = x + 13
    var x14 = x + 14
    var x15 = x + 15
    var x16 = x + 16
    var x17 = x + 17
    var x18 = x + 18
    var x19 = x + 19
    var x20 = x + 20
    var x21 = x + 21
    var x22 = x + 22
    var x23 = x + 23
    var x24 = x + 24
    var x25 = x + 25
    var x26 = x + 26
    var x27 = x + 27
    var x28 = x + 28
    var x29 = x + 29
    var x30 = x + 30
    var x31 = x + 31
    var x32 = x + 32
    var x33 = x + 33
    var x34 = x + 34
    var x35 = x + 35
    var i = 0
    var s = x
    while (i < n) {
        s = s + x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35
        if (s > 0) { s = s + a[(s and 7)] + 2; } else { s = s - a[(s and 7)] - 2; }
        if (s > 1) { s = s + a[(s and 7)] + 3; } else { s = s - a[(s and 7)] - 3; }
        if (s > 2) { s = s + a[(s and 7)] + 4; } else { s = s - a[(s and 7)] - 4; }
        if (s > 3) { s = s + a[(s and 7)] + 5; } else { s = s - a[(s and 7)] - 5; }
        if (s > 4) { s = s + a[(s and 7)] + 6; } else { s = s - a[(s and 7)] - 6; }
        if (s > 5) { s = s + a[(s and 7)] + 7; } else { s = s - a[(s and 7)] - 7; }
        if (s > 6) { s = s + a[(s and 7)] + 8; } else { s = s - a[(s and 7)] - 8; }
        if (s > 7) { s = s + a[(s and 7)] + 9; } else { s = s - a[(s and 7)] - 9; }
        if (s > 8) { s = s + a[(s and 7)] + 10; } else { s = s - a[(s and 7)] - 10; }
        if (s > 9) { s = s + a[(s and 7)] + 11; } else { s = s - a[(s and 7)] - 11; }
        if (s > 10) { s = s + a[(s and 7)] + 12; } else { s = s - a[(s and 7)] - 12; }
        if (s > 11) { s = s + a[(s and 7)] + 13; } else { s = s - a[(s and 7)] - 13; }
        if (s > 12) { s = s + a[(s and 7)] + 14; } else { s = s - a[(s and 7)] - 14; }
        if (s > 13) { s = s + a[(s and 7)] + 15; } else { s = s - a[(s and 7)] - 15; }
        if (s > 14) { s = s + a[(s and 7)] + 16; } else { s = s - a[(s and 7)] - 16; }
        if (s > 15) { s = s + a[(s and 7)] + 17; } else { s = s - a[(s and 7)] - 17; }
        if (s > 16) { s = s + a[(s and 7)] + 18; } else { s = s - a[(s and 7)] - 18; }
        if (s > 17) { s = s + a[(s and 7)] + 19; } else { s = s - a[(s and 7)] - 19; }
        if (s > 18) { s = s + a[(s and 7)] + 20; } else { s = s - a[(s and 7)] - 20; }
        if (s > 19) { s = s + a[(s and 7)] + 21; } else { s = s - a[(s and 7)] - 21; }
        if (s > 20) { s = s + a[(s and 7)] + 22; } else { s = s - a[(s and 7)] - 22; }
        if (s > 21) { s = s + a[(s and 7)] + 23; } else { s = s - a[(s and 7)] - 23; }
        if (s > 22) { s = s + a[(s and 7)] + 24; } else { s = s - a[(s and 7)] - 24; }
        if (s > 23) { s = s + a[(s and 7)] + 25; } else { s = s - a[(s and 7)] - 25; }
        if (s > 24) { s = s + a[(s and 7)] + 26; } else { s = s - a[(s and 7)] - 26; }
        if (s > 25) { s = s + a[(s and 7)] + 27; } else { s = s - a[(s and 7)] - 27; }
        if (s > 26) { s = s + a[(s and 7)] + 28; } else { s = s - a[(s and 7)] - 28; }
        if (s > 27) { s = s + a[(s and 7)] + 29; } else { s = s - a[(s and 7)] - 29; }
        if (s > 28) { s = s + a[(s and 7)] + 30; } else { s = s - a[(s and 7)] - 30; }
        if (s > 29) { s = s + a[(s and 7)] + 31; } else { s = s - a[(s and 7)] - 31; }
        i++
    }
    return s
}
