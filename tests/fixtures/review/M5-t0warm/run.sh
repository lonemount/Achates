#!/usr/bin/env bash
# Reviewer check for M5-t0warm: T0 takes a module's Gradle `test` result from the build cache that main's gate fills (the seed under
# $ACHATES_CACHE/gradle-seed), keyed by the task's declared inputs. docs/reviews/M5-t0warm.md has the request and the verdict; README.md says
# what the check reads and how the attacks were run. Usage:
#   tests/fixtures/review/M5-t0warm/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when every row of expected/reads.tsv holds. The property: a change to anything a T0 test reads changes the key of its test task, so
# T0 runs the test again instead of reusing a result computed on other inputs. tools/declared.gradle dumps, at the end of configuration and
# with -Pachates.t0=true (no task runs), each module's test task: its declared input files, its input property values and the variables of
# the test JVM's environment; tools/check.py judges each row (file: every file the glob matches is under a declared input; env: the variable
# reaches an input property or is not in the test JVM's environment; jdk: the JVM's java.version is in an input property; lean: the root
# dumped again with another Lean toolchain, put by ELAN_TOOLCHAIN or by a `lake` first on PATH, changes an input property of the task).
#
# Rows: F1 docs the tests compare with the code (docs/fixture-format.md, docs/conformance-format.md); F2 what the conformance runner tests
# build and read (lean/ under frontend/conformance, lean/Conformance and lake-manifest.json under frontend/cli, the value vectors under both);
# F3 MutationFuzzTest's ACHATES_FUZZ_N and ACHATES_FUZZ_SEED; F4 the JDK's version; F5 (round 2) the Lean toolchain that lake resolves in
# lean/ for the cli, conformance and emit tests; and the reads declared at 7cc64e60, which pass.
#
# Three Gradle configurations of the root (a few seconds each with a running daemon) and Python; nothing is built or run. Needs ./gradlew,
# python3, and elan with a second installed Lean toolchain (the lean rows; $ELAN_HOME is shared, /cache/elan).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
command -v python3 > /dev/null || { echo "M5-t0warm review: FAIL python3 is not on PATH" >&2; exit 1; }
[ -x "$root/gradlew" ] || { echo "M5-t0warm review: FAIL no $root/gradlew" >&2; exit 1; }

# A token per variable of an env row: numeric, so that a declaration that parses the value still configures.
envs=()
n=48151623
while IFS=$'\t' read -r task kind what _; do
  [ "$kind" = env ] || continue
  printf '%s\t%s\n' "$what" "$n" >> "$tmp/tokens"; envs+=("$what=$n"); n=$((n + 7919))
done < <(grep -v '^#' "$here/expected/reads.tsv")
touch "$tmp/tokens"

# dump <file> [<VAR=value>...]: the root's configuration with tools/declared.gradle, under the row tokens and the given variables.
dump() {
  local out=$1; shift
  ( cd "$root" && env T0WARM_DUMP="$out" "${envs[@]}" "$@" ./gradlew -q -Pachates.t0=true --no-configuration-cache \
      --init-script "$here/tools/declared.gradle" help ) > "$tmp/gradle.txt" 2>&1 \
    || { echo "M5-t0warm review: FAIL the Gradle configuration with tools/declared.gradle failed ($*):" >&2; tail -20 "$tmp/gradle.txt" >&2; exit 1; }
}
dump "$tmp/dump.tsv"

# The lean rows (F5): the cli, conformance and emit tests run `lake` from PATH in lean/, so they run the toolchain elan resolves there, which
# ELAN_TOOLCHAIN or an elan directory override (in $ELAN_HOME/settings.toml, outside any checkout) choose before lean/lean-toolchain. Another
# installed toolchain, the first elan lists that is not the pinned one, is put in two ways and the root is dumped again under each: the
# variable, and a `lake` first on PATH that runs it with the variable set for itself only (a stand-in for an override or another Lean on
# PATH). gate.sh keys its own memo on `lake --version` in lean/ (tree_versions), Harness.leanIdentity keys the conformance memo on it too.
if grep -v '^#' "$here/expected/reads.tsv" | cut -f2 | grep -qx lean; then
  lake=$(command -v lake) || { echo "M5-t0warm review: FAIL lake is not on PATH (lean rows)" >&2; exit 1; }
  pin=$(tr -d '[:space:]' < "$root/lean/lean-toolchain")
  alt=$(elan toolchain list 2> /dev/null | awk '{print $1}' | grep '/' | grep -vxF "$pin" | head -1)
  [ -n "$alt" ] || { echo "M5-t0warm review: FAIL elan lists no installed Lean toolchain besides $pin (the lean rows need one)" >&2; exit 1; }
  mkdir "$tmp/lakebin"
  printf '#!/bin/sh\nELAN_TOOLCHAIN=%s exec %s "$@"\n' "$alt" "$lake" > "$tmp/lakebin/lake"
  chmod +x "$tmp/lakebin/lake"
  plain=$(cd "$root/lean" && lake --version 2>&1)
  by_env=$(cd "$root/lean" && ELAN_TOOLCHAIN="$alt" lake --version 2>&1)
  by_path=$(cd "$root/lean" && PATH="$tmp/lakebin:$PATH" lake --version 2>&1)
  if [ "$by_env" = "$plain" ] || [ "$by_path" != "$by_env" ]; then
    echo "M5-t0warm review: FAIL $alt does not change lake --version in lean/ ($plain | $by_env | $by_path)" >&2; exit 1
  fi
  echo "lean rows: pinned $pin ($plain); changed to $alt ($by_env)"
  dump "$tmp/dump.tsv.ELAN_TOOLCHAIN" ELAN_TOOLCHAIN="$alt"
  dump "$tmp/dump.tsv.PATH" PATH="$tmp/lakebin:$PATH"
fi
python3 "$here/tools/check.py" "$root" "$tmp/dump.tsv" "$here/expected/reads.tsv" "$tmp/tokens"
rc=$?
if [ "$rc" = 0 ]; then echo "M5-t0warm review: ok"; else echo "M5-t0warm review: FAIL (rows above)"; fi
exit "$rc"
