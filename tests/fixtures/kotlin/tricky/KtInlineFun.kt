// achates-fixture
// source: tricky-source
// feature: KtInlineFun
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:inline-fun
// method: twice
// method: mixBits
// method: widenSum
// method: callTwice
// method: callMix
// method: callWiden
// method: inlineInArgument
// method: shadowedNames
// method: nestedTwice

package tricky

// A user `inline fun` whose body is not a lambda and takes none: straight-line arithmetic. kotlinc keeps a regular method for
// each (a public `inline fun` can be called from Java and from other modules) and copies the body into every call site, with
// the call site's arguments stored in fresh locals and an extra local (`$i$f$name`) that marks the inlined body in the
// debug tables. The callers have no `invokestatic` of the inline function, only its body.
inline fun twice(x: Int): Int = x * 2 + 1
inline fun mixBits(a: Int, b: Int): Int = (a shl 3) xor (b ushr 2)
inline fun widenSum(a: Int, b: Long): Long = a + b * 3L
fun callTwice(a: Int): Int = twice(a) + twice(a + 1)
// An inline call inside an inline call: kotlinc separates the two inlined bodies with a `nop` (a marker for the debug tables).
// docs/ir-spec.md section 6 translates `nop` as an instruction with no effect (L21), so this function is an ACCEPT like the others.
fun nestedTwice(a: Int): Int = twice(twice(a))
fun callMix(a: Int, b: Int): Int = mixBits(a, b) + mixBits(b, a)
fun callWiden(a: Int, b: Long): Long = widenSum(a, b) - widenSum(a, 1L)
fun inlineInArgument(a: Int, b: Int): Int = mixBits(twice(a), b)
fun shadowedNames(x: Int): Int {
    val a = x + 1
    val b = a * 3
    return mixBits(b, a) + twice(a)
}
