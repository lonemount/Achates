// achates-fixture
// source: promoted:review-M2-T3b
// feature: Joins
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: diamonds(II)I
// bound: n in -8..40, x in -8..40
// method: deep(II)I
// bound: a in -8..40, b in -8..40
// method: oneArm(II)I
// bound: n in -8..40, y in -8..40
// method: noop(I)I
// bound: v in -8..40
// method: unitJoin(I)I
// bound: n in -8..40
// method: chain(II)I
// bound: n in -8..40, a in -8..40
// method: fromExit(II)I
// bound: n in -8..40, m in -8..40
package rv;

/** Join points (docs/naming.md): joins inside joins, a join that takes nothing, a deep nest that the structurer outlines. */
public class Joins {
    /** An if after an if inside an arm, inside a loop: joins inside the code of a join. */
    static int diamonds(int n, int x) {
        for (int k = 0; k < n; k++) {
            if (x > 3) {
                x = x - 1;
                if (x % 2 == 0) x = x + 7; else x = x - 2;
                if (x > 100) x = x / 3;
            } else {
                x = x + 5;
            }
            if (x < -10) x = -x;
        }
        return x;
    }

    /** A nest of ifs beyond the nesting limit: the structurer cuts outlines; the loop goes on after them. */
    static int deep(int a, int b) {
        int r = 0;
        for (int i = 0; i < a; i++) {
            if (b > 0) { r++;
                if (b > 1) { r++;
                    if (b > 2) { r++;
                        if (b > 3) { r++;
                            if (b > 4) { r++;
                                if (b > 5) { r++;
                                    if (b > 6) { r++;
                                        if (b > 7) { r++;
                                            if (b > 8) { r++;
                                                if (b > 9) { r++;
                                                    if (b > 10) { r++;
                                                        if (b > 11) { r++;
                                                            if (b > 12) { r++;
                                                                if (b > 13) { r++;
                                                                    if (b > 14) { r++;
                                                                        if (b > 15) { r++;
                                                                            if (b > 16) { r++;
                                                                                if (b > 17) { r++;
                                                                                    if (b > 18) { r++;
                                                                                        if (b > 19) { r++;
                                                                                            if (b > 20) { r++;
                                                                                                if (b > 21) { r++;
                                                                                                    if (b > 22) { r++;
                                                                                                        if (b > 23) { r++;
                                                                                                            if (b > 24) { r++;
                                                                                                                if (b > 25) { r++;
                                                                                                                    if (b > 26) { r++;
                                                                                                                        if (b > 27) { r++;
                                                                                                                            if (b > 28) { r++;
                                                                                                                                if (b > 29) { r++;
                                                                                                                                    if (b > 30) { r++;
                                                                                                                                        if (b > 31) { r++;
                                                                                                                                            if (b > 32) { r++;
                                                                                                                                                if (b > 33) { r++;
                                                                                                                                                    if (b > 34) { r++;
                                                                                                                                                        if (b > 35) { r++;
                                                                                                                                                            r = r + b;
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            if (r > 50) break;
        }
        return r;
    }

    /** x is assigned in one arm only and read at the join after the next if, inside a cycle. */
    static int oneArm(int n, int y) {
        int x = 1;
        for (int i = 0; i < n; i++) {
            if (y > i) x = i;
            if (y < i) y = y + 1;
            x = x + y;
        }
        return x;
    }

    static int noop(int v) {
        return v;
    }

    /** The join after the if takes no variable: both arms only call. */
    static int unitJoin(int n) {
        int c = 0;
        for (int i = 0; i < n; i++) {
            if (i % 2 == 0) noop(i); else noop(c);
            c = c + 1;
        }
        return c;
    }

    /** Six diamonds in a row in a loop, each writing a variable that the next reads, then six more. */
    static int chain(int n, int a) {
        int b = a, c = a, d = a, e = a, f = a;
        for (int i = 0; i < n; i++) {
            if (a > i) b = a + 1; else b = a - 1;
            if (b > i) c = b + 1; else c = b - 2;
            if (c > i) d = c + 1; else d = c - 3;
            if (d > i) e = d + 1; else e = d - 4;
            if (e > i) f = e + 1; else f = e - 5;
            if (f > i) a = f + 1; else a = f - 6;
            if (a > 100) a = 0;
            if (b > 100) b = 0;
            if (c > 100) c = 0;
            if (d > 100) d = 0;
            if (e > 100) e = 0;
            if (f > 100) f = 0;
        }
        return a + b * 2 + c * 3 + d * 4 + e * 5 + f * 6;
    }

    /** A join reached from an exit of an inner loop and from the arm of an if. */
    static int fromExit(int n, int m) {
        int t = 0;
        for (int i = 0; i < n; i++) {
            if (i % 2 == 0) {
                for (int j = 0; j < m; j++) {
                    t += j;
                    if (t > 30) break;
                }
            } else {
                t -= 1;
            }
            t = t * 2 % 1000;
        }
        return t;
    }
}
