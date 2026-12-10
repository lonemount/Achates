// achates-fixture
// source: tricky-source
// feature: KtSafeCall
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:safe-call, rule:nonnull-params
// method: safeLen
// method: safeCell
// method: safeFirst
// method: safeSet
// method: safeSetCell
// method: safeLet
// method: safeBoth
// method: safeField
// method: safeFieldSet
// method: safeAlso
// method: safeSum
// bound: n in -3..40
// method: safeBoxed
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;, UNKNOWN_EXTERNAL:java.lang.Integer#valueOf(I)Ljava/lang/Integer;
// evidence: none
// covers: tricky:safe-call, rule:type-classes, rule:callee-models

package tricky

// `a?.f` on a nullable parameter or field. kotlinc writes `aload a; dup; ifnull L; <use of the dup'd reference>; goto J; L: pop; <default>; J:`
// when the result is consumed as a scalar (`?: d`) or dropped (a safe call used as a statement: `a?.set(0, v)`, `c?.v = v`,
// `h.w?.set(0, v)`). The test is on the reference itself, so by docs/ownership.md section 4 ("The two null refinements") the non-null
// arm holds Ref(p) and the use there (`arraylength`, `iaload`, `iastore`, `getfield`, `putfield`) is not a maybe-null use. A nullable
// parameter starts as M(P(k)) (section 5.0) and the nullable field `Holder.w` is read as M(P(0).w) (5.0, "read of a nullable
// instance reference field"). So these methods are ACCEPT: a null argument takes the other arm, and the model must agree with the JVM
// on both arms, including the conditional write (the model's `none` writes nothing back). The inlined `let` and `also` bodies keep the
// copy groups of the test (the lambda's `it` is a local copy of the tested value).
//
// `safeBoxed` is `a?.size` with the result kept as `Int?`: kotlinc boxes it, the return type is `java.lang.Integer` (a class of the
// platform, not an object class: `UNSUPPORTED_TYPE:Ljava/lang/Integer;`, docs/ir-spec.md section 7, second row) and the call
// `Integer.valueOf` is no row of the table (step 4, `UNKNOWN_EXTERNAL`); the type rows of step 3 do not run once step 1 has a reason.
// No Kotlin flag changes it: the metadata names `Int?` as a platform box, which the type rule does not admit (docs/ir-spec.md 6a, KN2:
// "the comparison admits neither boxed-object arrays nor platform boxes as supported IR/checker types").

class Cell(@JvmField var v: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed)
    }
}

class Holder {
    @JvmField var w: IntArray? = null
}

fun safeLen(a: IntArray?): Int = a?.size ?: -1

fun safeCell(c: Cell?): Int = c?.v ?: 0

fun safeFirst(a: IntArray?): Int = a?.get(0) ?: 0

fun safeSet(a: IntArray?, v: Int) {
    a?.set(0, v)
}

fun safeSetCell(c: Cell?, v: Int) {
    c?.v = v
}

fun safeLet(a: IntArray?): Int = a?.let { it.size * 2 } ?: 0

fun safeBoth(a: IntArray?, c: Cell?): Int = a?.size ?: c?.v ?: 0

fun safeField(h: Holder): Int = h.w?.size ?: 0

fun safeFieldSet(h: Holder, v: Int) {
    h.w?.set(0, v)
}

fun safeSum(a: IntArray?, n: Int): Int {
    var s = 0
    var i = 0
    while (i < n) {
        s += a?.get(i) ?: 1
        i++
    }
    return s
}

fun safeBoxed(a: IntArray?): Int? = a?.size

fun safeAlso(a: IntArray?): Int {
    var r = 0
    a?.also { r = it.size }
    return r
}
