#!/usr/bin/env bash
# Reviewer fixtures for M8-T5n (lean/AchatesProof/Scan.lean: `judge` reads every identifier leaf against
# `nativeReductionNames`; lean/AchatesProof/ScanTest.lean: the measurement of that list; lean/AchatesProof/BuildConfig/:
# the three configuration pins). Spec: branch M8-T5's plan/M8-tasks.md, M8-T5n; docs/notes/m8-t5b-binding.md at
# df0c21553, "The tree, the names and the configuration (round 7)" and Tests item 13; docs/promise/proof-templates.md
# sections 1 and 5.
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5n/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: no identifier any of whose name components is one of the four passes the scan, at any depth; the four
# are the measured set over every module a suite file can import, and the library's own test measures that whole
# environment, so a toolchain or library change that adds a constant referring to `Lean.reduceBool`/`Lean.reduceNat`
# fails the test module; lean/AchatesProof/BuildConfig/ holds exactly lean/'s three configuration files, byte for byte.
#
#   lean/ReviewM8T5n/Leaf.lean     the leaf rule at every depth (terms, declarations, scopes, options, the library's
#                                  commands, tactics, `open … in`, `choice`, macro scopes, numeric components), each
#                                  refused at the identifier's line and column, and (M8-T5q; decision "M8-T5b", round 8,
#                                  item 79) by the whole line `<file>:<line>:<col>: <identifier> in nativeReductionNames
#                                  (the component <c>)`; controls admitted
#   lean/ReviewM8T5n/Census.lean   every module of the build and of Init whose import the scan admits is in the import
#                                  closure of AchatesProof.ScanTest (round 1, F1), and the census over all of them is
#                                  the four, by last component and by whole name
#   (shell) collide                the product's ScanTest.lean, compiled fresh against a library whose CommonSpecs gains
#                                  a referrer named ReviewM8T5n.Hide.reduceBool (last component one of the four) and a
#                                  wrapper of it, must fail and name the referrer (round 2, F2)
#   (shell) BuildConfig            three regular files, no other entry, each equal to lean/<name>
# Each module must build with plain lean and print nothing. REVIEW_M8T5N_PLANT=<dir> (tools/plants.sh: a dir holding
# AchatesProof/*.olean with one planted module) is put before the package's oleans; REVIEW_M8T5N_MODULES (default
# "Leaf Census") picks the modules for a plant, and when it is set the collide step is skipped.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T5n review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp0="$( cd "$root/lean" && lake env printenv LEAN_PATH )" || { echo "M8-T5n review: FAIL lake env" >&2; exit 1; }
lp="$lp0"
[ -n "${REVIEW_M8T5N_PLANT:-}" ] && lp="$REVIEW_M8T5N_PLANT:$lp"

for m in ${REVIEW_M8T5N_MODULES:-Leaf Census}; do
  if ! ( cd "$root/lean" && REVIEW_M8T5N_OLEANS="$root/lean/.lake/build/lib/lean" LEAN_PATH="$lp" \
         lean "$here/lean/ReviewM8T5n/$m.lean" ) > "$tmp/$m.txt" 2>&1 || [ -s "$tmp/$m.txt" ]; then
    echo "M8-T5n review: FAIL $m.lean:" >&2; sed -n '1,40p' "$tmp/$m.txt" >&2; fail=1
  else
    echo "M8-T5n review: $m.lean ok"
  fi
done

# collide (F2): a library change that adds a constant whose value names Lean.reduceBool must fail the build of the test
# module, the constant named, whatever the constant's last component. The plant is CommonSpecs.lean plus the text below,
# compiled alone with plain lean beside links to every other olean of the package (as tools/plants.sh does).
if [ -z "${REVIEW_M8T5N_MODULES:-}" ]; then
  p="$tmp/collide"; lib="$root/lean/.lake/build/lib/lean"
  mkdir -p "$p/src/AchatesProof" "$p/olean/AchatesProof"
  cp "$root/lean/AchatesProof/CommonSpecs.lean" "$p/src/AchatesProof/CommonSpecs.lean"
  cat >> "$p/src/AchatesProof/CommonSpecs.lean" <<'EOF'

set_option linter.deprecated false in
/-- M8-T5n review plant (F2): a library referrer whose last component is one of the four. Nothing here reduces it. -/
def ReviewM8T5n.Hide.reduceBool (b : Bool) : Bool := Lean.reduceBool b

/-- M8-T5n review plant (F2): a wrapper of it whose name has no component of the four, so the scan admits naming it. -/
def reviewM8T5nWrap (b : Bool) : Bool := ReviewM8T5n.Hide.reduceBool b
EOF
  for f in "$lib/AchatesProof"/*; do
    case "$(basename "$f")" in CommonSpecs.*) ;; *) ln -s "$f" "$p/olean/AchatesProof/$(basename "$f")" ;; esac
  done
  ln -s "$lib/AchatesProof.olean" "$p/olean/AchatesProof.olean"
  if ! ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp0" lean -R "$p/src" -o "$p/olean/AchatesProof/CommonSpecs.olean" \
         "$p/src/AchatesProof/CommonSpecs.lean" ) > "$p/compile.txt" 2>&1; then
    echo "M8-T5n review: FAIL collide: the planted CommonSpecs.lean does not compile:" >&2; sed -n '1,20p' "$p/compile.txt" >&2; fail=1
  elif ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp0" lean "$root/lean/AchatesProof/ScanTest.lean" ) > "$p/scantest.txt" 2>&1; then
    echo "M8-T5n review: FAIL collide (F2): AchatesProof/ScanTest.lean builds with exit 0 against a library that adds" \
      "ReviewM8T5n.Hide.reduceBool, whose value names Lean.reduceBool; its last component is one of the four, so the" \
      "census's components do not change, and the scan admits a suite file naming its wrapper reviewM8T5nWrap" >&2; fail=1
  elif ! grep -q 'ReviewM8T5n\.Hide\.reduceBool' "$p/scantest.txt"; then
    echo "M8-T5n review: FAIL collide: AchatesProof/ScanTest.lean fails without naming ReviewM8T5n.Hide.reduceBool:" >&2
    sed -n '1,20p' "$p/scantest.txt" >&2; fail=1
  else
    echo "M8-T5n review: collide ok"
  fi
fi

pins="$root/lean/AchatesProof/BuildConfig"
entries="$(cd "$pins" 2> /dev/null && LC_ALL=C ls -A | tr '\n' ' ')"
if [ "$entries" != "lake-manifest.json lakefile.toml lean-toolchain " ]; then
  echo "M8-T5n review: FAIL BuildConfig holds [$entries], want exactly lake-manifest.json lakefile.toml lean-toolchain" >&2; fail=1
else
  pinfail=0
  for f in lakefile.toml lake-manifest.json lean-toolchain; do
    if [ -L "$pins/$f" ] || [ ! -f "$pins/$f" ]; then
      echo "M8-T5n review: FAIL BuildConfig/$f is no regular file" >&2; pinfail=1
    elif ! cmp -s "$root/lean/$f" "$pins/$f"; then
      echo "M8-T5n review: FAIL BuildConfig/$f differs from lean/$f" >&2; pinfail=1
    fi
  done
  [ "$pinfail" = 0 ] && echo "M8-T5n review: BuildConfig ok" || fail=1
fi

if [ "$fail" = 0 ]; then echo "M8-T5n review: ok"; exit 0; fi
echo "M8-T5n review: FAILED" >&2; exit 1
