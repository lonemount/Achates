// achates-fixture
// source: jvm-spec
// feature: NamesOverloadNarrow
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: overloads of one name that differ in `Byte`, `Short`, `Char`, `Int`, `Long` and `Boolean`, with the
// return type different too (`pack`), and two that differ in the position of the `Byte`. Each gets the suffix of its descriptors
// (`docs/naming.md`, "Overloads").
fun f(a: Byte): Int = a + 1

fun f(a: Short): Int = a + 2

fun f(a: Char): Int = a.code + 3

fun f(a: Int): Int = a + 4

fun f(a: Long): Int = a.toInt() + 5

fun f(a: Boolean): Int = if (a) 6 else 7

fun pack(a: Byte): Byte = (a + 1).toByte()

fun pack(a: Short): Short = (a + 1).toShort()

fun pack(a: Char): Char = a + 1

fun g(a: Byte, b: Int): Int = a * b

fun g(a: Int, b: Byte): Int = a - b

fun callAll(x: Int): Int = f(x.toByte()) + f(x.toShort()) + f(x.toChar()) + f(x) + f(x.toLong()) + f(x > 0)

fun callPack(a: Byte, b: Short, c: Char): Int = pack(a) + pack(b) + pack(c).code

fun callG(x: Int): Int = g(x.toByte(), x) + g(x, x.toByte())
