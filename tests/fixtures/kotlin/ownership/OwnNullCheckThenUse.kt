// achates-fixture
// source: ownership-rule
// feature: OwnNullCheckThenUse
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params

package ownership

// Twin of the Java file. A parameter declared `IntArray?` has no `checkNotNullParameter`, and the null test is a real `ifnonnull`
// (a non-null parameter's test would be folded by kotlinc). The assumptions are the same: `nonnull(a)`.
fun nt(a: IntArray?): Int {
    if (a == null) return 0
    return a[0]
}

fun ntElse(a: IntArray?): Int = if (a != null) a[0] else -1

fun guardedWrite(a: IntArray?, x: Int) {
    if (a != null) a[0] = x
}
