#!/usr/bin/env bash
# Reviewer checks for M5-diffmemo: the differential's result key, made before the inputs are generated (frontend/diff Diff.runMethod, round 1
# diff-result/4; round 2: diff-result/5). docs/reviews/M5-diffmemo.md has the request and the verdict; README.md says what each check reads. Usage:
#   tests/fixtures/review/M5-diffmemo/run.sh [--power] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The property: a memoized result is returned only when a fresh comparison of the same method, run now, would compare the
# same inputs. tools/Memo.java runs Diff as `achates diff` does (Sides.Real: the worker JVMs and the object input builder of the install), with
# an in-process model; its "oddbug" model answers x + 1 for an odd x, so a hit that stands for other inputs shows as a PASS where a fresh run fails.
#
#   1. history (F1): the worker JVM is shared by the methods of a unit, so what an earlier method's generation left in it reaches a later
#      method's hook. (a) P's and Q's hooks read two static finals initialized in a cycle (their values depend on which class the worker
#      initialized first): b alone, then a+b on the same store, against a+b on an empty store. (b) U's hook sets the JVM's default time zone,
#      which T's hook reads (no class loader holds it): t alone, then u+t on the same store, against u+t on an empty store.
#   2. environment (F2): T's hook reads the worker JVM's default time zone, which it inherits from the caller (TZ, _JAVA_OPTIONS); the key's
#      JDK identity does not name it. TZ=UTC, then Asia/Tokyo on the same store; then _JAVA_OPTIONS=-Duser.timezone=Asia/Tokyo; each against
#      an empty store in the same environment.
#   3. guard: a changed hook (java/variant) copied over T.class at the same class path misses.
#   4. guard: a change to any of the five modules the comparison runs (diff, conformance, jvmrun, verify, value: an entry added to its jar)
#      misses, and the unchanged jars hit again (a scalar method, so the guard reads the key, not the object builder).
#   5. receiver (round 2, diff-result/5): check 2's time zone through V's hook, for rd.V#r(I)I, an instance method whose only object input is
#      its receiver: round 2 keys a method on its generated lines when its parameters, with the receiver, have an object type.
# --power: checks 1, 2 and 5 with the Diff of 085bfdec^ (git show) ahead of the install: they pass there, so they fail only over the change.
#
# About 13 CPU s. Needs java, javac and python3 (the pinned JDK 21) and the CLI's install (frontend/cli/build/install/achates/lib;
# bin/achates --version builds it when stale). What it reads is in `reads`.
set -u
mode=gate
case "${1:-}" in --power) mode=power; shift ;; esac
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M5-diffmemo review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-diffmemo review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
modules=(diff conformance jvmrun verify value)
mkdir -p "$tmp/base"
for m in "${modules[@]}"; do
  j="$(ls "$lib"/$m-*.jar 2> /dev/null | head -1)"
  [ -n "$j" ] || { echo "M5-diffmemo review: FAIL no $m jar in $lib" >&2; exit 1; }
  cp "$j" "$tmp/base/"
done

# One JVM at a time, C1 only (the container's CPU accounting); the workers keep the product's flags.
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(); for o in "${jvm[@]}"; do jc+=("-J$o"); done
ahead=""

echo "== 0. the driver and the classes compile"
javac "${jc[@]}" -nowarn -cp "$tmp/base/*" -d "$tmp/tools" "$here/tools/Memo.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M5-diffmemo review: FAIL tools/Memo.java does not compile" >&2; exit 1; }
if [ "$mode" = power ]; then
  mkdir -p "$tmp/oldsrc/achates/diff"
  git -C "$root" show 085bfdec^:frontend/diff/src/main/java/achates/diff/Diff.java > "$tmp/oldsrc/achates/diff/Diff.java" \
    || { echo "M5-diffmemo review: FAIL --power needs the commit 085bfdec^ in $root" >&2; exit 1; }
  javac "${jc[@]}" -nowarn -cp "$tmp/base/*" -d "$tmp/old" "$tmp/oldsrc/achates/diff/Diff.java" > "$tmp/javac.txt" 2>&1 \
    || { cat "$tmp/javac.txt"; echo "M5-diffmemo review: FAIL the old Diff does not compile" >&2; exit 1; }
  ahead="$tmp/old:"
  echo "   --power: the Diff of 085bfdec^ ahead of the install"
fi

# memo <jar dir> <env assignments, space-separated, or -> <args>: one driver JVM; stdout to $tmp/out.txt, which is printed indented
memo() {
  local jars="$1" envs="$2"; shift 2
  local -a e=(env -u _JAVA_OPTIONS -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS TZ=UTC)
  if [ "$envs" != - ]; then local -a extra; read -r -a extra <<<"$envs"; e+=("${extra[@]}"); fi
  "${e[@]}" java "${jvm[@]}" -cp "$tmp/tools:$ahead$jars/*" achates.diff.Memo "$@" > "$tmp/out.txt" 2> "$tmp/err.txt"
  local rc=$?
  sed 's/^/   /' "$tmp/out.txt"
  [ "$rc" = 0 ] || { sed 's/^/   ! /' "$tmp/err.txt"; return 1; }
}
# field <spec number> <method> <n>: the n-th word of the driver's line for that run and method (2 status, 3 cached|computed)
field() { awk -v s="$1" -v m="$2" -v n="$3" '$1 == s && $2 == m { print $(n + 1) }' "$tmp/out.txt"; }
# same <label> <hit status> <fresh status>: the stored result agrees with a fresh run, or the fresh run gives no result (an error is never stored)
same() {
  if [ -z "$2" ] || [ -z "$3" ]; then fail "$1: the driver printed no result"
  elif [ "$2" = "$3" ] || [ "$3" = ERROR ]; then echo "   ok $1: $2 = $3"
  else fail "$1: the store answers $2 where a fresh run in the same state answers $3"; fi
}

memo "$tmp/base" - compile "$tmp/classes" "$here/java/rd" || { echo "M5-diffmemo review: FAIL java/rd does not compile" >&2; exit 1; }
memo "$tmp/base" - compile "$tmp/variant" "$here/java/variant" || { echo "M5-diffmemo review: FAIL java/variant does not compile" >&2; exit 1; }

echo "== 1. history (F1): (a) b alone, then a+b on the same store; a+b on an empty store; (b) the same with t and u+t"
if memo "$tmp/base" - run "$tmp/classes,$tmp/h,b,oddbug" "$tmp/classes,$tmp/h,a+b,oddbug" "$tmp/classes,$tmp/h0,a+b,oddbug" \
    "$tmp/classes,$tmp/hb,t,oddbug" "$tmp/classes,$tmp/hb,u+t,oddbug" "$tmp/classes,$tmp/hb0,u+t,oddbug"; then
  [ "$(field 1 b 2)" = PASS ] || fail "history: b alone must pass (P initialized first: every x even), got '$(field 1 b 2)'"
  same "history (a): b after a" "$(field 2 b 2)" "$(field 3 b 2)"
  [ "$(field 4 t 2)" = PASS ] || fail "history: t alone must pass (UTC: every x even), got '$(field 4 t 2)'"
  same "history (b): t after u" "$(field 5 t 2)" "$(field 6 t 2)"
else fail "history: the driver failed"; fi

echo "== 2. environment (F2): the worker's time zone"
if memo "$tmp/base" TZ=UTC run "$tmp/classes,$tmp/e,t,oddbug"; then
  [ "$(field 1 t 2)" = PASS ] || fail "environment: t under UTC must pass (every x even), got '$(field 1 t 2)'"
else fail "environment: the driver failed under UTC"; fi
for envs in "TZ=Asia/Tokyo" "_JAVA_OPTIONS=-Duser.timezone=Asia/Tokyo"; do
  memo "$tmp/base" "$envs" run "$tmp/classes,$tmp/e,t,oddbug" || fail "environment: the driver failed under $envs"
  hit="$(field 1 t 2)"
  memo "$tmp/base" "$envs" run "$tmp/classes,$tmp/e0-${envs%%=*},t,oddbug" || fail "environment: the driver failed under $envs (empty store)"
  same "environment: t under $envs" "$hit" "$(field 1 t 2)"
done

if [ "$mode" = gate ]; then
  echo "== 3. guard: a changed hook at the same class path misses"
  cp -r "$tmp/classes" "$tmp/hc"
  if memo "$tmp/base" - run "$tmp/hc,$tmp/g3,t,exact" "cp,$tmp/variant/rd/T.class,$tmp/hc/rd/T.class" "$tmp/hc,$tmp/g3,t,oddbug"; then
    [ "$(field 1 t 2) $(field 1 t 3)" = "PASS computed" ] || fail "hook: the first run must be computed and pass"
    [ "$(field 3 t 2) $(field 3 t 3)" = "FAIL computed" ] || fail "hook: the changed hook must miss and fail (every x odd), got '$(field 3 t 2) $(field 3 t 3)'"
  else fail "hook: the driver failed"; fi

  echo "== 4. guard: a change to a module of the comparison misses (method s)"
  memo "$tmp/base" - run "$tmp/classes,$tmp/g4,s,exact" || fail "modules: the driver failed on the unchanged jars"
  [ "$(field 1 s 2) $(field 1 s 3)" = "PASS computed" ] || fail "modules: the first run must be computed and pass"
  for m in "${modules[@]}"; do
    mkdir -p "$tmp/plant-$m"; cp "$tmp"/base/*.jar "$tmp/plant-$m/"
    python3 - "$(ls "$tmp/plant-$m"/$m-*.jar)" <<'EOF' || fail "modules: cannot plant $m"
import sys, zipfile
with zipfile.ZipFile(sys.argv[1], "a") as z:
    z.writestr("achates/reviewplant/Plant.class", b"M5-diffmemo review: one more class in the module")
EOF
    memo "$tmp/plant-$m" - run "$tmp/classes,$tmp/g4,s,exact" || fail "modules: the driver failed with $m changed"
    [ "$(field 1 s 3)" = computed ] || fail "modules: a change to $m hits the result of the unchanged jars"
  done
  memo "$tmp/base" - run "$tmp/classes,$tmp/g4,s,exact" || fail "modules: the driver failed on the unchanged jars, again"
  [ "$(field 1 s 3)" = cached ] || fail "modules: the unchanged jars must hit again (else the misses above show nothing)"
fi

echo "== 5. receiver (round 2): r's only object input is its receiver, which V's hook builds from the worker's time zone"
if memo "$tmp/base" TZ=UTC run "$tmp/classes,$tmp/r,r,oddbug"; then
  [ "$(field 1 r 2)" = PASS ] || fail "receiver: r under UTC must pass (every x even), got '$(field 1 r 2)'"
else fail "receiver: the driver failed under UTC"; fi
if memo "$tmp/base" TZ=Asia/Tokyo run "$tmp/classes,$tmp/r,r,oddbug"; then
  hit="$(field 1 r 2)"
  memo "$tmp/base" TZ=Asia/Tokyo run "$tmp/classes,$tmp/r0,r,oddbug" || fail "receiver: the driver failed (empty store)"
  same "receiver: r under TZ=Asia/Tokyo" "$hit" "$(field 1 r 2)"
else fail "receiver: the driver failed under TZ=Asia/Tokyo"; fi

if [ "$fails" = 0 ]; then echo "M5-diffmemo review: all checks pass"; else echo "M5-diffmemo review: $fails check(s) FAILED"; exit 1; fi
