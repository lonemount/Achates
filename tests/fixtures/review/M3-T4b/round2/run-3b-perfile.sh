#!/bin/bash
# the M3-T3b judge one file at a time (a kit model crash aborts a batch), only the newly active fixtures, -Xmx1g
source "$(dirname "$0")/env.sh"
cd "$root"
python3 - <<'PY' > "$here/new-files.lst"
import json
for c,n in json.load(open(__import__('os').path.join('tests/fixtures/review/M3-T4b/round2','pairs.json'))): print(c,n)
PY
run1() {  # <compiler> <group> <file>
  local c="$1" g="$2" f="$3"; local out="$here/o3b/$c/$g"; mkdir -p "$out"
  local n; n="$(basename "$f")"; n="${n%.*}"
  if [ "$c" = ecj ]; then COMPILER=ecj java "${short[@]}" -Xmx1g -Dinputs=24 -cp "$here/kit3b:$cp" achates.lift.Judge "$out" "$f" > "$out/$n.log" 2>&1
  else java "${short[@]}" -Xmx1g -Dinputs=24 -cp "$here/kit3b:$cp" achates.lift.Judge "$out" "$f" > "$out/$n.log" 2>&1; fi
}
for g in "$@"; do   # groups: java_pitfall java_spec java_tricky kotlin_pitfall kotlin_spec kotlin_tricky review_M3-T1a ...
  d="${g/_//}"; s=$(date +%s); k=0
  for ext in java kt; do
    for f in tests/fixtures/$d/*.$ext; do
      [ -e "$f" ] || continue
      n="$(basename "$f")"; n="${n%.*}"
      if [ "$ext" = java ]; then
        for c in javac ecj; do grep -qx "$c $d/$n" "$here/new-files.lst" && { run1 $c "$g" "$f"; k=$((k+1)); }; done
      else grep -qx "kotlinc $d/$n" "$here/new-files.lst" && { run1 kotlinc "$g" "$f"; k=$((k+1)); }; fi
    done
  done
  echo "$g: $k runs, $(( $(date +%s) - s ))s"
done
# one log per group and compiler, as cmp3b.py reads them
for c in javac ecj kotlinc; do for g in "$@"; do [ -d "$here/o3b/$c/$g" ] && cat "$here/o3b/$c/$g"/*.log > "$here/o3b/$c/$g.log" 2>/dev/null; done; done
