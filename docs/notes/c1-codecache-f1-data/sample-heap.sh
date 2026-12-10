#!/usr/bin/env bash
# Add heap samples to the unchanged code-cache probe. This is untimed scratch work.
set -uo pipefail
label="$1"; shift
mkdir -p "build/cc/$label"
bash docs/notes/c1-codecache/sample.sh "$label" "$@" &
sampler=$!
declare -A logged
while kill -0 "$sampler" 2>/dev/null; do
  if [[ -f "build/cc/$label/samples.tsv" ]]; then
    for pid in $(tail -10 "build/cc/$label/samples.tsv" | cut -f2 | sort -u); do
      [[ -r "/proc/$pid/cmdline" ]] || continue
      [[ "$(tr '\0' ' ' < "/proc/$pid/cmdline")" == *'achates.fixture.KotlinCompileServer'* ]] || continue
      jcmd "$pid" GC.heap_info >> "build/cc/$label/heap-$pid.txt" 2>/dev/null || true
      if [[ ! -v logged[$pid] ]]; then
        jcmd "$pid" VM.log "output=$PWD/build/cc/$label/gc-$pid.log" 'what=gc+heap=debug' >> "build/cc/$label/heap-$pid.txt" 2>&1 || true
        logged[$pid]=1
      fi
    done
  fi
  sleep 1.5
done
wait "$sampler"
