// achates-fixture
// source: jvm-spec
// feature: CtorInstanceInit
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Init#<init>(I)V
// method: Init#<init>()V
// method: Init#<init>(J)V
// method: probe
// method: probeDefault
// method: probeLong

package spec

// Twin of the Java file: property initialisers and an `init` block run in the order of the text, after `super()` and before the
// body, in each secondary constructor that does not delegate with `this(...)` (`Init(Long)` delegates, so they run once, in the
// callee). The block reads `a`, writes an element of the array `w` that an initialiser made, and changes `a` after `b` read it.
fun probe(d: Int): Int {
    val i = Init(d)
    return i.a * 1000 + i.b * 100 + i.d + i.w[1] + (i.c shr 40).toInt()
}

fun probeDefault(): Int {
    val i = Init()
    return i.a * 1000 + i.b * 100 + i.d + i.w[1] + (i.c shr 40).toInt()
}

fun probeLong(d: Long): Int {
    val i = Init(d)
    return i.d + i.a
}

class Init {
    @JvmField var a: Int = 5
    @JvmField var b: Int = a + 1
    @JvmField var w: IntArray = IntArray(3)
    @JvmField var c: Long = 1L shl 40

    init {
        a = a * 3
        w[1] = a
    }

    @JvmField var d: Int = 0

    constructor(d: Int) {
        this.d = d + a + b
    }

    constructor() {
        this.d = a - b
    }

    constructor(d: Long) : this(d.toInt())
}
