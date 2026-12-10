// achates-fixture
// source: ownership-rule
// feature: OwnNonNullParam
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params

package ownership

// Twin of the Java file. kotlinc starts each function with `Intrinsics.checkNotNullParameter(a, "a")` for its non-null array
// parameters; the IR reads it as `check.nonnull(a)`, which is a no-op on `Ref((P(0)))` (docs/ownership.md section 6,
// `nonnull-params`).
fun first(a: IntArray): Int = a[0]

fun firstRow(m: Array<IntArray>): Int = m[0][0]

fun len(a: IntArray): Int = a.size
