-- Reviewer check file for M2-T3a (round 2): the strays (`FixpointCheck.Scan.strays`: a member of a
-- block whose packed definition is not among the scanned constants, checked through its block), and
-- what the count `F` does with hand-written members. Not an `achates fixtures` fixture (no marker);
-- run.sh runs it with `lake env lean` after compiling Shapes, Strays, BadBlock2 and BadStrays to
-- oleans; every `#guard_msgs` must hold (exit 0). The texts are Lean v4.34.1's.
import ReviewM2T3a.Strays
import ReviewM2T3a.BadStrays
import AchatesProof.FixpointCheck

open Lean Elab Command in
elab "#shape " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  match ← AchatesProof.FixpointCheck.shapeOf c with
  | .root => logInfo m!"{c}: root"
  | .member d => logInfo m!"{c}: member of {d}"
  | .other => logInfo m!"{c}: other"

-- What a human writes as `b.mutual.1` elaborates to `PProd.fst b.mutual`, an application, not the
-- `Expr.proj` that `partial_fixpoint` writes for `p.A.t1`; `aliasHead?` sees an argument that is not
-- a bound variable and `shapeOf` says `other`. So a hand-written projection alias is neither a
-- member (not counted) nor a stray (not checked), whatever the block's bottom.
/-- info: q.B.g1: other -/
#guard_msgs in #shape q.B.g1
/-- info: q.B.g2: other -/
#guard_msgs in #shape q.B.g2
/-- info: q.B.g3: other -/
#guard_msgs in #shape q.B.g3
/-- info: q.A.s1: other -/
#guard_msgs in #shape q.A.s1
/-- info: q.A.s2: other -/
#guard_msgs in #shape q.A.s2
/-- info: q.A.s3: other -/
#guard_msgs in #shape q.A.s3
/-- info: def q.B.g1 : JInt → JInt → JResult JInt :=
p.A.t1.mutual.fst -/
#guard_msgs in #print q.B.g1

-- The application form (`fun .. => b.mutual ..`) is a member, in any order of the variables and with
-- a variable repeated.
/-- info: q.B.g4: member of p.A.notPrefix.mutual -/
#guard_msgs in #shape q.B.g4
/-- info: q.B.g5: member of p.A.notPrefix.mutual -/
#guard_msgs in #shape q.B.g5
/-- info: q.B.g6: member of p.A.notPrefix.mutual -/
#guard_msgs in #shape q.B.g6
-- The elaborator's own members of the trapped pair are members (the `Expr.proj` form).
/-- info: q.A.bEven: member of q.A.bEven.mutual -/
#guard_msgs in #shape q.A.bEven
/-- info: q.A.bOdd: member of q.A.bEven.mutual -/
#guard_msgs in #shape q.A.bOdd

-- Good strays alone: accepted; the three members are checked through their block and counted, for a
-- module with no `partial_fixpoint` line. So `F` is above `grep -c '^partial_fixpoint'` on a correct
-- module, and `F` above the count is not by itself "a defect of the scan"
-- (`docs/notes/fixpoint-check.md`): it is a hand-written member.
/-- info: jresult fixpoints checked: 3 in ReviewM2T3a.Strays; partial_fixpoint functions: 3 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in ReviewM2T3a.Strays

-- Shapes and Strays together: the three are members of scanned blocks now, not checked again
-- (16 checked, as for Shapes alone); 22 functions for 20 lines.
/-- info: jresult fixpoints checked: 16 in ReviewM2T3a.Shapes, ReviewM2T3a.Strays; partial_fixpoint functions: 22 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in ReviewM2T3a.Shapes ReviewM2T3a.Strays

-- A module named twice is scanned twice and every count doubles: the build step's list of names
-- must have no repeat, or a comparison of `F` with the text fails a correct package.
/-- info: jresult fixpoints checked: 6 in ReviewM2T3a.Strays, ReviewM2T3a.Strays; partial_fixpoint functions: 6 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in ReviewM2T3a.Strays ReviewM2T3a.Strays

-- Hand-written projection aliases of the trapped pair, alone: nothing is counted and nothing is
-- checked, and the scan passes. The loop they are is in BadBlock2; as for `p.A.m` in Funs.lean, the
-- recipe (name every module of the package) is what finds it. The stray rule reaches only the
-- application form.
/-- info: jresult fixpoints checked: 0 in ReviewM2T3a.BadStrays; partial_fixpoint functions: 0 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in ReviewM2T3a.BadStrays

-- With the block's module named: rejected, once, under the block's name.
/-- error: q.A.bEven.mutual: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _) -/
#guard_msgs in
#assert_all_jresult_fixpoints_in ReviewM2T3a.BadBlock2 ReviewM2T3a.BadStrays

-- Named one by one, `problem` does follow the `.mutual` reference of a projection alias: the bad ones
-- are rejected with the block's message, and the alias of a good block is rejected as not what
-- `partial_fixpoint` makes (fail-closed on a hand-written alias; the application form `g4` passes).
-- A stray rule keyed on "uses a `.mutual` constant" instead of on the shape would reach these too.
/-- error: q.A.s1: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _) -/
#guard_msgs in #assert_jresult_fixpoint q.A.s1
/-- error: q.A.s3: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _) -/
#guard_msgs in #assert_jresult_fixpoint q.A.s3
/-- error: q.B.g1: Lean.Order.fix occurs in the value, but the definition is not what partial_fixpoint makes (its value is neither Lean.Order.fix at the root nor a projection of one), so its bottom is not known -/
#guard_msgs in #assert_jresult_fixpoint q.B.g1
#guard_msgs in #assert_jresult_fixpoint q.B.g4
