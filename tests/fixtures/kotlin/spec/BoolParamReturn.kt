// achates-fixture
// source: jvm-spec
// feature: BoolParamReturn
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: Boolean parameters and returns at the descriptor boundary (D10): a Boolean is an int 0 or 1 inside the
// method and a Lean Bool outside. The functions only pass Booleans through; no branch is needed. Z sits beside Int and Long
// parameters. kotlinc adds no null check for a primitive parameter. `overwrite` works on `var` copies of its parameters.
fun id(b: Boolean): Boolean = b
fun second(a: Boolean, b: Boolean): Boolean = b
fun viaLocal(b: Boolean): Boolean { val c = b; return c }
fun constTrue(): Boolean = true
fun constFalse(): Boolean = false
fun pick(x: Int, b: Boolean, y: Long): Boolean = b
fun ignoreBool(b: Boolean, x: Int): Int = x
fun ignoreBoolL(x: Long, b: Boolean): Long = x
fun overwrite(p: Boolean, q: Boolean): Boolean {
    var a = p
    var b = q
    a = b
    b = true
    return a
}
