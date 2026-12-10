#!/usr/bin/env bash
# n29/f41: run the reviewer's F41 reproducer (tests/fixtures/review/M5-mutdeep-f2/tools/domline2.sh) word for word, except that
# its one scratch directory is made beneath the scratch named here (the original makes /var/tmp/rv2-domline.XXXXXXXX). The copy's
# `here` names the review set's tools directory, so DomLine2.java is the reviewer's own file.
#   bash docs/notes/m5-mutdeep-f2-n29/f41/run-domline2.sh <new scratch beneath /var/tmp>    (from the worktree's root)
set -u
[ "$#" -eq 1 ] && [ -d "$1" ] || { echo "usage: run-domline2.sh <scratch>"; exit 2; }
S=$(realpath -e "$1"); CO=$(pwd -P); tools=$CO/tests/fixtures/review/M5-mutdeep-f2/tools
sed -e "s#^CO=\$(pwd -P); here=.*#CO=\$(pwd -P); here=$tools#" \
    -e "s#mktemp -d /var/tmp/rv2-domline.XXXXXXXX#mktemp -d $S/rv2-domline.XXXXXXXX#" \
    "$tools/domline2.sh" > "$S/domline2.copy.sh"
diff "$tools/domline2.sh" "$S/domline2.copy.sh" | sed -e "s#$S#<scratch>#g" -e "s#$CO#<checkout>#g"
nice -n 10 bash "$S/domline2.copy.sh"; x=$?
echo "domline2 exit: $x"
for f in "$S"/rv2-domline.*/out; do sed "s#$S#<scratch>#g" "$f"; done
exit "$x"
