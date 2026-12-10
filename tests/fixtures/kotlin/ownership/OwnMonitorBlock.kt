// achates-fixture
// source: ownership-rule
// feature: OwnMonitorBlock
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: MONITOR, EXCEPTION_HANDLER
// evidence: none
// covers: rule:monitors
// method: bump
// method: OwnMonitorBlockKt#read

package ownership

// Twin of the Java file: `synchronized (this) { ... }` is `monitorenter`, `monitorexit` and the exception table that releases the
// lock on a throw.
class OwnMonitorBlock {
    @JvmField var x: Int = 0

    fun bump(): Int {
        synchronized(this) {
            this.x = this.x + 1
            return this.x
        }
    }
}

fun read(b: Box): Int {
    synchronized(b) {
        return b.x
    }
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}
