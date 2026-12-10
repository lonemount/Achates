// achates-fixture
// source: ownership-rule
// feature: OwnStaticNonFinalRead
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// covers: rule:statics
// method: read()I
// method: readPlus(I)I
// method: readLong()J
// method: tableAt(I)I

package ownership

// Twin of the Java file. A private top-level `var` compiles to a private static field that is not final and has no accessor, so
// the file's functions read it with `getstatic` and nothing writes it after `<clinit>`: L38.2's `MUTABLE_STATIC` with `static-read`
// evidence (SR1 (a): the field lacks `ACC_FINAL`; SR2: no `putstatic` in the judged method).
private var base: Int = 7
private var wide: Long = 1099511627776L
private var table: IntArray = intArrayOf(3, 1, 4)

fun read(): Int = base

fun readPlus(x: Int): Int = base + x

fun readLong(): Long = wide

fun tableAt(i: Int): Int = table[i]
