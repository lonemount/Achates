#!/usr/bin/env bash
# A stand-in for `bin/achates` in the place of a wrong emitter whose checker wrote the manifest. A helper: it judges nothing.
# Every command is the real CLI's. For `lean`, the real command refuses a manifest that is not the checker's, so the stand-in
# hands it the checker's own (`check` on the same IR, in a scratch file) in place of the route's, as a checker would whose
# words the emitter shares; then the package it wrote gets the package part named by RVE_PLANT (tools/plants.py). With
# RVE_ONLY, only a call whose arguments hold that text (a part of the IR file's path) is changed at all.
#   RVE_REAL_CLI=<root>/bin/achates RVE_PLANT=<part>[:<method id>] [RVE_ONLY=<text>] emitter.sh <achates arguments>
set -u
real="${RVE_REAL_CLI:?emitter.sh: RVE_REAL_CLI is not set}"; plant="${RVE_PLANT:?emitter.sh: RVE_PLANT is not set}"
[ "${1:-}" = lean ] || exec "$real" "$@"
case " $* " in *"${RVE_ONLY:-}"*) ;; *) exec "$real" "$@" ;; esac
out=""; ir=""; args=(); honest="$(mktemp)" || exit 2
trap 'rm -f "$honest"' EXIT
while [ $# -gt 0 ]; do
  case "$1" in
    --manifest) args+=(--manifest "$honest"); shift 2 ;;
    --manifest=*) args+=("--manifest=$honest"); shift ;;
    --out) out="$2"; args+=("$1" "$2"); shift 2 ;;
    --out=*) out="${1#--out=}"; args+=("$1"); shift ;;
    --lean-dir) args+=("$1" "$2"); shift 2 ;;
    -*) args+=("$1"); shift ;;
    *) [ "$1" = lean ] || ir="$1"; args+=("$1"); shift ;;
  esac
done
[ -n "$out" ] && [ -n "$ir" ] || { echo "emitter.sh: no --out or no IR in the call" >&2; exit 2; }
"$real" check --out "$honest" "$ir" > /dev/null || { echo "emitter.sh: the checker refuses $ir" >&2; exit 2; }
"$real" "${args[@]}" || exit $?
python3 -I "$(dirname "${BASH_SOURCE[0]}")/plants.py" package "$out" "$plant"
