// achates-fixture
// source: jvm-spec
// feature: KtUnsignedTypes
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: idU-*(I)I
// method: idL-*(J)J
// method: idB-*(B)B
// method: idS-*(S)S
// method: mixed-*(IIJB)J
// method: signed(IJ)J
// method: readU(Lspec/UBox;)I
// method: writeU-*(Lspec/UBox;I)V
// method: swapFields(Lspec/UBox;)V
// method: bumpL(Lspec/UBox;)J
// method: narrowFields(Lspec/UBox;)I
// method: setNarrow-*(Lspec/UBox;BS)V
// method: boxed-*(Lkotlin/UInt;)Lkotlin/UInt;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lkotlin/UInt;
// evidence: none
// method: arr-*([II)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: UBox#getU-*()I
// method: UBox#setU-*(I)V
// method: UBox#getL-*()J
// method: UBox#setL-*(J)V
// method: UBox#getB-*()B
// method: UBox#setB-*(B)V
// method: UBox#getS-*()S
// method: UBox#setS-*(S)V

package spec

// `UInt`, `ULong`, `UByte` and `UShort` as parameters, results and properties. The JVM sees `I`, `J`, `B` and `S` (a name that takes a
// value class is mangled: `idU-*`, `writeU-*`), and kotlin.Metadata marks each such position, which the lifter reads as the `unsigned`
// flag (docs/ir-spec.md 6a, KN1 to KN3: the classifier is `kotlin/UInt` and the descriptor `I`, and so on; placement by the descriptor). A
// property of an unsigned type is a private field with mangled accessors (`@JvmField` is not allowed on a value class), so the fields of
// `UBox` carry the flag in the class record and the accessors carry it in their signatures. The flag changes no operation (4: "an `unsigned`
// flag ... changes the reading and printing of the same bits, and the input builder's edge values only"); the harness builds `UBox` with
// the unsigned edge values (2^31, 2^32-1, 2^63, 2^64-1, 255, 65535) and the model must give the same bits back. So every method that keeps
// to those types is ACCEPT: the identities, `mixed` (widening conversions, the K constructors), `signed` (the signed control, no flag),
// the readers, writers and accessors of `UBox`, `bumpL`, `swapFields`, `narrowFields` and `setNarrow`.
// Two are not: `boxed` takes and returns `UInt?`, a reference to `kotlin.UInt` (a platform class, `UNSUPPORTED_TYPE:Lkotlin/UInt;`; the
// flag is never set on a box, KN2 placement), and `arr` reads a `UIntArray`, whose accessor `UIntArray.get-pVg5ArA([II)I` is no row of
// the table (KU1: "The unsigned arrays ... are also outside"): `UNKNOWN_EXTERNAL`.

class UBox {
    var u: UInt = 0u
    var l: ULong = 0uL
    var b: UByte = 0u
    var s: UShort = 0u
    @JvmField var n: Int = 0
}

fun idU(a: UInt): UInt = a

fun idL(a: ULong): ULong = a

fun idB(a: UByte): UByte = a

fun idS(a: UShort): UShort = a

fun mixed(a: UInt, n: Int, l: ULong, b: UByte): ULong = l + a.toULong() + b.toULong() + n.toULong()

fun signed(a: Int, l: Long): Long = a.toLong() + l

fun readU(x: UBox): UInt = x.u

fun writeU(x: UBox, v: UInt) {
    x.u = v
}

fun swapFields(x: UBox) {
    val t = x.u
    x.u = x.n.toUInt()
    x.n = t.toInt()
}

fun bumpL(x: UBox): ULong {
    x.l += 1uL
    return x.l
}

fun narrowFields(x: UBox): UInt = x.b.toUInt() + x.s.toUInt()

fun setNarrow(x: UBox, b: UByte, s: UShort) {
    x.b = b
    x.s = s
}

fun boxed(a: UInt?): UInt? = a

fun arr(a: UIntArray, i: Int): UInt = a[i]
