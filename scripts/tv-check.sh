#!/usr/bin/env bash
# Build and start the trusted translation-validation program.  Every start
# first builds AchatesProof and AchatesProof.TvCheck.Main through
# scripts/lake.sh; no option or variable skips that build, and its output is
# stderr.  This wrapper adds no verdict: after a successful build, stdout and
# the exit status are the program's (0 validated, 1 refused).  A failed build
# (a refusal of scripts/lake.sh included) starts no program: nothing on
# stdout, the build's error on stderr, and exit 3, a status that no verdict
# of the program has (2 is a malformed call).
#
#   scripts/tv-check.sh --package DIR --manifest FILE --ir FILE
#   scripts/tv-check.sh --self-test
set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
script="$here/scripts/tv-check.sh"
lake="$here/scripts/lake.sh"
program="$here/lean/AchatesProof/TvCheck/Main.lean"

usage() {
  echo "usage: scripts/tv-check.sh --package DIR --manifest FILE --ir FILE | --self-test" >&2
  exit 2
}

build_check() {
  bash "$lake" --root "$here" -C "$here/lean" build AchatesProof AchatesProof.TvCheck.Main 1>&2 && return 0
  echo "scripts/tv-check.sh: the build of the validation program failed (above): no program started, no verdict" >&2
  return 3
}

run_program() {
  build_check || return $?
  bash "$lake" --root "$here" -C "$here/lean" env lean --run "$program" "$@" 2>&1
}

self_test() {
  local record honest_out plant_out kernel_out work honest rc
  mkdir -p "$here/build"
  record="$(mktemp "$here/build/tv-check-wrapper-self-test.XXXXXX")" || return 3
  honest_out="$(mktemp "$here/build/tv-check-wrapper-honest.XXXXXX")" || { rm -f "$record"; return 3; }
  plant_out="$(mktemp "$here/build/tv-check-wrapper-plant.XXXXXX")" || { rm -f "$record" "$honest_out"; return 3; }
  kernel_out="$(mktemp "$here/build/tv-check-wrapper-kernel.XXXXXX")" || { rm -f "$record" "$honest_out" "$plant_out"; return 3; }
  trap 'rm -f "$record" "$honest_out" "$plant_out" "$kernel_out"' RETURN

  bash "$lake" --root "$here" -C "$here/lean" build AchatesProof.TvCheck.Main AchatesProof.TvCheck.InputTests 1>&2 \
    || { echo "tv-check self-test FAIL: cannot build the validation program" >&2; return 3; }
  run_program --self-test | tee "$record"
  rc="${PIPESTATUS[0]}"
  [ "$rc" = 0 ] || return "$rc"
  work="$(sed -n 's/^tv-check self-test: ok ([^;]*); //p' "$record" | tail -1)"
  [ -d "$work/p1-swapped-function" ] && [ -f "$work/input.manifest.json" ] && [ -f "$work/input.ir.json" ] \
    || { echo "tv-check self-test FAIL: the program left no P1 plant package" >&2; return 3; }

  honest="$work/wrapper-honest"
  "$here/bin/achates" lean --lean-dir "$here/lean" --manifest "$work/input.manifest.json" \
    --out "$honest" "$work/input.ir.json" > /dev/null \
    || { echo "tv-check self-test FAIL: cannot write the honest package" >&2; return 3; }
  bash "$lake" --root "$here" -C "$honest" build Types Consts Funs Ir Tv 1>&2 \
    || { echo "tv-check self-test FAIL: cannot build the honest package" >&2; return 3; }

  bash "$script" --package "$honest" --manifest "$work/input.manifest.json" --ir "$work/input.ir.json" | tee "$honest_out"
  rc="${PIPESTATUS[0]}"
  [ "$rc" = 0 ] || { echo "tv-check self-test FAIL: the wrapper refused the honest package (exit $rc)" >&2; return 3; }

  bash "$script" --package "$work/p1-swapped-function" --manifest "$work/input.manifest.json" --ir "$work/input.ir.json" | tee "$plant_out"
  rc="${PIPESTATUS[0]}"
  [ "$rc" = 1 ] && grep -q $'\tstatement.term\t' "$plant_out" \
    || { echo "tv-check self-test FAIL: the wrapper did not pass through P1's statement.term refusal (exit $rc)" >&2; return 3; }

  bash "$script" --package "$work/kernel" --manifest "$work/input.manifest.json" --ir "$work/input.ir.json" | tee "$kernel_out"
  rc="${PIPESTATUS[0]}"
  [ "$rc" = 1 ] && grep -q $'\tkernel\t' "$kernel_out" && grep -q 'tvcheck.Plant.value.tv' "$kernel_out" \
    || { echo "tv-check self-test FAIL: the wrapper did not pass through the kernel plant's kernel refusal (exit $rc)" >&2; return 3; }
}

if [ "${1:-}" = --self-test ]; then
  [ "$#" = 1 ] || usage
  self_test
  exit $?
fi

package=""
manifest=""
ir=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --package) [ "$#" -ge 2 ] && [ -z "$package" ] || usage; package="$2"; shift 2 ;;
    --manifest) [ "$#" -ge 2 ] && [ -z "$manifest" ] || usage; manifest="$2"; shift 2 ;;
    --ir) [ "$#" -ge 2 ] && [ -z "$ir" ] || usage; ir="$2"; shift 2 ;;
    *) usage ;;
  esac
done
[ -n "$package" ] && [ -n "$manifest" ] && [ -n "$ir" ] || usage
# scripts/lake.sh starts the program in lean/: a relative path is the caller's, so it is handed over from the caller's directory.
case "$package" in /*) ;; *) package="$PWD/$package" ;; esac
case "$manifest" in /*) ;; *) manifest="$PWD/$manifest" ;; esac
case "$ir" in /*) ;; *) ir="$PWD/$ir" ;; esac

build_check || exit $?
exec bash "$lake" --root "$here" -C "$here/lean" env lean --run "$program" \
  --package "$package" --manifest "$manifest" --ir "$ir" 2>&1
