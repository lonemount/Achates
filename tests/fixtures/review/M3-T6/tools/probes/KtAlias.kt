// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: KtAlias
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: KtAliasDriver#run
// covers: rule:params-borrowed

package probe

// --deep: kotlinc's shapes under the wrapper: an object's @JvmStatic method (the primary class is the declared object) and a
// recursive one; the witness is an object's @JvmStatic fun (docs/fixture-format.md 8).
object KtAlias {
    @JvmStatic fun rowAlias(m: Array<IntArray>) { m[0] = m[1] }
    @JvmStatic fun deep(m: Array<IntArray>, n: Int): IntArray? { if (n > 0) return deep(m, n - 1); m[0] = m[1]; return null }
}

object KtAliasDriver {
    @JvmStatic fun run() { KtAlias.rowAlias(Array(2) { IntArray(1) }); KtAlias.deep(Array(2) { IntArray(1) }, 4) }
}
