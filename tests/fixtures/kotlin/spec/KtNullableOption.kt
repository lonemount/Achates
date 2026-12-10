// achates-fixture
// source: jvm-spec
// feature: KtNullableOption
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:null-elements
// method: lenOf
// method: maybeNew
// bound: n in -3..40
// method: fillIfPresent
// method: isMissing
// method: makeThenLen
// bound: n in -3..40
// method: makeFillLen
// bound: n in -3..40
// method: passAlong
// method: rowCount
// method: rowLen
// method: longSum
// method: twoNullable
// method: orNew
// bound: n in -3..40
// method: sameBack
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: KtNullableOptionDriver#run
// covers: rule:params-borrowed

package spec

// `IntArray?` as a parameter and as a result (kotlin.Metadata marks them, docs/ir-spec.md 6a; the descriptor stays `[I`), `Array<IntArray>?`
// and `LongArray?` too. The lifter flags each such parameter and return `nullable` (KN1 to KN3, placement on an array position), so by
// docs/ownership.md 5.0 a flagged parameter starts as the maybe-null binding M(P(k)) and `nonnull(p)` keeps only its second part; a
// flagged return takes `const null`, `Null` and `M(p)` with no null reason; an argument for a flagged parameter takes the same, and a
// call result of a flagged return is `M((A(s)))`. The model holds an `Option` (`none` for null), and the run on a null argument or a
// null result must agree with the JVM. All methods are ACCEPT but `sameBack`:
//  - `lenOf`, `isMissing`, `rowCount`, `rowLen`, `longSum`, `twoNullable`, `fillIfPresent`: a null test and the use in its non-null arm
//    (the refinement of section 4); `fillIfPresent` writes the array in place only when it is present.
//  - `maybeNew`, `orNew`: a flagged result that is null or a fresh array (the join Null with Ref(A(s)) is M((A(s))) and is returned
//    with no null reason and no ALIAS_RETURN, the root being fresh).
//  - `makeThenLen`, `makeFillLen`, `passAlong`: a flagged result handed to a flagged parameter of a callee of the same file; the callee's
//    flag is read from its own record (V-CALL-2), so `M` is passed with no null reason and the call writes back through it.
//  - `sameBack` returns its flagged parameter: the nullable flag removes only the null report (5.0 last sentence of the table's
//    return row, "a borrowed owned path still cannot escape"), so it is `ALIAS_RETURN`, shown by the monitor when the witness passes an
//    array and writes through the result.

fun lenOf(a: IntArray?): Int = if (a == null) -1 else a.size

fun maybeNew(n: Int): IntArray? {
    if (n < 0) return null
    return IntArray(n)
}

fun fillIfPresent(a: IntArray?, v: Int) {
    if (a != null) {
        var i = 0
        while (i < a.size) {
            a[i] = v
            i++
        }
    }
}

fun isMissing(a: IntArray?): Int = if (a == null) 1 else 0

fun makeThenLen(n: Int): Int = lenOf(maybeNew(n))

fun makeFillLen(n: Int, v: Int): Int {
    val r = maybeNew(n)
    fillIfPresent(r, v)
    return lenOf(r)
}

fun passAlong(a: IntArray?, v: Int): Int {
    fillIfPresent(a, v)
    return lenOf(a)
}

fun rowCount(m: Array<IntArray>?): Int = if (m == null) 0 else m.size

fun rowLen(m: Array<IntArray>?, i: Int): Int {
    if (m == null) return -1
    return m[i].size
}

fun longSum(a: LongArray?): Long {
    if (a == null) return 0L
    var s = 0L
    var i = 0
    while (i < a.size) {
        s += a[i]
        i++
    }
    return s
}

fun twoNullable(a: IntArray?, b: IntArray?): Int {
    var r = 0
    if (a != null) r += a.size
    if (b != null) r += 2 * b.size
    return r
}

fun orNew(a: IntArray?, n: Int): IntArray? = if (a == null) null else IntArray(a.size + n)

fun sameBack(a: IntArray?): IntArray? = a

object KtNullableOptionDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val r = sameBack(a)
        r!![0] = 9
        if (a[0] != 9) throw IllegalStateException("not shared")
    }
}
