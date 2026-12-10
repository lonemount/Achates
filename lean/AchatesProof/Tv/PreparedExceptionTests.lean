import AchatesProof.Tv.ClassFacts

namespace AchatesProof.Tv.PreparedExceptionTests
open Lean Meta Elab Tactic

def parent : Sem.Ir.Class := {name := "p.Parent", super := "java.lang.RuntimeException"}
def child : Sem.Ir.Class := {name := "p.Child", super := "p.Parent"}
def records : List Sem.Ir.Class := [child, parent]
def doc : Sem.Ir.Doc := {classes := records}

achates_tv_source records
achates_tv_writer_source doc.classes
achates_tv_select records "p.Child"
achates_tv_select records "p.Parent"
achates_tv_select doc.classes "p.Child"
achates_tv_select doc.classes "p.Parent"
achates_tv_source doc.classes

/-- error: tv.exception.unprepared -/
#guard_msgs in
achates_tv_exception doc "p.Child"
achates_tv_exception doc "java.lang.RuntimeException"
achates_tv_exception doc "p.Parent"
achates_tv_exception doc "p.Child"

theorem inherited :
    Sem.exnOf doc "p.Child" = some (JExn.sub "p.Child" (JExn.sub "p.Parent" JExn.runtimeException)) := by
  run_tac
    let query ← mkAppM ``Sem.exnOf #[mkConst ``doc, mkStrLit "p.Child"]
    let (_, proof) ← ClassFacts.equation query
    (← getMainGoal).assign proof

end AchatesProof.Tv.PreparedExceptionTests
