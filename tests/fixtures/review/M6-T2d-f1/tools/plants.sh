#!/usr/bin/env bash
# By hand, not in the gate: the power of review/M6-T2d-f1 and the reviewer's candidate repair. For each plant of tools/plants.py (or the
# named ones), a copy of the branch's frontend/jdkclosure sources with the plant applied, compiled and put ahead of the install's jar,
# and the set's probe run with it. "none" is the unchanged copy: its FAIL lines are the findings. A plant passes when it shows a
# FAIL line that "none" does not (lines compared on their first 90 characters); a "fix-*" candidate must clear the findings' FAIL
# lines, add none and leave none (round 3: "fix-F3"); a "naive-*" one is printed with what it clears and adds (it is no repair).
# Usage, from the repo root:
#   tests/fixtures/review/M6-T2d-f1/tools/plants.sh [none | <plant> ...]     (no argument: none and every plant)
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
lib="$PWD/frontend/cli/build/install/achates/lib"
std="$(ls "$lib"/kotlin-stdlib-[0-9]*.jar)"
cp=""
for j in jdkclosure lift ir kotlin kotlin-metadata-jvm asm asm-analysis asm-tree asm-util; do cp="$cp${cp:+:}$(ls "$lib"/$j-[0-9]*.jar | head -1)"; done
cp="$cp:$std"
mkdir -p build
tmp="$(mktemp -d "$PWD/build/plants2df1.XXXXXX")"
trap '[ -n "${KEEP_PLANTS:-}" ] || rm -rf "$tmp"' EXIT
mkdir -p "$tmp/tools"
javac -nowarn -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java || exit 1
probe() { # <fix dir> <out> <work>
  mkdir -p "$3/work"
  java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xss8m -Xmx768m -cp "$1:$tmp/tools:$cp" achates.jdkclosure.Probe2df1 "$3/work" \
    "$PWD/docs/ir-spec.md" "$std" "$PWD/docs/jdk-model-closure.txt" "$tmp/tools" > "$2" 2>&1
  # A probe that ends without its summary line (an uncaught exception: run.sh fails on it too) is a FAIL line of its own (round 2).
  { grep '^FAIL ' "$2"; grep -q '^checks [0-9]* ok, [0-9]* FAIL$' "$2" || echo "FAIL probe ended without its summary: $(grep -m1 '^Exception\|^Caused' "$2")"; } \
    | cut -c1-90 | sort -u
}
mkdir -p "$tmp/none/fix"
probe "$tmp/none/fix" "$tmp/none.txt" "$tmp/none" > "$tmp/none.fails"
echo "none: $(wc -l < "$tmp/none.fails") FAIL line(s) (the findings); $(grep -c '^ok ' "$tmp/none.txt") ok"
plants=("$@")
[ ${#plants[@]} -gt 0 ] || mapfile -t plants < <(python3 "$here/tools/plants.py" --list)
bad=0
for p in "${plants[@]}"; do
  [ "$p" = none ] && continue
  d="$tmp/$p"
  mkdir -p "$d/src" "$d/fix"
  cp frontend/jdkclosure/src/main/java/achates/jdkclosure/*.java "$d/src/"
  python3 "$here/tools/plants.py" "$d/src" "$p" || { bad=1; continue; }
  javac -nowarn -cp "$cp" -d "$d/fix" "$d"/src/*.java || { echo "$p: does not compile"; bad=1; continue; }
  probe "$d/fix" "$d/out.txt" "$d" > "$d/fails"
  added="$(comm -13 "$tmp/none.fails" "$d/fails")"; cleared="$(comm -23 "$tmp/none.fails" "$d/fails")"
  case "$p" in
    fix-*)
      echo "$p: clears $(grep -c . <<< "$cleared") of the findings' FAIL lines, adds $(grep -c . <<< "$added"); $(grep -c '^ok ' "$d/out.txt") ok"
      [ -z "$added" ] || { bad=1; sed 's/^/    added: /' <<< "$added"; }
      [ -z "$(cat "$d/fails")" ] || { bad=1; sed 's/^/    left: /' "$d/fails"; } ;;
    naive-*)
      echo "$p: clears $(grep -c . <<< "$cleared"), adds $(grep -c . <<< "$added") (no repair)"
      [ -s "$d/fails" ] || bad=1 ;;
    *)
      n="$(grep -c . <<< "$added")"
      [ "$n" -gt 0 ] || bad=1
      echo "$p: $n new FAIL line(s)${added:+  ($(head -1 <<< "$added"))}" ;;
  esac
done
exit "$bad"
