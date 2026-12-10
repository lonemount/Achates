// achates-fixture
// source: ownership-rule
// feature: OwnReturnThis
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnReturnThisDriver#run
// covers: rule:params-borrowed
// method: self
// method: add

package ownership

// Twin of the Java file: `return this` returns the receiver, a parameter itself; `add` is the fluent form.
class OwnReturnThis {
    @JvmField var x: Int = 0

    fun self(): OwnReturnThis = this

    fun add(v: Int): OwnReturnThis {
        this.x = this.x + v
        return this
    }
}

object OwnReturnThisDriver {
    @JvmStatic
    fun run() {
        val o = OwnReturnThis()
        val r = o.self()
        r.x = 4
        if (o.x != 4) throw IllegalStateException("not shared")
        val s = o.add(3)
        if (s !== o || o.x != 7) throw IllegalStateException("not shared")
    }
}
