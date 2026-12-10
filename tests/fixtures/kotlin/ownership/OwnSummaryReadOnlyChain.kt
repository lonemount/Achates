// achates-fixture
// source: ownership-rule
// feature: OwnSummaryReadOnlyChain
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:summaries, rule:call-sites
// method: sum
// method: wrapSum
// method: callWrapSame

package ownership

// Twin of the Java file: reads only, through two levels, so the same array passed twice at the top is fine.
fun sum(a: IntArray, b: IntArray, i: Int): Int = a[i] + b[i]

fun wrapSum(x: IntArray, y: IntArray, i: Int): Int = sum(x, y, i)

fun callWrapSame(a: IntArray, i: Int): Int = wrapSum(a, a, i)
