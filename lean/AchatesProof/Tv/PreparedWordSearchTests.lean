import AchatesProof.Tv.PreparedWordSearch

namespace AchatesProof.Tv.PreparedWordSearchTests
open Lean Meta Elab Command

def leaf : Sem.Ir.Class := {name := "Leaf", kind := "class", super := "java.lang.Object"}
def node : Sem.Ir.Class := {name := "Node", kind := "abstract", «sealed» := some ["Leaf"]}
def cycle : Sem.Ir.Class := {
  name := "Cycle", kind := "final", fields := [{name := "next", ty := .cls "Cycle"}]}
def first : List Sem.Ir.Class := [leaf, node]
def last : List Sem.Ir.Class := [cycle]
def empty : List Sem.Ir.Class := []
def doc : Sem.Ir.Doc := {classes := List.flatten [empty, first, last]}
def seed : List String := ["Node"]
def cycleSeed : List String := ["Cycle", "Cycle"]
def missingSeed : List String := ["absent", "Node"]
def nil : List String := []

achates_tv_source first
achates_tv_source last
achates_tv_source empty
achates_tv_source doc.classes
achates_tv_source seed
achates_tv_source cycleSeed
achates_tv_source missingSeed
achates_tv_source nil
achates_tv_word_weight first
achates_tv_word_weight last
achates_tv_word_weight empty
achates_tv_word_weight doc.classes

/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_word_class doc "Node"

-- Test-only schedules enumerate these small, explicit inputs. Product
-- commands themselves require each child fact and never recurse.
run_cmd liftTermElabM do
  let sources := #[mkConst ``first, mkConst ``last, mkConst ``empty,
    ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]]
  for key in ["Leaf", "Node", "Cycle", "absent"] do
    for source in sources do
      discard <| SourceSelect.prepare source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit key))
      discard <| SourceAny.prepare source
        (mkApp (mkConst ``PreparedClassWords.superPredicate) (mkStrLit key))

achates_tv_word_class doc "Leaf"
achates_tv_word_class doc "Node"
achates_tv_word_class doc "Cycle"
achates_tv_word_class doc "absent"
achates_tv_word_class doc "Node"

run_cmd liftTermElabM do
  let leaf ← PreparedClassWords.getClass (mkConst ``doc) (mkStrLit "Leaf")
  unless leaf.isLeaf && leaf.leafEquation.isConst do throwError "leaf fact changed"
  let (value, proof) ← PreparedClassWords.fuel (mkConst ``doc) (mkConst ``seed)
  unless value == 7 && proof.isConst do throwError "class/seed weight changed"

/-- error: tv.uncons.unprepared -/
#guard_msgs in
achates_tv_word_search_step "leaf" doc seed nil

achates_tv_uncons seed
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_word_search_step "leaf" doc seed nil

achates_tv_contains nil "Node"
achates_tv_word_search_step "node" doc seed nil
achates_tv_word_search_finish "node" doc seed nil

/-- error: tv.words.search.incomplete -/
#guard_msgs in
achates_tv_word_search_finish "leaf" doc seed nil

-- Prepare the exact source-tree queries which the next individual step
-- needs. These helpers are confined to this small command-regression module.
private partial def headFacts (source : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do headFacts child
  | .link child => headFacts child
  | .leaf _ => pure ()
  discard <| SourceUncons.prepare source

private partial def memberFacts (source key : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do memberFacts child key
  | .link child => memberFacts child key
  | .leaf _ => pure ()
  discard <| SourceContains.prepare source key

private def search (kind : PreparedWordSearch.Kind) (seeds : Expr) : MetaM (Bool × Nat) := do
  let doc := mkConst ``doc
  let mut todo := seeds
  let mut seen ← mkListLit (mkConst ``String) []
  discard <| Source.prepare seen
  let mut path := #[]
  let mut terminal := false
  for _ in List.range 16 do
    headFacts todo
    let head ← SourceUncons.get todo
    if let some (name, _) := head.headTail then memberFacts seen name
    PreparedWordSearch.step kind doc todo seen
    try
      discard <| PreparedWordSearch.get kind doc todo seen
      terminal := true
      break
    catch _ => pure ()
    path := path.push (todo, seen)
    let next ← PreparedWordSearch.next kind doc todo seen
    todo := next.todo
    seen := next.seen
  unless terminal do throwError "test search failed to terminate"
  for (pending, visited) in path.toList.reverse do
    discard <| PreparedWordSearch.close kind doc pending visited
  let (result, proof) ← PreparedWordSearch.finish kind doc seeds (← mkListLit (mkConst ``String) [])
  unless proof.isConst do throwError "search result was not named"
  let completed ← PreparedWordSearch.get kind doc seeds (← mkListLit (mkConst ``String) [])
  return (result, completed.steps)

run_cmd liftTermElabM do
  unless (← search .leaf (mkConst ``seed)) == (true, 2) do throwError "sealed child not visited"
  unless (← search .leaf (mkConst ``cycleSeed)) == (false, 3) do throwError "leaf cycle changed"
  unless (← search .node (mkConst ``cycleSeed)) == (false, 3) do throwError "node cycle changed"
  unless (← search .leaf (mkConst ``missingSeed)) == (true, 3) do throwError "missing name swallowed hit"
  unless (← search .node (mkConst ``missingSeed)) == (true, 2) do throwError "missing name swallowed node"

achates_tv_word_search_close "leaf" doc seed ([] : List String)
achates_tv_word_search_finish "leaf" doc seed nil

/-- error: tv.words.search.kind -/
#guard_msgs in
achates_tv_word_search_step "other" doc seed nil

def leafSeed : List String := ["Leaf"]
def visited : List String := ["other"]
achates_tv_source leafSeed
achates_tv_source visited
achates_tv_uncons leafSeed
achates_tv_contains visited "Leaf"
achates_tv_word_search_step "leaf" doc leafSeed visited
/-- error: tv.words.search.initial.seen -/
#guard_msgs in
achates_tv_word_search_finish "leaf" doc leafSeed visited

def otherDoc : Sem.Ir.Doc := doc
/-- error: tv.words.search.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedWordSearch.equation .leaf (mkConst ``otherDoc) (mkConst ``seed)

/-- error: tv.words.search.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `queue (← inferType (mkConst ``seed)) fun queue => do
    PreparedWordSearch.step .leaf (mkConst ``doc) queue (mkConst ``nil)

end AchatesProof.Tv.PreparedWordSearchTests
