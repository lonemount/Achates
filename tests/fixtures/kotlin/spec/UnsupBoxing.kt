// achates-fixture
// source: jvm-spec
// feature: UnsupBoxing
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: none
// method: box
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;, UNKNOWN_EXTERNAL
// method: unbox
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;, UNKNOWN_EXTERNAL

package spec

// Twin of the Java file: `Int?` is a `java.lang.Integer` in the class file, so a result or a parameter of that type is
// `UNSUPPORTED_TYPE`, and the boxing and unboxing calls have no model (`UNKNOWN_EXTERNAL`, listed bare: the id of the unboxing
// call depends on the compiler's choice of `Integer.intValue` or `Number.intValue`).
fun box(x: Int): Int? = x

fun unbox(v: Int?): Int = v ?: 0
