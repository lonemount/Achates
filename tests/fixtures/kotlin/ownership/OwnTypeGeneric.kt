// achates-fixture
// source: ownership-rule
// feature: OwnTypeGeneric
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Cell;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership

// Twin of the Java file: a generic class instance as a parameter. Erasure gives `Cell` the field `Object v`, a type that no model has,
// so `Cell` is an open class (docs/ownership.md section 3, rule 3) although it is final.
fun f(c: Cell<Int>): Int = 1

class Cell<T>(@JvmField var v: T)
