#!/usr/bin/env bash
# M12-T7a's word-omission plants, built through the pinned wrapper.
set -euo pipefail
task_root="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$task_root"
plant_out=build/m12-t7a-word-plants
mkdir -p "$plant_out"
bash scripts/lake.sh build AchatesProof.Tv.Tactic > "$plant_out/dependencies.log" 2>&1
for plant in WordDomain DroppedClosedWorld; do
  cp "lean/AchatesProof/Tv/Plants/$plant.lean.in" "$plant_out/$plant.lean"
  if bash scripts/lake.sh env lean "$task_root/$plant_out/$plant.lean" > "$plant_out/$plant.log" 2>&1; then
    echo "word plant: FAILED, $plant built" >&2
    exit 1
  fi
  if ! rg -q 'error: (unsolved goals|Type mismatch|Application type mismatch)' "$plant_out/$plant.log"; then
    echo "word plant: FAILED, $plant failed outside its proof; see $plant_out/$plant.log" >&2
    exit 1
  fi
  echo "word plant: $plant refused at proof build"
done
