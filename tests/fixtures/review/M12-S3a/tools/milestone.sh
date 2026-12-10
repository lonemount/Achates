#!/usr/bin/env bash
# milestone.sh <root> <install lib dir> <scratch>: STATUS.md texts that differ in what the tools read of them, and whether the key
# of the gate's twelve tool steps (P4 of the test review) moves between them, as <root>'s scripts/gate.sh computes it.
# Each pair is two small trees that differ in STATUS.md alone. The tool's reading (tools/Ms.java against the install's jars) is
# achates.fixture.Milestone.current ("the first M<n> after **Milestone:**", any white space between, anywhere in the file) and
# achates.fixture.Waiting.read (the entries of "## Waiting fixtures" and the Done lines, over the lines Files.readAllLines gives:
# \n, \r\n and \r end a line). The key is tool_tree where the root has it; where it has not (main before M12-S3a) it is the
# whole-tree hash those steps were keyed on.
# Prints, per pair, "<name>: tool <a> -> <b>, tool moved|same, key moved|same".
# Round 2 (names that start "r2-"): the same for the other readers of STATUS.md, the sets' own, whose part of a key is review_milestone
# (a declaration's `status milestone`) or status_part (`status waiting`, an undeclared set's key, the tool steps' key):
#   "set": the milestone as M1-T2's and M3-D2spike's run.sh read it (the sed below is theirs; M4-T3b's index3b.py and M2-T6a's
#          M2Goldens.java read the same line by a regular expression): the first line that starts "**Milestone:** M<n>";
#   "entries": the waiting entries and Done lines as M3-D2spike's run.sh reads them (the awk below is its text), over lines that \n ends.
# Those print "<name>: set|entries <a> -> <b>, set|entries moved|same, key moved|same"; a \r of a reading is shown as ^M.
set -uo pipefail
root="$1" lib="$2" scratch="$3"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$root" || exit 2
unset BG_ALWAYS BG_CPU_CAP_MS BG_HITONLY BG_NOWAIT BG_PROBE_AFTER BG_TREE Q_FINISH_STARTED STEP_TREE
set -- --library
. scripts/gate.sh
mkdir -p "$scratch/cls"
javac -nowarn -proc:none -cp "$lib/*" -d "$scratch/cls" "$here/Ms.java" || exit 2
tree() {   # tree <dir> <STATUS.md's text, printf form>
  mkdir -p "$1/src" "$1/plan" "$1/docs/notes"
  echo s > "$1/src/s.txt"; echo c > "$1/plan/coverage.toml"; echo n > "$1/docs/notes/n.md"
  printf "$2" > "$1/STATUS.md"
  ( cd "$1" && git init -q . )
}
key() { ( cd "$1" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS=v && if declare -F tool_tree > /dev/null; then tool_tree; else tree_hash "$MEMO_FILES" "$MEMO_VERSIONS"; fi ); }
pair() {   # pair <name> <text a> <text b>
  local a="$scratch/$1-a" b="$scratch/$1-b" ka kb
  tree "$a" "$2"; tree "$b" "$3"
  ka="$(key "$a")"; kb="$(key "$b")"
  mapfile -t ms < <(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$scratch/cls:$lib/*" Ms "$a" "$b")
  echo "$1: tool ${ms[0]:-?} -> ${ms[1]:-?}, tool $([ "${ms[0]:-?}" != "${ms[1]:-?}" ] && echo moved || echo same), key $([ -n "$ka" ] && [ "$ka" != "$kb" ] && echo moved || echo same)"
}
set_ms() { sed -n 's/^\*\*Milestone:\*\* M\([0-9][0-9]*\).*/\1/p' "$1/STATUS.md" | head -1; }
set_entries() {
  awk '
  /^## / { sect = $0; sub(/[ \t]+$/, "", sect); comment = 0; next }
  { inc = comment
    if (comment) { if (index($0, "-->")) comment = 0 } else if ($0 ~ /^[ \t]*<!--/) { inc = 1; if (!index($0, "-->")) comment = 1 }
    if (inc || substr($0, 1, 2) != "- ") next
    if (sect == "## Waiting fixtures") { n = split($0, b, "`"); m = split(b[3], c, " · "); if (n >= 3 && m >= 2) print "entry " b[2] " " c[2] }
    else if (sect == "## Done this milestone") { split($0, a, " "); if (a[3] == "·" && index($0, "- " a[2] " · ") == 1) print "done " a[2] }
  }' "$1/STATUS.md" | sed 's/\r/^M/g' | paste -sd ';'
}
spair() {   # spair <name> <set|entries> <text a> <text b>: a set's own reading against its part of the key
  local a="$scratch/$1-a" b="$scratch/$1-b" ka kb ra rb
  tree "$a" "$3"; tree "$b" "$4"
  if [ "$2" = set ]; then ka="$(review_milestone "$a")"; kb="$(review_milestone "$b")"; ra="M$(set_ms "$a")"; rb="M$(set_ms "$b")"
  else ka="$(cd "$a" && status_part)"; kb="$(cd "$b" && status_part)"; ra="$(set_entries "$a")"; rb="$(set_entries "$b")"; fi
  echo "$1: $2 $ra -> $rb, $2 $([ "$ra" != "$rb" ] && echo moved || echo same), key $([ -n "$ka" ] && [ "$ka" != "$kb" ] && echo moved || echo same)"
}
head='# STATUS\n\n'; tail='\n\n## Tasks in progress\n- none\n'
pair usual        "$head"'**Milestone:** M12 (the tools read this token)'"$tail"            "$head"'**Milestone:** M13 (the tools read this token)'"$tail"
pair text-only    "$head"'**Milestone:** M12 (the tools read this token)'"$tail"            "$head"'**Milestone:** M12 (the tools read this token)'"$tail"'- a task\n'
pair quoted-above "$head"'**Milestone:** M12 (the tools read this token)'"$tail"            "$head"'- **The token** is now `**Milestone:** M13` (its line below).\n\n**Milestone:** M12 (the tools read this token)'"$tail"
pair two-spaces   "$head"'**Milestone:**  M12 (the tools read this token)'"$tail"           "$head"'**Milestone:**  M13 (the tools read this token)'"$tail"
pair tab          "$head"'**Milestone:**\tM12 (the tools read this token)'"$tail"           "$head"'**Milestone:**\tM13 (the tools read this token)'"$tail"
pair no-space     "$head"'**Milestone:**M12 (the tools read this token)'"$tail"             "$head"'**Milestone:**M13 (the tools read this token)'"$tail"
pair mid-line     "$head"'Now: **Milestone:** M12 (the tools read this token)'"$tail"       "$head"'Now: **Milestone:** M13 (the tools read this token)'"$tail"
pair next-line    "$head"'**Milestone:**\nM12 (the tools read this token)'"$tail"           "$head"'**Milestone:**\nM13 (the tools read this token)'"$tail"
# the waiting entries: one entry, then the same file without it; with \n line ends, with \r\n and with \r alone
wa='# STATUS\n\n**Milestone:** M12 (the tools read this token)\n\n## Waiting fixtures\n- `tests/fixtures/java/x/` · M12-T9 · waits\n\n## Done this milestone\n- M12-T1 · done\n'
wb='# STATUS\n\n**Milestone:** M12 (the tools read this token)\n\n## Waiting fixtures\n\n## Done this milestone\n- M12-T1 · done\n'
pair waiting-usual "$wa" "$wb"
pair waiting-crlf  "${wa//\\n/\\r\\n}" "${wb//\\n/\\r\\n}"
pair waiting-cr    "${wa//\\n/\\r}" "${wb//\\n/\\r}"
# round 2: a NUL byte in the file (the tool reads through it); the sets' own readers
pair  r2-nul              "$head"'**Milestone:** M12 (the tools read this token)'"$tail"'a NUL: \0\n'   "$head"'**Milestone:** M13 (the tools read this token)'"$tail"'a NUL: \0\n'
quote='- **The token** was `**Milestone:** M13` for a day (its line is below).\n\n'
spair r2-line-usual       set "$head"'**Milestone:** M12 (the tools read this token)'"$tail"          "$head"'**Milestone:** M11 (the tools read this token)'"$tail"
spair r2-line-under-quote set "$head$quote"'**Milestone:** M12 (the tools read this token)'"$tail"    "$head$quote"'**Milestone:** M11 (the tools read this token)'"$tail"
ea='# STATUS\n\n**Milestone:** M12 (the tools read this token)\n\n## Waiting fixtures\n- `tests/fixtures/java/x/` · M12-T9, M12-T10 · waits\n\n## Done this milestone\n- M12-T1 · done\n'
spair r2-entry-usual      entries "$ea" "${ea/M12-T10/M12-T11}"
ec="${ea/M12-T9, M12-T10/M12-T9\\r, M12-T10}"
spair r2-entry-cr         entries "$ec" "${ec/M12-T10/M12-T11}"
