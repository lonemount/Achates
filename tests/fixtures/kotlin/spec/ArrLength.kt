// achates-fixture
// source: jvm-spec
// feature: ArrLength
// compilers: kotlinc
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: lenI
// method: lenJ
// method: lenB
// method: lenS
// method: lenC
// method: lenZ
// method: lenInner
// method: lastIndex
// method: isEmpty
// method: lenAfterWrite
// method: lenSum
// method: lenRows

//
//
//
package spec

// Twin of the Java file: `.size` is arraylength, on an array of each element type and on a row of an Array<IntArray>. The size of the outer `Array<IntArray>` too: kotlinc
// writes `checkcast [Ljava/lang/Object;` before the arraylength (a generic Array<T> may be an Object[]). From M4 ir-spec L36 lifts a `checkcast` that cannot throw: the
// operand is a parameter of type `[[I`, an array of arrays, which is an array of `Object`, so the cast writes no statement and `lenRows` is an ACCEPT like the rest.
fun lenI(a: IntArray): Int = a.size
fun lenJ(a: LongArray): Int = a.size
fun lenB(a: ByteArray): Int = a.size
fun lenS(a: ShortArray): Int = a.size
fun lenC(a: CharArray): Int = a.size
fun lenZ(a: BooleanArray): Int = a.size
fun lenRows(m: Array<IntArray>): Int = m.size
fun lenInner(m: Array<IntArray>, i: Int): Int = m[i].size
fun lastIndex(a: IntArray): Int = a.size - 1
fun isEmpty(a: IntArray): Boolean = a.size == 0
fun lenAfterWrite(a: IntArray): Int {
    a[0] = a.size
    return a.size
}
fun lenSum(a: IntArray, b: LongArray, c: ByteArray): Int = a.size + b.size + c.size
