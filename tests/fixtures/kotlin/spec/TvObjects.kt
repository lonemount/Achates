// achates-fixture
// source: jvm-spec
// feature: TvObjects
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-objects, rule:params-borrowed, rule:fresh-allocations
// method: sumPoint
// method: lineDx
// method: shift
// method: setX
// method: make
// method: makeSum
// method: makeLine
// method: chain
// method: Point#<init>(II)V
// method: Point#<init>(I)V
// method: Point#<init>()V
// method: Line#<init>(IIII)V
// method: Point#sum()I
// method: Point#scale(I)V
// method: Point#swap()V
// method: Line#dx()I
// method: Line#grow(I)V

package spec

// Twin of the Java file (M12-F1): constructors that call another constructor (`this(...)`), field reads and writes through two levels, a
// written parameter, a fresh object, and instance methods. The fields are @JvmField so that they are read and written directly.
fun sumPoint(p: Point): Int = p.x + p.y
fun lineDx(l: Line): Int = l.b.x - l.a.x
fun shift(l: Line, d: Int) {
    l.a.x += d
    l.b.y -= d
}
fun setX(p: Point, v: Int) { p.x = v }
fun make(x: Int, y: Int): Point = Point(x, y)
fun makeSum(x: Int): Int {
    val p = Point(x)
    return p.x + p.y
}
fun makeLine(a: Int, b: Int): Int {
    val l = Line(a, b, b, a)
    return l.dx() + l.a.y
}
fun chain(l: Line): Int {
    val q = l.a
    q.scale(2)
    return q.sum() + l.b.sum()
}

class Point(@JvmField var x: Int, @JvmField var y: Int) {
    constructor(x: Int) : this(x, x + 1)
    constructor() : this(0)

    fun sum(): Int = x + y

    fun scale(k: Int) {
        x *= k
        y *= k
    }

    fun swap() {
        val t = x
        x = y
        y = t
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Point = Point(seed * 3 - 4, 1000 - seed)
    }
}

class Line(x1: Int, y1: Int, x2: Int, y2: Int) {
    @JvmField var a: Point = Point(x1, y1)
    @JvmField var b: Point = Point(x2, y2)

    fun dx(): Int = b.x - a.x

    fun grow(d: Int) { b.x += d }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Line = Line(seed, 2 * seed, 3 * seed - 1, 7)
    }
}
