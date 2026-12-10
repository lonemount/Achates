#!/bin/bash
# round 2 of M3-T4b: the remaining 1c (lifter judge) steps of run-all.sh for the review sets, then the 3b judge per file under a timeout
source "$(dirname "$0")/env.sh"
cd "$root"
run() { local j="$1" c="$2" g="$3"; shift 3; [ $# -gt 0 ] || return 0
  local out="$here/o$j/$c/$g"; mkdir -p "$out"; local s=$(date +%s)
  if [ "$c" = ecj ]; then COMPILER=ecj "judge$j" "$out" "$@" > "$out.log" 2>&1; else "judge$j" "$out" "$@" > "$out.log" 2>&1; fi
  printf '%s %s %s: exit %s, %s files, %ss, ok %s fail %s\n' "$j" "$c" "$g" "$?" "$#" "$(( $(date +%s) - s ))" "$(grep -c '^ok' "$out.log")" "$(grep -c '^FAIL' "$out.log")"; }
for s in M3-T1a M3-T1c M3-T3a M3-T3b M3-T4b; do
  javas=(tests/fixtures/review/$s/*.java); asms=(tests/fixtures/review/$s/*.asm); kts=(tests/fixtures/review/$s/*.kt)
  [ -e "${javas[0]}" ] && for c in javac ecj; do [ -f "$here/o1c/$c/review_$s.log" ] && grep -q '^1c' /dev/null; run 1c $c review_$s "${javas[@]}"; done
  [ -e "${asms[0]}" ] && run 1c assembler review_$s "${asms[@]}"
  [ -e "${kts[0]}" ] && run 1c kotlinc review_$s "${kts[@]}"
done
# 3b per file, 60 s each
run1() { local c="$1" g="$2" f="$3"; local out="$here/o3b/$c/$g"; mkdir -p "$out"; local n; n="$(basename "$f")"; n="${n%.*}"
  if [ "$c" = ecj ]; then COMPILER=ecj timeout 60 java "${short[@]}" -Xmx1g -Dinputs=24 -cp "$here/kit3b:$cp" achates.lift.Judge "$out" "$f" > "$out/$n.log" 2>&1
  else timeout 60 java "${short[@]}" -Xmx1g -Dinputs=24 -cp "$here/kit3b:$cp" achates.lift.Judge "$out" "$f" > "$out/$n.log" 2>&1; fi
  [ $? = 124 ] && echo "TIMEOUT $n" >> "$out/$n.log"; }
for s in M3-T1a M3-T1c M3-T3a M3-T3b M3-T4b; do
  g=review_$s; k=0; t=$(date +%s)
  for f in tests/fixtures/review/$s/*.java; do [ -e "$f" ] || continue; for c in javac ecj; do run1 $c $g "$f"; k=$((k+1)); done; done
  for f in tests/fixtures/review/$s/*.kt; do [ -e "$f" ] || continue; run1 kotlinc $g "$f"; k=$((k+1)); done
  for c in javac ecj kotlinc; do [ -d "$here/o3b/$c/$g" ] && cat "$here/o3b/$c/$g"/*.log > "$here/o3b/$c/$g.log"; done
  echo "3b per file $g: $k runs, $(( $(date +%s) - t ))s, timeouts $(cat "$here"/o3b/*/$g.log 2>/dev/null | grep -c '^TIMEOUT')"
done
