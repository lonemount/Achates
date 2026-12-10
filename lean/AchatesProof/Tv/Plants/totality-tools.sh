#!/usr/bin/env bash
# Keep CLI subcommands and the pinned Lean route explicit for the caller census.
set -euo pipefail
task_root="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$task_root"
case "${1:-}" in
  generate)
    test "$#" = 3
    unit="$2"
    package="$3"
    bin/achates lean --lean-dir "$task_root/lean" \
      --manifest "$task_root/tests/fixtures/expected/manifest/$unit.manifest.json" \
      --out "$package" "$task_root/tests/fixtures/expected/ir/$unit.ir.json"
    ;;
  application)
    test "$#" = 2
    bash scripts/lake.sh env lean "$2"
    ;;
  *) exit 2 ;;
esac
