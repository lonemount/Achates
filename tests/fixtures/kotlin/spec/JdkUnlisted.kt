// achates-fixture
// source: jvm-spec
// feature: JdkUnlisted
// compilers: kotlinc
// milestone: M5
// method: sum
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#sum(II)I
// evidence: none
// method: hashInt
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#hashCode(I)I
// evidence: none
// method: hashBool
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Boolean#hashCode(Z)I
// evidence: none
// method: hashLong
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Long#hashCode(J)I
// evidence: none
// method: strictAbs
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.StrictMath#abs(I)I
// evidence: none
// method: absExact
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#absExact(I)I
// evidence: none
// method: signum
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#signum(I)I
// evidence: none
// method: compare
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#compare(II)I
// evidence: none
// method: reverse
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#reverse(I)I
// evidence: none
// method: highestBit
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#highestOneBit(I)I
// evidence: none
// method: integerMax
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#max(II)I
// evidence: none
// method: floorMod
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I
// evidence: none
// method: mulHigh
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.Math#multiplyHigh(JJ)J
// evidence: none
// method: copyRange
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#copyOfRange([III)[I
// evidence: none
// method: equalArrays
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.util.Arrays#equals([I[I)Z
// evidence: none

package spec

// Twin of the Java file: pure JDK methods that are not rows of the table (docs/ir-spec.md 7.2). Each function is refused with
// `UNKNOWN_EXTERNAL` and the callee's id. Kotlin's `Int.sign`, `Int.countOneBits` and the like are not used: the JDK static is named.
fun sum(a: Int, b: Int): Int = Integer.sum(a, b)

fun hashInt(x: Int): Int = Integer.hashCode(x)

fun hashBool(b: Boolean): Int = java.lang.Boolean.hashCode(b)

fun hashLong(x: Long): Int = java.lang.Long.hashCode(x)

fun strictAbs(x: Int): Int = StrictMath.abs(x)

fun absExact(x: Int): Int = Math.absExact(x)

fun signum(x: Int): Int = Integer.signum(x)

fun compare(a: Int, b: Int): Int = Integer.compare(a, b)

fun reverse(x: Int): Int = Integer.reverse(x)

fun highestBit(x: Int): Int = Integer.highestOneBit(x)

fun integerMax(a: Int, b: Int): Int = Integer.max(a, b)

fun floorMod(a: Int, b: Int): Int = Math.floorMod(a, b)

fun mulHigh(a: Long, b: Long): Long = Math.multiplyHigh(a, b)

fun copyRange(a: IntArray, from: Int, to: Int): IntArray = java.util.Arrays.copyOfRange(a, from, to)

fun equalArrays(a: IntArray, b: IntArray): Boolean = java.util.Arrays.equals(a, b)
