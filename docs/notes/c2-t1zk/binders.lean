/- C2-T1zk probe: the binders in the values of the module Ir's definitions (their kind and type head, and their deepest nesting).
   Run:  lean --run binders.lean <module>...   (the input modules), with LEAN_PATH as walks.lean has it. -/
import Lean
open Lean

partial def scan (e : Expr) (depth : Nat) (acc : Nat × Std.HashMap String Nat) : Nat × Std.HashMap String Nat :=
  let note (k : String) (_n : Name) (ty : Expr) (acc : Nat × Std.HashMap String Nat) :=
    let head := match ty.getAppFn with
      | .const c _ => toString c | .letE .. => "<let>" | .proj .. => "<proj>" | .fvar .. => "<fvar>"
      | .bvar .. => "<bvar>" | .sort .. => "<sort>" | .forallE .. => "<forall>" | _ => "<other>"
    let key := s!"{k} : {head} _"
    (max acc.1 (depth + 1), acc.2.insert key (acc.2.getD key 0 + 1))
  match e with
  | .app f a => scan a depth (scan f depth acc)
  | .lam n t b _ => scan b (depth + 1) (scan t depth (note "lam" n t acc))
  | .forallE n t b _ => scan b (depth + 1) (scan t depth (note "forall" n t acc))
  | .letE n t v b _ => scan b (depth + 1) (scan v depth (scan t depth (note "let" n t acc)))
  | .mdata _ b | .proj _ _ b => scan b depth acc
  | _ => acc

def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let inputs := args.toArray.map String.toName
  let env ← importModules (inputs.map fun m => { module := m : Import }) {} (loadExts := false)
  let mut acc : Nat × Std.HashMap String Nat := (0, {})
  let mut defsWith := 0
  for (n, ci) in env.constants.map₁.toList do
    let some i := env.getModuleIdxFor? n | continue
    unless inputs.contains env.header.moduleNames[i.toNat]! do continue
    if let .defnInfo d := ci then
      if n.getPrefix == `Ir then
        let before := acc.2.fold (init := 0) fun s _ k => s + k
        acc := scan d.value 0 acc
        if acc.2.fold (init := 0) (fun s _ k => s + k) != before then defsWith := defsWith + 1
  IO.println s!"Ir definitions whose value holds a binder: {defsWith}; deepest binder nesting: {acc.1}"
  IO.println s!"binders by kind and name: {acc.2.toList.toArray.qsort (fun a b => a.1 < b.1)}"
  return 0
