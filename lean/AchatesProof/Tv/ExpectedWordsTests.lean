import AchatesProof.Tv.ExpectedWords

namespace Sem.Tv.ExpectedWordsTests
open Ir ExpectedWords

def leaf : Class := {name := "Leaf", kind := "class", super := "java.lang.Object"}
def node : Class := {name := "Node", kind := "abstract", «sealed» := some ["Leaf"]}
def cycle : Class := {name := "Cycle", kind := "final", fields := [{name := "next", ty := .cls "Cycle"}]}
def doc : Doc := {classes := [leaf, node, cycle]}

-- A node's children take part in the leaf search; the node search stops at
-- the same node. Both proofs work for every sufficient fuel, not one fuel.
theorem leafViaNode : LeafResult doc ["Node"] [] 2 true := by
  apply leaf_class doc "Node" [] [] node 1 true (by rfl) (by rfl) (by rfl)
  exact leaf_hit doc "Leaf" [] ["Node"] (by rfl) (by rfl)

theorem nodeHere : NodeResult doc ["Node"] [] 1 true :=
  node_hit doc "Node" [] [] node (by rfl) (by rfl) (by rfl)

example : wordsNamesLeaf doc ["Node"] = true :=
  leaf_of_result doc ["Node"] 2 true leafViaNode (by decide)

example : wordsNamesNode doc ["Node"] = true :=
  node_of_result doc ["Node"] 1 true nodeHere (by decide)

-- A self-cycle finishes when the repeated name is visited. Final is not
-- leaf for this word rule, and a field cycle is not a sealed node.
theorem leafCycle : LeafResult doc ["Cycle"] [] 2 false := by
  apply leaf_class doc "Cycle" [] [] cycle 1 false (by rfl) (by rfl) (by rfl)
  exact leaf_seen doc "Cycle" [] ["Cycle"] 0 false (by rfl) (leaf_done doc ["Cycle"])

theorem nodeCycle : NodeResult doc ["Cycle"] [] 2 false := by
  apply node_class doc "Cycle" [] [] cycle 1 false (by rfl) (by rfl) (by rfl)
  exact node_seen doc "Cycle" [] ["Cycle"] 0 false (by rfl) (node_done doc ["Cycle"])

example : wordsNamesLeaf doc ["Cycle"] = false :=
  leaf_of_result doc ["Cycle"] 2 false leafCycle (by decide)

example : wordsNamesNode doc ["Cycle"] = false :=
  node_of_result doc ["Cycle"] 2 false nodeCycle (by decide)

-- Summarizing several parts adds the initial fuel once. Both a field and a
-- sealed child contribute, even when a search finishes without visiting them.
example : classWeight [[leaf, node], [], [cycle]].flatten = 2 := by rfl
example : wordsClosureFuel doc ["Cycle"] = 7 :=
  fuel_of_facts doc ["Cycle"] 3 2 (by rfl) (by rfl)
example (parts : List (List Class)) :
    classWeight parts.flatten = (parts.map classWeight).sum := classWeight_flatten parts

-- Missing names and already visited names must continue, not suppress a
-- later hit. The same facts also apply when the actual fuel is symbolic.
theorem leafAfterMissing : LeafResult doc ["absent", "Node"] [] 3 true := by
  apply leaf_missing doc "absent" ["Node"] [] 2 true (by rfl) (by rfl) (by rfl)
  apply leaf_class doc "Node" [] ["absent"] node 1 true (by rfl) (by rfl) (by rfl)
  exact leaf_hit doc "Leaf" [] ["Node", "absent"] (by rfl) (by rfl)

theorem nodeAfterMissing : NodeResult doc ["absent", "Node"] [] 2 true := by
  apply node_missing doc "absent" ["Node"] [] 1 true (by rfl) (by rfl)
  exact node_hit doc "Node" [] ["absent"] node (by rfl) (by rfl) (by rfl)

example (fuel : Nat) (enough : 3 ≤ fuel) :
    wordsNamesLeaf.go doc fuel ["absent", "Node"] [] = true := leafAfterMissing fuel enough

example : NodeResult doc ["Node", "Node"] ["Node"] 2 false := by
  apply node_seen doc "Node" ["Node"] ["Node"] 1 false (by rfl)
  exact node_seen doc "Node" [] ["Node"] 0 false (by rfl) (node_done doc ["Node"])

-- Exhaustion alone must not be promotable to a completed search. The
-- original evaluators return false at zero but true at one on this input.
example : wordsNamesLeaf.go doc 0 ["Leaf"] [] = false := rfl
example : ¬ LeafResult doc ["Leaf"] [] 0 false := by
  intro alleged
  have bad := alleged 1 (by decide)
  have good := leaf_hit doc "Leaf" [] [] (by rfl) (by rfl) 1 (by decide)
  rw [good] at bad
  contradiction

example : wordsNamesNode.go doc 0 ["Node"] [] = false := rfl
example : ¬ NodeResult doc ["Node"] [] 0 false := by
  intro alleged
  have bad := alleged 1 (by decide)
  have good := nodeHere 1 (by decide)
  rw [good] at bad
  contradiction

-- Generic empty-queue certificates never inspect a document's classes.
example (unrelated : Doc) : wordsNamesLeaf unrelated [] = false :=
  leaf_of_result unrelated [] 0 false (leaf_done unrelated []) (Nat.zero_le _)
example (unrelated : Doc) : wordsNamesNode unrelated [] = false :=
  node_of_result unrelated [] 0 false (node_done unrelated []) (Nat.zero_le _)

example (unrelated : Doc) (name : String) (missing : findClass unrelated name = none) :
    wordsIsLeaf unrelated name = false := isLeaf_missing unrelated name missing

example : wordsIsLeaf doc "Leaf" = true := by
  rw [isLeaf_of_class doc "Leaf" leaf false (by rfl) (by rfl)]
  rfl

example : wordsIsLeaf {doc with classes := doc.classes ++ [{name := "Child", super := "Leaf"}]} "Leaf" = false := by
  rw [isLeaf_of_class _ "Leaf" leaf true (by rfl) (by rfl)]
  rfl

-- Preserve duplicate records and their source order. An unrelated active
-- id and a refused record contribute nothing, even if the refused id is active.
def first : Method := {
  id := "same", params := [{name := "x", ty := .cls "First"}],
  body := [.ite (.cmp "eq" (.const .I "0") (.const .I "1"))
    [.call "marker" [] (some "cha")] []]}
def second : Method := {id := "same", locals := [{name := "x", ty := .cls "Second"}]}
def inactive : Method := {id := "inactive", locals := [{name := "x", ty := .cls "Unused"}]}
def marker : Method := {
  id := "marker", params := [{name := "m", ty := .cls "Marker", kind := .marker}],
  outlines := [{id := 0, body := [.ret (some (.load (.static "Globals" "k" .I)))]}]}
def parts : List (List MethodRecord) :=
  [[.lifted first, .refused "same" []], [.lifted second, .lifted inactive], [.lifted marker]]
def active : List String := ["same", "marker", "external"]

example : wordsMerge (scans parts.flatten active) =
    {cha := true, names := ["First", "Second"]} := by rfl

example : wordsMerge (scans parts.flatten active) =
    wordsMerge (parts.map fun part => wordsMerge (scans part active)) := by
  rw [scans_flatten, wordsMerge_flatten, List.map_map]
  rfl

example : readRows parts.flatten active = [⟨"Globals", "k", .I⟩] := by rfl

example : readRows parts.flatten active = (parts.map (readRows · active)).flatten :=
  readRows_flatten parts active

example : reads {methods := parts.flatten} "same" = [⟨"Globals", "k", .I⟩] := by
  exact reads_of_rows _ "same" ["same", "marker"] [⟨"Globals", "k", .I⟩] (by rfl) (by rfl)

-- Check the final word list against an explicit expected order. Narrow
-- parameters keep ordinary positions; the marker parameter has no position.
def boundary : Method := {id := "boundary", params := [
  {name := "array", ty := .arr .I}, {name := "narrow", ty := .B},
  {name := "other", ty := .arr .I}, {name := "marker", ty := .cls "Marker", kind := .marker}]}
def boundaryDoc : Doc := {methods := [.lifted boundary]}

theorem boundaryWords : expectedWords boundaryDoc "boundary" =
    [.nonnull 0, .nonnull 2, .unshared 0, .unshared 2, .disjoint 0 2, .inRange 1,
      .clinitOk, .noStackOverflow, .noOom] := by
  have h := of_facts boundaryDoc "boundary" boundary ["boundary"] {} true false false
    (by rfl) (by rfl) (by rfl) (by rfl)
    (leaf_of_result boundaryDoc [] 0 false (leaf_done boundaryDoc []) (Nat.zero_le _))
    (node_of_result boundaryDoc [] 0 false (node_done boundaryDoc []) (Nat.zero_le _))
  exact h

def ctor : Method := {id := "Owner#<init>([IB)V", params := [
  {name := "this", ty := .cls "Owner"}, {name := "array", ty := .arr .I}, {name := "b", ty := .B}]}
def ctorDoc : Doc := {classes := [{name := "Owner", kind := "final"}], methods := [.lifted ctor]}

example : expectedWords ctorDoc ctor.id =
    [.nonnull 1, .unshared 1, .inRange 2, .clinitOk, .noStackOverflow, .noOom] := by
  exact of_facts ctorDoc ctor.id ctor [ctor.id] {names := ["Owner"]} true false false
    (by rfl) (by rfl) (by rfl) (by rfl) (by rfl) (by rfl)

-- All global words, supplied by syntactic dead code, an outline and the
-- transitively activated marker. The later same-id record still contributes
-- a class name even though method selection chooses the first record.
example : expectedWords {doc with methods := parts.flatten} "same" =
    [.nonnull 0, .unshared 0, .clinitOk, .extractedConstants, .closedWorld,
      .noStackOverflow, .noOom] := by
  exact of_facts _ "same" first ["same", "marker"] {cha := true, names := ["First", "Second"]}
    false false false (by rfl) (by rfl) (by rfl) (by rfl) (by rfl) (by rfl)

example (other : Doc) (id : String) (missing : method other id = none) :
    expectedWords other id = [] := of_missing other id missing

example : expectedWords {methods := [.refused "same" [], .lifted first]} "same" = [] :=
  of_missing _ "same" (by rfl)

-- The reader exposes no lazy fallback. Its key contains the whole document
-- expression and id; a certificate for another document or id cannot hit.
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  let words ← mkListLit (mkConst ``Word) [
    mkApp (mkConst ``Word.nonnull) (mkNatLit 0),
    mkApp (mkConst ``Word.nonnull) (mkNatLit 2),
    mkApp (mkConst ``Word.unshared) (mkNatLit 0),
    mkApp (mkConst ``Word.unshared) (mkNatLit 2),
    mkApp2 (mkConst ``Word.disjoint) (mkNatLit 0) (mkNatLit 2),
    mkApp (mkConst ``Word.inRange) (mkNatLit 1),
    mkConst ``Word.clinitOk, mkConst ``Word.noStackOverflow, mkConst ``Word.noOom]
  let source := mkConst ``boundaryDoc
  let id := mkStrLit "boundary"
  if (← AchatesProof.Tv.ExpectedWords.equation? source id).isSome then
    throwError "unexpected preexisting certificate"
  AchatesProof.Tv.ExpectedWords.remember source id words (mkConst ``boundaryWords)
  let (value, proof) ← AchatesProof.Tv.ExpectedWords.equation source id
  unless value == words && proof.isConst do throwError "certificate was not retained by name"
  unless ← isDefEq (← inferType proof) (← mkEq (← mkAppM ``expectedWords #[source, id]) words) do
    throwError "certificate changed type"
  AchatesProof.Tv.ExpectedWords.remember source id words (mkConst ``boundaryWords)
  let (_, again) ← AchatesProof.Tv.ExpectedWords.equation source id
  unless again == proof do throwError "certificate was not reused"
  if (← AchatesProof.Tv.ExpectedWords.equation? (mkConst ``ctorDoc) id).isSome then
    throwError "certificate leaked across documents"
  if (← AchatesProof.Tv.ExpectedWords.equation? source (mkStrLit "elsewhere")).isSome then
    throwError "certificate leaked across ids"

-- Bad evidence is rejected before it can populate a cache entry.
/-- error: tv.words.certificate -/
#guard_msgs in
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  let words ← mkListLit (mkConst ``Word) []
  AchatesProof.Tv.ExpectedWords.remember (mkConst ``ctorDoc) (mkStrLit "wrong")
    words (← mkEqRefl (mkConst ``Bool.true))

/-- error: tv.words.unprepared -/
#guard_msgs in
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  discard <| AchatesProof.Tv.ExpectedWords.equation (mkConst ``ctorDoc) (mkStrLit "wrong")

-- Neither an open query nor open evidence is allowed into the command cache.
/-- error: tv.words.open -/
#guard_msgs in
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  withLocalDeclD `source (mkConst ``Doc) fun source => do
    let id := mkStrLit "boundary"
    let q ← mkAppM ``expectedWords #[source, id]
    AchatesProof.Tv.ExpectedWords.remember source id q (← mkEqRefl q)

/-- error: tv.words.open -/
#guard_msgs in
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  let source := mkConst ``boundaryDoc
  let id := mkStrLit "boundary"
  let q ← mkAppM ``expectedWords #[source, id]
  withLocalDeclD `evidence (← mkEq q q) fun evidence => do
    AchatesProof.Tv.ExpectedWords.remember source id q evidence

/-- error: tv.words.certificate -/
#guard_msgs in
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  AchatesProof.Tv.ExpectedWords.remember (mkConst ``boundaryDoc) (mkStrLit "boundary")
    (← mkListLit (mkConst ``Word) []) (mkConst ``boundaryWords)

-- A failed replacement leaves the checked certificate in place.
open Lean Meta Elab Command in
run_cmd liftTermElabM do
  let (_, proof) ← AchatesProof.Tv.ExpectedWords.equation (mkConst ``boundaryDoc) (mkStrLit "boundary")
  unless ← isDefEq (← inferType proof) (← inferType (mkConst ``boundaryWords)) do
    throwError "rejected replacement changed the certificate"

end Sem.Tv.ExpectedWordsTests
