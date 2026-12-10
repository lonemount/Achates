// achates-fixture
// source: ownership-rule
// feature: OwnKtVarProperty
// compilers: kotlinc
// milestone: M6
// covers: rule:params-borrowed
// method: getW()[I
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnKtVarPropertyDriver#run
// method: setW([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtVarPropertyDriver#run

package ownership

// The accessors that kotlinc writes for `var w: IntArray`: the getter returns the field and the setter stores its parameter into
// it, after `Intrinsics.checkNotNullParameter` (a no-op for the checker). Neither is a rule of Kotlin: they are `return this.w`
// (`ALIAS_RETURN`) and `this.w = w` (`ALIAS_STORE`) of docs/ownership.md section 6, `params-borrowed`. The class itself, with
// its fresh array in the initializer, is fine, and so is every use of the field inside the class; it is the property's accessors
// that a Kotlin programmer writes without writing them.
class OwnKtVarProperty {
    var w: IntArray = IntArray(4)
}

object OwnKtVarPropertyDriver {
    @JvmStatic
    fun run() {
        val o = OwnKtVarProperty()
        val r = o.w
        r[0] = 9
        if (o.w[0] != 9) throw IllegalStateException("not shared")
        val a = IntArray(4)
        o.w = a
        a[1] = 5
        if (o.w[1] != 5) throw IllegalStateException("not shared")
    }
}
