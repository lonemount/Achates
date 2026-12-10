#!/usr/bin/env bash
# Reviewer checks for C1-S2-f2, the keys proof's reading of the reports (scripts/gate.sh: keys_rows, keys_stale, keys_changed,
# keys_affected, keys_expect, keys_reading and its gate step; builder, untrusted; decision "C1-S2-f2", docs/notes/c1-s2-f2.md section 6).
# The verdict is docs/reviews/C1-S2-f2.md; README.md says what each check reads. Usage:
#   tests/fixtures/review/C1-S2-f2/run.sh [<repo root>] [--power]     (default: the current directory)
# Exit 0 when all pass. The property: a kept result that differs from the fresh run in any column but the two wall times fails the
# proof, every row of a report is read or the report is refused, the reading is not looser than M3's on the reports M3 read right,
# and the gate step that checks the reading runs again whenever anything it runs changes.
# The checks read captured texts only (captured/: today's CLI on Arith.java and on iadd, isub, lxor; tools/render.sh's forms) and
# run no CLI. tools/attacks.sh holds the checks, groups 1 to 8. --power adds tools/plants.sh (25 weakened readings or keys, each must
# fail a check that the unweakened one passes; about 270 CPU s) and tools/at804.sh (the reading written for the columns before
# 804a84dc reads that form and refuses 804a84dc's at the header).
# About 10 CPU s without --power. Needs bash 5, mawk (the image's awk), sha256sum. What it reads is in `reads`.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="."; power=0
for a in "$@"; do case "$a" in --power) power=1 ;; *) root="$a" ;; esac; done
root="$(cd "$root" && pwd)"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
fails=0
bash "$here/tools/attacks.sh" "$root" "$out/attacks" || fails=$((fails + 1))
if [ "$power" = 1 ]; then
  echo "== power: weakened readings"
  bash "$here/tools/plants.sh" "$root" "$out/plants" || fails=$((fails + 1))
  echo "== power: the reading at 804a84dc"
  bash "$here/tools/at804.sh" "$root" "$out/at804" || fails=$((fails + 1))
fi
[ "$fails" = 0 ] && echo "C1-S2-f2 review: all ok" || echo "C1-S2-f2 review: FAILED"
[ "$fails" = 0 ]
