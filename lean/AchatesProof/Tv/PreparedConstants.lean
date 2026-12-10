import AchatesProof.Tv.PreparedStatic
import AchatesProof.Tv.SourceSelect

/-! Exact constant selections over one bounded source node. Each successful
selection names its original-source membership and exact field triple. -/
namespace Sem.Tv

theorem selected_constant_mem (source : List Ir.Constant) (key : FieldKey)
    (c : Ir.Constant) (selected : source.find? (constantMatches key) = some c) :
    c ∈ source := List.mem_of_find?_eq_some selected

theorem selected_constant_key (source : List Ir.Constant) (key : FieldKey)
    (c : Ir.Constant) (selected : source.find? (constantMatches key) = some c) :
    constantKey c = key := by
  have matched : constantMatches key c = true := List.find?_some selected
  exact of_decide_eq_true matched

theorem constant_order_hit (key : FieldKey) (c : Ir.Constant)
    (hit : constantMatches key c = true) :
    AchatesProof.Tv.SourceOrder.constantKey c = AchatesProof.Tv.SourceOrder.fieldKey key :=
  congrArg AchatesProof.Tv.SourceOrder.fieldKey (of_decide_eq_true hit)

theorem selected_constant_read (doc : Ir.Doc) (id : String) (key : FieldKey)
    (c : Ir.Constant) (same : constantKey c = key) (read : key ∈ reads doc id) :
    constantKey c ∈ reads doc id := by
  rw [same]
  exact read

end Sem.Tv

namespace AchatesProof.Tv.PreparedConstants
open Lean Meta

structure Fact where
  value : Expr
  equation : Expr
  member : Option Expr
  keyEquation : Option Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def query (source key : Expr) : MetaM Expr := do
  mkAppM ``List.find? #[← mkAppM ``Sem.Tv.constantMatches #[key], source]

def get (source key : Expr) : MetaM Fact := do
  discard <| Source.getStaged source
  let some fact ← ClosedMetadata.find? facts (← query source key)
    | throwError "tv.constant.unprepared"
  return fact

/-- One leaf or named immediate child selections. The library lemmas extract
membership/key agreement from the named equation without reducing a list. -/
def prepare (source key : Expr) (ordered := false) : MetaM Fact := do
  let query ← query source key
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then
    throwError "tv.constant.open"
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let predicate ← mkAppM ``Sem.Tv.constantMatches #[key]
  let selected ← if ordered then do
    let wanted ← SourceOrder.readKey (← mkAppM ``SourceOrder.fieldKey #[key])
    let checked ← mkAppM ``Sem.Tv.constant_order_hit #[key]
    let selected ← SourceSelect.prepareOrdered source predicate wanted checked
    SourceAny.prepareFromFind source predicate selected.value selected.equation
    pure selected
  else SourceSelect.prepare source predicate
  let (member, keyEquation) ← if selected.value.isAppOfArity ``Option.some 2 then do
    let c := selected.value.appArg!
    let member ← DocumentFacts.proof (← mkAppM ``Sem.Tv.selected_constant_mem
      #[source, key, c, selected.equation])
    let same ← DocumentFacts.proof (← mkAppM ``Sem.Tv.selected_constant_key
      #[source, key, c, selected.equation])
    pure (some member, some same)
  else if selected.value.isAppOfArity ``Option.none 1 then pure (none, none)
  else throwError "tv.constant.result"
  let fact := {value := selected.value, equation := selected.equation, member, keyEquation}
  ClosedMetadata.remember facts query fact
  return fact

private def elaborate (source key : Syntax) (ordered : Bool) : Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Constant))
    let key ← Elab.Term.elabTermEnsuringType key (mkConst ``Sem.FieldKey)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source) (← instantiateMVars key) ordered

elab "achates_tv_constant " source:term:max key:term : command => elaborate source key false

elab "achates_tv_constant_ordered " source:term:max key:term : command => elaborate source key true

end AchatesProof.Tv.PreparedConstants
