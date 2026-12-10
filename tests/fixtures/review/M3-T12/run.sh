#!/usr/bin/env bash
# Reviewer fixtures for M3-T12 (the trusted half of M2-budget4: frontend/{emit,lift,structure}/build.gradle.kts, the tests'
# locations as achates.convention.PathProperties and their inputs with PathSensitivity.RELATIVE).
# Usage, from anywhere:
#   tests/fixtures/review/M3-T12/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet (M3-T6); the gate runs this script (scripts/gate.sh,
# review_fixtures; it starts Gradle, so the gate runs it after its own Gradle build). Needs ./gradlew (the Gradle build of
# the checkout, with the module classes already compiled or in the build cache) and python3.
#
# The property (plan/M3-tasks.md, M3-T12; docs/notes/budget4.md section 3): no input of a test task is dropped, only made
# path-independent. That is, for the Test tasks of the three modules: (a) everything the tests read under the checkout is
# still a declared input, by content and relative path, so a change to any of it changes the key; (b) nothing of the
# checkout's absolute path is in the key, so a result stored by one worktree is found by another; (c) every location still
# reaches the test JVM, with the same property name and value as before.
#
# The checks (tools/keys.py says what it judges in each probe):
#   1. Static: the lines of the three build files that declare inputs or pass properties are the reviewed text
#      (expected/build-files.txt); every `inputs.` line is RELATIVE; no systemProperty carries a path. The "achates.*"
#      literals of each module's tests are the pinned ones (expected/test-literals.txt), and the locations they read are
#      exactly the `path` properties the build file passes (expected/properties.tsv), both directions. The `environment` rows
#      (M5-T8-f1's record directory, given to every deepTest by build-logic's JavaModulePlugin; since M5-T1-f1 an ACHATES_
#      variable, L38.4) are exactly the "ACHATES_*" literals of the recorder (frontend/deepverdict/src/main), which has no
#      "achates.*" literal (it reads no system property), and no systemProperty of the convention plugin carries a path.
#   2. A probe in the checkout: every test task run with a --tests filter that matches no class, caching debug on and the
#      init script tools/dump.gradle. Gradle computes and prints each key's inputs, runs no test and stores nothing. The
#      tasks are those of expected/roots.tsv: test, gateTest (M5-t0warm; it declares the same roots, through
#      tasks.withType<Test>) and deepTest of emit and structure, test of lift. The probe passes -Pachates.t0=true: without it
#      `test` depends on `gateTest` (JavaModulePlugin, M5-t0warm), so a probe that names gateTest with the filter would skip
#      `test` after gateTest's "No tests found", and a probe that does not name it runs the module's real gate tests (seen
#      2026-10-09: in the copy, with a root changed, emit's ConstantsRunTest built the Lean runtime cold in the copy's lean/,
#      hit its 300 s limit under a load of 92, gateTest failed, `test` was skipped and its key was missing). The property
#      changes no key: the keys with and without it are the same (checked by hand, docs/reviews/M5-T1c.md). The
#      unnamed file properties are exactly the roots of expected/roots.tsv, all RELATIVE_PATH, none ABSOLUTE_PATH; the
#      PathProperties are in the key as their class only; the JVM gets -D<name>=<location> for every property and the
#      systemProperties hold the regenerate flag alone; the record directory is in deepTest's environment as ACHATES_DEEP_RECORD,
#      is one of its declared outputs, and is no JVM argument.
#   3. The same probe in a copy of the checkout at another path (a temporary directory; the worktree's Gradle home, so no
#      seed is copied): the key of every task is the same as in the checkout (path independence).
#   4. In the copy, each declared root changed in turn (a byte appended to one file under it, restored after): the key of
#      every task that declares the root changes, the key of every other task does not; the probe ran no test and stored
#      nothing (keys.py keys judges its end too). One probe per root of roots.tsv.
#   5. --deep only: the real (unfiltered) test tasks of the three modules in the copy, against the build cache: the keys
#      are those of the checkout's own run, and the outcome (FROM-CACHE, or executed when the cache has no entry) is reported.
# Since the census of the crash form (2026-10-12): every Test task of the three modules declares its module's src/main/java/ as
# a root (the source tree its CatchCensusTest parses) and passes its location as ACHATES_CATCH_SOURCES in Test.environment,
# outside the key; properties.tsv's `source` rows. Check 1 pins the build files' environment lines too and requires the tests'
# "ACHATES_*" literals to be the source rows; check 2 requires the variable to name a declared root; check 4 changes such a root
# by adding a file that is no .java file (no compile task runs again). lift's gateTest and deepTest declare that one root, so
# they are judged too.
# Each probe is one Gradle configuration (about 1.5 CPU s of the client); the gate part is about 25 CPU s.
# On a failure, the Gradle log of the probe is kept under $M3T12_KEEP if that variable names a directory (for a diagnosis).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in python3; do
  command -v "$t" > /dev/null || { echo "M3-T12 review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -x "$root/gradlew" ] || { echo "M3-T12 review: FAIL no $root/gradlew" >&2; exit 1; }
for f in frontend/emit/build.gradle.kts frontend/lift/build.gradle.kts frontend/structure/build.gradle.kts; do
  [ -f "$root/$f" ] || { echo "M3-T12 review: FAIL no $root/$f" >&2; exit 1; }
done

# The Gradle home the gate gives the checkout (scripts/gradle-env.sh: a private home per checkout in the container, the
# shared build cache). The copies below keep it: ACHATES_GRADLE_SHARED=1 makes their ./gradlew leave GRADLE_USER_HOME alone,
# so they run on the same daemon, read the same caches and copy no seed.
if [ -f "$root/scripts/gradle-env.sh" ]; then
  # shellcheck source=/dev/null
  . "$root/scripts/gradle-env.sh"
  achates_gradle_env "$root"
fi

filter=achates.ReviewProbeNoSuchTest
tasks=()
while IFS=$'\t' read -r task rel; do
  case "$task" in '#'*|'') continue;; esac
  [[ " ${tasks[*]:-} " == *" $task "* ]] || tasks+=("$task")
done < "$here/expected/roots.tsv"
roots=()
while IFS=$'\t' read -r task rel; do
  case "$task" in '#'*|'') continue;; esac
  [[ " ${roots[*]:-} " == *" $rel "* ]] || roots+=("$rel")
done < "$here/expected/roots.tsv"

# probe <dir> <log>: the filtered run of every task in <dir>, keys printed; exit status is Gradle's (1: the "no tests" failures)
probe() {
  local args=() t
  for t in "${tasks[@]}"; do args+=("$t" --tests "$filter"); done
  # --no-configuration-cache: a reused configuration skips the init script's hook (no ACHATES-REVIEW lines); not an input of any key.
  # -Pachates.t0=true: `test` does not depend on `gateTest` (header, check 2); gateTest is probed by name, with the filter, like the others.
  ACHATES_GRADLE_SHARED="${ACHATES_GRADLE_SHARED_FOR_COPY:-}" env -C "$1" ./gradlew -I "$here/tools/dump.gradle" -Pachates.t0=true "${args[@]}" --continue \
    --max-workers=1 --no-configuration-cache -Dorg.gradle.caching.debug=true --info --console=plain > "$2" 2>&1
  return 0
}
# diagnose <log>: what a probe did to its tasks, for a report of a missing key (a task is skipped when a task it depends on failed)
diagnose() {
  echo "--- the probe's tasks ($1):"
  grep -E "^> Task :frontend:(emit|lift|structure):[A-Za-z]*[Tt]est( |$)|tests completed|AssertionError|Stored cache entry for task ':frontend:" "$1" | cut -c1-160 | sed 's/^/    /'
  if [ -n "${M3T12_KEEP:-}" ] && [ -d "${M3T12_KEEP}" ]; then cp "$1" "$M3T12_KEEP/$(basename "$1").$(date +%s)" && echo "    (log kept in $M3T12_KEEP)"; fi
}

echo "== 1. the build files and the tests' literals"
( cd "$root" && bash "$here/tools/static-lines.sh" frontend/emit/build.gradle.kts frontend/lift/build.gradle.kts frontend/structure/build.gradle.kts ) > "$tmp/build-files.txt"
if ! diff -u "$here/expected/build-files.txt" "$tmp/build-files.txt" > "$tmp/build-files.diff"; then
  fail "the input and property lines of the build files are not the reviewed text (expected/build-files.txt):"; cat "$tmp/build-files.diff"
fi
# (each `while` reads a process substitution, not a pipe: `fail` in a pipe's subshell would print and not count; 2026-10-10)
for f in frontend/emit/build.gradle.kts frontend/lift/build.gradle.kts frontend/structure/build.gradle.kts; do
  while IFS= read -r l; do fail "$f: an input without RELATIVE sensitivity: $l"; done < <(sed -e 's|//.*$||' "$root/$f" \
    | grep -E 'inputs\.(file|dir|files)\(' | grep -vE 'withPathSensitivity\(PathSensitivity\.RELATIVE\)')
  while IFS= read -r l; do fail "$f: a systemProperty that carries a path (it is in the key): $l"; done < <(sed -e 's|//.*$||' "$root/$f" \
    | grep -E 'systemProperty\(' | grep -E 'absolutePath|projectDirectory|layout\.|rootDir|projectDir|File\(')
done
# build-logic's convention plugin configures every Test task too (M5-T8-f1: deepTest's record directory); a location there is
# no more a systemProperty than in the build files (M3-T12's rule; PathProperties' Javadoc)
for f in "$root"/build-logic/src/main/java/achates/convention/*.java; do
  while IFS= read -r l; do fail "${f#"$root"/}: a systemProperty that carries a path (it is in the key): $l"; done < <(sed -e 's|//.*$||' "$f" \
    | grep -E 'systemProperty\(' | grep -iE 'absolutepath|getasfile|getlayout|projectdir|rootdir|directory|new File\(')
done
# the environment rows name what the recorder reads, both directions; and the recorder reads no system property of the project
# (since M5-T1-f1 its setting is an ACHATES_ variable: decision "M5-T1-f1, the tool JVM's arguments", item 5; L38.4)
grep -v '^#' "$here/expected/properties.tsv" | awk -F'\t' '$2 == "environment" { print "\"" $3 "\"" }' | sort -u > "$tmp/record-passed.txt"
grep -rhoE '"ACHATES_[A-Z0-9_]+"' "$root/frontend/deepverdict/src/main" 2>/dev/null | sort -u > "$tmp/record-read.txt"
if ! diff "$tmp/record-read.txt" "$tmp/record-passed.txt" > "$tmp/record.diff"; then
  fail "the \"ACHATES_*\" literals of the recorder (frontend/deepverdict/src/main, <) and the environment rows of properties.tsv (>) differ:"; cat "$tmp/record.diff"
fi
if grep -rhoE '"achates\.[a-zA-Z0-9._-]+"' "$root/frontend/deepverdict/src/main" > "$tmp/record-props.txt" 2>/dev/null; then
  fail "the recorder (frontend/deepverdict/src/main) names a project property, which a harness may not pass (L38.4): $(sort -u "$tmp/record-props.txt" | tr '\n' ' ')"
fi
for m in emit lift structure; do
  grep -rhoE '"achates\.[a-zA-Z0-9._-]+"' "$root/frontend/$m/src/test" | sort -u | sed "s/^/$m\t/" >> "$tmp/literals.txt"
done
grep -v '^#' "$here/expected/test-literals.txt" | cut -f1,2 | sort > "$tmp/literals-expected.txt"
sort "$tmp/literals.txt" > "$tmp/literals-sorted.txt"
if ! diff -u "$tmp/literals-expected.txt" "$tmp/literals-sorted.txt" > "$tmp/literals.diff"; then
  fail "the \"achates.*\" literals of the tests are not the pinned ones (expected/test-literals.txt):"; cat "$tmp/literals.diff"
fi
# the locations the tests read are the path properties the build file passes, both directions
grep -v '^#' "$here/expected/test-literals.txt" | awk -F'\t' '$3 == "path" { gsub(/"/, "", $2); print $1 "\t" $2 }' | sort -u > "$tmp/read.txt"
grep -v '^#' "$here/expected/properties.tsv" | awk -F'\t' '$2 == "path" { split($1, p, ":"); print p[3] "\t" $3 }' | sort -u > "$tmp/passed.txt"
if ! diff "$tmp/read.txt" "$tmp/passed.txt" > "$tmp/read-passed.diff"; then
  fail "the locations the tests read (<) and the path properties the build files pass (>) differ:"; cat "$tmp/read-passed.diff"
fi
# the census tests' "ACHATES_*" literals are the `source` rows' names, both directions (since the census of the crash form,
# 2026-10-12: each module's CatchCensusTest reads its source tree from ACHATES_CATCH_SOURCES). ACHATES_CACHE (structure's deep
# test, the compile cache outside the checkout) is outside the key by design, as before (README, "What the set does not judge").
for m in emit lift structure; do
  grep -rhoE '"ACHATES_[A-Z0-9_]+"' "$root/frontend/$m/src/test" | tr -d '"' | grep -vxF ACHATES_CACHE | sed "s/^/$m\t/"
done | sort -u > "$tmp/env-read.txt"
grep -v '^#' "$here/expected/properties.tsv" | awk -F'\t' '$2 == "source" { split($1, p, ":"); print p[3] "\t" $3 }' | sort -u > "$tmp/env-passed.txt"
if ! diff "$tmp/env-read.txt" "$tmp/env-passed.txt" > "$tmp/env.diff"; then
  fail "the \"ACHATES_*\" literals of the tests (<) and the source rows of properties.tsv (>) differ:"; cat "$tmp/env.diff"
fi

echo "== 2. the probe in the checkout ($root)"
probe "$root" "$tmp/tree.log"
if ! python3 "$here/tools/keys.py" check --root "$root" --log "$tmp/tree.log" --roots "$here/expected/roots.tsv" \
    --properties "$here/expected/properties.tsv" --filter "$filter" > "$tmp/tree.keys"; then
  fail "the probe in the checkout (keys.py check):"; grep '^FAIL' "$tmp/tree.keys"
  grep -q 'BUILD' "$tmp/tree.log" || { echo "--- the last lines of the Gradle log:"; tail -20 "$tmp/tree.log"; }
  grep -q 'no build cache key' "$tmp/tree.keys" && diagnose "$tmp/tree.log"
fi
grep '^KEY' "$tmp/tree.keys" | sed 's/^/  /'

echo "== 3. the same probe in a copy at another path"
copy="$tmp/copy"
mkdir -p "$copy"
tar -C "$root" --exclude=./build --exclude=./.git --exclude='./.gradle*' --exclude=./.achates-cache --exclude='./frontend/*/build' \
  --exclude='./generator/build' --exclude='./mutation/build' --exclude='./build-logic/build' --exclude='./build-logic/.gradle' \
  --exclude='./lean/.lake' -cf - . | tar -C "$copy" -xf -
export ACHATES_GRADLE_SHARED_FOR_COPY=1
probe "$copy" "$tmp/copy.log"
if ! python3 "$here/tools/keys.py" check --root "$copy" --log "$tmp/copy.log" --roots "$here/expected/roots.tsv" \
    --properties "$here/expected/properties.tsv" --filter "$filter" > "$tmp/copy.keys"; then
  fail "the probe in the copy (keys.py check):"; grep '^FAIL' "$tmp/copy.keys"
  grep -q 'BUILD' "$tmp/copy.log" || { echo "--- the last lines of the Gradle log:"; tail -20 "$tmp/copy.log"; }
  grep -q 'no build cache key' "$tmp/copy.keys" && diagnose "$tmp/copy.log"
fi
if ! diff <(grep '^KEY' "$tmp/tree.keys") <(grep '^KEY' "$tmp/copy.keys") > "$tmp/keys.diff"; then
  fail "a key differs between the checkout (<) and its copy at $copy (>): the checkout's path is in it"; cat "$tmp/keys.diff"
else
  echo "  every key is the same at $copy"
fi

echo "== 4. each declared root changed in turn (in the copy)"
for rel in "${roots[@]}"; do
  if [[ "$rel" == */src/main/java/ ]]; then
    # a module's source tree (the census test's): a file added, not a .java one, so no compile task runs again; removed after
    file="${rel}review-m3t12-probe.txt"
    [ -d "$copy/$rel" ] && [ ! -e "$copy/$file" ] || { fail "$rel: no directory, or $file is there already"; continue; }
    printf 'probe\n' > "$copy/$file"
    probe "$copy" "$tmp/changed.log"
    rm -f "$copy/$file"
  else
    if [[ "$rel" == */ ]]; then
      file="$(cd "$copy" && find "${rel%/}" -type f | LC_ALL=C sort | head -1)"
    else
      file="$rel"
    fi
    [ -n "$file" ] && [ -f "$copy/$file" ] || { fail "$rel: no file to change under it"; continue; }
    cp -p "$copy/$file" "$tmp/saved"
    printf '\n' >> "$copy/$file"
    probe "$copy" "$tmp/changed.log"
    cp -p "$tmp/saved" "$copy/$file"
  fi
  python3 "$here/tools/keys.py" keys --log "$tmp/changed.log" --roots "$here/expected/roots.tsv" --filter "$filter" > "$tmp/changed.keys" \
    || { fail "$rel ($file changed): the probe did not end as a filtered probe (keys.py keys):"; grep '^FAIL' "$tmp/changed.keys"; }
  if python3 "$here/tools/keys.py" compare "$tmp/copy.keys" "$tmp/changed.keys" "$here/expected/roots.tsv" "$rel" > "$tmp/compare.txt"; then
    echo "  $rel ($file): the keys of its tasks changed, the others did not"
  else
    fail "$rel ($file changed):"; cat "$tmp/compare.txt"
    grep -q 'key missing' "$tmp/compare.txt" && diagnose "$tmp/changed.log"
  fi
done
# the copy is back to the checkout's content: the keys are the baseline's again
probe "$copy" "$tmp/restored.log"
python3 "$here/tools/keys.py" keys --log "$tmp/restored.log" --roots "$here/expected/roots.tsv" --filter "$filter" > "$tmp/restored.keys" \
  || { fail "the probe after every file was restored did not end as a filtered probe (keys.py keys):"; grep '^FAIL' "$tmp/restored.keys"; }
if ! diff <(grep '^KEY' "$tmp/copy.keys") <(grep '^KEY' "$tmp/restored.keys") > "$tmp/restored.diff"; then
  fail "the keys after every file was restored are not the baseline's:"; cat "$tmp/restored.diff"
fi

if [ "$deep" = 1 ]; then
  echo "== 5. --deep: the real test tasks of the three modules in the copy, against the build cache"
  real=(:frontend:emit:test :frontend:emit:gateTest :frontend:lift:test :frontend:structure:test :frontend:structure:gateTest)
  env -C "$root" ./gradlew "${real[@]}" -Dorg.gradle.caching.debug=true --info --console=plain > "$tmp/tree-real.log" 2>&1 \
    || fail "the real test tasks failed in the checkout (see the log)"
  ACHATES_GRADLE_SHARED=1 env -C "$copy" ./gradlew "${real[@]}" -Dorg.gradle.caching.debug=true --info --console=plain > "$tmp/copy-real.log" 2>&1 \
    || fail "the real test tasks failed in the copy (see the log)"
  for t in "${real[@]}"; do
    k1="$(grep -o "Build cache key for task '$t' is [0-9a-f]*" "$tmp/tree-real.log" | tail -1 | awk '{print $NF}')"
    k2="$(grep -o "Build cache key for task '$t' is [0-9a-f]*" "$tmp/copy-real.log" | tail -1 | awk '{print $NF}')"
    outcome="$(grep -E "^> Task $t( |$)" "$tmp/copy-real.log" | tail -1 | sed "s|^> Task $t *||")"
    [ -n "$k1" ] && [ "$k1" = "$k2" ] || fail "$t: the real key differs between the checkout ($k1) and the copy ($k2)"
    echo "  $t: key $k2, in the copy ${outcome:-EXECUTED}"
  done
  if grep -q 'Loaded cache entry for task .:frontend:\(emit\|lift\|structure\):\(test\|gateTest\)' "$tmp/copy-real.log"; then
    echo "  the copy's test results came from the build cache"
  else
    echo "  (the cache had no entry for the current content: the copy ran the tests; a second run would load them)"
  fi
fi

echo
if [ "$fails" = 0 ]; then
  echo "M3-T12 review: all checks pass (${#tasks[@]} tasks, ${#roots[@]} roots, $(( ${#roots[@]} + 3 + deep * 2 )) Gradle runs)"
  exit 0
fi
echo "M3-T12 review: $fails FAILURE(S)"
exit 1
