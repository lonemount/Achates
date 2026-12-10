// achates-fixture
// source: jvm-spec
// feature: StaticTableScalar
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, pitfall:signed-bytes

package spec

private val Z = true
private val B: Byte = -100
private val S: Short = -30000
private val C: Char = 65000.toChar()
private val I = 123456789
private val J = -(1L shl 40) - 3

fun z(): Boolean = Z

fun b(): Byte = B

fun s(): Short = S

fun c(): Char = C

fun i(): Int = I

fun j(): Long = J

fun mixed(): Long = B + S + C.code + I + J + (if (Z) 1 else 0)

fun widened(): Int = B * 1000 + S
