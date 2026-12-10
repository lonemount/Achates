import AchatesProof.Tv.SourceContains

namespace AchatesProof.Tv.SourceContainsTests
open Lean Meta Elab Command

def name : String := "λ雪"
def first : List String := ["prefix", name, "prefix"]
def empty : List String := []
def last : List String := ["λ雪x", ""]
def middle : List String := List.flatten [empty, last]
def whole : List String := List.flatten [first, middle, first]
def alias : List String := whole

achates_tv_source first
achates_tv_source empty
achates_tv_source last
achates_tv_source middle
achates_tv_source whole
achates_tv_source alias

/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_contains whole "prefix"

achates_tv_contains first "prefix"
achates_tv_contains empty "prefix"
achates_tv_contains last "prefix"
achates_tv_contains middle "prefix"
achates_tv_contains whole "prefix"
achates_tv_contains alias "prefix"
achates_tv_contains alias "prefix"

run_cmd liftTermElabM do
  for (key, expected) in [("λ雪", true), ("λ雪x", true), ("λ雨", false),
      ("prefixes", false), ("", true)] do
    for source in [``first, ``empty, ``last, ``middle, ``whole, ``alias] do
      discard <| SourceContains.prepare (mkConst source) (mkStrLit key)
    let fact ← SourceContains.get (mkConst ``alias) (mkStrLit key)
    unless fact.value == expected && fact.equation.isConst do
      throwError "membership changed or proof was not named"
    let query ← mkAppM ``List.contains #[mkConst ``alias, mkStrLit key]
    unless ← isDefEq (← inferType fact.equation) (← mkEq query (toExpr expected)) do
      throwError "membership provenance disagrees"

def unpreparedAlias : List String := whole
achates_tv_source unpreparedAlias
/-- error: tv.contains.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SourceContains.get (mkConst ``unpreparedAlias) (mkStrLit "prefix")

/-- error: tv.contains.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `xs (mkApp (mkConst ``List [Level.zero]) (mkConst ``String)) fun xs => do
    discard <| SourceContains.prepare xs (mkStrLit "prefix")

-- The same bound applies to membership leaves. A large aggregate reuses
-- named child facts, even for an absent key that must inspect every child.
run_cmd liftTermElabM do
  let string := mkConst ``String
  let list := mkApp (mkConst ``List [Level.zero]) string
  let leaf ← DocumentFacts.namedValue (← mkListLit string
    (List.replicate Source.limit (mkStrLit "x")))
  discard <| Source.prepare leaf
  discard <| SourceContains.prepare leaf (mkStrLit "absent")
  let parent ← DocumentFacts.namedValue (← mkAppM ``List.flatten
    #[← mkListLit list (List.replicate Source.limit leaf)])
  discard <| Source.prepare parent
  let fact ← SourceContains.prepare parent (mkStrLit "absent")
  unless !fact.value && fact.equation.isConst do throwError "bounded join disagrees"

end AchatesProof.Tv.SourceContainsTests
