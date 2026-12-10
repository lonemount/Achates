import Lean

/-! Method-local routing for the independent forward walk. A root reads only
its reached rows, retaining their first-discovery order. No proof is stored. -/
namespace AchatesProof.Tv.MethodAssociations
open Lean

abbrev Key := String × Expr

structure Row where
  ordinal : Nat
  method : Expr
  model : Expr
  deriving Inhabited

structure Index where
  count : Nat := 0
  rows : Std.HashMap Key Row := {}
  dependencies : Std.HashMap Key (Std.HashSet Key) := {}

/-- Repeated discovery keeps the original representative and ordinal. -/
def Index.record (index : Index) (key : Key) (method model : Expr) : Index :=
  if index.rows.contains key then index else
    {index with
      count := index.count + 1
      rows := index.rows.insert key {ordinal := index.count, method, model}}

def Index.addDependency (index : Index) (root target : Key) : Index :=
  {index with
    dependencies := index.dependencies.insert root ((index.dependencies.getD root {}).insert target)}

/-- Enumerate the reached graph, never the index of other callers' rows.
Cycles and repeated edges visit each key once. Missing rows are refusals. -/
def Index.reached (index : Index) (root : Key) : Except String (Array Row) := do
  let mut pending := #[root]
  let mut seen : Std.HashSet Key := {}
  let mut rows := #[]
  while let some key := pending.back? do
    pending := pending.pop
    if seen.contains key then continue
    seen := seen.insert key
    let some row := index.rows[key]? | throw "callee has no checked model association"
    rows := rows.push row
    for target in index.dependencies.getD key {} do
      pending := pending.push target
  return rows.qsort (fun a b => a.ordinal < b.ordinal)

end AchatesProof.Tv.MethodAssociations
