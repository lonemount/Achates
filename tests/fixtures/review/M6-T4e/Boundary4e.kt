// achates-fixture
// source: promoted:review-M6-T4e
// feature: Boundary4e
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: tag(Lreview4e/S;)I
// method: mid(Lreview4e/S;)I
// method: empty(Lreview4e/S;)I
// method: same(Lreview4e/S;)Lreview4e/S;
// method: up(Lreview4e/A;)Lreview4e/S;
// method: unbox(Lreview4e/H;)I
// method: bump(Lreview4e/Q;)I
// method: H#getS()Lreview4e/S;
// method: W#g()I
// method: retNode(Z)Lreview4e/S;
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: fieldIs(Lreview4e/H;)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:checkcast
// evidence: none
package review4e

// Reviewer fixture (M6-T4e, the reviewer step before round 1; group B's review set, docs/reviews/M6-T4e.md): review/M6-T4a's boundary
// probe (kt/Seal4.kt: `retNode`, `H.s`, `fieldIs`, a node's own method) brought to M6-T4e's text, a node of a closed class tree at a
// parameter (`this` included), a result and a field (docs/ownership.md 3.1, "The boundary (promise v4)"), each verdict the text's:
// - `tag`, `mid`, `empty`: tests and narrowings of a node parameter, the intermediate node M among them; the input builder makes the
//   parameter as each variant in turn (docs/fixture-format.md 9.1), B and D both with no field, so only the variant's class tells them
//   apart (docs/value-format.md 15; promise v4's node row of same-behavior.md section 2);
// - `same`, `up`: a node result, the parameter itself and a variant injected (S's variants are all value classes: no footprint);
// - `unbox`, `H#getS`: a field of a node's type ("A node-typed field is judged in the same least fixed point ... it is supported when that
//   node is supported"), read into a local and tested, and returned by its getter;
// - `bump`: an owned node parameter narrowed and written: the write-back keeps the variant (3.1, "Flow and narrowing"), and the post-state
//   carries the class;
// - `W#g`: a method declared on a node, judged with its node-typed `this` ("An ordinary instance method declared on a node is judged with
//   its node-typed this by the same rules");
// - `retNode`: two fresh variants joined into the result: AMBIGUOUS_PATH, the row "two fresh roots at a join" of docs/ownership.md 10
//   (a join of two fresh objects of one final value class is refused the same way), not a node rule;
// - `fieldIs`: N14's form, kotlinc's smart cast on a `val` property reads the getter twice, so the cast is no narrowing a test proves
//   ("Repeated property reads (N14)", 3.1): the lifter's UNSUPPORTED_INSN:checkcast (docs/ir-spec.md 7.3).
// Every constructor parameter has a default, so each variant has the no-argument constructor that the default builder calls (9.1).
// No `else if` chain of two `is` tests on one subject: kotlinc 2.4 compiles one to a typeSwitch (INVOKEDYNAMIC, KS5); successive `if`
// statements and a test nested in a `then` arm stay `instanceof`.

sealed class S
class A(val x: Int = 0) : S()
class B : S()
sealed class M : S()
class C(val y: Int = 0) : M()
class D : M()

class H(val s: S = B())

sealed class Q
class Cnt(var n: Int = 0) : Q()
class Fix(val k: Int = 0) : Q()

sealed class W { fun g(): Int = if (this is WB) this.b else 7 }
class WA : W()
class WB(val b: Int = 0) : W()

fun tag(s: S): Int { if (s is A) return s.x; if (s is C) return s.y; return if (s is B) -1 else -2 }
fun mid(s: S): Int = if (s is M) (if (s is D) 2 else 1) else 0
fun empty(s: S): Int { var r = 0; if (s is B) r = 1; if (s is D) r = 2; return r }
fun same(s: S): S = s
fun up(a: A): S = a
fun unbox(h: H): Int { val t = h.s; if (t is A) return t.x; return if (t is D) -4 else -3 }
fun bump(q: Q): Int { if (q is Cnt) { q.n = q.n + 1; return q.n }; return 0 }
fun retNode(c: Boolean): S = if (c) A(1) else B()
fun fieldIs(h: H): Int = if (h.s is A) h.s.x else 0
