// Review M6-T4a, step 0, round 4 (the notes' sentences): an `object` case tested with `is`, and the field types that make a variant
// open (KS2.2, N25). Compiled with the pinned kotlinc and the fixture flags by tools/Seal4a.java, section 5.
package review

sealed class S4
object O4 : S4()                     // an `object` case: a final class with a static INSTANCE and a private constructor
class A4 : S4()
class F4(val f: Float) : S4()        // a float field: open by docs/ownership.md section 3, not in KS2.2's list
class Arr4(val a: IntArray) : S4()   // a primitive array field: an owned class, a type
class Str4(val s: String) : S4()     // a platform class field: open, in the list
class Ifc4(val i: Runnable) : S4()   // a JDK interface field: open (a class of the JDK)
class Own4(val o: Open4) : S4()      // a field of an analysed open class: open, not in the list
abstract class Open4

fun isObj(s: S4): Int = if (s is O4) 1 else 2                       // `is` on an object case: instanceof O4 (KS3.1's test)
fun whenIsObj(s: S4): Int = when (s) { is O4 -> 1; else -> 2 }      // the same chain
fun whenEqObj(s: S4): Int = when (s) { O4 -> 1; else -> 2 }         // the equality form: Intrinsics.areEqual on O4.INSTANCE (refused)
fun whenObjA(s: S4): Int = when (s) { O4 -> 1; is A4 -> 2; else -> 3 }
fun notObj(s: S4): Int = if (s !is O4) 1 else 2
fun isObjLocal(cc: Boolean, a: A4): Int { val s: S4 = if (cc) a else A4(); return if (s is O4) 1 else 2 }   // a node in a local only (before v4)
