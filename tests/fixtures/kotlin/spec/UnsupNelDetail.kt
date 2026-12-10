// achates-fixture
// source: jvm-spec
// feature: UnsupNelDetail
// compilers: kotlinc
// milestone: M6
// covers: rule:callee-models
// method: viaRejected([I)[I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.UnsupNelDetailKt#g�([I)[I
// evidence: none

package spec

// Twin of the listing (docs/ir-spec.md section 7, V-RSN-1; docs/ownership.md section 7): the callee `g<U+0085>` is lifted and
// rejected by the checker (`ALIAS_RETURN`), so the caller's `UNKNOWN_EXTERNAL` is the checker's, and its `detail` holds U+FFFD where
// the name has U+0085. Kotlin has no escape for an identifier, so the name is a raw U+0085 between backticks; the callee is a
// top-level function of the file's facade class, which is the caller's.
fun viaRejected(a: IntArray): IntArray = `g`(a)

fun `g`(a: IntArray): IntArray = a
