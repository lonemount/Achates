// achates-fixture
// source: ownership-rule
// feature: MutualBoundLocalsChgPast
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: REJECT
// reason: FIXPOINT_BLOCK
// evidence: none

package ownership

// One method: a loop over 60 locals, each changed in the loop, with 18 branches.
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
        if (x0 > x1) { x0 = x0 + 1; x18 = x18 + 1; x36 = x36 + 1; x54 = x54 + 1 } else { x0 = x0 - 1; x18 = x18 - 5; x36 = x36 - 2; x54 = x54 - 6 }
        if (x1 > x2) { x1 = x1 + 3; x19 = x19 + 3; x37 = x37 + 3; x55 = x55 + 3 } else { x1 = x1 - 3; x19 = x19 - 7; x37 = x37 - 4; x55 = x55 - 1 }
        if (x2 > x3) { x2 = x2 + 5; x20 = x20 + 5; x38 = x38 + 5; x56 = x56 + 5 } else { x2 = x2 - 5; x20 = x20 - 2; x38 = x38 - 6; x56 = x56 - 3 }
        if (x3 > x4) { x3 = x3 + 7; x21 = x21 + 7; x39 = x39 + 7; x57 = x57 + 7 } else { x3 = x3 - 7; x21 = x21 - 4; x39 = x39 - 1; x57 = x57 - 5 }
        if (x4 > x5) { x4 = x4 + 9; x22 = x22 + 9; x40 = x40 + 9; x58 = x58 + 9 } else { x4 = x4 - 2; x22 = x22 - 6; x40 = x40 - 3; x58 = x58 - 7 }
        if (x5 > x6) { x5 = x5 + 2; x23 = x23 + 2; x41 = x41 + 2; x59 = x59 + 2 } else { x5 = x5 - 4; x23 = x23 - 1; x41 = x41 - 5; x59 = x59 - 2 }
        if (x6 > x7) { x6 = x6 + 4; x24 = x24 + 4; x42 = x42 + 4 } else { x6 = x6 - 6; x24 = x24 - 3; x42 = x42 - 7 }
        if (x7 > x8) { x7 = x7 + 6; x25 = x25 + 6; x43 = x43 + 6 } else { x7 = x7 - 1; x25 = x25 - 5; x43 = x43 - 2 }
        if (x8 > x9) { x8 = x8 + 8; x26 = x26 + 8; x44 = x44 + 8 } else { x8 = x8 - 3; x26 = x26 - 7; x44 = x44 - 4 }
        if (x9 > x10) { x9 = x9 + 1; x27 = x27 + 1; x45 = x45 + 1 } else { x9 = x9 - 5; x27 = x27 - 2; x45 = x45 - 6 }
        if (x10 > x11) { x10 = x10 + 3; x28 = x28 + 3; x46 = x46 + 3 } else { x10 = x10 - 7; x28 = x28 - 4; x46 = x46 - 1 }
        if (x11 > x12) { x11 = x11 + 5; x29 = x29 + 5; x47 = x47 + 5 } else { x11 = x11 - 2; x29 = x29 - 6; x47 = x47 - 3 }
        if (x12 > x13) { x12 = x12 + 7; x30 = x30 + 7; x48 = x48 + 7 } else { x12 = x12 - 4; x30 = x30 - 1; x48 = x48 - 5 }
        if (x13 > x14) { x13 = x13 + 9; x31 = x31 + 9; x49 = x49 + 9 } else { x13 = x13 - 6; x31 = x31 - 3; x49 = x49 - 7 }
        if (x14 > x15) { x14 = x14 + 2; x32 = x32 + 2; x50 = x50 + 2 } else { x14 = x14 - 1; x32 = x32 - 5; x50 = x50 - 2 }
        if (x15 > x16) { x15 = x15 + 4; x33 = x33 + 4; x51 = x51 + 4 } else { x15 = x15 - 3; x33 = x33 - 7; x51 = x51 - 4 }
        if (x16 > x17) { x16 = x16 + 6; x34 = x34 + 6; x52 = x52 + 6 } else { x16 = x16 - 5; x34 = x34 - 2; x52 = x52 - 6 }
        if (x17 > x18) { x17 = x17 + 8; x35 = x35 + 8; x53 = x53 + 8 } else { x17 = x17 - 7; x35 = x35 - 4; x53 = x53 - 1 }
        i++
    }
    return x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 + x36 + x37 + x38 + x39 + x40 + x41 + x42 + x43 + x44 + x45 + x46 + x47 + x48 + x49 + x50 + x51 + x52 + x53 + x54 + x55 + x56 + x57 + x58 + x59
}
