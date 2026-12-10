#!/usr/bin/env bash
# Plants of review/M6-T6-act (a helper run by hand, no fixture): each plant is a copy of one product source with one slip, compiled
# against the install's lib and put ahead of it on the class path of tools/Units6a.java (one JVM, the CLI's package), on a fresh scratch
# root and store, 4 programs of seed 1 in chunks of 2; tools/act6a.py must then report at least one FAIL (or the driver must stop).
# The control, with no plant, must report none. (A dump that selects by the class files, as m5 did, is no plant: with the closure it reaches
# the same methods, and a document does not mark its entries, so its files are the control's byte for byte.)
#   tools/plant6a.sh <repo root> <fresh scratch dir> [<plant>...]      (default: the control and every plant)
# About 12 s and 15 CPU s a plant on two cores. The `no-hook` plant is M6Programs before c095b020f (git show), so the root must be a
# checkout that holds that commit; it also compares every entry's checker record with the control's (the hook moves none).
set -u
root="$(cd "${1:?usage: plant6a.sh <repo root> <fresh scratch dir> [<plant>...]}" && pwd)"
S="${2:?a fresh scratch dir}"
shift 2
[ ! -e "$S" ] || [ -z "$(ls -A "$S")" ] || { echo "plant6a: $S is not empty" >&2; exit 2; }
mkdir -p "$S" && S="$(cd "$S" && pwd)"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
export PYTHONDONTWRITEBYTECODE=1
fails=0
mkdir -p "$S/tools"
javac "${jvm[@]/#/-J}" --release 21 -nowarn -cp "$lib/*" -d "$S/tools" "$here/Units6a.java" || { echo "plant6a: the driver does not compile" >&2; exit 1; }

cli=frontend/cli/src/main/java/achates/cli
gen=generator/src/main/java/achates/gen
# name | file | python replacement (old ||| new), or "git:<rev>" for the file at that revision
plants=(
  "seed-m5|$cli/DiffUnits.java|static final String SEED_SET_FEATURES = Generator.FEATURES_M6;|||static final String SEED_SET_FEATURES = Generator.FEATURES_M5;"
  "lang-ignored|$cli/GeneratedEntries.java|if (e.lang() == null || e.lang().equals(language)) ids.add(e.id());|||ids.add(e.id());"
  "lang-null-only|$cli/GeneratedEntries.java|if (e.lang() == null || e.lang().equals(language)) ids.add(e.id());|||if (e.lang() == null) ids.add(e.id());"
  "ecj-as-kotlin|$cli/GeneratedEntries.java|return extension.equals(\".kt\") ? \"kotlin\" : \"java\";|||return compiler.equals(\"javac\") ? \"java\" : \"kotlin\";"
  "class-files|$cli/DiffUnits.java|ids.addAll(entries == null ? generatedIds(classPath, cls) : entries.ids(cls, compiler));|||ids.addAll(generatedIds(classPath, cls));"
  "no-closure-diff|$cli/DiffUnits.java|GoldenIr.generated(memo, rewrites, compiler, classPath, classPathHash, ids, true);|||GoldenIr.generated(memo, rewrites, compiler, classPath, classPathHash, ids, false);"
  "no-closure-dump|$cli/GeneratedDump.java|GoldenIr.generated(memo, Rewrites.NONE, compiler, classPath, hash, ids, true);|||GoldenIr.generated(memo, Rewrites.NONE, compiler, classPath, hash, ids, false);"
  "dump-kotlin-entries|$cli/GeneratedDump.java|DiffUnits.generatedIds(classPath, group, compiler, entries);|||DiffUnits.generatedIds(classPath, group, \"kotlinc\", entries);"
  "limit-5|$cli/DiffUnits.java|resolve(source.toString(), Integer.MAX_VALUE, errors)|||resolve(source.toString(), 5, errors)"
  "family-obj|$cli/GoldenIr.java|(?:\" + GeneratedEntries.CLASS_SUFFIXES + \")?(?:|||(?:Obj)?(?:"
  "hook-values|$gen/M6Programs.java|seed * 5|||seed * 4"
  "no-hook|$gen/M6Programs.java|git:c095b020f^"
)

one() { # <name> [<file> <spec>]
  local name="$1" file="${2:-}" spec="${3:-}" d="$S/$1"
  mkdir -p "$d/cls" "$d/root/lean" "$d/src"
  cp "$root/lean/lean-toolchain" "$d/root/lean/"
  if [ -n "$file" ]; then
    local copy="$d/src/$(basename "$file")"
    if [ "${spec#git:}" != "$spec" ]; then
      git -C "$root" show "${spec#git:}:$file" > "$copy" || { echo "FAIL plant $name: git show ${spec#git:}:$file"; fails=$((fails + 1)); return; }
    else
      python3 - "$root/$file" "$copy" "$spec" <<'EOPY' || { echo "FAIL plant $name: the slip does not apply to $file"; fails=$((fails + 1)); return; }
import sys
src, dst, spec = sys.argv[1], sys.argv[2], sys.argv[3]
old, new = spec.split("|||")
text = open(src, encoding="utf-8").read()
if old not in text:
    sys.exit(1)
open(dst, "w", encoding="utf-8").write(text.replace(old, new))
EOPY
    fi
    javac "${jvm[@]/#/-J}" --release 21 -nowarn -cp "$lib/*" -d "$d/cls" "$copy" > "$d/javac.log" 2>&1 \
      || { sed 's/^/   /' "$d/javac.log" | head -5; echo "FAIL plant $name: the planted copy does not compile"; fails=$((fails + 1)); return; }
  fi
  java "${jvm[@]}" -cp "$d/cls:$S/tools:$lib/*" achates.cli.Units6a dump "$d/root" 1 4 2 "$d/dump" "$d/store" > "$d/out.txt" 2> "$d/err.txt"
  local rc=$?
  python3 "$here/act6a.py" units "$d/out.txt" "$d/root/build/gen/s1-n4" "$d/dump" 1 4 2 > "$d/judge.txt" 2>&1
  local n; n="$(grep -c '^FAIL' "$d/judge.txt")"
  if [ "$name" = control ]; then
    if [ "$rc" = 0 ] && [ "$n" = 0 ] && grep -q '^ok' "$d/judge.txt"; then echo "ok   control: the driver exits 0 and act6a.py reports no FAIL ($(grep -c '^ok' "$d/judge.txt") ok)"
    else echo "FAIL control: driver exit $rc, $n FAIL"; sed 's/^/   /' "$d/judge.txt" | grep FAIL | head -5; fails=$((fails + 1)); fi
  elif [ "$rc" != 0 ] || [ "$n" -gt 0 ]; then
    echo "ok   plant $name: reported (driver exit $rc, $n FAIL; first: $(grep -m1 '^FAIL' "$d/judge.txt" | cut -c6-140)$( [ "$rc" != 0 ] && echo "; $(grep -m1 -E 'Exception|Error' "$d/err.txt" | cut -c1-100)"))"
  else
    echo "FAIL plant $name: not reported"; fails=$((fails + 1))
  fi
}

want=("$@")
picked() { [ "${#want[@]}" = 0 ] && return 0; local w; for w in "${want[@]}"; do [ "$w" = "$1" ] && return 0; done; return 1; }
picked control && one control
for p in "${plants[@]}"; do
  IFS='|' read -r name file spec <<< "$p"
  rest="${p#"$name|$file|"}"
  picked "$name" && one "$name" "$file" "$rest"
done
if picked no-hook && [ -d "$S/control/dump" ] && [ -d "$S/no-hook/dump" ]; then
  python3 "$here/act6a.py" same "$S/control/dump" "$S/no-hook/dump" || fails=$((fails + 1))
fi
[ "$fails" = 0 ] && echo "plant6a: all as expected" || echo "plant6a: $fails not as expected"
[ "$fails" = 0 ]
