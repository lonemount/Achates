// review probe of tests/fixtures/review/M4-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M4-T6
// feature: KtCalls
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// covers: rule:call-sites
// method: twice([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: KtCallsDriver#run
// method: reader([I)I
// reason: ALIAS_ARGS
// evidence: monitor
// witness: KtCallsDriver#run
// method: withDefault([II)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: KtCallsDriver#run
// method: KBox#self()V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: KtCallsDriver#run
// method: KBox$Companion#viaCompanion([I)V
// reason: ALIAS_ARGS
// evidence: monitor
// witness: KtCallsDriver#run
// method: bump()V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: KtCallsDriver#statics
// method: same([I[I)Z
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: KtCallsDriver#pair

package probe

// kotlinc's shapes through the weaving: the facade class, a $default bridge, a class with a primary constructor, a companion object
// (Kotlin code calls it on the Companion, not through the outer class's @JvmStatic bridge), an object witness with @JvmStatic, and a top-level var (a static of the facade).
var total = 0

fun w2(a: IntArray, b: IntArray) { a[0] = b[0] + 1 }
fun twice(a: IntArray) { w2(a, a) }
fun reader(a: IntArray): Int = a[0] + a[0]
fun withDefault(a: IntArray, k: Int = 1) { if (k > 0) w2(a, a) }
fun bump() { total++ }
fun same(a: IntArray, b: IntArray): Boolean = a === b

class KBox(var w: IntArray) {
    fun self() { w2(w, w) }
    companion object {
        @JvmStatic fun viaCompanion(a: IntArray) { w2(a, a) }
    }
}

object KtCallsDriver {
    @JvmStatic fun run() {
        twice(intArrayOf(1))
        reader(intArrayOf(1))
        withDefault(intArrayOf(1))
        KBox(intArrayOf(1)).self()
        KBox.viaCompanion(intArrayOf(1))
    }
    @JvmStatic fun statics() { bump() }
    @JvmStatic fun pair(shared: Boolean): Int { val a = intArrayOf(1); return if (same(a, if (shared) a else a.copyOf())) 1 else 0 }
}
