// Review M6-T4a, step 0, round 5 (N30): an `object` case's identity, equality and `is` forms as the pinned kotlinc writes them, a
// `data object` case, and an exhaustive `when` of three `is` arms. Compiled with the fixture flags by tools/Seal4a.java, section 6.
// The lifter's verdicts today (docs/reviews/M6-T4a.md, "Step 0, round 5"): getstatic INSTANCE is refused by the static rule
// (UNSUPPORTED_TYPE on the field's class type, as for a static of any object class), `===` by IDENTITY, areEqual by UNKNOWN_EXTERNAL.
package review

sealed class S5
object O5 : S5()
data object D5 : S5()
class A5 : S5()

fun idObj(s: S5): Int = if (s === O5) 1 else 2            // identity
fun notIdObj(s: S5): Int = if (s !== O5) 1 else 2
fun eqObj(s: S5): Int = if (s == O5) 1 else 2             // equality, if-form
fun eqObjRev(s: S5): Int = if (O5 == s) 1 else 2
fun eqMeth(s: S5): Int = if (s.equals(O5)) 1 else 2       // equals call
fun whenObj(s: S5): Int = when (s) { O5 -> 1; else -> 2 }  // equality, when-form
fun whenDataObj(s: S5): Int = when (s) { D5 -> 1; else -> 2 }
fun isDataObj(s: S5): Int = if (s is D5) 1 else 2
fun whenIsObj(s: S5): Int = when (s) { is O5 -> 1; else -> 2 }
fun whenIsObjIsA(s: S5): Int = when (s) { is O5 -> 1; is A5 -> 2; is D5 -> 3 }   // exhaustive: three is arms
fun idObjLocal(c: Boolean, a: A5): Int { val s: S5 = if (c) a else A5(); return if (s === O5) 1 else 2 }
fun isObjLocal(c: Boolean, a: A5): Int { val s: S5 = if (c) a else A5(); return if (s is O5) 1 else 2 }
fun whenObjLocal(c: Boolean, a: A5): Int { val s: S5 = if (c) a else A5(); return when (s) { O5 -> 1; else -> 2 } }
fun instO(): Int { val x: O5 = O5; return x.hashCode() and 0 }   // getstatic INSTANCE into a local of the variant type O5
fun instA(a: A5): Boolean = a == O5
