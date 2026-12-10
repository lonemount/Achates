// achates-fixture
// source: ownership-rule
// feature: OwnTypeImmutableNested
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: grow
// method: width
// method: start
// method: Seg#<init>(Lownership/Pt;Lownership/Pt;)V

package ownership

// Twin of the Java file: a value class with fields of another value class is a value class (docs/ownership.md section 3, rule 1,
// the least fixed point). `start` returns a part: a copy of a value, never `ALIAS_RETURN` (section 5).
fun grow(s: Seg, d: Int): Seg = Seg(s.a, Pt(s.b.x + d, s.b.y + d))

fun width(s: Seg): Int = s.b.x - s.a.x

fun start(s: Seg): Pt = s.a

class Pt(@JvmField val x: Int, @JvmField val y: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Pt = Pt(seed + 1, seed * 2)
    }
}

class Seg(@JvmField val a: Pt, @JvmField val b: Pt) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Seg = Seg(Pt.gen(seed), Pt.gen(seed + 5))
    }
}
