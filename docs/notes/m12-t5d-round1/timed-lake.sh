#!/usr/bin/env bash
# Cost-only adapter for checkpoint 102's unchanged tv_cost command.
# instrument.py sha256: 99beed36493741967087f851883f4ba3ff55a2a89ff9dceb5db0462c60802240
set -euo pipefail
TASK_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
bash "$TASK_ROOT/scripts/lake.sh" --root "$TASK_ROOT" --check
pkg=''
args=("$@")
for ((i=0; i<${#args[@]}; i++)); do
  if [[ ${args[i]} == -C ]]; then pkg=${args[i+1]}; fi
done
if [[ " $* " == *' build Types Consts Funs Ir Tv '* ]]; then
  (cd "$TASK_ROOT" && python3 docs/notes/m12-t5d-round1/instrument.py "$pkg")
fi
exec bash "$TASK_ROOT/scripts/lake.sh" "$@"
