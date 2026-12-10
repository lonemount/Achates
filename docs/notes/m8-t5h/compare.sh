#!/usr/bin/env bash
# M8-T5h (plan/M8-tasks.md, "M8-T5h", item 4): the deny lists of scripts/check-proof-statements.sh held to the evaluation sites of Lean's core.
#   docs/notes/m8-t5h/compare.sh [<enumerate out>]        <out> defaults to build/m8-t5h-enum (docs/notes/m8-t5h/enumerate.sh writes it)
# Reads docs/notes/m8-t5h/means.tsv (the classification of the sites: its header says the columns) and checks, each failure on stderr:
#   1. every site of sites-elab.tsv and sites-rest.tsv is in a row (a site nobody classified is a failure);
#   2. every site a row names is a site (a row about a line that is no longer a site is stale);
#   3. every token of a row decided `listed` or `added` is in DENY_COMMANDS (kinds command, term, tactic) or DENY_ATTRS / builtin_* / *_parser (kind attr);
#   4. every token of an `attr` row names an attribute of the core (`attribute` or `attr_token` of attrs.txt), builtin_* and *_parser excepted.
# And prints, not as failures: the names of DENY_ATTRS that no attribute of the core has (stale, harmless), and the attributes of the core that no row names.
# Exit 0 when 1 to 4 hold, 1 otherwise, 2 on a missing file.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
out="${1:-$here/build/m8-t5h-enum}"
means="$here/docs/notes/m8-t5h/means.tsv"
script="$here/scripts/check-proof-statements.sh"
for f in "$means" "$script" "$out/sites-elab.tsv" "$out/sites-rest.tsv" "$out/attrs.txt"; do [ -r "$f" ] || { echo "compare: cannot read $f" >&2; exit 2; }; done
cmds="$(sed -n "s/^DENY_COMMANDS='\(.*\)'$/\1/p" "$script")"
attrs="$(sed -n "s/^DENY_ATTRS='\(.*\)'$/\1/p" "$script")"
[ -n "$cmds" ] && [ -n "$attrs" ] || { echo "compare: the lists are not in $script" >&2; exit 2; }
cat "$out/sites-elab.tsv" "$out/sites-rest.tsv" | cut -f1 | LC_ALL=C sort -u > "$out/sites.all"

awk -F'\t' -v cmds="$cmds" -v attrs="$attrs" -v sitesfile="$out/sites.all" -v attrfile="$out/attrs.txt" -v unnamedfile="$out/attrs-unnamed.txt" '
  BEGIN {
    n = split(cmds, a, " "); for (i = 1; i <= n; i++) C[a[i]] = 1
    n = split(attrs, a, " "); for (i = 1; i <= n; i++) A[a[i]] = 1
    while ((getline l < sitesfile) > 0) { S[l] = 1; split(l, p, ":"); F[p[1]] = 1 }
    while ((getline l < attrfile) > 0) { split(l, p, "\t"); if (p[1] == "attribute" || p[1] == "attr_token") real[p[2]] = 1 }
  }
  function fail(m) { printf "compare: FAIL, %s\n", m > "/dev/stderr"; bad++ }
  /^#/ || NF == 0 { next }
  {
    rows++; class = $1; kind = $2; toks = $3; sites = $4; dec = $5
    # sites
    ns = split(sites, parts, " ")
    for (i = 1; i <= ns; i++) {
      s = parts[i]
      if (s ~ /\*\*$/) { pre = substr(s, 1, length(s) - 2); hit = 0; for (x in S) if (index(x, pre) == 1) { cover[x] = 1; hit = 1 } ; if (!hit) fail("row " rows ": no site under " s) }
      else {
        c = index(s, ":"); file = substr(s, 1, c - 1); rest = substr(s, c + 1)
        if (rest == "*") { hit = 0; for (x in S) { split(x, q, ":"); if (q[1] == file) { cover[x] = 1; hit = 1 } } ; if (!hit) fail("row " rows ": no site in " file) }
        else { m = split(rest, ls, ","); for (j = 1; j <= m; j++) { k = file ":" ls[j]; if (k in S) cover[k] = 1; else fail("row " rows ": " k " is no site") } }
      }
    }
    # tokens
    nt = split(toks, tk, " ")
    for (i = 1; i <= nt; i++) {
      t = tk[i]
      if (t == "-" || t ~ /^\(/ || t ~ /^[+-]opt$/ || t == "...)") continue
      if (kind == "attr") {
        isparser = (t ~ /_parser$/); isbuiltin = (t ~ /^builtin_/)
        if (!isparser && !isbuiltin && !(t in real)) fail("row " rows ": " t " is no attribute of the core")
        if (dec == "listed" || dec == "added") if (!(t in A) && !isbuiltin && !isparser) fail("row " rows ": the attribute " t " is " dec " but not in DENY_ATTRS")
        named[t] = 1
      } else if (dec == "listed" || dec == "added") {
        if (!(t in C)) fail("row " rows ": " t " is " dec " but not in DENY_COMMANDS")
      }
    }
  }
  END {
    for (x in S) if (!(x in cover)) fail("site " x " is in no row")
    for (t in A) if (!(t in real)) stale = stale " " t
    for (t in real) if (t !~ /^builtin_/ && t !~ /_parser$/ && !(t in named)) unnamed = unnamed " " t
    printf "compare: %d rows, %d sites, %d failures\n", rows, length(S), bad + 0
    printf "compare: in DENY_ATTRS, no attribute of the core:%s\n", stale
    printf "compare: attributes of the core that no row names (%d, listed in %s): the data, rewrite-rule and flag attributes, read in the note\n", split(unnamed, u, " "), unnamedfile
    n = split(unnamed, u, " "); for (i = 1; i <= n; i++) print u[i] > unnamedfile
    exit (bad > 0) ? 1 : 0
  }' "$means"
