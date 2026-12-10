// achates-fixture
// source: ownership-rule
// feature: OwnKtTopLevelVar
// compilers: kotlinc
// milestone: M6
// covers: rule:statics
// method: capped
// verdict: ACCEPT
// evidence: diff+monitor
// method: bump
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: OwnKtTopLevelVarDriver#run
// method: peek
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read

package ownership

// A top-level property is a static field of the file's facade class. `private val limit = 100` is a `static final int` that the
// initializer grammar of docs/ir-spec.md L38.3 reads (an extracted constant), so `capped` is ACCEPT. One keyword apart,
// `private var total` is a static field that is not final: `bump` writes it (`putstatic` outside `<clinit>`, `MUTABLE_STATIC`
// with `static-write` evidence), and `peek` only reads it, which is `MUTABLE_STATIC` by L38.2's first clause (F lacks
// `ACC_FINAL`), with the byte-only `static-read` evidence of docs/fixture-format.md 6.2.
private val limit = 100

private var total = 0

fun capped(n: Int): Int = if (n > limit) limit else n

fun bump(n: Int): Int {
    total += n
    return total
}

fun peek(): Int = total

object OwnKtTopLevelVarDriver {
    @JvmStatic
    fun run() {
        bump(3)
        bump(4)
    }
}
