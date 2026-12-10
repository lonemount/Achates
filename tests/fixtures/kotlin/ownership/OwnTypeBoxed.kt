// achates-fixture
// source: ownership-rule
// feature: OwnTypeBoxed
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;
// evidence: none
// covers: rule:type-classes
// method: param
// method: field
// reason: UNSUPPORTED_TYPE:Lownership/Slot;

package ownership

// Twin of the Java file: a boxed number is a platform class. `Int?` is `java.lang.Integer` in a signature, so `param` is refused by the
// lifter for its signature; in `Slot` a field of that type makes `Slot` an open class, which the checker reports for `field`
// (docs/ownership.md section 3, rule 3).
fun param(x: Int?): Int = 1

fun field(s: Slot): Int = s.n

class Slot {
    @JvmField var n: Int = 0
    @JvmField var boxed: Int? = null
}
