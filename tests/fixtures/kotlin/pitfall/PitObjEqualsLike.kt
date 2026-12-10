// achates-fixture
// source: pitfall
// feature: PitObjEqualsLike
// compilers: kotlinc
// milestone: M4
// covers: pitfall:identity-equality
// method: sameValue
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:identity-equality, rule:type-classes
// method: sameValueOrNull
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:identity-equality, rule:type-classes, rule:nonnull-params
// method: sameSeg
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:identity-equality, rule:type-classes, rule:callee-models
// method: sameObject
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: PitObjEqualsLikeDriver#run
// covers: pitfall:identity-equality, rule:identity

package pitfall

// Twin of the Java file. Kotlin's `==` on two references calls `Intrinsics.areEqual` (and so `equals`), which no rule models, so
// the identity form is `===`: `if_acmpne` on two references, `IDENTITY`. `sameValueOrNull` takes a `Pt?` for its second argument
// so that the test against `null` is a test kotlinc keeps (`ifnonnull`); the descriptor is the same as for a `Pt`.
fun sameValue(a: Pt, b: Pt): Boolean = a.x == b.x && a.y == b.y

fun sameValueOrNull(a: Pt, b: Pt?): Boolean {
    if (b == null) return false
    return a.x == b.x && a.y == b.y
}

fun sameSeg(s: Seg, t: Seg): Boolean = sameValue(s.from, t.from) && sameValue(s.to, t.to)

fun sameObject(a: Pt, b: Pt): Boolean = a === b

class Pt(@JvmField val x: Int, @JvmField val y: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Pt = Pt(seed and 1, (seed shr 1) and 1)
    }
}

class Seg(@JvmField val from: Pt, @JvmField val to: Pt) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Seg = Seg(Pt.gen(seed), Pt.gen(seed shr 2))
    }
}

object PitObjEqualsLikeDriver {
    @JvmStatic
    fun run(shared: Boolean): Int {
        val a = Pt(1, 2)
        val b = if (shared) a else Pt(1, 2)
        return if (sameObject(a, b)) 1 else 0
    }
}
