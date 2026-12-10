# R1-R6 of M5-T10b. Sourced by review-reads.sh after the declaration functions.
READS_INSTALL_INDEX=""
READS_REDUCER_KEY=""
READS_RUN_CAP_FAILURE=0
reads_reducer_key() {
  if [[ -n "$READS_REDUCER_KEY" ]]; then printf '%s\n' "$READS_REDUCER_KEY"; return; fi
  ( cd "$REVIEW_READS_DIR" && sha256sum ReviewInstall.java review-loaded.sh review-loaded-run.sh review-reads.sh gate.sh gate-budget.sh gradle-env.sh memo.sh declared-cli.sh ) | sha256sum | cut -c1-64
}
reads_install() { env -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$READS_INSTALL_INDEX/classes" ReviewInstall "$@"; }
# Prepared once in the tier's calling shell, before queueing any loaded set.
reads_install_prepare() {
  [[ -n "$MEMO_VERSIONS" ]] || MEMO_VERSIONS="$(tree_versions "$PWD")"
  [[ -z "$READS_INSTALL_INDEX" ]] || return 0
  [[ -n "$READS_TMP" ]] || READS_TMP="$(mktemp -d)"
  READS_INSTALL_INDEX="$READS_TMP/install"
  mkdir -p "$READS_INSTALL_INDEX/classes"
  env -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS javac --release 21 -Xlint:all -Werror -d "$READS_INSTALL_INDEX/classes" "$REVIEW_READS_DIR/ReviewInstall.java" || { READS_INSTALL_INDEX=""; return 1; }
  local jar module
  : > "$READS_INSTALL_INDEX/projects"
  for jar in frontend/cli/build/install/achates/lib/*.jar; do
    for module in frontend/* generator mutation; do
      [[ -f "$module/build.gradle.kts" ]] || continue
      [[ "${jar##*/}" == "${module##*/}"-* ]] && printf '%s\n' "${jar##*/}" >> "$READS_INSTALL_INDEX/projects"
    done
  done
  reads_install index "$PWD/frontend/cli/build/install/achates" "$READS_INSTALL_INDEX/projects" "$READS_INSTALL_INDEX" || { READS_INSTALL_INDEX=""; return 1; }
  READS_REDUCER_KEY="$(reads_reducer_key)"
}
reads_loaded_state() {
  # A mark is scoped only to the set's directory (including reads), not the install.
  local files
  files="$(printf '%s\n' "$MEMO_FILES" | tree_pick "$(dirname "$1")")"
  printf '%s/loaded/%s\n' "$(memo_dir)" "$(tree_hash "$files" 'loaded-state/1')"
}
reads_loaded_key() (
  # Loaded worlds use the gate's JVM context in every caller, including deep
  # and the standalone proof. Keep caller options after the shared prefix.
  short_jvm
  [[ -n "$MEMO_VERSIONS" ]] || MEMO_VERSIONS="$(tree_versions "$PWD")"
  local fingerprint
  fingerprint="$(reads_install key "$READS_INSTALL_INDEX" "$2")" || return 1
  # Whole fallback retains the current CLI build identity as well as its actual
  # world bytes. Cut keys depend only on their selected install entries.
  [[ "$2" != whole ]] || fingerprint="whole:${INSTALL_KEY:-}:$fingerprint"
  reads_key "$1" "$fingerprint"
)
# A key's trace is stored atomically with its pass. Keep at most three recent
# distinct hints; old passes remain reusable whenever their cut world matches.
reads_loaded_record() {
  local state="$1" key="$2" trace="$3" cut="${4:-whole}" tmp
  mkdir -p "$state/passes" "$state/hints"
  tmp="$(mktemp -d "$state/pass.XXXXXX")" || return 1
  cp "$trace" "$tmp/trace" && printf 'ok\n' > "$tmp/pass" || return 1
  # The run's own trace may be smaller than the hint that built its world.
  # Preserve that world selector under the very same key as its pass.
  [[ "$cut" == whole ]] || cp "$cut" "$tmp/cut" || return 1
  if [[ ! -d "$state/passes/$key" ]]; then
    if ! mv -nT "$tmp" "$state/passes/$key"; then
      [[ -f "$state/passes/$key/pass" ]] || { rm -rf "$tmp"; return 1; }
    fi
  fi
  rm -rf "$tmp"
  local id; id="$(sha256sum "$trace" | cut -c1-64)"
  tmp="$(mktemp "$state/hints/tmp.XXXXXX")" || return 1
  cp "$trace" "$tmp" && mv -f "$tmp" "$state/hints/$id"
  # Only hints (never a pass) are discarded. The directory is private to this set.
  local -a hints; mapfile -t hints < <(find "$state/hints" -type f -printf '%T@ %p\n' | sort -rn | cut -d' ' -f2-)
  local i; for ((i=3; i<${#hints[@]}; i++)); do rm -f "${hints[i]}"; done
}
reads_loaded_match_hint() {
  local run="$1" state="$2" trace key
  [[ ! -f "$state/mark" ]] || return 1
  for trace in "$state"/hints/*; do
    [[ -f "$trace" && "${trace##*/}" != tmp.* ]] || continue
    key="$(reads_loaded_key "$run" "$trace")" || continue
    if [[ -f "$state/passes/$key/pass" && -f "$state/passes/$key/cut" ]]; then
      printf '%s\t%s\n' "$key" "$state/passes/$key/cut"; return 0
    fi
  done
  return 1
}
# Gate pass selection first; an unproven newest hint only on a miss. Shared
# by the declaration proof and R6 so both inspect the world the gate keeps.
reads_loaded_hint() {
  local match
  if match="$(reads_loaded_match_hint "$1" "$2")"; then printf '%s\n' "${match#*$'\t'}"
  # Drain the listing: an early reader can SIGPIPE sort under pipefail and
  # make callers discard a valid hint when the listing spans several writes.
  else find "$2/hints" -type f ! -name 'tmp.*' -printf '%T@ %p\n' 2>/dev/null | sort -rn | sed -n '1p' | cut -d' ' -f2-; fi
}
reads_loaded_hit() {
  local run="$1" state="$2" key match
  if [[ -f "$state/mark" ]]; then
    key="$(reads_loaded_key "$run" whole)" || return 1
    [[ -f "$state/passes/$key/pass" ]] || return 1
    echo "reads: $(review_set "$run"): whole memoized (marked: $(cat "$state/mark"))"; return 0
  fi
  match="$(reads_loaded_match_hint "$run" "$state")" || return 1
  echo "reads: $(review_set "$run"): cut memoized ${match%%$'\t'*}"
}
# Run one world. Timing and both output streams are retained outside the world.
# The parent's normal table accounts for all wrapper CPU; these run rows judge
# each run.sh separately, never their sum. An over-cap run records no pass.
reads_loaded_once() {
  local run="$1" hint="$2" out="$3" probe_log="${4:-}" timed="${5:-0}" scratch rc start end ms fm=1000 judged cpu
  READS_RUN_CAP_FAILURE=0
  mkdir -p "$out/logs"
  scratch="$(reads_scratch_make "$run" "$hint")" || return 1
  start="$(now_us)"
  (
    cd "$scratch" || exit 1
    unset JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
    export ACHATES_NO_REBUILD=1
    short_jvm
    JAVA_OPTS="${JAVA_OPTS:-} -Xlog:class+load=info:file=$out/logs/classes-%p.log:uptime,level,tags:filecount=0"
    export JAVA_OPTS
    TIMEFORMAT='%U %S'
    time bash "$run" . > "$out/stdout" 2> "$out/stderr"
  ) 2> "$out/time"; rc=$?
  end="$(now_us)"
  ms="$(awk '{printf "%.0f", ($1+$2)*1000}' "$out/time")"
  [[ "$ms" =~ ^[0-9]+$ ]] || { scratch_drop "$scratch"; echo 'reads: missing run CPU measurement' >&2; return 1; }
  if [[ -n "$probe_log" ]]; then
    if [[ "$timed" == 1 && "$ms" -gt "$REVIEW_CPU_CAP_MS" ]]; then
      probe_reading "$out/probe" || { scratch_drop "$scratch"; return 1; }
      fm="$(probe_factor_milli "$out/probe" 0 99999999999999999)"
      cat "$out/probe" >> "$probe_log"
    elif [[ "$timed" != 1 ]]; then fm="$(probe_factor_milli "$probe_log" "$start" "$end")"; fi
  fi
  fm="${fm:-1000}"; judged="$(cap_judged_ms "$ms" "$fm")"
  cat "$out/stdout"; cat "$out/stderr" >&2
  cpu="$(secs $((ms*1000)))"
  if [[ "$rc" == 0 && -n "$probe_log" && "$judged" -gt "$REVIEW_CPU_CAP_MS" ]]; then
    echo "reads run: $(review_set "$run") ${hint##*/}: OVER CAP W=$(secs $((end-start))) C=$cpu f=$(milli "$fm") judged=$(secs $((judged*1000)))/$(secs $((REVIEW_CPU_CAP_MS*1000)))"
    READS_RUN_CAP_FAILURE=1
    scratch_drop "$scratch"; return 99
  fi
  echo "reads run: $(review_set "$run") ${hint##*/}: exit=$rc W=$(secs $((end-start))) C=$cpu f=$(milli "$fm") judged=$(secs $((judged*1000)))"
  reads_install trace "$READS_INSTALL_INDEX" "$out/logs" "$out/trace" || { scratch_drop "$scratch"; return 1; }
  scratch_drop "$scratch"
  return "$rc"
}
reads_loaded_gate() {
  local run="$1" probe_log="$2" timed="$3" state trace="" key rc first=0 work adds=true
  state="$(reads_loaded_state "$run")" || return 1
  if [[ "${GATE_FRESH:-0}" != 1 ]]; then reads_loaded_hit "$run" "$state" && return 0; fi
  mkdir -p "$state/hints"
  work="$(mktemp -d "$READS_TMP/run.XXXXXX")" || return 1
  if [[ ! -f "$state/mark" ]]; then
    # Fresh deep runs must rerun the world a normal gate would keep. Running
    # a different newest hint could create a second pass that masks R6.
    trace="$(reads_loaded_hint "$run" "$state")" || trace=""
    if [[ -n "$trace" ]]; then
      key="$(reads_loaded_key "$run" "$trace")" || return 1
      rc=0; reads_loaded_once "$run" "$trace" "$work/cut" "$probe_log" "$timed" || rc=$?
      [[ "$READS_RUN_CAP_FAILURE" == 0 ]] || return 99
      if [[ "$rc" == 0 ]]; then reads_loaded_record "$state" "$key" "$work/cut/trace" "$trace"; return $?; fi
    else first=1; fi
  fi
  key="$(reads_loaded_key "$run" whole)" || return 1
  rc=0; reads_loaded_once "$run" whole "$work/whole" "$probe_log" "$timed" || rc=$?
  [[ "$rc" == 0 ]] || return "$rc"
  reads_loaded_record "$state" "$key" "$work/whole/trace" || return 1
  [[ -z "$trace" ]] || adds="$(reads_install adds "$READS_INSTALL_INDEX" "$trace" "$work/whole/trace")" || return 1
  if [[ -n "$trace" && "$adds" == false ]]; then
    printf 'cut failed and the whole trace adds no class; use whole until the set or reads changes\n' > "$state/mark.tmp.$$"
    mv "$state/mark.tmp.$$" "$state/mark"
    echo "reads: $(review_set "$run"): marked: $(cat "$state/mark")"
  elif [[ "$first" == 1 ]]; then
    key="$(reads_loaded_key "$run" "$work/whole/trace")" || return 1
    rc=0; reads_loaded_once "$run" "$work/whole/trace" "$work/cut" "$probe_log" "$timed" || rc=$?
    [[ "$READS_RUN_CAP_FAILURE" == 0 ]] || return 99
    if [[ "$rc" == 0 ]]; then reads_loaded_record "$state" "$key" "$work/cut/trace" "$work/whole/trace" || return 1
    else
      # The trace of the whole run is exactly the hint used for this cut:
      # another whole run cannot add to it within this gate's two-run limit.
      printf 'first cut failed with the whole trace; use whole until the set or reads changes\n' > "$state/mark.tmp.$$"
      mv "$state/mark.tmp.$$" "$state/mark"
      echo "reads: $(review_set "$run"): marked: $(cat "$state/mark")"
    fi
  fi
  return 0
}
# R6 uses two fresh worlds even for marked sets. Never records a gate pass.
reads_loaded_compare() {
  local run="$1" state trace work rc=0
  state="$(reads_loaded_state "$run")"
  # Compare the exact cut a normal gate would keep, even when an older
  # branch's hint matches and the newest hint describes a different world.
  trace="$(reads_loaded_hint "$run" "$state")" || trace=""
  [[ -n "$trace" ]] || { echo "reads: $(review_set "$run"): no stored trace for cut/whole comparison"; return 0; }
  work="$(mktemp -d "$READS_TMP/compare.XXXXXX")" || return 1
  reads_loaded_once "$run" "$trace" "$work/cut" || rc=1
  reads_loaded_once "$run" whole "$work/whole" || rc=1
  cmp "$work/cut/stdout" "$work/whole/stdout" && cmp "$work/cut/stderr" "$work/whole/stderr" || {
    echo "reads: $(review_set "$run"): FINDING: cut and whole output differ"; rc=1;
  }
  return "$rc"
}
