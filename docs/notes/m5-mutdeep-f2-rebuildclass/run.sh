#!/usr/bin/env bash
# The nineteenth note's probe (docs/notes/m5-mutdeep-f2-rebuildclass.md): a rebuild from the same sources and the install's bytes.
# Usage, from the checkout, with the CLI installed (frontend/cli/build/install/achates):
#   env -i PATH=/opt/java/openjdk/bin:/usr/local/bin:/usr/bin:/bin JAVA_HOME=/opt/java/openjdk LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 \
#     bash docs/notes/m5-mutdeep-f2-rebuildclass/run.sh <new scratch directory> <Gradle user home>
# LANG and LC_ALL as table L gives them (the session's): without them the JVM names files in ASCII, and ECJ cannot write the
# fixtures' non-ASCII class names (part D then exits 1; the note, "The probe").
# Writes only beneath the scratch, which must not exist. Starts no achates command but `fixtures build` (part D), with the
# scratch's own empty store and --no-cache; starts no Gradle.
#   A: the words Gradle 8.10's JavaCompilerArgumentsBuilder can give javac (its string constants), from the Gradle distribution.
#   B: RunCatalog's route (compileMemory at 8fa6052d, the list a parameter) over each patch component's sources, against the
#      install's other jars as plant() takes them, under four lists; each class entry compared with the installed jar's.
#   C: each java patch of mutation/patches applied to a copy of its component's sources (git apply -p1, the copy outside any
#      repository by GIT_CEILING_DIRECTORIES, the sources required to change), compiled under the typed list and with -g.
#   D: `fixtures build --no-cache` at the checkout's root and at a copy's (tests/fixtures, versions.toml, STATUS.md), compared.
set -uo pipefail
W=$(pwd -P)
H=$(cd "$(dirname "$0")" && pwd -P)
S=${1:?scratch}; G=${2:?gradle user home}
[ -e "$S" ] && { echo "scratch exists: $S"; exit 2; }
mkdir -p "$S" && S=$(cd "$S" && pwd -P)
LIB=$W/frontend/cli/build/install/achates/lib
CLI=$W/frontend/cli/build/install/achates/bin/achates
part() { printf '\n== %s\n' "$1"; }
secs() { python3 -c "import sys; print('%.1f s' % (float(sys.argv[2]) - float(sys.argv[1])))" "$1" "$(date +%s.%N)"; }
java -version 2>&1 | head -1

part "A: Gradle's javac words"
jar=$(find "$G/wrapper/dists" -name 'gradle-language-java-8.10.jar' | head -1)
[ -n "$jar" ] || { echo "no gradle-language-java-8.10.jar beneath $G"; exit 2; }
mkdir "$S/gradle"
( cd "$S/gradle" && jar xf "$jar" org/gradle/api/internal/tasks/compile/JavaCompilerArgumentsBuilder.class )
javap -c -p -constants "$S/gradle/org/gradle/api/internal/tasks/compile/JavaCompilerArgumentsBuilder.class" \
  | sed -n 's/.*ldc .*\/\/ String \(-.*\)$/\1/p' | sort -u | tr '\n' ' '; echo

part "B: unpatched rebuilds against the install"
mkdir "$S/classes"
javac -d "$S/classes" "$H/Rebuild.java" "$H/PatchSweep.java" || exit 2
t=$(date +%s.%N)
java -XX:-UsePerfData -cp "$S/classes" Rebuild "$W" "$LIB" lift structure own emit kotlin ir; echo "B $(secs "$t")"

part "C: every java patch, typed list and -g"
t=$(date +%s.%N)
mkdir "$S/patched"; : > "$S/patched.list"
for f in "$W"/mutation/patches/*.patch; do
  id=$(basename "$f" .patch)
  c=$(sed -n 's#^diff --git a/frontend/\([a-z]*\)/src/main/java/.*#\1#p' "$f" | sort -u)
  [ "$(printf '%s\n' "$c" | wc -l)" -eq 1 ] || { echo "$id: components '$c'"; continue; }
  d=$S/patched/$id
  mkdir -p "$d/frontend/$c/src/main"
  cp -a "$W/frontend/$c/src/main/java" "$d/frontend/$c/src/main/"
  ( cd "$d" && GIT_CEILING_DIRECTORIES="$S/patched" git apply -p1 --whitespace=nowarn "$f" \
      && ! diff -rq "$W/frontend/$c/src/main/java" "$d/frontend/$c/src/main/java" > /dev/null ) || { echo "$id: does not apply"; continue; }
  files=$(sed -n 's#^diff --git a/frontend/[a-z]*/src/main/java/\(\S*\) b/.*#\1#p' "$f" | tr '\n' ' ')
  printf '%s\t%s\t%s\t%s\n' "$id" "$c" "$d" "$files" >> "$S/patched.list"
done
echo "applied $(wc -l < "$S/patched.list")"
java -XX:-UsePerfData -cp "$S/classes" PatchSweep "$W" "$LIB" "$S/patched.list" > "$S/patches.tsv"
tail -n 1 "$S/patches.tsv"
awk -F'\t' '$5 ~ /^differ / { split($5, d, " "); n[d[2]]++ } END { for (k in n) printf "entries moved %s: %d patches\n", k, n[k] }' "$S/patches.tsv" | sort -t' ' -k3n
awk -F'\t' '$5 ~ /^differ / { n[$2]++ } END { for (k in n) printf "%s %d\n", k, n[k] }' "$S/patches.tsv" | sort | tr '\n' ' '; echo
echo "C $(secs "$t")"

part "D: fixtures build at two roots, no memo"
mkdir -p "$S/root-copy/tests" "$S/store"
cp -a "$W/tests/fixtures" "$S/root-copy/tests/"
cp "$W/versions.toml" "$W/STATUS.md" "$S/root-copy/"
t=$(date +%s.%N)
ACHATES_CACHE=$S/store "$CLI" fixtures build --root "$W" --no-cache --out "$S/fx-checkout" > "$S/fx-checkout.log" 2>&1; echo "checkout root: exit $?, $(secs "$t")"
t=$(date +%s.%N)
ACHATES_CACHE=$S/store "$CLI" fixtures build --root "$S/root-copy" --no-cache --out "$S/fx-copy" > "$S/fx-copy.log" 2>&1; echo "copy's root: exit $?, $(secs "$t")"
tail -n 1 "$S/fx-checkout.log"; tail -n 1 "$S/fx-copy.log"
diff -r "$S/fx-checkout" "$S/fx-copy" > "$S/fx.diff"; echo "diff -r exit $? ($(wc -l < "$S/fx.diff") lines)"
echo "files $(find "$S/fx-checkout" -type f | wc -l), class files $(find "$S/fx-checkout" -name '*.class' | wc -l); store entries $(find "$S/store" -type f | wc -l)"
