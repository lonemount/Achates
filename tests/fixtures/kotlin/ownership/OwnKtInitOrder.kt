// achates-fixture
// source: ownership-rule
// feature: OwnKtInitOrder
// compilers: kotlinc
// milestone: M6
// covers: rule:field-nonnull
// method: Late#<init>()V
// verdict: ACCEPT
// evidence: diff+monitor
// method: Early#<init>()V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: LeftOk#<init>()V
// verdict: ACCEPT
// evidence: diff+monitor
// method: Left#<init>()V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none

package ownership

// Kotlin runs the `init` blocks and the property initializers in the order of the text, inside the one constructor, and it lets
// `this` go to a call before every property is assigned (only a direct read is refused). The two rules of docs/ownership.md
// section 4 that this order can break (rule `field-nonnull`, section 6):
// - an owned class (`w` is an array): `this` as the receiver of a call while a field of array or class type is not assigned
//   ("Definite assignment", rule 2). `Early` calls `size()` before `w`, `Late` after: the reject and the accept.
// - a value class (every field `final` and scalar): once the receiver has left (passed to a call), no field of it may be written
//   (rule 5): `Left` passes `this` to `tag` and then assigns `y`; `LeftOk` assigns both fields and passes `this` last.
// The Java forms (a constructor that calls a method, or passes `this`, in the same places) are the same programs.
class Early {
    @JvmField val n: Int
    @JvmField val w: IntArray

    init {
        n = size()
        w = IntArray(4)
    }

    fun size(): Int = 4
}

class Late {
    @JvmField val n: Int
    @JvmField val w: IntArray

    init {
        w = IntArray(4)
        n = size()
    }

    fun size(): Int = 4
}

class Left {
    @JvmField val x: Int
    @JvmField val y: Int

    init {
        x = 1
        y = tag(this)
    }
}

class LeftOk {
    @JvmField val x: Int
    @JvmField val y: Int

    init {
        x = 1
        y = 2
        tag2(this)
    }
}

fun tag(p: Left): Int = p.x

fun tag2(p: LeftOk): Int = p.x
