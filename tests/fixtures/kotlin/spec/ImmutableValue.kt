// achates-fixture
// source: jvm-spec
// feature: ImmutableValue
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: add
// method: identity
// method: swapXY
// method: pick
// method: sum
// method: mkSeg
// method: flip
// method: span
// method: retag
// method: Point#<init>(II)V
// method: Point#withX(I)Lspec/Point;
// method: Point#plus(Lspec/Point;)Lspec/Point;
// method: Seg#<init>(Lspec/Point;Lspec/Point;)V
// method: Tag#<init>(JZBCS)V

package spec

// Twin of the Java file: a final class whose fields are all final and scalar (or of such a class) is a value class
// (docs/ownership.md section 3), held by the model as a Lean value. `@JvmField val` makes the field a public final one. kotlinc
// tests each non-null parameter of a class type for null at the start of a function and of a constructor
// (`Intrinsics.checkNotNullParameter`, docs/ir-spec.md L29). `Point` is not a `data class`: its generated `equals`, `hashCode`
// and `toString` are not this fixture's subject.
fun add(a: Point, b: Point): Point = Point(a.x + b.x, a.y + b.y)

fun identity(p: Point): Point = p

fun swapXY(p: Point): Point = Point(p.y, p.x)

fun pick(a: Point, b: Point, c: Int): Point {
    if (c > 0) return a
    return b
}

fun sum(p: Point): Int = p.x + p.y

fun mkSeg(p: Point, q: Point): Seg = Seg(p, q)

fun flip(s: Seg): Seg = Seg(s.b, s.a)

fun span(s: Seg): Int = s.b.x - s.a.x + s.b.y - s.a.y

fun retag(t: Tag, id: Long): Tag = Tag(id, t.on, t.kind, t.c, t.s)

class Point(@JvmField val x: Int, @JvmField val y: Int) {
    fun withX(nx: Int): Point = Point(nx, this.y)

    fun plus(o: Point): Point = Point(this.x + o.x, this.y + o.y)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Point = Point(seed - 3, seed * 5)
    }
}

class Seg(@JvmField val a: Point, @JvmField val b: Point) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Seg = Seg(Point.gen(seed), Point.gen(seed + 1))
    }
}

class Tag(
    @JvmField val id: Long,
    @JvmField val on: Boolean,
    @JvmField val kind: Byte,
    @JvmField val c: Char,
    @JvmField val s: Short,
) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Tag =
            Tag(seed.toLong(), seed % 2 == 0, seed.toByte(), (seed + 60).toChar(), (seed * 100).toShort())
    }
}
