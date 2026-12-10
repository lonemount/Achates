import AchatesProof.Tv.ValueLayout
import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ReadIndex
import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.StaticFacts

/-! Small checks of the closed metadata certificates, including exact lookup
bodies, duplicate ids, cycles, outlines, absent targets and literal prefixes. -/
namespace AchatesProof.Tv.DocumentFactsTests
open Lean Meta Elab Tactic

def namedZero : Nat := 0

run_cmd Command.liftTermElabM do
  let named ← DocumentFacts.namedValue (mkNatLit 0)
  let query := mkConst ``namedZero
  let first ← DocumentFacts.equation query named
  let second ← withTransparency .reducible <| DocumentFacts.equation query (mkNatLit 0)
  unless (← inferType first) == (← mkEq query named) &&
      (← inferType second) == (← mkEq query (mkNatLit 0)) do
    throwError "equation cache used a certificate for a different proposition"
  let refused ← try
    discard <| DocumentFacts.equation query (mkNatLit 1)
    pure false
  catch _ => pure true
  unless refused do throwError "equation cache accepted a false proposition"

elab "metadata_equation" : tactic => do
  let goal ← getMainGoal
  goal.withContext do
    let target ← goal.getType
    unless target.isAppOfArity ``Eq 3 do throwError "expected a metadata equation"
    let query := target.getAppArgs[1]!
    let args := query.getAppArgs
    let proof ← if query.isAppOfArity ``Sem.reads 2 then
        pure (← ReadIndex.equation args[0]! args[1]!).2
      else if query.isAppOfArity ``Sem.findMethod 2 then
        let some proof ← MethodLookup.checked? args[0]! args[1]! target.getAppArgs[2]!
          | throwError "lookup metadata disagrees"
        pure proof
      else if query.isAppOf ``List.contains then
        pure (← LiteralString.contains args[2]! args[3]!).2
      else pure (← withTransparency .reducible <| ClassFacts.equation query).2
    unless ← isDefEq (← inferType proof) target do throwError "metadata equation disagrees"
    goal.assign proof
  replaceMainGoal []

def cycle : Sem.Ir.Doc := {
  methods := [
    .lifted { id := "root", body := [.call "loop" []] },
    .lifted { id := "loop", body := [.call "root" []], outlines := [
      { id := 0, body := [.assign "x" (.load (.static "K" "x" .I))] }] },
    .refused "refused" []]
  constants := [.scalar "K" "x" .I "7"] }

def duplicate : Sem.Ir.Doc := { methods := [
  .lifted { id := "d" },
  .lifted { id := "d", body := [.assign "x" (.load (.static "K" "x" .I))] }] }

def empty : Sem.Ir.Doc := { methods := [.lifted { id := "root" }] }

theorem cycle_reads : Sem.reads cycle "root" = [⟨"K","x",.I⟩] := by metadata_equation
theorem replay_reads : Sem.reads cycle "root" = [⟨"K","x",.I⟩] := by metadata_equation
example : Sem.reads cycle "loop" = [⟨"K","x",.I⟩] := by metadata_equation
example : Sem.reads cycle "missing" = [] := by metadata_equation
example : Sem.reads empty "root" = [] := by metadata_equation
example : Sem.reads duplicate "d" = [⟨"K","x",.I⟩] := by metadata_equation
example : Sem.findMethod duplicate "d" = some (.lifted { id := "d" }) := by metadata_equation
example : Sem.findMethod duplicate "missing" = none := by metadata_equation
example : True := by
  fail_if_success
    have : Sem.findMethod duplicate "d" = some (.lifted { id := "d", body := [.ret none] }) := by
      metadata_equation
  trivial
-- The normalized id index must keep UTF-8, prefixes and first-match lookup.
def unicode : Sem.Ir.Doc := { methods := [
  .lifted {id := "λ雪"}, .lifted {id := "λ雪x"}, .lifted {id := "λ雪", body := [.ret none]}] }
example : Sem.findMethod unicode "λ雪" = some (.lifted {id := "λ雪"}) := by metadata_equation
example : Sem.findMethod unicode "λ雪x" = some (.lifted {id := "λ雪x"}) := by metadata_equation
example : Sem.findMethod unicode "λ雪y" = none := by metadata_equation

example : ["prefix", "λ雪", "long-prefix"].contains "prefix" = true := by metadata_equation
example : ["prefix", "λ雪", "long-prefix"].contains "prefixes" = false := by metadata_equation
example : ["prefix", "λ雪", "long-prefix"].contains "λ雨" = false := by metadata_equation
example : ["prefix", "λ雪", "long-prefix"].contains "λ雪" = true := by metadata_equation
example : ([] : List String).contains "" = false := by metadata_equation
example : Sem.Tv.constantsCoverReads cycle "root" = true := by
  run_tac (← getMainGoal).assign (← StaticFacts.coverage (mkConst ``cycle) (mkStrLit "root"))

-- Class selection retains first-match semantics, Unicode and absent names.
def classes : Sem.Ir.Doc := {classes := [
  {name := "λ雪", kind := "class", fields := [{name := "x", ty := .I}]},
  {name := "λ雪", fields := [{name := "wrong", ty := .J}]},
  {name := "Child", super := "λ雪"},
  {name := "Leaf", kind := "class", fields := [{name := "x", ty := .I}]},
  {name := "Loop", super := "Loop"},
  {name := "Root", «sealed» := some ["Left", "Right"]},
  {name := "Left", super := "Root"}, {name := "Right", super := "Root"}]}
example : Sem.findClass classes "λ雪" = some {name := "λ雪", kind := "class", fields := [{name := "x", ty := .I}]} := by metadata_equation
example : Sem.findClass classes (Sem.methodClass {id := "Child#f()V"}) = some {name := "Child", super := "λ雪"} := by metadata_equation
example : Sem.classChain classes (Sem.methodClass {id := "Child#f()V"}) = Sem.classChain classes "Child" := by metadata_equation
example : Sem.findClass classes (Sem.methodClass {id := "Missing#f()V"}) = none := by metadata_equation
example : Sem.findClass classes "λ雨" = none := by metadata_equation
example : Sem.classChain classes "Loop" = none := by metadata_equation
example : Sem.classChain classes "Missing" = none := by metadata_equation
example : Sem.classChain classes "java.lang.Record" = some [] := by metadata_equation
example : Sem.fieldsOf classes "Child" = some [(("λ雪", "x"), {name := "x", ty := .I})] := by metadata_equation
example : Sem.subclass classes "Child" "λ雪" = some true := by metadata_equation
example : Sem.subclass classes "Child" "Missing" = none := by metadata_equation
example : Sem.plainClass classes {name := "λ雪", kind := "class"} = false := by metadata_equation
example : Sem.plainClass classes {name := "Leaf", kind := "class"} = true := by metadata_equation
example : Sem.variants classes "Root" = some ["Left", "Right"] := by metadata_equation
example : Sem.variantClass classes {name := "Left", super := "Root"} = true := by metadata_equation
example : Sem.Tv.noValueClassesGuarded classes = false := by metadata_equation
example : Sem.Tv.valueLayoutGuarded classes = true := by metadata_equation
example : Sem.valueClass classes "Left" = true := by metadata_equation
example : Sem.shapeOk classes (.object "Child" [{name := "x", ty := .I, nullable := false, unsigned := false}]) = false := by metadata_equation
example : Sem.shapeOk classes (.object "Leaf" [{name := "x", ty := .I, nullable := false, unsigned := false}]) = true := by metadata_equation
example : Sem.shapeOk classes (.node "Root" ["Left", "Right"]) = true := by metadata_equation
example : Sem.shapeOk classes (.node "Root" ["Right", "Left"]) = false := by metadata_equation
example (heap : Sem.Heap) : Sem.accepts classes heap (.cls "Child") (.ref none) = true := by metadata_equation
example : Sem.bridgeTy classes (.cls "Child") = some (.obj "Child" [("x", .int)]) := by metadata_equation
example : True := by
  fail_if_success
    have : Sem.findClass classes "λ雪" = some {name := "λ雪"} := by metadata_equation
  trivial

-- Sealed class typing filters the class table by a closed chain predicate.
-- Certify the filter before a surrounding fold can unfold its tail again.
example : classes.classes.filter (fun c => (Sem.subclass classes c.name "Root").getD false) =
    [{name := "Root", «sealed» := some ["Left", "Right"]},
      {name := "Left", super := "Root"}, {name := "Right", super := "Root"}] := by metadata_equation
example : (classes.classes.filter (fun c => (Sem.subclass classes c.name "Root").getD false)).all
    (fun c => c.sealed.isNone || c.fields.isEmpty) = true := by metadata_equation
example : Sem.classTypeAt classes 9 true "Missing" = false := by metadata_equation
example : Sem.classTypeAt classes 9 false "" = false := by metadata_equation
example : Sem.classTypeAt classes 9 false "Root" = true := by metadata_equation
example : Sem.classTypeAt classes 9 true "Root" = true := by metadata_equation
example : True := by
  fail_if_success
    have : Sem.classTypeAt classes 9 false "Root" = false := by metadata_equation
  trivial

-- The ancestry column preserves duplicate rows, Unicode and exact prefixes.
example : AchatesProof.Tv.ClassFacts.treeNodes classes {name := "Root"} =
    [{name := "Root", «sealed» := some ["Left", "Right"]},
      {name := "Left", super := "Root"}, {name := "Right", super := "Root"}] := by metadata_equation
example : AchatesProof.Tv.ClassFacts.treeNodes classes {name := "λ雪"} =
    [{name := "λ雪", kind := "class", fields := [{name := "x", ty := .I}]},
      {name := "λ雪", fields := [{name := "wrong", ty := .J}]},
      {name := "Child", super := "λ雪"}] := by metadata_equation
example : AchatesProof.Tv.ClassFacts.treeNodes classes {name := "λ"} = [] := by metadata_equation

-- Recursive field and sealed-variant dependencies have no positive typing
-- result at any fuel. An acyclic document with the same name stays distinct.
def typeCycles : Sem.Ir.Doc := {classes := [
  {name := "Self", fields := [{name := "next", ty := .cls "Self", isFinal := true}]},
  {name := "Tree", «sealed» := some ["Cons", "Nil"]},
  {name := "Cons", super := "Tree", fields := [{name := "tail", ty := .cls "Tree", isFinal := true}]},
  {name := "Nil", super := "Tree"},
  {name := "P", fields := [{name := "q", ty := .cls "Q", isFinal := true}]},
  {name := "Q", fields := [{name := "p", ty := .cls "P", isFinal := true}]},
  {name := "Leaf", fields := [{name := "x", ty := .I, isFinal := true}]},
  {name := "Holder", fields := [{name := "v", ty := .cls "Leaf", isFinal := true}]}]}
example : (some ({name := "Holder"} : Sem.Ir.Class)).any
    (fun c => Sem.valueClass typeCycles c.name) = true := by metadata_equation
example : (some ({name := "Self"} : Sem.Ir.Class)).any
    (fun c => Sem.valueClass typeCycles c.name) = false := by metadata_equation
example : (none : Option Sem.Ir.Class).any
    (fun c => Sem.valueClass typeCycles c.name) = false := by metadata_equation
example : ((some "Holder") >>= fun name =>
    if Sem.valueClass typeCycles name then some true else none) = some true := by metadata_equation
example : ((none : Option String) >>= fun name =>
    if Sem.valueClass typeCycles name then some true else none) = none := by metadata_equation
example : Sem.classTypeAt typeCycles 9 false "Self" = false := by metadata_equation
example : Sem.classTypeAt typeCycles 9 true "Self" = false := by metadata_equation
example : Sem.classTypeAt typeCycles 9 false "Cons" = false := by metadata_equation
example : Sem.classTypeAt typeCycles 9 true "Tree" = false := by metadata_equation
example : Sem.classTypeAt typeCycles 9 false "P" = false := by metadata_equation
example : Sem.Tv.valueLayoutGuarded typeCycles = true := by metadata_equation
example : Sem.valueClass typeCycles "Holder" = true := by metadata_equation
def acyclic : Sem.Ir.Doc := {classes := [{name := "Self"}]}
example : Sem.classTypeAt acyclic 9 false "Self" = true := by metadata_equation
example : True := by
  fail_if_success
    have : Sem.classTypeAt typeCycles 9 false "Self" = true := by metadata_equation
  trivial

end AchatesProof.Tv.DocumentFactsTests
