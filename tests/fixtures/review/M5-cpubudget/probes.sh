#!/usr/bin/env bash
# Reviewer step 0 of M5-cpubudget: the probes of docs/reviews/M5-cpubudget.md against the design of docs/notes/plan-change-3.md,
# section 2 (B1 to B9), one mode per question of its section 6. Not a gate set (there is no run.sh): the probes read this container,
# its cgroup and the host's load, not the tree, and the design has no code yet. Each mode prints what it read; `all` writes the
# readings that tools/rule.py takes to build/rvcpu-<pid>/measured.
#   bash tests/fixtures/review/M5-cpubudget/probes.sh <q|escape|ptimes|self|env|hang|rule|all> [repo root]
# Costs: q, escape, rule under 5 CPU s each; ptimes about 10; env about 15; hang about 5; self about 70 (4 rounds of loads that fill
# the container's quota for a few seconds). Run it on a quiet host, once.
set -uo pipefail
mode="${1:-all}"
root="$(cd "${2:-.}" && pwd)" || exit 2
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
cd "$root" || exit 2
here="tests/fixtures/review/M5-cpubudget"
scratch="$root/build/rvcpu-$$"; mkdir -p "$scratch"
CG=/sys/fs/cgroup
QUIET_MS="$(awk -F'\t' '$1 == "probe quiet cpu" { print $2; exit }' scripts/gate-costs.tsv)"
MEASURED="$scratch/measured"

usage_us() { awk '$1 == "usage_usec" { print $2 }' "$CG/cpu.stat"; }
throttled() { awk '$1 == "nr_throttled" { print $2 }' "$CG/cpu.stat"; }
pause() { timeout "$1" tail -f /dev/null; return 0; }
# cpu_of <command...>: the CPU milliseconds (user + sys) of the command's processes, as scripts/gate.sh's cpu_record reads them.
cpu_of() {
  ( "$@" > /dev/null 2>&1; times ) | sed -n 2p \
    | awk '{ for (i = 1; i <= 2; i++) { split($i, a, "m"); sub("s", "", a[2]); s += a[1] * 60 + a[2] } printf "%d\n", s * 1000 }'
}
factor() { awk -v m="$1" -v q="${2:-$QUIET_MS}" 'BEGIN { f = int(m * 1000 / q); if (f < 1000) f = 1000; printf "%d.%03d", f / 1000, f % 1000 }'; }
probe_ms() { cpu_of bash scripts/gate-probe.sh; }
load() { cut -d' ' -f1 /proc/loadavg; }
median() { sort -n | awk '{ a[NR] = $1 } END { print (NR % 2) ? a[(NR + 1) / 2] : int((a[NR / 2] + a[NR / 2 + 1]) / 2) }'; }

# ---- Q (B3; questions 1, 4 and 6) ------------------------------------------------------------------------------------------------
# B3's Q: the smaller of cpu.max's quota over its period, when the quota is a number, and what `nproc` prints.
q_of() { awk -v c="$(cat "$CG/cpu.max")" -v n="$1" -v max="${2:-}" 'BEGIN { split(c, a, " "); if (max != "") a[1] = "max"
  q = n; if (a[1] ~ /^[0-9]+$/ && a[1] / a[2] < n) q = a[1] / a[2]; printf "%g", q }'; }
probe_q() {
  local eff fb; eff="$(cat "$CG/cpuset.cpus.effective")"
  echo "q: cpu.max '$(cat "$CG/cpu.max")', cpu.max.burst $(cat "$CG/cpu.max.burst" 2>/dev/null || echo -), cpuset.cpus.effective $eff, Cpus_allowed_list $(awk '$1 == "Cpus_allowed_list:" { print $2 }' /proc/self/status), nproc --all $(nproc --all)"
  mkdir -p "$scratch/bin"; printf '#!/bin/sh\necho 64\n' > "$scratch/bin/nproc"; chmod +x "$scratch/bin/nproc"
  printf 'q: %-58s %6s %10s %10s %10s\n' "how gate.sh's nproc is run" "nproc" "Q here" "Q (max)" "S gate (max)"
  qline() { local n; n="$2"; printf 'q: %-58s %6s %10s %10s %10s\n' "$1" "$n" "$(q_of "$n")" "$(q_of "$n" max)" "$(awk -v q="$(q_of "$n" max)" 'BEGIN { printf "%g", 600 * q }')"; }
  qline "plain" "$(nproc)"
  qline "OMP_NUM_THREADS=64 (GNU nproc reads it)" "$(env OMP_NUM_THREADS=64 nproc)"
  qline "OMP_THREAD_LIMIT=1" "$(env OMP_THREAD_LIMIT=1 nproc)"
  qline "an exported function, BASH_FUNC_nproc%%" "$(env 'BASH_FUNC_nproc%%=() { echo 64; }' bash -c nproc)"
  qline "an nproc earlier on PATH (as the checkout's bin/ is)" "$(PATH="$scratch/bin:$PATH" bash -c nproc)"
  qline "gate.sh started under taskset -c 0" "$(taskset -c 0 nproc)"
  fb="$(taskset -c 0 bash -c "taskset -pc $eff \$\$ > /dev/null && nproc")"
  echo "q: a process started under taskset -c 0 sets its own mask back to $eff and then runs on $fb CPUs: the mask bounds no process of the container"
  { echo "nproc_omp $(env OMP_NUM_THREADS=64 nproc)"; echo "nproc_taskset $(taskset -c 0 nproc)"; echo "cpu_max $(cat "$CG/cpu.max")"; } >> "$MEASURED"
}

# ---- can CPU leave C, can Q be raised from inside (B1, B3; questions 2 and 4) ---------------------------------------------------------
probe_escape() {
  local u0 u1 pid
  echo "escape: /sys/fs/cgroup is mounted: $(awk '$5 == "/sys/fs/cgroup" { print "options " $6 ", type " $8 ", super " $10 }' /proc/self/mountinfo)"
  echo "escape: /proc/self/cgroup: $(cat /proc/self/cgroup); CapEff $(awk '$1 == "CapEff:" { print $2 }' /proc/self/status); uid $(id -u)"
  echo "escape: mkdir a child cgroup: $(mkdir "$CG/rv-cpubudget" 2>&1 || true)"
  echo "escape: move this shell to the root's cgroup.procs: $( (echo $$ > "$CG/cgroup.procs") 2>&1 || true)"
  echo "escape: write cpu.max: $( (echo "400000 100000" > "$CG/cpu.max") 2>&1 || true)"
  echo "escape: a user namespace (unshare -Ur), to remount: $(unshare -Ur true 2>&1 || true)"
  echo "escape: cpu.max after the attempts: $(cat "$CG/cpu.max")"
  # a daemon started before the tier: a detached process (its own session, not a child of the "tier") that burns one core
  setsid bash -c 'end=$((SECONDS + 6)); while [ "$SECONDS" -lt "$end" ]; do :; done' > /dev/null 2>&1 & pid=$!
  pause 1.5
  u0="$(usage_us)"; pause 3; u1="$(usage_us)"
  echo "escape: a detached process started 1.5 s before a 3 s window: the window's usage_usec grew by $(( (u1 - u0) / 1000 )) ms (the process burns up to 3000 of it)"
  kill "$pid" 2> /dev/null; wait "$pid" 2> /dev/null
  u0="$(usage_us)"; pause 3; u1="$(usage_us)"
  echo "escape: the same window with it stopped: $(( (u1 - u0) / 1000 )) ms (this session and the host's share of the container)"
}

# ---- P (B1; question 2) -------------------------------------------------------------------------------------------------------------
probe_ptimes() {
  local i u0 u1 ms
  for i in 1 2 3 4 5; do
    u0="$(usage_us)"; ms="$(probe_ms)"; u1="$(usage_us)"
    echo "ptimes: reading $i: the probe's CPU by times $ms ms, usage_usec over it $(( (u1 - u0) / 1000 )) ms, difference $(( (u1 - u0) / 1000 - ms )) ms (load $(load))"
  done
}

# ---- f beside the container's own load (B2; questions 1 and 3) ----------------------------------------------------------------------
probe_self() {
  local n="${1:-4}" r kind ms n0 n1 pids alone=() jvm=() sh=() k
  javac -d "$scratch/burn" "$here/tools/Burn.java" || { echo "self: Burn.java does not compile"; return 1; }
  for ((r = 1; r <= n; r++)); do
    for kind in alone jvm4 sh2; do
      pids=()
      case "$kind" in
        jvm4) for k in 1 2 3 4; do java -XX:ActiveProcessorCount=1 -cp "$scratch/burn" Burn 60 1 > /dev/null 2>&1 & pids+=($!); done ;;
        sh2)  for k in 1 2; do bash -c 'while :; do :; done' & pids+=($!); done ;;
      esac
      [ "$kind" = alone ] || pause 1.5
      n0="$(throttled)"; ms="$(probe_ms)"; n1="$(throttled)"
      [ "${#pids[@]}" = 0 ] || { kill "${pids[@]}" 2> /dev/null; wait "${pids[@]}" 2> /dev/null; }
      case "$kind" in alone) alone+=("$ms") ;; jvm4) jvm+=("$ms") ;; sh2) sh+=("$ms") ;; esac
      echo "self: round $r, $(printf '%-5s' "$kind"): probe $ms ms, factor $(factor "$ms") (quiet CPU $QUIET_MS), throttled periods $((n1 - n0)), load $(load)"
    done
  done
  local med lo hi kname; med="$(printf '%s\n' "${alone[@]}" | median)"
  echo "self: alone: ${alone[*]} ms, median $med, factors $(for k in "${alone[@]}"; do factor "$k"; echo; done | tr '\n' ' ')"
  for kname in jvm sh; do
    local -n arr="$kname"
    lo="$(printf '%s\n' "${arr[@]}" | sort -n | head -1)"; hi="$(printf '%s\n' "${arr[@]}" | sort -n | tail -1)"
    echo "self: beside $([ "$kname" = jvm ] && echo "four one-thread JVMs" || echo "two shell loops"): ${arr[*]} ms; lowest $lo (factor $(factor "$lo"), against the median alone $(factor "$lo" "$med")), highest $hi (factor $(factor "$hi"), against the median alone $(factor "$hi" "$med"))"
    [ "$kname" != jvm ] || { echo "self_min_ms $lo"; echo "self_max_ms $hi"; } >> "$MEASURED"
    unset -n arr
  done
  echo "alone_median_ms $med" >> "$MEASURED"
}

# ---- the environment and the probe (B2, B7; question 6) -----------------------------------------------------------------------------
probe_env() {
  local v r ms lm
  for v in "" "JAVA_TOOL_OPTIONS=-Xint" "JDK_JAVA_OPTIONS=-Xint" "_JAVA_OPTIONS=-Xshare:off"; do
    for r in 1 2; do
      ms="$(cpu_of env $v bash scripts/gate-probe.sh)"
      lm="$(cpu_of env $v env -C lean lean ../scripts/probe/Probe.lean)"
      echo "env: $(printf '%-28s' "${v:-(none)}") run $r: probe $ms ms, factor $(factor "$ms"); its Lean part alone $lm ms"
    done
  done
}

# ---- L and the readings outside steps (B2, B4, B5) ----------------------------------------------------------------------------------
# Today's code: a timed set (BG_PROBE_AFTER) over its cap takes one reading in bg_end, outside any timeout; B2 copies it for t0. A probe that
# stops making progress there holds the tier past three times its budget. The tier runs from today's scripts/gate.sh, sourced (functions only),
# with stand-ins for the probe and for the checkout's hash, as the self-test replaces functions.
probe_hang() {
  local pid
  mkdir -p "$scratch/cache"
  setsid bash -c '
    . scripts/gate.sh
    probe_check() { return 0; }; probe_quiet_ms() { echo 4000; }
    probe_cpu_ms() { timeout 60 tail -f /dev/null; echo 4000; }      # a reading that has stopped making progress
    memo_prepare() { MEMO_TREE=stand-in; }                           # no hash of the checkout: the budget is for the set and its reading
    st() { BG_ALWAYS=1 BG_PROBE_AFTER=1 BG_CPU_CAP_MS=1 bg_begin "a set that runs alone" bash -c "for ((i = 0; i < 100000; i++)); do :; done"; bg_end "a set that runs alone"; }
    ACHATES_CACHE="$0" run_tier st-hang 5 st' "$scratch/cache" > "$scratch/hang.out" 2>&1 & pid=$!
  timeout 20 tail -f --pid="$pid" /dev/null
  if kill -0 "$pid" 2> /dev/null; then
    echo "hang: a tier with a budget of 5 s (3 x 5 = 15) is still running after 20 s, in the reading after its set; its output so far: $(tr '\n' '|' < "$scratch/hang.out"), no total line"
    pkill -TERM -s "$pid" 2> /dev/null; wait "$pid" 2> /dev/null     # by session: timeout(1) puts its command in a process group of its own
  else
    echo "hang: the tier ended within 20 s: $(tail -n 3 "$scratch/hang.out" | tr '\n' '|')"
  fi
}

probe_rule() { if [ -s "$MEASURED" ]; then python3 "$here/tools/rule.py" --measured "$MEASURED"; else python3 "$here/tools/rule.py"; fi; }

echo "probes: $(date -u +%FT%TZ), host load $(cut -d' ' -f1-3 /proc/loadavg), quiet CPU $QUIET_MS ms, scratch $scratch"
case "$mode" in
  q) probe_q ;; escape) probe_escape ;; ptimes) probe_ptimes ;; self) probe_self "${3:-4}" ;; env) probe_env ;; hang) probe_hang ;;
  rule) probe_rule ;;
  all) probe_q; probe_escape; probe_ptimes; probe_self 4; probe_env; probe_hang; probe_rule ;;
  *) echo "usage: probes.sh <q|escape|ptimes|self|env|hang|rule|all> [repo root]" >&2; exit 2 ;;
esac
echo "probes: done, host load $(cut -d' ' -f1-3 /proc/loadavg)"
