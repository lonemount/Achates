// achates-fixture
// source: ownership-rule
// feature: MutualBoundOutputsPast
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: REJECT
// reason: FIXPOINT_BLOCK
// evidence: none

package ownership

// One method: a loop over 17 locals that it reads, whose 30 branches come first and that then sets 100 locals before it leaves through a `break`; the 100 are used after the loop, so its functions take 20 values and hand back 101.
fun run(n: Int, a: Int): Int {
    var y0 = a + 0
    var y1 = a + 1
    var y2 = a + 2
    var y3 = a + 3
    var y4 = a + 4
    var y5 = a + 5
    var y6 = a + 6
    var y7 = a + 7
    var y8 = a + 8
    var y9 = a + 9
    var y10 = a + 10
    var y11 = a + 11
    var y12 = a + 12
    var y13 = a + 13
    var y14 = a + 14
    var y15 = a + 15
    var y16 = a + 16
    var x0: Int
    var x1: Int
    var x2: Int
    var x3: Int
    var x4: Int
    var x5: Int
    var x6: Int
    var x7: Int
    var x8: Int
    var x9: Int
    var x10: Int
    var x11: Int
    var x12: Int
    var x13: Int
    var x14: Int
    var x15: Int
    var x16: Int
    var x17: Int
    var x18: Int
    var x19: Int
    var x20: Int
    var x21: Int
    var x22: Int
    var x23: Int
    var x24: Int
    var x25: Int
    var x26: Int
    var x27: Int
    var x28: Int
    var x29: Int
    var x30: Int
    var x31: Int
    var x32: Int
    var x33: Int
    var x34: Int
    var x35: Int
    var x36: Int
    var x37: Int
    var x38: Int
    var x39: Int
    var x40: Int
    var x41: Int
    var x42: Int
    var x43: Int
    var x44: Int
    var x45: Int
    var x46: Int
    var x47: Int
    var x48: Int
    var x49: Int
    var x50: Int
    var x51: Int
    var x52: Int
    var x53: Int
    var x54: Int
    var x55: Int
    var x56: Int
    var x57: Int
    var x58: Int
    var x59: Int
    var x60: Int
    var x61: Int
    var x62: Int
    var x63: Int
    var x64: Int
    var x65: Int
    var x66: Int
    var x67: Int
    var x68: Int
    var x69: Int
    var x70: Int
    var x71: Int
    var x72: Int
    var x73: Int
    var x74: Int
    var x75: Int
    var x76: Int
    var x77: Int
    var x78: Int
    var x79: Int
    var x80: Int
    var x81: Int
    var x82: Int
    var x83: Int
    var x84: Int
    var x85: Int
    var x86: Int
    var x87: Int
    var x88: Int
    var x89: Int
    var x90: Int
    var x91: Int
    var x92: Int
    var x93: Int
    var x94: Int
    var x95: Int
    var x96: Int
    var x97: Int
    var x98: Int
    var x99: Int
    var i = 0
    var s = a
    while (true) {
        s = s + y0 + y1 + y2 + y3 + y4 + y5 + y6 + y7 + y8 + y9 + y10 + y11 + y12 + y13 + y14 + y15 + y16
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
        if (s > 19) s = s + 21 else s = s - 20
        if (s > 20) s = s + 22 else s = s - 21
        if (s > 21) s = s + 23 else s = s - 22
        if (s > 22) s = s + 24 else s = s - 23
        if (s > 23) s = s + 25 else s = s - 24
        if (s > 24) s = s + 26 else s = s - 25
        if (s > 25) s = s + 27 else s = s - 26
        if (s > 26) s = s + 28 else s = s - 27
        if (s > 27) s = s + 29 else s = s - 28
        if (s > 28) s = s + 30 else s = s - 29
        if (s > 29) s = s + 31 else s = s - 30
        x0 = s + 0
        x1 = s + 1
        x2 = s + 2
        x3 = s + 3
        x4 = s + 4
        x5 = s + 5
        x6 = s + 6
        x7 = s + 7
        x8 = s + 8
        x9 = s + 9
        x10 = s + 10
        x11 = s + 11
        x12 = s + 12
        x13 = s + 13
        x14 = s + 14
        x15 = s + 15
        x16 = s + 16
        x17 = s + 17
        x18 = s + 18
        x19 = s + 19
        x20 = s + 20
        x21 = s + 21
        x22 = s + 22
        x23 = s + 23
        x24 = s + 24
        x25 = s + 25
        x26 = s + 26
        x27 = s + 27
        x28 = s + 28
        x29 = s + 29
        x30 = s + 30
        x31 = s + 31
        x32 = s + 32
        x33 = s + 33
        x34 = s + 34
        x35 = s + 35
        x36 = s + 36
        x37 = s + 37
        x38 = s + 38
        x39 = s + 39
        x40 = s + 40
        x41 = s + 41
        x42 = s + 42
        x43 = s + 43
        x44 = s + 44
        x45 = s + 45
        x46 = s + 46
        x47 = s + 47
        x48 = s + 48
        x49 = s + 49
        x50 = s + 50
        x51 = s + 51
        x52 = s + 52
        x53 = s + 53
        x54 = s + 54
        x55 = s + 55
        x56 = s + 56
        x57 = s + 57
        x58 = s + 58
        x59 = s + 59
        x60 = s + 60
        x61 = s + 61
        x62 = s + 62
        x63 = s + 63
        x64 = s + 64
        x65 = s + 65
        x66 = s + 66
        x67 = s + 67
        x68 = s + 68
        x69 = s + 69
        x70 = s + 70
        x71 = s + 71
        x72 = s + 72
        x73 = s + 73
        x74 = s + 74
        x75 = s + 75
        x76 = s + 76
        x77 = s + 77
        x78 = s + 78
        x79 = s + 79
        x80 = s + 80
        x81 = s + 81
        x82 = s + 82
        x83 = s + 83
        x84 = s + 84
        x85 = s + 85
        x86 = s + 86
        x87 = s + 87
        x88 = s + 88
        x89 = s + 89
        x90 = s + 90
        x91 = s + 91
        x92 = s + 92
        x93 = s + 93
        x94 = s + 94
        x95 = s + 95
        x96 = s + 96
        x97 = s + 97
        x98 = s + 98
        x99 = s + 99
        if (i >= n) break
        i++
    }
    return s + x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 + x36 + x37 + x38 + x39 + x40 + x41 + x42 + x43 + x44 + x45 + x46 + x47 + x48 + x49 + x50 + x51 + x52 + x53 + x54 + x55 + x56 + x57 + x58 + x59 + x60 + x61 + x62 + x63 + x64 + x65 + x66 + x67 + x68 + x69 + x70 + x71 + x72 + x73 + x74 + x75 + x76 + x77 + x78 + x79 + x80 + x81 + x82 + x83 + x84 + x85 + x86 + x87 + x88 + x89 + x90 + x91 + x92 + x93 + x94 + x95 + x96 + x97 + x98 + x99
}
