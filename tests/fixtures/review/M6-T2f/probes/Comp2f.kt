// Reviewer probe for M6-T2f, round 2 (docs/reviews/M6-T2f.md): F1's shape as kotlinc writes it. No fixture marker: run.sh compiles it
// with the install's kotlinc and lifts it with `achates extract --compiler kotlinc --closure` beside the pinned jar (expected/comp2f.txt).
// A companion's @JvmField is a static field of the outer class: beside a @JvmField property of the same name and another type, the class
// has a static and an instance field of one name with two descriptors (kotlinc writes the instance field first). 3.2.3 rule 7 reads the
// instance field that a getfield names; a getstatic is no `field` place (the UByte row's argument then has no 3.2.3 proof: KU2).
//   kcRead/kfRead   the instance byte b (a static int b beside it): the UByte row links on the getfield.
//   kdRead/keRead   the instance int b (a static byte b beside it): kotlinc narrows with i2b first, rule 2.
//   kcUser/kfUser   the instance byte b as the program's idB(Byte) argument: linked (L19 (d)).
//   kdStatic        the static byte b (getstatic): UNKNOWN_EXTERNAL:kotlin.UByte#constructor-impl(B)B.
//   make*           int witnesses (--deep runs each model against the JVM on narrow-boundary ints).
package review2f

class KC(@JvmField val b: Byte) { companion object { @JvmField val b: Int = 300 } }
class KD(@JvmField val b: Int) { companion object { @JvmField val b: Byte = 7 } }
class KE { companion object { @JvmField val b: Byte = 7 }
  @JvmField var b: Int = 300 }
class KF { companion object { @JvmField var b: Int = 300 }
  @JvmField var b: Byte = 7 }

fun kcRead(c: KC): UByte = c.b.toUByte()
fun kdRead(d: KD): UByte = d.b.toUByte()
fun keRead(e: KE): UByte = e.b.toUByte()
fun kfRead(f: KF): UByte = f.b.toUByte()
fun kcUser(c: KC): Int = idB(c.b)
fun kfUser(f: KF): Int = idB(f.b)
fun idB(x: Byte): Int = x.toInt()
fun kdStatic(): UByte = KD.b.toUByte()
fun makeC(x: Int): Int = kcRead(KC(x.toByte())).toInt()
fun makeE(x: Int): Int { val e = KE(); e.b = x; return keRead(e).toInt() }
fun makeF(x: Int): Int { val f = KF(); f.b = x.toByte(); return kfRead(f).toInt() + kfUser(f) }
