// Reviewer probe for M12-T7l (no fixture marker: a helper program, judged by tools/Fam7l.java).
// Calls that do not end: in the method's own body, and in the initializer of a class the body first uses (a constants class and a
// data class in the generated shape, each with its companion). D13: each is a timeout, and the method after it has its value.
@file:JvmName("Loop7l")

package loop7l

fun spin(x: Int): Int { var i = x; while (true) { i = i xor 1 } }
fun fine(x: Int): Int = x + 1
fun viaInit(x: Int): Int = x + Loop7lConstants.BIAS
fun viaData(x: Int): Loop7lData = Loop7lData(x)
fun forever(): Int { var i = 0; while (true) { i++ } }

class Loop7lConstants { companion object { @JvmField val BIAS: Int = forever() } }

data class Loop7lData(val x: Int) { companion object { @JvmField val SEED: Int = forever() } }
