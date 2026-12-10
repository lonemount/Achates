#!/usr/bin/env bash
# M8-T5k (plan/M8-tasks.md, "M8-T5k", item 4): the options that the pinned toolchain's core registers, computed from its sources by the method of
# docs/notes/m8-t5h/enumerate.sh (a line of a .lean file, outside a comment, that is a `register_builtin_option` or `register_option` command).
#   docs/notes/m8-t5k/options.sh [<src> [<out>]]
#     <src>  the toolchain's sources (default: `lake env lean --print-prefix` of lean/, then src/lean)
#     <out>  the file written (default: build/m8-t5k/options.tsv)
# One line each, sorted: <option> TAB <file>:<line> TAB <the description, up to its first line break>. The classification is docs/notes/m8-t5k.md,
# "The options".
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
bash "$here/scripts/lake.sh" --root "$here" --check || exit 1
src="${1:-$(env -C "$here/lean" lake env lean --print-prefix)/src/lean}"
out="${2:-$here/build/m8-t5k/options.tsv}"
case "$out" in /*) ;; *) out="$PWD/$out" ;; esac
[ -d "$src/Lean" ] || { echo "options: no Lean under $src" >&2; exit 2; }
mkdir -p "$(dirname "$out")"
{ cd "$src" && { find Init Std Lean -name '*.lean'; ls LeanChecker.lean; } | LC_ALL=C sort | xargs awk '
  function emit() { if (name != "") printf "%s\t%s\t%s\n", name, site, descr; name = "" }
  FNR == 1 { emit(); depth = 0 }
  {
    line = $0; code = ""
    while (length(line) > 0) {   # comments out: nested block comments, then a line comment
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
    if (match(code, /(^|[ \t])(register_builtin_option|register_option)[ \t]+[A-Za-z_][A-Za-z0-9_.]*/)) {
      emit()
      s = substr(code, RSTART, RLENGTH); sub(/^[ \t]*(register_builtin_option|register_option)[ \t]+/, "", s)
      name = s; site = FILENAME ":" FNR; descr = ""; want = 8
    }
    if (name != "") {   # the description is within the next few lines of the command
      if (match(code, /descr[ \t]*:=[ \t]*"[^"]*/)) { descr = substr(code, RSTART, RLENGTH); sub(/^descr[ \t]*:=[ \t]*"/, "", descr); emit() }
      else if (--want <= 0) emit()
    }
  }
  END { emit() }'; } | LC_ALL=C sort > "$out"
echo "options: $(wc -l < "$out") options written to $out"
