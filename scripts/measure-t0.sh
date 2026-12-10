#!/usr/bin/env bash
# Measure a cold `make t0`: what a fresh worktree in a fresh container sees on its first run.
#   scripts/measure-t0.sh [--tier t0|gate] [--no-seed] [--second] [--host-commit]
# It stops the Gradle daemons of this checkout, deletes every ignored build output (build/ directories, .gradle,
# .gradle-user, lean/.lake), points the memo cache at an empty directory and adds a scratch file so that the tree is one
# nobody has tested. Then it runs scripts/gate.sh t0 and prints the table and the load average of the machine (the other
# containers are the load). The seed ($ACHATES_CACHE/gradle-seed) and the shared Gradle build cache ($ACHATES_CACHE/gradle-build-cache-g2) stay unless --no-seed; with --no-seed the run
# is the very first in a volume and also publishes the seed into the scratch cache, not the real one.
#   --tier     t0 (default) or gate
#   --second   run the tier again on the same tree afterwards (the pre-commit hook's second run)
#   --host-commit  t0 only: a priming t0 first, then the measured run in a fresh container on a tree that differs only in docs/notes and plan/ (a host commit that touches no Java)
# Output goes to stdout; docs/notes/t0-budget.md and docs/notes/gate-budget.md hold the numbers taken with it. It also prints the
# CPU seconds the run used (the container's cgroup), which does not depend on the load of the host.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

seed=1; second=0; tier=t0; host=0
while [ $# -gt 0 ]; do
  case "$1" in
    --no-seed) seed=0 ;;
    --second) second=1 ;;
    --host-commit) host=1 ;;
    --tier) shift; tier="${1:-}"; case "$tier" in t0|gate) ;; *) echo "usage: $0 [--tier t0|gate] [--no-seed] [--second] [--host-commit]" >&2; exit 2 ;; esac ;;
    *) echo "usage: $0 [--tier t0|gate] [--no-seed] [--second] [--host-commit]" >&2; exit 2 ;;
  esac
  shift
done

real_cache="${ACHATES_CACHE:-$PWD/.achates-cache}"
scratch="$PWD/.achates-cache/measure"   # ignored by git, so not in the tree hash
rm -rf "$scratch"; mkdir -p "$scratch"
if [ "$seed" = 1 ] && [ -d "$real_cache/gradle-seed" ]; then cp -a "$real_cache/gradle-seed" "$scratch/gradle-seed"; fi
export ACHATES_CACHE="$scratch"
# The build cache that the checkouts of the image share (scripts/gradle-env.sh) is part of a fresh worktree's world, as the seed is: a cold run reads it
# (and stores in it); with --no-seed it is the empty one of the scratch cache, the very first run in a volume.
if [ "$seed" = 1 ] && [ -d "$real_cache/gradle-build-cache-g2" ]; then export ACHATES_GRADLE_BUILD_CACHE="$real_cache/gradle-build-cache-g2"; fi

fresh_container() {   # the state of a new container: no daemon, no build output, no private Gradle home
  ./gradlew --stop >/dev/null 2>&1 || true
  rm -rf .gradle .gradle-user build lean/.lake frontend/*/build generator/build build-logic/build build-logic/.gradle mutation/build
}
fresh_container
nonce="zz-measure-nonce.txt"; nonces=("$nonce")
trap 'rm -f "${nonces[@]}"; rm -rf "$scratch"' EXIT
if [ "$host" = 1 ]; then
  # A commit on the host that changes no Java (a note, the plan): an earlier t0 passed on the commit before it (here: this tree, run once, with
  # Gradle's caches warm), then a fresh container runs t0 on a tree that differs in files that no test reads. The memo cache and the seed stay.
  echo "== priming run: the previous commit's t0"
  ./gradlew -q test :frontend:cli:installDist > /dev/null 2>&1; bash scripts/gate.sh t0 > "$scratch/prime.txt" 2>&1 || { echo "the priming run failed:"; cat "$scratch/prime.txt"; exit 1; }
  tail -n 12 "$scratch/prime.txt"
  fresh_container
  nonce="docs/notes/zz-measure-nonce.md"; nonces=("$nonce" "plan/zz-measure-nonce.md")
  for n in "${nonces[@]}"; do date +%s%N > "$n"; done
  echo "== the measured run: a fresh container, the tree changed in docs/notes and plan/ only"
else
  date +%s%N > "$nonce"
fi

# cpu_us: the CPU time that every process of the container has used so far (cgroup v2), in microseconds; empty without it.
# The difference over a run is the work the run did, whatever the load of the machine was: wall time on a shared host is not.
cpu_us() { awk '/^usage_usec/ { print $2 }' /sys/fs/cgroup/cpu.stat 2>/dev/null; }
cpu_report() { # cpu_report <label> <usage before>
  local after; after="$(cpu_us)"
  [ -n "$2" ] && [ -n "$after" ] && echo "cpu ($1): $(( (after - $2) / 1000000 )) s, all processes of the container during the run (the daemons included)"
}

# load: the host's run queue (load average, all containers), its CPU pressure (the share of the last 10 s and 60 s in which a task waited for a core,
# PSI) and this container's quota (cgroup cpu.max: "200000 100000" is two cores, whatever nproc says).
load_line() { echo "load $1: $(cut -d' ' -f1-3 /proc/loadavg) on $(nproc) cores; cpu pressure (some) $(sed -n 's/^some avg10=\([0-9.]*\) avg60=\([0-9.]*\).*/avg10=\1 avg60=\2/p' /proc/pressure/cpu 2>/dev/null); quota $(cat /sys/fs/cgroup/cpu.max 2>/dev/null)"; }
load_line before
c0="$(cpu_us)"
bash scripts/gate.sh "$tier"; rc=$?
load_line after
cpu_report "$tier, cold" "$c0"
if [ "$second" = 1 ]; then echo; echo "== second run, same tree"; c0="$(cpu_us)"; bash scripts/gate.sh "$tier"; cpu_report "$tier, second run" "$c0"; fi
exit "$rc"
