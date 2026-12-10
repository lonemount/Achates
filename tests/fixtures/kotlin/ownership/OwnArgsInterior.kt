// achates-fixture
// source: ownership-rule
// feature: OwnArgsInterior
// compilers: kotlinc
// milestone: M4
// covers: rule:call-sites
// method: OwnArgsInteriorKt#writeX
// verdict: ACCEPT
// evidence: diff+monitor
// method: OwnArgsInteriorKt#writeBoth
// verdict: ACCEPT
// evidence: diff+monitor
// method: OwnArgsInteriorKt#interiorOk
// verdict: ACCEPT
// evidence: diff+monitor
// method: both
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsInteriorDriver#run
// method: OwnArgsInteriorKt#interiorBoth
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsInteriorDriver#run

package ownership

// Twin of the Java file: an object and a part of it in one call. When the callee writes the field `x` of the first and only reads
// the array (`writeX`) the places differ and the call is accepted (`interiorOk`); when it writes both (`writeBoth`) rule 3b refuses it.
class OwnArgsInterior {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)

    fun both() {
        writeBoth(this, this.w)
    }
}

fun writeX(b: OwnArgsInterior, a: IntArray) {
    b.x = 1
    val v = a[0]
}

fun writeBoth(b: OwnArgsInterior, a: IntArray) {
    b.x = 1
    a[0] = 2
}

fun interiorOk(b: OwnArgsInterior) {
    writeX(b, b.w)
}

fun interiorBoth(b: OwnArgsInterior) {
    writeBoth(b, b.w)
}

object OwnArgsInteriorDriver {
    @JvmStatic
    fun run() {
        val o = OwnArgsInterior()
        o.both()
        if (o.x != 1 || o.w[0] != 2) throw IllegalStateException("both")
        val p = OwnArgsInterior()
        interiorBoth(p)
        if (p.x != 1 || p.w[0] != 2) throw IllegalStateException("interiorBoth")
    }
}
