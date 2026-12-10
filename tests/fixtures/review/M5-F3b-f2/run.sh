#!/usr/bin/env bash
# Reviewer fixtures for M5-F3b-f2 (C1's planting preflight `achates mutate --check-planting [--one-per-path]`, P1; the lift and structure
# failures read by their cause, P2; IrRewrites against the document as rewritten so far, P3). Usage, from anywhere:
#   tests/fixtures/review/M5-F3b-f2/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac, jar, python3, git and the CLI's install;
# four JVMs, the stand-in's three runner launches (with no JVM option: table L) and its bash stand-ins, about 30 CPU s alone.
#
# The property (plan/M5-tasks.md M5-F3b-f2; plan/C1.md "Carried from M5-S3", item 3; decision "M5-F3b-guards", items 1 and 5):
#   P1. A planting path that is broken stops C1 in minutes: --check-planting runs each selected entry's own planting path at smoke (no
#       control, no memo, no report), exits 2 naming the entry and the cause when a command errs before any run, a patch is stale or does
#       not compile, a build fails, a suite cannot judge, or a part ends as F3 or F4; a plant that changes nothing is `not applicable` and
#       passes; it keeps no verdict, report or scratch. --one-per-path takes the first entry, in catalog order, of every (kind, component).
#   P2. Withdrawn (decision "M5-F3b-f2, F1"): a decided lift or structure failure is read as main reads it, F1 with or without a cause.
#       Round 2 (decisions "M5-F3b-f3", item 3, and "M5-F3b-f2, round 2"): the crash form (internal()) of each of the four types is an
#       internal-failure part, by its type alone; the runner reads that kind alone, never its payload, as a harness error beside any other
#       line, never kept; the preflight fails on it (exit 2, the id, the step, status harness error, the part). Every FAILED line names
#       the id, the step, the verdict's status and the evidence the classifier read (decision "M5-F3b-f2, F1", item 4).
#   P3. Each rewrite candidate is checked against the document as rewritten so far, so whole-document rules (V-CST-1, V-CLS-2) hold of
#       what the run builds.
# The checks:
#   1. tools/Cause7.java (the CLI's package, against the install's jars, `java -cp`): CF2 class files through GoldenIr.unit and the real
#      lifter; the crash form of the four types (roots in their own and in other components); decided failures with a cause; a
#      reason-coded failure; wrapped Errors in both forms; four hand-written documents through IrRewrites.apply; and
#      MutateCommand's runner launch against main's launcher rule (M5-mutdeep-f6, merged after this branch's base): one empty directory.
#   2. tools/Plant7.java (with mutation/RunCatalog.java, javac): what the runner's dump and suite readers make of Cause7's part lines; which
#      entries --one-per-path takes from mutation/catalog.toml, judged by tools/judge7.py's own reading of the catalog. Round 2: each
#      crash-form line under patches of several components, CF2's decided lines beside L15's TOOL line, and the long run's three judges.
#   3. tools/standin.py builds a stand-in checkout (its `bin/achates` and its build tool are bash programs; everything else is RunCatalog's
#      own code) whose catalog plants 48 broken and working planting paths. RunCatalog --check-planting runs all of them (exit 2, each
#      line as expected/standin.tsv says), then --one-per-path --tier deep (the seven first entries, smoke inputs, exit 0), then one
#      working entry and one whose replacement names no definition (exit 2); none keeps its scratch, a memo store, a report, or changes
#      the checkout. Read again for f2's launch and runner (2026-10-16; plan/M5-tasks.md, the twenty-eighth note of 2026-10-16 to the
#      fourth amendment, Ц), each of the three runs is f2's:
#      - the launch is table L's: a new private directory D (mode 0700) holding the runner's copy and the empty class path D/cp, D as the
#        working directory, env -i with PATH=/usr/local/bin:/usr/bin:/bin and the set's LANG and LC_* alone, the JDK's java by its real
#        path with no JVM option, the copy's SHA-256 as --source-digest, an absent --result-store and the stand-in's --toolchains;
#      - the root is phase A's: a git work tree with one commit, the launched runner's bytes as mutation/RunCatalog.java, the pin and a
#        package manifest with no packages in lean/, the build tool in the toolchains directory, module jars compiled with plant's javac
#        list (Δ1, Δ2);
#      - the stand-in's answers are f2's (docs/mutation.md; MC6, MC7): `achates 0.1.0`, one mutation-close record ending each judged
#        command's stdout, the mutation-result records, builds and checks through the hidden mutation-tool, and no answer to a word
#        that a command does not take.
# Plants (the reviewer's power checks, docs/reviews/M5-F3b-f2.md): CAUSE_FIRST=<class dir> puts planted CLI classes before the install's in
# check 1; RUNCATALOG=<file> compiles that runner in place of mutation/RunCatalog.java in check 2, and in check 3 it is the runner launched
# and the stand-in root's mutation/RunCatalog.java.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
runner="${RUNCATALOG:-$root/mutation/RunCatalog.java}"
runner="$(cd "$(dirname "$runner")" && pwd)/$(basename "$runner")"   # absolute: check 3 copies it into each launch's private directory
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
tmp="$(mktemp -d)"            # outside the checkout: RunCatalog refuses a scratch directory under it, and git apply must find no repository
tmp="$(cd "$tmp" && pwd -P)"   # its real path: table L's runner compares its class path with its working directory, which the JVM reads real
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT
rc=0
fail() { echo "FAIL $*"; rc=1; }

echo "== 1. the CLI: P2 part lines and P3 rewrites (tools/Cause7.java)"
mkdir -p "$tmp/drv" "$tmp/cause" "$tmp/dump" "$tmp/rc" "$tmp/plant"
if javac "${jc[@]}" -cp "$lib/*" -d "$tmp/drv" "$here/tools/Cause7.java" > "$tmp/javac.txt" 2>&1; then
  java "${jvm[@]}" -cp "${CAUSE_FIRST:+$CAUSE_FIRST:}$tmp/drv:$lib/*" achates.cli.Cause7 "$tmp/cause" "$tmp/dump" || rc=1
else
  head -10 "$tmp/javac.txt"; fail "tools/Cause7.java does not build"
fi

echo "== 2. the runner: its readings of those lines, and --one-per-path on the catalog (tools/Plant7.java, tools/judge7.py)"
if javac "${jc[@]}" -d "$tmp/rc" "$runner" "$here/tools/Plant7.java" > "$tmp/javac.txt" 2>&1; then
  java "${jvm[@]}" -cp "$tmp/rc" Plant7 lines "$tmp/dump" "$tmp/plant" || rc=1
  if java "${jvm[@]}" -cp "$tmp/rc" Plant7 paths "$root/mutation/catalog.toml" > "$tmp/paths.txt" 2>&1; then
    python3 "$here/tools/judge7.py" paths "$root/mutation/catalog.toml" "$tmp/paths.txt" || rc=1
  else
    cat "$tmp/paths.txt"; fail "Plant7 paths"
  fi
else
  head -10 "$tmp/javac.txt"; fail "mutation/RunCatalog.java or tools/Plant7.java does not build"
fi

echo "== 3. --check-planting on the stand-in checkout (tools/standin.py, expected/standin.tsv)"
tree() { (cd "$1" && find . -path ./build -prune -o -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum); }
# Table L's launch (MC5 (a)): the JDK's java by its real path, and the set's own locale
java_real="$(readlink -f "$(command -v java)")"
locale=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Za-z_]*\)=.*/\1/p'); do [ -n "${!v:-}" ] && locale+=("$v=${!v}"); done
if [ -f "$tmp/rc/RunCatalog.class" ] && python3 "$here/tools/standin.py" "$tmp/s" "$runner" > "$tmp/standin.txt" 2>&1; then
  sroot="$tmp/s/root"
  before="$(tree "$sroot")"
  n=0
  for run in all one throws; do
    n=$((n + 1))
    scratch="$tmp/s/scratch-$run"
    case "$run" in
      all) args=(--check-planting); want=2; ids=() ;;
      one) args=(--check-planting --one-per-path --tier deep); want=0; ids=(rd-ok rd-jdk ir-caught ir-lift lean-caught jp-change jp-lift) ;;
      throws) args=(--check-planting --only rd-ok,rd-no-definition); want=2; ids=(rd-ok rd-no-definition) ;;   # an exception alone fails the check
    esac
    # table L: a new private directory D with the runner's copy and the empty class path D/cp, D the working directory, PATH and the locale
    # alone, no JVM option; the copy's digest, the result store (absent) and the toolchains as the runner's own arguments
    D="$(mktemp -d "$tmp/launch-XXXXXX")"; chmod 700 "$D"; cp "$runner" "$D/RunCatalog.java"; mkdir "$D/cp"
    digest="$(sha256sum "$D/RunCatalog.java" | cut -c1-64)"
    (cd "$D" && env -i PATH=/usr/local/bin:/usr/bin:/bin "${locale[@]}" "$java_real" --class-path "$D/cp" "$D/RunCatalog.java" --root "$sroot" \
      "${args[@]}" --scratch "$scratch" --source-digest "$digest" --result-store "$tmp/s/store" --toolchains "$tmp/s/toolchains" \
      > "$tmp/s/out-$run.txt" 2> "$tmp/s/err-$run.txt")
    code=$?
    echo "-- run $n: RunCatalog ${args[*]} (exit $code)"
    python3 "$here/tools/judge7.py" standin "$here/expected/standin.tsv" "$tmp/s/out-$run.txt" "$tmp/s/err-$run.txt" "$code" "$want" "${ids[@]}" || rc=1
    [ ! -e "$scratch" ] && echo "ok   the scratch directory is removed" || fail "the scratch directory $scratch is left"
    [ ! -e "$tmp/s/store" ] && [ ! -e "$sroot/.achates-cache" ] && echo "ok   no memo store is made (\$ACHATES_CACHE, <root>/.achates-cache)" || fail "a memo store was made"
    ls "$sroot"/build/mutation-* > /dev/null 2>&1 && fail "a mutation report was written" || echo "ok   no mutation report is written"
    [ "$(tree "$sroot")" = "$before" ] && echo "ok   the checkout is as it was (outside build/)" || fail "the checkout changed"
  done
else
  cat "$tmp/standin.txt" 2> /dev/null | head -10; fail "the stand-in checkout cannot be made"
fi

if [ "$rc" = 0 ]; then echo "M5-F3b-f2 review set: all ok"; else echo "M5-F3b-f2 review set: FAIL"; fi
[ "$rc" = 0 ]
