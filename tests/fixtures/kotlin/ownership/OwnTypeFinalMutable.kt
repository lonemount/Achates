// achates-fixture
// source: ownership-rule
// feature: OwnTypeFinalMutable
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:params-borrowed
// method: add
// method: peek

package ownership

// Twin of the Java file: a final class (Kotlin's default) with mutable scalar fields is an owned class (docs/ownership.md section 3,
// rule 2), a borrowed parameter that is written in place. `Acc` has a no-argument constructor, which the default builder of
// docs/fixture-format.md 9.1 calls before it fills the fields.
fun add(a: Acc, x: Int) {
    a.total += x
    a.count++
}

fun peek(a: Acc): Long = a.total + a.count

class Acc {
    @JvmField var total: Int = 0
    @JvmField var count: Long = 0
}
