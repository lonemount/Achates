import AchatesProof.Tv.SourceContains

/-! Subset certificates over bounded source nodes. Membership in the target
is always a prepared query; the subset command never scans the target. -/
namespace AchatesProof.Tv.SourceSubset
open Lean Meta

inductive Members (target : List String) : List String → Prop where
  | nil : Members target []
  | cons {item : String} {items : List String}
      (head : target.contains item = true) (tail : Members target items) :
      Members target (item :: items)

theorem subset_members (source target : List String) (checked : Members target source) :
    source ⊆ target := by
  induction checked with
  | nil => simp
  | cons head tail ih =>
    intro key member
    rcases List.mem_cons.mp member with same | rest
    · subst key; exact List.contains_iff_mem.mp head
    · exact ih rest

inductive Parts (target : List String) : List (List String) → Prop where
  | nil : Parts target []
  | cons {part : List String} {parts : List (List String)}
      (head : part ⊆ target) (tail : Parts target parts) : Parts target (part :: parts)

theorem subset_flatten (parts : List (List String)) (target : List String)
    (checked : Parts target parts) : parts.flatten ⊆ target := by
  induction checked with
  | nil => simp
  | cons head tail ih =>
    intro key member
    rcases List.mem_append.mp member with first | rest
    · exact head first
    · exact ih rest

theorem subset_link (source body target : List String) (same : source = body)
    (checked : body ⊆ target) : source ⊆ target := by
  rw [same]
  exact checked

private initialize facts : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def query (source target : Expr) : MetaM Expr := mkAppM ``List.Subset #[source, target]

def get (source target : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? facts (← query source target)
    | throwError "tv.subset.unprepared"
  return proof

def prepare (source target : Expr) : MetaM Expr := do
  let key ← query source target
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.subset.open"
  if let some proof ← ClosedMetadata.find? facts key then return proof
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.subset.type"
  let proof ← match node.shape with
    | .leaf items =>
      let mut checked := mkApp (mkConst ``Members.nil) target
      let mut source ← mkListLit (mkConst ``String) []
      for item in items.toList.reverse do
        let literal ← withTransparency .all <| whnf item
        let member ← SourceContains.get target literal
        unless member.value do throwError "tv.subset.not_member"
        let type ← mkEq (← mkAppM ``List.contains #[target, item]) (toExpr true)
        let member ← DocumentFacts.proof (mkExpectedPropHint member.equation type)
        checked ← mkAppM ``Members.cons #[member, checked]
        source ← mkAppM ``List.cons #[item, source]
      mkAppM ``subset_members #[source, target, checked]
    | .link child => get child target
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
      let mut parts ← mkListLit partType []
      let mut checked := mkApp (mkConst ``Parts.nil) target
      for child in children.toList.reverse do
        checked ← mkAppM ``Parts.cons #[← get child target, checked]
        parts ← mkAppM ``List.cons #[child, parts]
      mkAppM ``subset_flatten #[parts, target, checked]
  let result ← DocumentFacts.proof (← mkAppM ``subset_link
    #[source, node.body, target, node.equation, proof])
  ClosedMetadata.remember facts key result
  return result

elab "achates_tv_subset " source:term:max target:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let target ← Elab.Term.elabTerm target none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source) (← instantiateMVars target)

end AchatesProof.Tv.SourceSubset
