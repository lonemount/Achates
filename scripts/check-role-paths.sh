#!/usr/bin/env bash
# Role-path check (PLAN §11.2, agents/paths.toml).
#   scripts/check-role-paths.sh [<base>]         every non-merge commit in <base>..HEAD (default: main) carries a
#                                                 "Role:" trailer matching its author, and touches only that role's paths
#   scripts/check-role-paths.sh --staged <role>  the staged changes fit <role> (the pre-commit hook uses this)
# ROLE_PATHS_FILE overrides agents/paths.toml (ops/merge passes main's copy).
set -euo pipefail
toml="${ROLE_PATHS_FILE:-agents/paths.toml}"
[ -f "$toml" ] || { echo "check-role-paths: $toml not found" >&2; exit 2; }

globs() {  # $1 role, $2 allow|deny -> one glob per line (arrays may span lines)
  awk -v sec="[$1]" -v key="$2" '
    $0 == sec { insec = 1; next }
    /^\[/ { insec = 0 }
    insec && !inarr && $0 ~ ("^[[:space:]]*" key "[[:space:]]*=") { inarr = 1; sub(/^[^=]*=[[:space:]]*/, "") }
    insec && inarr { buf = buf " " $0; if ($0 ~ /\]/) inarr = 0 }
    END {
      sub(/^[[:space:]]*\[/, "", buf); sub(/\].*$/, "", buf)
      n = split(buf, parts, ",")
      for (i = 1; i <= n; i++) { s = parts[i]; gsub(/"/, "", s); gsub(/^[[:space:]]+|[[:space:]]+$/, "", s); if (s != "") print s }
    }' "$toml"
}
known() { [ "$1" = human ] || grep -qx "\[$1\]" "$toml"; }
# shellcheck disable=SC2053  # $g is matched as a glob on purpose
matches() {  # $1 path; stdin: globs
  local p="$1" g
  while IFS= read -r g; do
    [ -n "$g" ] || continue
    case "$g" in
      '**') return 0 ;;
      *'/**') [[ "$p" == "${g%/**}"/* ]] && return 0 ;;
      *) [[ "$p" == $g ]] && return 0 ;;
    esac
  done
  return 1
}
check_path() {  # $1 role, $2 path; prints the problem and fails if the path is not the role's
  [ "$1" = human ] && return 0
  if [ "$2" = docs/promise/APPROVED.lock ]; then echo "may not change $2 (a person approves the promise package)"; return 1; fi
  if globs "$1" deny | matches "$2"; then echo "denied path $2"; return 1; fi
  if ! globs "$1" allow | matches "$2"; then echo "path not allowed $2"; return 1; fi
}

fail=0
staged_paths() {  # the paths this commit changes; in a merge, only those whose staged content differs from git's
  # automatic merge (conflict resolutions and hand edits), so a file both sides changed and git merged cleanly is not counted
  if git rev-parse -q --verify MERGE_HEAD >/dev/null; then
    git diff --cached --name-only "$(git merge-tree --write-tree HEAD MERGE_HEAD | head -1)"
  else
    git diff --cached --name-only
  fi
}
# Only the architect (or a person) adds a line to "Waiting fixtures" in STATUS.md: a waiting fixture is not judged, so a
# line added by another role could hide a failing fixture. Removing a line only makes more fixtures active.
waiting_lines() { git show "$1" 2>/dev/null | awk '/^## Waiting fixtures/{f=1;next} /^## /{f=0} f && /^- /' | sort -u; }
waiting_added() {  # $1 the new STATUS.md (a git blob spec), $2... the old ones: prints the lines in the new and in none of the old
  local new="$1"; shift
  comm -23 <(waiting_lines "$new") <(for o in "$@"; do waiting_lines "$o"; done | sort -u)
}
may_add_waiting() { [ "$1" = architect ] || [ "$1" = human ]; }
if [ "${1:-}" = --staged ]; then
  role="${2:?--staged needs a role}"
  known "$role" || { echo "pre-commit: unknown role '$role'" >&2; exit 1; }
  while IFS= read -r p; do
    [ -n "$p" ] || continue
    msg="$(check_path "$role" "$p")" || { echo "pre-commit ($role): $msg" >&2; fail=1; }
  done < <(staged_paths)
  if ! may_add_waiting "$role"; then
    if git rev-parse -q --verify MERGE_HEAD >/dev/null; then added="$(waiting_added :STATUS.md HEAD:STATUS.md MERGE_HEAD:STATUS.md)"
    else added="$(waiting_added :STATUS.md HEAD:STATUS.md)"; fi
    if [ -n "$added" ]; then
      echo "pre-commit ($role): only the architect adds lines to 'Waiting fixtures' in STATUS.md:" >&2; printf '  %s\n' "$added" >&2; fail=1
    fi
  fi
  [ "$fail" = 0 ] || echo "Unstage those files (git restore --staged <file>); agents/paths.toml says which role owns them." >&2
  exit "$fail"
fi

base="${1:-main}"
for c in $(git rev-list --no-merges --reverse "$base..HEAD"); do
  short="$(git rev-parse --short "$c")"
  role="$(git log -1 --format=%B "$c" | sed -n 's/^Role:[[:space:]]*//p' | tail -1)"
  author="$(git log -1 --format=%an "$c")"
  if [ -z "$role" ]; then echo "$short: missing 'Role:' trailer"; fail=1; continue; fi
  case "$author" in
    agent-*) [ "$role" = "${author#agent-}" ] || { echo "$short: author $author but trailer 'Role: $role'"; fail=1; continue; } ;;
  esac
  known "$role" || { echo "$short: unknown role '$role'"; fail=1; continue; }
  while IFS= read -r p; do
    [ -n "$p" ] || continue
    msg="$(check_path "$role" "$p")" || { echo "$short ($role): $msg"; fail=1; }
  done < <(git diff-tree --no-commit-id --name-only -r "$c")
  if ! may_add_waiting "$role"; then
    added="$(waiting_added "$c:STATUS.md" "$c^:STATUS.md")"
    [ -z "$added" ] || { echo "$short ($role): adds lines to 'Waiting fixtures' in STATUS.md, which only the architect may: $added"; fail=1; }
  fi
done
exit "$fail"
