#!/usr/bin/env bash
# M8-T5u review plants (not run by run.sh): each row of tools/plants.py is a mutant of lean/AchatesProof/Templates.lean,
# compiled in a scratch directory with the modules that import it. The builder's two test modules
# (lean/AchatesProof/TemplateBindingChecks.lean, TemplateBindingModuleChecks.lean) and this set's modules are then
# compiled against the mutant. Each row says whether the builder's modules and this set's modules pass or fail; a row
# that does otherwise is WRONG.
# Usage: tests/fixtures/review/M8-T5u/tools/plants.sh [<repo root>] [<row>...]     (about 6 s a row; exit 0 when every row is ok)
#
# The plants use plain `lean`, with the scratch olean directory before the package's (scripts/lake.sh env printenv
# LEAN_PATH). An AchatesProof/ directory earlier on LEAN_PATH shadows the package's, so every AchatesProof module the
# tests import is compiled into it.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
root="$(cd "${1:-.}" && pwd)"; shift || true
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
bash "$root/scripts/lake.sh" --root "$root" build AchatesProof > "$tmp/build.txt" 2>&1 || { echo "plants: lake build AchatesProof failed" >&2; sed -n 1,20p "$tmp/build.txt" >&2; exit 1; }
base_path="$(bash "$root/scripts/lake.sh" --root "$root" env printenv LEAN_PATH)" || exit 1
lib="$root/lean/AchatesProof"
set_src="$here/lean"
wrong=0

# comp <dir> <src root> <module path>: compile to an olean under <dir>/olean; ok when it builds with no message.
comp() {
  local d="$1" s="$2" m="$3" log; log="$d/$(echo "$m" | tr / _).txt"
  mkdir -p "$(dirname "$d/olean/$m")"
  ( cd "$root/lean" && LEAN_PATH="$d/olean:$base_path" lean -R "$s" -o "$d/olean/$m.olean" "$s/$m.lean" ) > "$log" 2>&1 && [ ! -s "$log" ]
}

rows=("$@")
[ "${#rows[@]}" -gt 0 ] || mapfile -t rows < <(python3 -I "$here/tools/plants.py" list | cut -d' ' -f1)
for row in "${rows[@]}"; do
  read -r _ want_b want_s < <(python3 -I "$here/tools/plants.py" list | grep "^$row ") || { echo "plants: no row $row" >&2; wrong=1; continue; }
  d="$tmp/$row"; mkdir -p "$d/src/AchatesProof/Models"
  cp "$lib/TemplateWitnessChecks.lean" "$lib/TemplateBindingChecks.lean" "$lib/TemplateBindingModuleChecks.lean" "$d/src/AchatesProof/"
  cp "$lib/Models/Types.lean" "$lib/Models/Funs.lean" "$d/src/AchatesProof/Models/"
  python3 -I "$here/tools/plants.py" apply "$row" "$lib/Templates.lean" "$d/src/AchatesProof/Templates.lean" || { echo "$row: WRONG (the edit does not apply)"; wrong=1; continue; }
  ok=1
  for m in AchatesProof/Templates AchatesProof/Models/Types AchatesProof/Models/Funs AchatesProof/TemplateWitnessChecks; do
    comp "$d" "$d/src" "$m" || { echo "$row: WRONG ($m does not build)"; sed -n 1,5p "$d/$(echo "$m" | tr / _).txt"; ok=0; break; }
  done
  [ "$ok" = 1 ] || { wrong=1; continue; }
  got_b=pass
  comp "$d" "$d/src" AchatesProof/TemplateBindingChecks && comp "$d" "$d/src" AchatesProof/TemplateBindingModuleChecks || got_b=fail
  got_s=pass
  for m in ReviewM8T5u/Models/M ReviewM8T5u/A ReviewM8T5u/B ReviewM8T5u/A/Sub; do comp "$d" "$set_src" "$m" || { got_s=fail; break; }; done
  if [ "$got_s" = pass ]; then
    ( cd "$root/lean" && LEAN_PATH="$d/olean:$base_path" lean -R "$set_src" "$set_src/ReviewM8T5u/Check.lean" ) > "$d/check.txt" 2>&1 && [ ! -s "$d/check.txt" ] || got_s=fail
  fi
  if [ "$got_b" = "$want_b" ] && [ "$got_s" = "$want_s" ]; then echo "$row: ok (builder $got_b, set $got_s)"
  else echo "$row: WRONG (builder $got_b, want $want_b; set $got_s, want $want_s)"; wrong=1; fi
done
[ "$wrong" = 0 ] && { echo "plants: ok"; exit 0; }
echo "plants: WRONG" >&2; exit 1
