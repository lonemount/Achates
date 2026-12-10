// achates-fixture
// source: jvm-spec
// feature: NamesOverloadClass
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: size(Lspec/Box;)I
// method: size(Lspec/Cell;)I
// method: size(Lspec/Box;Lspec/Cell;)I
// method: size(Lspec/Cell;Lspec/Box;)I
// method: touch(Lspec/Box;)V
// method: touch(Lspec/Cell;)V
// method: make(I)Lspec/Box;
// method: make(II)Lspec/Cell;
// method: callAll
// method: Box#<init>()V
// method: Box#<init>(I)V
// method: Box#<init>(Lspec/Box;)V
// method: Box#<init>(Lspec/Cell;)V
// method: Box#add(I)I
// method: Box#add(Lspec/Cell;)I
// method: Box#add(J)J
// method: Cell#<init>(II)V

package spec

// Twin of the Java file: overloads that differ in a class type (two classes in one position), `make` with a different result,
// four constructors of `Box` (secondary constructors, no primary one) and three instance methods `add`. The suffix spells a class
// by its descriptor (`docs/naming.md`, "Overloads").
fun size(b: Box): Int = b.n

fun size(c: Cell): Int = c.a + c.b

fun size(b: Box, c: Cell): Int = b.n * (c.a + c.b)

fun size(c: Cell, b: Box): Int = b.n - c.a

fun touch(b: Box) {
    b.n += 1
}

fun touch(c: Cell) {
    c.a += 1
}

fun make(n: Int): Box = Box(n)

fun make(a: Int, b: Int): Cell = Cell(a, b)

fun callAll(b: Box, c: Cell): Int {
    touch(b)
    touch(c)
    return size(b) + size(c) + size(b, c) + size(c, b)
}

class Box {
    @JvmField var n: Int = 0

    constructor()

    constructor(n: Int) {
        this.n = n
    }

    constructor(o: Box) {
        this.n = o.n
    }

    constructor(c: Cell) {
        this.n = c.a
    }

    fun add(d: Int): Int {
        n += d
        return n
    }

    fun add(c: Cell): Int {
        n += c.a
        return n
    }

    fun add(d: Long): Long {
        n += d.toInt()
        return n.toLong()
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Box = Box(seed * 4 - 3)
    }
}

class Cell(@JvmField var a: Int, @JvmField var b: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed + 1, seed * 2)
    }
}
