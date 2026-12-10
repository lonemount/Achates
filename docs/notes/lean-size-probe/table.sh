#!/usr/bin/env bash
# The tables of docs/notes/lean-size-probe.md (M4-T11a). From the repository root, after `achates diff ... --generated 25 --gen-seed 20261005 --gen-chunk 25`
# has written chunk c0000 (see the note, "Commands"):
#
#   docs/notes/lean-size-probe/table.sh RUN
#
# RUN names a directory build/t11a/RUN (it must not exist): the sources of the three packages are copied there without `.lake`, each measurement is a
# fresh copy, and the tables are build/t11a/RUN/table-stages.tsv and table-whole.tsv. About 40 minutes on a host with two cores of quota, one measurement at
# a time (CPU, not wall, is what is read; other sessions' load changes the wall time, and the CPU by a few percent: repeat and read the smallest).
set -uo pipefail
run="${1:?run name}"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$root"
out="build/t11a/$run"
[ -e "$out" ] && { echo "table.sh: $out exists" >&2; exit 2; }
mkdir -p "$out/src"
P=docs/notes/lean-size-probe
for c in javac ecj kotlinc; do
  mkdir -p "$out/src/$c"
  tar --exclude=.lake -cf - -C "build/gen/s20261005-n25/lean/$c" c0000 | tar -xf - -C "$out/src/$c"
done
stages="$out/table-stages.tsv"; whole="$out/table-whole.tsv"
printf 'form\tcompiler\tFuns.lean bytes\tFuns.c bytes\tlean CPU s\tclang CPU s\t[Bridge+Main lean, clang]\ttotal\truns\n' > "$stages"
printf 'form\tleanOptions\tmoreLeancArgs\tFuns.c bytes\tlake build CPU s\twall s\n' > "$whole"

stage() {  # form compiler reps [--rest]
  local f="$1" c="$2" r="$3"; shift 3
  python3 $P/measure.py --lean lean --src "$out/src/$c/c0000" --work "$out/m/$f-$c" --form "$f" --reps "$r" --tag "$c" "$@" 2>&1 | tail -1 >> "$stages" \
    || echo "FAILED $f $c" >> "$stages"
}
python3 $P/measure.py --lean lean --src "$out/src/javac/c0000" --work "$out/m/base-javac-rest" --form base --reps 2 --rest --tag javac 2>&1 | tail -1 >> "$stages"
for f in comments root comments+root retok binds typed typed+binds deadlets consts noreuse noclosed deadlets+comments+root+typed+binds; do
  stage "$f" javac 2
done
for c in ecj kotlinc; do
  python3 $P/measure.py --lean lean --src "$out/src/$c/c0000" --work "$out/m/base-$c-rest" --form base --reps 1 --rest --tag "$c" 2>&1 | tail -1 >> "$stages"
  for f in comments+root binds noreuse deadlets+comments+root+typed+binds; do stage "$f" "$c" 1; done
done

whole1() {  # compiler tag leanopts leancargs
  local c="$1" t="$2" lo="$3" la="$4" args=()
  [ -n "$lo" ] && args+=(--leanopts "$lo")
  [ -n "$la" ] && args+=("--leancargs=$la")
  python3 $P/wholebuild.py --src "$out/src/$c/c0000" --work "$out/w/$c-$t" "${args[@]}" 2>&1 | tail -1 >> "$whole" || echo "FAILED $c $t" >> "$whole"
}
for c in javac ecj kotlinc; do
  for n in 1 2; do
    [ "$c" != javac ] && [ "$n" = 2 ] && continue
    whole1 "$c" "base-$n" "" ""
    whole1 "$c" "reuse-$n" "compiler.reuse=false" ""
    whole1 "$c" "noinl-$n" "" "-fno-inline-functions"
    whole1 "$c" "both-$n" "compiler.reuse=false" "-fno-inline-functions"
  done
done
echo done >> "$whole"
