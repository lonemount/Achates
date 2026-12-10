#!/usr/bin/bash
# A helper of run.sh (not a fixture): `flock` on run.sh's PATH. It passes every call to /usr/bin/flock with the value of a wait
# bound (-w, --wait, --timeout) replaced by 1 second, as the branch's own self-test shortens its private call of `flock -w 120`,
# so that a bounded wait ends in a second and an unbounded one still waits. Only the options before the lock's file or descriptor
# are read; the command after it passes unchanged.
args=()
while (($#)); do
  case "$1" in
    -w|--wait|--timeout) args+=("$1" 1); shift 2 ;;
    --wait=*|--timeout=*) args+=("${1%%=*}=1"); shift ;;
    -w*) args+=(-w1); shift ;;
    -E|--conflict-exit-code|-c|--command) args+=("$1" "${2-}"); shift 2 ;;
    --) args+=("$1"); shift; break ;;
    -*) args+=("$1"); shift ;;
    *) break ;;
  esac
done
exec /usr/bin/flock "${args[@]}" "$@"
