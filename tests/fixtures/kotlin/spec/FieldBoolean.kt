// achates-fixture
// source: jvm-spec
// feature: FieldBoolean
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: flip
// method: andIn
// method: orIn
// method: xorIn
// method: setIf
// method: count
// method: both
// method: any
// method: copy
// method: Flag#isOn()Z
// method: Flag#toggle()V
// method: Flag#assign(Z)V

package spec

// Twin of the Java file: `putfield` and `getfield` of a `boolean` field (descriptor `Z`; D10). A boolean is an int that holds
// 0 or 1 inside a body, and is written with its low bit (docs/ir-spec.md section 1, "Objects"). `and`, `or` and
// `xor` of two Booleans are `iand`, `ior` and `ixor`; `&&` and `||` are branches.
fun get(f: Flag): Boolean = f.on

fun set(f: Flag, v: Boolean) {
    f.on = v
}

fun flip(f: Flag) {
    f.on = !f.on
}

fun andIn(f: Flag, x: Boolean) {
    f.on = f.on and x
}

fun orIn(f: Flag, x: Boolean) {
    f.on = f.on or x
}

fun xorIn(f: Flag, x: Boolean) {
    f.on = f.on xor x
}

fun setIf(f: Flag, x: Int) {
    f.on = x > 0
}

fun count(a: Flag, b: Flag, c: Flag): Int = (if (a.on) 1 else 0) + (if (b.on) 1 else 0) + (if (c.on) 1 else 0)

fun both(a: Flag, b: Flag): Boolean = a.on && b.on

fun any(a: Flag, b: Flag): Boolean = a.on || b.on

fun copy(dst: Flag, src: Flag) {
    dst.on = src.on
}

class Flag {
    @JvmField var on: Boolean = false

    fun isOn(): Boolean = this.on

    fun toggle() {
        this.on = !this.on
    }

    fun assign(v: Boolean) {
        this.on = v
    }
}
