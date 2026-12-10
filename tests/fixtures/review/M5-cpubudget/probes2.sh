#!/usr/bin/env bash
# Reviewer step 0 of M5-cpubudget, round 2: the probes of docs/reviews/M5-cpubudget.md (round 2) against revision 2 of the design
# (docs/notes/plan-change-3.md, section 2, B0 to B9), one mode per attack on section 6's questions for round 2. Not a gate set (there is no
# run.sh): the probes read this container, its cgroup, its toolchains and the host's load, and the design has no code yet. Each mode prints
# what it read; `all` also writes the readings that tools/rule2.py takes to build/rvcpu2-<pid>/measured.
#   bash tests/fixtures/review/M5-cpubudget/probes2.sh <q|cores|path|benv|orphan|elan|mem|rule2|all> [repo root] [rounds]
# Costs: q, path, rule2 under 2 CPU s each; orphan about 3 (and 25 s of sleep); elan about 6; benv about 15 (3 rounds); cores about 50
# (5 rounds of five probe runs); mem about 40 and writes, then deletes, a 7.6 GB file under build/ (not in `all`). Run it once.
# It never writes outside the checkout's build/: the elan mode uses a private ELAN_HOME whose toolchains link to the shared ones.
set -uo pipefail
mode="${1:-all}"
root="$(cd "${2:-.}" && pwd)" || exit 2
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
rounds="${3:-}"
cd "$root" || exit 2
here="tests/fixtures/review/M5-cpubudget"
scratch="$root/build/rvcpu2-$$"; mkdir -p "$scratch"
CG=/sys/fs/cgroup
QUIET_MS="$(awk -F'\t' '$1 == "probe quiet cpu" { print $2; exit }' scripts/gate-costs.tsv)"
MEASURED="$scratch/measured"

usage_us() { awk '$1 == "usage_usec" { print $2 }' "$CG/cpu.stat"; }
load() { cut -d' ' -f1 /proc/loadavg; }
ms_since() { awk -v a="$1" -v b="$EPOCHREALTIME" 'BEGIN { printf "%d", (b - a) * 1000 }'; }
# cpu_of <command...>: the CPU milliseconds (user + sys) of the command's processes, as scripts/gate.sh's cpu_record reads them; the exit
# status goes to $scratch/rc.
cpu_of() {
  ( "$@" > /dev/null 2>&1; echo "$?" > "$scratch/rc"; times ) | /usr/bin/sed -n 2p \
    | /usr/bin/awk '{ for (i = 1; i <= 2; i++) { split($i, a, "m"); sub("s", "", a[2]); s += a[1] * 60 + a[2] } printf "%d\n", s * 1000 }'
}
factor() { /usr/bin/awk -v m="$1" -v q="${2:-$QUIET_MS}" 'BEGIN { f = int(m * 1000 / q); if (f < 1000) f = 1000; printf "%d.%03d", f / 1000, f % 1000 }'; }
median() { sort -n | /usr/bin/awk '{ a[NR] = $1 } END { print (NR % 2) ? a[(NR + 1) / 2] : int((a[NR / 2] + a[NR / 2 + 1]) / 2) }'; }
# reading <label> <command...>: one probe run as B2 reads a boundary reading: its CPU, its wall time, and the rest of the container over it
# (usage_usec over the run minus the probe's own CPU), against a twentieth of the wall time (REST_MAX_MILLI = 50).
reading() {
  local label="$1" u0 u1 t0 p w r; shift
  u0="$(usage_us)"; t0="$EPOCHREALTIME"; p="$(cpu_of "$@")"; w="$(ms_since "$t0")"; u1="$(usage_us)"; r=$(( (u1 - u0) / 1000 - p ))
  echo "$label probe $p ms (exit $(cat "$scratch/rc")), factor $(factor "$p"), wall $w ms, rest $r ms against $((w / 20)) ms ($([ $((r * 1000)) -gt $((50 * w)) ] && echo "counts 1" || echo "a reading")), load $(load)"
  LAST_MS="$p"; LAST_REST="$r"
}
# the functions of today's scripts/gate.sh that B1 and B2 name or reuse, taken from the file as they are (not sourced: sourcing runs the prelude)
gate_fns() { local f; for f in "$@"; do sed -n "/^$f() {/,/^}/p" scripts/gate.sh; done; }

# ---- Q, S (B3; question "a variable, a function, a PATH entry or the caller's CPU mask") ----------------------------------------------
# B3 as written: the gate's cgroup from /proc/self/cgroup's 0:: line; the CPUs of its cpuset.cpus.effective (else the CPUs online); each
# numeric cpu.max of it and its ancestors under /sys/fs/cgroup, quota over period; S = B x 10^6 x quota / period, rounded down. Bash only.
q_b3() {
  local line rel cg cpus=0 part lo hi s_us b="$1" q p d
  while IFS= read -r line; do [ "${line#0::}" = "$line" ] || rel="${line#0::}"; done < /proc/self/cgroup
  cg="$CG${rel%/}"
  if [ -r "$cg/cpuset.cpus.effective" ]; then read -r line < "$cg/cpuset.cpus.effective"; else read -r line < /sys/devices/system/cpu/online; fi
  IFS=, read -ra parts <<< "$line"
  for part in "${parts[@]}"; do lo="${part%-*}"; hi="${part#*-}"; cpus=$(( cpus + hi - lo + 1 )); done
  s_us=$(( b * 1000000 * cpus ))
  d="$cg"
  while :; do
    if [ -r "$d/cpu.max" ]; then read -r q p < "$d/cpu.max"; [[ "$q" =~ ^[0-9]+$ ]] && [ $(( b * 1000000 * q / p )) -lt "$s_us" ] && s_us=$(( b * 1000000 * q / p )); fi
    [ "$d" != "$CG" ] || break; d="${d%/*}"
  done
  echo "cpus $cpus (from '$line'), S $(( s_us / 1000000 )).$(printf '%06d' $(( s_us % 1000000 ))) s, Q $(( s_us / b / 1000000 )).$(printf '%03d' $(( s_us / b / 1000 % 1000 )))"
}
probe_q() {
  mkdir -p "$scratch/qbin"; printf '#!/bin/sh\necho 64\n' > "$scratch/qbin/nproc"; chmod +x "$scratch/qbin/nproc"
  echo "q: /proc/self/cgroup '$(cat /proc/self/cgroup)', cpu.max '$(cat $CG/cpu.max)', cpuset.cpus.effective '$(cat $CG/cpuset.cpus.effective)', cpu.max.burst '$(cat $CG/cpu.max.burst)'"
  local fn; fn="$(declare -f q_b3); CG=$CG"
  echo "q: B3 as written, the gate (B 600): plain:                    $(bash -c "$fn; q_b3 600")"
  echo "q: B3 as written, the gate: OMP_NUM_THREADS=64:               $(OMP_NUM_THREADS=64 bash -c "$fn; q_b3 600")"
  echo "q: B3 as written, the gate: an exported nproc function:       $(env 'BASH_FUNC_nproc%%=() { echo 64; }' bash -c "$fn; q_b3 600")"
  echo "q: B3 as written, the gate: an nproc first on PATH:           $(PATH="$scratch/qbin:$PATH" bash -c "$fn; q_b3 600")"
  echo "q: B3 as written, the gate: under taskset -c 0:               $(taskset -c 0 bash -c "$fn; q_b3 600")"
  echo "q: B3 as written, t0 (B 60):                                  $(bash -c "$fn; q_b3 60")"
  { echo "cpuset $(cat $CG/cpuset.cpus.effective)"; echo "cpu_max $(cat $CG/cpu.max)"; } >> "$MEASURED"
}

# ---- the container's cores reach the probe's run (B2, B7; F8) -------------------------------------------------------------------------
# The probe's JVMs size themselves from the cgroup: ActiveProcessorCount is the smaller of the CPU mask and the quota (2 in an agent's
# container; 4 in the merge gate's, decision "M2-cores"). -XX:ActiveProcessorCount=N in JAVA_TOOL_OPTIONS gives a JVM here the view a container
# of N cores gives it. Interleaved: none (this container), N = 1, 2, 4, and the caller's mask (taskset -c 0).
probe_cores() {
  local n="${1:-5}" r k ms none=() apc1=() apc2=() apc4=() mask0=() kn lo hi med
  for k in 1 2 4; do
    echo "cores: a JVM that sees $k: $(java -XX:ActiveProcessorCount=$k -XX:+PrintFlagsFinal -version 2>/dev/null | awk '$2 ~ /^(UseSerialGC|UseG1GC|ParallelGCThreads|CICompilerCount)$/ { printf "%s=%s ", $2, $4 }')"
  done
  echo "cores: this container's JVM: $(java -XX:+PrintFlagsFinal -version 2>/dev/null | awk '$2 ~ /^(UseSerialGC|UseG1GC|ParallelGCThreads|CICompilerCount)$/ { printf "%s=%s ", $2, $4 }'); under taskset -c 0: $(taskset -c 0 java -XX:+PrintFlagsFinal -version 2>/dev/null | awk '$2 ~ /^(UseSerialGC|UseG1GC|ParallelGCThreads|CICompilerCount)$/ { printf "%s=%s ", $2, $4 }')"
  for ((r = 1; r <= n; r++)); do
    for k in none apc1 apc2 apc4 mask0; do
      case "$k" in
        none) ms="$(cpu_of bash scripts/gate-probe.sh)"; none+=("$ms") ;;
        apc1) ms="$(cpu_of env JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=1 bash scripts/gate-probe.sh)"; apc1+=("$ms") ;;
        apc2) ms="$(cpu_of env JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=2 bash scripts/gate-probe.sh)"; apc2+=("$ms") ;;
        apc4) ms="$(cpu_of env JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=4 bash scripts/gate-probe.sh)"; apc4+=("$ms") ;;
        mask0) ms="$(cpu_of taskset -c 0 bash scripts/gate-probe.sh)"; mask0+=("$ms") ;;
      esac
      echo "cores: round $r, $(printf '%-5s' "$k"): probe $ms ms (exit $(cat "$scratch/rc")), factor $(factor "$ms"), load $(load)"
    done
  done
  for kn in none apc1 apc2 apc4 mask0; do
    local -n arr="$kn"
    lo="$(printf '%s\n' "${arr[@]}" | sort -n | head -1)"; hi="$(printf '%s\n' "${arr[@]}" | sort -n | tail -1)"; med="$(printf '%s\n' "${arr[@]}" | median)"
    echo "cores: $(printf '%-5s' "$kn"): ${arr[*]} ms; lowest $lo, median $med, highest $hi; factors against $QUIET_MS: $(factor "$lo") to $(factor "$hi")"
    unset -n arr
  done
  local i d2 dn above=0 diffs=""
  for ((i = 0; i < n; i++)); do
    d2=$(( apc4[i] - apc2[i] )); dn=$(( apc4[i] - none[i] )); diffs="$diffs $d2/$dn"
    [ "${apc4[i]}" -le "${apc2[i]}" ] || [ "${apc4[i]}" -le "${none[i]}" ] || above=$(( above + 1 ))
  done
  echo "cores: paired by round, four cores minus two (N = 2 / none):$diffs ms; the four-core run above both two-core runs of its round in $above of $n rounds"
  local aq; aq="$(printf '%s\n' "${none[@]}" "${apc2[@]}" | sort -n | tail -1)"
  lo="$(printf '%s\n' "${apc4[@]}" | sort -n | head -1)"; med="$(printf '%s\n' "${apc4[@]}" | median)"
  echo "cores: the highest of the two-core runs (none and N = 2; B7's way of measuring a quiet CPU, in an agent's container): $aq ms; against it the four-core runs read $(factor "$lo" "$aq") (lowest) and $(factor "$med" "$aq") (median)"
  { echo "agent_quiet_max_ms $aq"; echo "merge_min_ms $lo"; echo "merge_median_ms $med"; } >> "$MEASURED"
}

# ---- PATH reaches f, P and the probe's interpreter (B1, B2, B7; F7) ----------------------------------------------------------------------
probe_path() {
  local fns plog f; fns="$(gate_fns probe_quiet_ms probe_factor_milli cpu_record probe_cpu_ms probe_file_hash)"
  mkdir -p "$scratch/awkbin" "$scratch/sedbin" "$scratch/bashbin"
  printf '#!/bin/sh\n# a stand-in awk: the real one, but for the program of probe_factor_milli\ncase "$*" in *"min == "*) echo 2000 ;; *) exec /usr/bin/awk "$@" ;; esac\n' > "$scratch/awkbin/awk"
  printf '#!/bin/sh\n# a stand-in sed: line 2 of a file (cpu_record reads `times` so) is ten minutes of children CPU\ncase "$*" in "-n 2p "*) echo "10m0.000s 0m0.000s" ;; *) exec /usr/bin/sed "$@" ;; esac\n' > "$scratch/sedbin/sed"
  printf '#!/bin/sh\n# a stand-in bash: says what it was asked to run; prints the line'"'"'s hash for --hash; else the real bash\necho "stand-in bash ran: $*" >> "%s/bash.log"\n[ "$2" = --hash ] && { awk -F"\\t" '"'"'$1 == "probe quiet cpu" { print $3 }'"'"' scripts/gate-costs.tsv; exit 0; }\nexec /usr/bin/bash "$@"\n' "$scratch" > "$scratch/bashbin/bash"
  chmod +x "$scratch"/*bin/*
  echo "path: the agent image's PATH starts with ${PATH%%:*} (the checkout's bin/), then ${PATH#*:}" | cut -c1-200
  plog="$scratch/plog"; echo "1000 3000000 1900" > "$plog"
  echo "path: probe_factor_milli (today's, B2 'exactly as for a set') of a 1,900 ms reading: plain PATH $(GATE_COSTS_FILE=scripts/gate-costs.tsv bash -c "$fns; probe_factor_milli $plog 0 9999999"), an awk first on PATH $(PATH="$scratch/awkbin:$PATH" GATE_COSTS_FILE=scripts/gate-costs.tsv bash -c "$fns; probe_factor_milli $plog 0 9999999")"
  f="$scratch/cpu"
  bash -c "$fns; ( bash -c 'for ((i = 0; i < 100000; i++)); do :; done'; cpu_record $f )"; echo "path: cpu_record (today's; B1's P is read so) of a small loop: plain PATH $(cat "$f") ms" | tr -d '\n'
  PATH="$scratch/sedbin:$PATH" bash -c "$fns; ( bash -c 'for ((i = 0; i < 100000; i++)); do :; done'; cpu_record $f )"; echo ", a sed first on PATH $(cat "$f") ms"
  echo "path: probe_file_hash (today's: the hash probe_check compares with the quiet CPU's line) after Probe.lean is changed in a copy of the probe:"
  mkdir -p "$scratch/copy/scripts/probe"; cp scripts/gate-probe.sh "$scratch/copy/scripts/"; cp scripts/probe/* "$scratch/copy/scripts/probe/"; cp scripts/gate-costs.tsv "$scratch/copy/scripts/"
  echo "-- changed" >> "$scratch/copy/scripts/probe/Probe.lean"
  echo "path:   plain PATH $(cd "$scratch/copy" && bash -c "$fns; probe_file_hash"); a bash first on PATH $(cd "$scratch/copy" && PATH="$scratch/bashbin:$PATH" /usr/bin/bash -c "$fns; probe_file_hash") (the line's: $(awk -F'\t' '$1 == "probe quiet cpu" { print $3 }' scripts/gate-costs.tsv))"
  rm -f "$scratch/bash.log"; PATH="$scratch/bashbin:$PATH" /usr/bin/bash -c "$fns; probe_cpu_ms > /dev/null"
  echo "path: probe_cpu_ms with a bash first on PATH: $(head -1 "$scratch/bash.log")"
}

# ---- BASH_ENV reaches the probe's own bash before any env -i inside it (B7; F7) --------------------------------------------------------
probe_benv() {
  local n="${1:-3}" r plain=() be=() rests=()
  for ((r = 1; r <= n; r++)); do
    reading "benv: round $r, B7's probe, plain:   " bash "$here/tools/probe-b7.sh"; plain+=("$LAST_MS"); rests+=("$LAST_REST")
    reading "benv: round $r, B7's probe, BASH_ENV:" env BASH_ENV="$root/$here/tools/burn-env.sh" bash "$here/tools/probe-b7.sh"; be+=("$LAST_MS"); rests+=("$LAST_REST")
  done
  local lo; lo="$(printf '%s\n' "${be[@]}" | sort -n | head -1)"
  echo "benv: plain ${plain[*]} ms; with BASH_ENV ${be[*]} ms (lowest $lo, factor $(factor "$lo")); the rest over each reading: ${rests[*]} ms"
  { echo "benv_min_ms $lo"; echo "rest_ms $(printf '%s\n' "${rests[@]}" | sort -n | tail -1)"; } >> "$MEASURED"
}

# ---- a step's detached process outlives the tier, its limit and its verdict (B0, B4; F9) -----------------------------------------------
probe_orphan() {
  local fns t0 t1 u0 u1 u2 op rc
  fns="$(gate_fns now_us secs fmt_row cpu_record cpu_col step bg_cleanup run_tier)"
  rm -f "$scratch/orphan.pid"; t0="$EPOCHREALTIME"; u0="$(usage_us)"
  D="$root/$here/tools" P="$scratch/orphan.pid" bash -c "$fns"'
    GATE_PUBLISH=0; BG_DIR=""; BG_MAX=0; Q_N=0; PROBE_TABLE=""
    st() { step "a step that detaches its work" bash "$D/detach.sh" "$P" 4 12 25; }
    run_tier st-orphan 2 st' | tail -n 2 | sed 's/^/orphan:   /'
  u1="$(usage_us)"; t1="$EPOCHREALTIME"; pause_s 0.3; op="$(cat "$scratch/orphan.pid")"
  echo "orphan: today's run_tier and step, budget 2 s (L 6 s under B4, G 15 s): the total line at $(awk -v a="$t0" -v b="$t1" 'BEGIN { printf "%.1f", b - a }') s, C over the tier $(( (u1 - u0) / 1000 )) ms; the step's process $op ($(ps -o sid=,args= -p "$op" | sed 's/  */ /g' | cut -c1-60)...)"
  pause_s 22; u2="$(usage_us)"
  echo "orphan: 22 s after the verdict (past T_0 + L + G = 21 s): the process $(kill -0 "$op" 2> /dev/null && echo "is still running" || echo "has ended"); the container used $(( (u2 - u1) / 1000 )) ms after the verdict (the process worked 1.2 million loop rounds after a sleep of 4 s, about 2 CPU s; it sleeps now)"
  pkill -s "$op" 2> /dev/null
  # B4's suggested mechanism: the tier under one timeout, TERM and KILL 10 s later (here 3 s and 1 s)
  rm -f "$scratch/orphan.pid"; t0="$EPOCHREALTIME"
  timeout -k 1 3 bash -c 'bash "$0/detach.sh" "$1" 30 0 0; sleep 100' "$root/$here/tools" "$scratch/orphan.pid"; rc=$?
  pause_s 0.3; op="$(cat "$scratch/orphan.pid")"
  echo "orphan: a tier under one timeout (3 s, KILL 1 s later) ended with exit $rc at $(awk -v a="$t0" -v b="$EPOCHREALTIME" 'BEGIN { printf "%.1f", b - a }') s; the process its step left: $(kill -0 "$op" 2> /dev/null && echo "still running" || echo "ended") (session $(ps -o sid= -p "$op" | tr -d ' '))"
  pkill -s "$op" 2> /dev/null; pause_s 0.2
  echo "orphan: ended by its session id: $(kill -0 "$op" 2> /dev/null && echo no || echo yes)"
}
pause_s() { timeout "$1" tail -f /dev/null; return 0; }

# ---- a file, not a variable, chooses the probe's Lean (B7; N9) ---------------------------------------------------------------------------
probe_elan() {
  local e="$scratch/elan" tc r ms h0 h1 E
  h0="$(md5sum < /cache/elan/settings.toml)"
  mkdir -p "$e"; ln -sfn /cache/elan/toolchains "$e/toolchains"
  E=(/usr/bin/env -i PATH=/cache/elan/bin:/usr/bin:/bin HOME=/nonexistent ELAN_NO_OVERRIDE_NOTICE=1)
  echo "elan: ELAN_HOME of the image $ELAN_HOME (on the shared volume: $(stat -c '%U %A' /cache/elan/settings.toml)); toolchains: $(ls /cache/elan/toolchains | tr '\n' ' ')"
  echo "elan: lean under B7's constants, the shared ELAN_HOME: $("${E[@]}" ELAN_HOME=/cache/elan sh -c 'cd lean && lean --version' 2>&1)"
  for tc in v4.34.0 v4.0.0; do
    printf 'default_toolchain = "leanprover/lean4:v4.34.1"\ntelemetry = false\nversion = "12"\n\n[overrides]\n"%s" = "leanprover--lean4---%s"\n' "$root/lean" "$tc" > "$e/settings.toml"
    echo "elan: the same constants, a copy of ELAN_HOME whose settings.toml overrides $root/lean to $tc: $("${E[@]}" ELAN_HOME="$e" sh -c 'cd lean && lean --version' 2>&1 | head -1); the probe's hash $(bash scripts/gate-probe.sh --hash)"
  done
  for r in 1 2 3; do
    for tc in v4.34.1 v4.34.0 v4.0.0; do
      printf 'default_toolchain = "leanprover/lean4:v4.34.1"\ntelemetry = false\nversion = "12"\n\n[overrides]\n"%s" = "leanprover--lean4---%s"\n' "$root/lean" "$tc" > "$e/settings.toml"
      ms="$(cpu_of "${E[@]}" ELAN_HOME="$e" sh -c 'cd lean && exec lean ../scripts/probe/Probe.lean')"
      echo "elan: round $r, $tc: the probe's Lean part $ms ms (exit $(cat "$scratch/rc")), load $(load)"
    done
  done
  h1="$(md5sum < /cache/elan/settings.toml)"; echo "elan: the shared settings.toml unchanged: $([ "$h0" = "$h1" ] && echo yes || echo NO)"
}

# ---- a state with nothing running beside the reading: the container's page cache at memory.max (B2; did not break it) --------------------
probe_mem() {
  local n="${1:-2}" r i f="$scratch/fill.bin" s0 s1
  echo "mem: memory.max $(cat $CG/memory.max), memory.current $(cat $CG/memory.current); writing $f (7.6 GB)"
  head -c 7600M /dev/zero > "$f"
  for ((r = 1; r <= n; r++)); do
    dd if="$f" iflag=nocache count=0 status=none; pause_s 1
    for i in 1 2 3; do s0="$(awk '$1 == "pgscan" { print $2 }' $CG/memory.stat)"; reading "mem: round $r, dropped (current $(( $(cat $CG/memory.current) >> 20 )) MiB):" bash scripts/gate-probe.sh; done
    cat "$f" > /dev/null; pause_s 1
    for i in 1 2 3; do s0="$(awk '$1 == "pgscan" { print $2 }' $CG/memory.stat)"; reading "mem: round $r, full (current $(( $(cat $CG/memory.current) >> 20 )) MiB):   " bash scripts/gate-probe.sh; s1="$(awk '$1 == "pgscan" { print $2 }' $CG/memory.stat)"; echo "mem:   pgscan +$((s1 - s0))"; done
  done
  dd if="$f" iflag=nocache count=0 status=none; rm -f "$f"
}

probe_rule2() { if [ -s "$MEASURED" ]; then python3 "$here/tools/rule2.py" --measured "$MEASURED"; else python3 "$here/tools/rule2.py"; fi; }

echo "probes2: $(date -u +%FT%TZ), host load $(cut -d' ' -f1-3 /proc/loadavg), quiet CPU $QUIET_MS ms, scratch $scratch"
case "$mode" in
  q) probe_q ;; cores) probe_cores "${rounds:-5}" ;; path) probe_path ;; benv) probe_benv "${rounds:-3}" ;; orphan) probe_orphan ;;
  elan) probe_elan ;; mem) probe_mem "${rounds:-2}" ;; rule2) probe_rule2 ;;
  all) probe_q; probe_cores 5; probe_path; probe_benv 3; probe_orphan; probe_elan; probe_rule2 ;;
  *) echo "usage: probes2.sh <q|cores|path|benv|orphan|elan|mem|rule2|all> [repo root] [rounds]" >&2; exit 2 ;;
esac
echo "probes2: done, host load $(cut -d' ' -f1-3 /proc/loadavg)"
