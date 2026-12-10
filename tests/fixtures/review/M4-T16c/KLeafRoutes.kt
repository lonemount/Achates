// achates-fixture
// source: promoted:review-M4-T16c
// feature: KLeafRoutes
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:dispatch
// method: useKCtr
// method: tickK
// method: frameK
// method: KCtr#<init>(I)V
// method: KCtr#next()I
// method: KFrame#<init>(I)V
// method: KFrame#k2()I
// method: useKOpen
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview/KOpen;
// evidence: none
// method: useKSub
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview/KSub;
// evidence: none
package review

// Reviewer fixture (M4-T16c, round 1): the Kotlin form. `open class KCtr` is a leaf class (kind `class`, super Object,
// nothing extends it here); `fun next()` is final unless `open`, so `tickK`'s call is `exact`, and the word is listed all
// the same, since the method names KCtr. `KOpen` is extended by `KSub`: both open. `KFrame` is final and names KCtr
// through a field. kotlinc's Intrinsics.checkNotNullParameter is no callee (docs/ir-spec.md L29). The secondary
// constructors with no parameters are the harness's default builders (docs/fixture-format.md 9.1), not judged.
open class KCtr(@JvmField var n: Int) {
    constructor() : this(0)
    fun next(): Int { n = n + 1; return n }
}

open class KOpen(@JvmField var v: Int)

class KSub(v: Int) : KOpen(v)

class KFrame(n: Int) {
    constructor() : this(0)
    @JvmField var c: KCtr = KCtr(n)
    @JvmField var k: Int = n
    fun k2(): Int = k
}

fun useKCtr(c: KCtr): Int = c.n

fun tickK(c: KCtr): Int = c.next()

fun frameK(f: KFrame): Int = f.k

fun useKOpen(o: KOpen): Int = o.v

fun useKSub(s: KSub): Int = s.v
