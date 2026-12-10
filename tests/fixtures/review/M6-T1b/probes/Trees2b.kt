package review2bt

// Round 2 of M6-T1b's review, a helper program (no fixture marker): Kotlin sealed classes whose backticked names are outside the
// value format's grammar (docs/value-format.md 7; docs/ownership.md 3 and 3.1), nested ones the metadata spells with a dot where the
// class file has a `$`, and a control inside the grammar. Kotlin takes no escape in an identifier, so the names are written as they are.
sealed class `Sh-ape` {
    class Circ(val r: Int) : `Sh-ape`()
    class Sq(val s: Int) : `Sh-ape`()
}
class Outer {
    sealed class `In-ner` {
        class A(val x: Int) : `In-ner`()
    }
}
sealed class Good {
    class G1(val x: Int) : Good()
}

fun useShape(s: `Sh-ape`): Int = 0
fun useCirc(c: `Sh-ape`.Circ): Int = c.r
fun useInner(i: Outer.`In-ner`.A): Int = i.x
fun useGood(g: Good): Int = 0
fun useG1(g: Good.G1): Int = g.x
