import AchatesProof.Tv.SourceAny
import AchatesProof.Tv.SourceUncons
import AchatesProof.Tv.WordReach

namespace AchatesProof.Tv.WordSourceTests
open Lean Meta Elab Command
open Sem.Tv.WordReach

private def graph (fields : Nat) : Sem.Ir.Doc :=
  { classes := [
      { name := "A", fields := List.replicate fields {name := "f", ty := .cls "B"} },
      { name := "B", kind := "class", «sealed» := some [] },
      { name := "Cycle", fields := [{name := "back", ty := .cls "Cycle"}] }] }

private theorem duplicatedFieldHit (copies : Nat) (nonempty : copies > 0) (search : Search) :
    search.go (graph copies) (Sem.wordsClosureFuel (graph copies) ["A", "A"]) ["A", "A"] [] = true := by
  apply go_true search (graph copies) _ "A" (by simp)
  apply Reaches.next (child := "B")
  · cases copies with
    | zero => omega
    | succ n => cases search <;> simp [Search.next, Search.edges, graph, Sem.findClass,
        List.replicate_succ, Sem.wordsTypeNames]
  · apply Reaches.hit
    cases search <;> rfl

example : Sem.wordsNamesLeaf (graph 1) ["A", "A"] = true := duplicatedFieldHit 1 (by decide) .leaf
example : Sem.wordsNamesNode (graph 5) ["A", "A"] = true := duplicatedFieldHit 5 (by decide) .node
example : Sem.wordsNamesLeaf (graph 10) ["A", "A"] = true := duplicatedFieldHit 10 (by decide) .leaf

example (fuel : Nat) : Search.leaf.go (graph 5) fuel ["Cycle"] [] = false := by
  apply go_false Search.leaf (graph 5) (· = "Cycle")
  · rintro _ rfl
    rfl
  · rintro _ rfl n member
    change n ∈ ["Cycle"] at member
    simpa using member
  · simp

def first : List String := ["λ", "other"]
def empty : List String := []
def root : List String := List.flatten [empty, first, empty, first]
def alias : List String := root
def startsLambda (s : String) : Bool := s == "λ"
achates_tv_source first
achates_tv_source empty
achates_tv_source root
achates_tv_source alias

/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_any root startsLambda
achates_tv_any first startsLambda
achates_tv_any empty startsLambda
achates_tv_any root startsLambda
achates_tv_any alias startsLambda

/-- error: tv.uncons.unprepared -/
#guard_msgs in
achates_tv_uncons root
achates_tv_uncons empty
achates_tv_uncons first
achates_tv_uncons root
achates_tv_uncons alias

run_cmd liftTermElabM do
  let fact ← SourceUncons.get (mkConst ``alias)
  let some (head, tail) := fact.headTail | throwError "lost source head"
  unless head == mkStrLit "λ" && fact.equation.isConst do throwError "wrong head certificate"
  unless ← isDefEq tail (toExpr (["other", "λ", "other"] : List String)) do
    throwError "tail lost source order/duplicates"
  let type ← mkEq (mkConst ``alias) (← mkAppM ``List.cons #[head, tail])
  unless ← isDefEq type (← inferType fact.equation) do throwError "wrong decomposition query"
  let any ← SourceAny.get (mkConst ``alias) (mkConst ``startsLambda)
  unless any.value && any.equation.isConst do throwError "any/link result changed"

def unrelated : List String := root
achates_tv_source unrelated
/-- error: tv.uncons.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| SourceUncons.get (mkConst ``unrelated)
/-- error: tv.any.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| SourceAny.get (mkConst ``unrelated) (mkConst ``startsLambda)

-- An empty join needs only its named length, even without head facts for
-- the children. No flatten traversal is needed to finish an empty search.
def emptyOther : List String := []
def emptyTree : List String := List.flatten [emptyOther, emptyOther]
achates_tv_source emptyOther
achates_tv_source emptyTree
achates_tv_uncons emptyTree

run_cmd liftTermElabM do
  let fact ← SourceUncons.get (mkConst ``emptyTree)
  unless fact.headTail.isNone && fact.equation.isConst do throwError "empty length certificate changed"

end AchatesProof.Tv.WordSourceTests
