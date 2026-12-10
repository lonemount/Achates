import AchatesProof.Tv.ReachedRows
import AchatesProof.Tv.ReadIndex

namespace AchatesProof.Tv.PreparedActivationTests
open Lean Meta Elab Command Tactic

def root : Sem.Ir.MethodRecord := .lifted {
  id := "root", body := [.call "tail" []]}
def tail : Sem.Ir.MethodRecord := .lifted {
  id := "tail", body := [.call "root" []], outlines := [
    {id := 0, body := [.ret (some (.load (.static "K" "x" .I)))]}]}
def left : List Sem.Ir.MethodRecord := [root]
def right : List Sem.Ir.MethodRecord := [tail]
def doc : Sem.Ir.Doc := {methods := List.flatten [left, right]}
def initial : List String := ["root"]
-- Membership is intentional: source scans must ignore active-id order and
-- duplicates, without changing the order or multiplicity of source records.
def active : List String := ["tail", "root", "tail"]

achates_tv_source left
achates_tv_source right
achates_tv_source doc.methods
achates_tv_source initial
achates_tv_source active

/-- error: tv.activation.initial -/
#guard_msgs in
achates_tv_activation_start doc "root" active

achates_tv_activation_start doc "root" initial
achates_tv_activation_start doc "root" initial

/-- error: tv.activation.fixed.unprepared -/
#guard_msgs in
achates_tv_activation_finish doc "root" 0

/-- error: tv.activation.round.unprepared -/
#guard_msgs in
achates_tv_activation_finish doc "root" 1

achates_tv_selected_record root
achates_tv_selected_record tail
achates_tv_contains initial "root"
achates_tv_contains initial "tail"
achates_tv_contains active "root"
achates_tv_contains active "tail"
achates_tv_selected_member root initial
achates_tv_selected_member tail initial
achates_tv_selected_member root active
achates_tv_selected_member tail active
achates_tv_selected_rows left initial
achates_tv_selected_rows right initial
achates_tv_selected_rows doc.methods initial
achates_tv_selected_rows left active
achates_tv_selected_rows right active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc initial
achates_tv_selected_index doc active

-- Test-only access to prepared data, to exercise the actual command syntax.
elab "selected_calls " doc:term:max active:term : term => do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
  let active ← Elab.Term.elabTerm active none
  Elab.Term.synthesizeSyntheticMVarsNoPostponing
  return (← SelectedRows.get (← instantiateMVars doc) (← instantiateMVars active)).calls.value

noncomputable def combined0 : List String := List.flatten [initial, selected_calls doc initial]
noncomputable def combined1 : List String := List.flatten [active, selected_calls doc active]

-- Every call output is tiny in this test. Prepare their source nodes in the
-- same record/part order as the selected-row schedule, before either join.
run_cmd liftTermElabM do
  for active in [mkConst ``initial, mkConst ``active] do
    let mapper ← mkAppM ``Sem.Tv.SelectedRows.selected
      #[active, mkConst ``Sem.Tv.SelectedRows.callRow]
    for record in [``root, ``tail] do
      discard <| Source.prepare (← SourceRows.record (mkConst record) mapper).value
    for source in [mkConst ``left, mkConst ``right,
        ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc]] do
      discard <| Source.prepare (← SourceRows.get source mapper).value

achates_tv_source combined0
achates_tv_source combined1

/-- error: tv.subset.unprepared -/
#guard_msgs in
achates_tv_activation_round doc "root" 0 combined0 active

-- Test scheduler: only the small prepared source shapes are enumerated here.
-- Each production prepare invocation still receives exactly one source node.
private partial def prepareSubsetTree (source target : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .leaf items =>
    for item in items do discard <| SourceContains.get target item
  | .link child => prepareSubsetTree child target
  | .join children => for child in children do prepareSubsetTree child target
  discard <| SourceSubset.prepare source target

private partial def prepareContainsTree (source key : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .leaf _ => pure ()
  | .link child => prepareContainsTree child key
  | .join children => for child in children do prepareContainsTree child key
  discard <| SourceContains.prepare source key

run_cmd liftTermElabM do
  for combined in [mkConst ``combined0, mkConst ``combined1] do
    for name in ["root", "tail"] do prepareContainsTree combined (mkStrLit name)
    prepareSubsetTree combined (mkConst ``active)

achates_tv_subset active combined0
achates_tv_subset active combined1
achates_tv_activation_round doc "root" 0 combined0 active
achates_tv_activation_round doc "root" 0 combined0 active
/-- error: tv.activation.join -/
#guard_msgs in
achates_tv_activation_round doc "root" 1 combined0 active

-- Stable membership after too many explicit rounds is insufficient: the
-- original semantic method-count bound must still be checked.
achates_tv_activation_round doc "root" 1 combined1 active
achates_tv_activation_round doc "root" 2 combined1 active
achates_tv_activation_fixed doc "root" 3 combined1
/-- error: tv.activation.rounds -/
#guard_msgs in
achates_tv_activation_finish doc "root" 3

achates_tv_activation_fixed doc "root" 1 combined1
achates_tv_activation_finish doc "root" 1
achates_tv_activation_finish doc "root" 1
achates_tv_reads doc "root"
achates_tv_reads doc "root"

run_cmd liftTermElabM do
  let fact ← PreparedReads.get (mkConst ``doc) (mkStrLit "root")
  unless !fact.isEmpty && fact.value.isConst && fact.equation.isConst &&
      fact.emptyEquation.isConst do throwError "read/emptiness facts must be named"
  let query ← mkAppM ``Sem.reads #[mkConst ``doc, mkStrLit "root"]
  unless ← isDefEq (← inferType fact.equation) (← mkEq query fact.value) do
    throwError "exact read certificate disagrees"
  let empty ← mkAppM ``List.isEmpty #[query]
  unless ← isDefEq (← inferType fact.emptyEquation) (← mkEq empty (toExpr false)) do
    throwError "nonempty-read certificate disagrees"
  -- Duplicate removal must remain symbolic here: a consumer must use the
  -- prepared raw tree or predicate fact, rather than re-evaluate this body.
  unless (← getConstInfo fact.value.constName!).value!.isAppOf ``List.eraseDups do
    throwError "read duplicate removal was performed eagerly"

elab "activation_certificate" : tactic => do
  let goal ← getMainGoal
  goal.withContext do
    let fact ← PreparedActivation.get (mkConst ``doc) (mkStrLit "root")
    unless ← isDefEq (← inferType fact.equation) (← goal.getType) do
      throwError "activation has the wrong query"
    goal.assign fact.equation
  replaceMainGoal []

example : Sem.Tv.ActivationFacts.Same (Sem.activation doc "root") active := by
  activation_certificate

run_cmd liftTermElabM do
  let fact ← PreparedActivation.get (mkConst ``doc) (mkStrLit "root")
  unless fact.equation.isConst do throwError "activation proof must be named"
  if ← isDefEq (← mkAppM ``Sem.activation #[mkConst ``doc, mkStrLit "root"]) fact.active then
    throwError "test no longer distinguishes membership from ordered-list equality"
  let table ← SelectedRows.get (mkConst ``doc) fact.active
  let proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.reads_of_rows
    #[mkConst ``doc, mkStrLit "root", fact.active, table.reads.value,
      fact.equation, table.readsEquation])
  let rhs ← mkAppM ``List.eraseDups #[table.reads.value]
  let query ← mkAppM ``Sem.reads #[mkConst ``doc, mkStrLit "root"]
  unless ← isDefEq (← inferType proof) (← mkEq query rhs) do
    throwError "activation/read transport disagrees"

-- Subsets are directed, exact closed queries; an absent key cannot certify one.
def outsider : List String := ["missing"]
achates_tv_source outsider
achates_tv_contains active "missing"
/-- error: tv.subset.not_member -/
#guard_msgs in
achates_tv_subset outsider active

def alias : Sem.Ir.Doc := doc
/-- error: tv.reads.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedReads.get (mkConst ``alias) (mkStrLit "root")
/-- error: tv.activation.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedActivation.get (mkConst ``alias) (mkStrLit "root")
/-- error: tv.activation.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedActivation.get (mkConst ``doc) (mkStrLit "tail")
/-- error: tv.subset.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SourceSubset.get (mkConst ``outsider) (mkConst ``active)

-- Exercise the production syntax through a staged root. The writer source
-- and the published source have separate lifetimes.
def staged : Sem.Ir.Doc := {
  methods := List.flatten [left, right]
  constants := [.scalar "K" "x" .I "7"]
}
achates_tv_writer_source staged.methods
achates_tv_writer_source staged.constants
achates_tv_order_key left 0
achates_tv_order_key right 0
achates_tv_order left
achates_tv_order right
achates_tv_order staged.methods
achates_tv_select_ordered staged.methods "missing"
achates_tv_select_ordered staged.methods "root"
achates_tv_select_ordered staged.methods "tail"
achates_tv_reached_record staged "missing"
achates_tv_reached_record staged "root"
achates_tv_reached_record staged "tail"

/-- error: tv.activation.edge.missing -/
#guard_msgs in
achates_tv_activation_edge staged "root" "outside"

/-- error: tv.activation.reach.unprepared -/
#guard_msgs in
achates_tv_activation_reach staged "root" "root" "tail"

achates_tv_activation_root staged "root"
/-- error: tv.activation.edge.unprepared -/
#guard_msgs in
achates_tv_activation_reach staged "root" "root" "tail"

achates_tv_activation_edge staged "root" "tail"
achates_tv_activation_reach staged "root" "root" "tail"

achates_tv_active_leaf "0" ["root"]
achates_tv_active_leaf "1" ["tail"]
achates_tv_active_join "2" ["0", "1"]
achates_tv_order_key (achates_tv_active% "0") 0
achates_tv_order_key (achates_tv_active% "1") 0
achates_tv_order (achates_tv_active% "0")
achates_tv_order (achates_tv_active% "1")
achates_tv_order (achates_tv_active% "2")
achates_tv_reached_member (achates_tv_active% "2") "root"
achates_tv_reached_member (achates_tv_active% "2") "tail"
achates_tv_contains (achates_tv_active% "0") "tail"

/-- error: tv.subset.not_member -/
#guard_msgs in
achates_tv_call_record_subset root (achates_tv_active% "0")

/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_activation_included staged "tail" (achates_tv_active% "0")

achates_tv_call_record_subset root (achates_tv_active% "2")
achates_tv_call_record_subset tail (achates_tv_active% "2")
achates_tv_reached_part staged (achates_tv_active% "0") (achates_tv_active% "2")
achates_tv_reached_part staged (achates_tv_active% "1") (achates_tv_active% "2")
achates_tv_reached_part staged (achates_tv_active% "2") (achates_tv_active% "2")
achates_tv_reached_index staged (achates_tv_active% "2")
achates_tv_activation_included staged "root" (achates_tv_active% "0")
achates_tv_activation_included staged "root" (achates_tv_active% "1")
achates_tv_activation_included staged "root" (achates_tv_active% "2")
achates_tv_activation_complete staged "root" (achates_tv_active% "2")
achates_tv_reads staged "root"

/-- error: tv.read.inventory.nonempty -/
#guard_msgs in
achates_tv_empty_reads staged "root"

achates_tv_read_leaf "3" [Sem.FieldKey.mk "K" "x" .I]
achates_tv_order_key (achates_tv_read% "3") 0
achates_tv_order (achates_tv_read% "3")

/-- error: tv.read.origin.missing -/
#guard_msgs in
achates_tv_read_origin staged "root" "root" (Sem.FieldKey.mk "K" "x" .I)

achates_tv_read_origin staged "root" "tail" (Sem.FieldKey.mk "K" "x" .I)
achates_tv_read_inventory_key (achates_tv_read% "3") (Sem.FieldKey.mk "K" "x" .I)
achates_tv_any staged.constants (Sem.Tv.constantMatches (Sem.FieldKey.mk "K" "x" .I))
achates_tv_constant staged.constants (Sem.FieldKey.mk "K" "x" .I)
achates_tv_read_inventory_part staged "root" (achates_tv_read% "3")
achates_tv_read_record_coverage staged "root" root (achates_tv_read% "3")
achates_tv_read_record_coverage staged "root" tail (achates_tv_read% "3")
achates_tv_reached_read_coverage staged "root" (achates_tv_active% "0") (achates_tv_read% "3")
achates_tv_reached_read_coverage staged "root" (achates_tv_active% "1") (achates_tv_read% "3")
achates_tv_reached_read_coverage staged "root" (achates_tv_active% "2") (achates_tv_read% "3")
achates_tv_read_inventory staged "root" (achates_tv_read% "3")
achates_tv_static_coverage staged "root"

/-- error: tv.reads.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ReadIndex.equation (mkConst ``staged) (mkStrLit "tail")

run_cmd liftTermElabM do
  let doc := mkConst ``staged
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  unless (← Source.find? source).isNone do throwError "activation published the staged method source"
  let fact ← PreparedReads.get doc (mkStrLit "root")
  if fact.isEmpty then throwError "activation omitted the reached method's outline read"
  unless (← ReadIndex.equation doc (mkStrLit "root")) == (fact.value, fact.equation) do
    throwError "the staged read reader did not reuse the named equation"
  let inventory ← PreparedReadInventory.members doc (mkStrLit "root")
  unless inventory.size == 1 do throwError "expected exactly one key in the inventory"
  unless (← PreparedStatic.get doc (mkStrLit "root")).value do
    throwError "the named constant did not cover its raw read"
/-- error: tv.subset.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SourceSubset.get (mkConst ``initial) (mkConst ``combined1)
/-- error: tv.activation.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `d (mkConst ``Sem.Ir.Doc) fun d => do
    discard <| PreparedActivation.start d (mkStrLit "root") (mkConst ``initial)

def cleanRecord : Sem.Ir.MethodRecord := .lifted {id := "clean"}
def clean : Sem.Ir.Doc := {methods := [cleanRecord]}
def cleanActive : List String := ["clean"]
achates_tv_source clean.methods
achates_tv_source cleanActive
achates_tv_contains cleanActive "clean"
achates_tv_selected_record cleanRecord
achates_tv_selected_member cleanRecord cleanActive
achates_tv_selected_rows clean.methods cleanActive
achates_tv_selected_index clean cleanActive
noncomputable def cleanCombined : List String :=
  List.flatten [cleanActive, selected_calls clean cleanActive]
achates_tv_source cleanCombined

run_cmd liftTermElabM do
  prepareContainsTree (mkConst ``cleanCombined) (mkStrLit "clean")
  prepareSubsetTree (mkConst ``cleanCombined) (mkConst ``cleanActive)

achates_tv_subset cleanActive cleanCombined
achates_tv_activation_start clean "clean" cleanActive
achates_tv_activation_fixed clean "clean" 0 cleanCombined
achates_tv_activation_finish clean "clean" 0
achates_tv_reads clean "clean"

run_cmd liftTermElabM do
  let fact ← PreparedReads.get (mkConst ``clean) (mkStrLit "clean")
  unless fact.isEmpty && fact.value.isAppOf ``List.nil && fact.equation.isConst &&
      fact.emptyEquation.isConst do throwError "empty-read certificate disagrees"

/-- error: tv.activation.unprepared -/
#guard_msgs in
achates_tv_reads clean "missing"

end AchatesProof.Tv.PreparedActivationTests
