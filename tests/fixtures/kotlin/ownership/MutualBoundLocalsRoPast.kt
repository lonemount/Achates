// achates-fixture
// source: ownership-rule
// feature: MutualBoundLocalsRoPast
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: REJECT
// reason: FIXPOINT_BLOCK
// evidence: none

package ownership

// One method: a loop over 60 locals that the loop reads and never changes, with 19 branches.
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
    var s = 0
    while (i < n) {
        s = s + x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 + x36 + x37 + x38 + x39 + x40 + x41 + x42 + x43 + x44 + x45 + x46 + x47 + x48 + x49 + x50 + x51 + x52 + x53 + x54 + x55 + x56 + x57 + x58 + x59
        if (s > 0) s = s + 2 else s = s - 1
        if (s > 1) s = s + 3 else s = s - 2
        if (s > 2) s = s + 4 else s = s - 3
        if (s > 3) s = s + 5 else s = s - 4
        if (s > 4) s = s + 6 else s = s - 5
        if (s > 5) s = s + 7 else s = s - 6
        if (s > 6) s = s + 8 else s = s - 7
        if (s > 7) s = s + 9 else s = s - 8
        if (s > 8) s = s + 10 else s = s - 9
        if (s > 9) s = s + 11 else s = s - 10
        if (s > 10) s = s + 12 else s = s - 11
        if (s > 11) s = s + 13 else s = s - 12
        if (s > 12) s = s + 14 else s = s - 13
        if (s > 13) s = s + 15 else s = s - 14
        if (s > 14) s = s + 16 else s = s - 15
        if (s > 15) s = s + 17 else s = s - 16
        if (s > 16) s = s + 18 else s = s - 17
        if (s > 17) s = s + 19 else s = s - 18
        if (s > 18) s = s + 20 else s = s - 19
        i++
    }
    return s
}
