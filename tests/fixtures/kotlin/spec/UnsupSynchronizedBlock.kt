// achates-fixture
// source: jvm-spec
// feature: UnsupSynchronizedBlock
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: MONITOR, EXCEPTION_HANDLER
// evidence: none
// covers: rule:monitors
// method: guarded
// method: bump
// method: Lock#tick()I

package spec

// Twin of the Java file: `synchronized(lock) { ... }` is an inline function of the standard library, and kotlinc writes its body
// at the call: `monitorenter`, `monitorexit` and the exception table of a `try`/`finally`.
fun guarded(a: IntArray): Int {
    synchronized(a) {
        a[0] += 1
        return a[0]
    }
}

fun bump(a: IntArray) {
    synchronized(a) {
        a[0]++
    }
}

class Lock {
    @JvmField var n: Int = 0

    fun tick(): Int {
        synchronized(this) {
            n += 1
            return n
        }
    }
}
