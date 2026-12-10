import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.SourceRows

/-! Tag predicates consume named membership over ancestor and variant trees.
All commands read one record, bounded leaf or immediate children. Character
keys are canonical literals, never independently allocated equal aliases. -/
namespace AchatesProof.Tv.PreparedTags
open Lean Meta
open ClassFacts

def charPredicate (key candidate : List Char) : Bool := key == candidate

def exactPredicate (chars : List Char) (row : TagRow) : Bool :=
  !row.parents.contains chars || row.name == chars

def nodePredicate (chars : List Char) (variants : List (List Char)) (row : TagRow) : Bool :=
  !row.parents.contains chars || row.marked || variants.contains row.name

def nameRow (name : String) : List (List Char) := [name.toList]

theorem flatMap_names (names : List String) :
    names.flatMap nameRow = names.map String.toList := by
  induction names with
  | nil => rfl
  | cons head tail ih => simp only [List.flatMap_cons, nameRow, List.singleton_append,
      List.map_cons, ih]

theorem exact_of_any (chars : List Char) (row : TagRow) (parents : List (List Char))
    (below : Bool) (projected : row.parents = parents)
    (inside : parents.any (charPredicate chars) = below) :
    exactPredicate chars row = (!below || row.name == chars) := by
  have member : row.parents.contains chars = below := by
    rw [projected, List.contains_eq_any_beq]
    exact inside
  simp only [exactPredicate, member]

theorem node_of_any (chars : List Char) (variants : List (List Char)) (row : TagRow)
    (parents : List (List Char)) (name : List Char) (below member : Bool)
    (projected : row.parents = parents) (encoded : row.name = name)
    (inside : parents.any (charPredicate chars) = below)
    (listed : variants.any (charPredicate name) = member) :
    nodePredicate chars variants row = (!below || row.marked || member) := by
  have parent : row.parents.contains chars = below := by
    rw [projected, List.contains_eq_any_beq]
    exact inside
  have variant : variants.contains row.name = member := by
    rw [encoded, List.contains_eq_any_beq]
    exact listed
  simp only [nodePredicate, parent, variant]

structure NamesFact where
  value : Expr
  equation : Expr

private initialize namesFacts : EnvExtension (ClosedMetadata.Cache NamesFact) ←
  ClosedMetadata.register NamesFact

private def closedInput (input : Expr) : MetaM Unit := do
  if input.hasFVar || input.hasMVar || input.hasLooseBVars then throwError "tv.tag.open"

/-- Reify one name by character values. Reducing two character lists can
retain distinct proof fields inside Char; those are not stable cache keys. -/
private def characterLiteral (input : Expr) : MetaM Expr := do
  let mut rest := input
  let mut chars : Array Char := #[]
  repeat
    rest ← withTransparency .all <| whnf rest
    if rest.isAppOfArity ``List.nil 1 then return toExpr chars.toList
    unless rest.isAppOfArity ``List.cons 3 do throwError "tv.tag.characters"
    let code ← withTransparency .all <| whnf (← mkAppM ``Char.toNat #[rest.getAppArgs[1]!])
    let some n := code.rawNatLit? | throwError "tv.tag.characters"
    chars := chars.push (Char.ofNat n)
    rest := rest.getAppArgs[2]!

/-- This reads one name's characters, never a list of names. Both the
emitter's commands and TotalReader use the same literal representation. -/
def characters (name : Expr) : MetaM (Expr × Expr) := do
  closedInput name
  let query ← mkAppM ``String.toList #[name]
  let chars ← characterLiteral query
  return (chars, ← DocumentFacts.equation query chars)

def getNames (source : Expr) : MetaM NamesFact := do
  let some fact ← ClosedMetadata.find? namesFacts source | throwError "tv.tag.names.unprepared"
  return fact

def prepareName (name : Expr) : MetaM Unit := do
  closedInput name
  let .lit (.strVal _) := name | throwError "tv.tag.name"
  discard <| SourceRows.prepareRecord name (mkConst ``nameRow)

def prepareNames (source : Expr) : MetaM NamesFact := do
  closedInput source
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.tag.names.type"
  if let some fact ← ClosedMetadata.find? namesFacts source then return fact
  let rows ← SourceRows.prepare source (mkConst ``nameRow)
  let equation ← DocumentFacts.proof (← mkEqTrans
    (← mkEqSymm (← mkAppM ``flatMap_names #[source])) rows.equation)
  let fact := {value := rows.value, equation}
  ClosedMetadata.remember namesFacts source fact
  return fact

/-- A leaf's singleton encodings are bounded by its own names; a parent
requires the corresponding membership facts for its immediate children. -/
def prepareNamesContains (source target : Expr) : MetaM SourceAny.Fact := do
  closedInput source
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.tag.names.type"
  let mapped ← getNames source
  let (chars, _) ← characters target
  let predicate := mkApp (mkConst ``charPredicate) chars
  if let .leaf items := node.shape then
    for item in items do
      let row ← SourceRows.record item (mkConst ``nameRow)
      discard <| SourceAny.prepare row.value predicate
  SourceAny.prepare mapped.value predicate

/-- The name mapping adds exactly one singleton and one predecessor join.
Only that singleton is checked here; predecessor membership must be named. -/
def prepareAncestors (doc name target : Expr) : MetaM SourceAny.Fact := do
  for input in [doc, name, target] do closedInput input
  let mapped ← PreparedClassNames.get doc name
  let node ← Source.get mapped.names
  let (chars, _) ← characters target
  let predicate := mkApp (mkConst ``charPredicate) chars
  match node.shape with
  | .leaf items =>
    unless items.isEmpty do throwError "tv.tag.ancestors.form"
  | .join children =>
    unless children.size == 2 do throwError "tv.tag.ancestors.form"
    let singleton ← Source.get children[0]!
    unless singleton.size == 1 do throwError "tv.tag.ancestors.form"
    unless singleton.shape matches .leaf _ do throwError "tv.tag.ancestors.form"
    discard <| SourceAny.prepare children[0]! predicate
  | .link _ => throwError "tv.tag.ancestors.form"
  SourceAny.prepare mapped.names predicate

/-- Open just the generated row constructor. In particular, whnf on a
parents projection would unfold its list tree; its field is retained here. -/
private def rowFields (row : Expr) : MetaM (Array Expr) := do
  let body ← if let .const name levels := row.consumeMData then do
      let .defnInfo info ← getConstInfo name | throwError "tv.tag.row"
      pure (info.value.instantiateLevelParams info.levelParams levels).consumeMData
    else pure row.consumeMData
  unless body.isAppOfArity ``TagRow.mk 3 do throwError "tv.tag.row"
  return body.getAppArgs

private def readRow (query : Expr) : MetaM (Expr × Expr) := do
  let args := query.getAppArgs
  let node := query.isAppOfArity ``nodePredicate 3
  unless node || query.isAppOfArity ``exactPredicate 2 do throwError "tv.tag.predicate"
  let chars := args[0]!
  let row := args[if node then 2 else 1]!
  let fields ← rowFields row
  let parents := fields[2]!
  let projected ← DocumentFacts.equation (← mkAppM ``TagRow.parents #[row]) parents
  let below ← SourceAny.get parents (mkApp (mkConst ``charPredicate) chars)
  let step ← if node then do
      let name ← characterLiteral fields[0]!
      let member ← SourceAny.get args[1]! (mkApp (mkConst ``charPredicate) name)
      let encoded ← DocumentFacts.equation (← mkAppM ``TagRow.name #[row]) name
      mkAppM ``node_of_any #[chars, args[1]!, row, parents, name, toExpr below.value,
        toExpr member.value, projected, encoded, below.equation, member.equation]
    else
      mkAppM ``exact_of_any #[chars, row, parents, toExpr below.value, projected, below.equation]
  let rhs := (← inferType step).getAppArgs[2]!
  let value ← withTransparency .all <| Meta.reduce rhs
  unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do throwError "tv.tag.result"
  return (value, ← DocumentFacts.proof (← mkEqTrans step (← DocumentFacts.equation rhs value)))

def predicate (target : Expr) (variants : Option Expr := none) : MetaM Expr := do
  let (chars, _) ← characters target
  return match variants with
    | none => mkApp (mkConst ``exactPredicate) chars
    | some variants => mkAppN (mkConst ``nodePredicate) #[chars, variants]

def preparePredicate (doc source target : Expr) (names : Option Expr := none) : MetaM SourcePredicate.Fact := do
  for input in [doc, source, target] do closedInput input
  let some rows := (← getTagRows doc source).rows | throwError "tv.tag.incomplete"
  let variants ← names.mapM fun names => return (← getNames names).value
  SourcePredicate.prepare rows (← predicate target variants) readRow

elab "achates_tv_tag_name " name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    prepareName (mkStrLit name.getString)

elab "achates_tv_tag_names " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareNames (← instantiateMVars source)

elab "achates_tv_tag_names_contains " source:term:max target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareNamesContains (← instantiateMVars source) (mkStrLit target.getString)

elab "achates_tv_tag_ancestors " doc:term:max name:str target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareAncestors (← instantiateMVars doc) (mkStrLit name.getString) (mkStrLit target.getString)

elab "achates_tv_tag_exact " doc:term:max source:term:max target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Class))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| preparePredicate (← instantiateMVars doc) (← instantiateMVars source)
      (mkStrLit target.getString)

elab "achates_tv_tag_node " doc:term:max source:term:max target:str names:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Class))
    let names ← Elab.Term.elabTermEnsuringType names
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| preparePredicate (← instantiateMVars doc) (← instantiateMVars source)
      (mkStrLit target.getString) (some (← instantiateMVars names))

end AchatesProof.Tv.PreparedTags
