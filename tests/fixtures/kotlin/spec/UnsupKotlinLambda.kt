// achates-fixture
// source: jvm-spec
// feature: UnsupKotlinLambda
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none
// method: useLambda
// method: useCapture

package spec

// A Kotlin lambda passed to a function that is not `inline` is an object of the function type `(Int) -> Int`. kotlinc 2.x makes it with
// an `invokedynamic` of `LambdaMetafactory` (`-jvm-target 21`), and its callee takes a `kotlin.jvm.functions.Function1`, which is not an
// IR type (docs/ir-spec.md section 1). Two rows of section 7 fire in the caller, and they are the only ones: the `invokedynamic`
// (`INVOKEDYNAMIC`) and the call of `applyTwice` (`invokestatic`, an analysed class, but a callee whose descriptor has a type that is not
// an IR type is not in `M*`, L19: `UNKNOWN_EXTERNAL`). The callers have `int` parameters and returns and no other instruction, so
// no other code appears beside the two. `applyTwice` and the bodies of the lambdas (`useLambda$lambda$0`, kotlinc's `private static
// final` method) carry no expectation: this file is about the lambda that is passed on, and a name that kotlinc chooses is not tested
// (the choice of `UnsupLambda.kt`). The boxing is in those two methods, not in the callers, because the callers pass the function and
// never call it. An `inline fun` with a lambda is `KtRepeat`'s and `KtLetApplyAlso`'s, which are accepted: that is the contrast.
fun applyTwice(f: (Int) -> Int, x: Int): Int = f(f(x))

fun useLambda(x: Int): Int = applyTwice({ it + 1 }, x)

fun useCapture(k: Int, x: Int): Int = applyTwice({ it * k }, x)
