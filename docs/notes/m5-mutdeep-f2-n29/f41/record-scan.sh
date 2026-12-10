#!/usr/bin/env bash
# n29/f41: every compared pair of the builder's retained K (d) record (K-d-m5-f2-n24-K-first.MbmtvKfb), read for host state.
#   bash docs/notes/m5-mutdeep-f2-n29/f41/record-scan.sh     (from the worktree's root; reads only; about 2 s)
set -u
R=docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-n24-K-first.MbmtvKfb
cd "$R" || exit 2
echo "== base $(cat base), head $(cat head), exit $(cat exit)"
echo "== the lines that judge no result (KSteps.noJudgment), by K1's index in the record's stdout"
lines=$(awk -F'\t' '$1 ~ /^K1 line / { split($1,a," "); if ($2=="fixtures lint"||$2=="coverage"||$2=="licenses"||$2=="jdk-closure"||$2=="exit") print a[3] }' stdout)
for i in $lines; do
  suite=$(awk -F'\t' -v l="K1 line $i" '$1==l {print $2}' stdout)
  for s in stdout stderr; do
    for p in K2 K4; do
      if cmp -s "K1/line-$i/$s.masked" "$p/line-$i/$s.masked"; then r=equal; else r=DIFFER; fi
      printf '  line-%s (%s) %s.masked K1 vs %s: %s\n' "$i" "$suite" "$s" "$p" "$r"
    done
  done
  printf '    stderr.masked (%s line(s)): %s\n' "$(wc -l < "K1/line-$i/stderr.masked")" "$(head -c 300 "K1/line-$i/stderr.masked" | tr '\n' '|')"
  printf '    stdout.masked: %s line(s); numbers in it: %s\n' "$(wc -l < "K1/line-$i/stdout.masked")" "$(grep -oE '[0-9]+' "K1/line-$i/stdout.masked" | sort -u | tr '\n' ' ' | cut -c1-120)"
done
echo "== every masked stderr of K1/K2/K4 begins with the domain line:"
for p in K1 K2 K4; do printf '  %s: ' "$p"; head -qn1 $p/line-*/stderr.masked 2>/dev/null | sort | uniq -c | tr '\n' ' '; echo; done
echo "== rows of the result lines (KSteps.compareRows' Report), K1 vs K2/K4 by line index; K5a vs K5b/K5c"
for p in K2 K4; do n=0; d=0; for f in K1/line-*/rows; do i=$(basename "$(dirname "$f")"); [ -f "$p/$i/rows" ] || continue; n=$((n+1)); cmp -s "$f" "$p/$i/rows" || d=$((d+1)); done; echo "  K1 vs $p: $n rows files compared by index, $d differ"; done
for p in K5b K5c; do for i in 0 1 2 3; do [ -f "K5a/line-$i/rows" ] && [ -f "$p/line-$i/rows" ] && { cmp -s "K5a/line-$i/rows" "$p/line-$i/rows" && echo "  K5a vs $p line-$i rows: equal" || echo "  K5a vs $p line-$i rows: DIFFER"; }; done; done
echo "  K5a totals (timeouts/crashes are compared fields):"; grep -h '^total' K5a/line-*/rows | grep -i 'timeout' | sed 's/^/    /'
echo "== K4's normalized store differences (K4.differences): $(wc -l < K4.differences) entries"
echo "== K0 listings: A vs B rendered listing lines that differ (GateListing.same projects rows to names, GateListing.java:68)"
for f in A-*.listing; do g=B-${f#A-}; diff "$f" "$g" | grep '^[<>]' | sed 's/  */ /g' | sed "s/^/  ${f%.listing} vs B: /"; done
echo "== K0 dates: fresh names (a word or row name that differs between the two dates)"
grep -h '^K0 dates' stdout | sed 's/^/  /'
