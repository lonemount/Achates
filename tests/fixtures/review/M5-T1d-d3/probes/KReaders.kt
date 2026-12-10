// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: KReaders
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: KReadersKt#readTop()I
// method: KReadersKt#readVol()I
// method: KReadersKt#getCounter()I
// method: KReadersKt#setCounter(I)V
// method: KReadersKt#readTable()I
// method: Comp#inClass()I
// method: Comp$Companion#inComp()I
// method: Comp$Companion#stat()I
// method: Comp#stat()I
// method: Obj#inObj()I
// method: KReadersKt#readLate()I

// Probe of M5-T1d-d3, from step 0: Kotlin's static shapes, under kotlinc.
package review

var counter = 0
private var hidden = 1
@Volatile var vol = 2
lateinit var late: String
val table = intArrayOf(1, 2)

fun readTop(): Int = counter + hidden
fun readVol(): Int = vol
fun readLate(): Int = late.length
fun readTable(): Int = table[0]

class Comp {
    companion object {
        var cv = 3
        @JvmField var jf = 4
        @JvmStatic fun stat(): Int = cv
        fun inComp(): Int = cv + jf
    }
    fun inClass(): Int = cv + jf
}

object Obj {
    var ov = 5
    fun inObj(): Int = ov
}
