#!/usr/bin/env bash
# survey4.sh <repo root> <golden dir> <idx>: copy Types/Consts/Funs under Sv<idx>.Models, compile, and, for every model A of Funs
# and every other non-internal definition B of Funs, apply the branch's rule (roots: A and the declNameNonRec of A's
# PartialFixpoint/WF record; name test excepting registered matchers) to a hole that names B. Prints FALSE when the
# rule refuses B although B lies outside A's name and B's reach holds neither A nor A's packed definition.
# Round 4 (reviewer): not run by run.sh. Over every golden package, from the repo root:
#   find tests/fixtures/expected/lean -name Funs.lean | while read f; do grep -qE '^partial_fixpoint|(^|[^_A-Za-z])match ' "$f" \
#     && dirname "$f"; done | sort -u | nl -v0 | xargs -P 2 -L 1 sh -c 'tests/fixtures/review/M8-T5e/tools/survey4.sh . "$1" "$0"'
# A finding is a FALSE line, or a MISSED line whose hole is not a matcher (`.match_<n>`).
set -uo pipefail
root="$(cd "$1" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
g="$(cd "$2" && pwd)"; i="$3"; w="$root/build/review-M8-T5e-survey4/w$i"; rm -rf "$w"; mkdir -p "$w/src/Sv$i/Models" "$w/olean/Sv$i/Models"
for m in Types Consts Funs; do
  sed -E "s/^import (Types|Consts)\$/import Sv$i.Models.\\1/" "$g/$m.lean" > "$w/src/Sv$i/Models/$m.lean"
done
cat > "$w/src/Sv$i/Probe.lean" <<EOP
import Lean
import Sv$i.Models.Funs
open Lean Elab Command Meta in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let modName := \`Sv$i.Models.Funs
  let some idx := env.getModuleIdx? modName | throwError "no module"
  let modelPrefix := \`Sv$i.Models
  let isGen (m : Name) := modelPrefix != m && modelPrefix.isPrefixOf m
  let modOf (c : Name) : Option Name := do let j ← env.getModuleIdxFor? c; env.header.moduleNames[j.toNat]?
  let genParent (c : Name) : Bool := Id.run do
    let mut p := c.getPrefix
    while !p.isAnonymous do
      if (env.find? p).isSome && (modOf p).any isGen then return true
      p := p.getPrefix
    return false
  let names := env.header.moduleData[idx.toNat]!.constNames
  let defs := names.filter fun c => !c.isInternal && (env.find? c |>.any (·.isDefinition))
  let models := defs.filter fun c => !genParent c
  let packed (a : Name) : Array Name := Id.run do
    let mut r := #[]
    if let some x := Lean.Elab.PartialFixpoint.eqnInfoExt.find? env a then r := r.push x.declNameNonRec
    if let some x := Lean.Elab.WF.eqnInfoExt.find? env a then r := r.push x.declNameNonRec
    return r
  -- closure within Funs (constants of other modules cannot reach back into it)
  let closure (b : Name) : NameSet := Id.run do
    let mut seen : NameSet := {}
    let mut todo := #[b]
    while h : todo.size > 0 do
      let c := todo.back; todo := todo.pop
      if seen.contains c then continue
      seen := seen.insert c
      let some info := env.find? c | continue
      let mut ds := info.type.getUsedConstants
      match info with
      | .defnInfo v => ds := ds ++ v.value.getUsedConstants
      | .thmInfo v => ds := ds ++ v.value.getUsedConstants
      | .opaqueInfo v => ds := ds ++ v.value.getUsedConstants
      | .inductInfo v => ds := ds ++ v.ctors.toArray
      | _ => pure ()
      for d in ds do if modOf d == some modName && !seen.contains d then todo := todo.push d
    return seen
  let mut pairs : Nat := 0; let mut refusedLegit : Nat := 0; let mut matcherSkips : Nat := 0
  for b in defs do
    let r := closure b
    for a in models do
      if a == b then continue
      pairs := pairs + 1
      let roots := #[a] ++ packed a
      let legit := r.contains a || (packed a).any r.contains || roots.any (·.isPrefixOf b)
      let bad := r.toArray.filter fun d => !isMatcherCore env d && roots.any (·.isPrefixOf d)
      if r.toArray.any (fun d => isMatcherCore env d && roots.any (·.isPrefixOf d)) then matcherSkips := matcherSkips + 1
      if !bad.isEmpty && legit then refusedLegit := refusedLegit + 1
      if !bad.isEmpty && !legit then logInfo m!"FALSE $g model {a} hole {b} reaches {bad}"
      if bad.isEmpty && legit then logInfo m!"MISSED $g model {a} hole {b}"
  logInfo m!"SUMMARY $g models {models.size} defs {defs.size} pairs {pairs} refused-legit {refusedLegit} matcher-skips {matcherSkips}"
EOP
cd "$root/lean" || exit 2
for m in Types Consts Funs; do
  LEAN_PATH="$w/olean" lake env lean -R "$w/src" -o "$w/olean/Sv$i/Models/$m.olean" "$w/src/Sv$i/Models/$m.lean" > "$w/$m.log" 2>&1 || { echo "BUILD FAIL $g $m: $(sed -n 1p "$w/$m.log" | cut -c1-200)"; exit 0; }
done
LEAN_PATH="$w/olean" lake env lean "$w/src/Sv$i/Probe.lean" 2>&1 | grep -E 'FALSE|MISSED|SUMMARY|error' | cut -c1-600
rm -rf "$w"
