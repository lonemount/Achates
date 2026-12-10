#!/usr/bin/env bash
# A stand-in for `bin/achates` in the place of a wrong emitter: every command is the real CLI's; after `lean`, the
# package it wrote gets the plant named by TVC_PLANT (tools/plants.py edit). With TVC_ONLY, only a call whose
# arguments hold that text (a part of the IR file's path) gets the plant. A helper: it judges nothing.
#   TVC_REAL_CLI=<root>/bin/achates TVC_PLANT=<name> [TVC_ONLY=<text>] emitter.sh <achates arguments>
set -u
real="${TVC_REAL_CLI:?}"; plant="${TVC_PLANT:?}"
[ "${1:-}" = lean ] || exec "$real" "$@"
"$real" "$@" || exit $?
case " $* " in *"${TVC_ONLY:-}"*) ;; *) exit 0 ;; esac
out=""
while [ $# -gt 0 ]; do
  case "$1" in
    --out) out="$2"; shift 2 ;;
    --out=*) out="${1#--out=}"; shift ;;
    *) shift ;;
  esac
done
[ -n "$out" ] || { echo "emitter.sh: no --out in the call" >&2; exit 2; }
exec python3 "$(dirname "${BASH_SOURCE[0]}")/plants.py" edit "$out" "$plant"
