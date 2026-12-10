#!/usr/bin/env bash
# The twenty-ninth note's F40 measurement (architect, 2026-10-16): which reader forms let the writer finish. `seq 1 3000000` into GNU grep
# (/usr/bin/grep) under pipefail, the first line matching, 20 runs each; counts the runs in which the writer died of SIGPIPE (141).
# GNU grep with its output on /dev/null drains its input after a match (an implementation choice, not a documented rule); `-c` reads to the
# end by what it prints. Only the last form is the repair's (Б1).
#   bash docs/notes/m5-mutdeep-f2-n29/f40-readers.sh > docs/notes/m5-mutdeep-f2-n29/f40-readers.out     (from the checkout; about 30 s)
set -u
for form in 'p | /usr/bin/grep -q 1' 'p | /usr/bin/grep -m1 1 > /dev/null' 'p | /usr/bin/grep 1 > /dev/null' 'p | /usr/bin/grep -c 1 > /dev/null' 'n=$(p | /usr/bin/grep -c 1)'; do
  n=0
  for i in $(seq 20); do
    s=$(bash -c "set -o pipefail; p() { seq 1 3000000; }; $form; echo \"\${PIPESTATUS[0]}\"" 2>/dev/null | tail -n 1)
    [ "$s" = 141 ] && n=$((n + 1))
  done
  echo "$form: the writer died in $n of 20"
done
