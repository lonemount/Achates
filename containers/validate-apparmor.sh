#!/usr/bin/env bash
# Compile only; never load policies, read a policy cache, or write one.
set -euo pipefail
if [ "$#" -ne 3 ]; then
  echo 'usage: bash containers/validate-apparmor.sh <parser> <include-directory> <kernel-feature-file-or-directory>' >&2
  exit 2
fi
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
parser=$(realpath "$1")
includes=$(realpath "$2")
features=$(realpath "$3")
"$parser" --config-file /dev/null --version
"$parser" --config-file /dev/null --skip-kernel-load --skip-cache \
  --base "$includes" --kernel-features "$features" --Werror \
  "$root/containers/baseline/docker-default" "$root/containers/apparmor-perimeter"
echo 'SYNTAX_OK: both profiles compiled; no kernel load or policy cache access'
