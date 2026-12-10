#!/usr/bin/env bash
# A helper of run.sh --power (not a fixture): each plant weakens one part of the reading (or of its gate step's key) in a copy of scripts/ and runs
# tools/attacks.sh on the copy; a plant is caught when a check fails that does not fail on the unplanted scripts.
#   tools/plants.sh <repo root> <out dir>      exit 0 when every plant is caught
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
root="$(cd "$1" && pwd)"; w="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
copy() { rm -rf "${w:?}/$1"; mkdir -p "$w/$1/scripts"; cp "$root"/scripts/{gate.sh,gate-budget.sh,gradle-env.sh,memo.sh,review-reads.sh,review-loaded.sh} "$w/$1/scripts/"; }
fails_of() { grep '   FAIL' "$1" | sort; }
copy base; bash "$here/tools/attacks.sh" "$w/base" "$w/base.out" > "$w/base.log" 2>&1
fails_of "$w/base.log" > "$w/base.fails"
missed=0; n=0
plant() {   # plant <name> <sed program for the copy's gate.sh>
  n=$((n + 1)); copy "$1"
  sed -i -e "$2" "$w/$1/scripts/gate.sh"
  if cmp -s "$root/scripts/gate.sh" "$w/$1/scripts/gate.sh"; then echo "   FAIL: plant $1 does not apply"; missed=$((missed + 1)); return; fi
  bash "$here/tools/attacks.sh" "$w/$1" "$w/$1.out" > "$w/$1.log" 2>&1
  local new; new="$(fails_of "$w/$1.log" | comm -13 "$w/base.fails" - | wc -l)"
  if [ "$new" -gt 0 ]; then echo "   ok: plant $1 caught by $new check(s): $(fails_of "$w/$1.log" | comm -13 "$w/base.fails" - | head -n 1 | sed 's/^ *FAIL: //')"
  else echo "   FAIL: plant $1 caught by no check"; missed=$((missed + 1)); fi
}
plant times      's/name=line; for (i=1; i<nc; i++) sub(\/\^\[\^ \]+ +\/, "", name)/name=$7 " " $8/'
plant m3columns  's/if (col\[i\] == "method (unit)" || col\[i\] == "operation"/if (col[i] == "not run" || col[i] == "stop fail" || col[i] == "method (unit)" || col[i] == "operation"/'
plant anyheader  's/if (line == header) {/if (line ~ \/^(result|operation) \/) {/'
plant nocount    '/if (rows != count) refuse/d'
plant nomemo     '/if (kind == "diff" \&\& cached != memo) refuse/d'
plant nodup      's/if (name in names) refuse(\$0, "duplicate name " name)/if (0) refuse($0, "x")/'
plant open       's/{ refuse(\$0, "unexpected differential row"); next }/{ next }/'
plant openconf   's/{ refuse(\$0, "unexpected conformance row"); next }/{ next }/'
plant anyverb    's/if (\$0 !~ \/^(hit|built|failed) \[^\[:space:\]\]+\$\/)/if ($0 !~ \/^[a-z]+ \/)/'
plant oneway     '/for (name in fresh) if (!(name in selected))/d'
plant freshkept  's/if (\$3 == "kept") { print "NAMES: " what ": " \$1 ": fresh run kept a result"; missing++ }/if (0) missing++/'
plant selonly    's/if (!(\$1 in fresh)) { print "NAMES: " what ": " \$1 ": selection only"; missing++ }/if (0) missing++/'
plant changed1   's/END { for (name in a) if (!(name in b)) { print "NAMES: base\/fresh: " name ": base only" > "\/dev\/stderr"; bad=1 }/END {/'
plant affected1  's/else { print "NAMES: affected: " id ": no row of the selection"; missing++ } }/else { } }/'
plant affkept    's/if (\$3 == "kept") { kept++; print "STALE (achates affected/if (0) { kept++; print "STALE (achates affected/'
plant expectall  's/all)  \[ "\$kept" = 0 \]/all)  [ "$kept" != x ]/'
# round 2: the whole report (F1) and the key of the step (F2)
plant open1      's/^      if (!table) {$/      if (!table) next; if (0) {/'
plant rowsonly   's/} else refuse(\$0, "unexpected line outside table")/} else if ($0 ~ \/^ *([A-Za-z0-9_-]+ +)?(pass|fail|error|not-modeled) +[0-9]\/) refuse($0, "row outside")/'
plant titleany   's/titles++; if (titles != 1 || headers || totals) refuse(\$0, "unexpected title line")/titles++/'
plant detailsany 's/details++; if (totals != 1 || details != 1) refuse(\$0, "unexpected detailed totals line")/details++/'
plant buildpass  's/row(name, \$1 == "failed" ? "failed" : "pass", \$1 == "hit")/row(name, "pass", $1 == "hit")/'
plant nostatus   's/if (col\[i\] == "method (unit)" || col\[i\] == "operation"/if (col[i] == "result" || col[i] == "method (unit)" || col[i] == "operation"/'
plant outhelper  "$(printf '%s\n' '/^# ---- the proof of the keys /i outside_helper() { :; }' 's/^  local k tag what bad=0 store rc$/&\n  outside_helper/')"
cat > "$w/redef.txt" <<'EOF'
keys_count() { awk -F'\t' -v k="$2" '$3 == k { n++ } END { print n + 0 }' "$1"; : defined again, outside the proof block; }
EOF
plant redefine   "/^# ---- self-test /r $w/redef.txt"
plant marker     's/^# ---- the proof of the keys of the differential/# ---- proof of the keys of the differential/'
echo "   $n plants, $missed missed"
[ "$missed" = 0 ]
