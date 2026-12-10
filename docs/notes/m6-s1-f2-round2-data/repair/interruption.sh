#!/usr/bin/env bash
# Interrupt the actual self-test once its pre-existing baseline has started.
# env resets Bash's background-job SIGINT ignore disposition before exec.
set -uo pipefail
set -- --library
. scripts/gate.sh
scratch="$(mktemp -d)"
root=""
trap '[[ -z "$root" ]] || self_test_end_tree "$root"; rm -rf "$scratch"' EXIT
/usr/bin/env --default-signal=INT,QUIT /usr/bin/bash scripts/gate.sh --self-test > "$scratch/output" 2>&1 & root=$!
deadline=$((SECONDS + 120)); baseline=""
while [[ -z "$baseline" ]]; do
  children=""; { read -r children < "/proc/$root/task/$root/children"; } 2>/dev/null || :
  for pid in $children; do
    argv="$(tr '\0' ' ' < "/proc/$pid/cmdline" 2>/dev/null)"
    [[ "$argv" != '/usr/bin/sleep infinity ' ]] || baseline="$pid"
  done
  if ((SECONDS >= deadline)) || ! kill -0 "$root" 2>/dev/null; then
    echo 'FAIL: interrupted self-test reaches the baseline'; cat "$scratch/output"; exit 1
  fi
  sleep .02
done
snapshot() {
  local pid="$1" task children child
  printf '%s\n' "$pid"
  for task in /proc/"$pid"/task/*/children; do
    children=""; { read -r children < "$task"; } 2>/dev/null || :
    for child in $children; do snapshot "$child"; done
  done
}
snapshot "$root" > "$scratch/pids"
kill -INT "$root"
deadline=$((SECONDS + 25))
while kill -0 "$root" 2>/dev/null; do
  ((SECONDS < deadline)) || { echo 'FAIL: interrupted self-test exits within 25 s'; exit 1; }
  sleep .02
done
wait "$root"; rc=$?; root=""
[[ "$rc" == 130 ]] || { echo "FAIL: interrupted self-test exits 130 (got $rc)"; exit 1; }
bad=0
while read -r pid; do
  value=""; { read -r value < "/proc/$pid/stat"; } 2>/dev/null || continue
  [[ "${value##*) }" == Z* ]] || { echo "FAIL: interrupted self-test left process $pid"; bad=1; }
done < "$scratch/pids"
[[ "$bad" == 0 ]] || exit 1
printf 'ok: interrupted actual self-test exits 130; baseline %s and every sampled descendant stopped\n' "$baseline"
