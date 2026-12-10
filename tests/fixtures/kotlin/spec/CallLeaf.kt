// achates-fixture
// source: jvm-spec
// feature: CallLeaf
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: dotTwo
// method: selfDot
// method: scaleBy
// method: Vec#<init>(II)V
// method: Vec#dot(Lspec/Vec;)J
// method: Vec#scale(I)V

package spec

// Twin of the Java file: `invokevirtual` of `open fun` methods on an `open class` that nothing extends, so each call is
// `dispatch: cha` and the manifest lists `closed_world` (docs/ir-spec.md L34). The calls pass an object argument and a `void`
// result; `selfDot` passes one object as the receiver and the argument, which is accepted because the callee only reads them
// (docs/ownership.md section 5.1, rule 3).
fun dotTwo(a: Vec, b: Vec): Long = a.dot(b)

fun selfDot(a: Vec): Long = a.dot(a)

fun scaleBy(v: Vec, k: Int) {
    v.scale(k)
}

open class Vec(@JvmField var x: Int, @JvmField var y: Int) {
    open fun dot(o: Vec): Long = x.toLong() * o.x + y.toLong() * o.y

    open fun scale(k: Int) {
        x *= k
        y *= k
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Vec = Vec(seed - 3, seed * 2)
    }
}
