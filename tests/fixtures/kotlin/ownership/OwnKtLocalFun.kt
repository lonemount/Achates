// achates-fixture
// source: ownership-rule
// feature: OwnKtLocalFun
// compilers: kotlinc
// milestone: M6
// covers: rule:type-classes, rule:callee-models
// method: viaArray
// verdict: ACCEPT
// evidence: diff+monitor
// method: inlineLambda
// verdict: ACCEPT
// evidence: diff+monitor
// method: indexed
// verdict: ACCEPT
// evidence: diff+monitor
// method: forEachIdx
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaVar
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none

package ownership

// What kotlinc makes of a closure, against the rules for types and callees. A local function that captures an array gets the
// array as a parameter (`viaArray$zero([II)V`, a private static method): an ordinary callee, ACCEPT. A local function that
// captures a `var` cannot share it by value, so kotlinc boxes the variable in `kotlin.jvm.internal.Ref$IntRef` (`new`, a
// constructor, `getfield` of `element`), a platform class: `new` of a platform class that is not predefined is
// `UNSUPPORTED_INSN:new` (docs/ir-spec.md section 7, L31), `Ref$IntRef.<init>` and the local function (its descriptor names the
// class) are callees with no model (`UNKNOWN_EXTERNAL`). The inlined lambdas of `forEach` and `forEachIndexed`, and the
// `withIndex()` loop (which kotlinc 2.4.20 lowers to an index loop on an array), capture the same kind of `var` in the method's
// own locals and so stay ACCEPT.
fun viaArray(a: IntArray) {
    fun zero(i: Int) {
        a[i] = 0
    }
    zero(0)
}

fun viaVar(a: IntArray): Int {
    var s = 0
    fun add(x: Int) {
        s += x
    }
    for (i in a.indices) add(a[i])
    return s
}

fun inlineLambda(a: IntArray): Int {
    var s = 0
    a.forEach { s += it }
    return s
}

fun indexed(a: IntArray): Int {
    var s = 0
    for ((i, v) in a.withIndex()) s += i * v
    return s
}

fun forEachIdx(a: IntArray): Int {
    var s = 0
    a.forEachIndexed { i, v -> s += i * v }
    return s
}
