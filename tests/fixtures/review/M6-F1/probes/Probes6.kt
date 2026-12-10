// Not a fixture of the suite (no marker here): run.sh prepends a header so that `achates fixtures build --root <scratch>`
// compiles the file in a scratch root. The expectations are expected/probes.txt, derived from the texts:
//   applyParam, letParam, runReturnsParam: the inlined scope function returns its receiver, a parameter, so the
//     `areturn` is of a reference rooted at a parameter of an owned type: ALIAS_RETURN (docs/ownership.md section 4,
//     `return load x`; rule params-borrowed). This is the claim of KtLetApplyAlso's prose ("returning the parameter
//     itself would be ALIAS_RETURN"), pinned with the three scope functions that return the receiver.
//   alsoParamIndex: `also` returns the receiver, and the method indexes it instead of returning it: ACCEPT, writes a.
//   leaf: a suspend function with no suspension point, the shape of UnsupCoroutine's plainSuspend: the same three reasons.
//   twice: a suspend function that suspends (the state machine the file leaves out): refused, and among its reasons the
//     two UNSUPPORTED_TYPE of its descriptor, whatever 2.6 says of the continuation class (not pinned beyond that).
//   constTemplate: a template whose parts are all constants is folded by kotlinc to an `ldc` of the string and, with
//     `.length` of a constant, to the constant itself (`iconst_3; ireturn`): no template is left, so the method is ACCEPT
//     (the derivation reads the class file; whichever form kotlinc writes is judged by the text).
//   longOnlyPart: a one-part template of a Long is `String.valueOf(J)` and `length()`: two UNKNOWN_EXTERNAL and no
//     INVOKEDYNAMIC, as the file's templateOnlyPart says of an Int.
// The header that run.sh prepends is nine lines, so the line of each `fun` in the compiled file is its line here plus nine.
package tricky

fun applyParam(a: IntArray): IntArray = a.apply { this[0] = 1 }

fun letParam(a: IntArray): IntArray = a.let { it }

fun alsoParamIndex(a: IntArray, i: Int): Int = a.also { it[i] = i }[0]

suspend fun leaf(x: Int): Int = x + 1

suspend fun twice(x: Int): Int = leaf(x) + leaf(x)

fun constTemplate(): Int = "a${1}b".length

fun longOnlyPart(a: Long): Int = "$a".length

fun runReturnsParam(a: IntArray): IntArray = a.run { this }
