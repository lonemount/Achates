#!/usr/bin/bash
# A helper of run.sh (not a fixture). Check 4: memo_prepare (scripts/gate.sh) outside a tier (CONTROL empty, as `--prove-t0-key` calls it
# through gradle_scratch) writes no tier record and prints nothing; inside a span (CONTROL set, SPAN_ACTIVE=1) and under run_tier's own
# CONTROL (SPAN_ACTIVE=0) it writes the identity, START and ROW records it wrote before the change; all three hash the same checkout to
# the same MEMO_TREE, the one tree_files and tree_hash give. Usage:
#   tools/memo.sh <repo root> [<plant>]
# The checkout's scripts/gate.sh is sourced; memo_prepare runs on a planted repository (a tracked and an untracked file) in a scratch
# directory. tree_versions, which the change does not touch, is a fixed string (no JVM starts). Outside a tier, step_identity and record
# are replaced by loggers, so a write through an empty CONTROL is seen without one at the filesystem root. A plant (tools/plants.sh)
# rewrites memo_prepare's text after sourcing; it must change the text.
set -u
root="$1"; plant="${2:-}"
cd "$root" || exit 1
set --
. scripts/gate.sh
unset GIT_DIR GIT_INDEX_FILE GIT_WORK_TREE GIT_OBJECT_DIRECTORY
tree_versions() { printf 'planted versions\n'; }
if [ -n "$plant" ]; then
  src="$(declare -f memo_prepare)"
  case "$plant" in
    main-form) new="$(sed '/if \[\[ -n "\$CONTROL" \]\]; then/d; /^    fi;$/d' <<<"$src")" ;;   # the function as main has it (e63f2d49)
    inverted) new="$(sed 's/if \[\[ -n "\$CONTROL" \]\]; then/if [[ -z "$CONTROL" ]]; then/' <<<"$src")" ;;
    nostart) new="$(sed '/record START/d' <<<"$src")" ;;
    noidentity) new="$(sed '/step_identity/d' <<<"$src")" ;;
    wrong-tree) new="$(sed 's|tree_files "\$PWD"|tree_files "$PWD/lean"|' <<<"$src")" ;;
    *) echo "unknown plant $plant" >&2; exit 2 ;;
  esac
  [ "$new" != "$src" ] || { echo "plant $plant changed nothing in memo_prepare" >&2; exit 2; }
  eval "$new"
fi
fails=0
fail() { echo "   FAIL $1"; fails=$((fails + 1)); }
w="$(mktemp -d)"; trap 'rm -rf "$w"' EXIT
ck="$w/ck"; mkdir -p "$ck/lean"
( cd "$ck" && git init -q . && echo a > f.txt && printf 'b\n' > 'u n.txt' && git add f.txt ) || exit 1

# recs <file>: the length-counted NUL records, one per line, fields joined by |
recs() {
  local n tok i
  while IFS= read -r -d '' n; do
    local rec=()
    for ((i = 0; i < n; i++)); do IFS= read -r -d '' tok; rec+=("$tok"); done
    (IFS='|'; printf '%s\n' "${rec[*]}")
  done < "$1"
}
# run <mode>: memo_prepare in a subshell in the planted repository; writes <w>/<mode>.{rc,tree,files,rows,err}
run() {
  local mode="$1"
  (
    cd "$ck" || exit 1
    MEMO_TREE=""; MEMO_FILES=""; ROWS=()
    case "$mode" in
      standalone) CONTROL=""; SPAN_ACTIVE=0
        step_identity() { echo "step_identity $*" >> "$w/calls"; }
        record() { echo "record $*" >> "$w/calls"; } ;;
      span) mkdir "$w/span"; CONTROL="$w/span"; SPAN_ACTIVE=1 ;;
      own) mkdir "$w/own"; CONTROL="$w/own"; SPAN_ACTIVE=0 ;;
    esac
    echo "$BASHPID" > "$w/$mode.pid"
    memo_prepare; echo "$?" > "$w/$mode.rc"
    printf '%s\n' "$MEMO_TREE" > "$w/$mode.tree"; printf '%s\n' "$MEMO_FILES" > "$w/$mode.files"
    printf '%s\n' "${ROWS[@]}" > "$w/$mode.rows"
  ) 2> "$w/$mode.err"
}
want_files="$(cd "$ck" && tree_files "$PWD")"
want_tree="$(tree_hash "$want_files" "planted versions")"
for mode in standalone span own; do
  run "$mode"
  [ "$(cat "$w/$mode.rc")" = 0 ] || fail "$mode: memo_prepare returned $(cat "$w/$mode.rc")"
  [ -s "$w/$mode.err" ] && fail "$mode: printed on stderr: $(head -3 "$w/$mode.err")"
  [ "$(cat "$w/$mode.files")" = "$want_files" ] || fail "$mode: MEMO_FILES is not tree_files of the checkout"
  [ "$(cat "$w/$mode.tree")" = "$want_tree" ] || fail "$mode: MEMO_TREE is not tree_hash of the checkout's files and versions"
done
# outside a tier: nothing durable, one displayed row
[ -s "$w/calls" ] && fail "standalone: tier bookkeeping with an empty CONTROL: $(tr '\n' ';' < "$w/calls")"
[ "$(grep -c . "$w/standalone.rows")" = 1 ] && grep -qE '^content hash of the checkout +ok ' "$w/standalone.rows" \
  || fail "standalone: rows are not the one ok row: $(tr '\n' ';' < "$w/standalone.rows")"
# inside a span and under run_tier's own CONTROL: the identity of the hashing shell, START then ROW, as before the change
for mode in span own; do
  c="$w/$mode"
  p=""; st=""; cpu=""; rest=""; [ -f "$c/checkout-hash.identity" ] && read -r p st cpu rest < "$c/checkout-hash.identity"
  [[ "${p:-}" = "$(cat "$w/$mode.pid")" && "${st:-}" =~ ^[0-9]+$ && "${cpu:-}" =~ ^[0-9]+$ && -z "${rest:-}" ]] \
    || fail "$mode: checkout-hash.identity is not '<the hashing shell's pid> <start time> <cpu ticks>': $(cat "$c/checkout-hash.identity" 2>&1)"
  got="$( [ -f "$c/records" ] && recs "$c/records" | sed -E "s#^START\|(.*)\|[0-9]+\|$c/#START|\1|<t0>|<control>/#; s#^ROW\|(.*)\|ok\|[0-9]+\.[0-9]+\|#ROW|\1|ok|<secs>|#")"
  want="START|content hash of the checkout|<t0>|<control>/checkout-hash|-||0
ROW|content hash of the checkout|ok|<secs>|-"
  [ "$got" = "$want" ] || fail "$mode: records are not START then ROW: $(tr '\n' ';' <<<"$got")"
done
[ "$(grep -c . "$w/span.rows")" = 0 ] || fail "span: a displayed row inside a span (add_row keeps those for the supervisor)"
[ "$(grep -c . "$w/own.rows")" = 1 ] || fail "own: run_tier's own CONTROL shows no row"
[ "$fails" = 0 ] && echo "   ok: one MEMO_TREE in all three; standalone writes no record and prints nothing; span and own write identity, START, ROW"
[ "$fails" = 0 ]
