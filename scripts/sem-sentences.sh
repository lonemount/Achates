#!/usr/bin/env bash
# Check that executable IR semantics cite every table sentence they implement (M12-T6a).
# Keys come from docs/ir-spec.md's tables: the node/operation first columns and the
# admitted expansion of E1 plus KU.  Citation text is never a hand-maintained mirror.
# Every `cites: <section> <key>: "<words>"` quote is also found byte-for-byte in that
# section, including the prose-only citations of 4.1.
set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
spec="${SEM_SENTENCES_SPEC:-$here/docs/ir-spec.md}"
sem="${SEM_SENTENCES_DIR:-$here/lean/AchatesExec/Sem}"

die() { echo "sem-sentences: $*" >&2; exit 2; }

table_keys() { # section<TAB>key from the first cell of the relevant section-3 tables
  awk '
    function heading(line, x) {
      if (match(line, /^#+ [0-9]+(\.[0-9]+)*/)) { x=substr(line,RSTART,RLENGTH); sub(/^#+ /,"",x); return x }
      return ""
    }
    function ticks(cell, section, p, q, key) {
      while ((p=index(cell,"`")) != 0) {
        cell=substr(cell,p+1); q=index(cell,"`"); if (!q) break
        key=substr(cell,1,q-1); cell=substr(cell,q+1)
        if (key != "k" && key != "op") print section "\t" key
      }
    }
    { h=heading($0); if (h!="") sec=h }
    sec ~ /^3\.(1|2|2\.1|2\.2|3)$/ && /^\|/ {
      n=split($0,a,"|"); if (n >= 3) ticks(a[2],sec)
    }
  ' "$spec"
}

paragraph_keys() {
  # 3.2.2 has its op vocabulary in the sentence immediately below its node table.
  awk '
    /For `cmp`, `op` is one of `/ {
      s=$0; sub(/^.*one of `/,"",s); sub(/`.*/,"",s); n=split(s,a,/ +/); for(i=1;i<=n;i++) print "3.2.2\t" a[i]
    }
    /For `nullcmp`, `isnull` is / { print "3.2.2\tisnull\n3.2.2\tnotnull" }
  ' "$spec"
  # Prose-only node/member keys fixed by the grammar around the tables.
  printf '%s\n' $'3.2.4\ttest' $'3.3\tnarrow' $'2.3\tordinary' $'2.3\tmarker' $'2.3\tunsigned' $'4\tnullable'
}

admitted_rows() { # 7.2<TAB>class/name(descriptor), expanded from the two spec tables
  local rows class names desc count name d t n=0 ku=0
  rows="$(awk '
    /^\*\*E1: the exact table/ { e1=1; next }
    e1 && /^\| Class \| Name \| Descriptors \| Rows \|/ { table=1; next }
    table && /^\|---/ { next }
    table && /^\|/ {
      split($0,a,"|"); for(i=2;i<=5;i++){gsub(/`/,"",a[i]); sub(/^[ ]+/,"",a[i]); sub(/[ ]+$/,"",a[i])}
      print a[2] "\t" a[3] "\t" a[4] "\t" a[5]; next
    }
    table { exit }
  ' "$spec")"
  while IFS=$'\t' read -r class names desc count; do
    [ -n "$class" ] || continue
    case "$names" in *'(range)'*) grep -qF 'All range `Arrays.fill` rows | 6 | blocked' "$spec" && continue ;; esac
    names="${names%% (*}"; desc="${desc%, each}"
    IFS=',' read -r -a name_list <<< "$names"; IFS=',' read -r -a desc_list <<< "$desc"
    for name in "${name_list[@]}"; do
      name="${name// /}"
      for d in "${desc_list[@]}"; do
        d="${d// /}"
        if [[ "$d" == *T* ]]; then
          for t in I J B S C Z; do printf '7.2\t%s.%s%s\n' "$class" "$name" "${d//T/$t}"; n=$((n+1)); done
        else printf '7.2\t%s.%s%s\n' "$class" "$name" "$d"; n=$((n+1)); fi
      done
    done
  done <<< "$rows"
  [ "$n" = 29 ] || die "the E1 and committed-verdict tables derive $n admitted rows, expected their stated 29"

  awk '
    /^\| Part \| Declaring class \| Name \| Exact descriptor \|/ { table=1; next }
    table && /^\|---/ { next }
    table && /^\|/ {
      split($0,a,"|"); for(i=3;i<=5;i++){gsub(/`/,"",a[i]); sub(/^[ ]+/,"",a[i]); sub(/[ ]+$/,"",a[i])}
      print "7.2\t" a[3] "." a[4] a[5]; n++; next
    }
    table { if (n != 14) { print "sem-sentences: the KU table derives " n " rows, expected its stated 14" > "/dev/stderr"; exit 2 } exit }
  ' "$spec"
}

section_text() { # section_text <section> <out>
  awk -v want="$1" '
    function level(s, x) { x=s; sub(/[^#].*/,"",x); return length(x) }
    function number(s, x) { x=s; sub(/^#+ /,"",x); if (match(x,/^[0-9]+(\.[0-9]+)*/)) return substr(x,RSTART,RLENGTH); return "" }
    /^#+ / {
      n=number($0); l=level($0)
      if (on && l <= start) exit
      if (!on && n == want) { on=1; start=l }
    }
    on { print }
  ' "$spec" > "$2"
}

check() {
  [ -r "$spec" ] || die "cannot read $spec"
  [ -d "$sem" ] || die "cannot read $sem"
  local work citations required raw_count parsed_count bad=0 section key quote file line sf
  work="$(mktemp -d "${TMPDIR:-/tmp}/sem-sentences.XXXXXX")" || die "no scratch directory"
  trap 'rm -rf "$work"' RETURN
  citations="$work/citations.tsv"; required="$work/required.tsv"
  find -P "$sem" -type f -name '*.lean' -print0 | LC_ALL=C sort -z | xargs -0 -r grep -Hn 'cites:' > "$work/raw" || true
  raw_count="$(wc -l < "$work/raw")"
  sed -nE 's#^([^:]+):([0-9]+):.*cites: ([0-9]+(\.[0-9]+)*) ([^:]+): "(.*)"( -/)?$#\3\t\5\t\6\t\1\t\2#p' "$work/raw" > "$citations"
  parsed_count="$(wc -l < "$citations")"
  if [ "$raw_count" != "$parsed_count" ]; then
    echo "sem-sentences: malformed citation (wanted cites: <section> <key>: \"<quoted words>\"):" >&2
    awk 'NR==FNR {ok[$0]=1; next} !ok[$0] {print}' "$citations" "$work/raw" >&2
    bad=1
  fi
  { table_keys; paragraph_keys; admitted_rows; } | LC_ALL=C sort -u > "$required" || return $?
  while IFS=$'\t' read -r section key; do
    [ -n "$key" ] || continue
    if ! awk -F'\t' -v s="$section" -v k="$key" '$1==s && $2==k {found=1} END {exit !found}' "$citations"; then
      echo "sem-sentences: missing citation: section $section key $key" >&2; bad=1
    fi
  done < "$required"
  while IFS=$'\t' read -r section key quote file line; do
    sf="$work/section-${section//./_}"
    [ -e "$sf" ] || section_text "$section" "$sf"
    if [ ! -s "$sf" ]; then
      echo "sem-sentences: $file:$line: citation $section $key names no section of $spec" >&2; bad=1
    elif ! grep -qF -- "$quote" "$sf"; then
      echo "sem-sentences: $file:$line: citation $section $key quotes words absent from that section: $quote" >&2; bad=1
    fi
  done < "$citations"
  [ "$bad" = 0 ] || return 1
  printf 'sem-sentences: ok (%s required table/grammar keys, %s citations; every quote occurs in its section)\n' "$(wc -l < "$required")" "$parsed_count"
}

self_test() {
  local t out rc bad=0
  t="$(mktemp -d "$here/build/sem-sentences-self-test.XXXXXX")" || return 2
  trap 'rm -rf "$t"' RETURN
  mkdir -p "$t/Sem"; cp "$spec" "$t/ir-spec.md"; cp -a "$sem"/. "$t/Sem/"
  out="$(SEM_SENTENCES_SPEC="$t/ir-spec.md" SEM_SENTENCES_DIR="$t/Sem" bash "$here/scripts/sem-sentences.sh")"; rc=$?
  [ "$rc" = 0 ] && grep -q '^sem-sentences: ok' <<< "$out" || { echo "sem-sentences self-test FAIL: control: exit $rc: $out" >&2; bad=1; }
  sed -i '/cites: 3\.1 local:/d' "$t/Sem/Eval.lean"
  out="$(SEM_SENTENCES_SPEC="$t/ir-spec.md" SEM_SENTENCES_DIR="$t/Sem" bash "$here/scripts/sem-sentences.sh" 2>&1)"; rc=$?
  [ "$rc" = 1 ] && grep -q 'missing citation: section 3.1 key local' <<< "$out" || { echo "sem-sentences self-test FAIL: missing key not named: exit $rc: $out" >&2; bad=1; }
  cp "$sem/Eval.lean" "$t/Sem/Eval.lean"
  sed -i 's/The parameter or local/The sentence is absent/' "$t/Sem/Eval.lean"
  out="$(SEM_SENTENCES_SPEC="$t/ir-spec.md" SEM_SENTENCES_DIR="$t/Sem" bash "$here/scripts/sem-sentences.sh" 2>&1)"; rc=$?
  [ "$rc" = 1 ] && grep -q 'citation 3.1 local quotes words absent' <<< "$out" || { echo "sem-sentences self-test FAIL: absent quoted words not named: exit $rc: $out" >&2; bad=1; }
  [ "$bad" = 0 ] && echo 'sem-sentences self-test: ok'
  return "$bad"
}

case "${1:-}" in
  '') check ;;
  --self-test) [ $# = 1 ] || die '--self-test takes no other argument'; self_test ;;
  *) die 'usage: scripts/sem-sentences.sh [--self-test]' ;;
esac
