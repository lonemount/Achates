// Reviewer probe for M12-T7l (no fixture marker: a helper program, judged by tools/Fam7l.java).
// Initializers with an effect one can see from outside (a system property counts the runs of each): preparation runs none of
// them, the first call that uses a class runs its initializer once, and an initializer that throws does so inside the call
// (ExceptionInInitializerError the first time, NoClassDefFoundError after it), as on the JVM.
@file:JvmName("Init7l")

package init7l

fun bump(key: String): Int { val n = Integer.getInteger(key, 0) + 1; System.setProperty(key, n.toString()); return n }
fun first(x: Int): Int = x + Init7lConstants.BIAS
fun data(x: Int): Init7lData = Init7lData(x)
fun bad(x: Int): Int = x + Init7lBad.BIAS

class Init7lConstants { companion object { @JvmField val BIAS: Int = bump("m12t7l.constants") } }

data class Init7lData(val x: Int) { companion object { @JvmField val MADE: Int = bump("m12t7l.data") } }

class Init7lBad { companion object { @JvmField val BIAS: Int = 1 / (bump("m12t7l.bad") - 1) } }
