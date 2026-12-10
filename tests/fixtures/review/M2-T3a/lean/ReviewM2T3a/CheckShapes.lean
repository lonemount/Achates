-- Reviewer check file for M2-T3a: the scan of the imported module `ReviewM2T3a.Shapes` must accept
-- every definition there and report the pinned counts; the shapes are pinned by name. Not an
-- `achates fixtures` fixture (no marker); run.sh runs it with `lake env lean` after compiling Shapes.
import ReviewM2T3a.Shapes
import AchatesProof.FixpointCheck

-- 20 `partial_fixpoint` lines in Shapes.lean (`grep -c '^ *partial_fixpoint'`), 19 functions: the
-- line on `u1` gives none. So `F` is not always the number of lines; a build step that requires
-- equality rejects this correct module.
/-- info: jresult fixpoints checked: 16 in ReviewM2T3a.Shapes; partial_fixpoint functions: 19 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in ReviewM2T3a.Shapes

open Lean Elab Command in
elab "#shape " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  match ← AchatesProof.FixpointCheck.shapeOf c with
  | .root => logInfo m!"{c}: root"
  | .member d => logInfo m!"{c}: member of {d}"
  | .other => logInfo m!"{c}: other"

/-- info: p.A.pm: root -/
#guard_msgs in #shape p.A.pm
/-- info: p.A.allFixed: root -/
#guard_msgs in #shape p.A.allFixed
/-- info: p.A.notPrefix: member of p.A.notPrefix.mutual -/
#guard_msgs in #shape p.A.notPrefix
/-- info: p.A.protLoop: root -/
#guard_msgs in #shape p.A.protLoop
/-- info: p.A.irr: root -/
#guard_msgs in #shape p.A.irr
/-- info: p.A.doLoop: root -/
#guard_msgs in #shape p.A.doLoop
/-- info: p.A.t1: member of p.A.t1.mutual -/
#guard_msgs in #shape p.A.t1
/-- info: p.A.t3: member of p.A.t1.mutual -/
#guard_msgs in #shape p.A.t3
/-- info: p.A.u1: other -/
#guard_msgs in #shape p.A.u1
/-- info: p.A.u2: root -/
#guard_msgs in #shape p.A.u2
/-- info: p.A.withWhere.go: root -/
#guard_msgs in #shape p.A.withWhere.go
/-- info: p.A.withLetRec.go: root -/
#guard_msgs in #shape p.A.withLetRec.go
/-- info: p.A.withMatch: root -/
#guard_msgs in #shape p.A.withMatch
/-- info: p.A.withInst: root -/
#guard_msgs in #shape p.A.withInst
/-- info: p.A.withImplicit: root -/
#guard_msgs in #shape p.A.withImplicit

-- `u1` is a plain def now: its value is `fun i => u2 i`, no `Lean.Order.fix`.
/-- info: def p.A.u1 : JInt → JResult JInt :=
fun i => p.A.u2 i -/
#guard_msgs in #print p.A.u1
