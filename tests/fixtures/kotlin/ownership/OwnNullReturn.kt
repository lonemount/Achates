// achates-fixture
// source: ownership-rule
// feature: OwnNullReturn
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:null-elements
// method: nothing()[I
// method: maybe(I)[I
// bound: n in -3..40

package ownership
fun nothing(): IntArray? = null

fun maybe(n: Int): IntArray? {
    var r: IntArray? = null
    if (n > 0) {
        r = IntArray(n)
    }
    return r
}

// Twin of the Java file: a null returned, and a maybe-null returned (`IntArray?` is `[I` in the descriptor). The metadata marks
// both returns nullable, so the lifter flags the return of each method `nullable` (docs/ir-spec.md 6a, KN1: the function
// signatures match and `[I` is the compared descriptor of `IntArray`). At a flagged return `const null`, `Null` and `M(p)` report no
// null reason (docs/ownership.md 5.0), and `maybe`'s value is `null` or its fresh array, which no alias can reach: both methods are
// accepted, and the model returns `none` for a null. The Java twin has no flag: both of its returns are `NULL_ELEMENTS`.
