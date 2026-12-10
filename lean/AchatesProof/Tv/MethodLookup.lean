import AchatesExec.Sem
import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.SourceSelect

/-! The document's method index is read once. Each selection equation has a
named standard proof over a named list, a position and reduction facts. -/
namespace AchatesProof.Tv.MethodLookup
open Lean Meta

/-- First-match selection, including documents with duplicate ids. The
position and the two reduction facts replace a chain carrying list tails. -/
theorem find_at (records : List Sem.Ir.MethodRecord) (id : String) (k : Nat)
    (record : Sem.Ir.MethodRecord) (located : records[k]? = some record)
    (before : (records.take k).all (fun r => r.id != id) = true)
    (same : record.id = id) : records.find? (fun r => r.id == id) = some record := by
  induction k generalizing records with
  | zero =>
    cases records with
    | nil => simp at located
    | cons head rest =>
      simp only [List.getElem?_cons_zero, Option.some.injEq] at located
      subst head
      simp [same]
  | succ k ih =>
    cases records with
    | nil => simp at located
    | cons head rest =>
      simp only [List.take_succ_cons, List.all_cons, Bool.and_eq_true] at before
      simp only [List.getElem?_cons_succ] at located
      have different : (head.id == id) = false := by simpa using before.1
      simp only [List.find?, different]

      exact ih rest located before.2

theorem find_at_index (doc : Sem.Ir.Doc) (id : String) (records : List Sem.Ir.MethodRecord)
    (k : Nat) (record : Sem.Ir.MethodRecord) (indexed : doc.methods = records)
    (located : records[k]? = some record)
    (before : (records.take k).all (fun r => r.id != id) = true)
    (same : record.id = id) : Sem.findMethod doc id = some record := by
  unfold Sem.findMethod
  rw [indexed]
  exact find_at records id k record located before same

theorem find_absent_index (doc : Sem.Ir.Doc) (id : String) (records : List Sem.Ir.MethodRecord)
    (indexed : doc.methods = records) (absent : records.all (fun r => r.id != id) = true) :
    Sem.findMethod doc id = none := by
  unfold Sem.findMethod
  rw [indexed, List.find?_eq_none]
  intro record member
  have different := List.all_eq_true.mp absent record member
  simpa using different

/-- Character-list equality gives the exact same String comparison,
without repeatedly constructing UTF-8 byte arrays in closed reductions. -/
theorem ofList_bne (a b : List Char) : (String.ofList a != String.ofList b) = (a != b) := by
  apply Bool.eq_iff_iff.mpr
  simp only [bne_iff_ne, ne_eq]
  constructor
  · intro h same
    exact h (congrArg String.ofList same)
  · intro h same
    exact h (String.ofList_injective same)

theorem before_ids (records : List Sem.Ir.MethodRecord) (ids : List (List Char))
    (id : String) (chars : List Char) (k : Nat)
    (indexed : records.map (·.id) = ids.map String.ofList)
    (encoding : id = String.ofList chars)
    (different : (ids.take k).all (fun s => s != chars) = true) :
    (records.take k).all (fun r => r.id != id) = true := by
  have converted : ((ids.map String.ofList).take k).all (fun s => s != id) = true := by
    rw [← List.map_take,List.all_map,encoding]
    simpa only [Function.comp_def,ofList_bne] using different
  rw [← indexed,← List.map_take,List.all_map] at converted
  exact converted

theorem absent_ids (records : List Sem.Ir.MethodRecord) (ids : List (List Char))
    (id : String) (chars : List Char)
    (indexed : records.map (·.id) = ids.map String.ofList)
    (encoding : id = String.ofList chars)
    (different : ids.all (fun s => s != chars) = true) :
    records.all (fun r => r.id != id) = true := by
  have converted : (ids.map String.ofList).all (fun s => s != id) = true := by
    rw [List.all_map,encoding]
    simpa only [Function.comp_def,ofList_bne] using different
  rw [← indexed,List.all_map] at converted
  exact converted

private def idCharacters (text : String) : Expr := toExpr text.toList

private structure Index where
  records : Array (String × Expr) := #[]
  list : Expr := default
  positions : Std.HashMap String Nat := {}
  ids : Expr := default
  idEquation : Expr := default
  encoded : Array Expr := #[]
  equation : Expr := default

private initialize indices : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

private def closed (term : Expr) : Bool :=
  !term.hasFVar && !term.hasMVar && !term.hasLooseBVars

private def index (doc : Expr) : MetaM Index := do
  if let some value ← ClosedMetadata.find? indices doc then return value
  let query ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let mut rest ← withTransparency .all <| whnf query
  let mut records := #[]
  let list := rest
  let mut positions := {}
  repeat
    rest ← withTransparency .all <| whnf rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid method index"
    let record := rest.getAppArgs[1]!
    let .lit (.strVal id) ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.MethodRecord.id #[record])
      | throwError "nonliteral method id"
    unless positions.contains id do positions := positions.insert id records.size
    records := records.push (id,record)
    rest := rest.getAppArgs[2]!
  let result := {records,list,positions}
  ClosedMetadata.remember indices doc result
  return result

private initialize checkedIndices : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

/-- Value-only queries add no declaration. Name and check the index only
when a proof requests a selection equation, including its id representation. -/
private def checkedIndex (doc : Expr) : MetaM Index := do
  if let some table ← ClosedMetadata.find? checkedIndices doc then return table
  let table ← index doc
  let list ← DocumentFacts.namedValue table.list
  let query ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let equation ← DocumentFacts.equation query list
  let encoded := table.records.map fun row => idCharacters row.1
  let charsType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
  let ids ← DocumentFacts.namedValue (← mkListLit charsType encoded.toList)
  let getId ← withLocalDeclD `r (mkConst ``Sem.Ir.MethodRecord) fun r => do
    mkLambdaFVars #[r] (← mkAppM ``Sem.Ir.MethodRecord.id #[r])
  let decoded ← mkAppM ``List.map #[mkConst ``String.ofList,ids]
  let idEquation ← DocumentFacts.equation (← mkAppM ``List.map #[getId,list]) decoded
  let result := {table with list,equation,ids,idEquation,encoded}
  ClosedMetadata.remember checkedIndices doc result
  return result

def hasSource (source : Expr) : CoreM Bool := do
  return (← Source.find? source).isSome || (← Source.findWriter? source).isSome

/-- Open queries keep their original reduction. Closed lookups use exactly
List.find?'s first matching record, including when a document repeats an id. -/
def value (doc id : Expr) : MetaM Expr := do
  let id ← withTransparency .all <| whnf id
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  if ← hasSource source then
    return (← SourceSelect.get source
      (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) id)).value
  if closed doc then
    if let .lit (.strVal text) := id then
      let table ← index doc
      if let some position := table.positions[text]? then
        return ← mkAppM ``Option.some #[table.records[position]!.2]
      return ← mkAppOptM ``Option.none #[some (mkConst ``Sem.Ir.MethodRecord)]
  withTransparency .all <| whnf (← mkAppM ``Sem.findMethod #[doc,id])

private initialize equations : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

/-- Exact complete-record equations, checked once by the ordinary kernel.
A different expected body cannot reuse a previously checked selection. -/
def checked? (doc id expected : Expr) : MetaM (Option Expr) := do
  let id ← withTransparency .all <| whnf id
  let query ← mkAppM ``Sem.findMethod #[doc,id]
  let type ← mkEq query expected
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  if ← hasSource source then
    let fact ← SourceSelect.get source
      (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) id)
    unless ← isDefEq fact.value expected do return none
    return some (mkExpectedPropHint fact.equation type)
  if closed type then
    if let some proof ← ClosedMetadata.find? equations query then
      if ← isDefEq (← inferType proof) type then return some (mkExpectedPropHint proof type)
      return none
    if let .lit (.strVal text) := id then
      let table ← checkedIndex doc
      let position := table.positions[text]?.getD table.records.size
      let actual ← value doc id
      unless ← isDefEq actual expected do return none
      let encoded := if position < table.encoded.size then table.encoded[position]! else idCharacters text
      let encoding ← DocumentFacts.equation id (mkApp (mkConst ``String.ofList) encoded)
      let charsType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
      let predicate ← withLocalDeclD `s charsType fun s => do
        mkLambdaFVars #[s] (← mkAppM ``bne #[s,encoded])
      let truth := mkConst ``Bool.true
      let proof ← if position < table.records.size then do
          let record := table.records[position]!.2
          let located ← mkAppM ``getElem? #[table.list,mkNatLit position]
          let located ← DocumentFacts.equation located actual
          let preceding ← mkAppM ``List.take #[mkNatLit position,table.ids]
          let different ← DocumentFacts.equation (← mkAppM ``List.all #[preceding,predicate]) truth
          let before ← DocumentFacts.proof (← mkAppM ``before_ids
            #[table.list,table.ids,id,encoded,mkNatLit position,table.idEquation,encoding,different])
          mkAppM ``find_at_index #[doc,id,table.list,mkNatLit position,record,table.equation,located,before,← mkEqRefl id]
        else do
          let different ← DocumentFacts.equation (← mkAppM ``List.all #[table.ids,predicate]) truth
          let absent ← DocumentFacts.proof (← mkAppM ``absent_ids
            #[table.list,table.ids,id,encoded,table.idEquation,encoding,different])
          mkAppM ``find_absent_index #[doc,id,table.list,table.equation,absent]
      let proof ← DocumentFacts.proof proof
      ClosedMetadata.remember equations query proof
      return some (mkExpectedPropHint proof type)
  unless ← isDefEq query expected do return none
  return some (mkExpectedPropHint (← mkEqRefl query) type)

/-- The exact selected record, closed and named when the query is closed. -/
def proof (doc id : Expr) : MetaM Expr := do
  let expected ← value doc id
  let some proof ← checked? doc id expected | throwError "method lookup equation refused"
  return proof

end AchatesProof.Tv.MethodLookup
