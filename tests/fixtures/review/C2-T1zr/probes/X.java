package t;

// Round 2: an `outlined` statement inside the loop that follows the join (the F1 and F3 repairs together): the scan
// reads the outline's body in place inside the loop's body. Thirty-two nested ifs are the fewest whose inside the
// structurer outlines. Honest shapes; every theorem must close.
public class X {
    // J1's shape; the later loop binds b before its outlined statement reads it, and the method reads b after the loop
    public static int x1(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        int v = 0;
        do {
            k1 += 1;
            b = k1;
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
                                                                                                                                            v = b + k1;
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
        } while (k1 < 2);
        return k0 + v + b + c;
    }
    // the same with a `continue` of the loop inside the nest and a statement after it
    public static int x2(int b, int n) {
        int k0 = 0;
        int c = 0;
        do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 14);
        if (n > 0) { b = 1; }
        int k1 = 0;
        int v = 0;
        do {
            k1 += 1;
            b = k1;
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
                                                                                                                                            v += b;
                                                                                                                                            continue;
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
            v += 1;
        } while (k1 < 2);
        return k0 + v + b + c;
    }
}
