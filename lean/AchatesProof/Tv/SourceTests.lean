import AchatesProof.Tv.Source

namespace AchatesProof.Tv.SourceTests
open Lean Meta Elab Command

def first : List Nat := [7, 3, 7]
def empty : List Nat := []
def last : List Nat := [9]
def middle : List Nat := List.flatten [empty, last]
def whole : List Nat := List.flatten [first, middle, first]
def alias : List Nat := whole
-- List notation introduces local lets once its spine is long enough.
def withLets : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

achates_tv_source withLets

-- A parent cannot silently prepare an unmentioned child.
/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_source middle

achates_tv_source first
achates_tv_source empty
achates_tv_source last
achates_tv_source middle
achates_tv_source whole
achates_tv_source alias
achates_tv_source alias

-- The aggregate keeps exact child expressions, duplicates, and their order.
-- Its certificate is named, and so are the one-step link and the count.
run_cmd liftTermElabM do
  let node ← Source.get (mkConst ``whole)
  unless node.size == 7 && node.equation.isConst && node.length.isConst &&
      node.lengthEquation.isConst do throwError "source facts must be named"
  let .join children := node.shape | throwError "flatten was reduced"
  unless children == #[mkConst ``first, mkConst ``middle, mkConst ``first] do
    throwError "source order or child names changed"
  let query ← mkAppM ``List.length #[mkConst ``whole]
  unless ← isDefEq (← inferType node.lengthEquation) (← mkEq query (mkNatLit 7)) do
    throwError "wrong source length"
  let link ← Source.get (mkConst ``alias)
  let .link target := link.shape | throwError "alias was expanded recursively"
  unless target == mkConst ``whole do throwError "alias target changed"

def m : Sem.Ir.MethodRecord := .refused "m" []
def methods : List Sem.Ir.MethodRecord := [m, m]
def doc : Sem.Ir.Doc := {methods := methods}

achates_tv_source methods
achates_tv_source doc.methods
achates_tv_source doc.classes
achates_tv_source doc.constants

run_cmd liftTermElabM do
  let query ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc]
  let node ← Source.get query
  unless node.size == 2 do throwError "wrong document link"
  let .link target := node.shape | throwError "document field was flattened"
  unless target == mkConst ``methods do throwError "wrong document field"

-- Equivalent, unrelated queries do not alias the prepared tree.
def unpreparedAlias : List Nat := whole
/-- error: tv.source.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Source.get (mkConst ``unpreparedAlias)

/-- error: tv.source.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `items (mkApp (mkConst ``List [Level.zero]) (mkConst ``Nat)) fun items => do
    discard <| Source.prepare items

-- Check both literal bounds without embedding a large document in the build.
-- The overflowing spine is rejected before any certificate is published.
run_cmd liftTermElabM do
  let literal ← mkListLit (mkConst ``Nat) (List.replicate Source.limit (mkNatLit 0))
  let node ← Source.prepare literal
  unless node.size == Source.limit do throwError "bound itself was refused"

/-- error: tv.source.bound -/
#guard_msgs in
run_cmd liftTermElabM do
  let literal ← mkListLit (mkConst ``Nat) (List.replicate (Source.limit + 1) (mkNatLit 0))
  discard <| Source.prepare literal

run_cmd liftTermElabM do
  let literal ← mkListLit (mkConst ``Nat) (List.replicate (Source.limit + 1) (mkNatLit 0))
  if (← Source.find? literal).isSome then throwError "failed node was retained"

-- The same bound applies to a parent, even when every child is empty.
run_cmd liftTermElabM do
  let listType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Nat)
  let children ← mkListLit listType (List.replicate Source.limit (mkConst ``empty))
  let source ← mkAppM ``List.flatten #[children]
  let node ← Source.prepare source
  unless node.size == 0 do throwError "empty children changed length"

/-- error: tv.source.bound -/
#guard_msgs in
run_cmd liftTermElabM do
  let listType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Nat)
  let children ← mkListLit listType (List.replicate (Source.limit + 1) (mkConst ``empty))
  discard <| Source.prepare (← mkAppM ``List.flatten #[children])

-- Computation is not a writer part; it must not be normalized into one.
def computed : List Nat := List.replicate 3 0
/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_source computed

/-- error: tv.source.type -/
#guard_msgs in
achates_tv_source (3 : Nat)

/-- error: tv.source.lets -/
#guard_msgs in
run_cmd liftTermElabM do
  let listType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Nat)
  let nil ← mkListLit (mkConst ``Nat) []
  let mut source := nil
  for _ in [:Source.limit + 1] do source := mkLet `unused listType nil source
  discard <| Source.prepare source

end AchatesProof.Tv.SourceTests
