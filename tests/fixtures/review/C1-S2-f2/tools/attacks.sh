#!/usr/bin/env bash
# A helper of run.sh (not a fixture): the keys proof's reading (scripts/gate.sh: keys_rows, keys_stale, keys_changed, keys_affected,
# keys_expect) on captured and altered reports. No CLI runs: the reports are captured/*.txt (today's CLI, Arith's differential and the
# conformance of iadd, isub and lxor: base into an empty store, sel again over it, fresh into a second empty store) and what
# tools/render.sh and the cases below make of them.
#   tools/attacks.sh <repo root> <out dir>      exit 0 when every check passes
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
root="$(cd "$1" && pwd)"; w="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
cap="$here/captured"
cd "$root" || exit 1
set --
unset ACHATES_IN_CONTAINER   # the library alone: no private Gradle home is set up for this shell
. scripts/gate.sh
set +o pipefail
. "$here/tools/m3-reading.sh"
bash "$here/tools/render.sh" "$cap" "$w/r" || { echo "   FAIL: tools/render.sh"; exit 1; }
fails=0
check() { if [ "$2" = 0 ]; then echo "   ok: $1"; else echo "   FAIL: $1"; fails=$((fails + 1)); fi; }

# refused <kind> <file>: keys_rows fails and its message names the report.
refused() { ! keys_rows "$2" "$1" > "$w/rows" 2> "$w/err" && grep -qF "keys reading: $2:" "$w/err"; }
# proof <kind> <sel report> <fresh report>: 0 when the new reading reads both and finds no kept result that differs (keys_stale).
proof() { : > "$w/p.out"; keys_rows "$2" "$1" > "$w/p.sel" 2> /dev/null && keys_rows "$3" "$1" > "$w/p.fresh" 2> /dev/null && keys_stale "$1" "$w/p.sel" "$w/p.fresh" > "$w/p.out" 2>&1; }
# proof_m3 <kind> <sel report> <fresh report>: the same with M3's reading (tools/m3-reading.sh).
proof_m3() { : > "$w/m.out"; keys_rows_m3 "$2" > "$w/m.sel" && keys_rows_m3 "$3" > "$w/m.fresh" && keys_stale_m3 "$1" "$w/m.sel" "$w/m.fresh" > "$w/m.out" 2>&1; }
# dput <report> <name> <field 1..8> <value>: the differential report with one column of one row changed, printed as Report.print does.
dput() {
  awk -v who="$2" -v k="$3" -v v="$4" '
    /^(pass|fail|error|not-modeled) / { line = $0; kept = sub(/ \(memoized\)$/, "", line); name = line; for (i = 1; i <= 8; i++) sub(/^[^ ]+ +/, "", name)
      if (name == who) { $k = v; printf "%-12s %7d %9d %8d %8d %9d %9d %9d  %s%s\n", $1, $2, $3, $4, $5, $6, $7, $8, name, kept ? " (memoized)" : ""; next } }
    { print }' "$1"
}
# cput <report> <operation> <field 2..9> <value>: the same for conformance (ConformanceCommand.report).
cput() {
  awk -v who="$2" -v k="$3" -v v="$4" '
    $1 == who && $2 ~ /^(pass|fail|error|not-modeled)$/ { kept = ($NF == "(memoized)"); $k = v
      printf "%-14s %-8s %9d %9d %8d %8d %9d %10d %10d %s\n", $1, $2, $3, $4, $5, $6, $7, $8, $9, kept ? "(memoized)" : ""; next }
    { print }' "$1"
}
crow() { printf '%-14s %-8s %9d %9d %8d %8d %9d %10d %10d %s\n' "$@"; }
drow() { printf '%-12s %7d %9d %8d %8d %9d %9d %9d  %s%s\n' "$@"; }
# insert <report> <awk condition> <text>: the text as a line before the first line that meets the condition.
insert() { awk -v t="$3" "!done && ($2) { print t; done = 1 } { print }" "$1"; }
# append_after <report> <awk condition> <text>: the text as a line after the first line that meets the condition.
append_after() { awk -v t="$3" "{ print } !done && ($2) { print t; done = 1 }" "$1"; }
A='spec.Arith#add(II)I (javac/java/spec/Arith)'

echo "== 1. today's reports: read by name, every kept result equal to the fresh run's (and M3's reading of the same is blind)"
for t in base sel fresh; do
  keys_rows "$cap/$t.diff.txt" diff > "$w/$t.diff" 2> "$w/err.$t.diff"; check "keys_rows reads $t.diff.txt" "$?"
  keys_rows "$cap/$t.conf.txt" conf > "$w/$t.conf" 2> "$w/err.$t.conf"; check "keys_rows reads $t.conf.txt" "$?"
done
[ "$(cut -f1 "$w/sel.diff" | sort | tr '\n' '|')" = "$(printf '%s\n' 'spec.Arith#'{add'(II)I',mul'(II)I',neg'(I)I',sub'(II)I'}' ('{ecj,javac}'/java/spec/Arith)' | sort | tr '\n' '|')" ]
check "the eight differential rows are named <method> (<unit>)" "$?"
[ "$(cut -f2 "$w/sel.diff" | sort -u)" = "pass 60 0 0 0 0" ] && [ "$(cut -f2 "$w/sel.conf" | sort -u)" = "pass 60 0 0 0 0" ]
check "the result is status, rows, mismatch, timeouts, not run, stop fail (no wall time)" "$?"
[ "$(keys_count "$w/sel.diff" kept)/$(keys_count "$w/fresh.diff" kept)/$(keys_count "$w/base.diff" kept)" = 8/0/0 ] && [ "$(keys_count "$w/sel.conf" kept)/$(keys_count "$w/fresh.conf" kept)" = 3/0 ]
check "sel keeps every result, base and fresh none" "$?"
proof diff "$cap/sel.diff.txt" "$cap/fresh.diff.txt"; check "differential: no kept result differs from the fresh run" "$?"
proof conf "$cap/sel.conf.txt" "$cap/fresh.conf.txt"; check "conformance: no kept result differs from the fresh run" "$?"
! proof_m3 diff "$cap/sel.diff.txt" "$cap/fresh.diff.txt" && grep -q '^STALE: 184 10: kept' "$w/m.out"
check "power: M3's reading of the same reports names rows by the wall times (STALE 184 10)" "$?"

echo "== 2. reports the reading must refuse (K1, K2), each naming the report"
# columns inserted, moved, renamed or removed
sed -e 's/^result  /result extra/' -e '/^pass /s/^pass   /pass 9 /' "$cap/sel.diff.txt" > "$w/x1"; refused diff "$w/x1"; check "differential: a column inserted first" "$?"
sed -e 's/  model ms  method/  model ms extra  method/' -e '/^pass /s/\(  spec\.\)/ 7\1/' "$cap/sel.diff.txt" > "$w/x2"; refused diff "$w/x2"; check "differential: a column inserted before the name" "$?"
sed -e 's/ stop fail / stop fail extra /' -e '/^pass /s/^\(pass \+[0-9]\+ \+[0-9]\+ \+[0-9]\+ \+[0-9]\+ \+[0-9]\+\)/\1 3/' "$cap/sel.diff.txt" > "$w/x3"; refused diff "$w/x3"; check "differential: a column inserted after stop fail" "$?"
sed -e 's/  not run stop fail    jvm ms/    jvm ms  not run stop fail/' "$cap/sel.diff.txt" > "$w/x4"; refused diff "$w/x4"; check "differential: jvm ms moved before not run (header)" "$?"
sed -e 's/stop fail/stopped  /' "$cap/sel.diff.txt" > "$w/x5"; refused diff "$w/x5"; check "differential: a column renamed" "$?"
refused diff "$w/r/m3.sel.diff.txt"; check "differential: the form before 804a84dc (no not run, no stop fail)" "$?"
sed -e 's/^operation      result/operation extra result/' -e '/^i/s/ pass / 5 pass /' "$cap/sel.conf.txt" > "$w/y1"; refused conf "$w/y1"; check "conformance: a column inserted after the name" "$?"
sed -e 's/model ms $/model ms extra /' -e '/^i/s/ (memoized)$/ 4 (memoized)/' "$cap/sel.conf.txt" > "$w/y2"; refused conf "$w/y2"; check "conformance: a column inserted last" "$?"
sed -e 's/rows  mismatch/mismatch  rows/' "$cap/sel.conf.txt" > "$w/y3"; refused conf "$w/y3"; check "conformance: two columns swapped (header)" "$?"
refused conf "$w/r/m3.sel.conf.txt"; check "conformance: the form before 804a84dc" "$?"
# names with blanks: conformance's name is one word; the differential's is the rest of the line, read whole
sed 's/^isub    /i sub   /' "$cap/sel.conf.txt" > "$w/y4"; refused conf "$w/y4"; check "conformance: a name with a blank" "$?"
B='spec.K#my test()V (kotlinc/java/spec/K)'
for t in sel fresh; do dput "$cap/$t.diff.txt" "$A" 1 pass | sed "s|spec.Arith#add(II)I (javac/java/spec/Arith)|$B|" > "$w/b.$t"; done
keys_rows "$w/b.sel" diff > "$w/b.rows" 2> /dev/null && grep -qF "$B"$'\tpass 60 0 0 0 0\tkept' "$w/b.rows" && proof diff "$w/b.sel" "$w/b.fresh"
check "differential: a name with blanks is read whole, and compares equal to itself" "$?"
dput "$w/b.fresh" "$B" 5 1 > "$w/b.fresh2"; ! proof diff "$w/b.sel" "$w/b.fresh2" && grep -q '1 kept result(s) differ' "$w/p.out"
check "differential: a name with blanks whose fresh row differs in not run is caught" "$?"
sed "s|my test()V|my  test()V|" "$w/b.fresh" > "$w/b.fresh3"; ! proof diff "$w/b.sel" "$w/b.fresh3"
check "differential: one blank against two in a name is two names" "$?"
# rows the totals line does not count
append_after "$cap/sel.diff.txt" '/^pass .*neg\(I\)I \(ecj/' "$(drow pass 60 0 0 0 0 9 9 'spec.Arith#div(II)I (ecj/java/spec/Arith)' ' (memoized)')" > "$w/c1"
refused diff "$w/c1"; check "differential: a ninth row in the table, the totals say eight" "$?"
sed 's/^8 method(s)/7 method(s)/' "$cap/fresh.diff.txt" > "$w/c2"; refused diff "$w/c2"; check "differential: the totals count one row less" "$?"
append_after "$cap/sel.conf.txt" '/^lxor /' "$(crow ineg pass 60 0 0 0 0 9 9 '(memoized)')" > "$w/c3"; refused conf "$w/c3"; check "conformance: a fourth row in the table, the totals say three" "$?"
# F1: a row of the table's own form outside the part between the header and the totals line is neither read nor refused
R1="$(drow pass 60 0 0 0 0 9 9 'spec.Arith#div(II)I (ecj/java/spec/Arith)' ' (memoized)')"
append_after "$cap/sel.diff.txt" '/ method\(s\) in /' "$R1" > "$w/f1a"; refused diff "$w/f1a"; check "F1 differential: a row right after the totals line" "$?"
printf '%s\n' "$R1" | cat "$cap/sel.diff.txt" - > "$w/f1b"; refused diff "$w/f1b"; check "F1 differential: a row after the last line" "$?"
append_after "$cap/sel.diff.txt" '/^diff, profile/' "$R1" > "$w/f1c"; refused diff "$w/f1c"; check "F1 differential: a row before the header" "$?"
R2="$(crow ineg pass 60 0 0 0 0 9 9 '(memoized)')"
append_after "$cap/sel.conf.txt" '/ operation\(s\) run, /' "$R2" > "$w/f1d"; refused conf "$w/f1d"; check "F1 conformance: a row right after the totals line" "$?"
append_after "$cap/sel.conf.txt" '/^conformance, profile/' "$R2" > "$w/f1e"; refused conf "$w/f1e"; check "F1 conformance: a row before the header" "$?"
# ... and so the comparison is looser than M3's on a conformance report that M3 read right: a kept result that differs, after the totals
append_after "$cap/fresh.conf.txt" '/ operation\(s\) run, /' "$(crow ineg fail 60 4 0 0 0 9 9 '')" > "$w/f1f"
proof_m3 conf "$w/f1d" "$w/f1f"; m3=$?
! proof conf "$w/f1d" "$w/f1f"; check "F1 conformance: kept ineg [pass 60 0 0 0 0] after the totals, fresh [fail 60 4 ...]: M3's reading refuses (exit $m3), so must the new" "$?"
# the per-unit table
refused diff "$w/r/unit.diff.txt"; check "differential: the per-unit table (401 methods)" "$?"
# a (memoized) row in a fresh run: the report itself is well formed when the totals count it; the proof must still fail
dput "$cap/fresh.diff.txt" "$A" 1 pass | sed -e "/(II)I (javac\/java\/spec\/Arith)$/{/#add/s/\$/ (memoized)/}" -e 's/; 0 memoized$/; 1 memoized/' > "$w/m1"
keys_rows "$w/m1" diff > /dev/null 2>&1 && ! proof diff "$cap/sel.diff.txt" "$w/m1" && grep -q 'fresh run kept a result' "$w/p.out"
check "differential: a (memoized) row in the fresh run fails the proof" "$?"
keys_rows "$w/m1" diff > "$w/m1.rows" 2> /dev/null; ! keys_expect diff all "$w/m1.rows" > /dev/null; check "differential: ... and keys_expect all (the fresh run of K6) refuses it" "$?"
sed -e "/^iadd /s/ \$/ (memoized)/" "$cap/fresh.conf.txt" > "$w/m2"; ! proof conf "$cap/sel.conf.txt" "$w/m2" && grep -q 'fresh run kept a result' "$w/p.out"
check "conformance: a (memoized) row in the fresh run fails the proof" "$?"
sed -e "/#add(II)I (javac/s/\$/ (memoized)/" "$cap/fresh.diff.txt" > "$w/m3"; refused diff "$w/m3"; check "differential: a (memoized) row the totals do not count as memoized" "$?"
# stderr lines inside the table (Report.print and ConformanceCommand.report's err lines, the Lake output the proof's runs print)
n=0; k=0
while IFS= read -r line; do
  n=$((n + 1)); insert "$cap/fresh.diff.txt" '/#neg\(I\)I \(javac/' "$line" > "$w/e.$n"; refused diff "$w/e.$n" && k=$((k + 1))
done <<'EOF'
  spec.Arith#add(II)I (javac/java/spec/Arith) row 4 mismatch: {"v":"achates-value/0.1","args":[2,3]}
    jvm:   {"v":"achates-value/0.1","ok":5,"post":[]}
    model: {"v":"achates-value/0.1","ok":-1,"post":[]}
  spec.Arith#add(II)I (javac/java/spec/Arith): 60 mismatch(es) in all
  spec.Arith#add(II)I (javac/java/spec/Arith): 1 JVM timeout(s), 0 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
  spec.Arith#add(II)I (javac/java/spec/Arith): 2 input(s) where both diverge (the JVM timed out, the model says div): to investigate
  spec.Arith#add(II)I (javac/java/spec/Arith): 3 model row(s) not run; batch stopped after 5 failure(s)
spec.Arith#add(II)I (javac/java/spec/Arith): not modeled: the registry lacks it
spec.Arith#add(II)I (javac/java/spec/Arith): error: lake build failed
error: Funs.lean:32:7: Unknown identifier `_root_.Java.imul`
error: build failed

pass              60         0        0        0         0       185         5
EOF
[ "$k" = "$n" ]; check "differential: each of $n stderr and stray lines inside the table refused ($k)" "$?"
n=0; k=0
while IFS= read -r line; do
  n=$((n + 1)); insert "$cap/fresh.conf.txt" '/^lxor /' "$line" > "$w/g.$n"; refused conf "$w/g.$n" && k=$((k + 1))
done <<'EOF'
  isub row 8 mismatch: {"v":"achates-value/0.1","args":[0,1]}
    jvm:   {"v":"achates-value/0.1","ok":-1,"post":[]}
  isub: 1 JVM timeout(s), 0 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
  isub: 0 JVM row(s) not run, 4 model row(s) not run; failures at cap stops: 0 JVM, 5 model
isub: the runner crashed
value-vectors: lake build conformance failed (exit 1):
no case file yet (1): ineg

isub           pass            60         0        0        0         0        299
EOF
[ "$k" = "$n" ]; check "conformance: each of $n stderr and stray lines inside the table refused ($k)" "$?"
# build report lines of another form (scripts/build-generated.sh writes "hit|built|failed <package dir>")
P=/s/keys/pk-1/fixture/javac/spec/Arith
n=0; k=0
for line in "cached $P" "HIT $P" "Built $P" "fail $P" "hit" "hit $P extra" "hit  $P" " hit $P" "hit $P " $'hit\t'"$P" "hit a/spec/Arith" "" "built $P (memoized)"; do
  n=$((n + 1)); printf '%s\n' "built /s/keys/pk-1/fixture/ecj/spec/Arith" "$line" > "$w/h.$n"; refused build "$w/h.$n" && k=$((k + 1))
done
[ "$k" = "$n" ]; check "build: each of $n lines of another verb or form refused ($k)" "$?"
# the frame of the table
sed '/^result /p' "$cap/sel.diff.txt" > "$w/t1"; refused diff "$w/t1"; check "differential: the header twice" "$?"
sed '/ method(s) in /p' "$cap/sel.diff.txt" > "$w/t2"; refused diff "$w/t2"; check "differential: the totals line twice" "$?"
sed '/ method(s) in /d' "$cap/sel.diff.txt" > "$w/t3"; refused diff "$w/t3"; check "differential: no totals line (a run cut short)" "$?"
sed '/^result /d' "$cap/sel.diff.txt" > "$w/t4"; refused diff "$w/t4"; check "differential: no header" "$?"
: > "$w/t5"; refused diff "$w/t5" && refused conf "$w/t5"; check "an empty report" "$?"
printf 'diff: no judged ACCEPT method to compare, and no generated program\n' > "$w/t6"; refused diff "$w/t6"; check "differential: the run that compared nothing" "$?"
{ sed -n '1p;/ method(s) in /p' "$cap/sel.diff.txt"; sed -n '2,10p' "$cap/sel.diff.txt"; } > "$w/t7"; refused diff "$w/t7"; check "differential: the totals line before the header" "$?"
sed 's/^iadd           pass /iadd           skip /' "$cap/sel.conf.txt" > "$w/t8"; refused conf "$w/t8"; check "conformance: a status the reading does not know" "$?"
dput "$cap/sel.diff.txt" "$A" 1 PASS > "$w/t9"; refused diff "$w/t9"; check "differential: a status in capitals" "$?"
sed 's/^\(isub  *pass  *\)60/\1-1/' "$cap/sel.conf.txt" > "$w/t10"; refused conf "$w/t10"; check "conformance: a negative count" "$?"
sed "/#sub(II)I (ecj/s|sub(II)I (ecj|add(II)I (ecj|" "$cap/sel.diff.txt" > "$w/t11"; refused diff "$w/t11"; check "differential: a name twice" "$?"
sed 's/^isub /iadd /' "$cap/sel.conf.txt" > "$w/t12"; refused conf "$w/t12"; check "conformance: a name twice" "$?"
sed 's/; 8 memoized$/; 7 memoized/' "$cap/sel.diff.txt" > "$w/t13"; refused diff "$w/t13"; check "differential: kept rows unlike the totals' memoized" "$?"
sed "/#mul(II)I (ecj/s/\$/ x/" "$cap/sel.diff.txt" > "$w/t14"; refused diff "$w/t14"; check "differential: text after (memoized)" "$?"
sed "/#mul(II)I (ecj/s/ (memoized)\$/ (memoized)(memoized)/" "$cap/sel.diff.txt" > "$w/t15"; refused diff "$w/t15"; check "differential: a second marker" "$?"

echo "== 3. what is compared (K3, K4, K5)"
k=1; for col in status rows mismatch timeouts 'not run' 'stop fail'; do
  v=1; [ "$k" = 1 ] && v=fail; [ "$k" = 2 ] && v=61
  dput "$cap/fresh.diff.txt" "$A" "$k" "$v" > "$w/k.$k"; ! proof diff "$cap/sel.diff.txt" "$w/k.$k" && { grep -q '1 kept result(s) differ' "$w/p.out" || [ ! -s "$w/p.out" ]; }
  check "differential: a kept result whose fresh $col differs is caught" "$?"
  cput "$cap/fresh.conf.txt" isub $((k + 1)) "$v" > "$w/q.$k"; ! proof conf "$cap/sel.conf.txt" "$w/q.$k" && { grep -q '1 kept result(s) differ' "$w/p.out" || [ ! -s "$w/p.out" ]; }
  check "conformance: a kept result whose fresh $col differs is caught" "$?"
  k=$((k + 1))
done
dput "$cap/fresh.diff.txt" "$A" 7 9999 | dput /dev/stdin "$A" 8 8888 > "$w/k.7"; proof diff "$cap/sel.diff.txt" "$w/k.7"; check "differential: only the two wall times differ: equal" "$?"
cput "$cap/fresh.conf.txt" isub 8 9999 | cput /dev/stdin isub 9 8888 > "$w/q.7"; proof conf "$cap/sel.conf.txt" "$w/q.7"; check "conformance: only the two wall times differ: equal" "$?"
sed -e "/#neg(I)I (ecj/d" -e 's/^8 method(s) in 2 unit(s): 8 pass\(.*\) 480 row(s)/7 method(s) in 2 unit(s): 7 pass\1 420 row(s)/' "$cap/fresh.diff.txt" > "$w/n1"
keys_rows "$w/n1" diff > /dev/null 2>&1 && ! proof diff "$cap/sel.diff.txt" "$w/n1" && grep -q 'kept, and absent' "$w/p.out"; check "a kept name absent from a well-formed fresh report" "$?"
append_after "$cap/fresh.diff.txt" '/#neg\(I\)I \(ecj/' "$(drow pass 60 0 0 0 0 9 9 'spec.Arith#div(II)I (ecj/java/spec/Arith)' '')" | sed 's/^8 method(s) in 2 unit(s): 8 pass\(.*\) 480 row(s)/9 method(s) in 2 unit(s): 9 pass\1 540 row(s)/' > "$w/n2"
keys_rows "$w/n2" diff > /dev/null 2>&1 && ! proof diff "$cap/sel.diff.txt" "$w/n2" && grep -q 'fresh only' "$w/p.out"; check "a fresh name absent from the selection" "$?"
sed -e "/#neg(I)I (ecj/s/ (memoized)\$//" -e 's/; 8 memoized$/; 7 memoized/' "$cap/sel.diff.txt" > "$w/n3"
keys_rows "$w/n3" diff > /dev/null 2>&1 && ! proof diff "$w/n3" "$w/n1" && grep -q 'selection only' "$w/p.out"; check "a selection name that ran, absent from the fresh run" "$?"
keys_rows "$cap/base.diff.txt" diff > "$w/kc.base" 2> /dev/null; keys_rows "$w/k.4" diff > "$w/kc.fresh" 2> /dev/null
[ "$(keys_changed "$w/kc.base" "$w/kc.fresh" 2> /dev/null)" = 1 ]; check "keys_changed counts the one changed result" "$?"
keys_rows "$w/n1" diff > "$w/kc.fresh1" 2> /dev/null; ! keys_changed "$w/kc.base" "$w/kc.fresh1" > /dev/null 2>&1; check "keys_changed: a base name absent from the fresh run fails" "$?"
keys_rows "$w/n2" diff > "$w/kc.fresh2" 2> /dev/null; ! keys_changed "$w/kc.base" "$w/kc.fresh2" > /dev/null 2>&1; check "keys_changed: a fresh name absent from the base fails" "$?"
printf '%s\n' 'spec.Arith#add(II)I' > "$w/l1"; ! keys_affected "$w/l1" "$w/sel.diff" > "$w/a.out" && grep -q 'STALE (achates affected' "$w/a.out"; check "affected: a listed method whose rows were kept fails" "$?"
keys_rows "$w/n3" diff > "$w/sel.n3" 2> /dev/null; printf '%s\n' 'spec.Arith#neg(I)I' > "$w/l2"; ! keys_affected "$w/l2" "$w/sel.n3" > /dev/null; check "affected: a listed method with one row kept and one run fails" "$?"
printf '%s\n' 'spec.Arith#div(II)I' > "$w/l3"; ! keys_affected "$w/l3" "$w/sel.diff" > "$w/a.out" && grep -q 'no row of the selection' "$w/a.out"; check "affected: a listed method that names no row fails" "$?"
keys_rows "$w/b.sel" diff > "$w/sel.b" 2> /dev/null; sed -i "s/\tkept\$/\trun/" "$w/sel.b"; printf '%s\n' 'spec.K#my test()V' > "$w/l4"; keys_affected "$w/l4" "$w/sel.b" > "$w/a.out" && grep -q '1 named rows' "$w/a.out"
check "affected: a name with a blank, run: matched" "$?"
printf 'hit /s/keys/pk-2/fixture/javac/spec/Arith\nbuilt /s/keys/pk-2/fixture/ecj/spec/Arith\n' > "$w/bs"; printf 'failed /s/keys/pk-3/fixture/javac/spec/Arith\nbuilt /s/keys/pk-3/fixture/ecj/spec/Arith\n' > "$w/bf"
keys_rows "$w/bs" build > "$w/bs.r" && keys_rows "$w/bf" build > "$w/bf.r" && ! keys_stale build "$w/bs.r" "$w/bf.r" > /dev/null; check "build: a package kept (hit) that fails in the fresh run" "$?"
sed 's/^failed /built /' "$w/bf" > "$w/bf2"; keys_rows "$w/bf2" build > "$w/bf2.r" && keys_stale build "$w/bs.r" "$w/bf2.r" > /dev/null; check "build: kept, built again in the fresh run: equal" "$?"
head -n 1 "$w/bf2" > "$w/bf3"; keys_rows "$w/bf3" build > "$w/bf3.r" && ! keys_stale build "$w/bs.r" "$w/bf3.r" > /dev/null; check "build: a package of the selection absent from the fresh run" "$?"

echo "== 4. not looser than M3's reading on conformance reports (which M3 read right): wherever M3's comparison fails, the new one fails"
# Every alteration of today's sel/fresh conformance pair below; a variant where M3's proof fails and the new one passes is a violation.
v=0; viol=0; : > "$w/violations"
variant() {   # variant <label> <sel> <fresh>
  v=$((v + 1)); proof_m3 conf "$2" "$3"; local m=$?; proof conf "$2" "$3"; local n=$?
  if [ "$m" != 0 ] && [ "$n" = 0 ]; then viol=$((viol + 1)); echo "     $1" >> "$w/violations"; fi
}
S="$cap/sel.conf.txt"; F="$cap/fresh.conf.txt"
for op in iadd isub lxor; do
  for f in 2 3 4 5 6 7 8 9; do
    val=7; [ "$f" = 2 ] && val=fail
    cput "$F" "$op" "$f" "$val" > "$w/v.$op.$f"; variant "fresh $op field $f = $val" "$S" "$w/v.$op.$f"
    cput "$S" "$op" "$f" "$val" > "$w/u.$op.$f"; variant "sel $op field $f = $val" "$w/u.$op.$f" "$F"
  done
  sed "/^$op /d" "$F" | sed 's/^3 operation(s) run/2 operation(s) run/' > "$w/d.$op"; variant "fresh without $op" "$S" "$w/d.$op"
  sed "/^$op /d" "$F" > "$w/e.$op"; variant "fresh without $op, totals 3" "$S" "$w/e.$op"
  sed "/^$op /s/(memoized)\$//" "$S" > "$w/s.$op"; variant "sel runs $op" "$w/s.$op" "$w/d.$op"
  sed "/^$op /p" "$F" > "$w/p.$op"; cput "$w/p.$op" "$op" 3 1 > "$w/pp.$op"; variant "fresh $op twice, one differs" "$S" "$w/pp.$op"
  for where in '/ operation\(s\) run, /' '/^conformance, profile/' '/ JVM timeout\(s\), /'; do
    append_after "$S" "$where" "$(crow "$op" pass 60 0 0 0 0 9 9 '(memoized)')" > "$w/o.s"
    append_after "$F" "$where" "$(crow "$op" fail 60 4 0 0 0 9 9 '')" > "$w/o.f"
    variant "both: $op again after $where, kept pass / fresh fail" "$w/o.s" "$w/o.f"
    append_after "$S" "$where" "$(crow ineg pass 60 0 0 0 0 9 9 '(memoized)')" > "$w/o.s2"
    append_after "$F" "$where" "$(crow ineg fail 60 4 0 0 0 9 9 '')" > "$w/o.f2"
    variant "both: ineg after $where, kept pass / fresh fail" "$w/o.s2" "$w/o.f2"
  done
done
sed 's/^\(lxor .*\) $/\1/;/^lxor /s/$/ trailing/' "$F" > "$w/z1"; variant "fresh lxor with text after its columns" "$S" "$w/z1"
cat "$S" > "$w/z3"; cput "$F" lxor 2 error > "$w/z4"; variant "fresh lxor error" "$w/z3" "$w/z4"
[ "$viol" = 0 ]; check "$v variants: $viol where M3's reading refuses and the new reading passes" "$?"
[ "$viol" = 0 ] || cat "$w/violations"
# and on the differential in the form M3 read right (before 804a84dc) the new reading passes nothing: it refuses the form
k=0; n=0
for f in "$w/r/m3.sel.diff.txt" "$w/r/m3.fresh.diff.txt" "$w/r/m3.base.diff.txt"; do n=$((n + 1)); refused diff "$f" && k=$((k + 1)); done
[ "$k" = "$n" ]; check "the differential's M3 form: refused ($k of $n), so never passed where M3's would fail" "$?"

echo "== 5. F2: the gate step's key (K6) moves with every function the step runs"
# The step's BG_TREE is the line(s) before its q_add in tier_gate. It is evaluated on scripts/ copied as they are, and on copies in which
# one function the step calls (keys_reading and what it calls, transitively, among the functions gate.sh defines) has one more no-op
# command at its last definition in gate.sh, the one bash runs (checked: the definition the step runs holds the plant): the key must
# differ. install_key is held fixed, as on a gate where the CLI did not change. The rule is the property's, not the builder's: a
# function the step runs that is defined outside the text the key holds, or defined twice, fails here.
mkdir -p "$w/k6/orig/scripts"
cp scripts/gate.sh scripts/gate-budget.sh scripts/gradle-env.sh scripts/memo.sh scripts/review-reads.sh scripts/review-loaded.sh "$w/k6/orig/scripts/"
k6_expr() {   # the BG_TREE assignment of the step, from the text of tier_gate
  awk '/q_add "keys: the proof.s reading of the reports"/ { if (prev ~ /\\$/) { sub(/[ \t]*\\$/, "", prev); print prev } else print $0; exit } { prev = $0 }' "$1" \
    | sed -n 's/^[[:space:]]*\(BG_TREE=.*\)$/\1/p' | sed 's/[[:space:]]*q_add .*$//'
}
k6_key() {    # k6_key <copy root>: the step's key there
  ( cd "$1" && set -- && unset ACHATES_IN_CONTAINER && . scripts/gate.sh > /dev/null 2>&1; install_key() { echo fixed-install; }
    expr="$(k6_expr scripts/gate.sh)"; [ -n "$expr" ] || exit 3; eval "$expr"; printf '%s\n' "$BG_TREE" )
}
clean_bash() {   # clean_bash <copy root> <script>: the script in a clean shell that has sourced the copy's gate.sh (none of this file's functions)
  ( cd "$1" && env -u ACHATES_IN_CONTAINER bash --noprofile --norc -c "set --; . scripts/gate.sh > /dev/null 2>&1; $2" )
}
callees() {   # callees <copy root>: the functions keys_reading runs, transitively, among those the scripts define
  clean_bash "$1" 'declare -A seen=(); queue=(keys_reading); defined=" $(compgen -A function | tr "\n" " ") "
    while [ "${#queue[@]}" -gt 0 ]; do f="${queue[0]}"; queue=("${queue[@]:1}"); [ -z "${seen[$f]:-}" ] || continue; seen[$f]=1; echo "$f"
      for g in $(declare -f "$f" | sed 1d | grep -oE "[A-Za-z_][A-Za-z0-9_]*" | sort -u); do [[ "$defined" == *" $g "* ]] && queue+=("$g"); done
    done'
}
k6_closure() {   # k6_closure <copy root> <label>: each function the step runs there, changed by one no-op command, moves the key
  local c="$1" f n base
  base="$(k6_key "$c")"; [ -n "$base" ]; check "$2: the step's key evaluates on a copy ($base)" "$?"
  for f in $(callees "$c"); do
    rm -rf "${w:?}/k6/x"; cp -a "$c" "$w/k6/x"
    n="$(grep -nE "^$f\(\) [{(]( |\$)" "$w/k6/x/scripts/gate.sh" | tail -n 1 | cut -d: -f1)"
    [ -z "$n" ] || sed -E -i "${n}s/^($f\(\) [{(])( |\$)/\1 : planted;\2/" "$w/k6/x/scripts/gate.sh"
    if [ -z "$n" ] || ! clean_bash "$w/k6/x" "declare -f $f" | grep -q ': planted'; then check "$2: $f: the plant reaches the definition the step runs" 1; continue; fi
    [ "$(k6_key "$w/k6/x")" != "$base" ]; check "$2: $f changed (one no-op command): the step's key moves" "$?"
  done
}
k6_closure "$w/k6/orig" "the branch"

echo "== 6. F1 (round 2): every line of stdout is accounted for: one line added anywhere is refused, naming the report (outside the table, the line)"
# Probes: lines of every form the two printers write (stdout and stderr, both kinds, the per-unit table, the forms before 804a84dc,
# conformance's other modes), near forms of the title and of the second totals line, a build line. Each one is put at every place of
# four captured reports (before the first line, between any two, after the last). Inside the table a refusal may be K2's count;
# before the header or after the totals line the refusal must quote the line.
pr="$w/probes"
{
  drow pass 60 0 0 0 0 9 9 'spec.Arith#div(II)I (ecj/java/spec/Arith)' ' (memoized)'
  drow pass 60 0 0 0 0 9 9 "$A" ''
  drow fail 60 4 0 0 0 9 9 "$A" ' (memoized)'
  crow ineg pass 60 0 0 0 0 9 9 '(memoized)'
  crow isub fail 60 4 0 0 0 9 9 ''
  echo 'diff, profile smoke'; echo 'conformance, profile smoke'
  sed -n 2p "$cap/sel.diff.txt"; sed -n 2p "$cap/sel.conf.txt"
  grep ' method(s) in ' "$cap/sel.diff.txt"; grep ' operation(s) run, ' "$cap/sel.conf.txt"
  tail -n 1 "$cap/sel.diff.txt"; tail -n 1 "$cap/sel.conf.txt"
  echo ''; echo ' '
  echo 'diff, profile smoke '; echo 'Diff, profile smoke'; echo 'diff, profile '; echo 'diff, profile smoke.x'; echo 'diff,  profile smoke'
  echo 'conformance, profile smoke extra'
  sed -n '2,3p' "$w/r/m3.sel.diff.txt"; sed -n '2,3p' "$w/r/m3.sel.conf.txt"; sed -n '2,4p' "$w/r/unit.diff.txt"
  echo 'no case file yet (1): ineg'
  echo '  spec.Arith#add(II)I (javac/java/spec/Arith): 60 mismatch(es) in all'
  echo 'spec.Arith#add(II)I (javac/java/spec/Arith): error: lake build failed'
  echo 'isub: the runner crashed'
  echo '  isub: 0 JVM row(s) not run, 4 model row(s) not run; failures at cap stops: 0 JVM, 5 model'
  echo 'pass              60         0        0        0         0       185         5'
  tail -n 1 "$cap/sel.diff.txt" | sed 's/, /,  /'
  tail -n 1 "$cap/sel.conf.txt" | sed 's/ stopped batches$/ stopped batches./'
  grep ' method(s) in ' "$cap/sel.diff.txt" | sed 's/ /  /g'
  echo 'conformance --affected since HEAD: 1 of 125 operation(s): iadd'
  echo '3 case file(s), 3 valid, 0 error(s)'
  printf 'pass\t60\t0\t0\t0\t0\t9\t9\tspec.Arith#div(II)I (ecj/java/spec/Arith)\n'
  echo "  $(crow ineg pass 60 0 0 0 0 9 9 '')"
  echo 'hit /s/keys/pk-2/javac/java/spec/Arith'
} > "$pr"
# refused_q <kind> <file> <line|->: refused (as refused above, without a fork for the checks); with a line, the message quotes it
refused_q() {
  local e=""; keys_rows "$2" "$1" > /dev/null 2> "$w/err" && return 1
  IFS= read -r -d '' e < "$w/err"; [[ "$e" == *"keys reading: $2:"* ]] || return 1
  [ "$3" = - ] || [[ "$e" == *"[$3]"* ]]
}
# spread <file> <out prefix> <line>: <out prefix>.<p> is the file with the line added after its p-th line, p = 0 .. its length
spread() { X="$3" awk -v out="$2" '{ l[NR] = $0 } END { for (p = 0; p <= NR; p++) { f = out "." p; for (j = 1; j <= NR; j++) { if (j == p + 1) print ENVIRON["X"] > f; print l[j] > f }
  if (p == NR) print ENVIRON["X"] > f; close(f) } }' "$1"; }
bad=0; tried=0; np="$(wc -l < "$pr")"; : > "$w/sweep.bad"
for rep in sel.diff fresh.diff sel.conf fresh.conf; do
  kind="${rep#*.}"; R="$cap/$rep.txt"; N="$(wc -l < "$R")"
  h="$(grep -nE '^(result|operation) ' "$R" | head -n 1 | cut -d: -f1)"; t="$(grep -nE ' method\(s\) in | operation\(s\) run, ' "$R" | head -n 1 | cut -d: -f1)"
  i=0
  while IFS= read -r probe; do
    i=$((i + 1)); spread "$R" "$w/ins.$i" "$probe"
    for ((p = 0; p <= N; p++)); do
      tried=$((tried + 1))
      q=-; { [ "$p" -lt "$h" ] || [ "$p" -ge "$t" ]; } && q="$probe"
      refused_q "$kind" "$w/ins.$i.$p" "$q" || { bad=$((bad + 1)); echo "     $rep, after line $p: read, or refused without quoting [$probe]" >> "$w/sweep.bad"; }
    done
  done < "$pr"
done
[ "$bad" = 0 ]; check "$tried one-line additions ($np probes, every place of sel and fresh of both kinds): $bad read or unquoted" "$?"
[ "$bad" = 0 ] || head -n 20 "$w/sweep.bad"
# the build report: the same probes at every place of a report of the proof's eight packages (<out>/<compiler>/java/<dir>/<class>)
PKGS=({javac,ecj}/java/{spec/Arith,spec/CallChain,pitfall/PitShiftMaskInt,pitfall/PitSubOverflowInt})
printf 'hit /s/keys/pk-2/%s\n' "${PKGS[@]}" > "$w/b6"
bad=0; tried=0; i=0
while IFS= read -r probe; do
  i=$((i + 1)); spread "$w/b6" "$w/bins.$i" "$probe"
  for ((p = 0; p <= ${#PKGS[@]}; p++)); do tried=$((tried + 1)); refused_q build "$w/bins.$i.$p" "$probe" || { bad=$((bad + 1)); echo "     build, after line $p: [$probe]"; }; done
done < "$pr"
[ "$bad" = 0 ]; check "build: $tried one-line additions, each refused and quoted ($bad not)" "$?"
# one line removed: only the title or the second totals line may go, and then the rows read are the same; any other removal is refused
bad=0; tried=0
for rep in sel.diff fresh.diff sel.conf fresh.conf; do
  kind="${rep#*.}"; R="$cap/$rep.txt"; N="$(wc -l < "$R")"; keys_rows "$R" "$kind" > "$w/del.full" 2> /dev/null
  for ((j = 1; j <= N; j++)); do
    tried=$((tried + 1)); line="$(sed -n "${j}p" "$R")"; sed "${j}d" "$R" > "$w/del"
    case "$line" in
      'diff, profile '*|'conformance, profile '*|*' JVM timeout(s), '*) { keys_rows "$w/del" "$kind" > "$w/del.rows" 2> /dev/null && cmp -s "$w/del.rows" "$w/del.full"; } || { bad=$((bad + 1)); echo "     $rep: without [$line]: not read as before"; } ;;
      *) refused "$kind" "$w/del" || { bad=$((bad + 1)); echo "     $rep: without [$line]: read"; } ;;
    esac
  done
done
[ "$bad" = 0 ]; check "$tried one-line removals: the title or the second totals line leaves the rows as they were, any other is refused ($bad not)" "$?"
# the title and the second totals line in another place
for rep in sel.diff sel.conf; do
  kind="${rep#*.}"; R="$cap/$rep.txt"
  sed '1{h;d};2G' "$R" > "$w/mv1"; refused "$kind" "$w/mv1"; check "$kind: the title after the header" "$?"
  sed '1{h;d};$G' "$R" > "$w/mv2"; refused "$kind" "$w/mv2"; check "$kind: the title after the second totals line" "$?"
  { head -n 1 "$R"; tail -n 1 "$R"; sed '1d;$d' "$R"; } > "$w/mv3"; refused "$kind" "$w/mv3"; check "$kind: the second totals line before the header" "$?"
  { sed '$d' "$R" | sed '$d'; tail -n 1 "$R"; tail -n 2 "$R" | head -n 1; } > "$w/mv4"; refused "$kind" "$w/mv4"; check "$kind: the second totals line before the totals line" "$?"
  { cat "$R"; sed -n '/^\(pass\|fail\|error\|not-modeled\) \|^[a-z0-9_-]* \+pass /p' "$R" | head -n 1; } > "$w/mv5"; refused "$kind" "$w/mv5" && grep -qF -- "[$(tail -n 1 "$w/mv5")]" "$w/err"
  check "$kind: a row of the report repeated after the second totals line, quoted" "$?"
done
# M3 read stdout and stderr together (2>&1); the new reading reads stdout alone (K1). No stderr form of the printers is a row to M3:
cat > "$w/stderr.txt" <<'ERR'
spec.Arith#add(II)I (javac/java/spec/Arith): error: lake build failed
spec.Arith#add(II)I (javac/java/spec/Arith): not modeled: the registry lacks it
  spec.Arith#add(II)I (javac/java/spec/Arith) row 4 mismatch: {"v":"achates-value/0.1","args":[2,3]}
    jvm:   {"v":"achates-value/0.1","ok":5,"post":[]}
    model: {"v":"achates-value/0.1","ok":-1,"post":[]}
  spec.Arith#add(II)I (javac/java/spec/Arith): 60 mismatch(es) in all
  spec.Arith#add(II)I (javac/java/spec/Arith): 1 JVM timeout(s), 0 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
  spec.Arith#add(II)I (javac/java/spec/Arith): 2 input(s) where both diverge (the JVM timed out, the model says div): to investigate
  spec.Arith#add(II)I (javac/java/spec/Arith): 3 model row(s) not run; batch stopped after 5 failure(s)
  the model crashed: exit 134
isub: the runner crashed
  isub row 8 mismatch: {"v":"achates-value/0.1","args":[0,1]}
    jvm:   {"v":"achates-value/0.1","ok":-1,"post":[]}
    model: {"v":"achates-value/0.1","ok":1,"post":[]}
  isub: 1 JVM timeout(s), 0 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
  isub: 0 JVM row(s) not run, 4 model row(s) not run; failures at cap stops: 0 JVM, 5 model
ERR
[ -z "$(keys_rows_m3 "$w/stderr.txt")" ]; check "M3's reading reads no row from the printers' $(wc -l < "$w/stderr.txt") stderr forms (so reading stdout alone loses none of its rows)" "$?"

echo "== 7. not looser than M3's reading on the differential (in the form M3 read right, before 804a84dc) and on the build"
# oldform <today's differential report>: the same report as Report.print printed it at 804a84dc^ (tools/render.sh's formats): the header
# and every row of today's form in the old columns, the second totals line dropped, any other line as it is. M3's reading reads that
# form right; the new reading reads today's. A variant where M3's proof fails and the new one passes is a violation.
oldform() {
  H="$(sed -n 2p "$cap/sel.diff.txt")" awk '
    $0 == ENVIRON["H"] { printf "%-12s %7s %9s %8s %9s %9s  %s\n", "result", "rows", "mismatch", "timeouts", "jvm ms", "model ms", "method (unit)"; next }
    /^(pass|fail|error|not-modeled) +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+  / {
      line = $0; kept = sub(/ \(memoized\)$/, "", line); name = line; for (i = 1; i <= 8; i++) sub(/^[^ ]+ +/, "", name)
      printf "%-12s %7d %9d %8d %9d %9d  %s%s\n", $1, $2, $3, $4, $7, $8, name, kept ? " (memoized)" : ""; next }
    / JVM timeout\(s\), [0-9]+ model timeout\(s\), [0-9]+ crash\(es\); / { next }
    { print }' "$1"
}
k=0; for t in base sel fresh; do oldform "$cap/$t.diff.txt" | cmp -s - "$w/r/m3.$t.diff.txt" && k=$((k + 1)); done
[ "$k" = 3 ]; check "oldform of today's three reports is tools/render.sh's form before 804a84dc ($k of 3)" "$?"
# dsel <report> <name> <del|run|dup>: the row of that name removed, run (its marker dropped), or followed by a copy whose mismatch is 1
dsel() {
  awk -v who="$2" -v act="$3" '
    /^(pass|fail|error|not-modeled) / { line = $0; kept = sub(/ \(memoized\)$/, "", line); name = line; for (i = 1; i <= 8; i++) sub(/^[^ ]+ +/, "", name)
      if (name == who) {
        if (act == "del") next
        if (act == "run") { print line; next }
        if (act == "dup") { print; printf "%-12s %7d %9d %8d %8d %9d %9d %9d  %s%s\n", $1, $2, 1, $4, $5, $6, $7, $8, name, kept ? " (memoized)" : ""; next } } }
    { print }' "$1"
}
less1() { sed -E -e 's/^8 method\(s\) in 2 unit\(s\): 8 pass(.*) 480 row\(s\)/7 method(s) in 2 unit(s): 7 pass\1 420 row(s)/' -e 's/; 8 memoized$/; 7 memoized/' "$1"; }
more1() { sed -E -e 's/^8 method\(s\) in 2 unit\(s\): 8 pass(.*) 480 row\(s\)/9 method(s) in 2 unit(s): 9 pass\1 540 row(s)/' "$1"; }
v=0; viol=0; m3f=0; : > "$w/violations7"
dvariant() {   # dvariant <label> <sel> <fresh>
  v=$((v + 1)); oldform "$2" > "$w/o.sel"; oldform "$3" > "$w/o.fresh"
  proof_m3 diff "$w/o.sel" "$w/o.fresh"; local m=$?; proof diff "$2" "$3"; local n=$?
  [ "$m" = 0 ] || m3f=$((m3f + 1))
  if [ "$m" != 0 ] && [ "$n" = 0 ]; then viol=$((viol + 1)); echo "     $1" >> "$w/violations7"; fi
}
S="$cap/sel.diff.txt"; F="$cap/fresh.diff.txt"
oldform "$S" > "$w/o.sel"; oldform "$F" > "$w/o.fresh"; proof_m3 diff "$w/o.sel" "$w/o.fresh" && proof diff "$S" "$F"
check "the unaltered pair: M3's reading of the old form and the new reading of today's both pass" "$?"
D='spec.Arith#div(II)I (ecj/java/spec/Arith)'
for who in "$A" 'spec.Arith#neg(I)I (ecj/java/spec/Arith)' 'spec.Arith#mul(II)I (ecj/java/spec/Arith)'; do
  for f in 1 2 3 4 5 6 7 8; do
    val=7; [ "$f" = 1 ] && val=fail
    dput "$F" "$who" "$f" "$val" > "$w/dv.f"; dvariant "fresh [$who] field $f = $val" "$S" "$w/dv.f"
    dput "$S" "$who" "$f" "$val" > "$w/dv.s"; dvariant "sel [$who] field $f = $val" "$w/dv.s" "$F"
  done
  dsel "$F" "$who" del | less1 /dev/stdin > "$w/dv.fd"; dvariant "fresh without [$who]" "$S" "$w/dv.fd"
  dsel "$F" "$who" del > "$w/dv.fd8"; dvariant "fresh without [$who], totals 8" "$S" "$w/dv.fd8"
  dsel "$S" "$who" run | sed 's/; 8 memoized$/; 7 memoized/' > "$w/dv.sr"; dvariant "sel runs [$who], fresh without it" "$w/dv.sr" "$w/dv.fd"
  dsel "$S" "$who" run > "$w/dv.sr8"; dvariant "sel runs [$who] (8 memoized), fresh without it" "$w/dv.sr8" "$w/dv.fd"
  dsel "$F" "$who" dup | more1 /dev/stdin > "$w/dv.fp"; dvariant "fresh [$who] twice, one differs" "$S" "$w/dv.fp"
  dsel "$F" "$who" dup > "$w/dv.fp8"; dvariant "fresh [$who] twice, one differs, totals 8" "$S" "$w/dv.fp8"
  for where in '/ method\(s\) in /' '/^diff, profile/' '/ JVM timeout\(s\), /'; do
    for nm in "$who" "$D"; do
      append_after "$S" "$where" "$(drow pass 60 0 0 0 0 9 9 "$nm" ' (memoized)')" > "$w/dv.os"
      append_after "$F" "$where" "$(drow fail 60 4 0 0 0 9 9 "$nm" '')" > "$w/dv.of"
      dvariant "both: [$nm] after $where, kept pass / fresh fail" "$w/dv.os" "$w/dv.of"
    done
  done
  awk -v who="$who" '{ l = $0; sub(/ \(memoized\)$/, "", l) } l ~ ("  " who "$") && index(l, who) == length(l) - length(who) + 1 { print $0 " trailing"; next } { print }' "$F" > "$w/dv.ft"
  dvariant "fresh [$who] with text after its name" "$S" "$w/dv.ft"
  dput "$F" "$who" 1 error > "$w/dv.fe"; dvariant "fresh [$who] error" "$S" "$w/dv.fe"
done
[ "$viol" = 0 ] && [ "$m3f" -gt 0 ]; check "differential: $v variants, M3's reading fails $m3f; $viol where it fails and the new reading passes" "$?"
[ "$viol" = 0 ] || cat "$w/violations7"
# the build report (BUILD_REPORT; M3 compared the selection's hits with the fresh run's failures by the package's last four components)
bnew() {   # bnew <sel> <fresh>: 0 when the branch's reading passes the pair: both read (K1), the fresh one not empty, keys_stale build (K3, K4)
  keys_rows "$1" build > "$w/bn.s" 2> /dev/null && keys_rows "$2" build > "$w/bn.f" 2> /dev/null && [ -s "$w/bn.f" ] && keys_stale build "$w/bn.s" "$w/bn.f" > /dev/null 2>&1
}
v=0; viol=0; m3f=0; : > "$w/violations7b"
bvariant() {   # bvariant <label> <sel> <fresh>
  v=$((v + 1)); keys_build_m3 "$2" "$3"; local m=$?; bnew "$2" "$3"; local n=$?
  [ "$m" = 0 ] || m3f=$((m3f + 1))
  if [ "$m" != 0 ] && [ "$n" = 0 ]; then viol=$((viol + 1)); echo "     $1" >> "$w/violations7b"; fi
}
BS="$w/b7.sel"; BF="$w/b7.fresh"
printf 'hit /s/keys/pk-2/%s\n' "${PKGS[@]}" > "$BS"; printf 'built /s/keys/pk-3/%s\n' "${PKGS[@]}" > "$BF"
keys_build_m3 "$BS" "$BF" && bnew "$BS" "$BF"; check "build: the unaltered pair passes both readings" "$?"
: > "$w/b7.empty"; bvariant "fresh empty" "$BS" "$w/b7.empty"; printf '\n' > "$w/b7.blank"; bvariant "fresh one blank line" "$BS" "$w/b7.blank"
for X in javac/java/spec/Arith ecj/java/pitfall/PitSubOverflowInt; do
  x="${X//\//\\/}"
  sed "/\/$x\$/s/^built /failed /" "$BF" > "$w/b7.ff"; bvariant "fresh $X failed" "$BS" "$w/b7.ff"
  sed "/\/$x\$/s/^hit /built /" "$BS" > "$w/b7.sb"; bvariant "sel built $X, fresh failed" "$w/b7.sb" "$w/b7.ff"
  sed "/\/$x\$/s/^hit /failed /" "$BS" > "$w/b7.sf"; bvariant "sel failed $X, fresh failed" "$w/b7.sf" "$w/b7.ff"
  sed "/\/$x\$/d" "$BF" > "$w/b7.fd"; bvariant "fresh without $X" "$BS" "$w/b7.fd"
  sed "/\/$x\$/d" "$BS" > "$w/b7.sd"; bvariant "sel without $X, fresh failed" "$w/b7.sd" "$w/b7.ff"
  { cat "$BF"; echo "failed /s/keys/pk-3/$X"; } > "$w/b7.f2"; bvariant "fresh $X built and failed" "$BS" "$w/b7.f2"
  { echo "failed /s/keys/pk-3/$X"; cat "$BF"; } > "$w/b7.f3"; bvariant "fresh $X failed and built" "$BS" "$w/b7.f3"
  sed "/\/$x\$/s/^built /failed /" "$BF" | sed "/\/$x\$/s/^/ /" > "$w/b7.f4"; bvariant "fresh $X failed, a blank first" "$BS" "$w/b7.f4"
  sed "/\/$x\$/s/^built /failed\t/" "$BF" > "$w/b7.f5"; bvariant "fresh $X failed, a tab" "$BS" "$w/b7.f5"
  sed "/\/$x\$/s/^built \(.*\)$/failed \1 extra/" "$BF" > "$w/b7.f6"; bvariant "fresh $X failed, text after" "$BS" "$w/b7.f6"
  sed "/\/$x\$/s/^built \(.*\)$/failed \1\r/" "$BF" > "$w/b7.f7"; bvariant "fresh $X failed, a carriage return" "$BS" "$w/b7.f7"
  sed "/\/$x\$/s/^built \/s\/keys\/pk-3/failed \/elsewhere\/pk-9/" "$BF" > "$w/b7.f8"; bvariant "fresh $X failed under another directory" "$BS" "$w/b7.f8"
  sed "/\/$x\$/s/^hit /  hit /" "$BS" > "$w/b7.s4"; bvariant "sel ' hit' $X, fresh failed" "$w/b7.s4" "$w/b7.ff"
  sed "/\/$x\$/s/^hit /hit\t/" "$BS" > "$w/b7.s5"; bvariant "sel hit<tab>$X, fresh failed" "$w/b7.s5" "$w/b7.ff"
  { cat "$w/b7.ff"; echo "failed /s/keys/pk-3/javac/java/spec/Other"; } > "$w/b7.f9"; bvariant "fresh $X failed and another package failed" "$BS" "$w/b7.f9"
  { echo; cat "$w/b7.ff"; echo 'error: build failed'; } > "$w/b7.f10"; bvariant "fresh $X failed among stray lines" "$BS" "$w/b7.f10"
  { cat "$BS"; echo "hit /s/keys/pk-2/$X"; } > "$w/b7.s6"; bvariant "sel hit $X twice, fresh failed" "$w/b7.s6" "$w/b7.ff"
done
[ "$viol" = 0 ] && [ "$m3f" -gt 0 ]; check "build: $v variants, M3's comparison fails $m3f; $viol where it fails and the new reading passes" "$?"
[ "$viol" = 0 ] || cat "$w/violations7b"

echo "== 8. F2 (round 2): a function added later to the step's call graph, in the proof's block, moves the key with every change"
# A plant of the operator's: reading_note (a name outside keys_*) defined after KEYS_N=0 and run first by keys_reading. Adding the
# call moves the key; then group 5's closure on that tree must find it, and a change to it must move the key. (--power plants a
# helper defined outside the block, and a function of the step defined twice: group 5 is red on both.)
rm -rf "${w:?}/k6/g8"; cp -a "$w/k6/orig" "$w/k6/g8"
sed -i -e '/^KEYS_N=0$/a reading_note() { :; }' -e 's/^  local k tag what bad=0 store rc$/&\n  reading_note/' "$w/k6/g8/scripts/gate.sh"
[ "$(grep -c '^reading_note() \|^  reading_note$' "$w/k6/g8/scripts/gate.sh")" = 2 ]; check "the plant applies (a definition and a call)" "$?"
callees "$w/k6/g8" | grep -qx reading_note; check "keys_reading runs reading_note" "$?"
[ "$(k6_key "$w/k6/g8")" != "$(k6_key "$w/k6/orig")" ]; check "adding it moves the key" "$?"
k6_closure "$w/k6/g8" "with reading_note"
echo "== $fails failure(s)"
[ "$fails" = 0 ]
