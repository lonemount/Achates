// achates-fixture
// source: jvm-spec
// feature: BoolLogic
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: Boolean `and`, `or` and `xor` (non-short-circuit: iand, ior, ixor on 0 and 1), the compound forms written
// as `r = r and b`, and negation as `xor true`. There is no branch: `&&`, `||` and `!` may compile to branches and belong to the
// comparison group.
fun and(a: Boolean, b: Boolean): Boolean = a and b
fun or(a: Boolean, b: Boolean): Boolean = a or b
fun xor(a: Boolean, b: Boolean): Boolean = a xor b
fun not(a: Boolean): Boolean = a xor true
fun nand(a: Boolean, b: Boolean): Boolean = (a and b) xor true
fun nor(a: Boolean, b: Boolean): Boolean = (a or b) xor true
fun xnor(a: Boolean, b: Boolean): Boolean = (a xor b) xor true
fun andTrue(a: Boolean): Boolean = a and true
fun orFalse(a: Boolean): Boolean = a or false
fun andFalse(a: Boolean): Boolean = a and false
fun orTrue(a: Boolean): Boolean = a or true
fun three(a: Boolean, b: Boolean, c: Boolean): Boolean = (a or b) and (c xor true)
fun compound(a: Boolean, b: Boolean, c: Boolean): Boolean {
    var r = a
    r = r and b
    r = r or c
    r = r xor a
    return r
}
fun majority(a: Boolean, b: Boolean, c: Boolean): Boolean = (a and b) or (a and c) or (b and c)
