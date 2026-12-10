// achates-fixture
// source: tricky-source
// feature: KtDefaultArgs
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:default-args, rule:callee-models
// method: scale
// method: offset
// method: fillWith
// method: wide
// method: useScale
// method: useScaleBoth
// method: useOffsetOne
// method: useOffsetSecond
// method: useOffsetAll
// method: useFill
// method: useFillV
// method: useWide
// method: makeBox
// method: makeBoxN
// method: makeBoxM
// method: makeBoxBoth
// method: Box#<init>()V
// method: scale$default(IIILjava/lang/Object;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: tricky:default-args
// method: offset$default(IIIILjava/lang/Object;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: tricky:default-args
// method: fillWith$default([IIILjava/lang/Object;)V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: tricky:default-args
// method: wide$default(JJIILjava/lang/Object;)J
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: tricky:default-args
// method: Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;
// evidence: none
// covers: tricky:default-args

package tricky

// A default argument is a synthetic static `f$default(<params>, mask, Object)` (a constructor: `<init>(<params>, mask,
// DefaultConstructorMarker)`), and a caller that omits an argument calls it with `aconst_null` as the last value: `useScale(x)` is
// `scale$default(x, 0, 2, null)`; a caller that gives every argument calls `f` itself (`useScaleBoth`, `useOffsetAll`, `useFillV`,
// `makeBoxBoth`). The last parameter of such a method is a marker (docs/ir-spec.md L40): `ACC_SYNTHETIC`, last parameter `Object`
// (or `DefaultConstructorMarker`), and no instruction names its slot (the mask is tested with `iand`, the marker never loaded). It is
// lifted as an ordinary method with that parameter left out of the signature's type rows, and a call whose instruction before the
// invocation is `aconst_null` (not a branch target) omits it (2.3, L40). So every caller is ACCEPT under the ordinary rules of its
// callee's model, which the checker judges with the marker absent (docs/ownership.md 5.1): the callee is in S*, and the callers'
// words are their own.
//
// The marker methods' own entries are REJECT: the approved promise has no abstraction of the marker, so "every lifted marker method has
// `status: REJECTED`, even when it has a callable model in S*", with `UNSUPPORTED_TYPE:<marker descriptor>` as its only reason here and
// no `at` or `line` (docs/ownership.md 8, "Marker entries"; 6, 7). It is a refusal of the entry and no unsupported feature of the
// body, and the evidence is `none`, as for every `UNSUPPORTED_TYPE`. The constructor `Box()` is `this(0, 0, 3, null)`: a `this(...)`
// call of the marker constructor (L33, L40), ACCEPT as the constructor chain is (the callee assigns every field).

fun scale(x: Int, k: Int = 3): Int = x * k

fun offset(x: Int, a: Int = 1, b: Int = 2): Int = x + a * 10 + b

fun fillWith(a: IntArray, v: Int = 7) {
    var i = 0
    while (i < a.size) {
        a[i] = v
        i++
    }
}

fun wide(x: Long, y: Long = 5L, z: Int = 3): Long = x * y + z

fun useScale(x: Int): Int = scale(x)

fun useScaleBoth(x: Int, k: Int): Int = scale(x, k)

fun useOffsetOne(x: Int): Int = offset(x, 5)

fun useOffsetSecond(x: Int): Int = offset(x, b = 9)

fun useOffsetAll(x: Int): Int = offset(x, 4, 9)

fun useFill(a: IntArray): Int {
    fillWith(a)
    return a.size
}

fun useFillV(a: IntArray, v: Int): Int {
    fillWith(a, v)
    return a.size
}

fun useWide(x: Long): Long = wide(x) + wide(x, 2L) + wide(x, z = 1)

class Box(@JvmField var n: Int = 5, @JvmField var m: Int = 6)

fun makeBox(): Box = Box()

fun makeBoxN(n: Int): Box = Box(n)

fun makeBoxM(m: Int): Box = Box(m = m)

fun makeBoxBoth(n: Int, m: Int): Box = Box(n, m)
