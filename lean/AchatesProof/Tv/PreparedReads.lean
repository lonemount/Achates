import AchatesProof.Tv.PreparedActivation

/-! A final read certificate consumes only activation and selected-read roots.
Duplicate removal remains the original semantic operation, named symbolically;
emptiness comes from the output tree's checked length, not its reduction. -/
namespace Sem.Tv.PreparedReads
open Ir

theorem isEmpty_eraseDups {α : Type} [BEq α] (items : List α) :
    items.eraseDups.isEmpty = items.isEmpty := by
  cases items with
  | nil => rfl
  | cons head tail => rw [List.eraseDups_cons]; rfl

theorem empty_of_rows (doc : Doc) (id : String) (rows : List FieldKey) (empty : Bool)
    (checked : reads doc id = rows.eraseDups) (shape : rows.isEmpty = empty) :
    (reads doc id).isEmpty = empty := by
  rw [checked, isEmpty_eraseDups, shape]

theorem nil_of_rows (doc : Doc) (id : String) (rows : List FieldKey)
    (checked : reads doc id = rows.eraseDups) (empty : rows = []) : reads doc id = [] := by
  rw [checked, empty]
  rfl

end Sem.Tv.PreparedReads

namespace AchatesProof.Tv.PreparedReads
open Lean Meta

structure Fact where
  raw : SourceRows.Fact
  rawEquation : Expr
  value : Expr
  equation : Expr
  isEmpty : Bool
  emptyEquation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private initialize calleeFacts : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

def find? (doc id : Expr) : MetaM (Option Fact) :=
  do ClosedMetadata.find? facts (← mkAppM ``Sem.reads #[doc, id])

def hasCallee (doc id : Expr) : MetaM Bool := do
  let id ← withTransparency .all <| whnf id
  return (← ClosedMetadata.find? calleeFacts (← mkAppM ``Sem.reads #[doc, id])).isSome

def findEquation? (doc id : Expr) : MetaM (Option (Expr × Expr)) := do
  let query ← mkAppM ``Sem.reads #[doc, id]
  if let some fact ← ClosedMetadata.find? facts query then return some (fact.value, fact.equation)
  ClosedMetadata.find? calleeFacts query

def certifyCallee (doc id value proof : Expr) : MetaM Unit := do
  let query ← mkAppM ``Sem.reads #[doc, id]
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq query value))
  ClosedMetadata.remember calleeFacts query (value, proof)

def get (doc id : Expr) : MetaM Fact := do
  let some fact ← find? doc id
    | throwError "tv.reads.unprepared"
  return fact

/-- Fixed number of named premises. No activation, row selection or duplicate
removal is performed here, and a miss never invokes an earlier preparer. -/
def prepare (doc id : Expr) : MetaM Fact := do
  let key ← mkAppM ``Sem.reads #[doc, id]
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.reads.open"
  if let some fact ← ClosedMetadata.find? facts key then return fact
  let activation ← PreparedActivation.get doc id
  let selected ← SelectedRows.get doc activation.active
  let raw := selected.reads
  let checked ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.reads_of_rows
    #[doc, id, activation.active, raw.value, activation.equation, selected.readsEquation])
  let (isEmpty, shape) ← Source.emptiness raw.value
  let emptyEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedReads.empty_of_rows
    #[doc, id, raw.value, toExpr isEmpty, checked, shape])
  let (value, equation) ← if isEmpty then do
    let some empty := raw.empty | throwError "tv.reads.empty.unprepared"
    let equation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedReads.nil_of_rows
      #[doc, id, raw.value, checked, empty])
    pure (← mkListLit (mkConst ``Sem.FieldKey) [], equation)
  else do
    let erased ← mkAppM ``List.eraseDups #[raw.value]
    let value ← DocumentFacts.namedValue erased
    let equation ← DocumentFacts.proof (← mkEqTrans checked
      (← DocumentFacts.equation erased value))
    pure (value, equation)
  let fact := {raw, rawEquation := checked, value, equation, isEmpty, emptyEquation}
  ClosedMetadata.remember facts key fact
  return fact

elab "achates_tv_reads " doc:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit id.getString)

end AchatesProof.Tv.PreparedReads
