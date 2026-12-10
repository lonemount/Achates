#!/usr/bin/env bash
# No timed assertions. Probe effects are messages only.
set -euo pipefail
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
python3 "$(dirname "$0")/reproduce.py" "$root"
