package review

// Probes of review M6-T4a, step 0 (docs/reviews/M6-T4a.md): what the pinned kotlinc writes for a closed hierarchy, its tests and
// casts, read against KS1 to KS6 of plan/M6-tasks.md ("Task 4: the design"). tools/Seal4a.java compiles this file with the fixture
// flags, prints the shapes (expected/probes.txt) and runs the functions on the JVM. Not a judged fixture (no marker); the design's
// verdict for each function is the reviewer's reading, expected/reading.md.

sealed class S
class A(val x: Int) : S()
class B : S()
sealed class M : S()            // an intermediate node, "itself the root of a closed hierarchy" (KS1 (b))
class C(val y: Int) : M()
class D : M()

sealed class One                // one leaf: the exhaustive `when` is a chain with KS4's default arm
class Only(val v: Int) : One()

sealed interface I
class IA(val x: Int) : I
class IB : I

sealed class Obj                // an object case (KS5: its own test stays refused, KD2)
object O : Obj()
class OA(val x: Int) : Obj()

sealed class Comp { companion object { val k: IntArray = IntArray(1) } }   // a node with a companion: a static field and a <clinit>
class CompA : Comp()

sealed class V { open fun f(): Int = 1 }      // KS6: an overridden method, two selections
class VA : V()
class VB : V() { override fun f(): Int = 2 }
sealed class W { fun g(): Int = 7 }           // KS6: one selection, inherited by both leaves
class WA : W()
class WB : W()

// The chain forms that KS5 takes (note, section 2).
fun withElse(s: S): Int = when (s) { is A -> s.x; else -> 0 }
fun ifIs(s: S): Int = if (s is A) s.x else -1
fun neg(s: S): Int { if (s !is A) return -1; return s.x }
fun mid(s: S): Int = if (s is M) 1 else 0
fun midThenLeaf(s: S): Int = if (s is M) (if (s is C) s.y else 2) else 0
fun nul(s: S?): Int = if (s is A) s.x else -2
fun nulAs(s: S?): Int { val a = s as A?; return a?.x ?: -3 }
fun only(o: One): Int = when (o) { is Only -> o.v }
fun two(s: S): Int = when (s) { is A -> 1; is B -> 2; is M -> 3 }
fun iface(i: I): Int = if (i is IA) i.x else 0
fun obj(o: Obj): Int = when (o) { O -> 0; is OA -> o.x }
fun anyIs(x: Any): Boolean = x is A
fun asIs(s: S): Boolean = s is A
fun twoLocals(s: S): Int { val c = s; return if (c is A) (s as A).x else 0 }
fun disp(v: V): Int = v.f()
fun dispOne(w: W): Int = w.g()
fun mk(): S = A(1)
fun mkC(): M = C(2)
fun up(a: A): S = a

// Casts that a test does not dominate (KS3's must-analysis must refuse each; the JVM throws ClassCastException on the inputs
// that tools/Seal4a.java runs).
fun castElse(s: S): Int = when (s) { is A -> 1; else -> (s as A).x }
fun sibling(s: S): Int = if (s is A) (s as B).hashCode() else 0
fun orBypass(s: S, t: S): Int = if (s is A || t is A) (s as A).x else 0
fun loopStore(s0: S, n: Int): Int { var s = s0; var acc = 0; if (s is A) { var i = 0; while (i < n) { acc += (s as A).x; s = B(); i++ } }; return acc }
fun storeBefore(p: S, q: S): Int { var s = p; val c = s; s = q; return if (c is A) (s as A).x else 0 }
fun handler(s: S): Int { try { if (s !is A) throw IllegalStateException(); return s.x } catch (e: IllegalStateException) { return (s as A).x } }
fun viaBool(s: S): Int { val b = s is A; return if (b) (s as A).x else 0 }
fun plain(s: S): Int = (s as A).x

// ---- Round 2 (the redesign, decision "M6-T4a-r1"): the constructor forms of docs/notes/m6-t4a-r1.md section 1 that the set did
// not build (KS2.5's delegations), and the forms the note does not measure.
sealed class P1(x: Int)                       // a constructor parameter that is not a property: the marker constructor loads it
class P1a(v: Int) : P1(v)
class P1b : P1(3)
sealed class P2 { init { println("x") } }     // an init block with a call: no delegation
class P2a : P2()
sealed class P5(val y: Int)                   // a property: a field on the node (KS2.1, open)
class P5a : P5(1)
sealed class P6(x: Int = 4)                   // a default argument: a branch and a store in the synthetic constructor
class P6a : P6()
class P6b : P6(7)
sealed class P7 { constructor(); constructor(s: Int) : this() }   // a secondary constructor through the primary
class P7a : P7(2)
sealed class PS(s: String)                    // a reference parameter that is not a property: does the marker constructor check it?
class PSa : PS("a")
sealed class PD(d: Double)                    // a double parameter: KS2.5's pushes have no dload
class PDa : PD(1.0)
sealed class KN { class NA(val x: Int) : KN(); class NB : KN() }   // nested leaves: the marker constructor, or a nestmate's private call?

// ---- Round 2: methods that KS7 takes before promise v4 (a node is a type of locals only; every value from a leaf), and the
// must-analysis of KS3.3 on them. The JVM outcomes are in expected/probes.txt; the design's verdicts in expected/reading.md.
fun joinTest(c: Boolean, x: Int): Int { val s: S = if (c) A(x) else B(); return if (s is A) s.x else -1 }
fun upTest(a: A): Int { val s: S = a; return if (s is A) s.x else -1 }
fun chain3(c: Boolean, x: Int): Int { val s: S = if (c) A(x) else B(); val t = s; val u = t; return if (u is A) (s as A).x else -1 }
fun reCopy(c: Boolean, x: Int): Int { val s: S = if (c) A(x) else B(); var t: S = B(); if (s is A) { t = B(); t = s; return (t as A).x }; return -1 }
fun loopNoKill(c: Boolean, x: Int, n: Int): Int { val s: S = if (c) A(x) else B(); var acc = 0; if (s is A) { var i = 0; while (i < n) { acc += (s as A).x; i++ } }; return acc }
fun testInLoop(c: Boolean, x: Int, n: Int): Int { var t: S = if (c) A(x) else B(); var acc = 0; var i = 0; while (i < n) { if (t is A) acc += (t as A).x; t = B(); i++ }; return acc }
fun reuse(c: Boolean, x: Int): Int { val s: S = if (c) A(x) else B(); val u: S = if (c) B() else A(x); if (s is A) { val a = s; if (a.x > 0) return 1 }; val b = u; return (b as A).x }
fun midJoin(c: Boolean, y: Int): Int { val m: M = if (c) C(y) else D(); return if (m is C) m.y else -1 }
fun kn(c: Boolean, x: Int): Int { val k: KN = if (c) KN.NA(x) else KN.NB(); return if (k is KN.NA) k.x else -1 }
fun retNode(c: Boolean): S = if (c) A(1) else B()     // a result of a node's type: refused before v4
class H(val s: S)                                       // a field of a node's type: H is open before v4
fun fieldIs(h: H): Int = if (h.s is A) h.s.x else 0     // kotlinc's smart cast on a val property reads the field twice
fun onlyLocal(v: Int): Int { val o: One = Only(v); return when (o) { is Only -> o.v } }   // KS4's arm on a local, before v4
fun callInherited(): Int = WA().g()                     // a node's method on a leaf receiver: W.g's `this` is a node (KS7)

// ---- Round 3 (the second redesign, decision "M6-T4a-r2"): F4's class on kotlinc's forms (which calls of a delegation kotlinc
// writes, and whether it ever writes a nest), F5's class on three levels of nodes, and KS3.3's edges on the shapes kotlinc writes
// for `&&` and for a test as a loop's condition.
sealed class SPriv private constructor() { class X(val x: Int) : SPriv(); class Y : SPriv() }   // a private primary constructor: how do the nested variants call it?
sealed class SProt protected constructor(x: Int) { class X : SProt(1) }                          // an explicit protected constructor with a parameter
sealed class S3 { sealed class M3 : S3() { sealed class M4 : M3() { class L4(val x: Int) : M4() }; class L3 : M3() }; class L2 : S3() }
sealed class SD                                                                                  // a data class as a variant
data class SDA(val x: Int) : SD()
class SDB : SD()
fun deep(c: Boolean, x: Int): Int { val s: S3 = if (c) S3.M3.M4.L4(x) else S3.L2(); return if (s is S3.M3) (if (s is S3.M3.M4.L4) s.x else 1) else 0 }
fun spriv(c: Boolean, x: Int): Int { val s: SPriv = if (c) SPriv.X(x) else SPriv.Y(); return if (s is SPriv.X) s.x else -1 }
fun sd(c: Boolean, x: Int): Int { val s: SD = if (c) SDA(x) else SDB(); return if (s is SDA) s.x else -1 }
fun andTest(c: Boolean, x: Int): Int { val s: S = if (c) A(x) else B(); return if (s is A && s.x > 0) s.x else -1 }
fun whileIs(c: Boolean, x: Int): Int { var s: S = if (c) A(x) else B(); var acc = 0; while (s is A && acc < 3) { acc += s.x }; return acc }
