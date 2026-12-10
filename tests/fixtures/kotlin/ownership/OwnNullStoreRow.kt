// achates-fixture
// source: ownership-rule
// feature: OwnNullStoreRow
// compilers: kotlinc
// milestone: M3
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: rule:null-elements

package ownership

// Twin of the Java file: a null stored into a slot (the parameter's rows are declared nullable so that Kotlin accepts it).
fun clear(m: Array<IntArray?>) {
    m[0] = null
}

fun clearAt(m: Array<IntArray?>, i: Int) {
    m[i] = null
}
