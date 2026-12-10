// achates-fixture
// source: tricky-source
// feature: NestingDeep
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:nesting-over-bound

package tricky;

// Loops and ifs nested 40 levels deep, past the limit of 32 levels of statements in docs/ir-spec.md 3.5. Every level has
// a statement before the nested one and a statement after it, so no level can be folded into its parent: the structurer has
// to cut the nest into outlines, and the emitter to write them as functions. The loops run twice each, so the 40 levels cost
// a few hundred turns at most. `deepIfs` has four `for` loops among 36 `if`/`else` levels; `deepLong` has `while` loops on a
// `long` counter among `if`s without `else`, and a long result.
public final class NestingDeep {
    static int deepIfs(int x) {
        int acc = 0;
        acc += x * 1;
        if ((acc & 7) != (1 & 7)) {
            acc += x * 2;
            if ((acc & 7) != (2 & 7)) {
                acc += x * 3;
                if ((acc & 7) != (3 & 7)) {
                    acc += x * 4;
                    if ((acc & 7) != (4 & 7)) {
                        acc += x * 5;
                        if ((acc & 7) != (5 & 7)) {
                            acc += x * 6;
                            for (int i6 = 0; i6 < 2; i6++) {
                                acc += x * 7;
                                if ((acc & 7) != (7 & 7)) {
                                    acc += x * 8;
                                    if ((acc & 7) != (8 & 7)) {
                                        acc += x * 9;
                                        if ((acc & 7) != (9 & 7)) {
                                            acc += x * 10;
                                            if ((acc & 7) != (10 & 7)) {
                                                acc += x * 11;
                                                if ((acc & 7) != (11 & 7)) {
                                                    acc += x * 12;
                                                    if ((acc & 7) != (12 & 7)) {
                                                        acc += x * 13;
                                                        if ((acc & 7) != (13 & 7)) {
                                                            acc += x * 14;
                                                            for (int i14 = 0; i14 < 2; i14++) {
                                                                acc += x * 15;
                                                                if ((acc & 7) != (15 & 7)) {
                                                                    acc += x * 16;
                                                                    if ((acc & 7) != (16 & 7)) {
                                                                        acc += x * 17;
                                                                        if ((acc & 7) != (17 & 7)) {
                                                                            acc += x * 18;
                                                                            if ((acc & 7) != (18 & 7)) {
                                                                                acc += x * 19;
                                                                                if ((acc & 7) != (19 & 7)) {
                                                                                    acc += x * 20;
                                                                                    if ((acc & 7) != (20 & 7)) {
                                                                                        acc += x * 21;
                                                                                        if ((acc & 7) != (21 & 7)) {
                                                                                            acc += x * 22;
                                                                                            for (int i22 = 0; i22 < 2; i22++) {
                                                                                                acc += x * 23;
                                                                                                if ((acc & 7) != (23 & 7)) {
                                                                                                    acc += x * 24;
                                                                                                    if ((acc & 7) != (24 & 7)) {
                                                                                                        acc += x * 25;
                                                                                                        if ((acc & 7) != (25 & 7)) {
                                                                                                            acc += x * 26;
                                                                                                            if ((acc & 7) != (26 & 7)) {
                                                                                                                acc += x * 27;
                                                                                                                if ((acc & 7) != (27 & 7)) {
                                                                                                                    acc += x * 28;
                                                                                                                    if ((acc & 7) != (28 & 7)) {
                                                                                                                        acc += x * 29;
                                                                                                                        if ((acc & 7) != (29 & 7)) {
                                                                                                                            acc += x * 30;
                                                                                                                            for (int i30 = 0; i30 < 2; i30++) {
                                                                                                                                acc += x * 31;
                                                                                                                                if ((acc & 7) != (31 & 7)) {
                                                                                                                                    acc += x * 32;
                                                                                                                                    if ((acc & 7) != (32 & 7)) {
                                                                                                                                        acc += x * 33;
                                                                                                                                        if ((acc & 7) != (33 & 7)) {
                                                                                                                                            acc += x * 34;
                                                                                                                                            if ((acc & 7) != (34 & 7)) {
                                                                                                                                                acc += x * 35;
                                                                                                                                                if ((acc & 7) != (35 & 7)) {
                                                                                                                                                    acc += x * 36;
                                                                                                                                                    if ((acc & 7) != (36 & 7)) {
                                                                                                                                                        acc += x * 37;
                                                                                                                                                        if ((acc & 7) != (37 & 7)) {
                                                                                                                                                            acc += x * 38;
                                                                                                                                                            if ((acc & 7) != (38 & 7)) {
                                                                                                                                                                acc += x * 39;
                                                                                                                                                                if ((acc & 7) != (39 & 7)) {
                                                                                                                                                                    acc += x * 40;
                                                                                                                                                                    if ((acc & 7) != (40 & 7)) {
                                                                                                                                                                        acc += x * 41 + 1;
                                                                                                                                                                    } else {
                                                                                                                                                                        acc -= 40;
                                                                                                                                                                    }
                                                                                                                                                                    acc ^= 40;
                                                                                                                                                                } else {
                                                                                                                                                                    acc -= 39;
                                                                                                                                                                }
                                                                                                                                                                acc ^= 39;
                                                                                                                                                            } else {
                                                                                                                                                                acc -= 38;
                                                                                                                                                            }
                                                                                                                                                            acc ^= 38;
                                                                                                                                                        } else {
                                                                                                                                                            acc -= 37;
                                                                                                                                                        }
                                                                                                                                                        acc ^= 37;
                                                                                                                                                    } else {
                                                                                                                                                        acc -= 36;
                                                                                                                                                    }
                                                                                                                                                    acc ^= 36;
                                                                                                                                                } else {
                                                                                                                                                    acc -= 35;
                                                                                                                                                }
                                                                                                                                                acc ^= 35;
                                                                                                                                            } else {
                                                                                                                                                acc -= 34;
                                                                                                                                            }
                                                                                                                                            acc ^= 34;
                                                                                                                                        } else {
                                                                                                                                            acc -= 33;
                                                                                                                                        }
                                                                                                                                        acc ^= 33;
                                                                                                                                    } else {
                                                                                                                                        acc -= 32;
                                                                                                                                    }
                                                                                                                                    acc ^= 32;
                                                                                                                                } else {
                                                                                                                                    acc -= 31;
                                                                                                                                }
                                                                                                                                acc ^= 31;
                                                                                                                                acc += i30;
                                                                                                                            }
                                                                                                                            acc ^= 30;
                                                                                                                        } else {
                                                                                                                            acc -= 29;
                                                                                                                        }
                                                                                                                        acc ^= 29;
                                                                                                                    } else {
                                                                                                                        acc -= 28;
                                                                                                                    }
                                                                                                                    acc ^= 28;
                                                                                                                } else {
                                                                                                                    acc -= 27;
                                                                                                                }
                                                                                                                acc ^= 27;
                                                                                                            } else {
                                                                                                                acc -= 26;
                                                                                                            }
                                                                                                            acc ^= 26;
                                                                                                        } else {
                                                                                                            acc -= 25;
                                                                                                        }
                                                                                                        acc ^= 25;
                                                                                                    } else {
                                                                                                        acc -= 24;
                                                                                                    }
                                                                                                    acc ^= 24;
                                                                                                } else {
                                                                                                    acc -= 23;
                                                                                                }
                                                                                                acc ^= 23;
                                                                                                acc += i22;
                                                                                            }
                                                                                            acc ^= 22;
                                                                                        } else {
                                                                                            acc -= 21;
                                                                                        }
                                                                                        acc ^= 21;
                                                                                    } else {
                                                                                        acc -= 20;
                                                                                    }
                                                                                    acc ^= 20;
                                                                                } else {
                                                                                    acc -= 19;
                                                                                }
                                                                                acc ^= 19;
                                                                            } else {
                                                                                acc -= 18;
                                                                            }
                                                                            acc ^= 18;
                                                                        } else {
                                                                            acc -= 17;
                                                                        }
                                                                        acc ^= 17;
                                                                    } else {
                                                                        acc -= 16;
                                                                    }
                                                                    acc ^= 16;
                                                                } else {
                                                                    acc -= 15;
                                                                }
                                                                acc ^= 15;
                                                                acc += i14;
                                                            }
                                                            acc ^= 14;
                                                        } else {
                                                            acc -= 13;
                                                        }
                                                        acc ^= 13;
                                                    } else {
                                                        acc -= 12;
                                                    }
                                                    acc ^= 12;
                                                } else {
                                                    acc -= 11;
                                                }
                                                acc ^= 11;
                                            } else {
                                                acc -= 10;
                                            }
                                            acc ^= 10;
                                        } else {
                                            acc -= 9;
                                        }
                                        acc ^= 9;
                                    } else {
                                        acc -= 8;
                                    }
                                    acc ^= 8;
                                } else {
                                    acc -= 7;
                                }
                                acc ^= 7;
                                acc += i6;
                            }
                            acc ^= 6;
                        } else {
                            acc -= 5;
                        }
                        acc ^= 5;
                    } else {
                        acc -= 4;
                    }
                    acc ^= 4;
                } else {
                    acc -= 3;
                }
                acc ^= 3;
            } else {
                acc -= 2;
            }
            acc ^= 2;
        } else {
            acc -= 1;
        }
        acc ^= 1;
        return acc;
    }
    static long deepLong(int x, long y) {
        long r = x;
        r += y >> 1;
        if (r + 1 > y - 5) {
            r += y >> 2;
            if (r + 2 > y - 10) {
                r += y >> 3;
                if (r + 3 > y - 15) {
                    r += y >> 4;
                    if (r + 4 > y - 20) {
                        r += y >> 5;
                        long k5 = 0;
                        while (k5 < 2) {
                            k5++;
                            r += y >> 6;
                            if (r + 6 > y - 30) {
                                r += y >> 0;
                                if (r + 7 > y - 35) {
                                    r += y >> 1;
                                    if (r + 8 > y - 40) {
                                        r += y >> 2;
                                        if (r + 9 > y - 45) {
                                            r += y >> 3;
                                            if (r + 10 > y - 50) {
                                                r += y >> 4;
                                                if (r + 11 > y - 55) {
                                                    r += y >> 5;
                                                    if (r + 12 > y - 60) {
                                                        r += y >> 6;
                                                        if (r + 13 > y - 65) {
                                                            r += y >> 0;
                                                            if (r + 14 > y - 70) {
                                                                r += y >> 1;
                                                                if (r + 15 > y - 75) {
                                                                    r += y >> 2;
                                                                    if (r + 16 > y - 80) {
                                                                        r += y >> 3;
                                                                        long k17 = 0;
                                                                        while (k17 < 2) {
                                                                            k17++;
                                                                            r += y >> 4;
                                                                            if (r + 18 > y - 90) {
                                                                                r += y >> 5;
                                                                                if (r + 19 > y - 95) {
                                                                                    r += y >> 6;
                                                                                    if (r + 20 > y - 100) {
                                                                                        r += y >> 0;
                                                                                        if (r + 21 > y - 105) {
                                                                                            r += y >> 1;
                                                                                            if (r + 22 > y - 110) {
                                                                                                r += y >> 2;
                                                                                                if (r + 23 > y - 115) {
                                                                                                    r += y >> 3;
                                                                                                    if (r + 24 > y - 120) {
                                                                                                        r += y >> 4;
                                                                                                        if (r + 25 > y - 125) {
                                                                                                            r += y >> 5;
                                                                                                            if (r + 26 > y - 130) {
                                                                                                                r += y >> 6;
                                                                                                                if (r + 27 > y - 135) {
                                                                                                                    r += y >> 0;
                                                                                                                    if (r + 28 > y - 140) {
                                                                                                                        r += y >> 1;
                                                                                                                        long k29 = 0;
                                                                                                                        while (k29 < 2) {
                                                                                                                            k29++;
                                                                                                                            r += y >> 2;
                                                                                                                            if (r + 30 > y - 150) {
                                                                                                                                r += y >> 3;
                                                                                                                                if (r + 31 > y - 155) {
                                                                                                                                    r += y >> 4;
                                                                                                                                    if (r + 32 > y - 160) {
                                                                                                                                        r += y >> 5;
                                                                                                                                        if (r + 33 > y - 165) {
                                                                                                                                            r += y >> 6;
                                                                                                                                            if (r + 34 > y - 170) {
                                                                                                                                                r += y >> 0;
                                                                                                                                                if (r + 35 > y - 175) {
                                                                                                                                                    r += y >> 1;
                                                                                                                                                    if (r + 36 > y - 180) {
                                                                                                                                                        r += y >> 2;
                                                                                                                                                        if (r + 37 > y - 185) {
                                                                                                                                                            r += y >> 3;
                                                                                                                                                            if (r + 38 > y - 190) {
                                                                                                                                                                r += y >> 4;
                                                                                                                                                                if (r + 39 > y - 195) {
                                                                                                                                                                    r += y >> 5;
                                                                                                                                                                    if (r + 40 > y - 200) {
                                                                                                                                                                        r = r * 3 + y;
                                                                                                                                                                    }
                                                                                                                                                                    r -= 40;
                                                                                                                                                                }
                                                                                                                                                                r -= 39;
                                                                                                                                                            }
                                                                                                                                                            r -= 38;
                                                                                                                                                        }
                                                                                                                                                        r -= 37;
                                                                                                                                                    }
                                                                                                                                                    r -= 36;
                                                                                                                                                }
                                                                                                                                                r -= 35;
                                                                                                                                            }
                                                                                                                                            r -= 34;
                                                                                                                                        }
                                                                                                                                        r -= 33;
                                                                                                                                    }
                                                                                                                                    r -= 32;
                                                                                                                                }
                                                                                                                                r -= 31;
                                                                                                                            }
                                                                                                                            r -= 30;
                                                                                                                        }
                                                                                                                        r -= 29;
                                                                                                                    }
                                                                                                                    r -= 28;
                                                                                                                }
                                                                                                                r -= 27;
                                                                                                            }
                                                                                                            r -= 26;
                                                                                                        }
                                                                                                        r -= 25;
                                                                                                    }
                                                                                                    r -= 24;
                                                                                                }
                                                                                                r -= 23;
                                                                                            }
                                                                                            r -= 22;
                                                                                        }
                                                                                        r -= 21;
                                                                                    }
                                                                                    r -= 20;
                                                                                }
                                                                                r -= 19;
                                                                            }
                                                                            r -= 18;
                                                                        }
                                                                        r -= 17;
                                                                    }
                                                                    r -= 16;
                                                                }
                                                                r -= 15;
                                                            }
                                                            r -= 14;
                                                        }
                                                        r -= 13;
                                                    }
                                                    r -= 12;
                                                }
                                                r -= 11;
                                            }
                                            r -= 10;
                                        }
                                        r -= 9;
                                    }
                                    r -= 8;
                                }
                                r -= 7;
                            }
                            r -= 6;
                        }
                        r -= 5;
                    }
                    r -= 4;
                }
                r -= 3;
            }
            r -= 2;
        }
        r -= 1;
        return r;
    }
}
