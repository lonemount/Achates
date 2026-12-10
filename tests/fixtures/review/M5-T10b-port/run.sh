#!/usr/bin/env bash
# Reviewer check for M5-T10b, the port to main (2026-10-11), after the operator's merge gate: F5. The verdict is
# docs/reviews/M5-T10b.md ("The port to main, the merge gate"); README.md says what the check reads and why. Usage:
#   tests/fixtures/review/M5-T10b-port/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. Check 1 is F5, below; check 2 is F5's repair (tools/form.sh): L38.4's admitted trace form and its near-misses
# through the real CLI (the exact form gives the control's output, each near-miss a refusal that names it; --deep: all of them).
#
# The property (R6, `plan/M5-tasks.md` on M5-T7d, section M5-T10b: "the pass is a pass of the cut world, which differs from the
# whole install only by absent entries"; the shims of the moved sets: "adds JAVA_OPTS' -Xlog:class+load option and no other"): a
# `cli loaded` run gives the CLI the same world as a `cli` run, but for absent entries, so the CLI answers as it does outside the
# reducer. Main's constant extraction (docs/ir-spec.md L38.4, "Measurements before first constant use"; frontend/lift
# ConstantExtraction) refuses every JVM input argument off its closed list, so whatever the reducer gives the CLI's JVM to trace
# its class loading must not be one.
#
# The check plants a repository (the root's scripts/ and bin/achates, a copy of the root's install, a build file for each project
# jar of the install, so those jars are cut as in the gate) with one set, CONST (`cli loaded`): it compiles p.K
# (two frozen statics, an int and an int[]) and extracts p.K#f()I twice, then prints each exit code and each document's constants:
#   - through `bin/achates extract`, the launcher. Since M12-T2d it builds extract's environment from nothing (LANG, TZ, JAVA_HOME
#     and no other), so the reducer's JAVA_OPTS does not reach this JVM: it answers as outside the reducer, and it is not traced;
#   - through the install's start script (`frontend/cli/build/install/achates/bin/achates extract`), which reads JAVA_OPTS as
#     bin/achates's launch did before M12-T2d and as its other commands' launch still does: the JVM that takes the reducer's
#     argument and reads constants, which is F5's plant.
# It must print the pinned lines (each route's two, a blank line between) on its own (the control), in the whole world of the gate's reads_loaded_once, and in the
# world cut by that run's trace; that trace must hold the CLI's ConstantExtraction (the start script's JVM is traced), and the
# whole run must leave one class-loading log, the start script's JVM's: the launcher's JVM took nothing of the reducer's.
# Check 2 (tools/form.sh) is F5's repair: every plant on both routes (its header).
# Needs bash 5, git, java and javac (the pinned JDK 21). Its cost: README.md.
set -u
deep=""; [ "${1:-}" = --deep ] && { deep=--deep; shift; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
ok() { echo "   ok: $*"; }
bad() { echo "   FAIL $*"; fails=$((fails + 1)); }
"$root/bin/achates" --version > /dev/null || { echo "M5-T10b-port review: FAIL bin/achates does not run" >&2; exit 1; }
install="$root/frontend/cli/build/install/achates"
[ -f "$install/lib/lift-0.1.0.jar" ] || { echo "M5-T10b-port review: FAIL the CLI's install has no lift jar under $install" >&2; exit 1; }
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
repo="$work/repo"
mkdir -p "$repo/bin" "$repo/scripts" "$repo/frontend/cli/build/install"
cp -pLr "$root/scripts/." "$repo/scripts/"
cp "$root/bin/achates" "$repo/bin/achates"
cp -pr "$install" "$repo/frontend/cli/build/install/achates"
# the install's project jars are its <module>-0.1.0.jar (the build's version; no library jar has it): a build file for each, read
# from the install and not from the root's modules, which `reads` does not declare
for j in "$install"/lib/*-0.1.0.jar; do
  m="${j##*/}"; m="${m%-0.1.0.jar}"
  mkdir -p "$repo/frontend/$m" && : > "$repo/frontend/$m/build.gradle.kts"
done
printf '**Milestone:** M5\n' > "$repo/STATUS.md"
printf '**/build/\n.achates-cache/\n' > "$repo/.gitignore"
set="$repo/tests/fixtures/review/CONST"
mkdir -p "$set"
printf 'cli loaded\n' > "$set/reads"
cat > "$set/run.sh" <<'SH'
#!/usr/bin/env bash
# p.K#f()I reads two frozen statics (docs/ir-spec.md L38): extract it, print the exit code and the document's constants.
set -u
d="$(mktemp -d)"
trap 'rm -rf "$d"' EXIT
mkdir -p "$d/p" "$d/cls"
printf '%s\n' 'package p;' 'public final class K {' '    static final int N;' '    static final int[] T = {4, 5, 6};' \
  '    static { N = 7; }' '    public static int f() { return N + T[1]; }' '}' > "$d/p/K.java"
javac -d "$d/cls" "$d/p/K.java" || exit 1
bin/achates extract --compiler=javac --classpath="$d/cls" --entry='p.K#f()I' --out="$d/k.json" > /dev/null 2> "$d/err"; rc=$?
echo "extract exit $rc"
if [ "$rc" = 0 ]; then tr -d '\n ' < "$d/k.json" | grep -o '"constants":.*'; echo; else head -3 "$d/err"; fi
# the same through the install's start script, whose JVM takes JAVA_OPTS (M12-T2d: bin/achates's extract launch does not)
frontend/cli/build/install/achates/bin/achates extract --compiler=javac --classpath="$d/cls" --entry='p.K#f()I' --out="$d/s.json" > /dev/null 2> "$d/serr"; rc=$?
echo "start script extract exit $rc"
if [ "$rc" = 0 ]; then tr -d '\n ' < "$d/s.json" | grep -o '"constants":.*'; echo; else head -3 "$d/serr"; fi
SH
git init -q "$repo" && git -C "$repo" add . || { echo "M5-T10b-port review: FAIL planting" >&2; exit 1; }
constants="\"constants\":[{\"class\":\"p.K\",\"name\":\"N\",\"type\":\"I\",\"value\":\"7\"},{\"class\":\"p.K\",\"name\":\"T\",\"type\":\"[I\",\"root\":0,\"arrays\":[{\"id\":0,\"type\":\"[I\",\"elements\":[\"4\",\"5\",\"6\"]}]}]}"
want="extract exit 0
$constants

start script extract exit 0
$constants"
unset BG_CPU_CAP_MS BG_TREE BG_NOWAIT BG_ALWAYS BG_PROBE_AFTER GATE_FRESH JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
. "$root/scripts/gate.sh"
set +e
cd "$repo" || exit 1
export ACHATES_CACHE="$work/cache"
READS_TMP="$work/tmp"; mkdir -p "$READS_TMP"
export JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"
MEMO_VERSIONS="$(tree_versions "$PWD")"
MEMO_FILES="$(tree_files "$PWD")"; reads_reset
run=tests/fixtures/review/CONST/run.sh
echo "== F5: the CLI's constant extraction in a cli loaded world (the gate's reads_loaded_once)"
reads_install_prepare > "$work/prepare.log" 2>&1 || { cat "$work/prepare.log"; echo "M5-T10b-port review: FAIL install inventory" >&2; exit 1; }
out="$(ACHATES_NO_REBUILD=1 bash "$run" . 2>&1)"
if [[ "$out" == "$want" ]]; then ok "control: the set on its own extracts p.K#f()I with both constants, through bin/achates and through the start script"
else bad "control: the set on its own printed: $(head -c 400 <<<"$out")"; fi
reads_loaded_once "$run" whole "$work/whole" > "$work/whole.out" 2>&1; rc=$?
if [[ "$rc" == 0 && "$(cat "$work/whole/stdout" 2>/dev/null)" == "$want" ]]; then ok "the whole world: the same lines"
else bad "the whole world (exit $rc) printed: $(head -c 400 "$work/whole/stdout" 2>/dev/null)"; fi
if [[ -s "$work/whole/trace" ]] && grep -q $'^lift-0.1.0.jar\tachates/lift/ConstantExtraction.class$' "$work/whole/trace"; then
  reads_loaded_once "$run" "$work/whole/trace" "$work/cut" > "$work/cut.out" 2>&1; rc=$?
  if [[ "$rc" == 0 && "$(cat "$work/cut/stdout" 2>/dev/null)" == "$want" ]]; then ok "the world cut by the whole run's trace: the same lines"
  else bad "the cut world (exit $rc) printed: $(head -c 400 "$work/cut/stdout" 2>/dev/null)"; fi
else bad "the whole run's trace does not hold the CLI's ConstantExtraction ($(wc -l < "$work/whole/trace" 2>/dev/null) entries)"; fi
# M12-T2d: of the two extracting JVMs only the start script's takes the reducer's JAVA_OPTS; bin/achates gives its JVM none of it
logs=("$work"/whole/logs/classes-*.log); [ -f "${logs[0]}" ] || logs=()
if [ "${#logs[@]}" = 1 ] && grep -q '\[class,load\] achates\.lift\.ConstantExtraction source: ' "${logs[0]}"; then
  ok "the whole run left one class-loading log, the start script's JVM's: bin/achates's extract took nothing of the reducer's JAVA_OPTS"
else bad "the whole run left ${#logs[@]} class-loading log(s), not the one of the start script's JVM (bin/achates extract's JVM is to take no JAVA_OPTS: M12-T2d)"; fi
echo "== F5's repair: L38.4's class-loading trace form and its near-misses through the real CLI (bin/achates extract p.K#f()I)"
bash "$here/tools/form.sh" "$root" $deep || fails=$((fails + 1))
if [ "$fails" = 0 ]; then echo "M5-T10b-port review fixtures: all ok"; exit 0; fi
echo "M5-T10b-port review fixtures: FAILED ($fails)" >&2
exit 1
