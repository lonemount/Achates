// achates-fixture
// source: promoted:review-M2-T3b
// feature: Tags
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: exits(II)I
// bound: n in -40..40, x in -40..40
package rv;

/** A loop with 20 exits: the breaks of 18 enclosing labeled blocks, the loop's own break, a return. Each block's code after
 * the loop reads another variable, so a swapped exit tag or a stale component shows in the result. */
public class Tags {
    static int exits(int n, int x) {
        int s = 0;
        int v0 = x + 0;
        int v1 = x + 1;
        int v2 = x + 2;
        int v3 = x + 3;
        int v4 = x + 4;
        int v5 = x + 5;
        int v6 = x + 6;
        int v7 = x + 7;
        int v8 = x + 8;
        int v9 = x + 9;
        int v10 = x + 10;
        int v11 = x + 11;
        int v12 = x + 12;
        int v13 = x + 13;
        int v14 = x + 14;
        int v15 = x + 15;
        int v16 = x + 16;
        int v17 = x + 17;
        B0: {
            B1: {
                B2: {
                    B3: {
                        B4: {
                            B5: {
                                B6: {
                                    B7: {
                                        B8: {
                                            B9: {
                                                B10: {
                                                    B11: {
                                                        B12: {
                                                            B13: {
                                                                B14: {
                                                                    B15: {
                                                                        B16: {
                                                                            B17: {
                                                                                for (int i = 0; i < n; i++) {
                                                                                    x = x * 3 + i;
                                                                                    if (x % 23 == 0) { v0 = x; break B0; }
                                                                                    if (x % 24 == 1) { v1 = x; break B1; }
                                                                                    if (x % 25 == 2) { v2 = x; break B2; }
                                                                                    if (x % 26 == 0) { v3 = x; break B3; }
                                                                                    if (x % 27 == 1) { v4 = x; break B4; }
                                                                                    if (x % 28 == 2) { v5 = x; break B5; }
                                                                                    if (x % 29 == 0) { v6 = x; break B6; }
                                                                                    if (x % 30 == 1) { v7 = x; break B7; }
                                                                                    if (x % 31 == 2) { v8 = x; break B8; }
                                                                                    if (x % 32 == 0) { v9 = x; break B9; }
                                                                                    if (x % 33 == 1) { v10 = x; break B10; }
                                                                                    if (x % 34 == 2) { v11 = x; break B11; }
                                                                                    if (x % 35 == 0) { v12 = x; break B12; }
                                                                                    if (x % 36 == 1) { v13 = x; break B13; }
                                                                                    if (x % 37 == 2) { v14 = x; break B14; }
                                                                                    if (x % 38 == 0) { v15 = x; break B15; }
                                                                                    if (x % 39 == 1) { v16 = x; break B16; }
                                                                                    if (x % 40 == 2) { v17 = x; break B17; }
                                                                                    if (x % 101 == 7) return x;
                                                                                    if (x > 100000) break;
                                                                                    s = s + x;
                                                                                }
                                                                                s = s + 1;
                                                                            }
                                                                            s = s * 2 + v17;
                                                                        }
                                                                        s = s * 2 + v16;
                                                                    }
                                                                    s = s * 2 + v15;
                                                                }
                                                                s = s * 2 + v14;
                                                            }
                                                            s = s * 2 + v13;
                                                        }
                                                        s = s * 2 + v12;
                                                    }
                                                    s = s * 2 + v11;
                                                }
                                                s = s * 2 + v10;
                                            }
                                            s = s * 2 + v9;
                                        }
                                        s = s * 2 + v8;
                                    }
                                    s = s * 2 + v7;
                                }
                                s = s * 2 + v6;
                            }
                            s = s * 2 + v5;
                        }
                        s = s * 2 + v4;
                    }
                    s = s * 2 + v3;
                }
                s = s * 2 + v2;
            }
            s = s * 2 + v1;
        }
        s = s * 2 + v0;
        return s;
    }
}
