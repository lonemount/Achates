// achates-fixture
// source: ownership-rule
// feature: MutualBoundBetweenAt
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: f0(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, p0 in -50..50, p1 in -50..50, p2 in -50..50, p3 in -50..50, p4 in -50..50, p5 in -50..50, p6 in -50..50, p7 in -50..50, p8 in -50..50, p9 in -50..50, p10 in -50..50, p11 in -50..50, p12 in -50..50, p13 in -50..50, p14 in -50..50, p15 in -50..50, p16 in -50..50, p17 in -50..50, p18 in -50..50, p19 in -50..50, p20 in -50..50, p21 in -50..50, p22 in -50..50, p23 in -50..50, p24 in -50..50, p25 in -50..50, p26 in -50..50, p27 in -50..50, p28 in -50..50, p29 in -50..50, p30 in -50..50, p31 in -50..50, p32 in -50..50, p33 in -50..50, p34 in -50..50, p35 in -50..50, p36 in -50..50, p37 in -50..50, p38 in -50..50, p39 in -50..50, p40 in -50..50, p41 in -50..50, p42 in -50..50, p43 in -50..50, p44 in -50..50, p45 in -50..50, p46 in -50..50, p47 in -50..50, p48 in -50..50, p49 in -50..50, p50 in -50..50, p51 in -50..50, p52 in -50..50, p53 in -50..50, p54 in -50..50, len(a) in 8..12, elem(a) in -9..9
// method: entry(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9

package ownership

// A cycle of 8 methods, each with 57 parameters (one an array) and 23 array reads; `entry` is outside.
fun f0(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 1
    y = y + a[(y and 7)] + 2
    y = y + a[(y and 7)] + 3
    y = y + a[(y and 7)] + 4
    y = y + a[(y and 7)] + 5
    y = y + a[(y and 7)] + 6
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    return f1(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 1, a)
}

fun f1(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 2
    y = y + a[(y and 7)] + 3
    y = y + a[(y and 7)] + 4
    y = y + a[(y and 7)] + 5
    y = y + a[(y and 7)] + 6
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    return f2(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 2, a)
}

fun f2(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 3
    y = y + a[(y and 7)] + 4
    y = y + a[(y and 7)] + 5
    y = y + a[(y and 7)] + 6
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    y = y + a[(y and 7)] + 25
    return f3(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 3, a)
}

fun f3(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 4
    y = y + a[(y and 7)] + 5
    y = y + a[(y and 7)] + 6
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    y = y + a[(y and 7)] + 25
    y = y + a[(y and 7)] + 26
    return f4(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 4, a)
}

fun f4(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 5
    y = y + a[(y and 7)] + 6
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    y = y + a[(y and 7)] + 25
    y = y + a[(y and 7)] + 26
    y = y + a[(y and 7)] + 27
    return f5(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 5, a)
}

fun f5(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 6
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    y = y + a[(y and 7)] + 25
    y = y + a[(y and 7)] + 26
    y = y + a[(y and 7)] + 27
    y = y + a[(y and 7)] + 28
    return f6(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 6, a)
}

fun f6(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 7
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    y = y + a[(y and 7)] + 25
    y = y + a[(y and 7)] + 26
    y = y + a[(y and 7)] + 27
    y = y + a[(y and 7)] + 28
    y = y + a[(y and 7)] + 29
    return f7(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 7, a)
}

fun f7(n: Int, p0: Int, p1: Int, p2: Int, p3: Int, p4: Int, p5: Int, p6: Int, p7: Int, p8: Int, p9: Int, p10: Int, p11: Int, p12: Int, p13: Int, p14: Int, p15: Int, p16: Int, p17: Int, p18: Int, p19: Int, p20: Int, p21: Int, p22: Int, p23: Int, p24: Int, p25: Int, p26: Int, p27: Int, p28: Int, p29: Int, p30: Int, p31: Int, p32: Int, p33: Int, p34: Int, p35: Int, p36: Int, p37: Int, p38: Int, p39: Int, p40: Int, p41: Int, p42: Int, p43: Int, p44: Int, p45: Int, p46: Int, p47: Int, p48: Int, p49: Int, p50: Int, p51: Int, p52: Int, p53: Int, p54: Int, a: IntArray): Int {
    if (n <= 0) return p0
    var y = p0
    y = y + a[(y and 7)] + 8
    y = y + a[(y and 7)] + 9
    y = y + a[(y and 7)] + 10
    y = y + a[(y and 7)] + 11
    y = y + a[(y and 7)] + 12
    y = y + a[(y and 7)] + 13
    y = y + a[(y and 7)] + 14
    y = y + a[(y and 7)] + 15
    y = y + a[(y and 7)] + 16
    y = y + a[(y and 7)] + 17
    y = y + a[(y and 7)] + 18
    y = y + a[(y and 7)] + 19
    y = y + a[(y and 7)] + 20
    y = y + a[(y and 7)] + 21
    y = y + a[(y and 7)] + 22
    y = y + a[(y and 7)] + 23
    y = y + a[(y and 7)] + 24
    y = y + a[(y and 7)] + 25
    y = y + a[(y and 7)] + 26
    y = y + a[(y and 7)] + 27
    y = y + a[(y and 7)] + 28
    y = y + a[(y and 7)] + 29
    y = y + a[(y and 7)] + 30
    return f0(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, y + 8, a)
}

fun entry(n: Int, x: Int, a: IntArray): Int {
    return f0(n, x + 0, x + 1, x + 2, x + 3, x + 4, x + 5, x + 6, x + 7, x + 8, x + 9, x + 10, x + 11, x + 12, x + 13, x + 14, x + 15, x + 16, x + 17, x + 18, x + 19, x + 20, x + 21, x + 22, x + 23, x + 24, x + 25, x + 26, x + 27, x + 28, x + 29, x + 30, x + 31, x + 32, x + 33, x + 34, x + 35, x + 36, x + 37, x + 38, x + 39, x + 40, x + 41, x + 42, x + 43, x + 44, x + 45, x + 46, x + 47, x + 48, x + 49, x + 50, x + 51, x + 52, x + 53, x + 54, a)
}
