// achates-fixture
// source: jvm-spec
// feature: ArrNegSize
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:negative-array-size
// method: lenI
// bound: n in -5..20
// method: lenJ
// bound: n in -5..20
// method: lenB
// bound: n in -5..20
// method: lenS
// bound: n in -5..20
// method: lenC
// bound: n in -5..20
// method: lenZ
// bound: n in -5..20
// method: sizeSum
// bound: a in -10..10, b in -10..10
// method: negConst
// method: minSize

package spec

// Twin of the Java file, for the one-dimensional arrays: the constructors IntArray(n), LongArray(n) and the rest are newarray,
// and a negative count throws NegativeArraySizeException. Kotlin has no multianewarray from source (`Array(n) { ... }` is a
// loop), so the multi-dimensional methods stay in the Java file.
fun lenI(n: Int): Int = IntArray(n).size
fun lenJ(n: Int): Int = LongArray(n).size
fun lenB(n: Int): Int = ByteArray(n).size
fun lenS(n: Int): Int = ShortArray(n).size
fun lenC(n: Int): Int = CharArray(n).size
fun lenZ(n: Int): Int = BooleanArray(n).size
fun sizeSum(a: Int, b: Int): Int = IntArray(a + b).size
fun negConst(): Int {
    val a = IntArray(-1)
    return a.size
}
fun minSize(): Int = IntArray(Int.MIN_VALUE).size
