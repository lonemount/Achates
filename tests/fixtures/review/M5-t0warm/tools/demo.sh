#!/usr/bin/env bash
# By-hand reproduction of the M5-t0warm attacks (docs/reviews/M5-t0warm.md, "Attacks"); run.sh does not run it: each copy is about 280 MB of tree
# and 500 MB of private Gradle home, and the producer runs the modules' tests for real (2 to 3 minutes). Run from the repo root:
#   tools/demo.sh producer <out> <rev|dir> <gate|t0> <module...>   a copy of <rev> (git archive) or <dir>; the tier's Gradle command for the
#                                                                 modules (gate: <m>:build, t0: -Pachates.t0=true <m>:test); then the seed
#                                                                 publication of a passing tier (achates_gradle_seed_publish)
#   tools/demo.sh consumer <out> <rev|dir> <name> <plants> <module...>   a fresh copy with the plants (comma list: fixfmt confmt vectors runner
#                                                                 none) and T0's Gradle command for the modules; prints each test task's outcome
#   tools/demo.sh control <out> <name> <task> <test class> [VAR=value...]   the planted test alone in that copy (a --tests filter is another key,
#                                                                 so it runs): what T0 would have seen without the cache
#   tools/demo.sh stop <out> <name>                               stop that copy's Gradle daemon
# The consumer runs in the caller's environment: round 2's attack (F5) is `ELAN_TOOLCHAIN=leanprover/lean4:v4.0.0 tools/demo.sh consumer
# <out> <rev> <name> none ...`, and its control passes the same VAR=value.
# Its PATH form (round 3): put a directory first on PATH whose `lake` is `#!/bin/sh` + `ELAN_TOOLCHAIN=<toolchain> exec <real lake> "$@"`.
# Every copy has ACHATES_CACHE=<out>/cache, so its seed is <out>'s, never the shared one; lean/.lake is copied from the root, so the runner's
# Lake build is a no-op unless a plant changes it. A hole shows as "<task> FROM-CACHE" and BUILD SUCCESSFUL in the consumer while the control fails.
set -uo pipefail
W="$(pwd)"
cmd=$1; out=$(realpath -m "$2"); shift 2
mkdir -p "$out"
export ACHATES_CACHE="$out/cache"
mkcopy() {   # <dest> <rev or source directory>
  mkdir -p "$1"
  if [ -d "$2" ]; then
    tar -C "$2" --exclude=./.gradle-user --exclude=./.gradle --exclude='./frontend/*/build' --exclude=./generator/build \
      --exclude=./build-logic/build --exclude=./build --exclude=./lean/.lake -c . | tar -x -C "$1"
  else git -C "$W" archive "$2" | tar -x -C "$1"; fi
  [ ! -d "$W/lean/.lake" ] || cp -a "$W/lean/.lake" "$1/lean/.lake"
}
plant() {    # <copy> <plant>: each makes one test fail when it runs
  local d=$1 p=$2 f
  [ "$p" = none ] && return 0
  f="$d/$(planted_file "$p")"; cp "$f" "$f.before-plant"
  case $p in
    fixfmt) sed -i '/^| `ALIAS_RETURN` |/a | `ZZ_PLANTED` | `pin` | planted row (M5-t0warm review) |' "$d/docs/fixture-format.md" ;;   # HeaderParserTest
    confmt) sed -i 's/`iadd`/iadd/g' "$d/docs/conformance-format.md" ;;                                                       # CaseReaderTest
    vectors) tail -1 "$d/tests/values/achates-value-0.1.ndjson" | sed 's/"name":"\([^"]*\)"/"name":"\1-2"/' >> "$d/tests/values/achates-value-0.1.ndjson" ;;  # HarnessTest: 186 rows
    runner) sed -i 's/okInt (Java.iadd a b)⟩/okInt (Java.isub a b)⟩/' "$d/lean/Conformance/Main.lean" ;;                         # HarnessTest: iadd
  esac
  if cmp -s "$f" "$f.before-plant"; then echo "plant $p did not apply" >&2; exit 2; fi
  rm -f "$f.before-plant"
}
planted_file() {
  case $1 in fixfmt) echo docs/fixture-format.md ;; confmt) echo docs/conformance-format.md ;; vectors) echo tests/values/achates-value-0.1.ndjson ;;
    runner) echo lean/Conformance/Main.lean ;; *) echo "unknown plant $1" >&2; exit 2 ;; esac
}
case $cmd in
  producer)
    rev=$1 mode=$2; shift 2; P="$out/producer-$mode"; mkcopy "$P" "$rev"
    tasks=(); for m in "$@"; do if [ "$mode" = gate ]; then tasks+=("$m:build"); else tasks+=("$m:test"); fi; done
    flag=(); [ "$mode" = gate ] || flag=(-Pachates.t0=true)
    ( cd "$P" && time ./gradlew --console=plain "${flag[@]}" "${tasks[@]}" ) > "$P/run.log" 2>&1; echo "producer $mode rc=$?"
    ( cd "$P" && sh -c '. scripts/gradle-env.sh; achates_gradle_env "$PWD"; achates_gradle_seed_publish "$PWD"' )
    echo "published: $(ls "$ACHATES_CACHE"/gradle-seed/*/build-cache-g2 | wc -l) entries"
    ( cd "$P" && ./gradlew --stop > /dev/null 2>&1 ) ;;
  consumer)
    rev=$1 name=$2 plants=$3; shift 3; C="$out/$name"; mkcopy "$C" "$rev"
    IFS=, read -ra ps <<<"$plants"; for p in "${ps[@]}"; do plant "$C" "$p"; done
    tasks=(); for m in "$@"; do tasks+=("$m:test"); done
    ( cd "$C" && ./gradlew --console=plain -Pachates.t0=true "${tasks[@]}" ) > "$C/t0.log" 2>&1; echo "consumer $name T0 rc=$?"
    grep -E '^> Task :.*:test( |$)|BUILD|tests completed' "$C/t0.log" ;;
  control)
    name=$1 task=$2 cls=$3; shift 3; C="$out/$name"
    ( cd "$C" && env "$@" ./gradlew --console=plain -Pachates.t0=true "$task" --tests "$cls" ) > "$C/control-${cls##*.}.log" 2>&1
    echo "control $cls rc=$?"
    grep -E '^> Task :.*:test( |$)|BUILD|tests completed|FAILED|Exception|expected' "$C/control-${cls##*.}.log" | head -8 ;;
  stop)
    ( cd "$out/$1" && ./gradlew --stop > /dev/null 2>&1 ) ;;
  *) echo "usage: see the header" >&2; exit 2 ;;
esac
