// Reviewer probe for M12-T7l (no fixture marker: a helper program, judged by tools/Fam7l.java).
// A library with an optional dependency: `opt7l.dep.Codec` is on the compile class path and absent at run time, as a
// compileOnly dependency is. Only the signature of one companion member names it; no method that is called here touches it.
//   Calc      the file class: calls that never touch CalcBox or its companion.
//   CalcBox   a data class whose name starts with the file class's name; its companion has `encode(Codec)`.
//   Solo      a data class whose own companion has the member; `Solo#getN()I` never touches the companion's methods.
@file:JvmName("Calc")

package opt7l

fun twice(x: Int): Int = x * 2
fun boxed(x: Int): CalcBox = CalcBox(x)
fun unbox(b: CalcBox): Int = b.n

data class CalcBox(val n: Int) {
  companion object {
    @JvmStatic fun gen(seed: Int): CalcBox = CalcBox(seed)
    fun encode(c: opt7l.dep.Codec?): Int = if (c == null) 0 else 1
  }
}

class Solo(val n: Int) {
  fun plus(x: Int): Int = n + x
  companion object {
    @JvmStatic fun gen(seed: Int): Solo = Solo(seed)
    fun encode(c: opt7l.dep.Codec?): Int = if (c == null) 0 else 1
  }
}
