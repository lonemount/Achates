# CPU-budget judgement (plan-change-3 revision 3, B0-B8). Sourced before prelude.
# All judgement reads are bash builtins. Helper programs use absolute paths and env -i.
readonly BUDGET_T0=60 BUDGET_GATE=600 LIMIT_MULTIPLIER=3
readonly REST_MAX_MILLI=50
now_us() { local t="$EPOCHREALTIME"; t="${t/,/.}"; printf '%s\n' "$(( ${t%.*} * 1000000 + 10#${t#*.} ))"; }
secs() { printf '%d.%01d' "$(( $1 / 1000000 ))" "$(( $1 % 1000000 / 100000 ))"; }
cg_dir() {
  local h controllers path
  while IFS=: read -r h controllers path; do
    if [[ "$h" == 0 && -z "$controllers" && "$path" == /* && "$path" != *..* ]]; then
      printf '/sys/fs/cgroup%s\n' "${path%/}"; return 0
    fi
  done < /proc/self/cgroup
  return 1
}
usage_us() {
  local key value rest
  [[ -r "$CG_DIR/cpu.stat" ]] || return 1
  while read -r key value rest; do
    if [[ "$key" == usage_usec && "$value" =~ ^[0-9]+$ ]]; then printf '%s\n' "$value"; return 0; fi
  done < "$CG_DIR/cpu.stat"
  return 1
}
cpu_count() {
  local list="$1" part first last total=0
  while [[ -n "$list" ]]; do
    part="${list%%,*}"; if [[ "$list" == *,* ]]; then list="${list#*,}"; else list=""; fi
    if [[ "$part" =~ ^([0-9]+)-([0-9]+)$ ]]; then
      first="${BASH_REMATCH[1]}"; last="${BASH_REMATCH[2]}"; (( last >= first )) || return 1
      total=$((total + last - first + 1))
    elif [[ "$part" =~ ^[0-9]+$ ]]; then total=$((total + 1)); else return 1; fi
  done
  (( total > 0 )) || return 1
  printf '%s\n' "$total"
}
# Fractions stay rational until S is rounded down. Visible ancestors impose their own quota.
share_read() {
  local directory="$1" root="$2" online="$3" cpus quota period extra count n d
  if ! read -r cpus < "$directory/cpuset.cpus.effective" 2>/dev/null || [[ -z "$cpus" ]]; then
    read -r cpus < "$online" || return 1
  fi
  count="$(cpu_count "$cpus")" || return 1
  n="$count"; d=1
  while :; do
    if [[ -r "$directory/cpu.max" ]]; then
      read -r quota period extra < "$directory/cpu.max" || return 1
      [[ "$period" =~ ^[1-9][0-9]*$ && -z "$extra" ]] || return 1
      if [[ "$quota" != max ]]; then
        [[ "$quota" =~ ^[1-9][0-9]*$ ]] || return 1
        if (( quota * d < n * period )); then n="$quota"; d="$period"; fi
      fi
    else return 1; fi
    [[ "$directory" != "$root" ]] || break
    [[ "$directory" == "$root/"* ]] || return 1
    directory="${directory%/*}"
  done
  printf '%s %s\n' "$n" "$d"
}
cpu_record() {
  local first children u s a b um sm
  # Command substitution would read the times of a fresh subshell, losing the waited-for CPU.
  times > "$1.times"
  { read -r first; read -r u s; } < "$1.times"
  a="${u%m*}"; b="${u#*m}"; b="${b%s}"; um=$(( a * 60000 + 10#${b%.*} * 1000 + 10#${b#*.} ))
  a="${s%m*}"; b="${s#*m}"; b="${b%s}"; sm=$(( a * 60000 + 10#${b%.*} * 1000 + 10#${b#*.} ))
  printf '%s\n' "$((um + sm))" > "$1"
  /usr/bin/env -i /usr/bin/rm -f "$1.times"
}
PROBE_LOG=""; SPAN_ACTIVE=0; CPU_AVAILABLE=0; CPU_START=0; CG_DIR=""; Q_NUM=0; Q_DEN=1
Q_SOURCES=""
T_START=0; TIER_BUDGET_US=0; TIER_LIMIT_US=0; CONTROL=""; SUPERVISOR_PID=0
span_start() {
  # First readings in the tier, before any prelude, sourced files or run_tier.
  local t="$SPAN_CLOCK"; t="${t/,/.}"
  T_START="$(( ${t%.*} * 1000000 + 10#${t#*.} ))"
  CG_DIR="$SPAN_CGROUP"; CPU_START="$SPAN_CPU"
  local q
  q="$(share_read "$CG_DIR" /sys/fs/cgroup /sys/devices/system/cpu/online)" || q=""
  if [[ -n "$CPU_START" && -n "$q" ]]; then read -r Q_NUM Q_DEN <<< "$q"; CPU_AVAILABLE=1; fi
  local directory="$CG_DIR" value
  Q_SOURCES="cpuset=$CG_DIR/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online)"
  while [[ "$directory" == /sys/fs/cgroup* ]]; do
    if [[ -r "$directory/cpu.max" ]]; then read -r value < "$directory/cpu.max"; Q_SOURCES+="; $directory/cpu.max=$value"; fi
    if [[ -r "$directory/cpu.max.burst" ]]; then
      read -r value < "$directory/cpu.max.burst"
      [[ "$value" == 0 ]] || Q_SOURCES+="; $directory/cpu.max.burst=$value"
    fi
    [[ "$directory" != /sys/fs/cgroup ]] || break
    directory="${directory%/*}"
  done
  CONTROL="$1"; SUPERVISOR_PID="$PPID"; SPAN_ACTIVE=1
  case "$2" in t0) TIER_BUDGET_US=60000000;; gate) TIER_BUDGET_US=600000000;; *) TIER_BUDGET_US=0;; esac
  TIER_LIMIT_US=$((TIER_BUDGET_US * LIMIT_MULTIPLIER))
  PROBE_LOG="$CONTROL/readings"
  # Publish the span even if the initial process check or probe never returns.
  local quiet=0 label hash
  while IFS=$'\t' read -r label value hash; do
    [[ "$label" != 'probe quiet cpu' ]] || { quiet="$value"; break; }
  done < scripts/gate-costs.tsv
  printf '%s\0' 11 META "$2" "$T_START" "$CPU_START" "$CG_DIR" "$Q_NUM" "$Q_DEN" "$TIER_BUDGET_US" "$TIER_LIMIT_US" "$quiet" "$Q_SOURCES" >> "$CONTROL/records"
}
step_window_us() {
  if ((CPU_AVAILABLE)); then printf '%s\n' "$TIER_LIMIT_US"; else printf '%s\n' "$TIER_BUDGET_US"; fi
}
processes_check() {
  local pid stat parent until_us
  /usr/bin/env -i /usr/bin/bash --noprofile --norc -c \
    '/usr/bin/sleep 10 >/dev/null 2>&1 & printf "%s\n" "$!" > "$1"' gate "$CONTROL/orphan"
  read -r pid < "$CONTROL/orphan" || return 1
  until_us=$(( $(now_us) + 1000000 ))
  while (( $(now_us) < until_us )); do
    read -r stat < "/proc/$pid/stat" || break
    stat="${stat##*) }"; read -r _ parent _ <<< "$stat"
    if [[ "$parent" == "$SUPERVISOR_PID" ]]; then kill -TERM "$pid" 2>/dev/null; return 0; fi
    /usr/bin/env -i /usr/bin/sleep 0.01
  done
  kill -KILL "$pid" 2>/dev/null || :
  return 1
}
processes_end() {
  : > "$CONTROL/cleanup"
  kill -STOP "$BASHPID"
  [[ -f "$CONTROL/clean" ]]
}
probe_program() { /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /usr/bin/bash --noprofile --norc scripts/gate-probe.sh "$@"; }
probe_file_hash() { probe_program --hash; }
probe_quiet_line() {
  local label cpu hash
  while IFS=$'\t' read -r label cpu hash; do
    if [[ "$label" == 'probe quiet cpu' ]]; then printf '%s %s\n' "$cpu" "$hash"; return 0; fi
  done < "$GATE_COSTS_FILE"
  return 1
}
probe_quiet_ms() { local q h; read -r q h < <(probe_quiet_line) || return 1; printf '%s\n' "$q"; }
probe_check() {
  local q h; read -r q h < <(probe_quiet_line) || return 1
  [[ "$q" =~ ^[1-9][0-9]*$ && "$h" == "$(probe_file_hash)" ]]
}
probe_cpu_ms() {
  local f rc ms
  f="$(/usr/bin/env -i /usr/bin/mktemp /tmp/achates-probe.XXXXXXXX)"
  ( probe_program > "$f.log" 2>&1; rc=$?; cpu_record "$f"; exit "$rc" ); rc=$?
  [[ "$rc" == 0 ]] || /usr/bin/env -i /usr/bin/tail -n 5 "$f.log" >&2
  read -r ms < "$f"; printf '%s\n' "$ms"
  /usr/bin/env -i /usr/bin/rm -f "$f" "$f.log"
  return "$rc"
}
# Log: start_us end_us cpu_ms subtracted_us tier_factor_milli. Caps use raw cpu_ms;
# only the tier's boundary factor applies the rest-of-container check.
probe_reading() {
  local t0 t1 u0 u1 ms p=0 factor q rest
  t0="$(now_us)"; u0="$(usage_us)" || u0=""
  ms="$(probe_cpu_ms)" && [[ "$ms" =~ ^[0-9]+$ ]] || return 1
  u1="$(usage_us)" || u1=""; t1="$(now_us)"
  q="$(probe_quiet_ms)" || return 1
  factor=$(( ms * 1000 / q )); (( factor >= 1000 )) || factor=1000
  if [[ -n "$u0" && -n "$u1" ]] && ((u1 >= u0)); then
    p=$(( ms * 1000 )); (( p <= u1-u0 )) || p=$((u1-u0))
    rest=$((u1-u0-p))
    if [[ "${2:-}" == boundary ]] && (( rest * 1000 > (t1-t0) * REST_MAX_MILLI )); then factor=1000; fi
  elif [[ "${2:-}" == boundary ]]; then factor=1000; fi
  printf '%s %s %s %s %s\n' "$t0" "$t1" "$ms" "$p" "$factor" >> "$1"
  if [[ -n "$PROBE_LOG" && "$1" != "$PROBE_LOG" ]]; then
    printf '%s %s %s %s %s\n' "$t0" "$t1" "$ms" "$p" "$factor" >> "$PROBE_LOG"
  fi
}
probe_factor_milli() {
  local q a b ms rest f min=""
  q="$(probe_quiet_ms)" || return 0
  [[ -f "$1" && "$q" =~ ^[1-9][0-9]*$ ]] || return 0
  while read -r a b ms rest; do
    if (( a <= $3 && b >= $2 )); then
      f=$(( ms * 1000 / q )); (( f >= 1000 )) || f=1000
      [[ -n "$min" ]] && ((min <= f)) || min="$f"
    fi
  done < "$1"
  [[ -z "$min" ]] || printf '%s\n' "$min"
}
probe_sum() {
  PROBE_P=0; TIER_FACTOR=1000
  local a b ms p f first=1
  [[ -f "$PROBE_LOG" ]] || return 0
  while read -r a b ms p f; do
    [[ -n "$f" ]] || continue
    (( b > CPU_END_CLOCK )) || PROBE_P=$((PROBE_P+p))
    if ((first || f < TIER_FACTOR)); then TIER_FACTOR="$f"; first=0; fi
  done < "$PROBE_LOG"
}
probe_table() {
  local log="${1:-}" a b ms p f q
  log="${PROBE_LOG:-${BG_DIR:-}/probe.log}"
  [[ -f "$log" ]] || return 0
  q="$(probe_quiet_ms)" || return 0
  printf 'probe readings (quiet CPU %s): at s, took s, CPU s, factor\n' "$(secs $((q*1000)))"
  while read -r a b ms p f; do
    if [[ -z "$f" ]]; then f=$((ms*1000/q)); ((f >= 1000)) || f=1000; fi
    printf '  at %8s  took %5s  cpu %5s  factor %s\n' "$(secs $((a-T_START)))" "$(secs $((b-a)))" "$(secs $((ms*1000)))" "$(milli "$f")"
  done < "$log"
}
budget_verdict() {
  local wall="$1" cpu="$2" factor="$3" share="$4" available="$5" budget="$6" limit="$7" failed="$8" over_limit="$9"
  VERDICT=ok
  if ((failed)); then VERDICT=FAILED
  elif ((over_limit || (limit > 0 && wall > limit))); then VERDICT='FAILED, wall-clock limit'
  elif ((budget > 0)); then
    if { ((available)) && ((cpu * 1000 > share * factor)); } || { ((!available)) && ((wall > budget)); }; then VERDICT='FAILED, over budget'; fi
  fi
  [[ "$VERDICT" == ok ]]
}
