#!/usr/bin/env bash
set -euo pipefail
out=docs/notes/c1-codecache-f1-data/class-load-check.txt
: > "$out"
for prefix in cold-fixtures cold-diff cold-near-miss fixture-test; do
  total=0; kotlin=0; parents=0
  for log in build/c1-codecache-f1/probe/"$prefix"-classes-*.log; do
    [[ -f "$log" ]] || continue
    total=$((total+1))
    if rg -q '\[class,load\] org.jetbrains.kotlin.cli.jvm.K2JVMCompiler source:' "$log"; then
      rg -q '\[class,load\] achates.fixture.KotlinCompileServer source:' "$log"
      kotlin=$((kotlin+1))
      rg '\[class,load\] (achates.fixture.KotlinCompileServer|org.jetbrains.kotlin.cli.jvm.K2JVMCompiler) source:' "$log" >> "$out"
    fi
    if rg -q '\[class,load\] (achates.cli.Main|achates.fixture.CompilersTest|achates.fixture.KotlinServerTest) source:' "$log"; then
      if rg -q '\[class,load\] org.jetbrains.kotlin.cli.jvm.K2JVMCompiler source:' "$log"; then echo "K2 in parent: $log"; exit 1; fi
      parents=$((parents+1))
    fi
  done
  [[ "$kotlin" -gt 0 && "$parents" -gt 0 ]]
  printf '%s logs=%d server-K2-logs=%d parent-logs-without-K2=%d\n' "$prefix" "$total" "$kotlin" "$parents" >> "$out"
done
cat "$out"
