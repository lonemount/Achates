#!/usr/bin/env bash
# Build every shrunk case and control of docs/runs/c2-t1zu/cases under ecj and javac and print each entry theorem's
# verdict against the expected one (C2-T1zu, class D). One Lean process at a time (docs/runs/c2-t1zq/repro.sh, which
# compiles with the fixture builder's flags, runs the stock extract --closure, check and lean, then tvbuild.py).
# Usage: bash docs/runs/c2-t1zu/run-cases.sh [OUT_DIR]   (default build/c2-t1zu/cases)
set -uo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
out="${1:-$root/build/c2-t1zu/cases}"
export ACHATES_NO_REBUILD=1
mkdir -p "$out"
bad=0
while IFS='|' read -r case entry expect; do
  for compiler in ecj javac; do
    d="$out/$case-$compiler"
    bash "$root/docs/runs/c2-t1zq/repro.sh" "$root/docs/runs/c2-t1zu/cases/$case/t/X.java" "$entry" "$d" "$compiler" \
      > "$d.out" 2>&1
    got=$(python3 -I - "$d/pkg/tvbuild.log" "$entry" <<'PY'
import os, re, sys
text = open(sys.argv[1]).read() if os.path.exists(sys.argv[1]) else ""
m = re.search(r"^error: Tv\.lean:\d+:\d+: achates_tv: " + re.escape(sys.argv[2]) + r": (.*?)\n(.*?)\n(in callee .*?\n)?",
              text, re.M)
if m:
    print(" / ".join(x.strip() for x in m.groups() if x))
elif "Building Tv" in text or "Built Tv" in text:
    print("ok" if re.search(r"Built Tv", text) else "Tv failed without an entry error")
else:
    print("no Tv build (see " + sys.argv[1] + ")")
PY
)
    if [ "$got" = "$expect" ]; then verdict=as-expected; else verdict=UNEXPECTED; bad=$((bad + 1)); fi
    printf '%s\t%s\t%s\t%s\n' "$case" "$compiler" "$verdict" "$got"
  done
done <<'CASES'
d-if|t.X#h(I)J|stuck at statement /body/3 (if), forward / model condition differs
d-if-int|t.X#h(I)I|stuck at statement /body/3 (if), forward / model condition differs
d-if-constant-dividend|t.X#h(I)I|stuck at statement /body/3 (if), forward / model condition differs
d-assign|t.X#h(I)I|stuck at statement /body/3 (assign), forward / assignment expression differs from the model binding
d-return|t.X#h(I)I|stuck at statement /body/3 (return), forward / completion differs from the model result
d-caller|t.X#m(I)J|stuck at statement /body/3 (if), forward / model condition differs / in callee t.X#h(I)J
control-same-local|t.X#h(I)I|ok
control-not-a-copy|t.X#h(I)I|ok
control-separate-statements|t.X#h(I)I|ok
control-locals-only|t.X#h(II)I|ok
control-conversion-only|t.X#h(IJ)J|ok
control-caller-after-repair|t.X#m(I)J|ok
CASES
echo "unexpected: $bad"
[ "$bad" = 0 ]
