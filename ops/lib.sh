# shellcheck shell=bash
# Shared helpers for the ops/* scripts. Sourced, not run.
# shellcheck disable=SC2034  # the variables below are used by the scripts that source this file
set -euo pipefail

OPS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# The repository root is the parent of the common .git directory, so ops/* work from the main checkout and from worktrees.
REPO="$(cd "$(dirname "$(git -C "$OPS_DIR" rev-parse --path-format=absolute --git-common-dir)")" && pwd)"
IMAGE="${ACHATES_IMAGE:-achates-agent}"
ENV_FILE="${ACHATES_ENV_FILE:-$HOME/.achates-agent.env}"
LOG_ROOT="${ACHATES_LOG_DIR:-$HOME/.achates-logs}"
CACHE_VOLUME="${ACHATES_CACHE_VOLUME:-achates-cache}"
LOCK_FILE="$REPO/.git/achates-ops.lock"

# Changes to these paths need an approved review before they merge (PLAN §11.2, §11.6).
REVIEW_RE='^(frontend/(ir|lift|structure|own|emit|kotlin)/|lean/AchatesExec/|lean/AchatesExec\.lean$|lean/AchatesProof/|lean/AchatesProof\.lean$|lean/lakefile\.toml$|lean/lakefile\.lean$|lean/lake-manifest\.json$|lean/lean-toolchain$|tests/fixtures/expected/|lean/ProofRegression/|bridges/aeneas/)'

die()  { printf 'error: %s\n' "$*" >&2; exit 1; }
note() { printf '%s\n' "$*" >&2; }

valid_task()   { [[ "$1" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]] || die "bad task id '$1' (letters, digits, '.', '_', '-')"; }
milestone_of() { printf '%s' "${1%%-*}"; }          # M3-T4 -> M3, C1-S2 -> C1
wt_path()      { printf '%s/wt/%s' "$REPO" "$1"; }
home_volume()  { printf 'achates-home-%s' "$1"; }    # a Claude role, codex, ops or claude: separate homes keep sessions apart
stamp()        { date +%Y%m%d-%H%M%S; }

# One field of a role's line in agents/models.toml, read from main.
role_field() {
  local line
  line="$(git -C "$REPO" show main:agents/models.toml 2>/dev/null | grep -E "^$1[[:space:]]*=" | head -1 || true)"
  [ -n "$line" ] || return 0
  printf '%s\n' "$line" | sed -n "s/.*[{,][[:space:]]*$2[[:space:]]*=[[:space:]]*\"\([^\"]*\)\".*/\1/p"
}

# Create wt/<task> on branch <task>, from <base> (default main), unless it exists.
ensure_worktree() {
  local task="$1" base="${2:-main}" wt
  wt="$(wt_path "$task")"
  [ -d "$wt" ] && return 0
  (
    flock 9
    [ -d "$wt" ] && exit 0
    if git -C "$REPO" show-ref --verify --quiet "refs/heads/$task"; then
      git -C "$REPO" worktree add --quiet "$wt" "$task"
    else
      git -C "$REPO" rev-parse --verify --quiet "$base^{commit}" >/dev/null || die "base branch '$base' does not exist"
      git -C "$REPO" worktree add --quiet -b "$task" "$wt" "$base"
    fi
  ) 9>"$LOCK_FILE"
  note "worktree wt/$task on branch $task"
}

# A task's containers are named achates-<task>-<role>-<HHMMSS> (ops/agent) or achates-<task>-sh-<HHMMSS>-<n> (ops/sh -t).
# The pattern matches <task> exactly: what follows it must be a role of agents/models.toml (on main) or "sh", then the
# time, so a task whose id begins with another's (M6-P1-f1, M6-P1) is never counted as the other's.
task_roles() {
  git -C "$REPO" show main:agents/models.toml 2>/dev/null \
    | sed -n '/^\[roles\]/,/^\[/s/^\([a-z][a-z-]*\)[[:space:]]*=.*/\1/p' | paste -sd'|' -
}
task_names() { printf 'achates-%s-(%s|sh)-[0-9]{6}(-[0-9]+)?' "$1" "$(task_roles)"; }

# Containers running for a task (agents and ops/sh -t).
running_on() { docker ps --filter "name=^$(task_names "$1")\$" --format '{{.Names}}'; }

# Agent sessions on a task: its containers, and a background ops/agent session whose container is still starting.
session_on() {
  running_on "$1"
  # [t]: the pattern must not match another pgrep's own command line (ops/wait and ops/finish run this concurrently)
  if pgrep -f "ops-agen[t] docker run .*--name $(task_names "$1")( |\$)" >/dev/null; then echo "a session starting"; fi
}

# Anything working on a task: its sessions, or an ops/finish or ops/merge on it.
busy_on() {
  session_on "$1"
  if pgrep -f "^bash .*ops/(finish|merge) (.* )?$1\$" >/dev/null; then echo "ops/finish"; fi
}

# The first "status:" line of a task's review file in its worktree, without the prefix.
review_status() {
  local f
  f="$(wt_path "$1")/docs/reviews/$1.md"
  [ -f "$f" ] || return 0
  grep -m1 -E '^status:' "$f" | sed 's/^status:[[:space:]]*//' || true
}

# Latest log file for a task, if any.
latest_log() {
  find "$LOG_ROOT/$1" -maxdepth 1 -name '*.log' -printf '%T@ %p\n' 2>/dev/null | sort -rn | head -1 | cut -d' ' -f2-
}

# --- Is a task done? -----------------------------------------------------------------------------------------------
# "Idle" only means nothing runs on the task. Whether it is done comes from two records:
#   - the task's own STATUS.md (in its worktree): agents started with `start` claim the task under "Tasks in progress",
#     and move it to "Done this milestone" once its acceptance command and `make gate` pass;
#   - the "== exit N" line ops/agent appends to a session's log when the session ends.

# The logs of a task's own agent sessions, oldest first. Only ops/agent logs count (they carry an "== instruction:"
# header), and not the review and fix rounds ops/finish runs; ops/finish, ops/gate and ops/sh logs are skipped.
own_logs() {
  local f
  [ -d "$LOG_ROOT/$1" ] || return 0
  find "$LOG_ROOT/$1" -maxdepth 1 -name '*.log' | sort | while IFS= read -r f; do
    grep -q '^== instruction:$' "$f" || continue
    case "$(sed -n '/^== instruction:$/{n;p;q;}' "$f")" in
      "Review task "*|"The reviewer rejected task "*) ;;
      *) printf '%s\n' "$f" ;;
    esac
  done
}

# How a logged session ended: 0, another exit status, "error" (Claude reported an error result), or empty (unknown:
# still running, started before ops/agent recorded exits, or the machine restarted).
log_outcome() {
  local rc
  rc="$(sed -n 's/^== exit \([0-9][0-9]*\) .*/\1/p' "$1" | tail -1)"
  if [ -n "$rc" ] && [ "$rc" != 0 ]; then printf '%s' "$rc"; return 0; fi
  if grep -q '^== result: error' "$1"; then printf 'error'; return 0; fi
  printf '%s' "$rc"
}

# Whether the task was started with the `start` or `continue` keyword. Such a task is done only when its STATUS.md says so.
is_plan_task() {
  local t="${1//./\\.}" f
  while IFS= read -r f; do
    grep -Eq "^(Do task $t from plan/|Continue task $t\.)" "$f" && return 0
  done < <(own_logs "$1")
  return 1
}

# The role of the task's first session (log names are <stamp>-<role>.log), or empty.
task_role() {
  local logs
  mapfile -t logs < <(own_logs "$1")
  [ "${#logs[@]}" = 0 ] || basename "${logs[0]}" .log | cut -d- -f3-
}

# Where the task's own STATUS.md lists it: "done", "in progress", or empty (not listed).
status_claim() {
  local f
  f="$(wt_path "$1")/STATUS.md"
  [ -f "$f" ] || return 0
  # A line counts for the task only if the task's id is what the line (or its list item) begins with, after any list
  # marker and emphasis: a line of another task that merely names this one ("... C1-host-probe follows") does not.
  awk -v t="$1" '
    function starts_id(s,   b) {
      sub(/^[ \t]*([-*+][ \t]+)?/, "", s)
      sub(/^(\*\*|__|`|\*|_)+/, "", s)
      if (index(s, t) != 1) return 0
      b = substr(s, length(t) + 1, 1)
      return b !~ /[A-Za-z0-9_-]/
    }
    /^## / { sec = $0; next }
    /^[ \t]*<!--/ { next }
    starts_id($0) { if (sec ~ /^## Done this milestone/) d = 1; else if (sec ~ /^## Tasks in progress/) p = 1 }
    END { if (d) print "done"; else if (p) print "in progress" }' "$f"
}

# A task's state when nothing runs on it (RUNBOOK §2):
#   done        its STATUS.md lists it under "Done this milestone"
#   failed …    its last session exited with an error (stopped = ops/stop; timed out = ACHATES_TIMEOUT)
#   part way    its STATUS.md lists it under "Tasks in progress"
#   not done    started with `start`, but its STATUS.md does not list it as done
#   ended       a one-off session (an instruction, triage, runs) that exited normally: read the end of its log
#   idle        no record of how its last session ended
task_state() {
  local t="$1" claim last out=""
  claim="$(status_claim "$t")"
  if [ "$claim" = "done" ]; then printf "done"; return 0; fi
  last="$(own_logs "$t" | tail -1)"
  [ -z "$last" ] || out="$(log_outcome "$last")"
  case "$out" in
    ""|0) ;;
    124)     printf 'timed out'; return 0 ;;
    137|143) printf 'stopped'; return 0 ;;
    error)   printf 'failed (error)'; return 0 ;;
    *)       printf 'failed (exit %s)' "$out"; return 0 ;;
  esac
  if [ "$claim" = "in progress" ]; then printf 'part way'
  elif is_plan_task "$t"; then printf 'not done'
  elif [ "$out" = 0 ]; then printf 'ended'
  else printf 'idle'; fi
}

# Standard `docker run` arguments into RUN_ARGS. Args: home (see home_volume), workdir, container name.
# The repository is mounted at the same path, so worktree links stay valid inside the container.
set_run_args() {
  local home="$1" workdir="$2" name="$3" extra=()
  RUN_ARGS=(run --rm --name "$name" --hostname achates
    -v "$REPO:$REPO" -v "$(home_volume "$home"):/home/agent" -v "$CACHE_VOLUME:/cache"
    -w "$workdir")
  # The Claude credential stays out of Codex containers: a Codex session that prints its environment sends it to OpenAI (2026-11-14).
  if [ -f "$ENV_FILE" ] && [ "$home" != codex ]; then RUN_ARGS+=(--env-file "$ENV_FILE"); fi
  if [ -n "${ACHATES_DOCKER_ARGS:-}" ]; then read -r -a extra <<<"$ACHATES_DOCKER_ARGS"; RUN_ARGS+=("${extra[@]}"); fi
}
