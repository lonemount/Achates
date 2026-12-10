import Lean
open Lean Elab Command

structure S where
  a : Nat
  b : Bool

structure S0 where

#eval show CoreM Unit from do
  let env ← getEnv
  for pre in [`S, `S0] do
    let names := env.constants.fold (fun (acc : Array Name) n _ => if pre.isPrefixOf n then acc.push n else acc) #[]
    let names := names.qsort (fun a b => a.toString < b.toString)
    IO.println s!"{pre}: {names.toList.map (·.toString)}"
