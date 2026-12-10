#!/usr/bin/env bash
# Reviewer fixtures for C1-codecache-f1 (kotlinc in a compile server of its own: frontend/fixture's KotlinServer and
# KotlinCompileServer, from Compilers.compileKotlin). Usage, from anywhere:
#   tests/fixtures/review/C1-codecache-f1/run.sh [--deep] [<repo root>]     (default: the current directory)
# --deep runs the plants instead (make deep): REVIEW_PLANT=flags and =text make SameReply FAIL, =tree makes check 6 FAIL,
# =env and =cp make check 4's environment and class-path lines FAIL (one more variable, one more jar, observed).
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac, python3 and the CLI's install.
#
# The property (plan/C1-tasks.md, C1-codecache-f1 step 1; decision "C1-codecache"): kotlinc runs only in the server's JVM; each
# reply is kotlinc's exit code and messages as K2JVMCompiler.exec printed them, and the class files are the ones kotlinc writes in
# process; the server's environment and flags are its own constants (the CLI's class-load argument the one thing it takes; since
# M6-P1-f1's O1 the environment is EvidenceJvm's map, LANG=C.UTF-8 and TZ=UTC, docs/fixture-format.md 6.3, and the class path
# stays the fixture jar and Kotlin's jars only); a
# failure of the server is the tool's (exit 2), never a compile problem, and nothing of it is kept; the server ends with its tool.
#   tools/SameReply.java (the fixture package, against the install's jars): checks 1 and 2, the server against kotlinc in process.
#   tools/cli.py: checks 3 to 6, the installed CLI from outside (class-load logs, /proc of the live server, SIGKILL both ways).
# Every compile uses --no-cache or a scratch store: nothing is read from or written to $ACHATES_CACHE.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
deep=0; if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
mkdir -p "$tmp/drv" "$tmp/same" "$tmp/cli"
fixtures=(tests/fixtures/kotlin/spec/Arith.kt tests/fixtures/kotlin/spec/ArithNested.kt tests/fixtures/kotlin/spec/ArrBoolean.kt
  tests/fixtures/kotlin/spec/ArrByte.kt tests/fixtures/kotlin/spec/ArrChar.kt tests/fixtures/kotlin/spec/ArrInt.kt)
if [ "$deep" = 1 ]; then
  javac "${jc[@]}" --release 21 -cp "$lib/*" -d "$tmp/drv" "$here/tools/SameReply.java" || { echo "FAIL the tool does not build"; exit 1; }
  for plant in flags text; do
    mkdir -p "$tmp/same-$plant"
    out="$( cd "$root" && REVIEW_PLANT=$plant java "${jvm[@]}" -cp "$tmp/drv:$lib/*" achates.fixture.SameReply "$tmp/same-$plant" )"; prc=$?
    n="$(grep -c '^FAIL' <<<"$out")"
    if [ "$prc" != 0 ] && [ "$n" -gt 0 ]; then echo "ok   plant $plant: SameReply fails ($n FAIL line(s): $(grep '^FAIL' <<<"$out" | head -2 | tr '\n' ' '))"
    else echo "FAIL plant $plant: SameReply passes"; rc=1; fi
  done
  out="$( REVIEW_PLANT=tree python3 "$here/tools/cli.py" "$root" "$tmp/cli" "${fixtures[@]}" )"; prc=$?
  if [ "$prc" != 0 ] && [ "$(grep -c '^FAIL' <<<"$out")" = 1 ] && grep -q '^FAIL 6\. its' <<<"$out"; then echo "ok   plant tree: check 6 fails, and only it"
  else echo "FAIL plant tree: $(grep '^FAIL' <<<"$out" | head -3 | tr '\n' ' ')"; rc=1; fi
  for plant in env cp; do
    case "$plant" in env) line='^FAIL 4\. the server.s environment' ;; cp) line='^FAIL 4\. its class path' ;; esac
    mkdir -p "$tmp/cli-$plant"
    out="$( REVIEW_PLANT=$plant python3 "$here/tools/cli.py" "$root" "$tmp/cli-$plant" "${fixtures[@]}" )"; prc=$?
    if [ "$prc" != 0 ] && [ "$(grep -c '^FAIL' <<<"$out")" = 1 ] && grep -q "$line" <<<"$out"; then echo "ok   plant $plant: check 4's line fails, and only it"
    else echo "FAIL plant $plant: $(grep '^FAIL' <<<"$out" | head -3 | tr '\n' ' ')"; rc=1; fi
  done
  if [ "$rc" = 0 ]; then echo "C1-codecache-f1 review plants: all ok"; else echo "C1-codecache-f1 review plants: FAIL"; fi
  exit "$rc"
fi
echo "== 1 and 2. the server's reply against kotlinc in process (tools/SameReply.java)"
if javac "${jc[@]}" --release 21 -cp "$lib/*" -d "$tmp/drv" "$here/tools/SameReply.java" > "$tmp/javac.txt" 2>&1; then
  ( cd "$root" && java "${jvm[@]}" -cp "$tmp/drv:$lib/*" achates.fixture.SameReply "$tmp/same" ) | sed 's/^/   /'
  [ "${PIPESTATUS[0]}" = 0 ] || rc=1
else
  head -10 "$tmp/javac.txt"; echo "FAIL the tool does not build"; rc=1
fi
echo "== 3 to 6. the installed CLI and its server from outside (tools/cli.py)"
python3 "$here/tools/cli.py" "$root" "$tmp/cli" "${fixtures[@]}" | sed 's/^/   /'
[ "${PIPESTATUS[0]}" = 0 ] || rc=1
if [ "$rc" = 0 ]; then echo "C1-codecache-f1 review set: all ok"; else echo "C1-codecache-f1 review set: FAIL"; fi
[ "$rc" = 0 ]
