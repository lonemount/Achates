// achates-fixture
// source: jvm-spec
// feature: UnsupNelDetailLifter
// compilers: kotlinc
// milestone: M6
// covers: rule:callee-models
// method: viaFloat(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.UnsupNelDetailLifterKt#h�(I)I
// evidence: none

package spec

// Twin of the listing (docs/ir-spec.md section 7, V-RSN-1): the callee `h<U+0085>` is refused by the lifter (a float local), so the
// lifter writes the caller's `UNKNOWN_EXTERNAL` with U+FFFD for the control character. Kotlin has no escape for an identifier, so the
// name is a raw U+0085 between backticks; the callee is a top-level function of the file's facade class, which is the caller's.
fun viaFloat(x: Int): Int = `h`(x) + 1

fun `h`(x: Int): Int {
    val f = x.toFloat()
    return f.toInt()
}
