import AchatesProof.Tv.ClassFacts

/-! Cyclic ancestry is certified through named closure stages. No command
discovers a cycle or reduces the document's ancestry fuel. -/
namespace AchatesProof.Tv.NegativeClassChainTests
open Lean Meta Elab Command Tactic

def a : Sem.Ir.Class := {name := "λA", super := "B"}
def b : Sem.Ir.Class := {name := "B", super := "λA"}
def tail : Sem.Ir.Class := {name := "Tail", super := "λA"}
-- First-match semantics must keep the cyclic class despite this later row.
def shadow : Sem.Ir.Class := {name := "λA", super := "java.lang.Object"}
def classes : List Sem.Ir.Class := [a, b, tail, shadow]
def doc : Sem.Ir.Doc := {classes := classes}
def otherDoc : Sem.Ir.Doc := {classes := classes}
def aName : String := "λA"
def left : List String := [aName]
def empty : List String := []
def right : List String := ["B", "λA"]
def lower : List String := List.flatten [left, empty]
def names : List String := List.flatten [lower, right]
def bad : List String := names
def otherBad : List String := names

achates_tv_source classes
achates_tv_source doc.classes
achates_tv_select classes "λA"
achates_tv_select doc.classes "λA"
achates_tv_select classes "B"
achates_tv_select doc.classes "B"
achates_tv_select classes "Tail"
achates_tv_select doc.classes "Tail"
achates_tv_select classes "Missing"
achates_tv_select doc.classes "Missing"
achates_tv_source left
achates_tv_source empty
achates_tv_source right
achates_tv_source lower
achates_tv_source names
achates_tv_source bad
achates_tv_source otherBad

-- Publishing a result cannot prepare its closure implicitly.
/-- error: tv.class.chain.bad.closed.unprepared -/
#guard_msgs in
achates_tv_class_chain_bad doc bad "λA"
-- A row cannot evaluate missing membership over the bad-name tree.
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_class_bad_member doc bad "λA"
-- A parent cannot prepare its child closures.
/-- error: tv.class.chain.bad.closed.unprepared -/
#guard_msgs in
achates_tv_class_bad_closed doc bad names
-- Nor can a leaf discover its row witnesses.
/-- error: tv.class.chain.bad.member.unprepared -/
#guard_msgs in
achates_tv_class_bad_closed doc bad left

achates_tv_contains left "λA"
achates_tv_contains empty "λA"
achates_tv_contains right "λA"
achates_tv_contains lower "λA"
achates_tv_contains names "λA"
achates_tv_contains bad "λA"
achates_tv_contains left "B"
achates_tv_contains empty "B"
achates_tv_contains right "B"
achates_tv_contains lower "B"
achates_tv_contains names "B"
achates_tv_contains bad "B"
achates_tv_class_bad_member doc bad "λA"
achates_tv_class_bad_member doc bad "B"
achates_tv_class_bad_member doc bad "λA"
achates_tv_class_bad_closed doc bad left
achates_tv_class_bad_closed doc bad empty
achates_tv_class_bad_closed doc bad lower
-- One unprepared sibling still prevents the join.
/-- error: tv.class.chain.bad.closed.unprepared -/
#guard_msgs in
achates_tv_class_bad_closed doc bad names
achates_tv_class_bad_closed doc bad right
achates_tv_class_bad_closed doc bad names
-- An alias still needs its own closure link.
/-- error: tv.class.chain.bad.closed.unprepared -/
#guard_msgs in
achates_tv_class_chain_bad doc bad "λA"
achates_tv_class_bad_closed doc bad bad
achates_tv_class_bad_closed doc bad bad
achates_tv_class_chain_bad doc bad "λA"
achates_tv_class_chain_bad doc bad "B"
achates_tv_class_chain_bad doc bad "λA"
-- An ordinary predecessor can consume the prepared negative completion.
achates_tv_class_chain doc "Tail"

theorem cycle : Sem.classChain doc "λA" = none := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classChain #[mkConst ``doc, mkStrLit "λA"])).2
theorem predecessor : Sem.classChain doc "Tail" = none := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classChain #[mkConst ``doc, mkStrLit "Tail"])).2
theorem every_fuel (fuel : Nat) : Sem.classChain.go doc fuel "B" = none := by
  run_tac do
    let fact ← PreparedClassChain.get (mkConst ``doc) (mkStrLit "B")
    let fuel ← getFVarId (mkIdent `fuel)
    let bound ← mkAppM ``Nat.zero_le #[mkFVar fuel]
    (← getMainGoal).assign (mkAppN fact.complete #[mkFVar fuel, bound])

-- Equal documents and bad-name aliases are distinct preparation keys.
achates_tv_source otherDoc.classes
/-- error: tv.class.chain.bad.member.unprepared -/
#guard_msgs in
achates_tv_class_bad_closed otherDoc bad left
/-- error: tv.class.chain.bad.closed.unprepared -/
#guard_msgs in
achates_tv_class_chain_bad otherDoc bad "λA"
/-- error: tv.class.chain.bad.member.unprepared -/
#guard_msgs in
achates_tv_class_bad_closed doc otherBad left

-- A completed empty closure cannot justify any negative ancestry result.
achates_tv_class_bad_closed doc empty empty
achates_tv_contains empty "λA"
/-- error: tv.class.chain.bad.outside -/
#guard_msgs in
achates_tv_class_chain_bad doc empty "λA"

-- A root stays successful even when it appears in a purported bad set.
def roots : List String := ["java.lang.Object", "java.lang.Record"]
achates_tv_source roots
/-- error: tv.class.chain.bad.root -/
#guard_msgs in
achates_tv_class_bad_member doc roots "java.lang.Object"
/-- error: tv.class.chain.bad.root -/
#guard_msgs in
achates_tv_class_bad_member doc roots "java.lang.Record"
/-- error: tv.class.chain.bad.member.unprepared -/
#guard_msgs in
achates_tv_class_bad_closed doc roots roots
achates_tv_class_chain doc "java.lang.Object"
theorem root : Sem.classChain doc "java.lang.Object" = some [] := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classChain #[mkConst ``doc, mkStrLit "java.lang.Object"])).2

-- An edge leaving the set and a missing class both fail with checked reasons.
def incomplete : List String := ["λA"]
achates_tv_source incomplete
achates_tv_contains incomplete "B"
/-- error: tv.class.chain.bad.escape -/
#guard_msgs in
achates_tv_class_bad_member doc incomplete "λA"
/-- error: tv.class.chain.bad.missing -/
#guard_msgs in
achates_tv_class_bad_member doc bad "Missing"
/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_class_bad_member doc bad "Unselected"

-- A row edge alone does not prove membership of its own source name.
achates_tv_class_bad_member doc bad "Tail"
achates_tv_contains left "Tail"
achates_tv_contains empty "Tail"
achates_tv_contains right "Tail"
achates_tv_contains lower "Tail"
achates_tv_contains names "Tail"
achates_tv_contains bad "Tail"
/-- error: tv.class.chain.bad.outside -/
#guard_msgs in
achates_tv_class_chain_bad doc bad "Tail"

/-- error: tv.class.chain.bad.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (mkConst ``Sem.Ir.Doc) fun input => do
    discard <| PreparedClassChain.prepareBad input (mkConst ``bad) (mkStrLit "λA")
/-- error: tv.class.chain.bad.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (← inferType (mkConst ``bad)) fun input => do
    discard <| PreparedClassChain.prepareBadClosed (mkConst ``doc) input (mkConst ``left)
/-- error: tv.class.chain.bad.type -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedClassChain.prepareBadClosed (mkConst ``doc) (mkConst ``bad)
    (mkConst ``classes)

#print axioms cycle
#print axioms predecessor
#print axioms every_fuel
#print axioms root
end AchatesProof.Tv.NegativeClassChainTests
