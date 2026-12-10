// achates-fixture
// source: jvm-spec
// feature: ObjSealedField
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: radiusOf
// method: kindOf
// method: bothKinds
// method: withScalar
// method: Holder#radius()I
// method: repeatRead
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class

package spec

// The Kotlin twin of the Java file: a sealed class as the type of a field (`@JvmField val s: Shape` of `Holder`), read into a local, tested and
// narrowed: ACCEPT (docs/ownership.md 3.1 and 4, the path `(P(0), .s)` with the node's variants as its classes). `repeatRead` writes
// `h.s is Circle` and then `h.s as Circle`: kotlinc reads the field twice (and checks the second read with `Intrinsics.checkNotNull`,
// L29's two-argument row), so the cast is of a new value that no test proved (3.1, "Repeated property reads (N14)"): `UNSUPPORTED_INSN:checkcast`.

sealed class Shape

class Circle(@JvmField val r: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Circle = Circle(seed)
    }
}

class Rect(@JvmField val w: Int, @JvmField val h: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Rect = Rect(seed, seed + 1)
    }
}

class Holder(@JvmField val s: Shape, @JvmField val n: Int) {
    fun radius(): Int {
        val t = s
        if (t is Circle) return t.r
        return -1
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Holder = Holder(if (Math.floorMod(seed, 2) == 0) Circle(seed) else Rect(seed, seed + 1), seed)
    }
}

fun radiusOf(h: Holder): Int {
    val s = h.s
    if (s is Circle) return s.r
    return -1
}

fun kindOf(h: Holder): Int {
    val s = h.s
    if (s is Circle) return 1
    if (s is Rect) return 2
    return 0
}

fun bothKinds(a: Holder, b: Holder): Int = kindOf(a) * 10 + kindOf(b)

fun withScalar(h: Holder): Int {
    val s = h.s
    if (s is Rect) return s.w * h.n + s.h
    return h.n
}

fun repeatRead(h: Holder): Int {
    if (h.s is Circle) return (h.s as Circle).r
    return -1
}
