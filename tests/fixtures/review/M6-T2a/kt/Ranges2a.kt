// Reviewer probe of M6-T2a, step 0, round 2 (docs/reviews/M6-T2a.md): the range and loop constructs of KU1's closed list, written
// in place, stored in a local, taken as a parameter, reversed and with `contains`; the mixed-width comparisons, divisions and
// conversions the set does not hold; and `inR`, `loopU` and `touch` for the runs of tools/P2k2a.java (the multi-release jar, the
// members of F1's class). Compiled with the pinned kotlinc and the fixture flags. Not a fixture: no marker.
package review

fun inR(x: UInt): Boolean = x in 1u..10u
fun loopU(n: UInt): UInt { var s = 0u; for (i in 0u until n) s += i; return s }
fun touch(a: IntArray): Int = 1

// ranges written in place (the architect's Loops.kt forms, and the narrow and long widths)
fun shortDown(n: UShort): UInt { var s = 0u; for (i in n downTo 1.toUShort()) s += i; return s }
fun longUntilOpen(n: ULong): ULong { var s = 0uL; for (i in 0uL..<n) s += i; return s }
fun byteFor(a: UByte, b: UByte): UInt { var s = 0u; for (i in a..b) s += i; return s }
fun whenByte(x: UByte): Int = when (x) { in 1.toUByte()..9.toUByte() -> 1; else -> 2 }
fun untilWhen(x: UInt, n: UInt): Int = when (x) { in 0u until n -> 1; else -> 2 }
fun notInUntil(x: UInt, n: UInt): Boolean = x !in 0u until n
fun whileLe(n: ULong): ULong { var i = 0uL; var s = 0uL; while (i <= n) { s += i; i++ }; return s }
fun idxLoop(n: Int): UInt { var s = 0u; for (i in 0 until n) s += i.toUInt(); return s }

// reversed literal ranges: `..` and `downTo` are lowered in place; `until` and `..<` are not
fun revClosed(n: UInt): UInt { var s = 0u; for (i in (0u..n).reversed()) s += i; return s }
fun revDown(n: UInt): UInt { var s = 0u; for (i in (n downTo 1u).reversed()) s += i; return s }
fun revClosedL(n: ULong): ULong { var s = 0uL; for (i in (0uL..n).reversed()) s += i; return s }
fun revUntil(n: UInt): UInt { var s = 0u; for (i in (0u until n).reversed()) s += i; return s }
fun revOpen(n: UInt): UInt { var s = 0u; for (i in (0u..<n).reversed()) s += i; return s }
fun revUntilL(n: ULong): ULong { var s = 0uL; for (i in (0uL until n).reversed()) s += i; return s }
fun inReversed(x: UInt, n: UInt): Boolean = x in (0u..n).reversed()

// a range stored in a local, taken as a parameter, or tested by `contains`
fun storedClosed(n: UInt): UInt { val r = 1u..n; var s = 0u; for (i in r) s += i; return s }
fun storedClosedIn(x: UInt, n: UInt): Boolean { val r = 0u..n; return x in r }
fun storedUntil(n: UInt): UInt { val r = 0u until n; var s = 0u; for (i in r) s += i; return s }
fun storedOpenFor(n: UInt): UInt { val r = 0u..<n; var s = 0u; for (i in r) s += i; return s }
fun storedDown(n: UInt): UInt { val r = n downTo 1u; var s = 0u; for (i in r) s += i; return s }
fun storedIn(x: UInt, n: UInt): Boolean { val r = 0u until n; return x in r }
fun paramIn(x: UInt, r: UIntRange): Boolean = x in r
fun paramFor(r: UIntRange): UInt { var s = 0u; for (i in r) s += i; return s }
fun containsCall(x: UInt, n: UInt): Boolean = (0u until n).contains(x)
fun stepLoop(n: UInt): UInt { var s = 0u; for (i in 0u until n step 2) s += i; return s }

// mixed widths the set does not hold
fun cmpIB(a: UInt, b: UByte): Int = a.compareTo(b)
fun cmpBL(a: UByte, b: ULong): Int = a.compareTo(b)
fun cmpLB(a: ULong, b: UByte): Int = a.compareTo(b)
fun divSB(a: UShort, b: UByte): UInt = a / b
fun modLB(a: ULong, b: UByte): UByte = a.mod(b)
fun modIS(a: UInt, b: UShort): UShort = a.mod(b)
fun fdivLI(a: ULong, b: UInt): ULong = a.floorDiv(b)
fun b2us(a: UByte): UShort = a.toUShort()
fun s2ub(a: UShort): UByte = a.toUByte()
fun sizeBits(): Int = UInt.SIZE_BITS + ULong.SIZE_BYTES
fun minMax(): ULong = ULong.MIN_VALUE + ULong.MAX_VALUE
