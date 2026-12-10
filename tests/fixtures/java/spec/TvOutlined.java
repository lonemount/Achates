// achates-fixture
// source: jvm-spec
// feature: TvOutlined
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-outlined, tricky:nesting-over-bound

package spec;

// Translation validation (M12-F1): an outlined region (docs/ir-spec.md 3.5). An `if` nested 40 levels deep, past the 32 levels of statements a
// body may hold, with a statement before and after the nested one on every level, so the structurer must cut the nest into outlines and the
// semantics runs `outlined` as the statements of the outline in place. `shallow` is the same shape at 3 levels and stays in the body.
public final class TvOutlined {
    static int deep(int x) {
        int s = 0;
        s += 1;
        if ((x >> 0 & 1) == 0 || x == 0) {
            s += 2;
            if ((x >> 1 & 1) == 0 || x == 1) {
                s += 3;
                if ((x >> 2 & 1) == 0 || x == 2) {
                    s += 4;
                    if ((x >> 3 & 1) == 0 || x == 3) {
                        s += 5;
                        if ((x >> 4 & 1) == 0 || x == 4) {
                            s += 6;
                            if ((x >> 5 & 1) == 0 || x == 5) {
                                s += 7;
                                if ((x >> 6 & 1) == 0 || x == 6) {
                                    s += 8;
                                    if ((x >> 7 & 1) == 0 || x == 7) {
                                        s += 9;
                                        if ((x >> 8 & 1) == 0 || x == 8) {
                                            s += 10;
                                            if ((x >> 9 & 1) == 0 || x == 9) {
                                                s += 11;
                                                if ((x >> 10 & 1) == 0 || x == 10) {
                                                    s += 12;
                                                    if ((x >> 11 & 1) == 0 || x == 11) {
                                                        s += 13;
                                                        if ((x >> 12 & 1) == 0 || x == 12) {
                                                            s += 14;
                                                            if ((x >> 13 & 1) == 0 || x == 13) {
                                                                s += 15;
                                                                if ((x >> 14 & 1) == 0 || x == 14) {
                                                                    s += 16;
                                                                    if ((x >> 15 & 1) == 0 || x == 15) {
                                                                        s += 17;
                                                                        if ((x >> 16 & 1) == 0 || x == 16) {
                                                                            s += 18;
                                                                            if ((x >> 17 & 1) == 0 || x == 17) {
                                                                                s += 19;
                                                                                if ((x >> 18 & 1) == 0 || x == 18) {
                                                                                    s += 20;
                                                                                    if ((x >> 19 & 1) == 0 || x == 19) {
                                                                                        s += 21;
                                                                                        if ((x >> 20 & 1) == 0 || x == 20) {
                                                                                            s += 22;
                                                                                            if ((x >> 21 & 1) == 0 || x == 21) {
                                                                                                s += 23;
                                                                                                if ((x >> 22 & 1) == 0 || x == 22) {
                                                                                                    s += 24;
                                                                                                    if ((x >> 23 & 1) == 0 || x == 23) {
                                                                                                        s += 25;
                                                                                                        if ((x >> 24 & 1) == 0 || x == 24) {
                                                                                                            s += 26;
                                                                                                            if ((x >> 25 & 1) == 0 || x == 25) {
                                                                                                                s += 27;
                                                                                                                if ((x >> 26 & 1) == 0 || x == 26) {
                                                                                                                    s += 28;
                                                                                                                    if ((x >> 27 & 1) == 0 || x == 27) {
                                                                                                                        s += 29;
                                                                                                                        if ((x >> 28 & 1) == 0 || x == 28) {
                                                                                                                            s += 30;
                                                                                                                            if ((x >> 29 & 1) == 0 || x == 29) {
                                                                                                                                s += 31;
                                                                                                                                if ((x >> 0 & 1) == 0 || x == 30) {
                                                                                                                                    s += 32;
                                                                                                                                    if ((x >> 1 & 1) == 0 || x == 31) {
                                                                                                                                        s += 33;
                                                                                                                                        if ((x >> 2 & 1) == 0 || x == 32) {
                                                                                                                                            s += 34;
                                                                                                                                            if ((x >> 3 & 1) == 0 || x == 33) {
                                                                                                                                                s += 35;
                                                                                                                                                if ((x >> 4 & 1) == 0 || x == 34) {
                                                                                                                                                    s += 36;
                                                                                                                                                    if ((x >> 5 & 1) == 0 || x == 35) {
                                                                                                                                                        s += 37;
                                                                                                                                                        if ((x >> 6 & 1) == 0 || x == 36) {
                                                                                                                                                            s += 38;
                                                                                                                                                            if ((x >> 7 & 1) == 0 || x == 37) {
                                                                                                                                                                s += 39;
                                                                                                                                                                if ((x >> 8 & 1) == 0 || x == 38) {
                                                                                                                                                                    s += 40;
                                                                                                                                                                    if ((x >> 9 & 1) == 0 || x == 39) {
                                                                                                                                                                        s += 1;
                                                                                                                                                                    } else {
                                                                                                                                                                        s -= 1;
                                                                                                                                                                    }
                                                                                                                                                                    s ^= 276;
                                                                                                                                                                } else {
                                                                                                                                                                    s -= 1;
                                                                                                                                                                }
                                                                                                                                                                s ^= 269;
                                                                                                                                                            } else {
                                                                                                                                                                s -= 1;
                                                                                                                                                            }
                                                                                                                                                            s ^= 262;
                                                                                                                                                        } else {
                                                                                                                                                            s -= 1;
                                                                                                                                                        }
                                                                                                                                                        s ^= 255;
                                                                                                                                                    } else {
                                                                                                                                                        s -= 1;
                                                                                                                                                    }
                                                                                                                                                    s ^= 248;
                                                                                                                                                } else {
                                                                                                                                                    s -= 1;
                                                                                                                                                }
                                                                                                                                                s ^= 241;
                                                                                                                                            } else {
                                                                                                                                                s -= 1;
                                                                                                                                            }
                                                                                                                                            s ^= 234;
                                                                                                                                        } else {
                                                                                                                                            s -= 1;
                                                                                                                                        }
                                                                                                                                        s ^= 227;
                                                                                                                                    } else {
                                                                                                                                        s -= 1;
                                                                                                                                    }
                                                                                                                                    s ^= 220;
                                                                                                                                } else {
                                                                                                                                    s -= 1;
                                                                                                                                }
                                                                                                                                s ^= 213;
                                                                                                                            } else {
                                                                                                                                s -= 1;
                                                                                                                            }
                                                                                                                            s ^= 206;
                                                                                                                        } else {
                                                                                                                            s -= 1;
                                                                                                                        }
                                                                                                                        s ^= 199;
                                                                                                                    } else {
                                                                                                                        s -= 1;
                                                                                                                    }
                                                                                                                    s ^= 192;
                                                                                                                } else {
                                                                                                                    s -= 1;
                                                                                                                }
                                                                                                                s ^= 185;
                                                                                                            } else {
                                                                                                                s -= 1;
                                                                                                            }
                                                                                                            s ^= 178;
                                                                                                        } else {
                                                                                                            s -= 1;
                                                                                                        }
                                                                                                        s ^= 171;
                                                                                                    } else {
                                                                                                        s -= 1;
                                                                                                    }
                                                                                                    s ^= 164;
                                                                                                } else {
                                                                                                    s -= 1;
                                                                                                }
                                                                                                s ^= 157;
                                                                                            } else {
                                                                                                s -= 1;
                                                                                            }
                                                                                            s ^= 150;
                                                                                        } else {
                                                                                            s -= 1;
                                                                                        }
                                                                                        s ^= 143;
                                                                                    } else {
                                                                                        s -= 1;
                                                                                    }
                                                                                    s ^= 136;
                                                                                } else {
                                                                                    s -= 1;
                                                                                }
                                                                                s ^= 129;
                                                                            } else {
                                                                                s -= 1;
                                                                            }
                                                                            s ^= 122;
                                                                        } else {
                                                                            s -= 1;
                                                                        }
                                                                        s ^= 115;
                                                                    } else {
                                                                        s -= 1;
                                                                    }
                                                                    s ^= 108;
                                                                } else {
                                                                    s -= 1;
                                                                }
                                                                s ^= 101;
                                                            } else {
                                                                s -= 1;
                                                            }
                                                            s ^= 94;
                                                        } else {
                                                            s -= 1;
                                                        }
                                                        s ^= 87;
                                                    } else {
                                                        s -= 1;
                                                    }
                                                    s ^= 80;
                                                } else {
                                                    s -= 1;
                                                }
                                                s ^= 73;
                                            } else {
                                                s -= 1;
                                            }
                                            s ^= 66;
                                        } else {
                                            s -= 1;
                                        }
                                        s ^= 59;
                                    } else {
                                        s -= 1;
                                    }
                                    s ^= 52;
                                } else {
                                    s -= 1;
                                }
                                s ^= 45;
                            } else {
                                s -= 1;
                            }
                            s ^= 38;
                        } else {
                            s -= 1;
                        }
                        s ^= 31;
                    } else {
                        s -= 1;
                    }
                    s ^= 24;
                } else {
                    s -= 1;
                }
                s ^= 17;
            } else {
                s -= 1;
            }
            s ^= 10;
        } else {
            s -= 1;
        }
        s ^= 3;
        return s;
    }
    static int shallow(int x) {
        int s = 0;
        if (x > 0) {
            s += 1;
            if (x > 5) {
                s += 2;
            }
            s ^= 5;
        }
        return s;
    }
}
