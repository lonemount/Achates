// achates-fixture
// source: ownership-rule
// feature: OwnKtStdlibCall
// compilers: kotlinc
// milestone: M6
// covers: rule:callee-models
// method: sumLoop
// verdict: ACCEPT
// evidence: diff+monitor
// method: total
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#sum([I)I
// evidence: none
// method: biggest
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#maxOrThrow([I)I
// evidence: none
// method: slice
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#copyOfRange([III)[I
// evidence: none
// method: clear
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.collections.ArraysKt#fill$default([IIIIILjava/lang/Object;)V
// evidence: none
// method: sameContent
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#equals([I[I)Z
// evidence: none

package ownership

// The Kotlin standard library's array functions against `callee-models` (docs/ownership.md section 6) and docs/ir-spec.md 7.1:
// a callee that a platform class declares has no record, and the Kotlin standard library is a platform class, so a call of one is
// `UNKNOWN_EXTERNAL` unless 7.2's table admits it. `a.sum()`, `a.max()`, `a.copyOfRange(i, j)` and `a.fill(v)` are calls of
// `kotlin.collections.ArraysKt` (the last through `fill$default`, which takes an `Object` marker), not the `java.util.Arrays`
// calls that Java writes; `a.contentEquals(b)` is inlined to `java.util.Arrays.equals`, which 7.2's 35 rows do not list.
// `sumLoop` is the same sum as a loop. (kotlinc's `a.copyOf()` is inlined to `Arrays.copyOf`, a listed row: JdkArraysCopyOf.)
fun sumLoop(a: IntArray): Int {
    var s = 0
    for (v in a) s += v
    return s
}

fun total(a: IntArray): Int = a.sum()

fun biggest(a: IntArray): Int = a.max()

fun slice(a: IntArray): IntArray = a.copyOfRange(1, 3)

fun clear(a: IntArray) {
    a.fill(0)
}

fun sameContent(a: IntArray, b: IntArray): Boolean = a.contentEquals(b)
