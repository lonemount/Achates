package review3t4a6w

// M6-T1c reviewer step, review/M3-T4a check 10 (no fixture marker: a helper program, lifted into documents/M6WriteBack.ir.json). F5: a
// write-back to an M(p) call argument (docs/ownership.md 9, E2: "happens only in the present case"), at a bare root and through field
// steps. docs/naming.md, "Calls", "A maybe-null argument's write-back (M6, E2)" (builder-trusted's F5 text) gives it as
// `let R ← if _root_.Java.isnull x then .ok R else (do S₁; …; Sₘ; .ok R)`; the shapes below the first three are the F5 step's.
class Box(@JvmField var v: IntArray?) {
    constructor() : this(null)
}

fun fillN(a: IntArray?) {
    if (a != null && a.size > 0) a[0] = 7
}

fun passFill(a: IntArray?): Int {
    fillN(a)
    return if (a == null) -1 else a[0]
}

fun fillField(b: Box) {
    fillN(b.v)
}

// two field steps: the read down to the last parent is one of the lines inside the present arm
class Outer(@JvmField val inner: Box)

fun fillDeep(o: Outer) {
    fillN(o.inner.v)
}

fun fill2(a: IntArray?, b: IntArray?) {
    if (a != null && a.size > 0) a[0] = 1
    if (b != null && b.size > 0) b[0] = 2
}

// two M(p) arguments of one call, one conditional each in parameter order; then an ordinary argument before an M(p) one
fun passTwo(a: IntArray?, b: IntArray?, c: IntArray) {
    fill2(a, b)
    fill2(c, a)
}

fun fillCount(a: IntArray?): Int {
    if (a == null) return 0
    if (a.size > 0) a[0] = 3
    return a.size
}

// the result's line after the conditional write-back
fun passCount(a: IntArray?): Int {
    val n = fillCount(a)
    return n + 1
}

// an M(A(0)) argument: an allocation root that may be null (E3's placeholder at the entry)
fun passLocal(k: Int): Int {
    val a: IntArray? = if (k > 0) IntArray(k) else null
    fillN(a)
    return if (a == null) -1 else a[0]
}

// a callee with a reference result and a kept root after the conditional write-back
fun fillMake(a: IntArray?): IntArray {
    fillN(a)
    return IntArray(2)
}

fun passMake(a: IntArray?): Int {
    val r = fillMake(a)
    r[1] = 5
    return r[0] + r[1]
}

// a constructor that writes its declared parameter: the receiver's tree first, then the conditional
class Filler(a: IntArray?) {
    init { fillN(a) }
}

fun passNew(a: IntArray?): Int {
    Filler(a)
    return if (a == null) 0 else a.size
}

// a write-back in a loop: the conditional rebinds a root that the loop hands back
fun passLoop(a: IntArray?, k: Int) {
    var i = 0
    while (i < k) {
        fillN(a)
        i++
    }
}

// a JDK model's write-back: kotlinc checks a nullable before a platform-typed parameter (check.nonnull), so the argument is P(0), no M(p)
fun jdkFill(a: IntArray?) {
    java.util.Arrays.fill(a, 7)
}

// E3 through an outline: the only M(p) of the method is a call nested 34 levels deep, which the structurer outlines (ir-spec 3.5:
// at most 32 levels), and the method keeps an allocation root (docs/naming.md: "an `M(p)` at any use in the method or its outlines")
fun passOutlined(k: Int, a: IntArray?): Int {
    val b = IntArray(1)
    if (k > 0) {
        if (k > 1) {
            if (k > 2) {
                if (k > 3) {
                    if (k > 4) {
                        if (k > 5) {
                            if (k > 6) {
                                if (k > 7) {
                                    if (k > 8) {
                                        if (k > 9) {
                                            if (k > 10) {
                                                if (k > 11) {
                                                    if (k > 12) {
                                                        if (k > 13) {
                                                            if (k > 14) {
                                                                if (k > 15) {
                                                                    if (k > 16) {
                                                                        if (k > 17) {
                                                                            if (k > 18) {
                                                                                if (k > 19) {
                                                                                    if (k > 20) {
                                                                                        if (k > 21) {
                                                                                            if (k > 22) {
                                                                                                if (k > 23) {
                                                                                                    if (k > 24) {
                                                                                                        if (k > 25) {
                                                                                                            if (k > 26) {
                                                                                                                if (k > 27) {
                                                                                                                    if (k > 28) {
                                                                                                                        if (k > 29) {
                                                                                                                            if (k > 30) {
                                                                                                                                if (k > 31) {
                                                                                                                                    if (k > 32) {
                                                                                                                                        if (k > 33) {
                                                                                                                                            fillN(a)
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
    b[0] = k
    return b[0]
}
