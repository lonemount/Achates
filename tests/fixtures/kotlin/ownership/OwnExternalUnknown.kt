// achates-fixture
// source: ownership-rule
// feature: OwnExternalUnknown
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: rev
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#reverse(I)I
// method: reverseAbs
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#reverse(I)I
// method: twice
// reason: UNKNOWN_EXTERNAL:ownership.OwnExternalUnknownKt#rev(I)I

package ownership

// Twin of the Java file: `java.lang.Integer.reverse(Int)` is no row of docs/ir-spec.md 7.2's table, so the call has no model and a
// template entry is written for it; `Math.abs` beside it is linked and adds no reason; `twice` calls the refused `rev` of this
// document, so its reason is that callee's id (the file's facade class is `OwnExternalUnknownKt`).
fun rev(x: Int): Int = java.lang.Integer.reverse(x)

fun reverseAbs(x: Int): Int = java.lang.Math.abs(java.lang.Integer.reverse(x))

fun twice(x: Int): Int = rev(rev(x))
