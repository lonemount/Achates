// achates-fixture
// source: jvm-spec
// feature: FieldNestedObject
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: readNested
// method: writeNested
// method: bump
// method: replaceInner
// method: moveThenWrite
// method: build
// method: sumBoth
// method: Outer#<init>()V
// method: Outer#<init>(I)V
// method: Outer#depth()I

package spec

// Twin of the Java file: a final class with a field of another final class. The path of a read or a write goes through the field;
// `replaceInner` moves a fresh object into it, `moveThenWrite` writes through the local after the move, and `build` returns a fresh
// `Outer`. `Outer` has two secondary constructors and no primary one, so each assigns `inner` before it returns.
fun readNested(o: Outer): Int = o.inner.x

fun writeNested(o: Outer, v: Int) {
    o.inner.x = v
}

fun bump(o: Outer) {
    o.inner.x += 1
    o.k++
}

fun replaceInner(o: Outer, v: Int) {
    val t = Inner()
    t.x = v
    o.inner = t
}

fun moveThenWrite(o: Outer, v: Int) {
    val t = Inner()
    o.inner = t
    t.x = v
}

fun build(v: Int): Outer {
    val o = Outer()
    o.inner.x = v
    o.k = v + 1
    return o
}

fun sumBoth(a: Outer, b: Outer): Int = a.inner.x + b.inner.x + a.k + b.k

class Inner {
    @JvmField var x: Int = 0
}

class Outer {
    @JvmField var inner: Inner
    @JvmField var k: Int = 0

    constructor() {
        this.inner = Inner()
    }

    constructor(v: Int) {
        this.inner = Inner()
        this.inner.x = v
        this.k = v
    }

    fun depth(): Int = this.inner.x + this.k
}
