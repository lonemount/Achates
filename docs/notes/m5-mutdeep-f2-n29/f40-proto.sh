#!/usr/bin/env bash
# The twenty-ninth note's F40 prototype (architect, 2026-10-16; a measurement of the repair's form, not the repair). The rule's lines of
# mutation/gate-listing.sh (through the store-function check, as the reviewer's tools/race2.sh copies them, then `rule ok`) in two forms:
#   asis  the head's lines: each body piped into `grep -qE` under the sourced gate's pipefail
#   count the same patterns read to the input's end: `n=$(printf '%s\n' "$task_body" | grep -cE '<pattern>')`, the function taken when the
#         pipeline's status is 0, left when it is 1, any other status a STOP naming the function (only :17's and :20's tests change)
# on two gates:
#   head  a git archive of HEAD's scripts/ (self_test's body 74,481 bytes, its first store-rule match at byte 45,225): RUNS runs each
#   plant a stand-in scripts/gate.sh holding the two runners and the ten store functions, self_test's body 1 MiB with its first match in its
#         first line: more than the pipe holds after the reader's exit, so an early reader always kills the writer (no race): 3 runs each
#   bash docs/notes/m5-mutdeep-f2-n29/f40-proto.sh [RUNS] > docs/notes/m5-mutdeep-f2-n29/f40-proto.out     (from the checkout; about a minute)
set -u
co=$PWD; RUNS=${1:-40}
S=$(mktemp -d /var/tmp/n29-f40p.XXXXXXXX); mkdir -p "$S/head" "$S/plant/scripts"
git -C "$co" -c gc.auto=0 archive HEAD scripts | tar -xf - -C "$S/head"
n=$(grep -n "^printf 'runners" "$co/mutation/gate-listing.sh" | cut -d: -f1)
{ head -n $((n - 1)) "$co/mutation/gate-listing.sh"; printf "printf 'rule ok\\\\n'\nexit 0\n"; } > "$S/asis.sh"
python3 - "$S/asis.sh" "$S/count.sh" <<'PY'
import sys
t = open(sys.argv[1]).read()
old17 = """    if [[ "$task_body" == *'/usr/bin/timeout '* ]] || printf '%s\\n' "$task_body" | /usr/bin/grep -qE '(^|[;(])[[:space:]]*"\\$@"([;[:space:]]|$)'; then
        task_runners+=("$task_function")
    fi
"""
new17 = """    if [[ "$task_body" == *'/usr/bin/timeout '* ]]; then task_runners+=("$task_function")
    else
        task_count=$(printf '%s\\n' "$task_body" | /usr/bin/grep -cE '(^|[;(])[[:space:]]*"\\$@"([;[:space:]]|$)'); task_status=$?
        case $task_status in 0) task_runners+=("$task_function");; 1) ;; *) printf 'STOP: runner rule on %s: status %s\\n' "$task_function" "$task_status" >&2; exit 2;; esac
    fi
"""
old20 = """    if printf '%s\\n' "$task_body" | /usr/bin/grep -qE '\\b(memo_dir|memo_path|memo_entry|cost_file)\\b'; then
        task_store_functions+=("$task_function")
    fi
"""
new20 = """    task_count=$(printf '%s\\n' "$task_body" | /usr/bin/grep -cE '\\b(memo_dir|memo_path|memo_entry|cost_file)\\b'); task_status=$?
    case $task_status in 0) task_store_functions+=("$task_function");; 1) ;; *) printf 'STOP: store rule on %s: status %s\\n' "$task_function" "$task_status" >&2; exit 2;; esac
"""
assert t.count(old17) == 1 and t.count(old20) == 1
open(sys.argv[2], "w").write(t.replace(old17, new17).replace(old20, new20))
PY
{
  printf 'set -uo pipefail\n'
  printf 'bg_begin() { /usr/bin/timeout 1 true; memo_path x; }\nstep() { /usr/bin/timeout 1 true; }\n'
  for f in cost_file cost_record install_cli memo_entry memo_path memo_step reads_loaded_state step_cost; do printf '%s() { : memo_dir; }\n' "$f"; done
  printf 'self_test() {\n  : memo_dir\n'
  python3 -c 'import sys; [sys.stdout.write("  : filler line %06d of a body larger than any pipe holds after its reader is gone\n" % i) for i in range(13000)]'
  printf '}\n'
} > "$S/plant/scripts/gate.sh"
echo "head $(git rev-parse --short HEAD); plant gate.sh $(wc -c < "$S/plant/scripts/gate.sh") bytes; diff asis/count: $(diff "$S/asis.sh" "$S/count.sh" | grep -c '^>') lines"
for gate in head plant; do
  runs=$RUNS; [ "$gate" = plant ] && runs=3
  for form in asis count; do
    stops=0; first=""
    for ((i = 0; i < runs; i++)); do
      o=$S/run-$gate-$form-$i; mkdir -p "$o/home" "$o/tmp" "$o/store"
      ( cd "$S/$gate" && env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$o/home" TMPDIR="$o/tmp" ACHATES_CACHE="$o/store" ACHATES_NO_REBUILD=1 \
          K0LOG="$o/log" K0REFUSED="$o/refused" K0CONTROL="$o/control" K0_AFFECTED=none /usr/bin/bash "$S/$form.sh" gate 1700000000 ) > "$o/out" 2> "$o/err"
      if [ "$?" != 0 ]; then stops=$((stops + 1)); [ -n "$first" ] || first=$(grep -m1 STOP "$o/err" | cut -c1-90); fi
    done
    echo "$gate $form: stops $stops of $runs${first:+ (first: $first)}"
  done
done
python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)' "$S"
