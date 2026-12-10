// Review M6-T6: hand probes of tools/Must6.java's reading of KS3.3, KS7 and KS8 (kotlinc). No fixture marker: judged by
// run.sh against expected/must-probes.txt, each line derived by hand from plan/M6-tasks.md KS3.3 and ir-spec L36 (see README.md).
@file:JvmName("KtP")

package probe

sealed class S
class A(val v: Int) : S()
class B(val w: Int) : S()
class C : S()

fun mk(k: Int): S = if (k > 0) A(k) else if (k < 0) B(k) else C()

// The test on the local, the cast on its fall-through: proved.
fun proved(k: Int): Int { val s = mk(k); return if (s is A) s.v else 0 }

// The else arm's cast to the other variant: nothing proves B (sealedIf's shape on a local).
fun unproved(k: Int): Int { val s = mk(k); return if (s is A) s.v else (s as B).w }

// A copy: t and s are one class, so the test on t proves A for s.
fun viaCopy(k: Int): Int { val s = mk(k); val t = s; return if (t is A) (s as A).v else 0 }

// The test stored, then branched on: proves nothing (viaBool).
fun viaBool(k: Int): Int { val s = mk(k); val b = s is A; return if (b) (s as A).v else 0 }

// The fact survives the loop's back edge (loopNoKill: the greatest fixpoint).
fun loopNoKill(k: Int): Int { val s = mk(k); var n = 0; if (s is A) { var i = 0; while (i < 3) { n += s.v; i++ } }; return n }

// A store takes the local out of its class: the cast after it is unproved.
fun killed(k: Int): Int { var s = mk(k); if (s is A) { s = mk(-k); return (s as A).v }; return 0 }

// The generator's subjectless when, on a local: every cast proved.
fun whenLocal(k: Int): Int { val x = mk(k); return when { x is A && x.v >= 0 -> x.v; x is A -> -x.v; x is B -> x.w; x is C -> 0; else -> -1 } }

// A node parameter (KS7).
fun param(s: S): Int = if (s is A) s.v else 0

// An exhaustive when with a subject: kotlinc's typeSwitch (KS5, refused), and no edge of a switch proves a fact (N28).
fun typeSwitch(k: Int): Int { val s = mk(k); return when (s) { is A -> s.v; is B -> s.w; is C -> 0 } }

// M6-T4c's step (L36): kotlinc folds a test it can prove, so a local of one allocation has no instanceof, and the cast it leaves is
// to the local's own class A (`new A; checkcast S; astore; aload; checkcast A`): no narrowing (KS3.2's first case).
fun folded(k: Int): Int { val a: S = A(k); if (a is A) return a.v; return 0 }

// The same local tested for the other variant: kotlinc keeps that test, and the cast after it, B on A, is across the tree (KS3.2).
fun foldedOther(k: Int): Int { val a: S = A(k); if (a is B) return a.w; return 0 }
