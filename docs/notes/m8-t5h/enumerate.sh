#!/usr/bin/env bash
# M8-T5h (plan/M8-tasks.md, "M8-T5h", item 4; the reviewer's round-3 O3; Deferred row 17): the evaluation sites of Lean's core, computed from the
# pinned toolchain's sources, and the attributes of its core, computed from its environment.
#   docs/notes/m8-t5h/enumerate.sh [<src> [<out>]]
#     <src>  the toolchain's sources (default: `lake env lean --print-prefix` of lean/, then src/lean)
#     <out>  where the files go (default: build/m8-t5h-enum)
# A site is a line of a .lean file, outside a comment, that names an evaluation primitive: evalTerm, evalConst, evalConstCheck, evalExpr, evalExpr',
# evalDecl or runInit (they run a term or a constant of the file being elaborated, or of a module it imports). Written to
#   <out>/sites-elab.tsv   the sites under src/Lean/Elab/**           (the entry's scope)
#   <out>/sites-rest.tsv   the sites under src/{Lean,Std,Init}/**, but Elab   (the attributes and extensions that evaluate a constant by name)
# one line each: <file>:<line> TAB <primitive> TAB <enclosing declaration> TAB <its attributes>. And
#   <out>/attrs.txt        docs/notes/m8-t5h/attrs.lean: the attribute names and the tokens of the `attr` category
# The classification of the sites, by what each evaluates and by the surface syntax that reaches it, is docs/notes/m8-t5h/means.tsv; compare.sh holds it
# to the deny lists of scripts/check-proof-statements.sh.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
bash "$here/scripts/lake.sh" --root "$here" --check || exit 1
src="${1:-$(env -C "$here/lean" lake env lean --print-prefix)/src/lean}"
out="${2:-$here/build/m8-t5h-enum}"
case "$out" in /*) ;; *) out="$PWD/$out" ;; esac
[ -d "$src/Lean/Elab" ] || { echo "enumerate: no Lean/Elab under $src" >&2; exit 2; }
mkdir -p "$out"

prog="$out/sites.awk"
cat > "$prog" <<'AWK'
BEGIN { prim = "(^|[^A-Za-z_0-9.])((Term|Meta|Lean|Elab|Environment|env|ctx\\.env)\\.)*(evalTerm|evalConstCheck|evalConst|evalExpr'|evalExpr|evalDecl|runInit)([^A-Za-z_0-9']|$)" }
FNR == 1 { decl = ""; declline = 0; attrs = ""; inattr = 0; depth = 0; decl_attrs = "" }
{
  # Comments out: nested block comments (doc comments too), then a line comment.
  line = $0; code = ""
  while (length(line) > 0) {
    if (depth > 0) {
      o = index(line, "/-"); c = index(line, "-/")
      if (c == 0) { line = ""; break }
      if (o > 0 && o < c) { depth++; line = substr(line, o + 2) } else { depth--; line = substr(line, c + 2) }
    } else {
      o = index(line, "/-"); l = index(line, "--")
      if (o > 0 && (l == 0 || o < l)) { code = code substr(line, 1, o - 1) " "; depth = 1; line = substr(line, o + 2) }
      else if (l > 0) { code = code substr(line, 1, l - 1); line = "" }
      else { code = code line; line = "" }
    }
  }
  if (code ~ /^[ \t]*$/) { if (depth == 0 && $0 ~ /^[ \t]*$/) inattr = 0; next }
  if (code ~ /^@\[/ && code !~ /\] *(private |protected |unsafe |partial |noncomputable |nonrec |meta |public )*(def|theorem|instance|opaque|abbrev|macro|elab) /) {
    if (!inattr) attrs = ""; inattr = 1; attrs = attrs code " "; next }
  if (code ~ /^(@\[[^]]*\] *)*(private |protected |unsafe |partial |noncomputable |nonrec |public |meta )*(def|theorem|instance|opaque|abbrev|macro|elab|syntax|macro_rules|elab_rules|initialize|builtin_initialize|declare_syntax_cat|structure|inductive|class) /) {
    decl = code; declline = FNR; a = inattr ? attrs : ""; inattr = 0
    if (match(decl, /^(@\[[^]]*\] *)+/)) { a = a substr(decl, RSTART, RLENGTH); sub(/^(@\[[^]]*\] *)+/, "", decl) }
    decl_attrs = a; attrs = ""
  }
  gsub(/\)\./, ") ", code)   # `(← getEnv).evalConstCheck` is a call of the primitive too
  if (match(code, prim)) {
    m = substr(code, RSTART, RLENGTH); gsub(/^[^a-zA-Z]+|[^a-zA-Z0-9']+$/, "", m)
    d = decl; sub(/ *(:|:=|where|\().*$/, "", d); d = substr(d, 1, 90)
    printf "%s:%d\t%s\t%s\t%s\n", FILENAME, FNR, m, d, substr(decl_attrs, 1, 140)
  }
}
AWK

( cd "$src" && find Lean/Elab -name '*.lean' | LC_ALL=C sort | xargs awk -f "$prog" ) > "$out/sites-elab.tsv"
( cd "$src" && find Lean Std Init -name '*.lean' -not -path 'Lean/Elab/*' | LC_ALL=C sort | xargs awk -f "$prog" ) > "$out/sites-rest.tsv"
env -C "$here/lean" lake env lean --run "$here/docs/notes/m8-t5h/attrs.lean" > "$out/attrs.txt"
printf 'enumerate: %s: %d sites under Lean/Elab, %d elsewhere; %d attributes, %d attr tokens\n' "$src" \
  "$(wc -l < "$out/sites-elab.tsv")" "$(wc -l < "$out/sites-rest.tsv")" "$(grep -c '^attribute' "$out/attrs.txt")" "$(grep -c '^attr_token' "$out/attrs.txt")"
