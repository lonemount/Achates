import AchatesProof.Tv.TotalReader

namespace Sem.Tv.TotalReaderTests
open Lean Meta Elab Tactic

elab "total_reader_test" : tactic => withoutRecover do
  let goal ← getMainGoal
  let target ← goal.getType
  unless target.isAppOfArity ``AbsTotal 4 do throwError "expected AbsTotal"
  let a := target.getAppArgs
  let proof ← AchatesProof.Tv.TotalReader.build a[0]! a[1]! a[2]! a[3]!
  goal.assign proof
  replaceMainGoal []

elab "ctor_total_reader_test" : tactic => withoutRecover do
  let goal ← getMainGoal
  let target ← goal.getType
  unless target.isAppOfArity ``CtorTotal 4 do throwError "expected CtorTotal"
  let a := target.getAppArgs
  let ty ← mkAppM ``Ty.cls #[a[1]!]
  let proof ← AchatesProof.Tv.TotalReader.buildCtor a[0]! ty a[2]! a[3]!
  goal.assign proof
  replaceMainGoal []

example (doc : Ir.Doc) : AbsTotal doc .I JInt := by total_reader_test
example (doc : Ir.Doc) : AbsTotal doc .J JLong := by total_reader_test
example (doc : Ir.Doc) : AbsTotal doc .Z Bool := by total_reader_test
example (doc : Ir.Doc) : AbsTotal doc .B JByte := by total_reader_test
example (doc : Ir.Doc) : AbsTotal doc .S JShort := by total_reader_test
example (doc : Ir.Doc) : AbsTotal doc .C JChar := by total_reader_test
example (doc : Ir.Doc) : AbsTotal doc (.arr (.arr .C)) (JArrayRef (JArrayRef JChar)) := by
  total_reader_test

-- A P2-style operation with unchanged descriptor cannot inherit a
-- certificate merely because its carrier has the right Lean type.
abbrev noneInt : Abs JInt := {abs := fun _ _ _ => none,descr := {ty := .I}}

/-- error: totality law requires the actual library instance -/
#guard_msgs in
example (doc : Ir.Doc) : @AbsTotal doc .I JInt noneInt := by total_reader_test

abbrev noneArray : Abs (JArrayRef JInt) := {
  abs := fun _ _ _ => none,nul := some none,descr := {ty := .arr .I}}

/-- error: totality law requires the actual library instance -/
#guard_msgs in
example (doc : Ir.Doc) : @AbsTotal doc (.arr .I) (JArrayRef JInt) noneArray := by
  total_reader_test

achates_class "total.Child" Child ("chars" : JArrayRef JChar)
achates_class "total.Holder" Holder ("count" : JInt) ("child" : Option Child)
  ("optional" : JArrayRef JLong, true, false)

def doc : Ir.Doc := {classes := [
  {name := "total.Child",kind := "final",fields := [{name := "chars",ty := .arr .C}]},
  {name := "total.Holder",kind := "class",fields := [
    {name := "count",ty := .I},{name := "child",ty := .cls "total.Child"},
    {name := "optional",ty := .arr .J,nullable := true}]}]}

-- No successful field decoding or application is assumed. The child law
-- includes a C array, whose Lean element carrier is also JShort.
example : AbsTotal doc (.cls "total.Child") (Option Child) := by total_reader_test
theorem holder_total : AbsTotal doc (.cls "total.Holder") (Option Holder) := by total_reader_test
theorem holder_ctor_total : CtorTotal doc "total.Holder" (Option Holder) := by ctor_total_reader_test

-- A pre-delegation scalar write is retained; the constructor law does not
-- impose a zero-value premise on primitive fields.
example : Abs.ctorAbs doc {next := 1,objs := [(0,.obj "total.Holder" [
    (("total.Holder","count"),.int 42#32),(("total.Holder","child"),.ref none),
    (("total.Holder","optional"),.ref none)])]} (.ref (some 0)) =
    some (some (Holder.mk 42#32 none none)) := by rfl

def childDoc : Ir.Doc := {doc with classes := doc.classes ++ [
  {name := "total.Subclass",kind := "final",super := "total.Holder"}]}

-- P3 is refused by the proof's exact-tag obligation, not by a signature
-- guard or a new supported-family comparison in production Sem.sigOk.
example : True := by
  fail_if_success
    have : AbsTotal childDoc (.cls "total.Holder") (Option Holder) := by total_reader_test
  trivial

abbrev noneObject : Abs (Option Holder) := {
  abs := fun _ _ _ => none,nul := some none,descr := Abs.descr (α := Option Holder)}

example : True := by
  fail_if_success
    have : @AbsTotal doc (.cls "total.Holder") (Option Holder) noneObject := by total_reader_test
  trivial

abbrev noneCtor : Abs (Option Holder) := {
  abs := Abs.abs (α := Option Holder),ctorAbs := fun _ _ _ => none,
  nul := some none,descr := Abs.descr (α := Option Holder)}

example : True := by
  fail_if_success
    have : @CtorTotal doc "total.Holder" (Option Holder) noneCtor := by ctor_total_reader_test
  trivial

achates_class "node.LeafA" LeafA ("value" : JInt)
achates_class "node.LeafB" LeafB ("xs" : JArrayRef (JArrayRef JChar), true, false)
achates_node "node.Root" Node ("node.LeafA" LeafA) ("node.LeafB" LeafB)

def nodeDoc : Ir.Doc := {classes := [
  {name := "node.Root",kind := "abstract",«sealed» := some ["node.Middle","node.LeafB"]},
  {name := "node.Middle",kind := "abstract",super := "node.Root",«sealed» := some ["node.LeafA"]},
  {name := "node.LeafA",kind := "final",super := "node.Middle",fields := [{name := "value",ty := .I}]},
  {name := "node.LeafB",kind := "final",super := "node.Root",fields := [
    {name := "xs",ty := .arr (.arr .C),nullable := true}]}]}

-- Exercise the indexed evaluator on the total-reader wrapper, including
-- concrete records outside the marked traversal. They must not disappear.
elab "total_tags_test" : tactic => do
  let goal ← getMainGoal
  let target ← goal.getType
  let proof ← AchatesProof.Tv.ClassFacts.eq target.getAppArgs[1]! target.getAppArgs[2]!
  goal.assign proof
  replaceMainGoal []

example : nodeTags nodeDoc "node.Root" ["node.LeafA", "node.LeafB"] = true := by total_tags_test
example : nodeTags nodeDoc "node.Root" ["node.LeafA"] = false := by total_tags_test
def outsideNodeDoc : Ir.Doc := {nodeDoc with classes := nodeDoc.classes ++ [
  {name := "node.Outside",kind := "final",super := "node.Root"}]}
example : nodeTags outsideNodeDoc "node.Root" ["node.LeafA", "node.LeafB"] = false := by total_tags_test

theorem node_total : AbsTotal nodeDoc (.cls "node.Root") (Option Node) := by total_reader_test

-- One unrelated incomplete chain disables the shared table, not the
-- known-prefix rules or the total reader for this complete closed tree.
def incompleteNodeDoc : Ir.Doc := {nodeDoc with classes := nodeDoc.classes ++ [
  {name := "other.Unknown",super := "platform.Missing"}]}
example : AbsTotal incompleteNodeDoc (.cls "node.Root") (Option Node) := by total_reader_test
example : True := by
  fail_if_success
    have : AbsTotal outsideNodeDoc (.cls "node.Root") (Option Node) := by total_reader_test
  trivial

abbrev noneNode : Abs (Option Node) := {
  abs := fun _ _ _ => none,nul := some none,descr := Abs.descr (α := Option Node)}

example : True := by
  fail_if_success
    have : @AbsTotal nodeDoc (.cls "node.Root") (Option Node) noneNode := by total_reader_test
  trivial

#print axioms holder_total
#print axioms holder_ctor_total
#print axioms node_total

end Sem.Tv.TotalReaderTests
