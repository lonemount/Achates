#!/usr/bin/env bash
# The twenty-sixth note's probe (plan/M5-tasks.md, the fourth amendment): a negative case's script literal read as a build dependency.
# Usage, from the checkout's root:
#   env -i PATH=/usr/bin:/bin bash docs/notes/m5-mutdeep-f2-n26/probe.sh > docs/notes/m5-mutdeep-f2-n26/probe.out
# Reads the checkout and its git objects only. Starts no CLI and no Gradle, names no store, writes only its scratch, a new
# directory beneath /var/tmp, removed at its end. Seconds.
#   1. the names the two scanners' one pattern finds, on A (the merge base) and on B (HEAD), each against its own scripts/;
#   2. the plant's word by the note's rule, computed: named on A, pinned by no check, in no family of B's GateListing;
#   3. R, B with the literal at MutationGateListingTest.java:69 replaced by that word; M3-T13a's memo-inputs.sh (B's bytes)
#      on B, on R, and on R with two plants of build-logic (an absent name; the pinned name joined from parts), and on the
#      second plant with the pinned name as the word instead (why the rule excludes it);
#   4. gate.sh's two left-out lists (the Gradle steps' key and the install's) on B and on R.
set -euo pipefail
jdk=/opt/java/openjdk/bin
repo=$(pwd -P)
base=$(git -C "$repo" merge-base main HEAD)
head=$(git -C "$repo" rev-parse HEAD)
scratch=$(mktemp -d /var/tmp/m5-f2-n26-probe.XXXXXXXX)
trap 'python3 -c "import shutil, sys; shutil.rmtree(sys.argv[1])" "$scratch"' EXIT
roots=(build-logic frontend generator mutation build.gradle.kts settings.gradle.kts)
test_file=frontend/cli/src/test/java/achates/cli/MutationGateListingTest.java
plugin=build-logic/src/main/java/achates/convention/JavaModulePlugin.java
memo=tests/fixtures/review/M3-T13a/tools/memo-inputs.sh
mkdir "$scratch/home" "$scratch/classes" "$scratch/empty"

tree() {   # tree <dir> <commit>: the scanned roots, scripts/ and the review set, as git holds them; a repository of its own
  mkdir "$1"
  git -C "$repo" archive "$2" -- "${roots[@]}" scripts tests/fixtures/review/M3-T13a | tar -x -C "$1"
  git -C "$1" init -q
}
names() {  # the pattern of memo-inputs.sh's mapfile and of gate.sh's named_scripts, word for word
  ( cd "$1" && { grep -rhE 'scripts/[A-Za-z0-9._-]+\.sh' --include='*.java' --include='*.kts' "${roots[@]}" 2>/dev/null || true; } \
      | { grep -vE '^[[:space:]]*(//|\*|/\*)' || true; } | { grep -oE 'scripts/[A-Za-z0-9._-]+\.sh' || true; } | sort -u )
}
memo_run() {  # memo_run <label> <dir>: B's memo-inputs.sh on the tree, its exit and its lines other than ok
  local out rc=0
  out=$(env -i PATH=/usr/bin:/bin HOME="$scratch/home" bash "$scratch/B/$memo" "$2" 2>&1) || rc=$?
  echo "-- memo-inputs.sh, $1: exit $rc"
  printf '%s\n' "$out" | { grep -vE '^ok ' || true; } | sed 's/^/   /'
  printf '%s\n' "$out" | { grep -E '^ok   the build files name ' || true; } | sed 's/^/   /'
}
left_out() {  # left_out <dir> <out>: gate.sh's gradle_left_out and install_left_out, sourced as memo-inputs.sh sources it
  ( cd "$1" && env -i PATH=/usr/bin:/bin HOME="$scratch/home" bash -c '
      set -u; . scripts/gate.sh; GATE_PUBLISH=0; MEMO_FILES="$(tree_files "$PWD")"
      gradle_left_out > "$1.gradle"; install_left_out > "$1.install"' _ "$2" )
}

echo "A (merge base) $base"
echo "B (HEAD)       $head"
tree "$scratch/A" "$base"; tree "$scratch/B" "$head"
echo "== 1. names the pattern finds outside a comment, each against its own tree's scripts/"
for side in A B; do
  names "$scratch/$side" > "$scratch/$side.names"
  while IFS= read -r p; do printf '%s %-34s %s\n' "$side" "$p" "$([ -f "$scratch/$side/$p" ] && echo exists || echo ABSENT)"; done < "$scratch/$side.names"
done
echo "-- named on B only, where (file:line, outside a comment):"
comm -13 "$scratch/A.names" "$scratch/B.names" | while IFS= read -r p; do
  ( cd "$scratch/B" && grep -rnF "$p" --include='*.java' --include='*.kts' "${roots[@]}" | { grep -vE ':[0-9]+:[[:space:]]*(//|\*|/\*)' || true; } \
      | awk -F: -v p="$p" '{ print "   " p "  " $1 ":" $2 }' )
done

echo "== 2. the plant's word by the rule"
"$jdk/javac" --release 21 --class-path "$scratch/empty" --source-path "$scratch/empty" -d "$scratch/classes" \
  "$scratch/B/mutation/GateListing.java" "$scratch/B/mutation/TraceRecord.java" "$scratch/B/mutation/RouteComparison.java" \
  "$repo/docs/notes/m5-mutdeep-f2-n26/Families.java" 2> "$scratch/javac.err" || { cat "$scratch/javac.err" >&2; exit 2; }
pins=$(sed -n 's/^for p in \([^$]*\); do$/\1/p' "$scratch/B/$memo" | tr ' ' '\n' | sort -u)
echo "pinned by name in memo-inputs.sh: $(printf '%s ' $pins)"
echo "-- each name of A, and the controls (a family member; B's absent name), through B's GateListing.family:"
"$jdk/java" -cp "$scratch/classes" Families $(cat "$scratch/A.names") scripts/gen-step.sh scripts/other.sh > "$scratch/families"
sed 's/^/   /' "$scratch/families"
word=$(while IFS= read -r p; do
         [ -f "$scratch/B/$p" ] || continue
         if printf '%s\n' $pins | grep -xF -- "$p" > /dev/null; then continue; fi
         if grep -xF -- "$p"$'\t'"throws: line in no family: plant [bash, $p]" "$scratch/families" > /dev/null; then echo "$p"; fi
       done < "$scratch/A.names")
[ "$(printf '%s\n' "$word" | grep -c .)" = 1 ] || { echo "STOP: the rule gives not exactly one word: [$word]"; exit 2; }
echo "the rule gives: $word"

echo "== 3. R: B with the literal at $test_file:69 replaced by it"
cp -a "$scratch/B" "$scratch/R"
[ "$(sed -n '69p' "$scratch/R/$test_file" | grep -o '"scripts/other\.sh"' | wc -l)" = 1 ] || { echo "STOP: line 69 is not the plant"; exit 2; }
sed -i "69s|\"scripts/other\\.sh\"|\"$word\"|" "$scratch/R/$test_file"
echo "R's line 69:$(sed -n 69p "$scratch/R/$test_file")"
diff "$scratch/B/$test_file" "$scratch/R/$test_file" | sed 's/^/   /' || true
names "$scratch/R" > "$scratch/R.names"
echo "-- named on B and not on R: $(comm -23 "$scratch/B.names" "$scratch/R.names" | tr '\n' ' ')"
echo "-- named on R and not on B: $(comm -13 "$scratch/B.names" "$scratch/R.names" | tr '\n' ' ')"
memo_run "B (the branch's head)" "$scratch/B"
memo_run "R (the repair)" "$scratch/R"
cp "$scratch/R/$plugin" "$scratch/plugin.orig"
sed -i '155s|"scripts/jar-complete\.sh"|"scripts/jar-complet.sh"|' "$scratch/R/$plugin"
echo "plant (p1), build-logic names an absent script:$(sed -n 155p "$scratch/R/$plugin")"
memo_run "R + (p1)" "$scratch/R"
cp "$scratch/plugin.orig" "$scratch/R/$plugin"
sed -i '155s|"scripts/jar-complete\.sh"|"scripts/"+"jar-complete.sh"|' "$scratch/R/$plugin"
echo "plant (p2), build-logic joins the pinned name from parts:$(sed -n 155p "$scratch/R/$plugin")"
memo_run "R + (p2)" "$scratch/R"
sed -i "69s|\"$word\"|\"scripts/jar-complete.sh\"|" "$scratch/R/$test_file"
memo_run "(p2) with the pinned name as the word (excluded by the rule)" "$scratch/R"
sed -i "69s|\"scripts/jar-complete\\.sh\"|\"$word\"|" "$scratch/R/$test_file"
cp "$scratch/plugin.orig" "$scratch/R/$plugin"

echo "== 4. gate.sh's left-out lists on B and on R"
left_out "$scratch/B" "$scratch/lo-B"; left_out "$scratch/R" "$scratch/lo-R"
for k in gradle install; do
  printf '%s: B %s lines, R %s lines, ' "$k" "$(wc -l < "$scratch/lo-B.$k")" "$(wc -l < "$scratch/lo-R.$k")"
  cmp -s "$scratch/lo-B.$k" "$scratch/lo-R.$k" && echo equal || echo DIFFER
done
echo "end"
