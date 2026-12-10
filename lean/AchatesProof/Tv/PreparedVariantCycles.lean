import AchatesProof.Tv.PreparedVariants

/-! A sealed cycle is certified with one necessary child per member and
bounded source-node closures. No command discovers a route or runs fuel. -/
namespace AchatesProof.Tv.PreparedVariantCycles
open Lean Meta

def Dependency (doc : Sem.Ir.Doc) (name child : String) : Prop :=
  ∀ n, Sem.variants.go doc n child = none → Sem.variants.go doc (n + 1) name = none

def BadWitness (doc : Sem.Ir.Doc) (bad : List String) (name : String) : Prop :=
  ∃ child, bad.contains child = true ∧ Dependency doc name child

def ClosedBad (doc : Sem.Ir.Doc) (bad todo : List String) : Prop :=
  ∀ name, name ∈ todo → BadWitness doc bad name

theorem mapM_none (f : String → Option (List String)) (items : List String)
    (child : String) (member : child ∈ items) (missing : f child = none) :
    items.mapM f = none := by
  induction items with
  | nil => cases member
  | cons first rest ih =>
    rcases List.mem_cons.mp member with same | inside
    · subst first
      simp [List.mapM_cons, missing]
    · rw [List.mapM_cons, ih inside]
      cases f first <;> rfl

theorem child_dependency (doc : Sem.Ir.Doc) (name child : String)
    (c : Sem.Ir.Class) (children : List String)
    (found : Sem.findClass doc name = some c) (node : c.sealed = some children)
    (member : children.contains child = true) : Dependency doc name child := by
  intro n missing
  have absent := mapM_none (Sem.variants.go doc n) children child
    (List.contains_iff_mem.mp member) missing
  simp [Sem.variants.go, found, node, absent]

theorem bad_witness (doc : Sem.Ir.Doc) (bad : List String) (name child : String)
    (inside : bad.contains child = true) (edge : Dependency doc name child) :
    BadWitness doc bad name := ⟨child, inside, edge⟩

theorem closed_bad_nil (doc : Sem.Ir.Doc) (bad : List String) : ClosedBad doc bad [] := by
  intro _ member
  cases member

theorem closed_bad_cons (doc : Sem.Ir.Doc) (bad : List String) (name : String) (rest : List String)
    (head : BadWitness doc bad name) (tail : ClosedBad doc bad rest) :
    ClosedBad doc bad (name :: rest) := by
  intro key member
  rcases List.mem_cons.mp member with same | member
  · subst key; exact head
  · exact tail key member

inductive ClosedParts (doc : Sem.Ir.Doc) (bad : List String) : List (List String) → Prop where
  | nil : ClosedParts doc bad []
  | cons {part : List String} {parts : List (List String)}
      (head : ClosedBad doc bad part) (tail : ClosedParts doc bad parts) :
      ClosedParts doc bad (part :: parts)

theorem closed_bad_flatten (doc : Sem.Ir.Doc) (bad : List String) (parts : List (List String))
    (checked : ClosedParts doc bad parts) : ClosedBad doc bad parts.flatten := by
  induction checked with
  | nil => exact closed_bad_nil doc bad
  | cons head _ ih =>
    intro name member
    rcases List.mem_append.mp member with first | remaining
    · exact head name first
    · exact ih name remaining

theorem complete_bad (doc : Sem.Ir.Doc) (bad : List String)
    (closed : ClosedBad doc bad bad) (name : String) (inside : bad.contains name = true) :
    PreparedVariants.Complete doc name 0 none := by
  have all : ∀ fuel name, name ∈ bad → Sem.variants.go doc fuel name = none := by
    intro fuel
    induction fuel with
    | zero => intros; rfl
    | succ n ih =>
      intro name member
      obtain ⟨child, next, edge⟩ := closed name member
      exact edge n (ih child (List.contains_iff_mem.mp next))
  intro fuel _
  exact all fuel name (List.contains_iff_mem.mp inside)

private initialize witnesses : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr
private initialize closures : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def closedInput (query : Expr) : MetaM Unit := do
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then
    throwError "tv.class.variants.bad.open"

private def nameSource (source : Expr) : MetaM Source.Node := do
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.class.variants.bad.type"
  return node

private def witnessKey (doc bad name : Expr) : MetaM Expr :=
  mkAppM ``BadWitness #[doc, bad, name]
private def closureKey (doc bad source : Expr) : MetaM Expr :=
  mkAppM ``ClosedBad #[doc, bad, source]

private def getWitness (doc bad name : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? witnesses (← witnessKey doc bad name)
    | throwError "tv.class.variants.bad.member.unprepared"
  return proof

def getClosed (doc bad source : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? closures (← closureKey doc bad source)
    | throwError "tv.class.variants.bad.closed.unprepared"
  return proof

/-- A specified sealed edge, with exact named membership in both the actual
permitted source and the bad-name source. No route is searched. -/
def prepareMember (doc bad name child : Expr) : MetaM Expr := do
  for input in [doc, bad, name, child] do closedInput input
  for input in [name, child] do
    let .lit (.strVal _) := input | throwError "tv.class.variants.bad.name"
  discard <| nameSource bad
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.get source
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.bad.missing"
  let c := selected.value.appArg!
  let query ← witnessKey doc bad name
  if let some fact ← ClosedMetadata.find? witnesses query then return fact
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
  let sealedValue ← withTransparency .all <| whnf sealedQuery
  unless sealedValue.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.bad.sealed"
  let todo := sealedValue.appArg!
  discard <| nameSource todo
  let permitted ← SourceContains.get todo child
  unless permitted.value do throwError "tv.class.variants.bad.not_child"
  let inside ← SourceContains.get bad child
  unless inside.value do throwError "tv.class.variants.bad.escape"
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  let edge ← mkAppM ``child_dependency #[doc, name, child, c, todo, found,
    ← DocumentFacts.equation sealedQuery sealedValue, permitted.equation]
  let proof ← DocumentFacts.proof (← mkAppM ``bad_witness
    #[doc, bad, name, child, inside.equation, edge])
  ClosedMetadata.remember witnesses query proof
  return proof

def prepareBadClosed (doc bad source : Expr) : MetaM Expr := do
  for input in [doc, bad, source] do closedInput input
  discard <| nameSource bad
  let node ← nameSource source
  let query ← closureKey doc bad source
  if let some proof ← ClosedMetadata.find? closures query then return proof
  let checked ← match node.shape with
    | .leaf items =>
      let mut rest ← mkListLit (mkConst ``String) []
      let mut proof ← mkAppM ``closed_bad_nil #[doc, bad]
      for item in items.toList.reverse do
        let name ← withTransparency .all <| whnf item
        let .lit (.strVal _) := name | throwError "tv.class.variants.bad.name"
        let head ← getWitness doc bad name
        proof ← DocumentFacts.proof (← mkAppM ``closed_bad_cons #[doc, bad, item, rest, head, proof])
        rest ← mkAppM ``List.cons #[item, rest]
      pure proof
    | .link child => getClosed doc bad child
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
      let mut parts ← mkListLit partType []
      let mut checked := mkAppN (mkConst ``ClosedParts.nil) #[doc, bad]
      for child in children.toList.reverse do
        checked ← mkAppM ``ClosedParts.cons #[← getClosed doc bad child, checked]
        parts ← mkAppM ``List.cons #[child, parts]
      mkAppM ``closed_bad_flatten #[doc, bad, parts, checked]
  let fn ← withLocalDeclD `names (← inferType source) fun names => do
    mkLambdaFVars #[names] (← closureKey doc bad names)
  let transported ← mkEqMP (← mkEqSymm (← mkCongrArg fn node.equation)) checked
  let proof ← DocumentFacts.proof (mkExpectedPropHint transported query)
  ClosedMetadata.remember closures query proof
  return proof

def prepareBad (doc bad name : Expr) : MetaM PreparedVariants.Fact := do
  for input in [doc, bad, name] do closedInput input
  let .lit (.strVal _) := name | throwError "tv.class.variants.bad.name"
  discard <| nameSource bad
  let closed ← getClosed doc bad bad
  let inside ← SourceContains.get bad name
  unless inside.value do throwError "tv.class.variants.bad.outside"
  let complete ← mkAppM ``complete_bad #[doc, bad, closed, name, inside.equation]
  let value ← mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``String])]
  PreparedVariants.publish doc name 0 value complete

elab "achates_tv_variants_bad_member " doc:term:max bad:term:max name:str child:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let bad ← Elab.Term.elabTermEnsuringType bad (← mkAppM ``List #[mkConst ``String])
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareMember (← instantiateMVars doc) (← instantiateMVars bad)
      (mkStrLit name.getString) (mkStrLit child.getString)

elab "achates_tv_variants_bad_closed " doc:term:max bad:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let strings ← mkAppM ``List #[mkConst ``String]
    let bad ← Elab.Term.elabTermEnsuringType bad strings
    let source ← Elab.Term.elabTermEnsuringType source strings
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareBadClosed (← instantiateMVars doc) (← instantiateMVars bad)
      (← instantiateMVars source)

elab "achates_tv_variants_bad " doc:term:max bad:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let bad ← Elab.Term.elabTermEnsuringType bad (← mkAppM ``List #[mkConst ``String])
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareBad (← instantiateMVars doc) (← instantiateMVars bad) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedVariantCycles
