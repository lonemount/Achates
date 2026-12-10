// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldSetter
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnNullFieldSetterDriver#run
// covers: rule:params-borrowed
// method: set([IZ)V

package ownership

// Twin of the Java file: a setter that stores `a` or `null` into the private field `w: IntArray?` (a `putfield`). The field is
// flagged nullable (ir-spec 6a), so the null arm is no `NULLABLE_FIELD`; the stored `M((P(1)))` is `ALIAS_STORE` (ownership 5.0).
class OwnNullFieldSetter {
    private var w: IntArray? = IntArray(1)

    fun set(a: IntArray, keep: Boolean) {
        w = if (keep) a else null
    }

    fun first(): Int = w!![0]
}

object OwnNullFieldSetterDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val t = OwnNullFieldSetter()
        t.set(a, true)
        a[0] = 7
        if (t.first() != 7) throw IllegalStateException("not shared")
    }
}

// More on the verdict. The metadata marks the property `IntArray?`, so the lifter flags the field `nullable` (docs/ir-spec.md 6a,
// KN1) and a store of a maybe-null value into it reports no nullness (docs/ownership.md 5.0). What is left is the sharing: the
// stored value is `M((P(1)))`, a maybe-null view of the borrowed parameter, and "store `M(p)` with `p` not a bare fresh root into
// such an owned field" is `ALIAS_STORE`. On the execution with `keep` true the field and the caller's array are one array, which
// the driver shows through `first()` (an unjudged helper that reads the private field). The Java twin has no flag: its null arm is
// `NULLABLE_FIELD`.
