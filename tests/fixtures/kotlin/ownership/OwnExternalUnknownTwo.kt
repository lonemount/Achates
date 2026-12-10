// achates-fixture
// source: ownership-rule
// feature: OwnExternalUnknownTwo
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: modInt
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I
// method: modLong
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(JJ)J
// method: modLongInt
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(JI)I
// method: maxOfMod
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I

package ownership

// Twin of the Java file: the three overloads of `java.lang.Math.floorMod` are none of E1's rows (docs/ir-spec.md 7.2), each call has
// no model, and `Math.max` beside the one in `maxOfMod` is linked and adds nothing.
fun modInt(a: Int, b: Int): Int = java.lang.Math.floorMod(a, b)

fun modLong(a: Long, b: Long): Long = java.lang.Math.floorMod(a, b)

fun modLongInt(a: Long, b: Int): Int = java.lang.Math.floorMod(a, b)

fun maxOfMod(a: Int, b: Int): Int = java.lang.Math.max(a, java.lang.Math.floorMod(a, b))
