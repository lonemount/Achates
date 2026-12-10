// achates-fixture
// source: ownership-rule
// feature: OwnCalleeRow
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// evidence: none
// method: clear
// reason: NULL_ELEMENTS
// covers: rule:null-elements
// method: wrap
// reason: UNKNOWN_EXTERNAL:ownership.OwnCalleeRowKt#clear([[I)V
// covers: rule:callee-models
// method: wrapTwice
// reason: UNKNOWN_EXTERNAL:ownership.OwnCalleeRowKt#wrap([[I)V
// covers: rule:callee-models

package ownership

// Twin of the Java file (the facade class is `OwnCalleeRowKt`): `clear` stores `null` into a row of an `Array<IntArray?>`, which no flag admits, so `wrap` and
// `wrapTwice` call a method outside the callable closure.
fun clear(m: Array<IntArray?>) {
    m[0] = null
}

fun wrap(m: Array<IntArray?>) {
    clear(m)
}

fun wrapTwice(m: Array<IntArray?>) {
    wrap(m)
}
