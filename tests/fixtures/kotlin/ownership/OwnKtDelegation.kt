// achates-fixture
// source: ownership-rule
// feature: OwnKtDelegation
// compilers: kotlinc
// milestone: M6
// covers: rule:callee-models
// method: readArr
// verdict: ACCEPT
// evidence: diff+monitor
// method: readView
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:ownership.View#at(I)I
// evidence: none

package ownership

// Kotlin's `class View(s: Src) : Src by s` has no Java source form: kotlinc adds a private final field `$$delegate_0` of the
// interface's type and a forwarding method for each member, here `at`, which calls `Src.at` with `invokeinterface` on that field.
// The receiver's type at that call is the interface `Src` itself, not an object class that implements it, so L34's link (e) fails
// (docs/ir-spec.md L34, "Linking": the verifier treats an interface type like `Object`, and the call is not linked). The call has
// no model, `View.at` is refused (`UNKNOWN_EXTERNAL`), and by 7.1 so is `readView`, which calls it: the lifter refuses it, so the
// checker adds nothing (docs/ownership.md section 7, "What the checker does not report"). `Arr` is the same read through a plain
// final class: ACCEPT. (`Arr` does not implement `Src`: with two implementers the forwarding call would have two selections,
// L34's `UNRESOLVED_DISPATCH`, a second rule. The class `View` is open too, a field of an interface type, section 3, but a
// refused method never reaches the checker's type rule.)
interface Src {
    fun at(i: Int): Int
}

class Arr(@JvmField val w: IntArray) {
    fun at(i: Int): Int = w[i]

    companion object {
        @JvmStatic
        fun gen(seed: Int): Arr = Arr(IntArray(4) { it + seed })
    }
}

class View(s: Src) : Src by s

fun readArr(a: Arr, i: Int): Int = a.at(i)

fun readView(v: View, i: Int): Int = v.at(i)
