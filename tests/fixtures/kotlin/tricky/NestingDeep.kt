// achates-fixture
// source: tricky-source
// feature: NestingDeep
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:nesting-over-bound

package tricky

// Twin of the Java file. Loops and ifs nested 40 levels deep, past the limit of 32 levels of statements in docs/ir-spec.md 3.5. Every level has
// a statement before the nested one and a statement after it, so no level can be folded into its parent: the structurer has
// to cut the nest into outlines, and the emitter to write them as functions. The loops run twice each, so the 40 levels cost
// a few hundred turns at most. `deepIfs` has four `for` loops among 36 `if`/`else` levels; `deepLong` has `while` loops on a
// `long` counter among `if`s without `else`, and a long result.
fun deepIfs(x: Int): Int {
    var acc = 0
    acc += x * 1
    if ((acc and 7) != (1 and 7)) {
        acc += x * 2
        if ((acc and 7) != (2 and 7)) {
            acc += x * 3
            if ((acc and 7) != (3 and 7)) {
                acc += x * 4
                if ((acc and 7) != (4 and 7)) {
                    acc += x * 5
                    if ((acc and 7) != (5 and 7)) {
                        acc += x * 6
                        for (i6 in 0 until 2) {
                            acc += x * 7
                            if ((acc and 7) != (7 and 7)) {
                                acc += x * 8
                                if ((acc and 7) != (8 and 7)) {
                                    acc += x * 9
                                    if ((acc and 7) != (9 and 7)) {
                                        acc += x * 10
                                        if ((acc and 7) != (10 and 7)) {
                                            acc += x * 11
                                            if ((acc and 7) != (11 and 7)) {
                                                acc += x * 12
                                                if ((acc and 7) != (12 and 7)) {
                                                    acc += x * 13
                                                    if ((acc and 7) != (13 and 7)) {
                                                        acc += x * 14
                                                        for (i14 in 0 until 2) {
                                                            acc += x * 15
                                                            if ((acc and 7) != (15 and 7)) {
                                                                acc += x * 16
                                                                if ((acc and 7) != (16 and 7)) {
                                                                    acc += x * 17
                                                                    if ((acc and 7) != (17 and 7)) {
                                                                        acc += x * 18
                                                                        if ((acc and 7) != (18 and 7)) {
                                                                            acc += x * 19
                                                                            if ((acc and 7) != (19 and 7)) {
                                                                                acc += x * 20
                                                                                if ((acc and 7) != (20 and 7)) {
                                                                                    acc += x * 21
                                                                                    if ((acc and 7) != (21 and 7)) {
                                                                                        acc += x * 22
                                                                                        for (i22 in 0 until 2) {
                                                                                            acc += x * 23
                                                                                            if ((acc and 7) != (23 and 7)) {
                                                                                                acc += x * 24
                                                                                                if ((acc and 7) != (24 and 7)) {
                                                                                                    acc += x * 25
                                                                                                    if ((acc and 7) != (25 and 7)) {
                                                                                                        acc += x * 26
                                                                                                        if ((acc and 7) != (26 and 7)) {
                                                                                                            acc += x * 27
                                                                                                            if ((acc and 7) != (27 and 7)) {
                                                                                                                acc += x * 28
                                                                                                                if ((acc and 7) != (28 and 7)) {
                                                                                                                    acc += x * 29
                                                                                                                    if ((acc and 7) != (29 and 7)) {
                                                                                                                        acc += x * 30
                                                                                                                        for (i30 in 0 until 2) {
                                                                                                                            acc += x * 31
                                                                                                                            if ((acc and 7) != (31 and 7)) {
                                                                                                                                acc += x * 32
                                                                                                                                if ((acc and 7) != (32 and 7)) {
                                                                                                                                    acc += x * 33
                                                                                                                                    if ((acc and 7) != (33 and 7)) {
                                                                                                                                        acc += x * 34
                                                                                                                                        if ((acc and 7) != (34 and 7)) {
                                                                                                                                            acc += x * 35
                                                                                                                                            if ((acc and 7) != (35 and 7)) {
                                                                                                                                                acc += x * 36
                                                                                                                                                if ((acc and 7) != (36 and 7)) {
                                                                                                                                                    acc += x * 37
                                                                                                                                                    if ((acc and 7) != (37 and 7)) {
                                                                                                                                                        acc += x * 38
                                                                                                                                                        if ((acc and 7) != (38 and 7)) {
                                                                                                                                                            acc += x * 39
                                                                                                                                                            if ((acc and 7) != (39 and 7)) {
                                                                                                                                                                acc += x * 40
                                                                                                                                                                if ((acc and 7) != (40 and 7)) {
                                                                                                                                                                    acc += x * 41 + 1
                                                                                                                                                                } else {
                                                                                                                                                                    acc -= 40
                                                                                                                                                                }
                                                                                                                                                                acc = acc xor 40
                                                                                                                                                            } else {
                                                                                                                                                                acc -= 39
                                                                                                                                                            }
                                                                                                                                                            acc = acc xor 39
                                                                                                                                                        } else {
                                                                                                                                                            acc -= 38
                                                                                                                                                        }
                                                                                                                                                        acc = acc xor 38
                                                                                                                                                    } else {
                                                                                                                                                        acc -= 37
                                                                                                                                                    }
                                                                                                                                                    acc = acc xor 37
                                                                                                                                                } else {
                                                                                                                                                    acc -= 36
                                                                                                                                                }
                                                                                                                                                acc = acc xor 36
                                                                                                                                            } else {
                                                                                                                                                acc -= 35
                                                                                                                                            }
                                                                                                                                            acc = acc xor 35
                                                                                                                                        } else {
                                                                                                                                            acc -= 34
                                                                                                                                        }
                                                                                                                                        acc = acc xor 34
                                                                                                                                    } else {
                                                                                                                                        acc -= 33
                                                                                                                                    }
                                                                                                                                    acc = acc xor 33
                                                                                                                                } else {
                                                                                                                                    acc -= 32
                                                                                                                                }
                                                                                                                                acc = acc xor 32
                                                                                                                            } else {
                                                                                                                                acc -= 31
                                                                                                                            }
                                                                                                                            acc = acc xor 31
                                                                                                                            acc += i30
                                                                                                                        }
                                                                                                                        acc = acc xor 30
                                                                                                                    } else {
                                                                                                                        acc -= 29
                                                                                                                    }
                                                                                                                    acc = acc xor 29
                                                                                                                } else {
                                                                                                                    acc -= 28
                                                                                                                }
                                                                                                                acc = acc xor 28
                                                                                                            } else {
                                                                                                                acc -= 27
                                                                                                            }
                                                                                                            acc = acc xor 27
                                                                                                        } else {
                                                                                                            acc -= 26
                                                                                                        }
                                                                                                        acc = acc xor 26
                                                                                                    } else {
                                                                                                        acc -= 25
                                                                                                    }
                                                                                                    acc = acc xor 25
                                                                                                } else {
                                                                                                    acc -= 24
                                                                                                }
                                                                                                acc = acc xor 24
                                                                                            } else {
                                                                                                acc -= 23
                                                                                            }
                                                                                            acc = acc xor 23
                                                                                            acc += i22
                                                                                        }
                                                                                        acc = acc xor 22
                                                                                    } else {
                                                                                        acc -= 21
                                                                                    }
                                                                                    acc = acc xor 21
                                                                                } else {
                                                                                    acc -= 20
                                                                                }
                                                                                acc = acc xor 20
                                                                            } else {
                                                                                acc -= 19
                                                                            }
                                                                            acc = acc xor 19
                                                                        } else {
                                                                            acc -= 18
                                                                        }
                                                                        acc = acc xor 18
                                                                    } else {
                                                                        acc -= 17
                                                                    }
                                                                    acc = acc xor 17
                                                                } else {
                                                                    acc -= 16
                                                                }
                                                                acc = acc xor 16
                                                            } else {
                                                                acc -= 15
                                                            }
                                                            acc = acc xor 15
                                                            acc += i14
                                                        }
                                                        acc = acc xor 14
                                                    } else {
                                                        acc -= 13
                                                    }
                                                    acc = acc xor 13
                                                } else {
                                                    acc -= 12
                                                }
                                                acc = acc xor 12
                                            } else {
                                                acc -= 11
                                            }
                                            acc = acc xor 11
                                        } else {
                                            acc -= 10
                                        }
                                        acc = acc xor 10
                                    } else {
                                        acc -= 9
                                    }
                                    acc = acc xor 9
                                } else {
                                    acc -= 8
                                }
                                acc = acc xor 8
                            } else {
                                acc -= 7
                            }
                            acc = acc xor 7
                            acc += i6
                        }
                        acc = acc xor 6
                    } else {
                        acc -= 5
                    }
                    acc = acc xor 5
                } else {
                    acc -= 4
                }
                acc = acc xor 4
            } else {
                acc -= 3
            }
            acc = acc xor 3
        } else {
            acc -= 2
        }
        acc = acc xor 2
    } else {
        acc -= 1
    }
    acc = acc xor 1
    return acc
}
fun deepLong(x: Int, y: Long): Long {
    var r = x.toLong()
    r += y shr 1
    if (r + 1 > y - 5) {
        r += y shr 2
        if (r + 2 > y - 10) {
            r += y shr 3
            if (r + 3 > y - 15) {
                r += y shr 4
                if (r + 4 > y - 20) {
                    r += y shr 5
                    var k5 = 0L
                    while (k5 < 2L) {
                        k5++
                        r += y shr 6
                        if (r + 6 > y - 30) {
                            r += y shr 0
                            if (r + 7 > y - 35) {
                                r += y shr 1
                                if (r + 8 > y - 40) {
                                    r += y shr 2
                                    if (r + 9 > y - 45) {
                                        r += y shr 3
                                        if (r + 10 > y - 50) {
                                            r += y shr 4
                                            if (r + 11 > y - 55) {
                                                r += y shr 5
                                                if (r + 12 > y - 60) {
                                                    r += y shr 6
                                                    if (r + 13 > y - 65) {
                                                        r += y shr 0
                                                        if (r + 14 > y - 70) {
                                                            r += y shr 1
                                                            if (r + 15 > y - 75) {
                                                                r += y shr 2
                                                                if (r + 16 > y - 80) {
                                                                    r += y shr 3
                                                                    var k17 = 0L
                                                                    while (k17 < 2L) {
                                                                        k17++
                                                                        r += y shr 4
                                                                        if (r + 18 > y - 90) {
                                                                            r += y shr 5
                                                                            if (r + 19 > y - 95) {
                                                                                r += y shr 6
                                                                                if (r + 20 > y - 100) {
                                                                                    r += y shr 0
                                                                                    if (r + 21 > y - 105) {
                                                                                        r += y shr 1
                                                                                        if (r + 22 > y - 110) {
                                                                                            r += y shr 2
                                                                                            if (r + 23 > y - 115) {
                                                                                                r += y shr 3
                                                                                                if (r + 24 > y - 120) {
                                                                                                    r += y shr 4
                                                                                                    if (r + 25 > y - 125) {
                                                                                                        r += y shr 5
                                                                                                        if (r + 26 > y - 130) {
                                                                                                            r += y shr 6
                                                                                                            if (r + 27 > y - 135) {
                                                                                                                r += y shr 0
                                                                                                                if (r + 28 > y - 140) {
                                                                                                                    r += y shr 1
                                                                                                                    var k29 = 0L
                                                                                                                    while (k29 < 2L) {
                                                                                                                        k29++
                                                                                                                        r += y shr 2
                                                                                                                        if (r + 30 > y - 150) {
                                                                                                                            r += y shr 3
                                                                                                                            if (r + 31 > y - 155) {
                                                                                                                                r += y shr 4
                                                                                                                                if (r + 32 > y - 160) {
                                                                                                                                    r += y shr 5
                                                                                                                                    if (r + 33 > y - 165) {
                                                                                                                                        r += y shr 6
                                                                                                                                        if (r + 34 > y - 170) {
                                                                                                                                            r += y shr 0
                                                                                                                                            if (r + 35 > y - 175) {
                                                                                                                                                r += y shr 1
                                                                                                                                                if (r + 36 > y - 180) {
                                                                                                                                                    r += y shr 2
                                                                                                                                                    if (r + 37 > y - 185) {
                                                                                                                                                        r += y shr 3
                                                                                                                                                        if (r + 38 > y - 190) {
                                                                                                                                                            r += y shr 4
                                                                                                                                                            if (r + 39 > y - 195) {
                                                                                                                                                                r += y shr 5
                                                                                                                                                                if (r + 40 > y - 200) {
                                                                                                                                                                    r = r * 3 + y
                                                                                                                                                                }
                                                                                                                                                                r -= 40
                                                                                                                                                            }
                                                                                                                                                            r -= 39
                                                                                                                                                        }
                                                                                                                                                        r -= 38
                                                                                                                                                    }
                                                                                                                                                    r -= 37
                                                                                                                                                }
                                                                                                                                                r -= 36
                                                                                                                                            }
                                                                                                                                            r -= 35
                                                                                                                                        }
                                                                                                                                        r -= 34
                                                                                                                                    }
                                                                                                                                    r -= 33
                                                                                                                                }
                                                                                                                                r -= 32
                                                                                                                            }
                                                                                                                            r -= 31
                                                                                                                        }
                                                                                                                        r -= 30
                                                                                                                    }
                                                                                                                    r -= 29
                                                                                                                }
                                                                                                                r -= 28
                                                                                                            }
                                                                                                            r -= 27
                                                                                                        }
                                                                                                        r -= 26
                                                                                                    }
                                                                                                    r -= 25
                                                                                                }
                                                                                                r -= 24
                                                                                            }
                                                                                            r -= 23
                                                                                        }
                                                                                        r -= 22
                                                                                    }
                                                                                    r -= 21
                                                                                }
                                                                                r -= 20
                                                                            }
                                                                            r -= 19
                                                                        }
                                                                        r -= 18
                                                                    }
                                                                    r -= 17
                                                                }
                                                                r -= 16
                                                            }
                                                            r -= 15
                                                        }
                                                        r -= 14
                                                    }
                                                    r -= 13
                                                }
                                                r -= 12
                                            }
                                            r -= 11
                                        }
                                        r -= 10
                                    }
                                    r -= 9
                                }
                                r -= 8
                            }
                            r -= 7
                        }
                        r -= 6
                    }
                    r -= 5
                }
                r -= 4
            }
            r -= 3
        }
        r -= 2
    }
    r -= 1
    return r
}
