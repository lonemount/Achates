#!/usr/bin/env bash
# The twenty-seventh note's sweep (architect, 2026-10-16), on the head the gate stopped on: the two steps that gate cancelled (make
# check-roles, review/M3-T3c) and the four other review sets that run achates evidence or diff on a root of their own (M4-T6, M4,
# M5-T1d-d3, M5-F3a), each by its own command, with a scratch store for every set; then K (b) on the head's listing and on the
# listing with the two paths the reviewer's form edits. No gate, no Gradle, no write to the preset store.
#   bash docs/notes/m5-mutdeep-f2-n27/sweep.sh <scratch dir> > docs/notes/m5-mutdeep-f2-n27/sweep.out
# from the checkout, with the install current (G1's guard); the scratch must not exist. Full logs stay in the scratch.
set -u
s="$1"
[ ! -e "$s" ] || { echo "sweep: $s exists" >&2; exit 2; }
mkdir -p "$s"; s="$(cd "$s" && pwd)"
tool_word="$(printf 'l%s' ake)"
mask() { sed -E "s|$s|<scratch>|g; s|$PWD|<checkout>|g; s/(^|[^A-Za-z])$tool_word([ \`])/\1<tool>\2/g"; }
echo "head $(git rev-parse HEAD); load at start $(cut -d' ' -f1-3 /proc/loadavg)"
t() { python3 -c 'import time; print(f"{time.monotonic():.1f}")'; }
a=$(t); make --no-print-directory check-roles > "$s/check-roles.log" 2>&1; rc=$?; b=$(t)
echo "make check-roles: exit $rc, $(python3 -c "print(round($b-$a,1))") s, $(grep -c '' "$s/check-roles.log") line(s): $(tail -1 "$s/check-roles.log" | mask)"
for set in M3-T3c M4-T6 M4 M5-T1d-d3 M5-F3a; do
  mkdir -p "$s/store-$set"
  a=$(t); env ACHATES_CACHE="$s/store-$set" ACHATES_CACHE_BELOW= bash "tests/fixtures/review/$set/run.sh" . > "$s/$set.log" 2>&1; rc=$?; b=$(t)
  echo "review/$set: exit $rc, $(python3 -c "print(round($b-$a,1))") s, $(grep -c '^ok ' "$s/$set.log") ok, $(grep -c '^FAIL' "$s/$set.log") FAIL, store files $(find "$s/store-$set" -type f | wc -l): $(tail -1 "$s/$set.log" | mask)"
  grep -h '^FAIL\|differential result(s) read' "$s/$set.log" | cut -c1-240 | mask | sed 's/^/   /'
done
base="$(git merge-base main HEAD)"
git diff --name-only "$base...HEAD" > "$s/listing-head"
{ cat "$s/listing-head"; printf '%s\n' tests/fixtures/review/M3-T6/run.sh tests/fixtures/review/M3-T6/README.md; } | sort -u > "$s/listing-repair"
git show "$base:frontend/cli/build.gradle.kts" > "$s/base.kts"; cp frontend/cli/build.gradle.kts "$s/branch.kts"
for l in head repair; do
  out="$(env -i PATH=/opt/java/openjdk/bin:/usr/bin:/bin java mutation/ChangedPaths.java "$s/listing-$l" "$s/base.kts" "$s/branch.kts")"; rc=$?
  echo "K (b), listing-$l ($(wc -l < "$s/listing-$l") paths): exit $rc: $out"
done
echo "load at end $(cut -d' ' -f1-3 /proc/loadavg)"
