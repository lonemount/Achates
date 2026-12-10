// achates-fixture
// source: promoted:review-M6-T4e
// feature: Round4e
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: setX(Lreview4er/H;)I
// method: deep(Lreview4er/G;)I
// method: arr(Lreview4er/H;I)I
// method: putB(Lreview4er/H;)I
// method: putMid(Lreview4er/H;)I
// method: setS(Lreview4er/S;)I
// method: viaNode(Lreview4er/A;)I
// method: viaField(Lreview4er/H;)I
// method: narrowCall(Lreview4er/H;)I
// method: twice(Lreview4er/H;)I
// method: takeT(Lreview4er/S;)I
// method: passM(Lreview4er/M;)I
// method: both(Lreview4er/P;)I
// method: nulField(Lreview4er/HN;)I
// method: setNul(Lreview4er/HN;I)I
// method: W#bump()I
// method: W#take(Lreview4er/W;)I
// method: viaThis(Lreview4er/HW;)I
// method: viaThisVar(Lreview4er/WC;)I
// method: callTake(Lreview4er/HW2;)I
// method: upV(Lreview4er/HVM;)Lreview4er/V;
// method: putVM(Lreview4er/HVM;I)I
// method: idV(Lreview4er/V;)Lreview4er/V;
// method: callIdV(Lreview4er/VA;)I
// method: nested(Lreview4er/N;)I
// method: nestedPut(Lreview4er/HNn;)I
// method: retXM(Lreview4er/HX;)Lreview4er/XM;
// method: retXA(Lreview4er/HX;)Lreview4er/XA;
// method: bumpIn(Lreview4er/HX;)V
// method: callBumpIn(Lreview4er/HX;)I
// method: callBumpLater(Lreview4er/HX;)I
// method: moveIn(Lreview4er/HX;I)I
// method: mkX(I)Lreview4er/X;
// method: o17(I)I
// method: o17Move(Lreview4er/HX;I)I
// method: mixT(Lreview4er/HQ;)I
// method: chain(Lreview4er/K;)I
// method: g3(Lreview4er/KMM;)I
// method: projChain(Lreview4er/K;)I
// method: boxed(Lreview4er/BoxH;)I
// method: asq(Lreview4er/HQ;)I
// method: bang(Lreview4er/K;)I
// method: dag(Lreview4er/Y;)I
// method: dagHolder(Lreview4er/HZ;)I
// method: stale(Lreview4er/H;)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: staleNew(Lreview4er/H;)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: callRepl(Lreview4er/HX;)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: replLocal(Lreview4er/HX;)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: openNode(Lreview4er/D;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4er/D;
// evidence: none
// method: openHolder(Lreview4er/HD;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4er/HD;
// evidence: none
// method: openVariantOk(Lreview4er/DA;)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: len(Lreview4er/L;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4er/L;
// evidence: none
// method: crossP(Lreview4er/PP;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4er/PP;
// evidence: none
// method: ownTree(Lreview4er/R;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview4er/R;
// evidence: none
package review4er

// Reviewer fixture (M6-T4e, round 1; docs/reviews/M6-T4e.md, "Round 1"): the attacks of round 1 on the boundary of a node, each verdict
// M6-T4e's text's. Every field is @JvmField, so a read is a getfield of one object and not a getter's result (a call's result is a root
// of its own, and N14 refuses a repeated getter).
// - Paths through boundary nodes (docs/naming.md, "Paths through boundary nodes"; docs/ownership.md 3.1 and 4, "Typed junctions"):
//   `setX` (A.x: Int and B.x: Long, equally named, each narrowed from one node field and written), `deep` (G.h.s (C).t (TC).n: two
//   node levels, two trees), `arr` (an index step after a node), `mixT` (QA.t a node, QB.t an int[]: one name, two types), `chain`,
//   `g3`, `projChain` (three node levels, projections to an intermediate node and back), `boxed` (a generic field erased to a node),
//   `dag`, `dagHolder` (a variant of Y holds a Z, a variant of Z holds a variant of Y: the field-type DAG across trees).
// - Fresh variants moved into node fields: `putB`, `putMid` (through an intermediate node's local), `moveIn` (written after the move),
//   `o17`, `o17Move` (review/M6-T4b's O17: a call's result root typed by a node, narrowed, written, moved into a field, written again).
// - Write-backs through node parameters and fields: `setS`, `viaNode` (a variant argument projected back), `viaField`, `narrowCall`,
//   `twice` (two locals narrowed from one field), `takeT`, `passM` (an intermediate node's parameter), `both` (two fields of one holder,
//   two written arguments), `W#bump`, `viaThis`, `viaThisVar` (a node's method writing its narrowed `this`), `W#take`, `callTake`.
// - Nullable node boundaries: `nulField`, `setNul` (a null and a fresh variant stored into a nullable node field), `asq` (`as?`),
//   `bang` (`!!`).
// - Value nodes and mixed trees: `upV`, `putVM`, `idV`, `callIdV` (an intermediate value node's field, a value node returned);
//   `retXM`, `retXA` (a value node or value variant returned from inside an owned node's field), `bumpIn`, `callBumpIn`, `callBumpLater`
//   (a binding to a node field across a callee that writes inside it).
// - Kotlin's nested variants and an `object` variant: `nested`, `nestedPut` (the class is `review4er.N$NA`).
// - Refused by the text: `stale`, `staleNew`, `callRepl`, `replLocal` (a binding to a node field after a store or a callee replaced
//   it: AMBIGUOUS_PATH, ownership 4); `openNode`, `openHolder` (a variant with a double field opens every node of its tree and a class
//   holding one; `openVariantOk` keeps the other variant's type), `len` (a recursive tree), `crossP` (a cycle between two trees),
//   `ownTree` (a variant holding an intermediate node of its own tree: the node needs every variant of its tree, the variant needs
//   the node, so the least fixed point leaves both open, ownership 3.1).
// Each class that the default builder makes has a constructor with no parameters (docs/fixture-format.md 9.1). No `else if` chain of
// two `is` tests on one subject (kotlinc 2.4 compiles one to a typeSwitch).

sealed class S
class A(@JvmField var x: Int, @JvmField val w: IntArray) : S() { constructor() : this(0, IntArray(2)) }
class B(@JvmField var x: Long) : S() { constructor() : this(0L) }
sealed class M : S()
class C(@JvmField var t: T) : M() { constructor() : this(TE()) }
class E : M()
sealed class T
class TC(@JvmField var n: Int) : T() { constructor() : this(0) }
class TE : T()
class H(@JvmField var s: S) { constructor() : this(E()) }
class G(@JvmField val h: H) { constructor() : this(H()) }
class HN(@JvmField var s: S?) { constructor() : this(null) }
class P(@JvmField var a: S, @JvmField var b: S) { constructor() : this(E(), E()) }

sealed class W { fun bump(): Int { if (this is WC) { this.n = this.n + 1; return this.n }; return -1 }
                 fun take(o: W): Int { if (this is WC) { if (o is WC) { this.n = this.n + o.n; o.n = 0; return this.n } }; return -1 } }
class WC(@JvmField var n: Int) : W() { constructor() : this(0) }
class WD : W()
class HW(@JvmField val w: W) { constructor() : this(WD()) }
class HW2(@JvmField var p: W, @JvmField var q: W) { constructor() : this(WD(), WD()) }

sealed class V
class VA(@JvmField val a: Int) : V() { constructor() : this(0) }
sealed class VM : V()
class VC(@JvmField val c: Int) : VM() { constructor() : this(0) }
class VD : VM()
class HVM(@JvmField var m: VM) { constructor() : this(VD()) }

sealed class N {
    class NA(@JvmField var k: Int) : N() { constructor() : this(0) }
    object NO : N()
}
class HNn(@JvmField var n: N) { constructor() : this(N.NA(0)) }

sealed class X
class XA(@JvmField val x: Int) : X() { constructor() : this(0) }
class XB(@JvmField var y: Int) : X() { constructor() : this(0) }
sealed class XM : X()
class XC(@JvmField val c: Int) : XM() { constructor() : this(0) }
class XD : XM()
class HX(@JvmField var s: X) { constructor() : this(XD()) }

sealed class Q2
class QA(@JvmField var t: T2) : Q2() { constructor() : this(TD2()) }
class QB(@JvmField var t: IntArray) : Q2() { constructor() : this(IntArray(1)) }
sealed class T2
class TC2(@JvmField var n: Int) : T2() { constructor() : this(0) }
class TD2 : T2()
class HQ(@JvmField var s: Q2) { constructor() : this(QA()) }

sealed class K
class KA(@JvmField var a: Int) : K() { constructor() : this(0) }
sealed class KM : K()
class KB(@JvmField var b: Int) : KM() { constructor() : this(0) }
sealed class KMM : KM()
class KX(@JvmField var x: Int) : KMM() { constructor() : this(0) }
class KY : KMM()
@Suppress("UNCHECKED_CAST") class Box<Z : K>(@JvmField var t: Z) { constructor() : this(KA() as Z) }
class BoxH(@JvmField var b: Box<K>) { constructor() : this(Box<K>(KA())) }

sealed class Y
class YA(@JvmField var t: Z) : Y() { constructor() : this(ZE()) }
class YB(@JvmField var k: Int) : Y() { constructor() : this(0) }
sealed class Z
class ZV(@JvmField var b: YB) : Z() { constructor() : this(YB()) }
class ZE : Z()
class HZ(@JvmField var t: Z) { constructor() : this(ZE()) }

sealed class D
class DA(@JvmField val k: Int) : D() { constructor() : this(0) }
class DB(@JvmField val d: Double) : D() { constructor() : this(0.0) }
class HD(@JvmField val d: D) { constructor() : this(DA()) }
sealed class L
class Cons(@JvmField val h: Int, @JvmField val t: L) : L() { constructor() : this(0, Nil()) }
class Nil : L()
sealed class PP
class PQ(@JvmField val q: QQ) : PP() { constructor() : this(QE()) }
class PE : PP()
sealed class QQ
class QP(@JvmField val p: PP) : QQ() { constructor() : this(PE()) }
class QE : QQ()
sealed class R
class RA(@JvmField val m: RM) : R() { constructor() : this(RC()) }
sealed class RM : R()
class RC : RM()

fun setX(h: H): Int { val s = h.s; if (s is A) { s.x = s.x + 1; return s.x }; if (s is B) { s.x = s.x + 2L; return 2 }; return 0 }
fun deep(g: G): Int { val s = g.h.s; if (s is C) { val t = s.t; if (t is TC) { t.n = t.n + 5; return t.n } }; return -1 }
fun arr(h: H, i: Int): Int { val s = h.s; if (s is A) { s.w[i and 1] = 7; return s.w[0] }; return -1 }
fun putB(h: H): Int { h.s = B(3L); return 2 }
fun putMid(h: H): Int { val m: M = E(); h.s = m; return 4 }
fun setS(s: S): Int { if (s is A) { s.x = s.x + 9; return 1 }; return 0 }
fun viaNode(a: A): Int = setS(a)
fun viaField(h: H): Int = setS(h.s)
fun narrowCall(h: H): Int { val s = h.s; if (s is A) return setS(s) + s.x; return -1 }
fun twice(h: H): Int { val s = h.s; if (s is A) { val t = h.s; if (t is A) { s.x = 1; t.x = t.x + 2; return s.x } }; return 0 }
fun takeT(s: S): Int { if (s is C) { s.t = TE(); return 1 }; return 0 }
fun passM(m: M): Int = takeT(m)
fun both(p: P): Int = setS(p.a) + setS(p.b)
fun nulField(h: HN): Int { val s = h.s ?: return -1; if (s is A) return s.x; return 0 }
fun setNul(h: HN, k: Int): Int { if (k > 0) h.s = null else h.s = E(); return k }
fun viaThis(h: HW): Int = h.w.bump()
fun viaThisVar(c: WC): Int = c.bump()
fun callTake(h: HW2): Int = h.p.take(h.q)
fun upV(h: HVM): V = h.m
fun putVM(h: HVM, k: Int): Int { if (k > 0) h.m = VC(k) else h.m = VD(); return k }
fun idV(v: V): V = v
fun callIdV(a: VA): Int { val v: V = idV(a); if (v is VA) return v.a; return 0 }
fun nested(n: N): Int { if (n is N.NA) { n.k = n.k + 1; return n.k }; if (n is N.NO) return -1; return 0 }
fun nestedPut(h: HNn): Int { val n = h.n; if (n is N.NA) { n.k = 3; return 1 }; return 0 }
fun retXM(h: HX): XM? { val s = h.s; if (s is XM) return s; return null }
fun retXA(h: HX): XA? { val s = h.s; if (s is XA) return s; return null }
fun bumpIn(h: HX) { val s = h.s; if (s is XB) s.y = s.y + 1 }
fun callBumpIn(h: HX): Int { val s = h.s; bumpIn(h); if (s is XB) return s.y; return 0 }
fun callBumpLater(h: HX): Int { val s = h.s; if (s is XB) { bumpIn(h); s.y = s.y + 10; return s.y }; return 0 }
fun moveIn(h: HX, k: Int): Int { val b = XB(k); h.s = b; b.y = b.y + 1; return b.y }
fun mkX(k: Int): X = XB(k)
fun o17(k: Int): Int { val s = mkX(k); if (s is XB) { s.y = s.y + 1; return s.y }; return 0 }
fun o17Move(h: HX, k: Int): Int { val s = mkX(k); if (s is XB) { s.y = 5; h.s = s; s.y = s.y + 1; return s.y }; return 0 }
fun mixT(h: HQ): Int { val s = h.s; if (s is QA) { val t = s.t; if (t is TC2) { t.n = t.n + 1; return t.n } }; if (s is QB) { s.t[0] = s.t[0] + 1; return s.t[0] }; return 0 }
fun chain(s: K): Int { if (s is KM) { if (s is KMM) { if (s is KX) { s.x = s.x + 1; return s.x }; return 2 }; return 1 }; return 0 }
fun g3(mm: KMM): Int { if (mm is KX) { mm.x = 40; return 1 }; return 0 }
fun projChain(s: K): Int { if (s is KMM) return g3(s); return -1 }
fun boxed(h: BoxH): Int { val t = h.b.t; if (t is KA) { t.a = 2; return 1 }; return 0 }
fun asq(h: HQ): Int { val a = h.s as? QA ?: return -1; val t = a.t; if (t is TC2) return t.n; return 0 }
fun bang(s: K?): Int { val t = s!!; if (t is KA) return t.a; return 0 }
fun dag(s: Y): Int { if (s is YA) { val t = s.t; if (t is ZV) { t.b.k = t.b.k + 1; return t.b.k } }; return 0 }
fun dagHolder(h: HZ): Int { val t = h.t; if (t is ZV) { t.b.k = 9; return 1 }; return 0 }
fun stale(h: H): Int { val s = h.s; h.s = E(); if (s is A) { s.x = 5; return 1 }; return 0 }
fun staleNew(h: H): Int { val s = h.s; h.s = A(0, IntArray(1)); if (s is A) { s.x = 5; return 1 }; return 0 }
fun repl(h: HX) { h.s = XB(1) }
fun callRepl(h: HX): Int { val s = h.s; repl(h); if (s is XA) return s.x; return 0 }
fun replLocal(h: HX): Int { val s = h.s; if (s is XB) { h.s = XD(); s.y = 7; return s.y }; return 0 }
fun openNode(d: D): Int = if (d is DA) d.k else 0
fun openHolder(h: HD): Int = 1
fun openVariantOk(a: DA): Int = a.k
fun len(l: L): Int = if (l is Cons) 1 else 0
fun crossP(p: PP): Int = if (p is PE) 1 else 0
fun ownTree(r: R): Int = if (r is RC) 1 else 0
