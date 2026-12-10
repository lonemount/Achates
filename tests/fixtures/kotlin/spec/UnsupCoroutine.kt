// achates-fixture
// source: jvm-spec
// feature: UnsupCoroutine
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none
// method: plainSuspend
// method: suspendLong

package spec

// A `suspend` function takes a continuation: its descriptor is `(I Lkotlin/coroutines/Continuation;)Ljava/lang/Object;`. Neither
// `Continuation` (a class of the Kotlin standard library) nor `Object` as a result is an IR type (docs/ir-spec.md section 1; section
// 7: the type of a parameter or of the return that is "anything else", `UNSUPPORTED_TYPE:Lkotlin/coroutines/Continuation;` and
// `UNSUPPORTED_TYPE:Ljava/lang/Object;`). A suspend function that suspends nowhere has no state machine: kotlinc writes the body as
// ordinary code and boxes the result with `kotlin.coroutines.jvm.internal.Boxing.boxInt`, a static method of the standard library,
// which is a platform class with no model (7.1: `UNKNOWN_EXTERNAL`). So these two codes and no other, in both methods; no
// `invokedynamic` is in them. A suspend function that does suspend (a call of another `suspend` function) has a state machine with a
// continuation class of its own, `instanceof`, `checkcast`, field instructions on that class and a `tableswitch`; the reasons of the
// instructions that touch the continuation class depend on how the class set treats a class that extends the library's
// `ContinuationImpl` (docs/ir-spec.md 2.6), and this file leaves that form out (the catalog row says so).
suspend fun plainSuspend(x: Int): Int = x + 1

suspend fun suspendLong(a: Long, b: Int): Long = a * b
