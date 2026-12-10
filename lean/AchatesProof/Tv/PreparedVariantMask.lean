import AchatesProof.Tv.SourceOrder
import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.SourceContains

namespace Sem.Tv.VariantMask
open Sem.Ir
open AchatesProof.Tv.SourceOrder

def position (doc : Doc) (name : String) : Option Nat :=
  doc.classes.findIdx? fun c => c.name == name

def has (doc : Doc) (mask : Nat) (name : String) : Bool :=
  (position doc name).any mask.testBit

def indexed (doc : Doc) (names : List String) (mask : Nat) : Prop :=
  ∀ name, names.contains name = has doc mask name

theorem same_position (doc : Doc) (a b : String) (i : Nat)
    (left : position doc a = some i) (right : position doc b = some i) : a = b := by
  rw [position, List.findIdx?_eq_some_iff_getElem] at left right
  exact (eq_of_beq left.2.1).symm.trans (eq_of_beq right.2.1)

theorem index_hit {doc : Doc} (order : Ordered (singleKey Class.name) doc.classes)
    {c : Class} {i : Nat} (atIndex : point doc.classes i = some c) (name : String)
    (hit : (c.name == name) = true) : position doc name = some i := by
  rw [position, List.findIdx?_eq_some_iff_getElem]
  obtain ⟨valid, projected⟩ := List.getElem?_eq_some_iff.mp atIndex
  refine ⟨valid, ?_, ?_⟩
  · rw [projected]
    exact hit
  · intro j bound
    have earlier : j < doc.classes.length := by omega
    intro same
    have equal : singleKey Class.name doc.classes[j] = singleKey Class.name c := by
      simp [singleKey, eq_of_beq same, eq_of_beq hit]
    have before : point doc.classes j = some doc.classes[j] := List.getElem?_eq_getElem earlier
    have conflict := strict_at order before atIndex bound
    rw [equal] at conflict
    exact List.lt_irrefl _ conflict

theorem indexed_nil (doc : Doc) : indexed doc [] 0 := by
  intro query
  simp only [has]
  cases position doc query <;> simp

theorem indexed_single (doc : Doc) (name : String) (i : Nat) (atName : position doc name = some i) :
    indexed doc [name] (1 <<< i) := by
  intro query
  by_cases same : query = name
  · subst query
    simp [has, atName]
  · cases a : position doc query with
    | none => simp [has, a, same]
    | some j =>
      have ij : i ≠ j := fun h => same (same_position doc query name j a (h ▸ atName))
      have different : (query == name) = false := beq_eq_false_iff_ne.mpr same
      simp only [List.contains_cons, List.contains_nil, Bool.or_false, different, has, a,
        Option.any, Nat.testBit_shiftLeft]
      by_cases ordered : i ≤ j
      · have bit : Nat.testBit 1 (j - i) = false := by
          apply Bool.eq_false_iff.mpr
          intro h
          have := Nat.testBit_one_eq_true_iff_self_eq_zero.mp h
          omega
        simp [ordered, bit]
      · simp [ordered]

theorem has_or (doc : Doc) (a b : Nat) (query : String) :
    has doc (a ||| b) query = (has doc a query || has doc b query) := by
  simp only [has]
  cases position doc query <;> simp [Nat.testBit_or]

theorem has_and (doc : Doc) (a b : Nat) (query : String) :
    has doc (a &&& b) query = (has doc a query && has doc b query) := by
  simp only [has]
  cases position doc query <;> simp [Nat.testBit_and]

theorem indexed_append (doc : Doc) (left right : List String) (a b : Nat)
    (l : indexed doc left a) (r : indexed doc right b) :
    indexed doc (left ++ right) (a ||| b) := by
  intro query
  rw [List.contains_append, l query, r query, has_or]

theorem position_missing (doc : Doc) (name : String) (missing : findClass doc name = none) :
    position doc name = none := by
  rw [position, List.findIdx?_eq_none_iff]
  intro row member
  exact Bool.eq_false_iff.mpr (List.find?_eq_none.mp missing row member)

end Sem.Tv.VariantMask

namespace AchatesProof.Tv.PreparedVariantMask
open Lean Meta
open Sem.Tv.VariantMask (position has indexed)

private structure Position where
  rank : Option Nat
  equation : Expr

structure Mask where
  bits : Expr
  proof : Expr

private initialize enabled : EnvExtension (ClosedMetadata.Cache Unit) ← ClosedMetadata.register Unit
private initialize positions : EnvExtension (ClosedMetadata.Cache Position) ← ClosedMetadata.register Position
private initialize masks : EnvExtension (ClosedMetadata.Cache Mask) ← ClosedMetadata.register Mask

def active (doc : Expr) : CoreM Bool := return (← ClosedMetadata.find? enabled doc).isSome

private def classSource (doc : Expr) : MetaM Expr := mkAppM ``Sem.Ir.Doc.classes #[doc]

private def getPosition (doc name : Expr) : MetaM Position := do
  let some fact ← ClosedMetadata.find? positions (← mkAppM ``position #[doc, name])
    | throwError "tv.variant.mask.position.unprepared"
  return fact

def preparePosition (doc name : Expr) : MetaM Unit := do
  let key ← mkAppM ``position #[doc, name]
  if (← ClosedMetadata.find? positions key).isSome then return
  let .lit (.strVal text) := name | throwError "tv.variant.mask.name"
  let source ← classSource doc
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  let rank : Position ← if selected.value.isAppOfArity ``Option.none 1 then do
    let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
      (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
    let equation ← mkAppM ``Sem.Tv.VariantMask.position_missing #[doc, name, found]
    pure {rank := none, equation}
  else do
    let row ← SourceOrder.rankedClass source text
    let own := mkApp (mkConst ``Sem.Ir.Class.name) row.item
    let answer ← DocumentFacts.equation (← mkAppM ``BEq.beq #[own, name]) (toExpr true)
    let equation ← mkAppOptM ``Sem.Tv.VariantMask.index_hit
      #[some doc, some row.order, some row.item, some (mkNatLit row.position),
        some row.equation, some name, some answer]
    pure {rank := some row.position, equation}
  let equation ← DocumentFacts.proof rank.equation
  ClosedMetadata.remember positions key {rank with equation}

private def key (doc source : Expr) : MetaM Expr := mkAppM ``Prod.mk #[doc, source]

def get? (doc source : Expr) : MetaM (Option Mask) := do
  ClosedMetadata.find? masks (← key doc source)

def get (doc source : Expr) : MetaM Mask := do
  let some fact ← get? doc source | throwError "tv.variant.mask.unprepared"
  return fact

private theorem indexed_join (doc : Sem.Ir.Doc) (part : List String) (parts : List (List String))
    (left right : Nat) (head : indexed doc part left) (tail : indexed doc parts.flatten right) :
    indexed doc (part :: parts).flatten (left ||| right) :=
  Sem.Tv.VariantMask.indexed_append doc part parts.flatten left right head tail

def prepare (doc source : Expr) : MetaM Unit := do
  let query ← key doc source
  if (← ClosedMetadata.find? masks query).isSome then return
  let node ← Source.get source
  unless node.element.isConstOf ``String do throwError "tv.variant.mask.type"
  let nil ← mkAppM ``Sem.Tv.VariantMask.indexed_nil #[doc]
  let (bits, proof) ← match node.shape with
    | .link child => do
      let fact ← get doc child
      pure (fact.bits, fact.proof)
    | .leaf items =>
      match items.toList with
      | [] => pure (mkNatLit 0, nil)
      | [name] => do
        let name ← withTransparency .all <| whnf name
        let pos ← getPosition doc name
        let some rank := pos.rank | throwError "tv.variant.mask.position.absent"
        let proof ← mkAppM ``Sem.Tv.VariantMask.indexed_single #[doc, name, mkNatLit rank, pos.equation]
        pure (mkNatLit (1 <<< rank), proof)
      | _ => throwError "tv.variant.mask.leaf"
    | .join children => do
      let mut tail ← mkListLit (← inferType source) []
      let mut bits := mkNatLit 0
      let mut proof := nil
      for child in children.reverse do
        let fact ← get doc child
        proof ← mkAppM ``indexed_join #[doc, child, tail, fact.bits, bits, fact.proof, proof]
        let joined ← mkAppM ``Nat.lor #[fact.bits, bits]
        bits ← withTransparency .all <| Meta.reduce joined
        tail ← mkAppM ``List.cons #[child, tail]
      pure (bits, proof)
  let carried ← withLocalDeclD `values (← inferType source) fun values => do
    mkCongrArg (← mkLambdaFVars #[values] (← mkAppM ``indexed #[doc, values, bits])) node.equation
  let proof ← mkEqMP (← mkEqSymm carried) proof
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof (← mkAppM ``indexed #[doc, source, bits]))
  ClosedMetadata.remember masks query {bits, proof}

private theorem has_at (doc : Sem.Ir.Doc) (bits : Nat) (target : String) (rank : Option Nat)
    (atIndex : position doc target = rank) : has doc bits target = rank.any bits.testBit := by
  simp [has, atIndex]

def test (doc bits target : Expr) : MetaM (Bool × Expr) := do
  let pos ← getPosition doc target
  let rank := toExpr pos.rank
  let result ← mkAppM ``has_at #[doc, bits, target, rank, pos.equation]
  let rhs := (← inferType result).getAppArgs[2]!
  let value ← withTransparency .all <| whnf rhs
  unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
    throwError "tv.variant.mask.result"
  let equation ← DocumentFacts.proof (← mkEqTrans result (← DocumentFacts.equation rhs value))
  return (value.isConstOf ``Bool.true, equation)

def contains? (doc source target : Expr) : MetaM (Option SourceContains.Fact) := do
  let some mask ← get? doc source | return none
  let (value, answer) ← test doc mask.bits target
  let equation ← DocumentFacts.proof (← mkEqTrans (mkApp mask.proof target) answer)
  return some {value, equation}

private def elaborate (doc : Syntax) (act : Expr → MetaM Unit) : Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    act (← instantiateMVars doc)

elab "achates_tv_variant_masks " doc:term : command =>
  elaborate doc fun d => ClosedMetadata.remember enabled d ()

elab "achates_tv_class_position " doc:term:max name:str : command =>
  elaborate doc fun d => preparePosition d (mkStrLit name.getString)

end AchatesProof.Tv.PreparedVariantMask
