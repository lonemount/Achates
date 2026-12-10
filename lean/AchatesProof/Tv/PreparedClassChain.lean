import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.SourceContains

/-! Complete ancestry executions, one class and one named predecessor per
command. The document's bound is read from its prepared length, never by
running a fuel loop. Cycles require separate negative certificates. -/
namespace AchatesProof.Tv.PreparedClassChain
open Lean Meta

def Complete (doc : Sem.Ir.Doc) (name : String) (steps : Nat)
    (result : Option (List Sem.Ir.Class)) : Prop :=
  ∀ fuel, steps ≤ fuel → Sem.classChain.go doc fuel name = result

theorem complete_root (doc : Sem.Ir.Doc) (name : String)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = true) :
    Complete doc name 1 (some []) := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simp only [Sem.classChain.go, root, ↓reduceIte]

theorem complete_missing (doc : Sem.Ir.Doc) (name : String)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (missing : Sem.findClass doc name = none) : Complete doc name 1 none := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simp [Sem.classChain.go, root, missing]

theorem complete_step (doc : Sem.Ir.Doc) (name : String) (c : Sem.Ir.Class)
    (steps : Nat) (rest result : Option (List Sem.Ir.Class))
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (found : Sem.findClass doc name = some c)
    (tail : Complete doc c.super steps rest)
    (mapped : rest.map (c :: ·) = result) : Complete doc name (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n =>
    have remaining := tail n (by omega)
    simp only [Sem.classChain.go, root, Bool.false_eq_true, ↓reduceIte,
      found, bind, Option.bind_some, remaining]
    cases rest <;> exact mapped

theorem chain_of_complete (doc : Sem.Ir.Doc) (name : String) (steps count : Nat)
    (result : Option (List Sem.Ir.Class)) (done : Complete doc name steps result)
    (length : doc.classes.length = count) (bound : steps ≤ count + 1) :
    Sem.classChain doc name = result := by
  unfold Sem.classChain
  rw [length]
  exact done _ bound

structure Fact where
  steps : Nat
  value : Expr
  complete : Expr
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def key (doc name : Expr) : MetaM Expr := mkAppM ``Sem.classChain #[doc, name]

def find? (doc name : Expr) : MetaM (Option Fact) := do
  ClosedMetadata.find? facts (← key doc name)

def get (doc name : Expr) : MetaM Fact := do
  let some fact ← find? doc name
    | throwError "tv.class.chain.unprepared"
  return fact

private def save (doc name : Expr) (steps : Nat) (value complete : Expr) : MetaM Fact := do
  let counted ← Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let complete ← DocumentFacts.proof complete
  unless steps ≤ counted.size + 1 do throwError "tv.class.chain.bound"
  let bound ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit steps,
    ← mkAppM ``HAdd.hAdd #[counted.length, mkNatLit 1]])
  let equation ← DocumentFacts.proof (← mkAppM ``chain_of_complete #[doc, name,
    mkNatLit steps, counted.length, value, complete, counted.lengthEquation, bound])
  let fact := {steps, value, complete, equation}
  ClosedMetadata.remember facts (← key doc name) fact
  return fact

def prepare (doc name : Expr) : MetaM Fact := do
  let query ← key doc name
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then throwError "tv.class.chain.open"
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let .lit (.strVal text) := name | throwError "tv.class.chain.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.getStaged source
  let root := text == "java.lang.Object" || text == "java.lang.Record"
  let rootQuery ← mkAppM ``Bool.or #[← mkAppM ``BEq.beq #[name, mkStrLit "java.lang.Object"],
    ← mkAppM ``BEq.beq #[name, mkStrLit "java.lang.Record"]]
  let rootEquation ← DocumentFacts.equation rootQuery (toExpr root)
  let listType ← mkAppM ``List #[mkConst ``Sem.Ir.Class]
  let (steps, value, complete) ← if root then do
      let value ← mkAppM ``Option.some #[← mkListLit (mkConst ``Sem.Ir.Class) []]
      pure (1, value, ← mkAppM ``complete_root #[doc, name, rootEquation])
    else do
      let selected ← SourceSelect.get source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
        (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
      if selected.value.isAppOfArity ``Option.none 1 then
        let value ← mkAppOptM ``Option.none #[some listType]
        pure (1, value, ← mkAppM ``complete_missing #[doc, name, rootEquation, found])
      else do
        unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.chain.lookup"
        let c := selected.value.appArg!
        let parentQuery ← mkAppM ``Sem.Ir.Class.super #[c]
        let parent ← withTransparency .all <| whnf parentQuery
        let .lit (.strVal _) := parent | throwError "tv.class.chain.parent"
        let tail ← get doc parent
        let parentEquation ← DocumentFacts.equation parentQuery parent
        let fn ← withLocalDeclD `name (mkConst ``String) fun name =>
          mkLambdaFVars #[name] (mkAppN (mkConst ``Complete)
            #[doc, name, mkNatLit tail.steps, tail.value])
        let transported ← mkEqMP (← mkEqSymm (← mkCongrArg fn parentEquation)) tail.complete
        let value ← if tail.value.isAppOfArity ``Option.some 2 then do
            let data ← DocumentFacts.namedValue (← mkAppM ``List.cons #[c, tail.value.appArg!])
            mkAppM ``Option.some #[data]
          else if tail.value.isAppOfArity ``Option.none 1 then
            mkAppOptM ``Option.none #[some listType]
          else throwError "tv.class.chain.result"
        let mapper ← withLocalDeclD `classes listType fun classes => do
          mkLambdaFVars #[classes] (← mkAppM ``List.cons #[c, classes])
        let mapped ← DocumentFacts.equation (← mkAppM ``Option.map #[mapper, tail.value]) value
        let complete ← mkAppM ``complete_step #[doc, name, c, mkNatLit tail.steps,
          tail.value, value, rootEquation, found, transported, mapped]
        pure (tail.steps + 1, value, complete)
  save doc name steps value complete

/-- One exact superclass edge that stays within a named bad-name source.
Roots cannot be witnesses, even if the source also contains their names. -/
def BadWitness (doc : Sem.Ir.Doc) (bad : List String) (name : String) : Prop :=
  ∃ c, (name == "java.lang.Object" || name == "java.lang.Record") = false ∧
    Sem.findClass doc name = some c ∧ bad.contains c.super = true

def ClosedBad (doc : Sem.Ir.Doc) (bad todo : List String) : Prop :=
  ∀ name, name ∈ todo → BadWitness doc bad name

theorem bad_witness (doc : Sem.Ir.Doc) (bad : List String) (name : String) (c : Sem.Ir.Class)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (found : Sem.findClass doc name = some c) (inside : bad.contains c.super = true) :
    BadWitness doc bad name := ⟨c, root, found, inside⟩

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

/-- Closed superclass edges never reach a root, for any fuel. The induction
is proved once in the library, not rerun for a document or a cycle. -/
theorem complete_bad (doc : Sem.Ir.Doc) (bad : List String)
    (closed : ClosedBad doc bad bad) (name : String) (inside : bad.contains name = true) :
    Complete doc name 0 none := by
  have all : ∀ fuel name, name ∈ bad → Sem.classChain.go doc fuel name = none := by
    intro fuel
    induction fuel with
    | zero => intros; rfl
    | succ fuel ih =>
      intro name member
      obtain ⟨c, root, found, next⟩ := closed name member
      simp only [Sem.classChain.go, root, Bool.false_eq_true, ↓reduceIte,
        found, bind, Option.bind_some, ih c.super (List.contains_iff_mem.mp next),
        Option.bind_none]
  intro fuel _
  exact all fuel name (List.contains_iff_mem.mp inside)

private initialize witnesses : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr
private initialize closures : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def closedInput (query : Expr) : MetaM Unit := do
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then
    throwError "tv.class.chain.bad.open"

private def nameSource (source : Expr) : MetaM Source.Node := do
  let node ← Source.getStaged source
  unless node.element == mkConst ``String do throwError "tv.class.chain.bad.type"
  return node

private def witnessKey (doc bad name : Expr) : MetaM Expr := mkAppM ``BadWitness #[doc, bad, name]
private def closureKey (doc bad source : Expr) : MetaM Expr := mkAppM ``ClosedBad #[doc, bad, source]

private def getWitness (doc bad name : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? witnesses (← witnessKey doc bad name)
    | throwError "tv.class.chain.bad.member.unprepared"
  return proof

def getClosed (doc bad source : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? closures (← closureKey doc bad source)
    | throwError "tv.class.chain.bad.closed.unprepared"
  return proof

/-- Check one selected class and its named superclass membership. No route
discovery or membership evaluation over the bad-name source is performed. -/
def prepareBadMember (doc bad name : Expr) : MetaM Expr := do
  for input in [doc, bad, name] do closedInput input
  discard <| nameSource bad
  let query ← witnessKey doc bad name
  if let some proof ← ClosedMetadata.find? witnesses query then return proof
  let .lit (.strVal text) := name | throwError "tv.class.chain.bad.name"
  if text == "java.lang.Object" || text == "java.lang.Record" then
    throwError "tv.class.chain.bad.root"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.getStaged source
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.chain.bad.missing"
  let c := selected.value.appArg!
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  let parentQuery ← mkAppM ``Sem.Ir.Class.super #[c]
  let parent ← withTransparency .all <| whnf parentQuery
  let .lit (.strVal _) := parent | throwError "tv.class.chain.bad.parent"
  let inside ← SourceContains.get bad parent
  unless inside.value do throwError "tv.class.chain.bad.escape"
  let contains ← mkAppM ``List.contains #[bad]
  let same ← mkCongrArg contains (← DocumentFacts.equation parentQuery parent)
  let rootQuery ← mkAppM ``Bool.or #[← mkAppM ``BEq.beq #[name, mkStrLit "java.lang.Object"],
    ← mkAppM ``BEq.beq #[name, mkStrLit "java.lang.Record"]]
  let root ← DocumentFacts.equation rootQuery (toExpr false)
  let proof ← DocumentFacts.proof (← mkAppM ``bad_witness
    #[doc, bad, name, c, root, found, ← mkEqTrans same inside.equation])
  ClosedMetadata.remember witnesses query proof
  return proof

/-- Combine at most the source bound's members or immediate child closures.
Every missing dependency is refused, including on an otherwise valid cycle. -/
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
        let .lit (.strVal _) := name | throwError "tv.class.chain.bad.name"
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

/-- Publish a negative chain from two exact named facts. This is independent
of both the document's class count and the bad component's member count. -/
def prepareBad (doc bad name : Expr) : MetaM Fact := do
  for input in [doc, bad, name] do closedInput input
  discard <| nameSource bad
  let closed ← getClosed doc bad bad
  let inside ← SourceContains.get bad name
  unless inside.value do throwError "tv.class.chain.bad.outside"
  let complete ← mkAppM ``complete_bad #[doc, bad, closed, name, inside.equation]
  let value ← mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``Sem.Ir.Class])]
  save doc name 0 value complete

elab "achates_tv_class_chain " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit name.getString)

elab "achates_tv_class_bad_member " doc:term:max bad:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let bad ← Elab.Term.elabTermEnsuringType bad
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareBadMember (← instantiateMVars doc) (← instantiateMVars bad)
      (mkStrLit name.getString)

elab "achates_tv_class_bad_closed " doc:term:max bad:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let names := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
    let bad ← Elab.Term.elabTermEnsuringType bad names
    let source ← Elab.Term.elabTermEnsuringType source names
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareBadClosed (← instantiateMVars doc) (← instantiateMVars bad)
      (← instantiateMVars source)

elab "achates_tv_class_chain_bad " doc:term:max bad:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let bad ← Elab.Term.elabTermEnsuringType bad
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareBad (← instantiateMVars doc) (← instantiateMVars bad)
      (mkStrLit name.getString)

end AchatesProof.Tv.PreparedClassChain
