import AchatesProof.Tv.DocumentFacts
import AchatesExec.Sem

/-! Read the writer's list tree one bounded node per command. In particular,
never weak-head-normalize a flatten: doing so would walk its first child.
Prepared children are exact closed queries, not definitionally equal aliases.
The length certificate composes named child certificates without reducing them.
-/
namespace AchatesProof.Tv.Source
open Lean Meta

/-- The writer's fixed bound, not a parameter selected by a document. -/
def limit : Nat := 256

inductive Lengths {α : Type} : List (List α) → List Nat → Prop where
  | nil : Lengths [] []
  | cons {part : List α} {parts : List (List α)} {size : Nat} {sizes : List Nat}
      (head : part.length = size) (tail : Lengths parts sizes) :
      Lengths (part :: parts) (size :: sizes)

theorem length_flatten {α : Type} (parts : List (List α)) (sizes : List Nat)
    (checked : Lengths parts sizes) :
    parts.flatten.length = sizes.sum := by
  induction checked with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, List.length_append, List.sum_cons, head, ih]

theorem isEmpty_of_length {α : Type} (items : List α) (size : Nat) (empty : Bool)
    (length : items.length = size) (zero : (size == 0) = empty) :
    items.isEmpty = empty := by
  have shape : items.isEmpty = (items.length == 0) := by cases items <;> rfl
  rw [shape, length, zero]

inductive Shape where
  | leaf (items : Array Expr)
  | join (children : Array Expr)
  | link (child : Expr)
  deriving Inhabited

structure Node where
  element : Expr
  shape : Shape
  /-- One-step writer expression, retaining the child constants. -/
  body : Expr
  equation : Expr
  size : Nat
  length : Expr
  lengthEquation : Expr
  deriving Inhabited

private initialize nodes : EnvExtension (ClosedMetadata.Cache Node) ←
  ClosedMetadata.register Node

private initialize writerNodes : EnvExtension (ClosedMetadata.Cache Node) ←
  ClosedMetadata.register Node

def findWriter? (source : Expr) : CoreM (Option Node) :=
  ClosedMetadata.find? writerNodes source.consumeMData

private def closed (e : Expr) : Bool :=
  !e.hasFVar && !e.hasMVar && !e.hasLooseBVars

def find? (source : Expr) : CoreM (Option Node) :=
  ClosedMetadata.find? nodes source.consumeMData

/-- A reader never prepares missing children, nor expands an alias to find one. -/
def get (source : Expr) : CoreM Node := do
  let some node ← find? source | throwError "tv.source.unprepared"
  return node

/-- Preparation can consume a checked writer root before it is published
to the theorem readers. -/
def getStaged (source : Expr) : CoreM Node := do
  if let some node ← findWriter? source then return node
  get source

/-- Read emptiness from the already compositional length fact, without
weak-head-normalizing the first element of a possibly empty flatten tree. -/
def emptiness (source : Expr) : MetaM (Bool × Expr) := do
  let node ← get source
  let value := node.size == 0
  let zero ← DocumentFacts.equation (← mkAppM ``BEq.beq #[node.length, mkNatLit 0]) (toExpr value)
  let proof ← DocumentFacts.proof (← mkAppM ``isEmpty_of_length
    #[source, node.length, toExpr value, node.lengthEquation, zero])
  return (value, proof)

/-- Inspect the literal spine only, stopping at the fixed bound before taking
another element. Tail definitions, append and computed lists are refused. -/
private def literal (source : Expr) : MetaM (Array Expr) := do
  let mut rest := source.consumeMData
  let mut items := #[]
  let mut lets := 0
  repeat
    if let .letE _ _ value tail _ := rest then
      if lets == limit then throwError "tv.source.lets"
      lets := lets + 1
      rest := (tail.instantiate1 value).consumeMData
      continue
    if rest.isAppOfArity ``List.nil 1 then return items
    unless rest.isAppOfArity ``List.cons 3 do throwError "tv.source.form"
    if items.size == limit then throwError "tv.source.bound"
    items := items.push rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!.consumeMData
  return items

/-- Lean's long-list notation inserts local lets. Zeta-reduce just the head,
with a fixed cap, without unfolding a single named child or record. -/
private def headLets (source : Expr) : MetaM Expr := do
  let mut term := source.consumeMData
  let mut steps := 0
  repeat
    let .letE _ _ value tail _ := term | return term
    if steps == limit then throwError "tv.source.lets"
    steps := steps + 1
    term := (tail.instantiate1 value).consumeMData
  return term

/-- Open one writer definition only. No recursive delta/whnf is used here. -/
private def definition (source : Expr) : MetaM Expr := do
  let .const name levels := source.consumeMData | throwError "tv.source.form"
  let .defnInfo info ← getConstInfo name | throwError "tv.source.form"
  return (info.value.instantiateLevelParams info.levelParams levels).consumeMData

private def documentProjection (source : Expr) : Option (Expr × Nat) := do
  if let .proj ``Sem.Ir.Doc field doc := source then
    return (doc, field)
  for (name, field) in [(``Sem.Ir.Doc.methods, 0), (``Sem.Ir.Doc.classes, 1),
      (``Sem.Ir.Doc.constants, 2)] do
    if source.isAppOfArity name 1 then return (source.appArg!, field)
  none

private def constructorField (doc : Expr) (field : Nat) : MetaM Expr := do
  let body ← headLets (← definition doc)
  unless body.isAppOfArity ``Sem.Ir.Doc.mk 3 do throwError "tv.source.document"
  return body.getAppArgs[field]!.consumeMData

/-- Project a document constructor without reducing its lists. A record
update can inherit a field from one named writer constructor. -/
private def docField (doc : Expr) (field : Nat) : MetaM Expr := do
  let value ← constructorField doc field
  if let some (parent, inherited) := documentProjection value then
    unless inherited == field do throwError "tv.source.document"
    constructorField parent inherited
  else pure value

private def body (source : Expr) : MetaM Expr := do
  if source.isLet then return source
  if source.isAppOfArity ``List.nil 1 || source.isAppOfArity ``List.cons 3 ||
      source.isAppOfArity ``List.flatten 2 then return source
  if let some (doc, field) := documentProjection source then
    return ← docField doc field
  definition source

private def lengthQuery (source : Expr) : MetaM Expr :=
  mkAppM ``List.length #[source]

/-- Check one node, and name its one-step link and length. Every join requires
its immediate children to have been prepared by earlier commands. The command
does not enumerate their contents or construct an expanded document list. -/
private def checkNode (query : Expr) : MetaM Node := do
  unless closed query do throwError "tv.source.open"
  let type ← whnf (← inferType query)
  unless type.isAppOfArity ``List 1 do throwError "tv.source.type"
  let element := type.appArg!
  let term ← headLets (← body query)
  let (shape, size, length, lengthProof) ← if term.isAppOfArity ``List.flatten 2 then do
    let children ← literal term.appArg!
    let mut sizes := #[]
    let mut proofs := #[]
    let mut total := 0
    for child in children do
      let node ← get child
      sizes := sizes.push node.length
      proofs := proofs.push node.lengthEquation
      total := total + node.size
    let sizeList ← mkListLit (mkConst ``Nat) sizes.toList
    let partType := mkApp (mkConst ``List [Level.zero]) element
    let mut parts ← mkListLit partType []
    let mut counts ← mkListLit (mkConst ``Nat) []
    let mut checked := mkApp (mkConst ``Lengths.nil) element
    for i in (List.range children.size).reverse do
      checked ← mkAppM ``Lengths.cons #[proofs[i]!, checked]
      parts ← mkAppM ``List.cons #[children[i]!, parts]
      counts ← mkAppM ``List.cons #[sizes[i]!, counts]
    let flattened ← mkAppM ``length_flatten #[parts, counts, checked]
    let sum ← mkAppM ``List.sum #[sizeList]
    let length ← DocumentFacts.namedValue (mkNatLit total)
    let summed ← DocumentFacts.equation sum length
    let proof ← mkEqTrans flattened summed
    pure (Shape.join children, total, length, proof)
  else if term.isAppOfArity ``List.nil 1 || term.isAppOfArity ``List.cons 3 then do
    let items ← literal term
    let length ← DocumentFacts.namedValue (mkNatLit items.size)
    let proof ← DocumentFacts.equation (← lengthQuery term) length
    pure (Shape.leaf items, items.size, length, proof)
  else do
    let node ← get term
    pure (Shape.link term, node.size, node.length, node.lengthEquation)
  -- A staged writer node and an older reader may use different right sides
  -- for this projection. Key the checked one-step equation by its full type.
  let equation ← DocumentFacts.proof (mkExpectedPropHint (← mkEqRefl term) (← mkEq query term))
  let listType := mkApp (mkConst ``List [Level.zero]) element
  let congr ← withLocalDeclD `items listType fun items => do
    let fn ← mkLambdaFVars #[items] (← lengthQuery items)
    mkCongrArg fn equation
  let lengthEquation ← DocumentFacts.proof (← mkEqTrans congr lengthProof)
  return {element, shape, body := term, equation, size, length, lengthEquation}

def prepare (query : Expr) : MetaM Node := do
  let query := query.consumeMData
  if let some result ← find? query then return result
  let result ← match ← findWriter? query with
    | some staged => pure staged
    | none => checkNode query
  ClosedMetadata.remember nodes query result
  return result

/-- Stage a writer's field for point selection. Publishing the field to the
other document readers is independent of this command. -/
def prepareWriter (query : Expr) : MetaM Unit := do
  let query := query.consumeMData
  if (← findWriter? query).isSome then return
  let some (_, field) := documentProjection query | throwError "tv.source.document"
  unless field < 3 do throwError "tv.source.document"
  ClosedMetadata.remember writerNodes query (← checkNode query)

/-- Metadata leaves are written as a bounded flatten of inline row
lists. Prepare those literal children only. Named parts must have
their own preceding commands. -/
def prepareInlineChildren (source : Expr) : MetaM Unit := do
  let term ← headLets (← body source)
  if term.isAppOfArity ``List.flatten 2 then
    for child in ← literal term.appArg! do
      let child := child.consumeMData
      if child.isConst then continue
      let value ← headLets child
      let items ← literal value
      unless items.size ≤ 1 do throwError "tv.metadata.source.row"
      discard <| prepare child
  discard <| prepare source

/-- Name the evaluated output of ONE source record as bounded data nodes.
Only record-local producers use this constructor. A document/part producer
must instead combine its already named child outputs, never enumerate them.
Each generated definition still contains at most `limit` immediate entries. -/
def namedRecordList (element : Expr) (items : Array Expr) : MetaM Expr := do
  let listType := mkApp (mkConst ``List [Level.zero]) element
  let mut level := #[]
  for start in List.range (max 1 ((items.size + limit - 1) / limit)) do
    let literal ← mkListLit element (items.extract (start * limit) ((start + 1) * limit)).toList
    let leaf ← DocumentFacts.namedValue literal
    discard <| prepare leaf
    level := level.push leaf
  while level.size > 1 do
    let mut parents := #[]
    for start in List.range ((level.size + limit - 1) / limit) do
      let children ← mkListLit listType (level.extract (start * limit) ((start + 1) * limit)).toList
      let parent ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[children])
      discard <| prepare parent
      parents := parents.push parent
    level := parents
  return level[0]!

/-- Explicit bottom-up schedule; one invocation has its own default budget. -/
elab "achates_tv_source " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let query ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars query)

elab "achates_tv_writer_source " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let query ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareWriter (← instantiateMVars query)

/-- Resolve an emitted IR reference relative to the named document. The
literal selector keeps references compatible with model namespace relocation. -/
elab "achates_tv_ir% " doc:ident selector:str : term => do
  let doc := (← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)).consumeMData
  let .const name _ := doc | throwError "tv.source.document.name"
  match selector.getString with
  | "doc" => return doc
  | "methods" => return mkApp (mkConst ``Sem.Ir.Doc.methods) doc
  | "classes" => return mkApp (mkConst ``Sem.Ir.Doc.classes) doc
  | "constants" => return mkApp (mkConst ``Sem.Ir.Doc.constants) doc
  | field =>
    let sibling := Name.str name.getPrefix field
    discard <| getConstInfo sibling
    return mkConst sibling

end AchatesProof.Tv.Source
