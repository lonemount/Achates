import AchatesProof.Tv.SourceRows

/-! A checked head/tail decomposition without reducing a flattened prefix.
Every command uses at most one node's immediate children. Its tail is another
bounded source node, whose own head is prepared by a subsequent command. -/
namespace AchatesProof.Tv.SourceUncons
open Lean Meta

theorem flatten_prefix_cons (before : List (List String)) (part : List String)
    (after : List (List String)) (name : String) (tail : List String)
    (empty : SourceRows.Empty before) (head : part = name :: tail) :
    (before ++ part :: after).flatten = name :: (tail :: after).flatten := by
  rw [List.flatten_append, SourceRows.flatten_empty before empty, List.nil_append,
    List.flatten_cons, head, List.cons_append, List.flatten_cons]

structure Fact where
  headTail : Option (Expr × Expr)
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

def get (source : Expr) : CoreM Fact := do
  let some fact ← ClosedMetadata.find? facts source | throwError "tv.uncons.unprepared"
  return fact

def ready (source : Expr) : CoreM Bool :=
  return (← ClosedMetadata.find? facts source).isSome

/-- The first nonempty immediate child is known from the source lengths. -/
def firstChild? (source : Expr) : CoreM (Option Expr) := do
  let node ← Source.get source
  if node.size == 0 then return none
  match node.shape with
  | .leaf _ => return none
  | .link child => return some child
  | .join children =>
    for child in children do
      if (← Source.get child).size != 0 then return some child
    throwError "tv.uncons.length"

private def emptyFact (source : Expr) (node : Source.Node) : MetaM Fact := do
  unless node.element == mkConst ``String && node.size == 0 do
    throwError "tv.uncons.nonempty"
  let zero ← DocumentFacts.proof (mkExpectedPropHint node.lengthEquation
    (← mkEq (← mkAppM ``List.length #[source]) (mkNatLit 0)))
  let equation ← DocumentFacts.proof (← mkAppM ``List.eq_nil_of_length_eq_zero #[zero])
  return {headTail := none, equation}

private def emptyParts (parts : Array Expr) : MetaM (Expr × Expr) := do
  let string := mkConst ``String
  let listType := mkApp (mkConst ``List [Level.zero]) string
  let mut values ← mkListLit listType []
  let mut checked := mkApp (mkConst ``SourceRows.Empty.nil) string
  for part in parts.toList.reverse do
    let fact ← emptyFact part (← Source.get part)
    values ← mkAppM ``List.cons #[part, values]
    checked ← mkAppM ``SourceRows.Empty.cons #[fact.equation, checked]
  return (values, checked)

def prepare (source : Expr) : MetaM Fact := do
  if source.hasFVar || source.hasMVar || source.hasLooseBVars then throwError "tv.uncons.open"
  if let some fact ← ClosedMetadata.find? facts source then return fact
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.uncons.type"
  -- Empty flattened trees are decided by their already named length, with
  -- no descent through an arbitrary number of empty child lists.
  if node.size == 0 then
    let fact ← emptyFact source node
    ClosedMetadata.remember facts source fact
    return fact
  let fact ← match node.shape with
    | .link child => get child
    | .leaf entries =>
      if entries.isEmpty then do
        let equation ← DocumentFacts.equation node.body (← mkListLit (mkConst ``String) [])
        pure {headTail := none, equation}
      else do
        let head ← withTransparency .all <| whnf entries[0]!
        let .lit (.strVal _) := head | throwError "tv.uncons.head"
        let tail ← DocumentFacts.namedValue
          (← mkListLit (mkConst ``String) (entries.extract 1 entries.size).toList)
        discard <| Source.prepare tail
        let equation ← DocumentFacts.equation node.body (← mkAppM ``List.cons #[head, tail])
        pure {headTail := some (head, tail), equation}
    | .join children => do
      let some child ← firstChild? source | throwError "tv.uncons.length"
      let some i := children.toList.idxOf? child | throwError "tv.uncons.child"
      let fact ← get child
      let some (head, childTail) := fact.headTail | throwError "tv.uncons.child"
      let (before, empties) ← emptyParts (children.extract 0 i)
      let listType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
      let after ← mkListLit listType (children.extract (i + 1) children.size).toList
      let tailParts ← mkAppM ``List.cons #[childTail, after]
      let tail ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[tailParts])
      discard <| Source.prepare tail
      let proof ← mkAppM ``flatten_prefix_cons
        #[before, child, after, head, childTail, empties, fact.equation]
      let type ← mkEq node.body (← mkAppM ``List.cons #[head, tail])
      let equation ← DocumentFacts.proof (mkExpectedPropHint proof type)
      pure {headTail := some (head, tail), equation}
  let equation ← DocumentFacts.proof (← mkEqTrans node.equation fact.equation)
  let fact := {fact with equation}
  ClosedMetadata.remember facts source fact
  return fact

elab "achates_tv_uncons " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source)

end AchatesProof.Tv.SourceUncons
