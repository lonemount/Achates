#!/usr/bin/env bash
# The twenty-ninth note's F40 measurement (architect, 2026-10-16): every function of HEAD's sourced gate, as mutation/gate-listing.sh
# sources it (a git archive of scripts/, `set --`, `. scripts/gate.sh`), with its body's size in bytes (`declare -f | tail -n +2`) and the
# byte offset of the first line that each of the listing's two rules matches (:17's runner pattern, :20's store pattern), and whether
# the body names `/usr/bin/timeout ` (:17's first test). A body of more than one write (4,096 bytes) that matches before its end is
# where an early reader can kill the writer.
#   bash docs/notes/m5-mutdeep-f2-n29/f40-sizes.sh > docs/notes/m5-mutdeep-f2-n29/f40-sizes.tsv     (from the checkout; seconds)
set -u
co=$PWD; S=$(mktemp -d /var/tmp/n29-f40s.XXXXXXXX)
git -C "$co" -c gc.auto=0 archive HEAD scripts | tar -xf - -C "$S"
cat > "$S/sizes.sh" <<'IN'
set --
. scripts/gate.sh || exit 2
printf 'function\tbytes\trunner-match-at\tstore-match-at\ttimeout\n'
while read -r _ _ f; do
  b=$(declare -f "$f" | /usr/bin/tail -n +2)
  r=$(printf '%s\n' "$b" | /usr/bin/grep -bE '(^|[;(])[[:space:]]*"\$@"([;[:space:]]|$)' | /usr/bin/sed -n '1s/:.*//p')
  s=$(printf '%s\n' "$b" | /usr/bin/grep -boE '\b(memo_dir|memo_path|memo_entry|cost_file)\b' | /usr/bin/sed -n '1s/:.*//p')
  t=$([[ "$b" == *'/usr/bin/timeout '* ]] && echo yes)
  printf '%s\t%s\t%s\t%s\t%s\n' "$f" "${#b}" "${r:--}" "${s:--}" "${t:--}"
done < <(declare -F)
IN
( cd "$S" && env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$S" TMPDIR="$S" ACHATES_CACHE="$S/store" ACHATES_NO_REBUILD=1 /usr/bin/bash sizes.sh )
python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)' "$S"
