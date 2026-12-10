// achates-fixture
// source: jvm-spec
// feature: StaticNestedClass
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: StaticNestedClassKt#viaNested
// method: StaticNestedClassKt#make
// method: StaticNestedClassKt#bump
// method: StaticNestedClassKt#viaDeep
// method: StaticNestedClass$Cell#<init>(I)V
// method: StaticNestedClass$Cell#get()I
// method: StaticNestedClass$Mid$Leaf#<init>(I)V
// method: StaticNestedClass$Mid$Leaf#get()I

package spec

// Twin of the Java file: a nested class that is not `inner` is a static nested class, with a name that has a `$`
// (`spec.StaticNestedClass$Cell`, and `spec.StaticNestedClass$Mid$Leaf` one level down) and no reference to the enclosing
// object. The file declares the class `StaticNestedClass`, so that is the primary class, and the top-level functions
// are in the facade `StaticNestedClassKt`, which the selectors name.
class StaticNestedClass {
    class Cell(@JvmField var v: Int) {
        fun get(): Int = this.v

        companion object {
            @JvmStatic
            fun gen(seed: Int): Cell = Cell(seed + 2)
        }
    }

    class Mid {
        class Leaf(@JvmField var v: Int) {
            fun get(): Int = this.v

            companion object {
                @JvmStatic
                fun gen(seed: Int): Leaf = Leaf(seed - 2)
            }
        }
    }
}

fun viaNested(v: Int): Int {
    val c = StaticNestedClass.Cell(v)
    c.v += 1
    return c.v
}

fun make(v: Int): StaticNestedClass.Cell = StaticNestedClass.Cell(v)

fun bump(c: StaticNestedClass.Cell) {
    c.v++
}

fun viaDeep(v: Int): Int {
    val l = StaticNestedClass.Mid.Leaf(v)
    return l.get() * 2
}
