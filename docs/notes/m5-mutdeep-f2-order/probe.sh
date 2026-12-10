#!/usr/bin/env bash
# The tenth note's probe (architect, 2026-10-14): PackPlanTest's stand-in text across JVMs, as-is and sorted.
# Usage: docs/notes/m5-mutdeep-f2-order/probe.sh  (from the worktree's root; scratch beneath /var/tmp)
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
java=/opt/java/openjdk/bin
scratch=$(mktemp -d /var/tmp/m5-f2-order.XXXXXX)
test_file=frontend/cli/src/test/java/achates/cli/PackPlanTest.java
echo "# main's helper, the lines the probe copies (main $(git rev-parse --short main), blob $(git rev-parse main:$test_file | cut -c1-12); HEAD's blob $(git rev-parse HEAD:$test_file | cut -c1-12))"
git show main:$test_file | sed -n '99p;102,111p'
for line in 'private static final String HEADER = "// achates-fixture\n// source: %s\n// feature: %s\n// compilers: javac\n// milestone: M1\n// verdict: ACCEPT\n// evidence: diff+monitor\n%s\n";' \
            'methods.forEach((m, body) -> src.append("    static int ").append(m).append("(int a) { return ").append(body).append("; }\n"));' \
            'fixture("spec", "spec", "F%02d".formatted(i), Map.of("inc", "a + " + i, "dbl", "a * 2"));'; do
  shown=$(printf '%s' "${line:0:60}" | sed 's/[[:space:]]*$//')
  if git show main:$test_file | grep -qF -- "$line"; then echo "copy-check ok: $shown"; else echo "copy-check FAILED: $shown"; exit 2; fi
done
"$java/javac" -d "$scratch" "$here/Probe.java"
run() { "$java/java" "$@" --add-opens java.base/java.util=ALL-UNNAMED -cp "$scratch" Probe "$mode"; }
for mode in as-is sorted; do
  echo "# $mode: 24 JVMs with the default class-data sharing, then 8 with -Xshare:off"
  for i in $(seq 24); do run; done > "$scratch/$mode.default"
  for i in $(seq 8); do run -Xshare:off; done > "$scratch/$mode.off"
  cat "$scratch/$mode.default" "$scratch/$mode.off" | cut -f2,3,6 | sort | uniq -c
  echo "# $mode: REVERSE and the salt's low bit, by F17's first method"
  cat "$scratch/$mode.default" "$scratch/$mode.off" | cut -f2,4,5 | sort | uniq -c
done
python3 -c "import shutil, sys; shutil.rmtree(sys.argv[1])" "$scratch" && echo "# scratch removed"
