#!/usr/bin/env bash
# Validate the covering set of the saved scripts/gen-step.sh run.
# JOBS sets the number of unchanged stock TV workers to run at once.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
default_root=(--root "$root")
for arg in "$@"; do
  case "$arg" in
    --root|--root=*) default_root=(); break ;;
  esac
done
exec "$root/bin/achates" generated-tv-cover "${default_root[@]}" "$@"
