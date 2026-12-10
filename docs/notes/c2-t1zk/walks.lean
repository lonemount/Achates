/-
C2-T1zk probe: the words audit preflight's closure walk (`tvCompiledApart?` of
scripts/check_statements.lean) on a model's inert environment, in two forms.

  main     : the script's walk, unchanged (one unit of fuel on every pop, names already seen included).
  repaired : decision C2-T1zk's form (one unit of fuel on each first inspection of a name; a pop of a
             name already seen costs nothing; the refusal fires only when a name not yet inspected is
             left and the fuel is spent).

Both start from the same fuel, the environment's constant count plus one. Besides each result it
counts what the closure walk must visit (distinct names, edges), and, for the term walk of the words
audit (`closeWordsTerm`), how many times each input constant occurs in the closed values (so how many
times the per-occurrence expansion would close it), and the binders those values hold.

Run:  lean --run walks.lean <doc> <module>...     (the modules are the inputs, e.g. Types Consts Funs Ir)
with the input build and the checkout library on LEAN_PATH, as the listing has them.
-/
import Lean
open Lean

def isInput (env : Environment) (inputs : Array Name) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | some i => inputs.contains env.header.moduleNames[i.toNat]!
  | none => false

def native (n : Name) : Bool :=
  n == ``Lean.reduceBool || n == ``Lean.reduceNat || n == ``Lean.ofReduceBool || n == ``Lean.ofReduceNat

/-- One step's inspection, as the script's walk has it: the refusal, or the names it pushes. -/
def inspect (env : Environment) (inputs : Array Name) (n : Name) : Except (Name × String) (Array Name) := do
  if native n then throw (n, "invokes native reduction on its term")
  let some i := env.getModuleIdxFor? n | return #[]
  unless inputs.contains env.header.moduleNames[i.toNat]! do return #[]
  let some ci := env.find? n | return #[]
  let mut out := ci.type.getUsedConstants
  match ci with
  | .defnInfo d =>
    if d.safety != .safe then throw (n, "is no safe definition")
    if (Compiler.getImplementedBy? env n).isSome then throw (n, "has the attribute implemented_by")
    if isExtern env n then throw (n, "has the attribute extern")
    if hasInitAttr env n || isIOUnitInitFn env n then throw (n, "has the attribute init")
    out := out ++ d.value.getUsedConstants
  | .ctorInfo _ | .inductInfo _ | .recInfo _ => pure ()
  | _ => throw (n, "is no definition")
  return out

structure Walk where
  result : Option (Name × String) := none
  pops : Nat := 0
  inspected : Nat := 0
  pushes : Nat := 0
  fuelLeft : Nat := 0

/-- The script's walk on main and on C2-T1zi's branch (lines 152 to 177 there). -/
def walkMain (env : Environment) (inputs : Array Name) (doc : Name) : Walk := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[doc]
  let mut fuel := env.constants.fold (init := 1) fun n _ _ => n + 1
  let mut w : Walk := {}
  while !todo.isEmpty && fuel > 0 do
    fuel := fuel - 1
    w := { w with pops := w.pops + 1 }
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    w := { w with inspected := w.inspected + 1 }
    match inspect env inputs n with
    | .error r => return { w with result := some r, fuelLeft := fuel }
    | .ok more => todo := todo ++ more; w := { w with pushes := w.pushes + more.size }
  if !todo.isEmpty then
    return { w with result := some (todo.back!, "closure walk exhausted before every term was inspected"), fuelLeft := fuel }
  return { w with fuelLeft := fuel }

/-- Decision C2-T1zk's form: the fuel counts inspections, the quantity it is derived from. -/
def walkRepaired (env : Environment) (inputs : Array Name) (doc : Name) : Walk := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[doc]
  let mut fuel := env.constants.fold (init := 1) fun n _ _ => n + 1
  let mut w : Walk := {}
  while !todo.isEmpty do
    w := { w with pops := w.pops + 1 }
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    if fuel == 0 then
      return { w with result := some (n, "closure walk exhausted before every term was inspected"), fuelLeft := fuel }
    fuel := fuel - 1
    seen := seen.insert n
    w := { w with inspected := w.inspected + 1 }
    match inspect env inputs n with
    | .error r => return { w with result := some r, fuelLeft := fuel }
    | .ok more => todo := todo ++ more; w := { w with pushes := w.pushes + more.size }
  return { w with fuelLeft := fuel }

/-- Occurrences of input constants and binder nodes in an expression, as a tree (the way the
term walk visits it: no cache). -/
partial def occ (env : Environment) (inputs : Array Name) (e : Expr) (acc : Std.HashMap Name Nat × Nat) :
    Std.HashMap Name Nat × Nat :=
  match e with
  | .const n _ => if isInput env inputs n then (acc.1.insert n (acc.1.getD n 0 + 1), acc.2) else acc
  | .app f a => occ env inputs a (occ env inputs f acc)
  | .lam _ t b _ | .forallE _ t b _ => occ env inputs b (occ env inputs t (acc.1, acc.2 + 1))
  | .letE _ t v b _ => occ env inputs b (occ env inputs v (occ env inputs t (acc.1, acc.2 + 1)))
  | .mdata _ b | .proj _ _ b => occ env inputs b acc
  | _ => acc

def showResult : Option (Name × String) → String
  | none => "none (the closure passes)"
  | some (n, why) => s!"refused: {n} {why}"

def main (args : List String) : IO UInt32 := do
  let doc :: mods := args | IO.eprintln "usage: walks.lean <doc> <module>..."; return 2
  initSearchPath (← findSysroot)
  let inputs := mods.toArray.map String.toName
  let env ← importModules (inputs.map fun m => { module := m : Import }) {} (loadExts := false)
  let n := env.constants.fold (init := 0) fun n _ _ => n + 1
  let nIn := env.constants.fold (init := 0) fun k c _ => if isInput env inputs c then k + 1 else k
  IO.println s!"environment constants: {n} (fuel {n + 1}); of the input modules {nIn}, of the others {n - nIn}"
  let doc := doc.toName
  for (label, w) in [("main", walkMain env inputs doc), ("repaired", walkRepaired env inputs doc)] do
    IO.println s!"{label}: {showResult w.result}; pops {w.pops}, first inspections {w.inspected}, pushes {w.pushes}, fuel left {w.fuelLeft}"
  -- The input definitions the closure reaches, their kinds, and the term walk's occurrences.
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[doc]
  let mut kinds : Std.HashMap String Nat := {}
  let mut acc : Std.HashMap Name Nat × Nat := ({}, 0)
  while !todo.isEmpty do
    let c := todo.back!
    todo := todo.pop
    if seen.contains c then continue
    seen := seen.insert c
    unless isInput env inputs c do continue
    let some ci := env.find? c | continue
    let kind := match ci with
      | .defnInfo _ => "definition" | .thmInfo _ => "theorem" | .opaqueInfo _ => "opaque"
      | .axiomInfo _ => "axiom" | .ctorInfo _ => "constructor" | .inductInfo _ => "inductive"
      | .recInfo _ => "recursor" | .quotInfo _ => "quotient"
    kinds := kinds.insert kind (kinds.getD kind 0 + 1)
    todo := todo ++ ci.type.getUsedConstants
    if let .defnInfo d := ci then
      acc := occ env inputs d.value acc
      todo := todo ++ d.value.getUsedConstants
  IO.println s!"input constants reached, by kind: {kinds.toList.toArray.qsort (fun a b => a.1 < b.1)}"
  let hist : Std.HashMap Nat Nat := acc.1.fold (init := {}) fun h _ k => h.insert k (h.getD k 0 + 1)
  IO.println s!"input constants by occurrences in the closed values (occurrences, constants): {hist.toList.toArray.qsort (fun a b => a.1 < b.1)}"
  IO.println s!"binder nodes in the input values reached: {acc.2}"
  return 0
