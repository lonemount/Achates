// achates-fixture
// source: jvm-spec
// feature: CallSuper
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none
// covers: rule:type-classes
// method: callSub
// method: Sub#m()I
// method: Sub#<init>(I)V
// method: Base#m()I
// method: Base#<init>(I)V

package spec

// Twin of the Java file: `super.m()` and `Base(x)` in a subclass. A class whose superclass is not `Object` is an open class in M4
// (docs/ownership.md section 3), so every judged method here names one and is refused with `UNSUPPORTED_TYPE`.
fun callSub(s: Sub): Int = s.m()

open class Base(@JvmField var x: Int) {
    open fun m(): Int = x + 1
}

class Sub(x: Int) : Base(x) {
    override fun m(): Int = super.m() * 2
}
