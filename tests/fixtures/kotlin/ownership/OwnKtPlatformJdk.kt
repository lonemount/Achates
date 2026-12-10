// achates-fixture
// source: ownership-rule
// feature: OwnKtPlatformJdk
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:callee-models
// method: copyThree
// method: copyN
// bound: n in -3..40
// method: copyKt
// bound: n in -3..40

package ownership

// A call of a Java method has a platform type in Kotlin: `Arrays.copyOf` returns `IntArray!`, which the language lets the
// program use as `IntArray` with no check of its own. kotlinc adds one at the use, after the call:
// `dup; ldc "copyOf(...)"; Intrinsics.checkNotNullExpressionValue`, which docs/ir-spec.md L29 turns into a `check.nonnull` of the
// call's result (no call, no `UNKNOWN_EXTERNAL`). The result of the admitted JDK row `Arrays.copyOf([II)[I` is a fresh array
// (docs/ownership.md 5.2), `Ref((A(s)))`, so the check is a no-op and the array may be returned. `copyKt` is Kotlin's own
// `a.copyOf(n)`, an inline function of the standard library: its expansion is the same `Arrays.copyOf` call and the same check,
// so no standard-library method is called. The Java twin has the call and no check.
fun copyThree(a: IntArray): IntArray {
    val r: IntArray = java.util.Arrays.copyOf(a, 3)
    return r
}

fun copyN(a: IntArray, n: Int): IntArray = java.util.Arrays.copyOf(a, n)

fun copyKt(a: IntArray, n: Int): IntArray = a.copyOf(n)
