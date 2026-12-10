#!/usr/bin/env bash
# R7 check (not in run.sh): the same battery of CLI invocations against two installs, from an empty directory; diff the two outputs.
#   tools/r7battery.sh <install> <out file>     e.g. main's install from /cache/achates/gate/install/<key> and the branch's
set -u
root="$(cd "$(dirname "$0")/../../../../.." && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
inst="$1"; out="$2"; d="$(mktemp -d)"; cd "$d"
printf -- '--version\n' > args1
printf -- 'fixtures\n--help\n' > args2
export JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"
cases=(
  "" "-h" "--help" "-V" "--version" "-hV" "-Vh" "--help --version" "--bogus" "-x" "bogus" "fixture" "FIXTURES" "help" "help fixtures"
  "@args1" "@args2" "@missing" "--" "-- --version" "-- fixtures" "--help fixtures" "-h fixtures lint" "--version fixtures" "-V fixtures lint"
  "fixtures" "fixtures -h" "fixtures --help" "fixtures -V" "fixtures bogus" "fixtures --bogus" "fixtures -h lint" "fixtures --help lint"
  "fixtures lint -h" "fixtures lint --bogus" "fixtures lint extra" "fixtures list --json --help" "fixtures dump --help" "fixtures dump"
  "fixtures lean --help" "fixtures ir --help" "fixtures golden --help" "fixtures build --help" "fixtures list -h"
  "licenses" "licenses --help" "licenses match --help" "licenses check -h" "licenses bogus" "licenses match"
  "adapt --help" "affected --help" "check --help" "conformance --help" "coverage --help" "diff --help" "evidence --help" "extract --help"
  "gen --help" "jdk-closure --help" "jvm-run --help" "lean --help" "near-miss --help" "run --help" "scan --help" "validate-ir --help"
  "validate-ir" "extract" "diff --method" "run" "scan" "lean" "adapt" "--help=true" "-h=x" "--version=1" "fixtures --help=false"
  "lean fixtures" "fixtures fixtures" "fixtures lint lint" "diff fixtures" "--help -- fixtures" "-hV fixtures" "fixtures -Vh lint"
  "fixtures lint -- --help" "fixtures -- lint" "validate-ir -- --help" "gen -h --bogus" "gen --bogus -h" "fixtures dump -h"
)
: > "$out"
for c in "${cases[@]}"; do
  read -r -a argv <<<"$c"
  "$inst/bin/achates" "${argv[@]}" > o 2> e; rc=$?
  { echo "### [$c] exit=$rc"; echo "--- stdout"; cat o; echo "--- stderr"; cat e; } >> "$out"
done
"$inst/bin/achates" "" > o 2> e; rc=$?; { echo "### [<empty-string>] exit=$rc"; cat o; echo "--- stderr"; cat e; } >> "$out"
"$inst/bin/achates" fixtures "" > o 2> e; rc=$?; { echo "### [fixtures <empty-string>] exit=$rc"; cat o; echo "--- stderr"; cat e; } >> "$out"
cd /; rm -rf "$d"
