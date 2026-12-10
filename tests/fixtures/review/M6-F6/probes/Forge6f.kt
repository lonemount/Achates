// Reviewer probe of M6-F6 (a helper program, no fixture marker): the source of the forged class files. run.sh compiles it with the
// install's kotlinc; tools/Forge6f.java then rewrites the JVM signature that the metadata records for `fu`, `fl`, `fa` and the field
// of `pu`, and the class file's member with it, so that an unsigned value meets a descriptor position outside its KN2 set
// (docs/ir-spec.md 6a, guard 3: `kotlin/UInt` is compared with `I` or `Lkotlin/UInt;`, `kotlin/ULong` with `J` or `Lkotlin/ULong;`,
// `Array<UInt>` with `[Lkotlin/UInt;`; "A mismatch ... gives the whole member no fact"). `ok` and `qa` are kept as kotlinc wrote them.
package review6f.forge

fun fu(u: UInt, a: IntArray?): Int = 0
fun fl(a: IntArray?): ULong = 0uL
fun fa(x: Array<UInt>, a: IntArray?): Int = 0
fun ok(u: UInt, a: IntArray?): Int = 0
class FF { val pu: UInt? = null; val qa: IntArray? = null }
