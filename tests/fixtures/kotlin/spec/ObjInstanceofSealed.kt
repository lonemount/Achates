// achates-fixture
// source: jvm-spec
// feature: ObjInstanceofSealed
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: isCircle
// method: isBlank
// method: radius
// method: kind
// method: negated
// method: both
// method: asCircle
// method: area
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: tricky:sealed-class
// method: forced
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: afterJoin
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: isDog
// verdict: REJECT
// reason: UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: tricky:sealed-class, rule:type-classes
// method: isLeaf1
// verdict: REJECT
// reason: UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: tricky:sealed-class, rule:type-classes

package spec

// The Kotlin twin of the Java file; the variants `Circle` and `Rect` have `gen` hooks, `Blank` is built by its private constructor (the
// hook of a node cannot return the singleton `INSTANCE` twice: it must be a fresh object, format 9.1). A Kotlin `sealed class` is an abstract class with a `PermittedSubclasses` attribute (jvm-target 21), its
// subclasses are `final` by default, and an `object` is a final class with a private constructor: a closed class tree (docs/ir-spec.md
// 2.6.1), so `Shape` is a node and `Circle`, `Rect` and `Blank` are variants; `Shape`'s constructor is the private one and the public
// synthetic one with a `DefaultConstructorMarker`, which the variants' constructors call: kotlinc's form of 6.1's linked delegation. `s is P`
// is `instanceof P` (the `test` of 3.2.4, also for the `object` `Blank`: "an `object` ... tested with `is` is an ordinary final variant"),
// and the `checkcast` that kotlinc writes for the smart cast, or that `as` writes after a test of the same local, is proved by 6.1's
// must-analysis. So `isCircle`, `isBlank`, `radius`, `kind` (three `if`s), `negated` (`!is`), `both` and `asCircle` are ACCEPT. The
// unproved casts `forced` and `afterJoin` are `UNSUPPORTED_INSN:checkcast` (7.3). Two things differ from Java:
//  - `area` is an `if`/`else if` chain on two `is` tests, which kotlinc 2.4.20 compiles to `invokedynamic typeSwitch`: `INVOKEDYNAMIC` (7.3: "including
//    `SwitchBootstraps.typeSwitch`"). Its `when` and no-subject forms are in KtSealedWhen and KtSealedWhenElse.
//  - `isDog` over a `sealed interface` and `isLeaf1` over an abstract class that is not sealed are `UNSUPPORTED_INSN:instanceof` (step 1) as in Java.

sealed class Shape

class Circle(@JvmField val r: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Circle = Circle(seed)
    }
}

class Rect(@JvmField val w: Int, @JvmField val h: Int) : Shape() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Rect = Rect(seed, seed + 1)
    }
}

object Blank : Shape()

sealed interface Animal

class Dog : Animal

class Cat : Animal

abstract class Base

class Leaf1 : Base()

class Leaf2 : Base()

fun isCircle(s: Shape): Boolean = s is Circle

fun isBlank(s: Shape): Boolean = s is Blank

fun radius(s: Shape): Int {
    if (s is Circle) return s.r
    return -1
}

fun area(s: Shape): Int {
    if (s is Circle) return s.r * s.r * 3
    else if (s is Rect) return s.w * s.h
    else return 0
}

fun kind(s: Shape): Int {
    if (s is Circle) return 1
    if (s is Rect) return 2
    if (s is Blank) return 3
    return 0
}

fun negated(s: Shape): Int {
    if (s !is Rect) return 0
    return s.w + s.h
}

fun both(s: Shape, t: Shape): Int {
    var n = 0
    if (s is Circle) n += 1
    if (t is Circle) n += 2
    return n
}

fun asCircle(s: Shape): Int {
    if (s is Circle) return (s as Circle).r
    return -2
}

fun forced(s: Shape): Int = (s as Circle).r

fun afterJoin(s: Shape, b: Boolean): Int {
    if (b && s is Circle) return 1
    return (s as Circle).r
}

fun isDog(a: Animal): Boolean = a is Dog

fun isLeaf1(b: Base): Boolean = b is Leaf1
