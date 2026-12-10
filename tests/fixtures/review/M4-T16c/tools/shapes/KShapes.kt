// Not a fixture. The Kotlin shapes, compiled by the pinned kotlinc under --deep and read by tools/Kinds.java.
package kshapes

open class KOpen(@JvmField var v: Int)                  // kind class: a leaf class when nothing extends it
class KFinal(@JvmField var v: Int)                      // final by default
open class KExt(@JvmField var v: Int)
class KSub(v: Int) : KExt(v)                            // KExt is extended: open
sealed class KSealed { class A : KSealed() }            // abstract; A has another superclass
abstract class KAbs
object KObj { @JvmField var v: Int = 0 }                // final; its INSTANCE is a static field
data class KData(val x: Int)                            // final
enum class KEnum { A, B }
enum class KEnumBodies { A { override fun f() = 1 }, B { override fun f() = 2 }; abstract fun f(): Int }
interface KI { fun f(): Int }
interface KIDefault { fun d(): Int = 1 }                // kotlinc writes KIDefault$DefaultImpls, a final class
class KImpl : KIDefault
class KOuter { inner class KInner(@JvmField var v: Int) }
@JvmInline value class KV(val x: Int)
open class KWithCompanion(@JvmField var v: Int) { companion object { @JvmField var count: Int = 0 } }   // KWithCompanion$Companion is final
class KAnon { fun mk(): Any = object : KOpen(1) { } }   // KAnon$mk$1 extends KOpen: KOpen is open in this compilation
fun interface KFun { fun run(): Int }
fun useLambda(): KFun = KFun { 1 }                      // invokedynamic: no class file
