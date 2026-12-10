// achates-fixture
// source: jvm-spec
// feature: CallInstance
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: tick
// method: viaNew
// method: total
// method: scale
// method: wipe
// method: selfPlus
// method: Counter#<init>(I)V
// method: Counter#add(I)V
// method: Counter#get()I
// method: Counter#scaled(J)J
// method: Counter#sumInto([I)I
// method: Counter#reset()V
// method: Counter#plus(Lspec/Counter;)I
// method: Counter#addTwice(I)I

package spec

// Twin of the Java file: `invokevirtual` on a final class (every Kotlin class is final unless it is `open`), so `dispatch: exact`.
fun tick(c: Counter, d: Int): Int {
    c.add(d)
    c.add(d + 1)
    return c.get()
}

fun viaNew(d: Int): Int {
    val c = Counter(d)
    c.add(1)
    return c.get()
}

fun total(c: Counter, a: IntArray): Int = c.sumInto(a)

fun scale(c: Counter, k: Long): Long = c.scaled(k)

fun wipe(c: Counter) {
    c.reset()
}

fun selfPlus(c: Counter): Int = c.plus(c)

class Counter(start: Int) {
    @JvmField var total: Int = start
    @JvmField var wide: Long = 0L

    fun add(d: Int) {
        total += d
    }

    fun get(): Int = total

    fun scaled(k: Long): Long {
        wide += k * total
        return wide
    }

    fun sumInto(a: IntArray): Int {
        for (i in a.indices) {
            total += a[i]
        }
        return total
    }

    fun reset() {
        total = 0
        wide = 0L
    }

    fun plus(o: Counter): Int = total + o.total

    fun addTwice(d: Int): Int {
        add(d)
        add(d)
        return get()
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Counter = Counter(seed * 5 - 7)
    }
}
