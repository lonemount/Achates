// achates-fixture
// source: jvm-spec
// feature: TvKtWhen
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-kt-when, tricky:sealed-class, rule:type-classes
// method: shapeAreaDefault
// method: isCircle
// method: mkSquare
// method: Circle#<init>(I)V
// method: shapeKind
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: corner:tv-kt-when
// method: shapeArea
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: corner:tv-kt-when

package spec

// Kotlin (M12-F1): a closed hierarchy and a `when` over every variant, and one with `else`. `Shape` is sealed with three final variants, one
// tree of docs/ir-spec.md 2.6.1; the model tells the variants apart as the JVM does (`test` of 3.2.4). `shapeAreaDefault` names one variant and
// takes the others by `else`: an `instanceof` and a branch. `shapeKind` and `shapeArea` have an arm for each variant and no `else`: kotlinc
// compiles that `when` to an `invokedynamic` (`SwitchBootstraps.typeSwitch`, checked with javap on the build), which is INVOKEDYNAMIC
// (docs/ir-spec.md section 7), so they are the near-miss parts and the one-feature-outside variant of the accepted function.
sealed class Shape

class Circle(@JvmField val r: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Circle = Circle(seed + 1)
    }
}

class Rect(@JvmField val w: Int, @JvmField val h: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Rect = Rect(seed + 2, seed * 3)
    }
}

class Tri(@JvmField val b: Int, @JvmField val h: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Tri = Tri(seed * 2, seed + 4)
    }
}

fun shapeKind(s: Shape): Int = when (s) {
    is Circle -> 1
    is Rect -> 2
    is Tri -> 3
}

fun shapeArea(s: Shape): Int = when (s) {
    is Circle -> 3 * s.r * s.r
    is Rect -> s.w * s.h
    is Tri -> s.b * s.h / 2
}

fun shapeAreaDefault(s: Shape): Int = when (s) {
    is Rect -> s.w * s.h
    else -> -1
}

fun isCircle(s: Shape): Boolean = s is Circle
fun mkSquare(n: Int): Shape = Rect(n, n)
