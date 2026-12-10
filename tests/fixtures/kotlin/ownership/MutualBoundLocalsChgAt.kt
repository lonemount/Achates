// achates-fixture
// source: ownership-rule
// feature: MutualBoundLocalsChgAt
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50

package ownership

// One method: a loop over 60 locals, each changed in the loop, with 17 branches.
fun run(n: Int, a: Int): Int {
    var x0 = a + 0
    var x1 = a + 1
    var x2 = a + 2
    var x3 = a + 3
    var x4 = a + 4
    var x5 = a + 5
    var x6 = a + 6
    var x7 = a + 7
    var x8 = a + 8
    var x9 = a + 9
    var x10 = a + 10
    var x11 = a + 11
    var x12 = a + 12
    var x13 = a + 13
    var x14 = a + 14
    var x15 = a + 15
    var x16 = a + 16
    var x17 = a + 17
    var x18 = a + 18
    var x19 = a + 19
    var x20 = a + 20
    var x21 = a + 21
    var x22 = a + 22
    var x23 = a + 23
    var x24 = a + 24
    var x25 = a + 25
    var x26 = a + 26
    var x27 = a + 27
    var x28 = a + 28
    var x29 = a + 29
    var x30 = a + 30
    var x31 = a + 31
    var x32 = a + 32
    var x33 = a + 33
    var x34 = a + 34
    var x35 = a + 35
    var x36 = a + 36
    var x37 = a + 37
    var x38 = a + 38
    var x39 = a + 39
    var x40 = a + 40
    var x41 = a + 41
    var x42 = a + 42
    var x43 = a + 43
    var x44 = a + 44
    var x45 = a + 45
    var x46 = a + 46
    var x47 = a + 47
    var x48 = a + 48
    var x49 = a + 49
    var x50 = a + 50
    var x51 = a + 51
    var x52 = a + 52
    var x53 = a + 53
    var x54 = a + 54
    var x55 = a + 55
    var x56 = a + 56
    var x57 = a + 57
    var x58 = a + 58
    var x59 = a + 59
    var i = 0
    while (i < n) {
        if (x0 > x1) { x0 = x0 + 1; x17 = x17 + 9; x34 = x34 + 8; x51 = x51 + 7 } else { x0 = x0 - 1; x17 = x17 - 4; x34 = x34 - 7; x51 = x51 - 3 }
        if (x1 > x2) { x1 = x1 + 3; x18 = x18 + 2; x35 = x35 + 1; x52 = x52 + 9 } else { x1 = x1 - 3; x18 = x18 - 6; x35 = x35 - 2; x52 = x52 - 5 }
        if (x2 > x3) { x2 = x2 + 5; x19 = x19 + 4; x36 = x36 + 3; x53 = x53 + 2 } else { x2 = x2 - 5; x19 = x19 - 1; x36 = x36 - 4; x53 = x53 - 7 }
        if (x3 > x4) { x3 = x3 + 7; x20 = x20 + 6; x37 = x37 + 5; x54 = x54 + 4 } else { x3 = x3 - 7; x20 = x20 - 3; x37 = x37 - 6; x54 = x54 - 2 }
        if (x4 > x5) { x4 = x4 + 9; x21 = x21 + 8; x38 = x38 + 7; x55 = x55 + 6 } else { x4 = x4 - 2; x21 = x21 - 5; x38 = x38 - 1; x55 = x55 - 4 }
        if (x5 > x6) { x5 = x5 + 2; x22 = x22 + 1; x39 = x39 + 9; x56 = x56 + 8 } else { x5 = x5 - 4; x22 = x22 - 7; x39 = x39 - 3; x56 = x56 - 6 }
        if (x6 > x7) { x6 = x6 + 4; x23 = x23 + 3; x40 = x40 + 2; x57 = x57 + 1 } else { x6 = x6 - 6; x23 = x23 - 2; x40 = x40 - 5; x57 = x57 - 1 }
        if (x7 > x8) { x7 = x7 + 6; x24 = x24 + 5; x41 = x41 + 4; x58 = x58 + 3 } else { x7 = x7 - 1; x24 = x24 - 4; x41 = x41 - 7; x58 = x58 - 3 }
        if (x8 > x9) { x8 = x8 + 8; x25 = x25 + 7; x42 = x42 + 6; x59 = x59 + 5 } else { x8 = x8 - 3; x25 = x25 - 6; x42 = x42 - 2; x59 = x59 - 5 }
        if (x9 > x10) { x9 = x9 + 1; x26 = x26 + 9; x43 = x43 + 8 } else { x9 = x9 - 5; x26 = x26 - 1; x43 = x43 - 4 }
        if (x10 > x11) { x10 = x10 + 3; x27 = x27 + 2; x44 = x44 + 1 } else { x10 = x10 - 7; x27 = x27 - 3; x44 = x44 - 6 }
        if (x11 > x12) { x11 = x11 + 5; x28 = x28 + 4; x45 = x45 + 3 } else { x11 = x11 - 2; x28 = x28 - 5; x45 = x45 - 1 }
        if (x12 > x13) { x12 = x12 + 7; x29 = x29 + 6; x46 = x46 + 5 } else { x12 = x12 - 4; x29 = x29 - 7; x46 = x46 - 3 }
        if (x13 > x14) { x13 = x13 + 9; x30 = x30 + 8; x47 = x47 + 7 } else { x13 = x13 - 6; x30 = x30 - 2; x47 = x47 - 5 }
        if (x14 > x15) { x14 = x14 + 2; x31 = x31 + 1; x48 = x48 + 9 } else { x14 = x14 - 1; x31 = x31 - 4; x48 = x48 - 7 }
        if (x15 > x16) { x15 = x15 + 4; x32 = x32 + 3; x49 = x49 + 2 } else { x15 = x15 - 3; x32 = x32 - 6; x49 = x49 - 2 }
        if (x16 > x17) { x16 = x16 + 6; x33 = x33 + 5; x50 = x50 + 4 } else { x16 = x16 - 5; x33 = x33 - 1; x50 = x50 - 4 }
        i++
    }
    return x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 + x36 + x37 + x38 + x39 + x40 + x41 + x42 + x43 + x44 + x45 + x46 + x47 + x48 + x49 + x50 + x51 + x52 + x53 + x54 + x55 + x56 + x57 + x58 + x59
}
