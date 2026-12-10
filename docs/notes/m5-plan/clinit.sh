#!/bin/bash
# For each class file with a <clinit>: its super class, its interfaces, and a classification of its <clinit> code against
# D2 and D3 of plan/M5-tasks.md ("Task 1: the design"). A measurement, not a check: it reads javap output only, does not test
# that a count push is in the same basic block, and takes switch targets as forward.
# Usage: clinit.sh $(find build/fixtures -name "*.class" -print0 | xargs -0 grep -l "<clinit>")   (docs/notes/m5-plan.md, section 2)
for f in "$@"; do
  cls=$(javap -v "$f" 2>/dev/null | sed -n 's/^  this_class: #[0-9]* *\/\/ //p')
  sup=$(javap -v "$f" 2>/dev/null | sed -n 's/^  super_class: #[0-9]* *\/\/ //p')
  nif=$(javap -v "$f" 2>/dev/null | sed -n 's/^  interfaces: \([0-9]*\),.*/\1/p')
  javap -c -p "$f" 2>/dev/null | awk -v cls="$cls" -v sup="$sup" -v nif="$nif" -v file="$f" '
    /^  static \{\};/ { inm=1; next }
    inm && /^  [^ ]/ && !/Code:/ { inm=0 }
    inm && /Exception table:/ { exc=1 }
    inm && /^ *[0-9]+: / {
      pc=$1; sub(":","",pc); op=$2; n++;
      ok=0
      if (op ~ /^(iconst_|lconst_|bipush|sipush|[il]load|[il]store|aload|astore|dup|dup_x1|dup_x2|dup2|dup2_x1|dup2_x2|pop|pop2|swap|return|arraylength|iinc)/) ok=1
      if (op ~ /^[il](add|sub|mul|div|rem|neg|shl|shr|ushr|and|or|xor)$/ || op ~ /^(i2l|l2i|i2b|i2c|i2s|lcmp)$/) ok=1
      if (op ~ /^[ilbcsza]aload$/ || op ~ /^[ilbcsza]astore$/) ok=1
      if (op == "newarray") { if ($0 ~ /float|double/) why["float-array"]++; else ok=1; alloc++ ; if (prevconst) ok=ok; else why["count-not-a-constant"]++ }
      if (op == "anewarray") { alloc++; if ($0 ~ /class "?\[/ && $0 !~ /\[L/ && $0 !~ /\[\[*[FD]/) ok=1; else why["anewarray-of-a-class"]++; if (!prevconst) why["count-not-a-constant"]++ }
      if (op == "multianewarray") { alloc++; if ($0 !~ /L[a-zA-Z]/ && $0 !~ /\[[FD]/) ok=1; else why["multianewarray-of-a-class"]++ }
      if (op ~ /^ldc/) { if ($0 ~ /\/\/ (int|long) /) ok=1; else { w=$0; sub(/.*\/\/ /,"",w); split(w,a," "); why["ldc-" a[1]]++ } }
      if (op == "putstatic" || op == "getstatic") { o=$0; sub(/.*Field /,"",o); split(o,a,"."); own=(a[1] !~ /:/ && index(o,".")>0) ? a[1] : cls; if (own == cls) ok=1; else why[op "-other-class"]++ }
      if (op ~ /^(if|goto)/) { t=$3; if (t+0 > pc+0) ok=1; else why["backward-branch"]++ }
      if (op ~ /switch/) { ok=1 }
      if (op ~ /^invoke/) { t=$0; sub(/.*Method /,"",t); sub(/.*InterfaceMethod /,"",t); why["call"]++; calls[t]++ }
      if (op == "new") { why["new"]++ }
      if (op == "aconst_null") { why["aconst_null"]++ }
      if (op == "athrow") { why["athrow"]++ }
      if (op == "checkcast" || op == "instanceof") { why[op]++ }
      if (!ok && !(op ~ /^invoke|^new$|^aconst_null|^athrow|^checkcast|^instanceof|^ldc|^getstatic|^putstatic|^if|^goto|^anewarray|^newarray|^multianewarray/)) why["other-op-" op]++
      prevconst = (op ~ /^(iconst_|bipush|sipush|ldc)/)
    }
    END {
      if (sup != "java/lang/Object") why["super-not-Object"]++
      if (exc) why["exception-handler"]++
      r=""; for (k in why) r = r k "=" why[k] " ";
      c=""; for (k in calls) c = c k "; ";
      printf "%s\t%s\tsuper=%s\tifaces=%s\tinsns=%d\tallocs=%d\t%s\t%s\n", (r=="" ? "PASS" : "FAIL"), file, sup, nif, n, alloc, r, c
    }'
done
