// achates-fixture
// source: ownership-rule
// feature: OwnClinitTable
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: fib(I)I
// method: last()I
// method: wide(I)J

package ownership

// Twin of the Java file, in the part that kotlinc can write: tables filled by literals, with no loop and no call. kotlinc 2.4.20 puts a `nop`
// after the body of every inline lambda (`apply`, `also`, `run`), and L38.3's closed list has no `nop`, so a table filled by stores
// of earlier cells has no Kotlin form; the Java file has it. `W`'s last element is a constant expression.
private val T = intArrayOf(1, 1, 2, 3, 5, 8, 13, 21)

private val W = longArrayOf(1L shl 33, -7L, (1L shl 33) - 7L)

fun fib(i: Int): Int = T[i]

fun last(): Int = T[T.size - 1]

fun wide(x: Int): Long = W[2] + x
