#!/usr/bin/env bash
# Scoped part of gate.sh --self-test; an optional source lets a private copy
# exercise main's reader against the very same cases.
set -euo pipefail
test_dir="$(cd "${BASH_SOURCE[0]%/*}" && pwd)"
. "${1:-$test_dir/review-loaded.sh}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
state="$work/state with spaces"
mkdir -p "$state/hints"
# No install or JVM is needed for the fallback path.
: > "$state/mark"
[[ -z "$(reads_loaded_hint unused "$state")" ]]
echo 'hint self-test: empty listing passes with no hint'
if reads_loaded_hint unused "$work/missing" > "$work/missing.out"; then
  echo 'hint self-test FAIL: missing listing lost its failure' >&2; exit 1
fi
echo 'hint self-test: missing listing remains a failure'

# Fixed size, chosen to exceed even the kernel's maximum pipe capacity plus
# 128 KiB for head's input buffer. Long legal paths keep the file count small.
# Thus head cannot consume the entire listing, whatever the scheduling order.
printf -v padding '%0240d' 0
hints="$state/hints"
for _ in {1..10}; do hints="$hints/$padding"; done
mkdir -p "$hints"
for i in {000..511}; do : > "$hints/hint-$i-$padding"; done
touch -d @100 "$hints"/hint-*
newest="$hints/hint-007-$padding"
touch -d @200 "$newest"
: > "$hints/tmp.uncommitted"
touch -d @300 "$hints/tmp.uncommitted"
find "$state/hints" -type f ! -name 'tmp.*' -printf '%T@ %p\n' > "$work/listing"
bytes="$(wc -c < "$work/listing")"
pipe_max="$(< /proc/sys/fs/pipe-max-size)"
[[ "$(wc -l < "$work/listing")" == 512 && "$bytes" -gt $((pipe_max + 131072)) ]]
echo "hint self-test: 512 hints, $bytes listing bytes > $pipe_max pipe maximum + 131072 buffer bytes"

# Keep the real sort and its status. Merely hiding SIGPIPE must not pass.
sort() {
  local rc=0
  command sort "$@" || rc=$?
  printf '%s\n' "$rc" > "$work/sort-status"
  return "$rc"
}
rc=0
hint="$(reads_loaded_hint unused "$state")" || rc=$?
writer_rc="$(< "$work/sort-status")"
if [[ "$rc" != 0 || "$writer_rc" != 0 || "$hint" != "$newest" ]]; then
  echo "hint self-test FAIL: multi-write listing: reader=$rc sort=$writer_rc newest=$([[ "$hint" == "$newest" ]] && echo yes || echo no)" >&2
  exit 1
fi
echo 'hint self-test: multi-write listing drains sort and selects newest non-temporary hint with spaces'

# A matching pass still wins over the unproven newest hint.
rm "$state/mark" "$work/sort-status"
: > "$state/hints/proven"
mkdir -p "$state/passes/matched"
: > "$state/passes/matched/pass"
printf 'proven selector\n' > "$state/passes/matched/cut"
reads_loaded_key() { printf 'matched\n'; }
[[ "$(reads_loaded_hint unused "$state")" == "$state/passes/matched/cut" ]]
[[ ! -e "$work/sort-status" ]]
echo 'hint self-test: matching pass takes priority without sorting'
echo 'hint self-test: all ok'
