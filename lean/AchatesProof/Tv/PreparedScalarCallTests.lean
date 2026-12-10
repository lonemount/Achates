import AchatesProof.Tv.Walk

namespace AchatesProof.Tv.PreparedScalarCallTests
open Lean Meta Elab Command

def callee : Sem.Ir.Method := {
  id := "λ.C#callee(I)I", params := [{name := "x", ty := .I}], ret := {ty := .I},
  body := [.ret (some (.load (.local "x")))]}
def caller : Sem.Ir.Method := {
  id := "λ.C#caller(I)I", params := [{name := "x", ty := .I}], ret := {ty := .I},
  body := [.assign "r" (.call "λ.C#callee(I)I" [.load (.local "x")]),
    .ret (some (.load (.local "r")))]}
def refused : Sem.Ir.MethodRecord := .refused "refused" []
def later : Sem.Ir.MethodRecord := .lifted {callee with id := "refused"}
def first : List Sem.Ir.MethodRecord := [.lifted caller, refused]
def last : List Sem.Ir.MethodRecord := [.lifted callee, later,
  .lifted {callee with body := [.ret (some (.const .I "99"))]}]
def empty : List Sem.Ir.MethodRecord := []
def methods : List Sem.Ir.MethodRecord := [first, empty, last].flatten
def doc : Sem.Ir.Doc := {methods := methods}
def otherDoc : Sem.Ir.Doc := {methods := methods}

def calleeModel (x : JInt) : JResult JInt := .ok x
def callerModel (x : JInt) : JResult JInt := do
  let r ← calleeModel x
  .ok r

private def audit (proof : Expr) : MetaM Unit := do
  let proof ← DocumentFacts.proof proof
  unless (← collectAxioms proof.constName!).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "scalar call proof has unexpected axioms"

-- Legacy discovery and lookup cannot supply registered selections later.
run_cmd liftTermElabM do
  discard <| MethodLookup.value (mkConst ``doc) (mkStrLit "λ.C#callee(I)I")
  audit (← Walk.buildTyped
    (mkConst ``doc) (mkConst ``caller) (mkConst ``callerModel))

achates_tv_source first
achates_tv_source last
achates_tv_source empty
achates_tv_source methods
achates_tv_source doc.methods
achates_tv_source otherDoc.methods
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.preparedCallee (mkConst ``doc) "λ.C#callee(I)I"

run_cmd liftTermElabM do
  let sources := #[mkConst ``first, mkConst ``empty, mkConst ``last, mkConst ``methods,
    ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc]]
  for id in ["λ.C#caller(I)I", "λ.C#callee(I)I", "refused", "missing"] do
    for source in sources do
      discard <| SourceSelect.prepare source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) (mkStrLit id))
  let chosen ← Walk.preparedCallee (mkConst ``doc) "λ.C#callee(I)I"
  unless ← isDefEq chosen (mkConst ``callee) do throwError "first lifted body changed"
  audit (← Walk.buildTyped
    (mkConst ``doc) (mkConst ``caller) (mkConst ``callerModel))
  audit (← Walk.buildTypedBackward
    (mkConst ``doc) (mkConst ``caller) (mkConst ``callerModel))

/-- error: call target is not a lifted method -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.preparedCallee (mkConst ``doc) "refused"
/-- error: call target is not a lifted method -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.preparedCallee (mkConst ``doc) "missing"
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.preparedCallee (mkConst ``otherDoc) "λ.C#callee(I)I"
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.preparedCallee (mkConst ``doc) "λ.C#callee(J)I"

end AchatesProof.Tv.PreparedScalarCallTests
