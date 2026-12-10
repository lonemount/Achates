// achates-fixture
// source: jvm-spec
// feature: FieldDefaults
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: defInt
// method: defLong
// method: defByte
// method: defShort
// method: defChar
// method: defBool
// method: allZero
// method: afterWrite
// method: Defaults#<init>()V
//
// method: NullArray#<init>()V
// method: NullObject#<init>()V
//
// method: nullArrayRead
// method: nullObjectRead

package spec

// Twin of the Java file. A new object has every field zero, `false` or `null`. kotlinc leaves a property that is initialised to
// its default alone (checked on the class file: the constructors of `Defaults` and `NullArray` are `Object.<init>` and a return), so
// the value read is the default of the JVM.
//
// A field of an array or class type that can be `null` is `IntArray?` or `Defaults?`. The metadata marks it nullable, so the lifter
// flags the field (docs/ir-spec.md 6a, KN1), and a flagged field is outside `DA` and outside the constructor's "every field"
// requirements (docs/ownership.md 5.0 and 4, "Definite assignment"). So the constructors of `NullArray` and `NullObject` are
// accepted, and so are the two methods that build the object and test the field: the callee has a model, so there is no
// `UNKNOWN_EXTERNAL`, and the read of a flagged field is `M(p)`, which the null test admits (5.0, the two null refinements).
//
// The Java twin has no flag, and keeps its four rejects (`NULLABLE_FIELD` twice, `UNKNOWN_EXTERNAL` twice). Before the flag this
// file had the same four.
//
// (These lines stand where the four rejects' header lines stood: a golden carries the source line of every statement.)
//
//
fun defInt(): Int = Defaults().i

fun defLong(): Long = Defaults().l

fun defByte(): Byte = Defaults().b

fun defShort(): Short = Defaults().s

fun defChar(): Char = Defaults().c

fun defBool(): Boolean = Defaults().z

fun allZero(): Long {
    val d = Defaults()
    return d.i + d.l + d.b + d.s + d.c.code + (if (d.z) 1 else 0)
}

fun afterWrite(x: Int): Long {
    val d = Defaults()
    d.s = x.toShort()
    return d.i + d.l + d.b + d.s + d.c.code + (if (d.z) 1 else 0)
}

fun nullArrayRead(): Int {
    val a = NullArray()
    return if (a.w == null) 1 else 0
}

fun nullObjectRead(): Int {
    val o = NullObject()
    return if (o.d == null) 1 else 0
}

class Defaults {
    @JvmField var i: Int = 0
    @JvmField var l: Long = 0L
    @JvmField var b: Byte = 0
    @JvmField var s: Short = 0
    @JvmField var c: Char = '\u0000'
    @JvmField var z: Boolean = false
}

class NullArray {
    @JvmField var w: IntArray? = null
}

class NullObject {
    @JvmField var d: Defaults? = null
}
