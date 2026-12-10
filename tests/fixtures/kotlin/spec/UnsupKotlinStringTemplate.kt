// achates-fixture
// source: jvm-spec
// feature: UnsupKotlinStringTemplate
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none
// method: templateSimple
// method: templateExpr
// method: templateLong
// method: templateChar
// method: templateOnlyPart
// reason: UNKNOWN_EXTERNAL

package spec

// A Kotlin string template (`"a=$a"`) is the same bytecode as a `+` on strings: with `-jvm-target 21` kotlinc writes an
// `invokedynamic` of `StringConcatFactory.makeConcatWithConstants` (`INVOKEDYNAMIC`). Each method then reads the length of the
// result with `String.length()`, an `invokevirtual` on a platform class, translated from M4 (L34) whose callee has no model
// (`UNKNOWN_EXTERNAL`, 7.1); the same two codes as `UnsupStringConcat`. What the file adds is the Kotlin forms of the template: a
// `${expression}` part, a `Long` part, a `Char` part (`.toChar()` of an `Int`, which kotlinc passes as a `char`), and a template
// with a single part. That last one is the exception: kotlinc writes `String.valueOf(I)` for `"$a"` alone, with no `invokedynamic`, so
// `templateOnlyPart` has the callee of `valueOf` and of `length`, both platform methods with no model (`UNKNOWN_EXTERNAL`) and no
// `INVOKEDYNAMIC`; its part says so.
fun templateSimple(a: Int): Int = "a=$a".length

fun templateExpr(a: Int, b: Int): Int = "sum=${a + b};".length

fun templateLong(a: Long): Int = "L$a".length

fun templateChar(c: Int): Int = "c=${c.toChar()}".length

fun templateOnlyPart(a: Int): Int = "$a".length
