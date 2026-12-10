// achates-fixture
// source: ownership-rule
// feature: OwnKtEqualsOp
// compilers: kotlinc
// milestone: M6
// covers: rule:callee-models
// method: sameSize
// verdict: ACCEPT
// evidence: diff+monitor
// method: eq
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
// evidence: none
// method: ne
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
// evidence: none

package ownership

// Kotlin's `==` on two arrays is a call of `Intrinsics.areEqual(Object, Object)`, not the identity comparison that Java's `==` is
// (`if_acmpne`: OwnIdentityEq's `IDENTITY`). docs/ir-spec.md L29 turns three `Intrinsics` functions into `check.nonnull` and says
// that "any other function of `Intrinsics`, and any other descriptor of these names, is an ordinary call (L19)": a platform
// callee with no model, `UNKNOWN_EXTERNAL`, whatever the operands are. `!=` calls the same function. `sameSize` compares the
// two lengths and is the accept beside them.
fun sameSize(a: IntArray, b: IntArray): Boolean = a.size == b.size

fun eq(a: IntArray, b: IntArray): Boolean = a == b

fun ne(a: IntArray, b: IntArray): Boolean = a != b
