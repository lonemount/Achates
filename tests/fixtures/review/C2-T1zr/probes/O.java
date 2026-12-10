package t;

// Thirty-two nested ifs are the fewest whose inside the structurer outlines (a statement `outlined`).
public class O {
    // J1's shape; an outlined statement follows the join and nothing reads b again
    public static int o1(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int v = 0;
        if (n > 0) {
            if (n > 1) {
                if (n > 2) {
                    if (n > 3) {
                        if (n > 4) {
                            if (n > 5) {
                                if (n > 6) {
                                    if (n > 7) {
                                        if (n > 8) {
                                            if (n > 9) {
                                                if (n > 10) {
                                                    if (n > 11) {
                                                        if (n > 12) {
                                                            if (n > 13) {
                                                                if (n > 14) {
                                                                    if (n > 15) {
                                                                        if (n > 16) {
                                                                            if (n > 17) {
                                                                                if (n > 18) {
                                                                                    if (n > 19) {
                                                                                        if (n > 20) {
                                                                                            if (n > 21) {
                                                                                                if (n > 22) {
                                                                                                    if (n > 23) {
                                                                                                        if (n > 24) {
                                                                                                            if (n > 25) {
                                                                                                                if (n > 26) {
                                                                                                                    if (n > 27) {
                                                                                                                        if (n > 28) {
                                                                                                                            if (n > 29) {
                                                                                                                                if (n > 30) {
                                                                                                                                    if (n > 31) {
                                                                                                                                        v = v + 1;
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
        return k0 + v + c;
    }
    // control: b is never rebound
    public static int o2(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        int v = 0;
        if (n > 0) {
            if (n > 1) {
                if (n > 2) {
                    if (n > 3) {
                        if (n > 4) {
                            if (n > 5) {
                                if (n > 6) {
                                    if (n > 7) {
                                        if (n > 8) {
                                            if (n > 9) {
                                                if (n > 10) {
                                                    if (n > 11) {
                                                        if (n > 12) {
                                                            if (n > 13) {
                                                                if (n > 14) {
                                                                    if (n > 15) {
                                                                        if (n > 16) {
                                                                            if (n > 17) {
                                                                                if (n > 18) {
                                                                                    if (n > 19) {
                                                                                        if (n > 20) {
                                                                                            if (n > 21) {
                                                                                                if (n > 22) {
                                                                                                    if (n > 23) {
                                                                                                        if (n > 24) {
                                                                                                            if (n > 25) {
                                                                                                                if (n > 26) {
                                                                                                                    if (n > 27) {
                                                                                                                        if (n > 28) {
                                                                                                                            if (n > 29) {
                                                                                                                                if (n > 30) {
                                                                                                                                    if (n > 31) {
                                                                                                                                        v = v + 1;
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
        return k0 + v + c + b;
    }
    // J2's shape; an outlined statement follows the second helper join and nothing reads a again
    static int o3(int a, int n) {
        if (n <= 0) { return n; }
        int s1 = 3;
        if (n != 5) { s1 = a; }
        int s0 = 9057;
        if (n > s1) { s0 = a; }
        int v = 0;
        if (n > 0) {
            if (n > 1) {
                if (n > 2) {
                    if (n > 3) {
                        if (n > 4) {
                            if (n > 5) {
                                if (n > 6) {
                                    if (n > 7) {
                                        if (n > 8) {
                                            if (n > 9) {
                                                if (n > 10) {
                                                    if (n > 11) {
                                                        if (n > 12) {
                                                            if (n > 13) {
                                                                if (n > 14) {
                                                                    if (n > 15) {
                                                                        if (n > 16) {
                                                                            if (n > 17) {
                                                                                if (n > 18) {
                                                                                    if (n > 19) {
                                                                                        if (n > 20) {
                                                                                            if (n > 21) {
                                                                                                if (n > 22) {
                                                                                                    if (n > 23) {
                                                                                                        if (n > 24) {
                                                                                                            if (n > 25) {
                                                                                                                if (n > 26) {
                                                                                                                    if (n > 27) {
                                                                                                                        if (n > 28) {
                                                                                                                            if (n > 29) {
                                                                                                                                if (n > 30) {
                                                                                                                                    if (n > 31) {
                                                                                                                                        v = v + 1;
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
        return o3(s0, n - 1) * v;
    }
    // the outline's body reads the rebound b: the plant's control
    public static int o4(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int v = 0;
        if (n > 0) {
            if (n > 1) {
                if (n > 2) {
                    if (n > 3) {
                        if (n > 4) {
                            if (n > 5) {
                                if (n > 6) {
                                    if (n > 7) {
                                        if (n > 8) {
                                            if (n > 9) {
                                                if (n > 10) {
                                                    if (n > 11) {
                                                        if (n > 12) {
                                                            if (n > 13) {
                                                                if (n > 14) {
                                                                    if (n > 15) {
                                                                        if (n > 16) {
                                                                            if (n > 17) {
                                                                                if (n > 18) {
                                                                                    if (n > 19) {
                                                                                        if (n > 20) {
                                                                                            if (n > 21) {
                                                                                                if (n > 22) {
                                                                                                    if (n > 23) {
                                                                                                        if (n > 24) {
                                                                                                            if (n > 25) {
                                                                                                                if (n > 26) {
                                                                                                                    if (n > 27) {
                                                                                                                        if (n > 28) {
                                                                                                                            if (n > 29) {
                                                                                                                                if (n > 30) {
                                                                                                                                    if (n > 31) {
                                                                                                                                        v = v + b;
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
        return k0 + v + c;
    }
}
