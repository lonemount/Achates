/-
M8-T5h (plan/M8-tasks.md, "M8-T5h", item 3): every declaration of the named modules, by kind and by whether it has a declaration range, and
the declarations with a range that no command of the file named.

  env -C lean lake env lean --run <this file> [--statement-kinds] <module>...      the source files are read as <module path>.lean from lean/

Output: a table of the counts (kind x has a range / has none), then a line `with a range, no command named it: <declaration> (<kind>) <file>:<line>`
for each declaration that has all of these: a declaration range; neither tag (`AchatesProof.templateOf?`, `AchatesProof.witnessOf?`); and a
selection range whose source text is neither a suffix of the declaration's name (the identifier a person wrote after `theorem`, `def`, `structure`,
with or without the namespace, with or without `_root_.`) nor the keyword `instance` (an anonymous instance has the name Lean gives it; its
declaration is counted on a line of its own, `instance`). `bv_decide`'s certificate axiom has the tactic call's range, whose text is `bv_decide`.
With `--statement-kinds` only a theorem or an axiom can be listed (the kinds that can state something; the library's other kinds with a range are
the structures' constructors and projections, the derived instances, and what `elab`, `macro`, `syntax` and `initialize` define, all written by a
command of the file). A declaration the two macros write has a tag (the check refuses a tag set any other way: scripts/check-proof-statements.sh).
-/
import Lean
import AchatesProof.Templates
open Lean

def kindOf : ConstantInfo → String
  | .axiomInfo _ => "axiom" | .defnInfo _ => "def" | .thmInfo _ => "theorem" | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot" | .inductInfo _ => "inductive" | .ctorInfo _ => "constructor" | .recInfo _ => "recursor"

def userName (n : Name) : Name := (privateToUserName? n).getD n

def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let onlyStatements := args.head? == some "--statement-kinds"
  let args := if onlyStatements then args.tail else args
  let mods : Array Name := args.toArray.map String.toName
  let env ← importModules (mods.map fun m => { module := m : Import }) {}
  let mut counts : Std.HashMap (String × Bool) Nat := {}
  let mut odd : Array String := #[]
  let mut tags := 0
  let mut anon := 0
  let mut sources : Std.HashMap Name String := {}
  let mut total := 0
  for (n, ci) in env.constants.fold (init := #[]) (fun acc n ci => acc.push (n, ci)) do
    let some i := env.getModuleIdxFor? n | continue
    let m := env.header.moduleNames[i.toNat]!
    unless mods.contains m do continue
    total := total + 1
    let r := declRangeExt.find? env n
    counts := counts.insert (kindOf ci, r.isSome) (counts.getD (kindOf ci, r.isSome) 0 + 1)
    let tagged := (AchatesProof.templateOf? env n).isSome || (AchatesProof.witnessOf? env n).isSome
    if tagged then tags := tags + 1
    if let some r := r then
      unless tagged do
        let file := String.intercalate "/" (m.components.map toString) ++ ".lean"
        let src ← match sources[m]? with
          | some s => pure s
          | none => do let s ← IO.FS.readFile file; sources := sources.insert m s; pure s
        let fm := FileMap.ofString src
        let sel := r.selectionRange
        let text := (String.Pos.Raw.extract src (fm.ofPosition sel.pos) (fm.ofPosition sel.endPos)).trimAscii.toString
        let text := if text.startsWith "_root_." then (text.drop 7).toString else text
        let full := (userName n).toString
        if text == "instance" then anon := anon + 1
        else unless full.endsWith text && !text.isEmpty || (onlyStatements && kindOf ci != "theorem" && kindOf ci != "axiom") do
          odd := odd.push s!"with a range, no command named it: {userName n} ({kindOf ci}) lean/{file}:{sel.pos.line} (selection text {repr text})"
  IO.println s!"modules: {mods.size}, declarations: {total}"
  IO.println "kind\twith a range\twith none"
  for k in ["axiom", "def", "theorem", "opaque", "quot", "inductive", "constructor", "recursor"] do
    IO.println s!"{k}\t{counts.getD (k, true) 0}\t{counts.getD (k, false) 0}"
  IO.println s!"tagged (statement or witness): {tags}; anonymous instances (selection text `instance`): {anon}"
  for l in odd.qsort (· < ·) do IO.println l
  return 0
