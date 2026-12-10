#!/usr/bin/env bash
# Builds and runs the hand-written Lean of docs/notes/naming-objects-m4.md: the four examples of docs/ir-spec.md
# section 11 (m4-objects, m4-dispatch, m4-throw, m4-args) written from docs/naming.md "Objects, calls and exceptions
# (M4)" by hand, a stand-in for the library additions of its bridge (B2.lean), and probes of Lean's own names.
# Usage: run.sh [scratch dir]   (default build/naming-objects-m4, under the repository root; made if it is not there)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../../.." && pwd)"
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
out="${1:-$root/build/naming-objects-m4}"
mkdir -p "$out"
cp -f "$here"/{Types,Funs,Funs2,Funs3,B2,Bridge,Main}.lean "$out/"
cp -f "$root/lean/lean-toolchain" "$out/lean-toolchain"
sed "s|@LEAN_DIR@|$root/lean|" "$here/lakefile.toml.in" > "$out/lakefile.toml"
# The field operations of the runtime (M4-T1e): in AchatesExec once that task has merged, else its branch's file as a module here.
if [ -f "$root/lean/AchatesExec/Java/Field.lean" ]; then
  printf 'import AchatesExec\n' > "$out/FieldOps.lean"
else
  git -C "$root" show M4-T1e:lean/AchatesExec/Java/Field.lean > "$out/FieldOps.lean"
fi
cd "$out"
lake build main 2>&1 | grep -v 'linter\|^Hint\|apply\|^Note\|^$' || true
echo "--- main"; .lake/build/bin/main a b
echo "--- Probe1 (names that Lean declares under a structure)"; lake env lean "$here/Probe1.lean" 2>&1 || true
echo "--- Probe3 (a method called mk, rec, casesOn next to the structure and its fields)"; cp -f "$here/Probe3.lean" "$here/Probe4.lean" "$out/"; lake env lean Probe3.lean 2>&1 | grep -v 'linter\|^Hint\|apply\|^Note\|^$\|warning' || true
echo "--- Probe4 (write-backs through a field step and an element step)"; lake env lean Probe4.lean 2>&1 | grep -v 'linter\|^Hint\|apply\|^Note\|^$\|warning' || true
echo "--- Probe5 to Probe8: the three clashes that the names of the text avoid (each file must fail, with the message shown)"
for n in 5 6 7 8; do cp -f "$here/Probe$n.lean" "$out/"; echo "Probe$n: $(lake env lean Probe$n.lean 2>&1 | head -1)"; done
