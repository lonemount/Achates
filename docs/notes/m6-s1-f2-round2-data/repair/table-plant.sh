#!/usr/bin/env bash
# Remove only the supervisor's test limit in a private compilation, and select
# one unchanged interruption mode. Its own checks must still run and turn red.
set -uo pipefail
set -- --library
. scripts/gate.sh
. scripts/gate-table-test.sh
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
sed 's/case "--supervisor-test" -> 2;/case "--supervisor-test" -> 0;/' scripts/GateSupervisor.java > "$scratch/GateSupervisor.java"
grep -q 'case "--supervisor-test" -> 0;' "$scratch/GateSupervisor.java" || exit 2
TABLE_CLASSES="$scratch/classes"; mkdir "$TABLE_CLASSES"
/usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" "$scratch/GateSupervisor.java" || exit 2
check() { if [[ "$2" == 0 ]]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi; }
eval "$(declare -f table_self_test | sed 's/for mode in legacy substitution pipeline wait return unbound subshell completed;/for mode in substitution;/')"
loaded_table_self_test() { :; }
bad=0
TIMEFORMAT='wall=%R user=%U sys=%S'
out="$( { time table_self_test; } 2>&1)"
printf '%s\n' "$out"
grep -q '^self-test FAIL: table and total arrive by L + G (substitution)$' <<< "$out" || exit 1
[[ "$out" == *'wall='* ]] || exit 1
echo 'ok: missing supervisor timer turns the table substitution check red at its independent case limit'
