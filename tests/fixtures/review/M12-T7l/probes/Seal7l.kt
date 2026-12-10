// Reviewer probe for M12-T7l, round 2 (no fixture marker: a helper program, judged by tools/Fam7l.java).
// A library beside a sealed jar: the package `seal7l.pkg` is sealed in a jar (manifest `Sealed: true`, probes/SealJar7l.kt) and a
// class directory holds one more class of that package (probes/SealDir7l.kt), as a test directory beside a sealed library does.
// The file class's initializer uses the jar's class, so on every worker the package is sealed before the preparation and before
// any call. The JVM's own answers: `plain`, `viaJar` and `held` (a null object) have their values; `viaDir` throws the class
// loader's SecurityException (URLClassLoader, "sealing violation: package seal7l.pkg is sealed") inside the call, every time.
// A preparation that loads what the file class names meets that same unchecked exception: it must leave it to the call.
@file:JvmName("Seal")

package seal7l

import seal7l.pkg.InDir

val base: Int = seal7l.pkg.twice(1)

fun plain(x: Int): Int = x + 2
fun viaJar(x: Int): Int = seal7l.pkg.twice(x)
fun viaDir(x: Int): Int = InDir(x).thrice()
fun held(h: Holder?, x: Int): Int = if (h == null) x else x + h.n

// An input class with an instance field of the class that cannot be defined.
class Holder(val n: Int, val d: InDir?)
