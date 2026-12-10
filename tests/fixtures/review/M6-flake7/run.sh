#!/usr/bin/env bash
# Reviewer fixtures for M6-flake7, rounds 1 and 2 (the class path of a planted Java module). Usage:
#   tests/fixtures/review/M6-flake7/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac, jar and python3, the CLI's install,
# and kotlin-metadata-jvm at versions.toml's pin (the install's, else a Gradle dependency cache's, as frontend/kotlin's build has it).
#
# The property (docs/notes/mutation.md, "Java patches" and "The build"; PLAN §9.5; docs/reviews/M6-flake7.md): RunCatalog's plant compiles
# all main sources of frontend/<component>, for each component that a java-patch may name (lift, structure, own, emit, kotlin, ir), against
# the jars of the CLI's install except the module's own jar and the third-party Kotlin jars (by artifact id and numeric version: the
# compiler's five for every module; kotlin-metadata-jvm and kotlin-stdlib stay for the module kotlin alone, round 2's text); the control
# of a component is built by that same path from the unpatched sources and must reproduce the installed jar's entries. So the class path
# keeps every jar a planted module compiles against, Achates' kotlin jar among them, and leaves out the Kotlin compiler's jars.
#   tools/Cp7.java, compiled in RunCatalog's unnamed package (with the units it calls, from mutation/):
#     N1-N6: the class path of an install with Achates' kotlin jar (main's 38 jars, kotlin-0.1.0.jar, kotlin-metadata-jvm), by name, for
#            four planted modules; the predicate on name forms; the self-test's own check; kotlin-stdlib and kotlin-metadata-jvm kept for
#            kotlin alone (N6);
#     L1-L2: frontend/lift with tools/KotlinFlags7.java (a class that reads achates.kotlin as M6-T1c's KotlinFlags does) compiled in memory
#            against the planted class path; the same classes as with kotlin-stdlib and kotlin-metadata-jvm on it too;
#     K0-K2: frontend/kotlin, unpatched, compiled in memory against the install's other jars less the Kotlin compiler's (K0), against the
#            planted class path (K1), and its rebuilt jar against the installed one (K2, requireInstalledEntries);
#     C1:    the same for the controls of ir, lift, structure, own and emit (round 2).
#   The install: the checkout's, with kotlin-<v>.jar built from frontend/kotlin (javac, the build's options) when it lacks one, and
#   kotlin-metadata-jvm when it lacks it: what the install holds once the lifter reads frontend/kotlin (M6-T1c).
#   Plants (tools/plant7.py): prefix red at N2, N4, N5 and L1; own-kept red at N1; repair (round 1's first option: the two kept for every
#   module) green at K0-K2, N1-N4, L1-L2 and red at N5 and N6 for lift, own and ir; no-declared (F1 again) red at K1, K2, N5 and N6 kotlin.
#   C1 runs on the branch only (a plant changes nothing it reads but the class path, which N1-N6 and K1 check).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Xss8m)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:-UsePerfData -nowarn -proc:none -XDsuppressNotes)
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
fail() { echo "FAIL $*"; rc=1; }

lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "FAIL no CLI install at $lib"; exit 1; }
pin="$(sed -n 's/^metadata_jvm *= *"\([^"]*\)".*/\1/p' "$root/versions.toml")"
[ -n "$pin" ] || { echo "FAIL no metadata_jvm pin in versions.toml"; exit 1; }
irjar="$(cd "$lib" && ls | grep -E '^ir-[0-9][^/]*\.jar$')"
v="${irjar#ir-}"; v="${v%.jar}"

# The set's install: links to the checkout's jars, and what an install with frontend/kotlin on the lifter's path adds
mkdir -p "$tmp/lib" "$tmp/kcls" "$tmp/work"
for j in "$lib"/*.jar; do ln -s "$j" "$tmp/lib/"; done
meta="$tmp/lib/kotlin-metadata-jvm-$pin.jar"
if [ ! -e "$meta" ]; then
  found=""
  for c in "${GRADLE_USER_HOME:+$GRADLE_USER_HOME/caches}" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:+$ACHATES_GRADLE_SHARED_HOME/caches}" \
           "$root/.gradle-user/caches" "/cache/gradle/caches" "$HOME/.gradle/caches"; do
    [ -n "$c" ] && [ -d "$c/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-metadata-jvm/$pin" ] || continue
    found="$(find "$c/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-metadata-jvm/$pin" -name "kotlin-metadata-jvm-$pin.jar" | head -1)"
    [ -n "$found" ] && break
  done
  [ -n "$found" ] || { echo "FAIL kotlin-metadata-jvm-$pin.jar is in neither the install nor a Gradle dependency cache"; exit 1; }
  ln -s "$found" "$meta"
fi
if [ ! -e "$tmp/lib/kotlin-$v.jar" ]; then
  stdlib="$(cd "$tmp/lib" && ls | grep -E '^kotlin-stdlib-[0-9][^/]*\.jar$')"
  asm="$(cd "$tmp/lib" && ls | grep -E '^asm-[0-9][^/]*\.jar$')"; tree="$(cd "$tmp/lib" && ls | grep -E '^asm-tree-[0-9][^/]*\.jar$')"
  cp="$tmp/lib/$irjar:$tmp/lib/$asm:$tmp/lib/$tree:$meta:$tmp/lib/$stdlib"
  if ! javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --release 21 -encoding UTF-8 -Xlint:all -Werror -proc:none -g -cp "$cp" -d "$tmp/kcls" \
       $(find "$root/frontend/kotlin/src/main/java" -name '*.java' | sort) > "$tmp/javac.txt" 2>&1; then
    head -10 "$tmp/javac.txt"; echo "FAIL frontend/kotlin does not build with javac for the set's install"; exit 1
  fi
  (cd "$tmp/kcls" && jar --create --file "$tmp/lib/kotlin-$v.jar" .) || { echo "FAIL jar"; exit 1; }
fi

# The units: RunCatalog's unnamed package, from mutation/ (javac takes the units RunCatalog names from the source path), once with the branch's
mkdir -p "$tmp/units" "$tmp/empty"
if ! javac "${jc[@]}" --enable-preview --release 21 --class-path "$tmp/empty" --source-path "$root/mutation" -d "$tmp/units" \
     "$root/mutation/RunCatalog.java" "$here/tools/Cp7.java" > "$tmp/javac.txt" 2>&1; then
  head -10 "$tmp/javac.txt"; fail "the units and Cp7 do not build"; exit 1
fi
# variant <name> <plant>: a copy of the units' classes with RunCatalog compiled again from the plant, and Cp7
variant() {
  local name="$1" plant="$2"
  mkdir -p "$tmp/v-$name/cp" "$tmp/v-$name/src"
  cp -r "$tmp/units/." "$tmp/v-$name/cp/"
  python3 "$here/tools/plant7.py" "$root/mutation/RunCatalog.java" "$tmp/v-$name/src/RunCatalog.java" "$plant" || return 1
  javac "${jc[@]}" --enable-preview --release 21 --class-path "$tmp/v-$name/cp" --source-path "$tmp/empty" -d "$tmp/v-$name/cp" \
    "$tmp/v-$name/src/RunCatalog.java" "$here/tools/Cp7.java" > "$tmp/javac.txt" 2>&1 || { head -5 "$tmp/javac.txt"; return 1; }
}
# cp7 <class dir> <mode>: Cp7's lines in $out, its exit in $prc (names; build, with C1; build-lk, without C1, for the plants)
cp7() {
  local cpd="$1" mode="$2"
  if [ "$mode" = names ]; then out="$(cd "$tmp/work" && java "${jvm[@]}" --enable-preview -cp "$cpd" Cp7 names 2>&1)"; prc=$?
  else out="$(cd "$tmp/work" && java "${jvm[@]}" --enable-preview -cp "$cpd" Cp7 "$mode" "$tmp/lib" "$root" "$here/tools/KotlinFlags7.java" "$tmp/work" 2>&1)"; prc=$?; fi
}
# red <variant> <ERE that some FAIL line must match>...: the plant fails Cp7 at each named check
red() {
  local v="$1"; shift
  if [ "$prc" = 0 ]; then echo "$out" | sed 's/^/   /'; fail "plant $v passes every check"; return; fi
  local want; for want in "$@"; do
    if grep -qE "^FAIL $want" <<<"$out"; then echo "ok   $v is red: $(grep -E "^FAIL $want" <<<"$out" | head -1 | cut -c1-200)"
    else echo "$out" | grep -v '^ok ' | head -5 | sed 's/^/   /'; fail "$v lacks FAIL $want"; fi
  done
}
# green <variant> <ERE>...: each named check passes
green() {
  local v="$1"; shift
  local want; for want in "$@"; do
    if grep -qE "^ok   $want" <<<"$out"; then echo "ok   $v passes $want"
    else echo "$out" | grep -E "^(FAIL )?$want|Exception" | head -3 | sed 's/^/   /'; fail "$v does not pass $want"; fi
  done
}

echo "== the branch: N1-N6 (names), L1-L2 (the lifter with a reader of achates.kotlin), K0-K2 (the control of a kotlin entry), C1 (the other controls)"
for mode in names build; do
  cp7 "$tmp/units" "$mode"
  echo "$out" | cut -c1-260
  [ "$prc" = 0 ] || fail "Cp7 $mode on the branch"
done

echo "== plants (tools/plant7.py)"
if variant prefix prefix; then
  cp7 "$tmp/v-prefix/cp" names
  red prefix 'N2 lift-0.1.0.jar: .*left out .*kotlin-0\.1\.0\.jar' 'N4 ' 'N5 '
  cp7 "$tmp/v-prefix/cp" build-lk
  red prefix 'L1 .*package achates\.kotlin does not exist'
else fail "plant prefix does not build"; fi
if variant own-kept own-kept; then
  cp7 "$tmp/v-own-kept/cp" names
  red own-kept 'N1 lift-0\.1\.0\.jar' 'N1 kotlin-0\.1\.0\.jar'
else fail "plant own-kept does not build"; fi
if variant repair repair; then
  cp7 "$tmp/v-repair/cp" build-lk
  green repair 'L1 ' 'L2 ' 'K0 ' 'K1 ' 'K2 '
  cp7 "$tmp/v-repair/cp" names
  green repair 'N1 lift' 'N1 kotlin' 'N2 lift' 'N2 kotlin' 'N3 lift' 'N3 kotlin' 'N4 ' 'N6 kotlin'
  red repair 'N5 ' 'N6 lift-0\.1\.0\.jar: .*kept kotlin-metadata-jvm' 'N6 own' 'N6 ir'
else fail "plant repair does not build"; fi
if variant no-declared no-declared; then
  cp7 "$tmp/v-no-declared/cp" build-lk
  red no-declared 'K1 .*package kotlin does not exist' 'K2 '
  green no-declared 'K0 ' 'L1 '
  cp7 "$tmp/v-no-declared/cp" names
  red no-declared 'N5 ' 'N6 kotlin-0\.1\.0\.jar: .*left out kotlin-metadata-jvm'
  green no-declared 'N6 lift' 'N4 '
else fail "plant no-declared does not build"; fi

if [ "$rc" = 0 ]; then echo "M6-flake7 review fixtures: all ok"; else echo "M6-flake7 review fixtures: FAIL"; fi
exit "$rc"
