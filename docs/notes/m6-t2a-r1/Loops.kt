package probe
fun untilL(n: ULong): ULong { var s = 0uL; for (i in 0uL until n) s += i; return s }
fun downL(n: ULong): ULong { var s = 0uL; for (i in n downTo 1uL) s += i; return s }
fun rangeUntilI(n: UInt): UInt { var s = 0u; for (i in 0u..<n) s += i; return s }
fun closedI(n: UInt): UInt { var s = 0u; for (i in 1u..n) s += i; return s }
fun stepI(n: UInt): UInt { var s = 0u; for (i in 0u..n step 2) s += i; return s }
fun revI(n: UInt): UInt { var s = 0u; for (i in (0u..n).reversed()) s += i; return s }
fun inS(x: UShort): Boolean = x in 3.toUShort()..9.toUShort()
fun notInI(x: UInt, a: UInt, b: UInt): Boolean = x !in a..b
fun inLvar(x: ULong, a: ULong, b: ULong): Boolean = x in a..b
fun whileI(n: UInt): UInt { var i = 0u; var s = 0u; while (i < n) { s += i; i++ }; return s }
fun repeatU(n: Int): UInt { var s = 0u; repeat(n) { s++ }; return s }
fun ubyteLoop(n: UByte): UInt { var s = 0u; for (i in 0u until n.toUInt()) s += i; return s }
fun whenRange(x: UInt): Int = when (x) { in 0u..9u -> 1; in 10u..99u -> 2; else -> 3 }
fun ushr(a: UShort, b: UShort): Boolean = a > b
fun neg(a: UInt): UInt = 0u - a
fun cmpLong(a: ULong, b: ULong): Boolean = a >= b
