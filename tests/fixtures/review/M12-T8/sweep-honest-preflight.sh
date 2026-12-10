#!/usr/bin/env bash
# Round-four diagnostic (a helper: no fixture marker, no verdict of its own; not a gate run.sh).
# Starts the real statement listing (scripts/check_statements.lean) through scripts/lake.sh on each honest
# fixture package already built under build/tv-packages, with NO --manifest. The listing then stops, after its
# start, its inert-extension preflight and its native-reduction scan, at "the document Ir.doc has no --manifest
# input"; any other first stderr line (for example "REFUSED, input module ...: extension ... is not inert") is an
# honest package that the preflight refuses. Prints one line per package and a count; exit 1 if any package is
# refused for another reason than the missing manifest. Packages that are not built are listed, not counted.
#   bash tests/fixtures/review/M12-T8/sweep-honest-preflight.sh [<out dir> [<substring of the package path>]]
bash scripts/lake.sh --check || exit 1
set -uo pipefail
root="$PWD"
out="${1:-$root/build/m12-t8-r4b/sweep}"
mkdir -p "$out"; : > "$out/summary.txt"
passed=0; refused=0; unbuilt=0
while read -r f; do
  pkg="$(cd "$(dirname "$f")" && pwd)"
  id="$(echo "${pkg#"$root"/build/tv-packages/}" | tr / _)"
  if [ ! -f "$pkg/.lake/build/lib/lean/Tv.olean" ]; then
    echo "nobuild $id" >> "$out/summary.txt"; unbuilt=$((unbuilt + 1)); continue
  fi
  rc=0
  bash scripts/lake.sh --root "$root" -C "$pkg" env lean --run "$root/scripts/check_statements.lean" Types Consts Funs Ir Tv \
    > "$out/$id.out" 2> "$out/$id.err" || rc=$?
  first="$(sed -n 1p "$out/$id.err" | cut -c1-200)"
  echo "$rc $first :: $id" >> "$out/summary.txt"
  case "$first" in
    *"has no --manifest input"*) passed=$((passed + 1)) ;;
    *) refused=$((refused + 1)); echo "REFUSED $id: $first" ;;
  esac
done < <(find build/tv-packages -path "*${2:-}*" -name lakefile.toml | sort)
printf 'honest preflight sweep: %s pass the start and the preflight, %s refused, %s not built; summary %s/summary.txt\n' \
  "$passed" "$refused" "$unbuilt" "$out"
[ "$refused" = 0 ]
