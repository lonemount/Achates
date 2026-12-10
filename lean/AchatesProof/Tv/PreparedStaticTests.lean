import AchatesProof.Tv.StaticFacts
import AchatesProof.Tv.EntryGraph

namespace AchatesProof.Tv.PreparedStaticTests
open Lean Meta Elab Command Tactic

def good : Sem.Ir.MethodRecord := .lifted {
  id := "good", body := [
    .assign "a" (.load (.static "λ雪" "值" .I)),
    .assign "b" (.load (.static "λ雪" "值" .I)),
    .ret (some (.load (.static "K" "array" (.arr .I))))]}
def bad : Sem.Ir.MethodRecord := .lifted {
  id := "bad", body := [.ret (some (.load (.static "λ雪" "值" .J)))]}
def empty : Sem.Ir.MethodRecord := .lifted {id := "empty"}
def methods1 : List Sem.Ir.MethodRecord := [good, bad]
def methods2 : List Sem.Ir.MethodRecord := [empty]
def methods : List Sem.Ir.MethodRecord := List.flatten [methods1, methods2]
def constants1 : List Sem.Ir.Constant := [
  .scalar "λ雪" "值" .I "1", .scalar "λ雪" "值" .I "2"]
def constants2 : List Sem.Ir.Constant := [.array "K" "array" (.arr .I) 0 []]
def constants : List Sem.Ir.Constant := List.flatten [constants1, constants2]
def doc : Sem.Ir.Doc := {methods := methods, constants := constants}

-- Warm the old whole-query cache before registration. It must never serve
-- a registered reader, even though it already contains the correct answer.
run_cmd liftTermElabM do
  discard <| StaticFacts.coverage (mkConst ``doc) (mkStrLit "good")

achates_tv_source methods1
achates_tv_source methods2
achates_tv_source methods
achates_tv_source doc.methods
/-- error: tv.static.coverage.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| StaticFacts.coverage (mkConst ``doc) (mkStrLit "good")
/-- error: tv.reads.unprepared -/
#guard_msgs in
achates_tv_static_coverage doc "good"

-- Test-only schedules visit the small trees explicitly. Production commands
-- below are called independently and must refuse every missing dependency.
private partial def visit (source : Expr) (action : Expr → MetaM Unit) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .leaf _ => pure ()
  | .link child => visit child action
  | .join children => for child in children do visit child action
  action source

private def members (source key : Expr) : MetaM Unit :=
  visit source fun source => do discard <| SourceContains.prepare source key

private def subsets (source target : Expr) : MetaM Unit :=
  visit source fun source => do
    if let .leaf items := (← Source.get source).shape then
      for item in items do members target item
    discard <| SourceSubset.prepare source target

private def prepareReads (id : String) : MetaM Unit := do
  let doc := mkConst ``doc
  let active ← DocumentFacts.namedValue (← mkListLit (mkConst ``String) [mkStrLit id])
  discard <| Source.prepare active
  for record in [mkConst ``good, mkConst ``bad, mkConst ``empty] do
    SelectedRows.prepareRecord record
    let key ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.MethodRecord.id #[record])
    members active key
    SelectedRows.prepareMember record active
  visit (← mkAppM ``Sem.Ir.Doc.methods #[doc]) fun source =>
    SelectedRows.preparePart source active
  let selected ← SelectedRows.prepareIndex doc active
  discard <| PreparedActivation.start doc (mkStrLit id) active
  let combined ← DocumentFacts.namedValue (← mkAppM ``List.flatten
    #[← mkListLit (← inferType active) [active, selected.calls.value]])
  discard <| Source.prepare combined
  subsets combined active
  subsets active combined
  discard <| PreparedActivation.prepareFixed doc (mkStrLit id) 0 combined
  discard <| PreparedActivation.finish doc (mkStrLit id) 0
  discard <| PreparedReads.prepare doc (mkStrLit id)

run_cmd liftTermElabM do
  for id in ["good", "bad", "empty"] do prepareReads id

elab "static_raw " id:str : term => do
  return (← PreparedReads.get (mkConst ``doc) (mkStrLit id.getString)).raw.value

private partial def firstLeaf (source : Expr) : MetaM Expr := do
  match (← Source.get source).shape with
  | .leaf _ => return source
  | .link child => firstLeaf child
  | .join children => firstLeaf children[0]!

elab "static_raw_leaf " id:str : term => do
  firstLeaf (← PreparedReads.get (mkConst ``doc) (mkStrLit id.getString)).raw.value

/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_static_coverage doc "good"
/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_static_reads doc (static_raw_leaf "good")

achates_tv_source constants1
achates_tv_source constants2
achates_tv_source constants
achates_tv_source doc.constants
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_static_reads doc (static_raw_leaf "good")

-- Preparing an aggregate raw predicate cannot prepare its missing children.
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_static_reads doc (static_raw "good")

private def prepareConstants (source : Expr) : MetaM Unit :=
  visit source fun source => do
    if let .leaf items := (← Source.get source).shape then
      for key in items do
        let predicate ← mkAppM ``Sem.Tv.constantMatches #[key]
        visit (← mkAppM ``Sem.Ir.Doc.constants #[mkConst ``doc]) fun part => do
          discard <| SourceAny.prepare part predicate

private def prepareRaw (source : Expr) : MetaM Unit :=
  visit source fun part => PreparedStatic.prepareReads (mkConst ``doc) part

run_cmd liftTermElabM do
  for id in ["good", "bad", "empty"] do
    let reads ← PreparedReads.get (mkConst ``doc) (mkStrLit id)
    prepareConstants reads.raw.value
    prepareRaw reads.raw.value

achates_tv_static_coverage doc "good"
achates_tv_static_coverage doc "bad"
achates_tv_static_coverage doc "empty"

theorem goodCoverage : Sem.Tv.constantsCoverReads doc "good" = true := by
  run_tac (← getMainGoal).assign (← StaticFacts.coverage (mkConst ``doc) (mkStrLit "good"))
theorem badCoverage : Sem.Tv.constantsCoverReads doc "bad" = false := by
  run_tac (← getMainGoal).assign (← PreparedStatic.get (mkConst ``doc) (mkStrLit "bad")).equation
theorem emptyCoverage : Sem.Tv.constantsCoverReads doc "empty" = true := by
  run_tac (← getMainGoal).assign (← StaticFacts.coverage (mkConst ``doc) (mkStrLit "empty"))

/-- error: tv.static.coverage.false -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| StaticFacts.coverage (mkConst ``doc) (mkStrLit "bad")

run_cmd liftTermElabM do
  let reads ← PreparedReads.get (mkConst ``doc) (mkStrLit "good")
  let fact ← PreparedStatic.get (mkConst ``doc) (mkStrLit "good")
  let proof ← StaticFacts.coverage (mkConst ``doc) (mkStrLit "good")
  unless proof == fact.equation do throwError "static reader rebuilt coverage"
  -- DocumentFacts interns proofs by proposition. The warmed positive proof
  -- may be reused after all prerequisites were checked; inspect the fresh
  -- negative query to check the raw bridge's actual proof dependencies.
  let negative ← PreparedStatic.get (mkConst ``doc) (mkStrLit "bad")
  let raw ← PreparedReads.get (mkConst ``doc) (mkStrLit "bad")
  let .thmInfo info ← getConstInfo negative.equation.constName!
    | throwError "static coverage did not name its proof"
  unless (info.value.find? fun e => e == raw.rawEquation).isSome do
    throwError "static coverage omitted the named raw read equation"
  unless (← Source.get reads.raw.value).size == 3 do
    throwError "raw duplicate reads disappeared before the coverage bridge"
  -- The semantic answer independently confirms the descriptor comparison.
  unless ← isDefEq (← mkAppM ``Sem.Tv.constantsCoverReads #[mkConst ``doc, mkStrLit "bad"])
      (mkConst ``Bool.false) do throwError "descriptor mismatch was covered"

def otherDoc : Sem.Ir.Doc := {methods := methods, constants := constants}
achates_tv_source otherDoc.methods
achates_tv_source otherDoc.constants
/-- error: tv.static.coverage.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| StaticFacts.coverage (mkConst ``otherDoc) (mkStrLit "good")

/-- error: tv.static.coverage.open -/
#guard_msgs in
example (id : String) : True := by
  run_tac do
    discard <| PreparedStatic.prepare (mkConst ``doc)
      (mkFVar (← getLocalDeclFromUserName `id).fvarId)

#print axioms goodCoverage
#print axioms badCoverage
#print axioms emptyCoverage

namespace Constants
-- The selected scalar is the first of two rows with the same field triple.
/-- error: tv.constant.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let key ← Elab.Term.elabTerm (← `(term| (⟨"λ雪", "值", .I⟩ : Sem.FieldKey))) none
  discard <| PreparedConstants.get (← mkAppM ``Sem.Ir.Doc.constants #[mkConst ``doc]) key
/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_constant doc.constants ⟨"λ雪", "值", .I⟩

achates_tv_constant constants1 ⟨"λ雪", "值", .I⟩
achates_tv_constant constants2 ⟨"λ雪", "值", .I⟩
achates_tv_constant constants ⟨"λ雪", "值", .I⟩
achates_tv_constant doc.constants ⟨"λ雪", "值", .I⟩
achates_tv_constant doc.constants ⟨"λ雪", "值", .I⟩
achates_tv_constant constants1 ⟨"K", "array", .arr .I⟩
achates_tv_constant constants2 ⟨"K", "array", .arr .I⟩
achates_tv_constant constants ⟨"K", "array", .arr .I⟩
achates_tv_constant doc.constants ⟨"K", "array", .arr .I⟩
achates_tv_constant constants1 ⟨"λ雪", "值", .J⟩
achates_tv_constant constants2 ⟨"λ雪", "值", .J⟩
achates_tv_constant constants ⟨"λ雪", "值", .J⟩
achates_tv_constant doc.constants ⟨"λ雪", "值", .J⟩

private def selected (cls field : String) (ty : Expr) : MetaM PreparedConstants.Fact := do
  PreparedConstants.get (← mkAppM ``Sem.Ir.Doc.constants #[mkConst ``doc])
    (← mkAppM ``Sem.FieldKey.mk #[mkStrLit cls, mkStrLit field, ty])

theorem scalarMember : Sem.Ir.Constant.scalar "λ雪" "值" .I "1" ∈ doc.constants := by
  run_tac (← getMainGoal).assign (← selected "λ雪" "值" (mkConst ``Sem.Ty.I)).member.get!
theorem arrayMember : Sem.Ir.Constant.array "K" "array" (.arr .I) 0 [] ∈ doc.constants := by
  run_tac (← getMainGoal).assign (← selected "K" "array" (mkApp (mkConst ``Sem.Ty.arr) (mkConst ``Sem.Ty.I))).member.get!
theorem scalarKey : Sem.Tv.constantKey (.scalar "λ雪" "值" .I "1") = ⟨"λ雪", "值", .I⟩ := by
  run_tac (← getMainGoal).assign (← selected "λ雪" "值" (mkConst ``Sem.Ty.I)).keyEquation.get!

run_cmd liftTermElabM do
  let missing ← selected "λ雪" "值" (mkConst ``Sem.Ty.J)
  unless missing.value.isAppOfArity ``Option.none 1 && missing.member.isNone &&
      missing.keyEquation.isNone do throwError "absent constant gained a witness"
  let first ← selected "λ雪" "值" (mkConst ``Sem.Ty.I)
  unless ← isDefEq first.value (← Elab.Term.elabTerm
      (← `(term| some (Sem.Ir.Constant.scalar "λ雪" "值" .I "1"))) none) do
    throwError "first-match constant order changed"

-- A definitionally equal source is still an unprepared exact query.
/-- error: tv.constant.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let key ← Elab.Term.elabTerm (← `(term| (⟨"λ雪", "值", .I⟩ : Sem.FieldKey))) none
  discard <| PreparedConstants.get (← mkAppM ``Sem.Ir.Doc.constants #[mkConst ``otherDoc]) key

#print axioms scalarMember
#print axioms arrayMember
#print axioms scalarKey

def orderedConstants : List Sem.Ir.Constant :=
  [.array "K" "array" (.arr .I) 0 [], .scalar "λ雪" "值" .I "1"]

achates_tv_source orderedConstants
achates_tv_order_key orderedConstants 0
achates_tv_order_key orderedConstants 1
achates_tv_order_merge orderedConstants 0 2
achates_tv_order orderedConstants
achates_tv_constant_ordered orderedConstants ⟨"K", "array", .arr .I⟩
achates_tv_constant_ordered orderedConstants ⟨"λ雪", "值", .J⟩

run_cmd liftTermElabM do
  for (key, present) in [(← Elab.Term.elabTerm (← `(term| (⟨"K", "array", .arr .I⟩ : Sem.FieldKey))) none, true),
                         (← Elab.Term.elabTerm (← `(term| (⟨"λ雪", "值", .J⟩ : Sem.FieldKey))) none, false)] do
    let source := mkConst ``orderedConstants
    let selected ← PreparedConstants.get source key
    let any ← SourceAny.get source (← mkAppM ``Sem.Tv.constantMatches #[key])
    unless selected.member.isSome == present && any.value == present do
      throwError "ordered constant presence changed"

private def key (cls name : String) (ty : Expr) : MetaM Expr :=
  mkAppM ``Sem.FieldKey.mk #[mkStrLit cls, mkStrLit name, ty]

theorem scalarRead : (⟨"λ雪", "值", .I⟩ : Sem.FieldKey) ∈ Sem.reads doc "good" := by
  change _ ∈ [_, _]
  exact List.Mem.head _
theorem arrayRead : (⟨"K", "array", .arr .I⟩ : Sem.FieldKey) ∈ Sem.reads doc "good" := by
  change _ ∈ [_, _]
  exact List.Mem.tail _ (List.Mem.head _)

run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let id := mkStrLit "good"
  let mut reads : Std.HashMap Expr Expr := {}
  reads := reads.insert (← key "λ雪" "值" (mkConst ``Sem.Ty.I)) (mkConst ``scalarRead)
  reads := reads.insert
    (← key "K" "array" (mkApp (mkConst ``Sem.Ty.arr) (mkConst ``Sem.Ty.I)))
    (mkConst ``arrayRead)
  let rows ← EntryGraph.readConstants doc id reads
  unless rows.size == 2 do throwError "static reader enumerated duplicate/unread constants"
  for (c, member, read) in rows do
    let memberType ← mkAppM ``List.Mem
      #[c, ← mkAppM ``Sem.Ir.Doc.constants #[doc]]
    unless ← isDefEq (← inferType member) memberType do
      throwError "selected constant lacks original-document membership"
    let readType ← mkAppM ``List.Mem
      #[← mkAppM ``Sem.Tv.constantKey #[c], ← mkAppM ``Sem.reads #[doc, id]]
    unless ← isDefEq (← inferType read) readType do
      throwError "selected constant lacks exact-key read membership"

-- The reader must refuse before trying to derive a fact from these deliberately
-- unusable proof placeholders. It may neither prepare nor scan the document.
/-- error: tv.constant.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let key ← key "unprepared" "x" (mkConst ``Sem.Ty.I)
  discard <| EntryGraph.readConstants (mkConst ``doc) (mkStrLit "good")
    (({} : Std.HashMap Expr Expr).insert key (mkConst ``True.intro))
/-- error: tv.constant.absent -/
#guard_msgs in
run_cmd liftTermElabM do
  let key ← key "λ雪" "值" (mkConst ``Sem.Ty.J)
  discard <| EntryGraph.readConstants (mkConst ``doc) (mkStrLit "good")
    (({} : Std.HashMap Expr Expr).insert key (mkConst ``True.intro))
#print axioms scalarRead
#print axioms arrayRead
end Constants
end AchatesProof.Tv.PreparedStaticTests
