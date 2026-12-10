// achates-fixture
// source: jvm-spec
// feature: CallBoolArg
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: calls of a function with a `Boolean` parameter, the argument shown to be 0 or 1 by one of the forms of
// docs/ir-spec.md 3.2.3 (a call's result, a parameter, `and`, a constant, a `BooleanArray` element, a comparison).
fun isPos(x: Int): Boolean = x > 0

fun both(f: Boolean, g: Boolean): Boolean = f && g

fun pick(c: Boolean, a: Int, b: Int): Int = if (c) a else b

fun callPick(a: Int, b: Int): Int = pick(isPos(a), a, b)

fun viaParam(f: Boolean, a: Int, b: Int): Int = pick(f, a, b)

fun viaNot(f: Boolean, a: Int, b: Int): Int = pick(!f, a, b)

fun viaAnd(f: Boolean, g: Boolean, a: Int, b: Int): Int = pick(f and g, a, b)

fun viaCompare(a: Int, b: Int): Int = pick(a > b, a, b)

fun viaConst(a: Int, b: Int): Int = pick(true, a, b) * 10 + pick(false, a, b)

fun viaFlags(flags: BooleanArray, i: Int, a: Int, b: Int): Int = pick(flags[i], a, b)

fun viaCall(f: Boolean, g: Boolean, a: Int, b: Int): Int = pick(both(f, g), a, b)
