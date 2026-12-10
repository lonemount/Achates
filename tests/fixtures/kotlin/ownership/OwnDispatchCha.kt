// achates-fixture
// source: ownership-rule
// feature: OwnDispatchCha
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none
// covers: rule:dispatch, rule:type-classes
// method: run
// method: viaParam
// method: Base#get()I

package ownership

// Twin of the Java file: an `open` class with one subclass that does not override `get`. Class-hierarchy analysis finds one target
// for the call (docs/ir-spec.md L34, step 2), and the checker still refuses the methods, since neither class is a type of the model:
// `Base` is not final and `Sub` has another superclass than `Object` (docs/ownership.md section 3, rule 3). A call that is refused for
// its own types reports no `UNKNOWN_EXTERNAL` beside them.
fun run(x: Int): Int {
    val b: Base = Sub(x)
    return b.get()
}

fun viaParam(b: Base): Int = b.get() + 1

open class Base(@JvmField var v: Int) {
    open fun get(): Int = v
}

class Sub(v: Int) : Base(v)
