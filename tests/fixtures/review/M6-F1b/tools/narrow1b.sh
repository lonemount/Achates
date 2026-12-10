#!/usr/bin/env bash
# narrow1b.sh <Funs.lean>: the lines of each function that bind or convert a narrow call result (docs/naming.md, "Calls"
# case 1 and 2), with the function's `def` name before them and the source-line comments cut. The probe's pins are this
# output, read line by line against the text (README, check 4).
awk '
  /^def / { name = $2; next }
  /^  *let b[0-9]+ ←|:= _root_\.Java\.of(Bool|Byte|Short|Char) b[0-9]+|^  *let _ ← _root_\.Jdk\./ {
    line = $0; sub(/  -- line [0-9]+$/, "", line); sub(/^ +/, "", line); print name ": " line
  }' "$1"
