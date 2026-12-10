#!/usr/bin/env bash
# The reviewer's plants for the M8-T5q set (not run by run.sh). Each copies lean/AchatesProof/Scan.lean, changes one
# thing, compiles the copy alone with plain lean into <scratch>/<plant>/olean (every other AchatesProof olean of the
# package, and the root AchatesProof.olean, linked beside it, since the first AchatesProof/ directory on LEAN_PATH is the
# package), then runs run.sh's Line.lean with that directory first on LEAN_PATH (REVIEW_M8T5Q_PLANT).
#   tests/fixtures/review/M8-T5q/tools/plants.sh <repo root> <fresh scratch dir>
# Rows: <name> <want: pass|fail> <old text> <new text>; the old text must occur once in Scan.lean. A null edit must pass;
# each wrong line must fail: the old line, the last match, the whole name, `in` for an allow-list, the component's repr,
# no component, the raw spelling, the name unescaped, and one name dropped from the membership test.
# Exit 0 when every plant behaves as its row says. About 1 s a row.
set -uo pipefail
root="$(cd "$1" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -e "$2" ] && { echo "plants: $2 exists; give a fresh directory" >&2; exit 2; }
mkdir -p "$2" && scratch="$(cd "$2" && pwd)"
( cd "$root/lean" && lake build AchatesProof ) > "$scratch/build.txt" 2>&1 || { echo "plants: lake build failed" >&2; exit 2; }
lp="$(cd "$root/lean" && lake env printenv LEAN_PATH)"
lib="$root/lean/.lake/build/lib/lean"
bad=0

plant() {  # plant <name> <want> <old> <new>
  local p="$scratch/$1"
  mkdir -p "$p/src/AchatesProof" "$p/olean/AchatesProof"
  python3 -I - "$root/lean/AchatesProof/Scan.lean" "$p/src/AchatesProof/Scan.lean" "$3" "$4" <<'PY' \
    || { echo "plants: $1: the old text does not occur exactly once in Scan.lean" >&2; bad=1; return; }
import sys
s = open(sys.argv[1], encoding='utf-8').read()
if s.count(sys.argv[3]) != 1:
    sys.exit(1)
open(sys.argv[2], 'w', encoding='utf-8').write(s.replace(sys.argv[3], sys.argv[4]))
PY
  for f in "$lib/AchatesProof"/*; do
    case "$(basename "$f")" in Scan.*) ;; *) ln -s "$f" "$p/olean/AchatesProof/$(basename "$f")" ;; esac
  done
  ln -s "$lib/AchatesProof.olean" "$p/olean/AchatesProof.olean"
  if ! ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp" lean -R "$p/src" -o "$p/olean/AchatesProof/Scan.olean" \
         "$p/src/AchatesProof/Scan.lean" ) > "$p/compile.txt" 2>&1; then
    echo "plants: $1: the copy does not compile" >&2; sed -n '1,10p' "$p/compile.txt" >&2; bad=1; return
  fi
  REVIEW_M8T5Q_PLANT="$p/olean" bash "$here/run.sh" "$root" > "$p/run.txt" 2>&1
  if [ "$2" = pass ] && grep -q "Line.lean ok" "$p/run.txt"; then echo "plants: $1: Line.lean ok, as it should"
  elif [ "$2" = fail ] && grep -q "FAIL Line.lean" "$p/run.txt"; then echo "plants: $1: Line.lean failed, as it should"
  else echo "plants: $1: WRONG, wanted Line.lean to $2" >&2; sed -n '1,12p' "$p/run.txt" >&2; bad=1; fi
}

plant null pass '/-- Judge every node and identifier leaf' '/-- (null plant) Judge every node and identifier leaf'
plant oldLine fail '      | some c => s!"in {r.list} (the component {c})"' '      | some _ => s!"outside {r.list}"'
plant lastMatch fail 'stx.getId.components.find? nativeReductionNames.contains' \
  'stx.getId.components.reverse.find? nativeReductionNames.contains'
plant wholeName fail '"nativeReductionNames" (some component)' '"nativeReductionNames" (some stx.getId)'
plant allowListIn fail '      | none => s!"outside {r.list}"' '      | none => s!"in {r.list}"'
plant reprComponent fail '(the component {c})' '(the component {repr c})'
plant noComponent fail '"nativeReductionNames" (some component)' '"nativeReductionNames" (none)'
plant rawSubject fail 'atSyntax stx stx.getId.toString "nativeReductionNames"' \
  'atSyntax stx (match stx with | .ident _ raw _ _ => raw.toString | _ => "") "nativeReductionNames"'
plant unescaped fail 'atSyntax stx stx.getId.toString "nativeReductionNames"' \
  'atSyntax stx (stx.getId.toString (escape := false)) "nativeReductionNames"'
plant dropOne fail 'stx.getId.components.find? nativeReductionNames.contains' \
  'stx.getId.components.find? (fun c => c != `ofReduceNat && nativeReductionNames.contains c)'

if [ "$bad" = 0 ]; then echo "plants: ok"; exit 0; fi
echo "plants: FAILED" >&2; exit 1
