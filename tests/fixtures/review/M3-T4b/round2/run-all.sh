#!/bin/bash
# runs the M3-T1c judge (IR) and the M3-T3b judge (manifest) over every newly active fixture, one JVM at a time
source "$(dirname "$0")/env.sh"
cd "$root"
run() {  # <judge> <compiler> <group> <files...>
  local j="$1" c="$2" g="$3"; shift 3
  [ $# -gt 0 ] || return 0
  local out="$here/o$j/$c/$g"; mkdir -p "$out"
  local s=$(date +%s)
  if [ "$c" = ecj ]; then COMPILER=ecj "judge$j" "$out" "$@" > "$out.log" 2>&1; else "judge$j" "$out" "$@" > "$out.log" 2>&1; fi
  printf '%s %s %s: exit %s, %s files, %ss, ok %s fail %s\n' "$j" "$c" "$g" "$?" "$#" "$(( $(date +%s) - s ))" "$(grep -c '^ok' "$out.log")" "$(grep -c '^FAIL' "$out.log")"
}
for d in ownership pitfall spec tricky; do
  for c in javac ecj; do run 1c $c java_$d tests/fixtures/java/$d/*.java; run 3b $c java_$d tests/fixtures/java/$d/*.java; done
  run 1c kotlinc kotlin_$d tests/fixtures/kotlin/$d/*.kt; run 3b kotlinc kotlin_$d tests/fixtures/kotlin/$d/*.kt
done
run 1c assembler java_spec tests/fixtures/java/spec/*.asm
for s in M3-T1a M3-T1c M3-T3a M3-T3b M3-T4b; do
  javas=(tests/fixtures/review/$s/*.java); asms=(tests/fixtures/review/$s/*.asm); kts=(tests/fixtures/review/$s/*.kt)
  [ -e "${javas[0]}" ] && for c in javac ecj; do run 1c $c review_$s "${javas[@]}"; run 3b $c review_$s "${javas[@]}"; done
  [ -e "${asms[0]}" ] && run 1c assembler review_$s "${asms[@]}"
  [ -e "${kts[0]}" ] && { run 1c kotlinc review_$s "${kts[@]}"; run 3b kotlinc review_$s "${kts[@]}"; }
done
