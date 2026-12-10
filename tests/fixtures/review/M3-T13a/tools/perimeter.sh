#!/usr/bin/env bash
# Lean's own reading of each key's perimeter (M3-T13a review, round 4, M3-T13d).
#   tools/perimeter.sh <repo root>
# Each key hashes a set of files whole and reads no Lean as text, so what a result reads must be inside that set: the runtime
# (lean/AchatesExec.lean, lean/AchatesExec/**, the Lake files) for every key; lean/Conformance/** besides for a conformance result;
# lean/AchatesProof/** besides for a package's build (its fixpoint check imports AchatesProof.FixpointCheck). Lean says what a module
# reads (`lake env lean --deps <file>`: the .olean of each import); every one must be Lean core (the toolchain, in the key through
# lean-toolchain) or a module of the set. A module that imports outside its set is a file a result reads and no key holds. The
# product's RuntimeImportsTest asks this of the runtime; the runner and the check have no such test, so this asks it of all three.
set -u
root="$(cd "$1" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
lean="$root/lean"
bad=0
say() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
prefix="$(cd "$lean" && lake env lean --print-prefix 2>/dev/null)"
[ -n "$prefix" ] || { echo "FAIL lake env lean --print-prefix gives nothing"; exit 1; }
core="$(readlink -f "$prefix/lib/lean")"
built="$(readlink -f "$lean/.lake/build/lib/lean" 2>/dev/null || true)"
[ -n "$built" ] && [ -d "$built" ] || { echo "FAIL no $lean/.lake/build/lib/lean: run lake build AchatesExec AchatesProof conformance first"; exit 1; }

# deps <file>: the real paths of the .olean files the module imports
deps() { ( cd "$lean" && lake env lean --deps "$1" 2>&1 ) | sed '/^[[:space:]]*$/d' | while IFS= read -r l; do readlink -f "$l" 2>/dev/null || echo "UNRESOLVED $l"; done; }

# perimeter <label> <allowed libs, space separated> <files...>: every import of every file is in core or in one of the libs
perimeter() {
  local label="$1" libs="$2" f d ok=1 n=0 core_n=0 lib
  shift 2
  for f in "$@"; do
    while IFS= read -r d; do
      [ -n "$d" ] || continue
      n=$((n + 1))
      case "$d" in
        UNRESOLVED*) echo "     $f imports $d"; ok=0; continue ;;
        "$core"/*) core_n=$((core_n + 1)); continue ;;
      esac
      local inside=0
      for lib in $libs; do
        case "$d" in "$built/$lib.olean"|"$built/$lib"/*) inside=1 ;; esac
      done
      [ "$inside" = 1 ] || { echo "     $f imports $d, outside {$libs}"; ok=0; }
    done < <(deps "$f")
  done
  [ "$n" -gt 0 ] && [ "$core_n" -gt 0 ] || { echo "     no import of Lean core seen in $# file(s): the check read nothing"; ok=0; }
  say "$label: $# module(s), $n import(s), all in Lean core or in {$libs}" "$([ "$ok" = 1 ] && echo 0 || echo 1)"
}

echo "== the runtime: what RuntimeKey hashes"
mapfile -t rt < <({ echo "$lean/AchatesExec.lean"; find "$lean/AchatesExec" -name '*.lean' | sort; })
perimeter "the runtime (AchatesExec.lean, AchatesExec/**)" "AchatesExec" "${rt[@]}"

echo "== the conformance runner: the runtime and lean/Conformance/** (Hashes.leanSources)"
mapfile -t cf < <(find "$lean/Conformance" -name '*.lean' | sort)
perimeter "the runner (Conformance/**)" "AchatesExec Conformance" "${cf[@]}"

echo "== the fixpoint check: the runtime and lean/AchatesProof/** (build-generated.sh base_key)"
# the closure of AchatesProof.FixpointCheck's imports within AchatesProof, so that a module it reaches is checked too
queue=("$lean/AchatesProof/FixpointCheck.lean"); seen=" "
closure=()
while [ "${#queue[@]}" -gt 0 ]; do
  f="${queue[0]}"; queue=("${queue[@]:1}")
  case "$seen" in *" $f "*) continue ;; esac
  seen="$seen$f "; closure+=("$f")
  while IFS= read -r d; do
    case "$d" in "$built"/AchatesProof/*.olean) m="${d#"$built"/}"; m="${m%.olean}"; queue+=("$lean/$m.lean") ;; esac
  done < <(deps "$f")
done
perimeter "the fixpoint check and what it reaches in AchatesProof (${#closure[@]} module(s))" "AchatesExec AchatesProof" "${closure[@]}"
exit "$bad"
