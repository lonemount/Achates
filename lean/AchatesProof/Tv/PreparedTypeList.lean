import AchatesProof.Tv.PreparedClassType

/-! All-typing facts over bounded name-source nodes. Children and members
must already have completions; parents never enumerate a returned variant list. -/
namespace AchatesProof.Tv.PreparedTypeList
open Lean Meta

def Complete (doc : Sem.Ir.Doc) (mode : Bool) (names : List String) (steps : Nat)
    (value : Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → names.all (Sem.classTypeAt doc fuel mode) = value

theorem complete_nil (doc : Sem.Ir.Doc) (mode : Bool) : Complete doc mode [] 0 true := by
  intro fuel _
  rfl

theorem complete_cons (doc : Sem.Ir.Doc) (mode : Bool) (name : String) (names : List String)
    (a b : Nat) (head tail value : Bool) (first : PreparedClassType.Complete doc mode name a head)
    (rest : Complete doc mode names b tail) (joined : (head && tail) = value) :
    Complete doc mode (name :: names) (max a b) value := by
  intro fuel bound
  rw [List.all_cons, first fuel (by omega), rest fuel (by omega), joined]

theorem complete_append (doc : Sem.Ir.Doc) (mode : Bool) (left right : List String)
    (a b : Nat) (head tail value : Bool) (first : Complete doc mode left a head)
    (rest : Complete doc mode right b tail) (joined : (head && tail) = value) :
    Complete doc mode (left ++ right) (max a b) value := by
  intro fuel bound
  rw [List.all_append, first fuel (by omega), rest fuel (by omega), joined]

inductive Parts (doc : Sem.Ir.Doc) (mode : Bool) : List (List String) → Nat → Bool → Prop where
  | nil : Parts doc mode [] 0 true
  | cons {part : List String} {parts : List (List String)} {a b : Nat} {head tail value : Bool}
      (first : Complete doc mode part a head) (rest : Parts doc mode parts b tail)
      (joined : (head && tail) = value) : Parts doc mode (part :: parts) (max a b) value

theorem complete_flatten (doc : Sem.Ir.Doc) (mode : Bool) (parts : List (List String))
    (steps : Nat) (value : Bool) (checked : Parts doc mode parts steps value) :
    Complete doc mode parts.flatten steps value := by
  induction checked with
  | nil => exact complete_nil doc mode
  | cons head _ joined ih => exact complete_append doc mode _ _ _ _ _ _ _ head ih joined

structure Fact where
  steps : Nat
  value : Bool
  complete : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def key (doc mode source : Expr) : MetaM Expr := do
  mkAppM ``List.all #[source, ← mkAppM ``Sem.classTypeAt #[doc, mkNatLit 0, mode]]

def get (doc mode source : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← key doc mode source)
    | throwError "tv.class.type.list.unprepared"
  return fact

def prepare (doc mode source : Expr) : MetaM Fact := do
  if #[doc, mode, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.type.list.open"
  unless mode.isConstOf ``Bool.true || mode.isConstOf ``Bool.false do
    throwError "tv.class.type.mode"
  discard <| Source.get (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.class.type.list.type"
  let query ← key doc mode source
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let (steps, value, proof) ← match node.shape with
    | .leaf items =>
      let mut rest ← mkListLit (mkConst ``String) []
      let mut checked ← mkAppM ``complete_nil #[doc, mode]
      let mut steps := 0
      let mut value := true
      for item in items.toList.reverse do
        let name ← withTransparency .all <| whnf item
        let .lit (.strVal _) := name | throwError "tv.class.type.list.name"
        let head ← PreparedClassType.getComplete doc mode name
        let next := max head.steps steps
        let result := head.value && value
        let joined ← DocumentFacts.equation (← mkAppM ``Bool.and
          #[toExpr head.value, toExpr value]) (toExpr result)
        let proof ← mkAppM ``complete_cons #[doc, mode, item, rest, mkNatLit head.steps,
          mkNatLit steps, toExpr head.value, toExpr value, toExpr result, head.complete, checked, joined]
        rest ← mkAppM ``List.cons #[item, rest]
        checked ← DocumentFacts.proof (mkExpectedPropHint proof
          (← mkAppM ``Complete #[doc, mode, rest, mkNatLit next, toExpr result]))
        steps := next
        value := result
      pure (steps, value, checked)
    | .link child =>
      let fact ← get doc mode child
      pure (fact.steps, fact.value, fact.complete)
    | .join children =>
      let mut rest ← mkListLit (← mkAppM ``List #[mkConst ``String]) []
      let mut checked := mkAppN (mkConst ``Parts.nil) #[doc, mode]
      let mut steps := 0
      let mut value := true
      for child in children.toList.reverse do
        let head ← get doc mode child
        let next := max head.steps steps
        let result := head.value && value
        let joined ← DocumentFacts.equation (← mkAppM ``Bool.and
          #[toExpr head.value, toExpr value]) (toExpr result)
        let proof ← mkAppM ``Parts.cons #[head.complete, checked, joined]
        rest ← mkAppM ``List.cons #[child, rest]
        checked ← DocumentFacts.proof (mkExpectedPropHint proof
          (← mkAppM ``Parts #[doc, mode, rest, mkNatLit next, toExpr result]))
        steps := next
        value := result
      pure (steps, value, ← mkAppM ``complete_flatten
        #[doc, mode, rest, mkNatLit steps, toExpr value, checked])
  let fn ← withLocalDeclD `names (← inferType source) fun names => do
    mkLambdaFVars #[names] (← mkAppM ``Complete #[doc, mode, names, mkNatLit steps, toExpr value])
  let checked ← mkEqMP (← mkEqSymm (← mkCongrArg fn node.equation)) proof
  let fact := {steps, value, complete := ← DocumentFacts.proof checked}
  ClosedMetadata.remember facts query fact
  return fact

elab "achates_tv_class_type_list " doc:term:max mode:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let mode ← Elab.Term.elabTermEnsuringType mode (mkConst ``Bool)
    let source ← Elab.Term.elabTermEnsuringType source (← mkAppM ``List #[mkConst ``String])
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars mode) (← instantiateMVars source)

end AchatesProof.Tv.PreparedTypeList
