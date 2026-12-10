// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: KtTop
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: KtTopKt#run
// covers: rule:params-borrowed

package probe

// --deep: top-level functions (the facade class KtTopKt is the primary class; the witness is a top-level fun of the same file, so
// the implicit entry skips it, docs/fixture-format.md 8). returnRow returns a row of its argument (checks 3 and 1).
fun returnRow(m: Array<IntArray>): IntArray = m[1]

fun run() { returnRow(Array(2) { IntArray(1) }) }
