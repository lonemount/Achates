import AchatesProof.Tv.ProductionWords

namespace AchatesProof.Tv.PreparedWordsTests
open Lean Meta Elab Command Tactic

def root : Sem.Ir.MethodRecord := .lifted {
  id := "root", params := [{name := "p", ty := .cls "Leaf"}, {name := "b", ty := .B}],
  body := [.ret (some (.load (.static "K" "x" .I)))]}
def leaf : Sem.Ir.Class := {name := "Leaf", kind := "class", super := "java.lang.Object"}
def doc : Sem.Ir.Doc := {methods := [root], classes := [leaf]}
def active : List String := ["root"]

achates_tv_source doc.methods
achates_tv_writer_source doc.classes
achates_tv_source active

/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_words doc "root"

achates_tv_select doc.methods "root"
/-- error: tv.activation.unprepared -/
#guard_msgs in
achates_tv_words doc "root"

achates_tv_selected_record root
achates_tv_word_record root
achates_tv_contains active "root"
achates_tv_selected_member root active
achates_tv_word_member root active
achates_tv_selected_rows doc.methods active
achates_tv_word_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_activation_start doc "root" active

elab "test_calls" : term => do
  return (← SelectedRows.get (mkConst ``doc) (mkConst ``active)).calls.value

noncomputable def combined : List String := List.flatten [active, test_calls]
achates_tv_source combined

private partial def members (source key : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do members child key
  | .link child => members child key
  | .leaf _ => pure ()
  discard <| SourceContains.prepare source key

private partial def subsets (source target : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do subsets child target
  | .link child => subsets child target
  | .leaf entries => for key in entries do members target key
  discard <| SourceSubset.prepare source target

run_cmd liftTermElabM do
  subsets (mkConst ``combined) (mkConst ``active)
  subsets (mkConst ``active) (mkConst ``combined)

achates_tv_activation_fixed doc "root" 0 combined
achates_tv_activation_finish doc "root" 0
/-- error: tv.reads.unprepared -/
#guard_msgs in
achates_tv_words doc "root"
achates_tv_reads doc "root"
/-- error: tv.words.search.unprepared -/
#guard_msgs in
achates_tv_words doc "root"

achates_tv_word_weight doc.classes
achates_tv_select doc.classes "Leaf"
achates_tv_any doc.classes (PreparedClassWords.superPredicate "Leaf")
achates_tv_word_class doc "Leaf"

/-- error: tv.words.queue.nonempty -/
#guard_msgs in
achates_tv_word_empty doc "root"

achates_tv_word_start doc "root" "leaf"
achates_tv_word_head doc "root" "leaf" 0 0 pair
achates_tv_word_head doc "root" "leaf" 0 2 pair
achates_tv_word_head doc "root" "leaf" 0 4
achates_tv_word_seen doc "root" "leaf" 0 0
achates_tv_word_advance doc "root" "leaf" 0
achates_tv_word_close doc "root" "leaf" 0

achates_tv_word_start doc "root" "node"
achates_tv_word_head doc "root" "node" 0 0
achates_tv_word_seen doc "root" "node" 0 0
achates_tv_word_advance doc "root" "node" 0
/-- error: tv.words.search.incomplete -/
#guard_msgs in
achates_tv_word_close doc "root" "node" 0
achates_tv_word_head doc "root" "node" 1 0
achates_tv_word_advance doc "root" "node" 1
achates_tv_word_close doc "root" "node" 1
achates_tv_word_close doc "root" "node" 0

achates_tv_words doc "root"
achates_tv_words doc "root"

elab "prepared_words" : tactic => do
  let goal ← getMainGoal
  goal.withContext do
    let (value, proof) ← ExpectedWords.equation (mkConst ``doc) (mkStrLit "root")
    unless value.isConst && proof.isConst do throwError "word certificate was not named"
    unless ← isDefEq (← goal.getType) (← inferType proof) do throwError "wrong word certificate"
    goal.assign proof
  replaceMainGoal []

-- Narrow boundary indices, read emptiness and the completed leaf search
-- contribute independently, in exactly the semantic word order.
example : Sem.expectedWords doc "root" = [.nonnull 0, .unshared 0, .inRange 1,
    .clinitOk, .extractedConstants, .closedWorld, .noStackOverflow, .noOom] := by
  prepared_words

achates_tv_select doc.methods "absent"
achates_tv_words doc "absent"
run_cmd liftTermElabM do
  let (value, proof) ← ExpectedWords.equation (mkConst ``doc) (mkStrLit "absent")
  unless ← isDefEq value (← mkListLit (mkConst ``Sem.Word) []) do
    throwError "missing method changed"
  unless proof.isConst do throwError "missing-method proof was not named"

def refused : Sem.Ir.MethodRecord := .refused "root" []
def shadowed : Sem.Ir.Doc := {methods := [refused, root]}
achates_tv_source shadowed.methods
achates_tv_select shadowed.methods "root"
achates_tv_words shadowed "root"
run_cmd liftTermElabM do
  let (value, _) ← ExpectedWords.equation (mkConst ``shadowed) (mkStrLit "root")
  unless ← isDefEq value (← mkListLit (mkConst ``Sem.Word) []) do
    throwError "refused first match was ignored"

end AchatesProof.Tv.PreparedWordsTests
