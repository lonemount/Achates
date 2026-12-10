// achates-fixture
// source: promoted:review-M2-T1a
// feature: Outlines
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: deepThen(I)I
// method: bothArms(II)I
// method: deepLoop(I)I
// bound: n in -5..50
// method: deepSwitch(II)I
// method: exactly32(I)I
// method: breakThroughOutline(I)I
// bound: n in -5..50
package review;

// Reviewer fixture (M2-T1a): outlining (docs/ir-spec.md 3.5, 13.6, question 1 of the review: an outlined block that loses
// an exit; place 5 of the author's list). The nests are written out so that the cut can be read against the source.
// deepThen: 34 nested ifs, each arm `else { r = k; }`: the array at level 32 is cut into one outline. bothArms: 30 nested
// ifs, then at level 31 an if whose both arms hold a nest of two levels: two outlines, in the order of the arms. deepLoop:
// a loop whose body nests 33 levels. deepSwitch: a switch whose case bodies nest deep: cuts inside two cases. exactly32:
// a nest of exactly 32 levels: no outline. breakThroughOutline: the innermost statement of a 33-level nest inside a loop
// is `break` of that loop: the break's label is outside the outline (3.5: the labels in scope at the outlined statement
// are in scope in its body).
public class Outlines {
    public static int deepThen(int a) {
        int r = 0;
        if (a > 1) {
            if (a > 2) {
                if (a > 3) {
                    if (a > 4) {
                        if (a > 5) {
                            if (a > 6) {
                                if (a > 7) {
                                    if (a > 8) {
                                        if (a > 9) {
                                            if (a > 10) {
                                                if (a > 11) {
                                                    if (a > 12) {
                                                        if (a > 13) {
                                                            if (a > 14) {
                                                                if (a > 15) {
                                                                    if (a > 16) {
                                                                        if (a > 17) {
                                                                            if (a > 18) {
                                                                                if (a > 19) {
                                                                                    if (a > 20) {
                                                                                        if (a > 21) {
                                                                                            if (a > 22) {
                                                                                                if (a > 23) {
                                                                                                    if (a > 24) {
                                                                                                        if (a > 25) {
                                                                                                            if (a > 26) {
                                                                                                                if (a > 27) {
                                                                                                                    if (a > 28) {
                                                                                                                        if (a > 29) {
                                                                                                                            if (a > 30) {
                                                                                                                                if (a > 31) {
                                                                                                                                    if (a > 32) {
                                                                                                                                        if (a > 33) {
                                                                                                                                            if (a > 34) {
                                                                                                                                                r = 100;
                                                                                                                                            } else { r = 34; }
                                                                                                                                        } else { r = 33; }
                                                                                                                                    } else { r = 32; }
                                                                                                                                } else { r = 31; }
                                                                                                                            } else { r = 30; }
                                                                                                                        } else { r = 29; }
                                                                                                                    } else { r = 28; }
                                                                                                                } else { r = 27; }
                                                                                                            } else { r = 26; }
                                                                                                        } else { r = 25; }
                                                                                                    } else { r = 24; }
                                                                                                } else { r = 23; }
                                                                                            } else { r = 22; }
                                                                                        } else { r = 21; }
                                                                                    } else { r = 20; }
                                                                                } else { r = 19; }
                                                                            } else { r = 18; }
                                                                        } else { r = 17; }
                                                                    } else { r = 16; }
                                                                } else { r = 15; }
                                                            } else { r = 14; }
                                                        } else { r = 13; }
                                                    } else { r = 12; }
                                                } else { r = 11; }
                                            } else { r = 10; }
                                        } else { r = 9; }
                                    } else { r = 8; }
                                } else { r = 7; }
                            } else { r = 6; }
                        } else { r = 5; }
                    } else { r = 4; }
                } else { r = 3; }
            } else { r = 2; }
        } else { r = 1; }
        return r;
    }
    public static int bothArms(int a, int b) {
        int r = 0;
        if (a > 1) {
            if (a > 2) {
                if (a > 3) {
                    if (a > 4) {
                        if (a > 5) {
                            if (a > 6) {
                                if (a > 7) {
                                    if (a > 8) {
                                        if (a > 9) {
                                            if (a > 10) {
                                                if (a > 11) {
                                                    if (a > 12) {
                                                        if (a > 13) {
                                                            if (a > 14) {
                                                                if (a > 15) {
                                                                    if (a > 16) {
                                                                        if (a > 17) {
                                                                            if (a > 18) {
                                                                                if (a > 19) {
                                                                                    if (a > 20) {
                                                                                        if (a > 21) {
                                                                                            if (a > 22) {
                                                                                                if (a > 23) {
                                                                                                    if (a > 24) {
                                                                                                        if (a > 25) {
                                                                                                            if (a > 26) {
                                                                                                                if (a > 27) {
                                                                                                                    if (a > 28) {
                                                                                                                        if (a > 29) {
                                                                                                                            if (a > 30) {
                                                                                                                                if (b > 0) {
                                                                                                                                    if (b > 1) { r = 201; } else { r = 202; }
                                                                                                                                } else {
                                                                                                                                    if (b < -1) { r = 203; } else { r = 204; }
                                                                                                                                }
                                                                                                                            } else { r = 30; }
                                                                                                                        } else { r = 29; }
                                                                                                                    } else { r = 28; }
                                                                                                                } else { r = 27; }
                                                                                                            } else { r = 26; }
                                                                                                        } else { r = 25; }
                                                                                                    } else { r = 24; }
                                                                                                } else { r = 23; }
                                                                                            } else { r = 22; }
                                                                                        } else { r = 21; }
                                                                                    } else { r = 20; }
                                                                                } else { r = 19; }
                                                                            } else { r = 18; }
                                                                        } else { r = 17; }
                                                                    } else { r = 16; }
                                                                } else { r = 15; }
                                                            } else { r = 14; }
                                                        } else { r = 13; }
                                                    } else { r = 12; }
                                                } else { r = 11; }
                                            } else { r = 10; }
                                        } else { r = 9; }
                                    } else { r = 8; }
                                } else { r = 7; }
                            } else { r = 6; }
                        } else { r = 5; }
                    } else { r = 4; }
                } else { r = 3; }
            } else { r = 2; }
        } else { r = 1; }
        return r;
    }
    public static int deepLoop(int n) {
        int r = 0;
        for (int i = 0; i < n; i++) {
            int a = i;
            if (a > 1) {
                if (a > 2) {
                    if (a > 3) {
                        if (a > 4) {
                            if (a > 5) {
                                if (a > 6) {
                                    if (a > 7) {
                                        if (a > 8) {
                                            if (a > 9) {
                                                if (a > 10) {
                                                    if (a > 11) {
                                                        if (a > 12) {
                                                            if (a > 13) {
                                                                if (a > 14) {
                                                                    if (a > 15) {
                                                                        if (a > 16) {
                                                                            if (a > 17) {
                                                                                if (a > 18) {
                                                                                    if (a > 19) {
                                                                                        if (a > 20) {
                                                                                            if (a > 21) {
                                                                                                if (a > 22) {
                                                                                                    if (a > 23) {
                                                                                                        if (a > 24) {
                                                                                                            if (a > 25) {
                                                                                                                if (a > 26) {
                                                                                                                    if (a > 27) {
                                                                                                                        if (a > 28) {
                                                                                                                            if (a > 29) {
                                                                                                                                if (a > 30) {
                                                                                                                                    if (a > 31) {
                                                                                                                                        if (a > 32) {
                                                                                                                                            if (a > 33) {
                                                                                                                                                r += 50;
                                                                                                                                            } else { r = 33; }
                                                                                                                                        } else { r = 32; }
                                                                                                                                    } else { r = 31; }
                                                                                                                                } else { r = 30; }
                                                                                                                            } else { r = 29; }
                                                                                                                        } else { r = 28; }
                                                                                                                    } else { r = 27; }
                                                                                                                } else { r = 26; }
                                                                                                            } else { r = 25; }
                                                                                                        } else { r = 24; }
                                                                                                    } else { r = 23; }
                                                                                                } else { r = 22; }
                                                                                            } else { r = 21; }
                                                                                        } else { r = 20; }
                                                                                    } else { r = 19; }
                                                                                } else { r = 18; }
                                                                            } else { r = 17; }
                                                                        } else { r = 16; }
                                                                    } else { r = 15; }
                                                                } else { r = 14; }
                                                            } else { r = 13; }
                                                        } else { r = 12; }
                                                    } else { r = 11; }
                                                } else { r = 10; }
                                            } else { r = 9; }
                                        } else { r = 8; }
                                    } else { r = 7; }
                                } else { r = 6; }
                            } else { r = 5; }
                        } else { r = 4; }
                    } else { r = 3; }
                } else { r = 2; }
            } else { r = 1; }
        }
        return r;
    }
    public static int deepSwitch(int x, int a) {
        int r = 0;
        switch (x) {
            case 1:
                if (a > 1) {
                    if (a > 2) {
                        if (a > 3) {
                            if (a > 4) {
                                if (a > 5) {
                                    if (a > 6) {
                                        if (a > 7) {
                                            if (a > 8) {
                                                if (a > 9) {
                                                    if (a > 10) {
                                                        if (a > 11) {
                                                            if (a > 12) {
                                                                if (a > 13) {
                                                                    if (a > 14) {
                                                                        if (a > 15) {
                                                                            if (a > 16) {
                                                                                if (a > 17) {
                                                                                    if (a > 18) {
                                                                                        if (a > 19) {
                                                                                            if (a > 20) {
                                                                                                if (a > 21) {
                                                                                                    if (a > 22) {
                                                                                                        if (a > 23) {
                                                                                                            if (a > 24) {
                                                                                                                if (a > 25) {
                                                                                                                    if (a > 26) {
                                                                                                                        if (a > 27) {
                                                                                                                            if (a > 28) {
                                                                                                                                if (a > 29) {
                                                                                                                                    if (a > 30) {
                                                                                                                                        if (a > 31) {
                                                                                                                                            if (a > 32) {
                                                                                                                                                r = 301;
                                                                                                                                            } else { r = 32; }
                                                                                                                                        } else { r = 31; }
                                                                                                                                    } else { r = 30; }
                                                                                                                                } else { r = 29; }
                                                                                                                            } else { r = 28; }
                                                                                                                        } else { r = 27; }
                                                                                                                    } else { r = 26; }
                                                                                                                } else { r = 25; }
                                                                                                            } else { r = 24; }
                                                                                                        } else { r = 23; }
                                                                                                    } else { r = 22; }
                                                                                                } else { r = 21; }
                                                                                            } else { r = 20; }
                                                                                        } else { r = 19; }
                                                                                    } else { r = 18; }
                                                                                } else { r = 17; }
                                                                            } else { r = 16; }
                                                                        } else { r = 15; }
                                                                    } else { r = 14; }
                                                                } else { r = 13; }
                                                            } else { r = 12; }
                                                        } else { r = 11; }
                                                    } else { r = 10; }
                                                } else { r = 9; }
                                            } else { r = 8; }
                                        } else { r = 7; }
                                    } else { r = 6; }
                                } else { r = 5; }
                            } else { r = 4; }
                        } else { r = 3; }
                    } else { r = 2; }
                } else { r = 1; }
                break;
            case 2:
                if (a > 40) {
                    if (a > 41) {
                        if (a > 42) {
                            if (a > 43) {
                                if (a > 44) {
                                    if (a > 45) {
                                        if (a > 46) {
                                            if (a > 47) {
                                                if (a > 48) {
                                                    if (a > 49) {
                                                        if (a > 50) {
                                                            if (a > 51) {
                                                                if (a > 52) {
                                                                    if (a > 53) {
                                                                        if (a > 54) {
                                                                            if (a > 55) {
                                                                                if (a > 56) {
                                                                                    if (a > 57) {
                                                                                        if (a > 58) {
                                                                                            if (a > 59) {
                                                                                                if (a > 60) {
                                                                                                    if (a > 61) {
                                                                                                        if (a > 62) {
                                                                                                            if (a > 63) {
                                                                                                                if (a > 64) {
                                                                                                                    if (a > 65) {
                                                                                                                        if (a > 66) {
                                                                                                                            if (a > 67) {
                                                                                                                                if (a > 68) {
                                                                                                                                    if (a > 69) {
                                                                                                                                        if (a > 70) {
                                                                                                                                            if (a > 71) {
                                                                                                                                                r = 302;
                                                                                                                                            } else { r = 71; }
                                                                                                                                        } else { r = 70; }
                                                                                                                                    } else { r = 69; }
                                                                                                                                } else { r = 68; }
                                                                                                                            } else { r = 67; }
                                                                                                                        } else { r = 66; }
                                                                                                                    } else { r = 65; }
                                                                                                                } else { r = 64; }
                                                                                                            } else { r = 63; }
                                                                                                        } else { r = 62; }
                                                                                                    } else { r = 61; }
                                                                                                } else { r = 60; }
                                                                                            } else { r = 59; }
                                                                                        } else { r = 58; }
                                                                                    } else { r = 57; }
                                                                                } else { r = 56; }
                                                                            } else { r = 55; }
                                                                        } else { r = 54; }
                                                                    } else { r = 53; }
                                                                } else { r = 52; }
                                                            } else { r = 51; }
                                                        } else { r = 50; }
                                                    } else { r = 49; }
                                                } else { r = 48; }
                                            } else { r = 47; }
                                        } else { r = 46; }
                                    } else { r = 45; }
                                } else { r = 44; }
                            } else { r = 43; }
                        } else { r = 42; }
                    } else { r = 41; }
                } else { r = 40; }
                break;
            default: r = 3;
        }
        return r;
    }
    public static int exactly32(int a) {
        int r = 0;
        if (a > 1) {
            if (a > 2) {
                if (a > 3) {
                    if (a > 4) {
                        if (a > 5) {
                            if (a > 6) {
                                if (a > 7) {
                                    if (a > 8) {
                                        if (a > 9) {
                                            if (a > 10) {
                                                if (a > 11) {
                                                    if (a > 12) {
                                                        if (a > 13) {
                                                            if (a > 14) {
                                                                if (a > 15) {
                                                                    if (a > 16) {
                                                                        if (a > 17) {
                                                                            if (a > 18) {
                                                                                if (a > 19) {
                                                                                    if (a > 20) {
                                                                                        if (a > 21) {
                                                                                            if (a > 22) {
                                                                                                if (a > 23) {
                                                                                                    if (a > 24) {
                                                                                                        if (a > 25) {
                                                                                                            if (a > 26) {
                                                                                                                if (a > 27) {
                                                                                                                    if (a > 28) {
                                                                                                                        if (a > 29) {
                                                                                                                            if (a > 30) {
                                                                                                                                if (a > 31) {
                                                                                                                                    r = 400;
                                                                                                                                } else { r = 31; }
                                                                                                                            } else { r = 30; }
                                                                                                                        } else { r = 29; }
                                                                                                                    } else { r = 28; }
                                                                                                                } else { r = 27; }
                                                                                                            } else { r = 26; }
                                                                                                        } else { r = 25; }
                                                                                                    } else { r = 24; }
                                                                                                } else { r = 23; }
                                                                                            } else { r = 22; }
                                                                                        } else { r = 21; }
                                                                                    } else { r = 20; }
                                                                                } else { r = 19; }
                                                                            } else { r = 18; }
                                                                        } else { r = 17; }
                                                                    } else { r = 16; }
                                                                } else { r = 15; }
                                                            } else { r = 14; }
                                                        } else { r = 13; }
                                                    } else { r = 12; }
                                                } else { r = 11; }
                                            } else { r = 10; }
                                        } else { r = 9; }
                                    } else { r = 8; }
                                } else { r = 7; }
                            } else { r = 6; }
                        } else { r = 5; }
                    } else { r = 4; }
                } else { r = 3; }
            } else { r = 2; }
        } else { r = 1; }
        return r;
    }
    public static int breakThroughOutline(int n) {
        int r = 0;
        for (int i = 0; i < n; i++) {
            int a = i;
            if (a > 1) {
                if (a > 2) {
                    if (a > 3) {
                        if (a > 4) {
                            if (a > 5) {
                                if (a > 6) {
                                    if (a > 7) {
                                        if (a > 8) {
                                            if (a > 9) {
                                                if (a > 10) {
                                                    if (a > 11) {
                                                        if (a > 12) {
                                                            if (a > 13) {
                                                                if (a > 14) {
                                                                    if (a > 15) {
                                                                        if (a > 16) {
                                                                            if (a > 17) {
                                                                                if (a > 18) {
                                                                                    if (a > 19) {
                                                                                        if (a > 20) {
                                                                                            if (a > 21) {
                                                                                                if (a > 22) {
                                                                                                    if (a > 23) {
                                                                                                        if (a > 24) {
                                                                                                            if (a > 25) {
                                                                                                                if (a > 26) {
                                                                                                                    if (a > 27) {
                                                                                                                        if (a > 28) {
                                                                                                                            if (a > 29) {
                                                                                                                                if (a > 30) {
                                                                                                                                    if (a > 31) {
                                                                                                                                        if (a > 32) {
                                                                                                                                            if (a > 33) {
                                                                                                                                                r += 7;
                                                                                                                                                break;
                                                                                                                                            } else { r = 33; }
                                                                                                                                        } else { r = 32; }
                                                                                                                                    } else { r = 31; }
                                                                                                                                } else { r = 30; }
                                                                                                                            } else { r = 29; }
                                                                                                                        } else { r = 28; }
                                                                                                                    } else { r = 27; }
                                                                                                                } else { r = 26; }
                                                                                                            } else { r = 25; }
                                                                                                        } else { r = 24; }
                                                                                                    } else { r = 23; }
                                                                                                } else { r = 22; }
                                                                                            } else { r = 21; }
                                                                                        } else { r = 20; }
                                                                                    } else { r = 19; }
                                                                                } else { r = 18; }
                                                                            } else { r = 17; }
                                                                        } else { r = 16; }
                                                                    } else { r = 15; }
                                                                } else { r = 14; }
                                                            } else { r = 13; }
                                                        } else { r = 12; }
                                                    } else { r = 11; }
                                                } else { r = 10; }
                                            } else { r = 9; }
                                        } else { r = 8; }
                                    } else { r = 7; }
                                } else { r = 6; }
                            } else { r = 5; }
                        } else { r = 4; }
                    } else { r = 3; }
                } else { r = 2; }
            } else { r = 1; }
            r++;
        }
        return r;
    }
}
