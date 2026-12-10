// Reviewer probe for M12-T7l (no fixture marker: a helper program, judged by tools/Fam7l.java, not by the fixture format).
// One program in the shape `achates gen --features m6 --lang both` writes for kotlinc: a file class, a constants class whose
// companion carries a @JvmField, a data class with a gen(int) hook in its companion, a sealed family, a plain object class,
// constant arrays in the file class's initializer and array copies through the JDK.
@file:JvmName("Gen7l")

package gen7l

@JvmField val TABLE: IntArray = intArrayOf(3, -1, 4)
fun tableSum(): Long { var s = 0L; var i = 0; while (i < TABLE.size) { s += TABLE[i]; i++ }; return s }
fun jdkCopy(a: BooleanArray, v: Boolean, n: Int): BooleanArray { java.util.Arrays.fill(a, v); return java.util.Arrays.copyOf(a, n) }
fun jdkCopyNegative(a: BooleanArray): BooleanArray = java.util.Arrays.copyOf(a, -1)
fun jdkMoveUp(a: BooleanArray) { java.lang.System.arraycopy(a, 0, a, 1, 3) }
fun jdkMoveBad(a: BooleanArray) { java.lang.System.arraycopy(a, -1, a, 0, 1) }
fun make(): Gen7lObj = Gen7lObj()
fun use(x: Int): Long { val o = make(); return o.read() + x.toLong() }
class Gen7lObj {
  @JvmField val n: Int = -27
  @JvmField val w: Long = -381L
  fun read(): Long = n.toLong() + w
}
fun nullableBang(a: IntArray?): Int = a!!.size
@kotlin.jvm.JvmName("uintDivide") fun uintDivide(x: UInt, y: UInt): UInt = x / y
@kotlin.jvm.JvmOverloads fun defaultValue(x: Int, y: Int = -4): Int = x + y
fun useDefault(x: Int): Int = defaultValue(x)
fun companionValue(x: Int): Int = x + Gen7lConstants.STEP + Gen7lConstants.BIAS
fun makeData(x: Int): Gen7lData = Gen7lData(x)
fun dataCopy(d: Gen7lData, dx: Int): Gen7lData = d.copy(x = d.x + dx)
fun dataComponents(d: Gen7lData): Int = d.component1() + d.component2()
fun sealedWhen(k: Int): Int { val x: Gen7lShape = if (k > 0) Gen7lPoint(k) else if (k < 0) Gen7lPair(k, -k) else Gen7lEmpty(); return when { x is Gen7lPoint && k >= 0 -> { val p: Gen7lPoint = x; k }; x is Gen7lPoint -> { val p: Gen7lPoint = x; -k }; x is Gen7lPair -> { val q: Gen7lPair = x; k + k }; x is Gen7lEmpty -> 0; else -> -1 } }

data class Gen7lData(val x: Int, val y: Int = -4) {
  companion object {
    @JvmStatic fun gen(seed: Int): Gen7lData = Gen7lData(seed - 3, seed * 5)
  }
}

class Gen7lConstants { companion object { const val STEP: Int = 7; @JvmField val BIAS: Int = 5 } }

sealed class Gen7lShape
class Gen7lPoint(val value: Int) : Gen7lShape()
class Gen7lPair(val left: Int, val right: Int) : Gen7lShape()
class Gen7lEmpty : Gen7lShape()
