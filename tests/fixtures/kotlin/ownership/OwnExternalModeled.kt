// achates-fixture
// source: ownership-rule
// feature: OwnExternalModeled
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models

package ownership

// Twin of the Java file: `Math.abs(I)I`, `Integer.bitCount(I)I` and `System.arraycopy` between two `IntArray` parameters are rows
// that E2 links (docs/ir-spec.md 7.2); `arraycopy` reads `src` and writes `dst[*]` (docs/ownership.md 5.2). kotlinc's
// `checkNotNullParameter` calls on the array parameters are L29's `check.nonnull`.
fun absOf(x: Int): Int = java.lang.Math.abs(x)

fun bits(x: Int): Int = java.lang.Integer.bitCount(x)

fun absBits(x: Int): Int = java.lang.Integer.bitCount(java.lang.Math.abs(x))

fun copy(src: IntArray, dst: IntArray, n: Int) {
    System.arraycopy(src, 0, dst, 0, n)
}

fun copyThenRead(src: IntArray, dst: IntArray, n: Int): Int {
    System.arraycopy(src, 0, dst, 0, n)
    return dst[0]
}
