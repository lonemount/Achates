#!/usr/bin/env bash
# Round 1 theorem timing, plus separate helper-command timing; no budget changes.
set -euo pipefail
TASK_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
bash "$TASK_ROOT/scripts/lake.sh" --root "$TASK_ROOT" --check
pkg=''
args=("$@")
for ((i=0; i<${#args[@]}; i++)); do
  if [[ ${args[i]} == -C ]]; then pkg=${args[i+1]}; fi
done
if [[ " $* " == *' build Types Consts Funs Ir Tv '* ]]; then
  (cd "$TASK_ROOT" && python3 docs/notes/m12-t5d-round2/instrument.py "$pkg")
fi
exec bash "$TASK_ROOT/scripts/lake.sh" "$@"
