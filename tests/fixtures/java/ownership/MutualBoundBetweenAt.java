// achates-fixture
// source: ownership-rule
// feature: MutualBoundBetweenAt
// compilers: javac, ecj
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

package ownership;

// A cycle of 8 methods, each with 57 parameters (one an array) and 23 array reads; `entry` is outside.
public final class MutualBoundBetweenAt {
    static int f0(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 1;
        p0 = p0 + a[(p0 & 7)] + 2;
        p0 = p0 + a[(p0 & 7)] + 3;
        p0 = p0 + a[(p0 & 7)] + 4;
        p0 = p0 + a[(p0 & 7)] + 5;
        p0 = p0 + a[(p0 & 7)] + 6;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        return f1(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 1, a);
    }
    static int f1(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 2;
        p0 = p0 + a[(p0 & 7)] + 3;
        p0 = p0 + a[(p0 & 7)] + 4;
        p0 = p0 + a[(p0 & 7)] + 5;
        p0 = p0 + a[(p0 & 7)] + 6;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        return f2(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 2, a);
    }
    static int f2(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 3;
        p0 = p0 + a[(p0 & 7)] + 4;
        p0 = p0 + a[(p0 & 7)] + 5;
        p0 = p0 + a[(p0 & 7)] + 6;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        p0 = p0 + a[(p0 & 7)] + 25;
        return f3(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 3, a);
    }
    static int f3(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 4;
        p0 = p0 + a[(p0 & 7)] + 5;
        p0 = p0 + a[(p0 & 7)] + 6;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        p0 = p0 + a[(p0 & 7)] + 25;
        p0 = p0 + a[(p0 & 7)] + 26;
        return f4(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 4, a);
    }
    static int f4(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 5;
        p0 = p0 + a[(p0 & 7)] + 6;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        p0 = p0 + a[(p0 & 7)] + 25;
        p0 = p0 + a[(p0 & 7)] + 26;
        p0 = p0 + a[(p0 & 7)] + 27;
        return f5(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 5, a);
    }
    static int f5(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 6;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        p0 = p0 + a[(p0 & 7)] + 25;
        p0 = p0 + a[(p0 & 7)] + 26;
        p0 = p0 + a[(p0 & 7)] + 27;
        p0 = p0 + a[(p0 & 7)] + 28;
        return f6(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 6, a);
    }
    static int f6(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 7;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        p0 = p0 + a[(p0 & 7)] + 25;
        p0 = p0 + a[(p0 & 7)] + 26;
        p0 = p0 + a[(p0 & 7)] + 27;
        p0 = p0 + a[(p0 & 7)] + 28;
        p0 = p0 + a[(p0 & 7)] + 29;
        return f7(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 7, a);
    }
    static int f7(int n, int p0, int p1, int p2, int p3, int p4, int p5, int p6, int p7, int p8, int p9, int p10, int p11, int p12, int p13, int p14, int p15, int p16, int p17, int p18, int p19, int p20, int p21, int p22, int p23, int p24, int p25, int p26, int p27, int p28, int p29, int p30, int p31, int p32, int p33, int p34, int p35, int p36, int p37, int p38, int p39, int p40, int p41, int p42, int p43, int p44, int p45, int p46, int p47, int p48, int p49, int p50, int p51, int p52, int p53, int p54, int[] a) {
        if (n <= 0) return p0;
        p0 = p0 + a[(p0 & 7)] + 8;
        p0 = p0 + a[(p0 & 7)] + 9;
        p0 = p0 + a[(p0 & 7)] + 10;
        p0 = p0 + a[(p0 & 7)] + 11;
        p0 = p0 + a[(p0 & 7)] + 12;
        p0 = p0 + a[(p0 & 7)] + 13;
        p0 = p0 + a[(p0 & 7)] + 14;
        p0 = p0 + a[(p0 & 7)] + 15;
        p0 = p0 + a[(p0 & 7)] + 16;
        p0 = p0 + a[(p0 & 7)] + 17;
        p0 = p0 + a[(p0 & 7)] + 18;
        p0 = p0 + a[(p0 & 7)] + 19;
        p0 = p0 + a[(p0 & 7)] + 20;
        p0 = p0 + a[(p0 & 7)] + 21;
        p0 = p0 + a[(p0 & 7)] + 22;
        p0 = p0 + a[(p0 & 7)] + 23;
        p0 = p0 + a[(p0 & 7)] + 24;
        p0 = p0 + a[(p0 & 7)] + 25;
        p0 = p0 + a[(p0 & 7)] + 26;
        p0 = p0 + a[(p0 & 7)] + 27;
        p0 = p0 + a[(p0 & 7)] + 28;
        p0 = p0 + a[(p0 & 7)] + 29;
        p0 = p0 + a[(p0 & 7)] + 30;
        return f0(n - 1, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p0 + 8, a);
    }
    static int entry(int n, int x, int[] a) {
        return f0(n, x + 0, x + 1, x + 2, x + 3, x + 4, x + 5, x + 6, x + 7, x + 8, x + 9, x + 10, x + 11, x + 12, x + 13, x + 14, x + 15, x + 16, x + 17, x + 18, x + 19, x + 20, x + 21, x + 22, x + 23, x + 24, x + 25, x + 26, x + 27, x + 28, x + 29, x + 30, x + 31, x + 32, x + 33, x + 34, x + 35, x + 36, x + 37, x + 38, x + 39, x + 40, x + 41, x + 42, x + 43, x + 44, x + 45, x + 46, x + 47, x + 48, x + 49, x + 50, x + 51, x + 52, x + 53, x + 54, a);
    }
}
