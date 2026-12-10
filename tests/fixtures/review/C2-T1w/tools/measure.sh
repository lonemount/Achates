#!/usr/bin/env bash
# measure.sh <package> <scratch>: the heartbeats of a package's `mutual` commands, for the review's record (run.sh
# does not run it and judges nothing by it). It copies the package, wraps each `mutual` command of Funs with a
# reading of the elaboration's heartbeats and reads each compiler branch's through Lean.compileDeclsRef, builds the
# copy and prints the largest reading of each kind (displayed heartbeats: raw / 1000, rounded up). No heartbeat option
# is set: the build is at Lean's default count, so a reading of 200,001 or more is a build that fails.
set -u
pkg=$1; out=$2
root="$(cd "$(dirname "$0")/../../../../.." && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$out"; cp -r "$pkg"/. "$out"/
python3 - "$out/Funs.lean" <<'PY'
import sys
p = sys.argv[1]; lines = open(p, encoding='utf-8').read().split('\n')
head = '''open Lean Elab Command in
run_cmd do
  let original ← liftIO Lean.compileDeclsRef.get
  liftIO <| Lean.compileDeclsRef.set fun names options => do
    try
      original names options
    finally
      let used := (← IO.getNumHeartbeats) - (← read).initHeartbeats
      let _ ← IO.println s!"RVMEASURE compile {names.size}: {(used + 999) / 1000}"
open Lean Elab Command in
elab "#rvmeasure " c:command : command => do
  let start ← IO.getNumHeartbeats
  try
    elabCommand c
  finally
    let used := (← IO.getNumHeartbeats) - start
    liftIO <| IO.println s!"RVMEASURE elab: {(used + 999) / 1000}"
'''.split('\n')
i = 0
while i < len(lines) and (lines[i].startswith('import ') or not lines[i].strip()): i += 1
out = ['import Lean'] + lines[:i] + head + [('#rvmeasure mutual' if l == 'mutual' else l) for l in lines[i:]]
open(p, 'w', encoding='utf-8').write('\n'.join(out))
PY
s=$SECONDS
bash "$root/scripts/lake.sh" --root "$root" -C "$out" build Types Consts Funs > "$out/measure.out" 2>&1; b=$?
e=$(grep -o 'RVMEASURE elab: [0-9]*' "$out/measure.out" | awk '{print $3}' | sort -n | tail -1)
c=$(grep -o 'RVMEASURE compile [0-9]*: [0-9]*' "$out/measure.out" | awk '{print $4}' | sort -n | tail -1)
echo "measure build=$b elab_max=${e:-none} compile_max=${c:-none} time=$((SECONDS - s))s"
grep -m2 'error' "$out/measure.out" | cut -c1-300
exit 0
