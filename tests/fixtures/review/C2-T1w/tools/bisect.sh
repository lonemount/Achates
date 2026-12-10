#!/usr/bin/env bash
# bisect.sh <repo root> <kind> <accepted size> <refused size>: the largest size of tools/gen_end.py's <kind> at which
# `achates check` accepts every method of the program, between a size it accepts and a size at which it refuses every
# method with FIXPOINT_BLOCK alone. It prints `<kind> <at> <past>`, a line of expected/ends.tsv. run.sh does not run
# it: it is for the day a change of the bound's form or of the emitter's text moves the ends (README.md).
# GEN=gen_kind.py in the environment bisects a Java kind of tools/gen_kind.py (expected/kinds.tsv) the same way.
set -u
root="$(cd "$1" && pwd)"; kind="$2"; lo="$3"; hi="$4"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1 JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC"
work="$(mktemp -d "$root/build/c2-t1w-bisect.XXXXXX")"
verdict() { # verdict <size>: ACCEPTED, REJECTED (every method, FIXPOINT_BLOCK alone) or the first other line
  local size="$1" d="$work/$kind-$1" e=() id
  mkdir -p "$d/src" "$d/cls"
  mapfile -t ids < <(python3 "$here/${GEN:-gen_end.py}" "$kind" "$size" "$d/src")
  javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -g -d "$d/cls" "$d/src"/*.java 2> "$d/javac.err" || { echo "javac fails (see $d/javac.err)"; return; }
  for id in "${ids[@]}"; do e+=(--entry "$id"); done
  "$root/bin/achates" extract --compiler javac --classpath "$d/cls" "${e[@]}" --out "$d/ir.json" > "$d/extract.out" 2>&1 || { echo "extract fails (see $d/extract.out)"; return; }
  "$root/bin/achates" check --out "$d/mf.json" "$d/ir.json" > "$d/check.out" 2>&1 || { echo "check fails (see $d/check.out)"; return; }
  python3 "$here/project.py" "$d/mf.json" | awk -v n="${#ids[@]}" '
    $2 == "ACCEPTED" && NF == 2 { a++; next }
    $2 == "REJECTED" && $3 ~ /^FIXPOINT_BLOCK\[/ && $0 !~ /\] [A-Z_]+\[/ { r++; next }
    { other = $0 }
    END { if (a == n) print "ACCEPTED"; else if (r == n) print "REJECTED"; else print "mixed: " a " accepted, " r " refused of " n ": " substr(other, 1, 200) }'
}
v="$(verdict "$lo")"; [ "$v" = ACCEPTED ] || { echo "bisect: $kind at $lo is not accepted: $v" >&2; exit 1; }
v="$(verdict "$hi")"; [ "$v" = REJECTED ] || { echo "bisect: $kind at $hi is not refused: $v" >&2; exit 1; }
while [ $((hi - lo)) -gt 1 ]; do
  mid=$(((lo + hi) / 2)); v="$(verdict "$mid")"
  case "$v" in ACCEPTED) lo=$mid;; REJECTED) hi=$mid;; *) echo "bisect: $kind at $mid: $v" >&2; exit 1;; esac
done
printf '%s\t%s\t%s\n' "$kind" "$lo" "$hi"
rm -rf "$work"
