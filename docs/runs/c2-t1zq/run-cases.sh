#!/usr/bin/env bash
# Build every shrunk case and control of docs/runs/c2-t1zq/cases under ecj and javac and print each entry
# theorem's verdict (C2-T1zq). One Lean process at a time, cores 18 and 19 (repro.sh, tvbuild.py).
# Usage: bash docs/runs/c2-t1zq/run-cases.sh [OUT_DIR]   (default build/c2-t1zq/cases)
set -uo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
out="${1:-$root/build/c2-t1zq/cases}"
export ACHATES_NO_REBUILD=1
mkdir -p "$out"
while read -r case entry expect; do
  for compiler in ecj javac; do
    d="$out/$case-$compiler"
    bash "$root/docs/runs/c2-t1zq/repro.sh" "$root/docs/runs/c2-t1zq/cases/$case/t/X.java" "$entry" "$d" "$compiler" \
      > "$d.out" 2>&1
    log="$d/pkg/tvbuild.log"
    got=$(python3 -I - "$log" "$entry" <<'PY'
import re, sys
text = open(sys.argv[1]).read() if __import__("os").path.exists(sys.argv[1]) else ""
m = re.search(r"^error: Tv\.lean:\d+:\d+: achates_tv: " + re.escape(sys.argv[2]) + r": (.*?)\n(.*?)\n(in callee .*?\n)?", text, re.M)
if m:
    print(" / ".join(x.strip() for x in m.groups() if x))
elif "Building Tv" in text or "Built Tv" in text:
    print("ok" if re.search(r"Built Tv", text) else "Tv failed without an entry error")
else:
    print("no Tv build (see " + sys.argv[1] + ")")
PY
)
    case "$expect:$got" in ok:ok|fail:stuck*) verdict=as-expected ;; *) verdict=UNEXPECTED ;; esac
    printf '%s\t%s\t%s\t%s\n' "$case" "$compiler" "$verdict" "$got"
  done
done <<'CASES'
j1-loop-block t.X#m(I)I fail
j1-loop-block-backward t.X#m(ZI)I fail
j1-control-live-after t.X#m(ZI)I ok
j1-control-no-later-loop t.X#m(ZI)I ok
j1-control-plain-loop t.X#m(I)I ok
j2-recursive t.X#r(II)I fail
j2-control-one-join t.X#r(II)I ok
c-after-failing-callee t.X#m(I)I fail
c-control-after-passing-callee t.X#m(I)I ok
CASES
