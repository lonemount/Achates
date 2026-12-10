// Reviewer probe for M6-T2a, step 0, round 3 (plan/M6-tasks.md, "Task 2: the design", KU1 as redesigned at decision "M6-T2a-r2"):
// in-place forms that the grammar of positions does not name by their spelling (rangeTo/until by name, a typed loop variable,
// a while on an `in` test, parentheses, a when with several arms, a negated test, a test stored in a Boolean, break and labeled
// continue, a MAX_VALUE bound, a `!!` or `?:` bound, mixed widths), compound assignment and ++/--, and forms outside the grammar
// (a test of a downTo, step, a lambda, an inlined forEach over an Int range). Compiled by tools/Forms3a.java with the pinned
// kotlinc and the fixture flags; not a fixture (no marker).
package review

fun compound(a: UInt, b: UInt): UInt { var x = a; x += b; x -= 1u; x *= 2u; x /= 3u; x %= 5u; x++; x--; return x }
fun compoundL(a: ULong, b: ULong): ULong { var x = a; x += b; x /= 3uL; x %= 5uL; x++; return x }
fun compoundB(a: UByte, b: UByte): UByte { var x = a; x++; x--; return x }
fun rangeToName(x: UInt, n: UInt): Boolean = x in 0u.rangeTo(n)
fun untilName(x: UInt, n: UInt): Boolean = x in 0u.until(n)
fun forRangeToName(n: UInt): UInt { var s = 0u; for (i in 0u.rangeTo(n)) s += i; return s }
fun forTyped(n: UInt): UInt { var s = 0u; for (i: UInt in 0u..n) s += i; return s }
fun whileIn(n: UInt): UInt { var i = 0u; var s = 0u; while (i in 0u until n) { s += i; i++ }; return s }
fun inBytesL(x: ULong, a: UByte, b: UByte): Boolean = x in a..b
fun inShortsB(x: UByte, a: UShort, b: UShort): Boolean = x in a..b
fun inOpenParen(x: UInt, n: UInt): Boolean = x in (0u..<n)
fun forParen(n: UInt): UInt { var s = 0u; for (i in (0u until n)) s += i; return s }
fun inlinedForEach(n: UInt): UInt { var s = 0u; (0 until 3).forEach { s += if (it.toUInt() in 0u..n) 1u else 0u }; return s }
fun elvisBound(n: UInt?): UInt { var s = 0u; for (i in 0u until (n ?: 0u)) s += i; return s }
fun whenMulti(x: UInt, n: UInt): Int = when (x) { in 0u until n -> 1; in n..n + 1u -> 2; !in 0u..100u -> 3; else -> 4 }
fun negIn(x: UInt, n: UInt): Boolean = !(x in 0u..n)
fun inAsValue(x: UInt, n: UInt): Boolean { val b = x in 0u..n; return b }
fun forBreak(n: UInt): UInt { var s = 0u; for (i in 0u..n) { if (i == 5u) break; s += i }; return s }
fun forLabeled(n: UInt): UInt { var s = 0u; outer@ for (i in 0u..n) { for (j in 0u..i) { if (j == 2u) continue@outer; s += j } }; return s }
fun forMax(): UInt { var s = 0u; for (i in UInt.MAX_VALUE - 2u..UInt.MAX_VALUE) s += 1u; return s }
fun forBang(n: UInt?): UInt { var s = 0u; for (i in 0u..n!!) s += i; return s }
fun downToStep(n: UInt): UInt { var s = 0u; for (i in n downTo 0u step 1) s += i; return s }
fun inDownTo(x: UInt, n: UInt): Boolean = x in n downTo 0u
fun forCapturedVar(n: UInt): UInt { var s = 0u; for (i in 0u..n) { val f = { i + 1u }; s += f() }; return s }
fun forLongIdx(a: IntArray, n: ULong): Int { var s = 0; for (i in 0uL until n) s += a[i.toInt()]; return s }
