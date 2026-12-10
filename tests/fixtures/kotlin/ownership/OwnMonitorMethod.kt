// achates-fixture
// source: ownership-rule
// feature: OwnMonitorMethod
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: MONITOR
// evidence: none
// covers: rule:monitors
// method: bump
// method: Box#peek

package ownership

// Twin of the Java file: `@Synchronized` gives the method the flag `ACC_SYNCHRONIZED`, `MONITOR` with no instruction and no
// exception table.
class OwnMonitorMethod {
    @JvmField var x: Int = 0

    @Synchronized
    fun bump(): Int {
        this.x = this.x + 1
        return this.x
    }
}

class Box {
    @JvmField var x: Int = 0

    @Synchronized
    fun peek(): Int = this.x
}
