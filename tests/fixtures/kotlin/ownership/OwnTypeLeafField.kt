// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafField
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull
// method: frameK
// method: outerZ
// method: setFieldCtr
// method: storeCtr

package ownership

// Twin of the Java file: a final class (Kotlin's default) with a field of a leaf class's type is an owned class, and so is the
// class that has a field of that class (docs/ownership.md section 3, rule 2). `frameK` and `outerZ` read a scalar and never touch the
// leaf object; their manifests list `closed_world` all the same (section 8, item 7). `setFieldCtr` writes through the field and
// `storeCtr` moves a fresh leaf object into it.
fun frameK(f: Frame): Int = f.k

fun outerZ(o: Outer): Int = o.z

fun setFieldCtr(f: Frame, v: Int) {
    f.c.n = v
}

fun storeCtr(f: Frame, n: Int) {
    f.c = Ctr(n)
}

open class Ctr(@JvmField var n: Int) {
    @JvmField var w: IntArray = IntArray(2)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Ctr = Ctr(seed - 2)
    }
}

class Frame(@JvmField var c: Ctr, @JvmField var k: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Frame = Frame(Ctr.gen(seed), seed * 3)
    }
}

class Outer(@JvmField var f: Frame, @JvmField var z: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Outer = Outer(Frame.gen(seed), seed + 5)
    }
}
