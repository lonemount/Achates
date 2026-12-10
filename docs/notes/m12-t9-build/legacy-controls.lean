import AchatesProof.TvCheck.Replay
open Lean AchatesProof.TvCheck
 def main (args : List String) : IO UInt32 := do
  let [root, pkg, mode] := args | return 2
  let paths ← replayPaths root
  let build := System.FilePath.mk pkg / ".lake/build/lib/lean"
  searchPathRef.set (if mode == "library" then build :: paths else paths ++ [build])
  let l ← importModules #[{ module := `AchatesProof }] {} (loadExts := false)
  let p ← importModules #[{ module := if mode == "forge" then `Funs else `Tv }] {} (loadExts := false)
  if mode == "kernel-dep" then
    let some (.thmInfo ci) := p.checked.get.find? `tvcheck.Plant.value.tv | return 2
    let fresh := `theoremAlone
    match p.toKernelEnv.addDeclCore 0 0 (.thmDecl { ci with name := fresh, all := [fresh] }) none with
    | .ok _ => IO.println "theorem-alone: accepted"; return 0
    | .error _ => IO.println "theorem-alone: refused"; return 1
  let n : Std.HashMap Name ConstantInfo := p.constants.map₁.fold
    (fun n k ci => if l.contains k then n else n.insert k ci) {}
  try
    let r ← l.toKernelEnv.replay n
    unless (r.find? (if mode == "forge" then `tvcheck.Plant.W else `tvcheck.Plant.value.tv)).isSome do return 2
    IO.println s!"legacy {mode}: accepted"
    return 0
  catch e => IO.eprintln e.toString; return 1
