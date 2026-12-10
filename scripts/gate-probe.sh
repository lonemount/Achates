#!/usr/bin/env bash
# The gate's probe (M3-T13c, decision "M3-plan" item 5): a JVM start, a small javac compile and run, and a Lean elaboration of a fixed file,
# a few CPU seconds in all. scripts/gate.sh runs it beside the review sets and divides its CPU by its quiet CPU (scripts/gate-costs.tsv,
# "probe quiet cpu"): that is how much slower than a quiet host the host is while a set runs. Prints nothing; exits 0 when all three ran.
#   scripts/gate-probe.sh --hash     print the hash of the probe's files (the line of gate-costs.tsv carries it)
set -euo pipefail
# Re-enter once with an empty environment even when invoked directly for measurement.
if [[ "${1:-}" != --clean ]]; then
  exec /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /usr/bin/bash --noprofile --norc "${BASH_SOURCE[0]}" --clean "$@"
fi
shift
here="$(cd "${BASH_SOURCE[0]%/*}" && pwd)"
readonly java=/opt/java/openjdk/bin/java javac=/opt/java/openjdk/bin/javac
readonly lean=/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean
vm=(-XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC)
if [ "${1:-}" = "--hash" ]; then
  /usr/bin/env -i /usr/bin/cat "$here/gate-probe.sh" "$here/probe/Probe.java" "$here/probe/Probe.lean" /opt/java/openjdk/release | /usr/bin/env -i /usr/bin/sha256sum | /usr/bin/env -i /usr/bin/cut -c1-16
  exit 0
fi
tmp="$(/usr/bin/env -i /usr/bin/mktemp -d)"; trap '/usr/bin/env -i /usr/bin/rm -rf "$tmp"' EXIT
/usr/bin/env -i "$javac" -J-XX:ActiveProcessorCount=1 -J-XX:MaxRAM=2g -J-XX:+UseSerialGC -d "$tmp" "$here/probe/Probe.java"
/usr/bin/env -i "$java" "${vm[@]}" -cp "$tmp" Probe > "$tmp/out"
[ -s "$tmp/out" ]
/usr/bin/env -i -C "$here/../lean" "$lean" -j1 -M2048 "$here/probe/Probe.lean" > "$tmp/lean.out"
