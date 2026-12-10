#!/usr/bin/env bash
# F2: a run that passes must not fail in the reducer's own bookkeeping (R3: "Each passing run stores its trace with its pass"; R5: "A
# failure is the set's failure"). ReviewInstall.collect reads each JVM's class-loading log with Files.readAllLines, strict UTF-8. The JVM
# writes a class's name there in the class file's own encoding, modified UTF-8, in which a lone surrogate (U+D800) is the bytes ED A0 80
# and NUL is C0 80: not UTF-8. So a set whose JVM loads such a class (review/M4-T1c does: "a lone surrogate and a control character in the
# names that a detail copies") passes, then its run is reported failed and the gate fails the set.
#   tools/utf8.sh <repo root>     prints one line per check; exit 1 when a check fails
# The planted set declares `cli loaded` and runs `bin/achates surrogate`, which defines achates.cli.S<U+D800> (a class file the JVM
# accepts) and prints "defined 14". As the gate runs a set's first time as `cli loaded`: whole, then the cut of its trace.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
fails=0
ok() { echo "   ok: $*"; }
bad() { echo "   FAIL $*"; fails=$((fails + 1)); }
. "$here/plant.sh"
plant_repo "$root" "$work" > "$work/plant.log" 2>&1 || { cat "$work/plant.log"; echo "   FAIL planting"; exit 1; }
unset BG_CPU_CAP_MS BG_TREE BG_NOWAIT BG_ALWAYS BG_PROBE_AFTER GATE_FRESH JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
. "$root/scripts/gate.sh"
set +e
cd "$work/repo" || exit 1
export ACHATES_CACHE="$work/cache"
READS_TMP="$work/tmp"; mkdir -p "$READS_TMP"
export JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"
MEMO_VERSIONS="$(tree_versions "$PWD")"
run=tests/fixtures/review/UTF8/run.sh
plant_set UTF8 'cli loaded' 'bin/achates surrogate'
MEMO_FILES="$(tree_files "$PWD")"; reads_reset
reads_install_prepare > "$work/prepare.log" 2>&1 || { cat "$work/prepare.log"; echo "   FAIL install inventory"; exit 1; }
# A pass whose trace holds achates/cli/Main.class, and no mark: the whole run's trace was read, not dropped (an empty trace cuts Main
# away, the cut fails and R5 marks the set), and its cut passed.
traced() { local s; s="$(reads_loaded_state "$1")"; [[ ! -f "$s/mark" ]] && grep -qx $'cli-1.jar\tachates/cli/Main.class' "$s"/passes/*/trace; }
# control: the set itself passes, in the checkout as a `cli` set would
if out="$(ACHATES_NO_REBUILD=1 bash "$run" . 2>&1)" && [[ "$out" == "defined 14" ]]; then ok "the set passes on its own (it prints: $out)"
else bad "the set itself: $out"; fi
rc=0; reads_loaded_gate "$run" '' 0 > "$work/gate.out" 2>&1 || rc=$?
if [[ "$rc" == 0 ]] && traced "$run"; then ok "the gate's run of the set as cli loaded passes, records its pass, its trace holds Main, its cut passes"
elif [[ "$rc" == 0 ]]; then bad "the gate passed the set, but its trace lost Main or its cut failed ($(cat "$(reads_loaded_state "$run")/mark" 2>/dev/null || echo 'no mark'))"
else
  bad "the gate's run of the set as cli loaded: exit $rc, though every run.sh passed ($(grep -c '^defined 14$' "$work/gate.out") of them printed 'defined 14'): $(grep -m1 -o 'MalformedInputException[^)]*' "$work/gate.out")"
fi
[[ "$fails" == 0 ]]
