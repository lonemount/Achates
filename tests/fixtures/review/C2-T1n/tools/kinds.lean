import Lean
/-! kinds.lean: every constant of a built package's `Tv` module, one line each: its kind, whether it has a declaration range,
its name's class. Run in the package: `lake env lean --run kinds.lean`. Not a fixture: a tool of run.sh. -/
open Lean

def kindOf : ConstantInfo → String
  | .axiomInfo _ => "axiom" | .defnInfo _ => "def" | .thmInfo _ => "theorem" | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot" | .inductInfo _ => "inductive" | .ctorInfo _ => "constructor" | .recInfo _ => "recursor"

/-- the name with every number replaced by `N`, so that names of one making read alike -/
partial def shape : Name → String
  | .anonymous => ""
  | .str p s => (if p.isAnonymous then "" else shape p ++ ".") ++ s
  | .num p _ => (if p.isAnonymous then "" else shape p ++ ".") ++ "N"

def main : IO UInt32 := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := `Tv }] {} (trustLevel := 0)
  let some idx := env.getModuleIdx? `Tv | do IO.eprintln "kinds: no module Tv"; return 2
  let data := env.header.moduleData[idx.toNat]!
  for ci in data.constants do
    let n := ci.name
    let ranged := (declRangeExt.find? (level := .exported) env n).isSome || (declRangeExt.find? (level := .server) env n).isSome
    IO.println s!"{kindOf ci}\t{if ranged then "range" else "norange"}\t{n}"
  return 0
