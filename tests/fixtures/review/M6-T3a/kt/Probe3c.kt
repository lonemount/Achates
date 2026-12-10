package review

// Step 0 of M6-T3a, round 2: the redesign (decision "M6-T3a, the redesign"). KD2's class C beyond its two constructors (what the
// verification of its other functions loads in L38.4's fresh loader), KD3's other kotlinc forms, and KD4's reach (an override in
// a final, an open, an abstract and an interface-declaring class; a static of the same name; a value class's generated statics).

// KD2 (loader g): the companion's other functions, verified when C links (each file compiles alone: its own Base3, S3, P3, Ex3)
abstract class Base3
class S3(val a: Int) : Base3()
class P3(val a: Int, val b: Int)
class Ex3 : Exception()
class K17 { companion object { val x = 17 ; fun mk(c: Boolean): Base3 = if (c) S3(1) else S3(2) } ; fun readX(): Int = x }
class K18 { companion object { val x = 18 ; fun mk(): P3 = P3(1, 2) ; fun n(): Int = P3(1, 2).a } ; fun readX(): Int = x }
class K19 { companion object { val x = 19 ; fun safe(c: Boolean): Int = try { if (c) throw Ex3() else 1 } catch (e: Ex3) { 0 } } ; fun readX(): Int = x }
class K20 { companion object { val x = 20 ; fun mk(): Base3 = S3(1) } ; fun readX(): Int = x }
class K21 { companion object { val x = 21 ; fun mk(): Any = S3(1) ; fun sz(): Int = listOf(1, 2).size ; fun str(a: Int): String = "a=$a" } ; fun readX(): Int = x }
class K22 { companion object { val x = 22 ; fun boom(): Int = throw IllegalStateException("x") } ; fun readX(): Int = x }
class K23 { companion object { val x = 23 ; fun boom(): Int = throw Ex3() } ; fun readX(): Int = x }
class K24 { companion object { val x = 24 ; fun safe(c: Boolean): Int = try { if (c) throw IllegalStateException() else 1 } catch (e: IllegalStateException) { 0 } } ; fun readX(): Int = x }

// KD3: other forms kotlinc writes
class Pv(val a: Int = 1) { private fun pf(b: Int = 2): Int = a + b ; fun callPf(): Int = pf() }
fun vf(vararg xs: Int, n: Int = 1): Int = xs.size + n
fun callVf(): Int = vf(1, 2)
fun callPv(): Pv = Pv()

// KD4: overrides of Object's three methods, by class kind
class H { override fun hashCode(): Int = 7 ; override fun equals(other: Any?): Boolean = other === this ; override fun toString(): String = "H" }
open class HB { override fun hashCode(): Int = 1 }
class HS : HB() { override fun hashCode(): Int = super.hashCode() + 1 }
abstract class HA { abstract override fun hashCode(): Int }
class HAC : HA() { override fun hashCode(): Int = 3 }
class H0
class HO { override fun hashCode(): Int = super.hashCode() }
fun hh(h: H): Int = h.hashCode()
fun hh0(h: H0): Int = h.hashCode()
fun hho(h: HO): Int = h.hashCode()
fun hhb(b: HB): Int = b.hashCode()
fun hhs(s: HS): Int = s.hashCode()
fun hha(a: HA): Int = a.hashCode()
fun hashCode(): Int = 9
fun hstatic(): Int = hashCode()
@JvmInline value class W(val v: Int)
fun eqW(a: W, b: W): Boolean = a == b
fun hcW(a: W): Int = a.hashCode()
