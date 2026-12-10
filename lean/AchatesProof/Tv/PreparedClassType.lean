import AchatesProof.Tv.SourceContains
import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.PreparedClassFuel

/-! Negative class typing uses two named string-source trees, one per mode.
Every edge consumes named target membership. Every closure reads one bounded
source node. The final induction is generic and never runs document fuel. -/
namespace AchatesProof.Tv.PreparedClassType
open Lean Meta

def names (yes no : List String) (mode : Bool) : List String :=
  if mode then yes else no

def Dependency (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (nextMode : Bool) (nextName : String) : Prop :=
  ∀ n, Sem.classTypeAt doc (n + 1) mode name = true →
    Sem.classTypeAt doc n nextMode nextName = true

def Witness (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool) (name : String) : Prop :=
  ∃ nextMode nextName, (names yes no nextMode).contains nextName = true ∧
    Dependency doc mode name nextMode nextName

def Closed (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool) (todo : List String) : Prop :=
  ∀ name, name ∈ todo → Witness doc yes no mode name

theorem witness (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool) (name : String)
    (nextMode : Bool) (nextName : String)
    (inside : (names yes no nextMode).contains nextName = true)
    (edge : Dependency doc mode name nextMode nextName) : Witness doc yes no mode name :=
  ⟨nextMode, nextName, inside, edge⟩

theorem closed_nil (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool) :
    Closed doc yes no mode [] := by
  intro _ member
  cases member

theorem closed_cons (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool)
    (name : String) (rest : List String) (head : Witness doc yes no mode name)
    (tail : Closed doc yes no mode rest) : Closed doc yes no mode (name :: rest) := by
  intro key member
  rcases List.mem_cons.mp member with same | member
  · subst key; exact head
  · exact tail key member

inductive ClosedParts (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool) :
    List (List String) → Prop where
  | nil : ClosedParts doc yes no mode []
  | cons {part : List String} {parts : List (List String)}
      (head : Closed doc yes no mode part) (tail : ClosedParts doc yes no mode parts) :
      ClosedParts doc yes no mode (part :: parts)

theorem closed_flatten (doc : Sem.Ir.Doc) (yes no : List String) (mode : Bool)
    (parts : List (List String)) (checked : ClosedParts doc yes no mode parts) :
    Closed doc yes no mode parts.flatten := by
  induction checked with
  | nil => exact closed_nil doc yes no mode
  | cons head _ ih =>
    intro name member
    rcases List.mem_append.mp member with first | remaining
    · exact head name first
    · exact ih name remaining

/-- Mode selection is a proved bridge to the same string membership facts;
it never materializes, searches or decides membership in a list of pairs. -/
theorem bad_at (doc : Sem.Ir.Doc) (yes no : List String)
    (trueClosed : Closed doc yes no true yes) (falseClosed : Closed doc yes no false no)
    (n : Nat) (mode : Bool) (name : String)
    (inside : (names yes no mode).contains name = true) :
    Sem.classTypeAt doc n mode name = false := by
  induction n generalizing mode name with
  | zero => rfl
  | succ n ih =>
    have closed : Closed doc yes no mode (names yes no mode) := by
      cases mode
      · exact falseClosed
      · exact trueClosed
    obtain ⟨nextMode, nextName, member, edge⟩ := closed name (List.contains_iff_mem.mp inside)
    cases result : Sem.classTypeAt doc (n + 1) mode name with
    | false => rfl
    | true =>
      have positive := edge n result
      rw [ih nextMode nextName member] at positive
      cases positive

private initialize witnesses : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr
private initialize closures : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr
private initialize negatives : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def closedInput (query : Expr) : MetaM Unit := do
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then throwError "tv.class.type.open"

private def nameSource (source : Expr) : MetaM Source.Node := do
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.class.type.source"
  return node

private def literalMode (mode : Expr) : MetaM Bool := do
  if mode.isConstOf ``Bool.true then return true
  if mode.isConstOf ``Bool.false then return false
  throwError "tv.class.type.mode"

private def literalName (name : Expr) : MetaM Unit := do
  let .lit (.strVal _) := name | throwError "tv.class.type.name"

private def witnessKey (doc yes no mode name : Expr) : MetaM Expr :=
  mkAppM ``Witness #[doc, yes, no, mode, name]

private def closureKey (doc yes no mode source : Expr) : MetaM Expr :=
  mkAppM ``Closed #[doc, yes, no, mode, source]

private def negativeKey (doc mode name : Expr) : MetaM Expr :=
  mkAppM ``Sem.classTypeAt #[doc, mkNatLit 0, mode, name]

def get (doc mode name : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? negatives (← negativeKey doc mode name)
    | throwError "tv.class.type.unprepared"
  return proof

private def getWitness (doc yes no mode name : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? witnesses (← witnessKey doc yes no mode name)
    | throwError "tv.class.type.member.unprepared"
  return proof

def getClosed (doc yes no mode source : Expr) : MetaM Expr := do
  let some proof ← ClosedMetadata.find? closures (← closureKey doc yes no mode source)
    | throwError "tv.class.type.closed.unprepared"
  return proof

/-- Supply one kernel-checked necessary edge, from one selected record or
explicit prepared variant metadata. Membership is always a named fact. -/
def prepareMember (doc yes no mode name nextMode nextName dependency : Expr) : MetaM Expr := do
  for input in [doc, yes, no, mode, name, nextMode, nextName, dependency] do closedInput input
  discard <| nameSource yes
  discard <| nameSource no
  discard <| Source.get (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  discard <| literalMode mode
  literalName name
  let next ← literalMode nextMode
  literalName nextName
  let expected ← mkAppM ``Dependency #[doc, mode, name, nextMode, nextName]
  unless ← isDefEq (← inferType dependency) expected do throwError "tv.class.type.dependency"
  let inside ← SourceContains.get (if next then yes else no) nextName
  unless inside.value do throwError "tv.class.type.escape"
  let query ← witnessKey doc yes no mode name
  if let some proof ← ClosedMetadata.find? witnesses query then return proof
  let proof ← DocumentFacts.proof (← mkAppM ``witness
    #[doc, yes, no, mode, name, nextMode, nextName, inside.equation, dependency])
  ClosedMetadata.remember witnesses query proof
  return proof

/-- Read at most one source node. A join cannot discover or prepare any
child, and a leaf cannot discover or prepare its members' dependencies. -/
def prepareClosed (doc yes no mode source : Expr) : MetaM Expr := do
  for input in [doc, yes, no, mode, source] do closedInput input
  discard <| nameSource yes
  discard <| nameSource no
  discard <| literalMode mode
  let node ← nameSource source
  let query ← closureKey doc yes no mode source
  if let some proof ← ClosedMetadata.find? closures query then return proof
  let checked ← match node.shape with
    | .leaf items =>
      let mut rest ← mkListLit (mkConst ``String) []
      let mut proof ← mkAppM ``closed_nil #[doc, yes, no, mode]
      for item in items.toList.reverse do
        let name ← withTransparency .all <| whnf item
        literalName name
        let head ← getWitness doc yes no mode name
        proof ← DocumentFacts.proof (← mkAppM ``closed_cons
          #[doc, yes, no, mode, item, rest, head, proof])
        rest ← mkAppM ``List.cons #[item, rest]
      pure proof
    | .link child => getClosed doc yes no mode child
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
      let mut parts ← mkListLit partType []
      let mut checked := mkAppN (mkConst ``ClosedParts.nil) #[doc, yes, no, mode]
      for child in children.toList.reverse do
        checked ← mkAppM ``ClosedParts.cons #[← getClosed doc yes no mode child, checked]
        parts ← mkAppM ``List.cons #[child, parts]
      mkAppM ``closed_flatten #[doc, yes, no, mode, parts, checked]
  let fn ← withLocalDeclD `source (← inferType source) fun source => do
    mkLambdaFVars #[source] (← closureKey doc yes no mode source)
  let transported ← mkEqMP (← mkEqSymm (← mkCongrArg fn node.equation)) checked
  let proof ← DocumentFacts.proof (mkExpectedPropHint transported query)
  ClosedMetadata.remember closures query proof
  return proof

/-- Publish the all-fuel fact from two named closures and one named member.
The document's size and the component's member count are never evaluated. -/
def prepareNegative (doc yes no mode name : Expr) : MetaM Expr := do
  for input in [doc, yes, no, mode, name] do closedInput input
  discard <| nameSource yes
  discard <| nameSource no
  discard <| Source.get (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let value ← literalMode mode
  literalName name
  let trueClosed ← getClosed doc yes no (toExpr true) yes
  let falseClosed ← getClosed doc yes no (toExpr false) no
  let inside ← SourceContains.get (if value then yes else no) name
  unless inside.value do throwError "tv.class.type.outside"
  let proof ← withLocalDeclD `fuel (mkConst ``Nat) fun fuel => do
    mkLambdaFVars #[fuel] (← mkAppM ``bad_at
      #[doc, yes, no, trueClosed, falseClosed, fuel, mode, name, inside.equation])
  let proof ← DocumentFacts.proof proof
  ClosedMetadata.remember negatives (← negativeKey doc mode name) proof
  return proof

/-- A stable result above an explicit dependency depth. -/
def Complete (doc : Sem.Ir.Doc) (mode : Bool) (name : String) (steps : Nat)
    (value : Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → Sem.classTypeAt doc fuel mode name = value

structure Fact where
  steps : Nat
  value : Bool
  complete : Expr

private initialize completions : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

theorem complete_negative (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (checked : ∀ fuel, Sem.classTypeAt doc fuel mode name = false) :
    Complete doc mode name 0 false := by intro fuel _; exact checked fuel

/-- All-fuel negative closures also serve as zero-depth child completions. -/
def getComplete (doc mode name : Expr) : MetaM Fact := do
  let key ← negativeKey doc mode name
  if let some proof ← ClosedMetadata.find? negatives key then
    let complete ← DocumentFacts.proof (← mkAppM ``complete_negative #[doc, mode, name, proof])
    return {steps := 0, value := false, complete}
  let some fact ← ClosedMetadata.find? completions key | throwError "tv.class.type.unprepared"
  return fact

def publish (doc mode name : Expr) (steps : Nat) (value : Bool) (proof : Expr) : MetaM Fact := do
  for input in [doc, mode, name, proof] do closedInput input
  discard <| literalMode mode
  literalName name
  let count ← Source.get (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  unless steps ≤ count.size + 1 do throwError "tv.class.type.bound"
  let expected ← mkAppM ``Complete #[doc, mode, name, mkNatLit steps, toExpr value]
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof expected)
  let fact := {steps, value, complete := proof}
  ClosedMetadata.remember completions (← negativeKey doc mode name) fact
  return fact

/-- Consume the named bound; never reduce the document's fuel expression. -/
def equationAt (doc fuel mode name : Expr) : MetaM (Expr × Expr) := do
  let fact ← getComplete doc mode name
  let bound ← PreparedClassFuel.bound doc fact.steps fuel
  return (toExpr fact.value, ← DocumentFacts.proof (mkAppN fact.complete #[fuel, bound]))

private def elabInputs (doc yes no mode : Syntax) : Elab.Term.TermElabM (Expr × Expr × Expr × Expr) := do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
  let strings := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
  let yes ← Elab.Term.elabTermEnsuringType yes strings
  let no ← Elab.Term.elabTermEnsuringType no strings
  let mode ← Elab.Term.elabTermEnsuringType mode (mkConst ``Bool)
  Elab.Term.synthesizeSyntheticMVarsNoPostponing
  return (← instantiateMVars doc, ← instantiateMVars yes,
    ← instantiateMVars no, ← instantiateMVars mode)

elab "achates_tv_class_type_closed " doc:term:max yes:term:max no:term:max mode:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, yes, no, mode) ← elabInputs doc yes no mode
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareClosed doc yes no mode (← instantiateMVars source)

elab "achates_tv_class_type_bad " doc:term:max yes:term:max no:term:max mode:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, yes, no, mode) ← elabInputs doc yes no mode
    discard <| prepareNegative doc yes no mode (mkStrLit name.getString)

end AchatesProof.Tv.PreparedClassType
