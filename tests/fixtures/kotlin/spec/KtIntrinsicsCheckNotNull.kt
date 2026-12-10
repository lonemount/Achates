// achates-fixture
// source: jvm-spec
// feature: KtIntrinsicsCheckNotNull
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params
// method: bangIndex
// method: bangSize
// method: bangStore
// method: bangTwice
// method: bangLong
// method: bangByte
// method: bangRow
// method: bangLocal
// method: copyOfCall
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models

package spec

// `x!!` is `dup; Intrinsics.checkNotNull(Object)V`: the IR's `check.nonnull` of the array (L29 of docs/ir-spec.md), which
// throws NullPointerException for a null and does nothing else. For a parameter the checker takes it as a no-op
// (docs/ownership.md section 6, `nonnull-params`: a parameter "passed to Kotlin's `Intrinsics.checkNotNull*`"), so the parameter
// of an `IntArray?` type is judged as any array parameter: the manifest says `nonnull(a)`, the generator gives no null, and the
// Option form of a nullable parameter is M6's (`KtNullableOption`). A second `!!` of the same parameter is a second
// `check.nonnull`, or none at all when kotlinc sees the smart cast; both are the same model.
//
// `checkNotNullExpressionValue` is the test that kotlinc adds after a call that returns a platform type. In M3 the only such
// call that array code reaches is a JDK method, `IntArray.copyOf()` (`java.util.Arrays.copyOf([II)[I`). Since M5 that call is a
// row of the admitted table (docs/ir-spec.md 7.2, E1/E2: a `public static` method of `java.base`, linked by `invokestatic` of a
// `Methodref`), so it has a model without a method record: it reads `original` and its elements, writes nothing and returns a
// fresh array (docs/ownership.md 5.2). The method is accepted; the check's text `ldc` is L29's text entry, not an `UNSUPPORTED_INSN:ldc`.
fun bangIndex(a: IntArray?, i: Int): Int = a!![i]

fun bangSize(a: IntArray?): Int = a!!.size

fun bangStore(a: IntArray?, i: Int, v: Int) {
    a!![i] = v
}

fun bangTwice(a: IntArray?, i: Int): Int {
    val x = a!![i]
    return x + a!![0]
}

fun bangLong(a: LongArray?, i: Int): Long = a!![i]

fun bangByte(a: ByteArray?, i: Int): Int = a!![i].toInt()

fun bangRow(m: Array<IntArray>?, i: Int, j: Int): Int = m!![i][j]

fun bangLocal(a: IntArray?, i: Int): Int {
    val b = a!!
    b[i] = b[i] + 1
    return b[i]
}

fun copyOfCall(a: IntArray): Int {
    val c = a.copyOf()
    return c.size
}
