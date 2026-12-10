import AchatesProof.Tv.SourceContains
import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.PreparedClassFuel
import AchatesProof.Tv.PreparedVariantMask

/-! Variant traversals are completed before use. One class consumes its named
child-list completion; child-list nodes consume bounded member/child facts.
Returned lists retain bounded source trees, including empty parts and duplicates. -/
namespace AchatesProof.Tv.PreparedVariants
open Lean Meta

def Complete (doc : Sem.Ir.Doc) (name : String) (steps : Nat)
    (result : Option (List String)) : Prop :=
  ∀ fuel, steps ≤ fuel → Sem.variants.go doc fuel name = result

def runChildren (doc : Sem.Ir.Doc) (fuel : Nat) (children : List String) :
    Option (List String) := (children.mapM (Sem.variants.go doc fuel)).map List.flatten

def Children (doc : Sem.Ir.Doc) (children : List String) (steps : Nat)
    (result : Option (List String)) : Prop :=
  ∀ fuel, steps ≤ fuel → runChildren doc fuel children = result

def appendResult (left right : Option (List String)) : Option (List String) := do
  let a ← left
  let b ← right
  return a ++ b

theorem append_some (left right : List String) :
    appendResult (some left) (some right) = some ([left, right].flatten) := by
  simp [appendResult]

theorem run_cons (doc : Sem.Ir.Doc) (fuel : Nat) (name : String) (rest : List String) :
    runChildren doc fuel (name :: rest) =
      appendResult (Sem.variants.go doc fuel name) (runChildren doc fuel rest) := by
  simp only [runChildren, List.mapM_cons]
  cases Sem.variants.go doc fuel name <;>
    cases rest.mapM (Sem.variants.go doc fuel) <;> rfl

theorem run_append (doc : Sem.Ir.Doc) (fuel : Nat) (left right : List String) :
    runChildren doc fuel (left ++ right) =
      appendResult (runChildren doc fuel left) (runChildren doc fuel right) := by
  simp only [runChildren, List.mapM_append]
  cases left.mapM (Sem.variants.go doc fuel) <;>
    cases right.mapM (Sem.variants.go doc fuel) <;> simp [appendResult]

theorem children_nil (doc : Sem.Ir.Doc) : Children doc [] 0 (some []) := by
  intro fuel _
  rfl

theorem children_cons (doc : Sem.Ir.Doc) (name : String) (rest : List String)
    (headSteps tailSteps : Nat) (head tail result : Option (List String))
    (first : Complete doc name headSteps head) (remaining : Children doc rest tailSteps tail)
    (joined : appendResult head tail = result) :
    Children doc (name :: rest) (max headSteps tailSteps) result := by
  intro fuel bound
  rw [run_cons, first fuel (by omega), remaining fuel (by omega), joined]

theorem children_append (doc : Sem.Ir.Doc) (left right : List String)
    (leftSteps rightSteps : Nat) (a b result : Option (List String))
    (first : Children doc left leftSteps a) (second : Children doc right rightSteps b)
    (joined : appendResult a b = result) :
    Children doc (left ++ right) (max leftSteps rightSteps) result := by
  intro fuel bound
  rw [run_append, first fuel (by omega), second fuel (by omega), joined]

/-- The join never enumerates a child's returned variants. -/
inductive ChildParts (doc : Sem.Ir.Doc) :
    List (List String) → Nat → Option (List String) → Prop where
  | nil : ChildParts doc [] 0 (some [])
  | cons {part : List String} {parts : List (List String)} {a b : Nat}
      {left right result : Option (List String)}
      (head : Children doc part a left) (tail : ChildParts doc parts b right)
      (joined : appendResult left right = result) :
      ChildParts doc (part :: parts) (max a b) result

theorem children_flatten (doc : Sem.Ir.Doc) (parts : List (List String))
    (steps : Nat) (result : Option (List String)) (checked : ChildParts doc parts steps result) :
    Children doc parts.flatten steps result := by
  induction checked with
  | nil => exact children_nil doc
  | cons head _ joined ih => exact children_append doc _ _ _ _ _ _ _ head ih joined

theorem complete_missing (doc : Sem.Ir.Doc) (name : String)
    (selected : Sem.findClass doc name = none) : Complete doc name 1 none := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simp [Sem.variants.go, selected]

theorem complete_leaf (doc : Sem.Ir.Doc) (name : String) (c : Sem.Ir.Class)
    (result : Option (List String)) (selected : Sem.findClass doc name = some c)
    (leaf : c.sealed = none)
    (value : (if c.kind == "final" then some [name] else none) = result) :
    Complete doc name 1 result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simpa [Sem.variants.go, selected, leaf] using value

theorem complete_node (doc : Sem.Ir.Doc) (name : String) (c : Sem.Ir.Class)
    (children : List String) (steps : Nat) (result : Option (List String))
    (selected : Sem.findClass doc name = some c) (node : c.sealed = some children)
    (done : Children doc children steps result) : Complete doc name (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n =>
    have finished := done n (by omega)
    simp only [runChildren] at finished
    simp only [Sem.variants.go, selected, node, bind, Option.bind_some]
    cases outcome : children.mapM (Sem.variants.go doc n) <;> simpa [outcome] using finished

theorem variants_of_complete (doc : Sem.Ir.Doc) (name : String) (steps count : Nat)
    (result : Option (List String)) (done : Complete doc name steps result)
    (length : doc.classes.length = count) (bound : steps ≤ count + 1) :
    Sem.variants doc name = result := by
  unfold Sem.variants
  rw [length]
  exact done _ bound

structure Fact where
  steps : Nat
  value : Expr
  complete : Expr
  equation : Expr

structure ChildFact where
  steps : Nat
  value : Expr
  complete : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact
private initialize children : EnvExtension (ClosedMetadata.Cache ChildFact) ←
  ClosedMetadata.register ChildFact
private initialize permits : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def key (doc name : Expr) : MetaM Expr := mkAppM ``Sem.variants #[doc, name]
private def childKey (doc source : Expr) : MetaM Expr :=
  mkAppM ``runChildren #[doc, mkNatLit 0, source]

private def permitKey (doc name : Expr) (position : Nat) : Expr :=
  mkAppN (mkConst ``Sem.variants.go) #[doc, mkNatLit position, name]

private def permitAt (doc name : Expr) (position : Nat) : MetaM Expr := do
  let some source ← ClosedMetadata.find? permits (permitKey doc name position)
    | throwError "tv.class.variants.permits.unprepared"
  return source

private def closedInputs (inputs : List Expr) : MetaM Unit := do
  if inputs.any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.variants.open"

def get (doc name : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← key doc name)
    | throwError "tv.class.variants.unprepared"
  return fact

/-- Read a completion at a literal or certified document bound. Zero-step
negative completions retain arbitrary symbolic fuel. -/
def equationAt (doc fuel name : Expr) : MetaM (Expr × Expr) := do
  let fact ← get doc name
  let bound ← PreparedClassFuel.bound doc fact.steps fuel
  return (fact.value, ← DocumentFacts.proof (mkAppN fact.complete #[fuel, bound]))

def getChildren (doc source : Expr) : MetaM ChildFact := do
  let some fact ← ClosedMetadata.find? children (← childKey doc source)
    | throwError "tv.class.variants.children.unprepared"
  return fact

/-- Concatenate two named returned source trees; do not weak-head-normalize
or copy either result list. Each new data definition names only two parts. -/
private def append (doc left right : Expr) : MetaM (Expr × Expr) := do
  if left.isAppOfArity ``Option.none 1 || right.isAppOfArity ``Option.none 1 then
    let value ← mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``String])]
    return (value, ← DocumentFacts.equation (← mkAppM ``appendResult #[left, right]) value)
  let value ← if left.isAppOfArity ``Option.some 2 && right.isAppOfArity ``Option.some 2 then do
      let a := left.appArg!
      let b := right.appArg!
      discard <| Source.get a
      discard <| Source.get b
      let parts ← mkListLit (← mkAppM ``List #[mkConst ``String]) [a, b]
      let value ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[parts])
      discard <| Source.prepare value
      if ← PreparedVariantMask.active doc then PreparedVariantMask.prepare doc value
      mkAppM ``Option.some #[value]
    else throwError "tv.class.variants.result"
  let expected ← mkEq (← mkAppM ``appendResult #[left, right]) value
  let equation ← DocumentFacts.proof (mkExpectedPropHint
    (← mkAppM ``append_some #[left.appArg!, right.appArg!]) expected)
  return (value, equation)

private def emptyChildren (doc : Expr) : MetaM ChildFact := do
  let list ← DocumentFacts.namedValue (← mkListLit (mkConst ``String) [])
  discard <| Source.prepare list
  if ← PreparedVariantMask.active doc then PreparedVariantMask.prepare doc list
  let value ← mkAppM ``Option.some #[list]
  let complete ← mkAppM ``children_nil #[doc]
  return {steps := 0, value, complete}

private def addChild (doc item rest : Expr) (head : Fact) (tail : ChildFact) :
    MetaM ChildFact := do
  let (value, joined) ← append doc head.value tail.value
  let steps := max head.steps tail.steps
  let proof ← mkAppM ``children_cons #[doc, item, rest, mkNatLit head.steps,
    mkNatLit tail.steps, head.value, tail.value, value, head.complete, tail.complete, joined]
  let expected ← mkAppM ``Children #[doc, ← mkAppM ``List.cons #[item, rest],
    mkNatLit steps, value]
  return {steps, value, complete := ← DocumentFacts.proof (mkExpectedPropHint proof expected)}

/-- Start at the exact list embedded in the writer's selected class record.
The option projection does not normalize its payload. -/
def beginPermits (doc name : Expr) : MetaM Unit := do
  closedInputs [doc, name]
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.lookup"
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[selected.value.appArg!]
  let sealedValue ← withTransparency .all <| whnf sealedQuery
  unless sealedValue.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.sealed"
  ClosedMetadata.remember permits (permitKey doc name 0) sealedValue.appArg!

private def permitCell (source child : Expr) : MetaM Expr := do
  let cell ← withTransparency .all <| whnf source
  unless cell.isAppOfArity ``List.cons 3 do throwError "tv.class.variants.permit.cons"
  let value ← withTransparency .all <| whnf cell.getAppArgs[1]!
  unless value == child do throwError "tv.class.variants.permit.name"
  return cell.appArg!

/-- A forward step opens one cell, including any lets at its head. -/
def visitPermit (doc name : Expr) (position : Nat) (child : Expr) : MetaM Unit := do
  let source ← permitAt doc name position
  let tail ← permitCell source child
  ClosedMetadata.remember permits (permitKey doc name (position + 1)) tail

private def savePermit (doc source : Expr) (fact : ChildFact) : MetaM Unit := do
  let expected ← mkAppM ``Children #[doc, source, mkNatLit fact.steps, fact.value]
  let complete ← DocumentFacts.proof (mkExpectedPropHint fact.complete expected)
  ClosedMetadata.remember children (← childKey doc source) {fact with complete := complete}

def endPermits (doc name : Expr) (position : Nat) : MetaM Unit := do
  let source ← permitAt doc name position
  let cell ← withTransparency .all <| whnf source
  unless cell.isAppOfArity ``List.nil 1 do throwError "tv.class.variants.permit.nil"
  savePermit doc source (← emptyChildren doc)

/-- A reverse step checks one cons and uses the two exact named results.
Its conclusion is on the writer's suffix, so publication needs no traversal. -/
def finishPermit (doc name : Expr) (position : Nat) (child : Expr) : MetaM Unit := do
  let source ← permitAt doc name position
  let tail ← permitAt doc name (position + 1)
  let recorded ← permitCell source child
  unless recorded == tail do throwError "tv.class.variants.permit.tail"
  let done ← addChild doc child tail (← get doc child) (← getChildren doc tail)
  savePermit doc source done

/-- One bounded child-source node. Missing class/child completions are refused,
even when an earlier negative child would make evaluation short-circuit. -/
def prepareChildren (doc source : Expr) : MetaM ChildFact := do
  closedInputs [doc, source]
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.class.variants.children.type"
  let query ← childKey doc source
  if let some fact ← ClosedMetadata.find? children query then return fact
  let initial ← emptyChildren doc
  let (steps, value, checked) ← match node.shape with
    | .leaf items =>
      let mut rest ← mkListLit (mkConst ``String) []
      let mut done := initial
      for item in items.toList.reverse do
        let name ← withTransparency .all <| whnf item
        let .lit (.strVal _) := name | throwError "tv.class.variants.children.name"
        done ← addChild doc item rest (← get doc name) done
        rest ← mkAppM ``List.cons #[item, rest]
      pure (done.steps, done.value, done.complete)
    | .link child =>
      let fact ← getChildren doc child
      pure (fact.steps, fact.value, fact.complete)
    | .join parts =>
      let strings ← mkAppM ``List #[mkConst ``String]
      let mut rest ← mkListLit strings []
      let mut value := initial.value
      let mut steps := 0
      let mut checked := mkAppN (mkConst ``ChildParts.nil) #[doc]
      for part in parts.toList.reverse do
        let head ← getChildren doc part
        let (result, joined) ← append doc head.value value
        let proof ← mkAppM ``ChildParts.cons #[head.complete, checked, joined]
        let next := max head.steps steps
        rest ← mkAppM ``List.cons #[part, rest]
        let expected ← mkAppM ``ChildParts #[doc, rest, mkNatLit next, result]
        checked ← DocumentFacts.proof (mkExpectedPropHint proof expected)
        value := result
        steps := next
      pure (steps, value, ← mkAppM ``children_flatten #[doc, rest, mkNatLit steps, value, checked])
  let fn ← withLocalDeclD `items (← inferType source) fun items => do
    mkLambdaFVars #[items] (← mkAppM ``Children #[doc, items, mkNatLit steps, value])
  let checked ← mkEqMP (← mkEqSymm (← mkCongrArg fn node.equation)) checked
  let fact := {steps, value, complete := ← DocumentFacts.proof checked}
  ClosedMetadata.remember children query fact
  return fact

def publish (doc name : Expr) (steps : Nat) (value complete : Expr) : MetaM Fact := do
  let count ← Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  unless steps ≤ count.size + 1 do throwError "tv.class.variants.bound"
  let complete ← DocumentFacts.proof complete
  let bound ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit steps,
    ← mkAppM ``HAdd.hAdd #[count.length, mkNatLit 1]])
  let equation ← DocumentFacts.proof (← mkAppM ``variants_of_complete #[doc, name,
    mkNatLit steps, count.length, value, complete, count.lengthEquation, bound])
  let fact := {steps, value, complete, equation}
  ClosedMetadata.remember facts (← key doc name) fact
  return fact

/-- One first-match class. A sealed record consumes its exact prepared
permitted-list source; it never discovers descendants or runs document fuel. -/
def prepare (doc name : Expr) : MetaM Fact := do
  closedInputs [doc, name]
  let .lit (.strVal _) := name | throwError "tv.class.variants.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.getStaged source
  let query ← key doc name
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  if selected.value.isAppOfArity ``Option.none 1 then
    let value ← mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``String])]
    return ← publish doc name 1 value (← mkAppM ``complete_missing #[doc, name, found])
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.lookup"
  let c := selected.value.appArg!
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
  let sealedValue ← withTransparency .all <| whnf sealedQuery
  let sealedEq ← DocumentFacts.equation sealedQuery sealedValue
  if sealedValue.isAppOfArity ``Option.none 1 then
    let finalQuery ← mkAppM ``BEq.beq #[← mkAppM ``Sem.Ir.Class.kind #[c], mkStrLit "final"]
    let final ← withTransparency .all <| Meta.reduce finalQuery
    let value ← if final.isConstOf ``Bool.true then do
        let names ← DocumentFacts.namedValue (← mkListLit (mkConst ``String) [name])
        discard <| Source.prepare names
        if ← PreparedVariantMask.active doc then PreparedVariantMask.prepare doc names
        mkAppM ``Option.some #[names]
      else if final.isConstOf ``Bool.false then
        mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``String])]
      else throwError "tv.class.variants.kind"
    -- The completion theorem's one-record branch expression, not the fuel traversal.
    let branch ← withLocalDeclD `b (mkConst ``Bool) fun b => do
      mkLambdaFVars #[b] (← mkAppM ``ite #[← mkEq b (toExpr true),
        ← mkAppM ``Option.some #[← mkListLit (mkConst ``String) [name]],
        ← mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``String])]])
    let checked ← DocumentFacts.equation (mkApp branch finalQuery) value
    let proof ← mkAppM ``complete_leaf #[doc, name, c, value, found, sealedEq, checked]
    return ← publish doc name 1 value proof
  unless sealedValue.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.sealed"
  let todo := sealedValue.appArg!
  let done ← getChildren doc todo
  publish doc name (done.steps + 1) done.value (← mkAppM ``complete_node
    #[doc, name, c, todo, mkNatLit done.steps, done.value, found, sealedEq, done.complete])

elab "achates_tv_variants_children " doc:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source (← mkAppM ``List #[mkConst ``String])
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareChildren (← instantiateMVars doc) (← instantiateMVars source)

elab "achates_tv_variants " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit name.getString)

private def elabDoc (doc : Syntax) : Elab.Term.TermElabM Expr := do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
  Elab.Term.synthesizeSyntheticMVarsNoPostponing
  instantiateMVars doc

elab "achates_tv_permits_begin " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    beginPermits (← elabDoc doc) (mkStrLit name.getString)

elab "achates_tv_permits_visit " doc:term:max name:str position:num child:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    visitPermit (← elabDoc doc) (mkStrLit name.getString) position.getNat (mkStrLit child.getString)

elab "achates_tv_permits_end " doc:term:max name:str position:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    endPermits (← elabDoc doc) (mkStrLit name.getString) position.getNat

elab "achates_tv_permits_finish " doc:term:max name:str position:num child:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    finishPermit (← elabDoc doc) (mkStrLit name.getString) position.getNat (mkStrLit child.getString)

private def values (result : Expr) : MetaM Expr := do
  unless result.isAppOfArity ``Option.some 2 do throwError "tv.class.variants.result"
  return result.appArg!

elab "achates_tv_variant_values% " doc:term:max name:str : term => do
  let done ← get (← elabDoc doc) (mkStrLit name.getString)
  values done.value

elab "achates_tv_permit_values% " doc:term:max name:str position:num : term => do
  let doc ← elabDoc doc
  let source ← permitAt doc (mkStrLit name.getString) position.getNat
  let done ← getChildren doc source
  values done.value

end AchatesProof.Tv.PreparedVariants
