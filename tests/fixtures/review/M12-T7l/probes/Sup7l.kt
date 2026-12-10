// Reviewer probe for M12-T7l, round 2 (no fixture marker: a helper program, judged by tools/Fam7l.java).
// A class whose superclass is an optional dependency absent at run time (probes/SupDep7l.kt, compiled apart). The JVM's own
// answers: `plain` has its value; `viaImpl` throws NoClassDefFoundError inside the call, the first time and every time after.
@file:JvmName("Sup")

package sup7l

fun plain(x: Int): Int = x + 1
fun viaImpl(x: Int): Int = Impl(x).k

class Impl(val k: Int) : sup7l.dep.Base()
