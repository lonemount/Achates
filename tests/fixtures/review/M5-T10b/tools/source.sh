#!/usr/bin/env bash
# F3: a run that passes must not fail in the reducer's own bookkeeping (R3: "Each passing run stores its trace with its pass"; R5: "A
# failure is the set's failure"), whatever the JVM writes in its class-loading log. Round 1's F2 was one case (strict UTF-8). Its repair
# (abedece6) reads the bytes, then parses each `[class,load] <name> source: file:<uri>` line with a greedy name group and gives the
# source to URI.create and Path.of before it asks whether the jar is the install's. Two lines a passing JVM writes make that throw:
#   spacename  the class achates.cli.T<sp>source:<sp>file:x (spaces and ':' are legal in a class name, JVMS 4.2.1), defined by
#              Lookup.defineClass: "[class,load] achates.cli.T source: file:x source: __JVM_LookupDefineClass__". The source group is
#              "file:x source: __JVM_LookupDefineClass__": URI.create throws IllegalArgumentException.
#   spaceurl   q.Q loaded by a URLClassLoader on "file:<dir>/a b/" (File.toURL's URL: the space unescaped), a directory outside the
#              install: "[class,load] q.Q source: file:<dir>/a b/". URI.create throws IllegalArgumentException.
#   codesource (round 3) 13 classes q.C<i> defined through a ClassLoader with a code source at a hand-made URL each: the forms
#              round 3's probe saw the pinned JVM log as given ("source: <url>") that URI.create, Path.of or File.toPath rejects
#              (fragment, query, bad escapes, %00, an authority, opaque, raw non-ASCII, a newline, '[', a space) or that has no file
#              name ("file:/"), in one JVM. None names the install, so the stored traces must be exactly Main and Main$Loader: each
#              unusable record is skipped, and nothing else with it.
#   tools/source.sh <repo root>     prints one line per check; exit 1 when a check fails
# Each planted set declares `cli loaded` and runs one command; as the gate runs a set's first time as `cli loaded`: whole, then the cut
# of its trace. Neither line names a jar of the install, so the right trace is the same as without it.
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
plant_set SPACENAME 'cli loaded' 'bin/achates spacename'
plant_set SPACEURL 'cli loaded' 'd="$(mktemp -d)"; trap '"'"'rm -rf "$d"'"'"' EXIT; bin/achates spaceurl "$d"'
plant_set CODESOURCE 'cli loaded' "bin/achates codesource 'file:/tmp/#frag' 'file:/tmp/?q' 'file:/tmp/%zz' 'file:/tmp/%00' \
  'file://host/x.jar' 'file:/' 'file:' 'file:x' 'file:/tmp/\\e.jar' 'file:///tmp/\\e.jar' 'file:/tmp/a\\nb' 'file:/tmp/[x]' 'file:/tmp/a b/'"
MEMO_FILES="$(tree_files "$PWD")"; reads_reset
reads_install_prepare > "$work/prepare.log" 2>&1 || { cat "$work/prepare.log"; echo "   FAIL install inventory"; exit 1; }
# A pass whose trace holds achates/cli/Main.class, and no mark: the whole run's trace was read, not dropped (an empty trace cuts Main
# away, the cut fails and R5 marks the set), and its cut passed.
traced() { local s; s="$(reads_loaded_state "$1")"; [[ ! -f "$s/mark" ]] && grep -qx $'cli-1.jar\tachates/cli/Main.class' "$s"/passes/*/trace; }
check() {   # check <set> <its output>
  local set="$1" want="$2" run="tests/fixtures/review/$1/run.sh" out rc=0
  # control: the set itself passes, in the checkout as a `cli` set would
  if out="$(ACHATES_NO_REBUILD=1 bash "$run" . 2>&1)" && [[ "$out" == "$want" ]]; then ok "($set) the set passes on its own (it prints: $out)"
  else bad "($set) the set itself: $out"; fi
  reads_loaded_gate "$run" '' 0 > "$work/$set.out" 2>&1 || rc=$?
  if [[ "$rc" == 0 ]] && traced "$run"; then ok "($set) the gate's run of the set as cli loaded passes, records its pass, its trace holds Main, its cut passes"
  elif [[ "$rc" == 0 ]]; then bad "($set) the gate passed the set, but its trace lost Main or its cut failed ($(cat "$(reads_loaded_state "$run")/mark" 2>/dev/null || echo 'no mark'))"
  else
    bad "($set) the gate's run of the set as cli loaded: exit $rc, though every run.sh passed ($(grep -cx "$want" "$work/$set.out") of them printed '$want'): $(grep -m1 -oE '[A-Za-z.]*Exception: .{0,48}' "$work/$set.out")"
  fi
}
# Every stored trace of <set> (the whole run's pass and the cut's) is exactly Main and Main$Loader: the skipped records took nothing
# else with them, and added nothing.
exact() {
  local s t want=$'cli-1.jar\tachates/cli/Main$Loader.class\ncli-1.jar\tachates/cli/Main.class' n=0
  s="$(reads_loaded_state "tests/fixtures/review/$1/run.sh")"
  for t in "$s"/passes/*/trace; do
    [[ -f "$t" ]] || continue
    [[ "$(cat "$t")" == "$want" ]] || { bad "($1) a stored trace is not exactly Main and Main\$Loader: $(tr '\t\n' ' ;' < "$t")"; return; }
    n=$((n + 1))
  done
  if [[ "$n" == 2 ]]; then ok "($1) its two stored traces (whole, cut) hold exactly Main and Main\$Loader"
  else bad "($1) $n stored traces, not the whole run's and the cut's"; fi
}
check SPACENAME 'defined 28'
check SPACEURL 'loaded q.Q'
check CODESOURCE 'defined 13'
exact CODESOURCE
[[ "$fails" == 0 ]]
