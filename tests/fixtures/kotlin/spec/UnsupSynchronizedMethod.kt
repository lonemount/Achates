// achates-fixture
// source: jvm-spec
// feature: UnsupSynchronizedMethod
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: MONITOR
// evidence: none
// covers: rule:monitors
// method: inc
// method: Gauge#tick()I
// method: viaInc
// reason: UNKNOWN_EXTERNAL:spec.UnsupSynchronizedMethodKt#inc([I)I
// covers: rule:callee-models

package spec

// Twin of the Java file: `@Synchronized` sets `ACC_SYNCHRONIZED` on the method, a static one for a top-level function. It is
// refused with `MONITOR` and nothing else, and a caller is refused for its callee (`UNKNOWN_EXTERNAL`).
@Synchronized
fun inc(a: IntArray): Int {
    a[0] += 1
    return a[0]
}

fun viaInc(a: IntArray): Int = inc(a) + 1

class Gauge {
    @JvmField var n: Int = 0

    @Synchronized
    fun tick(): Int {
        n += 1
        return n
    }
}
