// achates-fixture
// source: ownership-rule
// feature: OwnTypeNonFinal
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:params-borrowed
// method: bump
// method: peek
// method: Meter#<init>(I)V
// method: Meter#add(I)V

package ownership

// Twin of the Java file: an `open class` that nothing extends is a leaf class (docs/ownership.md section 3), so `Meter` is an
// owned class: a borrowed parameter written in place, the `this` of its own instance method and the object of its constructor.
// `add` is a plain `fun`, which is final in Kotlin; the class is what is open. The hook `gen` is in the companion object, as
// docs/fixture-format.md 9.1 says.
fun bump(m: Meter, d: Int) {
    m.count += d
    m.total += d
}

fun peek(m: Meter): Long = m.count + m.total

open class Meter(c: Int) {
    @JvmField var count: Int = c
    @JvmField var total: Long = 2L * c

    fun add(d: Int) {
        count += d
        total += d
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Meter = Meter(seed - 3)
    }
}
