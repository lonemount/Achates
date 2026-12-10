// achates-fixture
// source: ownership-rule
// feature: OwnKtCtorPropParam
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtCtorPropParamDriver#run
// covers: rule:params-borrowed
// method: <init>([I)V

package ownership

// The idiom of Kotlin: `class OwnKtCtorPropParam(val cells: IntArray)` declares a property and a constructor parameter in one. The primary
// constructor stores the parameter into the field (`this.cells = cells`), so the caller's array and the object's field are one
// array: `ALIAS_STORE` (docs/ownership.md section 6, `params-borrowed`: "a constructor that stores one of its array parameters
// into a field shares the caller's array with the new object"). `val` and a non-null type make nothing safer here: the rule is
// about the sharing and not about `null`. The way to be accepted is a copy (the Java twin and `OwnCtorFreshField` do not have it).
class OwnKtCtorPropParam(val cells: IntArray)

object OwnKtCtorPropParamDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val t = OwnKtCtorPropParam(a)
        a[0] = 7
        if (t.cells[0] != 7) throw IllegalStateException("not shared")
    }
}
