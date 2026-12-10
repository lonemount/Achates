// achates-fixture
// source: ownership-rule
// feature: OwnKtArrayInit
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership

// Kotlin's `Array<IntArray>(n) { ... }` is an inlined loop over an `anewarray` of n null rows, filled one at a time: the array
// holds nulls until the loop ends, and the lifter refuses the `anewarray`. Kotlin only (docs/ownership.md section 6,
// `null-elements`; the Java forms are OwnNullElemsNew2D and OwnMultiFull).
fun init(n: Int): Array<IntArray> = Array(n) { IntArray(3) }

fun initIndexed(n: Int): Array<IntArray> = Array(n) { IntArray(it) }
