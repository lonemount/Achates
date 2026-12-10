#!/usr/bin/env bash
# M12-T7j review: the statement listing admits the eliminator tag `Lean.Elab.Term.elabAsElim` as
# an inert entry of an input module. (The review file and the task's notes are not named here by
# path: a path a set's files hold enters the set's memo key in the gate.)
#
# The property this set defends: `scripts/check_statements.lean`'s preflight
# (`admittedInputExtensions`, `refusedExtension?`, `inertInputPreflight`) admits a nonempty entry
# of an input module only for an extension whose import folds inert data; it admits what the
# emitter's honest output populates; every other nonempty entry is refused before any reduction,
# evaluation, extension-enabled import or byte of stdout. For the tag this means:
#   - an entry runs nothing and changes nothing the listing reads, at the import (the tag's
#     import function is constant) and at the use (the only reader is the application
#     elaborator, on a constant written in source; the listing elaborates the schema's bytes
#     with every recorded expression behind a metavariable);
#   - only the exact name is admitted: an extension named beside it, or printing as it, is refused;
#   - an entry of another kind in the same module is still refused.
#
# Cases (each plant with its honest form). The gate part is `node`, `suite` and `tag-initialize`;
# `node` and `suite` share one listing (an input that imports Lean costs a listing about 13 CPU
# seconds; the set's cap in the gate is 60):
#   node            HONEST  the emitter's own package of a golden with sealed nodes of one, two and
#                           four variants (`achates_node`): its `Types` carries the tag and lists.
#   suite           TWINS   two scratch suites in the same listing. Both hold a model, a consumer
#                           function, a constant whose evaluation prints a marker, an eliminator
#                           tagged through the attribute (the honest form), an equivModel
#                           statement and its witness. The plant suite also holds tag entries
#                           written without the validator: on the model (in the model's module),
#                           and, after the statement, on the statement's `fn`, the marker
#                           constant, the statement, its witness, constants of other modules and
#                           an undeclared name. The listing must give the plant suite exactly the
#                           twin's records (names apart), verify both, and print no marker.
#   tag-initialize  PLANT   a two-constructor inductive (Lean tags its eliminators) and an
#                           initializer: refused before stdout, the initializer does not run,
#                           the refusal names the initializer's extension, not the tag.
#  --deep adds:
#   tag-only        HONEST  the same inductive alone: lists.
#   tag-syntax      PLANT   the inductive and a syntax with its macro: refused.
#   near            PLANT   an entry of an extension named `Lean.Elab.Term.elabAsElim'`; the
#                           module that registered it (with an initializer) is replaced by an
#                           empty one for the listing, so the entry is the only refusable thing.
#   flat            PLANT   an entry of an extension whose name is ONE component that prints as
#                           the admitted name: refused (names are compared, not their text).
#   suite-apart     TWINS   the same two suites under one name each, listed apart: the two
#                           listings are byte-identical.
#   use             POWER   the plant's forged tag is live: an application of `fn` written in
#                           source elaborates against the twin and fails against the plant.
#   dup             GUARD   an input cannot register the admitted name itself: Lean refuses the
#                           second registration when the registering module is imported.
#
#   run.sh [--deep] [<repo root>]
#
# M12T7J_LISTER=<a check_statements.lean> lists with another script (the power check: with
# main's script at ad9452c27 the honest forms are refused: `node` or `suite` fails, the other
# is undecided, and under --deep `tag-only` and `suite-apart` fail).
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesExec, AchatesProof built).
# No timed assertion.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
unset LEAN_PATH ACHATES_LISTING_CHECKOUT 2>/dev/null || true

"$root/bin/achates" --version > /dev/null || { echo "M12-T7j review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7j-review.XXXXXX")"
echo "M12-T7j review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }

lister="${M12T7J_LISTER:-$root/scripts/check_statements.lean}"
tag='Lean.Elab.Term.elabAsElim'
marker='M12-T7J-PLANT'

# lean_c <source root> <module> [<search path>]: compile one module beside its source.
lean_c() {
  local dir="$1" module="$2" path="${3:-$1}" file
  file="$dir/${module//./\/}"
  LEAN_PATH="$path" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean \
    -R "$dir" -o "$file.olean" "$file.lean" > "$file.build.log" 2>&1
}
# list <search path> <output stem> <module>...: the checkout's listing; the exit status is `rc`.
list() {
  local path="$1" stem="$2"; shift 2
  LEAN_PATH="$path" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean --run "$lister" \
    "$@" > "$stem.listing" 2> "$stem.err"; rc=$?
}
# tags <search path> <file> <module>...: the number of the tag's entries in each module, one start.
tags() {
  local path="$1" to="$2"; shift 2
  LEAN_PATH="$path" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean --run "$here/tools/tags.lean" "$@" \
    > "$to" 2> "$to.err"
}
tagcount() { awk -F'\t' -v m="$2" '$1 == m { print $2 }' "$1" 2> /dev/null; }
listed() { [ "$rc" = 0 ] && grep -q '^# check_statements: ' "$1.listing" && ! grep -q 'REFUSED' "$1.err"; }
refused_first() { [ "$rc" = 1 ] && [ ! -s "$1.listing" ] && grep -qF 'is not inert' "$1.err"; }
why() { head -1 "$1.err" | cut -c1-200; }

# node: the emitter's own output for sealed nodes. Built here, listed with the suites below.
unit=javac/review/M6-T4e/Round4eJ
ir="$root/tests/fixtures/expected/ir/$unit.ir.json"
mf="$root/tests/fixtures/expected/manifest/$unit.manifest.json"
node_ok=0
if ! "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$mf" --out "$work/node" "$ir" > "$work/node.emit.log" 2>&1; then
  fail node "the emitter wrote no package for $unit: $(tail -1 "$work/node.emit.log" | cut -c1-160)"
elif ! grep -q '^achates_node ' "$work/node/Types.lean"; then
  fail node "the golden's package has no achates_node: the case no longer tests the emitted tag"
elif ! lean_c "$work/node" Types; then
  fail node "the emitted Types did not compile: $(head -1 "$work/node/Types.build.log" | cut -c1-160)"
else node_ok=1; fi

# tag-initialize (tag-only and tag-syntax under --deep): an entry of another kind beside the tag.
tag_case() { # tag_case <name> <honest|plant> <line>...
  local name="$1" kind="$2" dir="$work/$1" n; shift 2
  mkdir -p "$dir"
  printf '%s\n' 'inductive M12T7jTagged where' '  | left' '  | right' "$@" > "$dir/Funs.lean"
  lean_c "$dir" Funs || { fail "$name" "the module did not compile: $(head -1 "$dir/Funs.build.log" | cut -c1-160)"; return; }
  if [ "$deep" = 1 ]; then
    tags "$dir" "$dir/tags" Funs; n="$(tagcount "$dir/tags" Funs)"
    [ -n "$n" ] && [ "$n" -ge 1 ] || { fail "$name" "the module carries no $tag entry (${n:-none})"; return; }
  fi
  rm -f "$dir/ran"
  list "$dir" "$dir/out" Funs
  if [ "$kind" = honest ]; then
    if listed "$dir/out"; then pass "$name: the tagged inductive alone lists"
    else fail "$name" "the honest form is refused (exit $rc): $(why "$dir/out")"; fi
  elif [ -e "$dir/ran" ]; then fail "$name" "the input's initializer ran"
  elif ! refused_first "$dir/out"; then fail "$name" "not refused before stdout (exit $rc, stdout $(wc -c < "$dir/out.listing") bytes): $(why "$dir/out")"
  elif grep -qF "extension $tag in" "$dir/out.err"; then fail "$name" "the refusal names the tag, not the other entry: $(why "$dir/out")"
  else pass "$name: refused before stdout on the other entry ($(sed -n 's/.*extension \(.*\) in \..*/\1/p' "$dir/out.err" | head -1))"; fi
}
tag_case tag-initialize plant 'initialize do' "  IO.FS.writeFile \"$work/tag-initialize/ran\" \"ran\""
if [ "$deep" = 1 ]; then
  tag_case tag-only honest
  tag_case tag-syntax plant 'syntax "m12_t7j_term" : term' 'macro_rules | `(m12_t7j_term) => `(1)' 'def m12t7jSyntaxPlant : Nat := m12_t7j_term'
fi

# suite_src <dir> <root> <namespace> <twin|plant>: one scratch suite from the templates.
suite_src() {
  local dir="$1" sroot="$2" ns="$3" kind="$4" f
  mkdir -p "$dir/$sroot/Models/Tag"
  for f in Funs Stmt Use; do
    local to="$dir/$sroot/$f.lean"
    [ "$f" = Funs ] && to="$dir/$sroot/Models/Tag/Funs.lean"
    { cat "$here/inputs/suite/$f.lean.in"
      if [ "$kind" = plant ] && [ -f "$here/inputs/suite/$f.forge.in" ]; then cat "$here/inputs/suite/$f.forge.in"; fi
    } | sed -e "s/@ROOT@/$sroot/g" -e "s/@NS@/$ns/g" > "$to"
  done
}
suite_build() { # suite_build <dir> <root>
  lean_c "$1" "$2.Models.Tag.Funs" && lean_c "$1" "$2.Stmt"
}

# suite: twin and plant in one listing, the emitter's Types with them.
dir="$work/suite"
suite_ok=0
suite_src "$dir" M12T7jTwin m12t7jtwin twin
suite_src "$dir" M12T7jPlant m12t7jplant plant
if ! suite_build "$dir" M12T7jTwin; then
  fail suite "the twin suite did not compile: $(cat "$dir"/M12T7jTwin/Models/Tag/Funs.build.log "$dir"/M12T7jTwin/Stmt.build.log 2> /dev/null | head -1 | cut -c1-160)"
elif ! suite_build "$dir" M12T7jPlant; then
  fail suite "the plant suite did not compile: $(cat "$dir"/M12T7jPlant/Models/Tag/Funs.build.log "$dir"/M12T7jPlant/Stmt.build.log 2> /dev/null | head -1 | cut -c1-160)"
else suite_ok=1; fi
mods=(); models=(); path=""; stopped=""; rc=""
[ "$node_ok" = 0 ] || { mods+=(Types); path="$work/node"; }
[ "$suite_ok" = 0 ] || {
  mods+=(M12T7jTwin.Stmt M12T7jPlant.Stmt); models=(M12T7jTwin.Models.Tag.Funs M12T7jPlant.Models.Tag.Funs)
  path="${path:+$path:}$work/suite"
}
both="$work/both"
if [ "${#mods[@]}" != 0 ]; then
  tags "$path" "$both.tags" "${mods[@]}" ${models[@]+"${models[@]}"}
  list "$path" "$both" "${mods[@]}"
  stopped="$(sed -n 's/^check_statements: REFUSED, input module \([^:]*\):.*/\1/p' "$both.err" | head -1)"
fi
if [ "$node_ok" = 1 ]; then
  n="$(tagcount "$both.tags" Types)"
  if [ -z "$n" ] || [ "$n" -lt 1 ]; then fail node "the emitted Types carries no $tag entry (${n:-none}): the case no longer tests the tag"
  elif listed "$both"; then pass "node: the emitter's Types ($n tag entries) lists"
  elif [ "$stopped" = Types ] || [ "$suite_ok" = 0 ]; then fail node "the emitter's honest package is refused (exit $rc): $(why "$both")"
  else echo "UNDECIDED node: the shared listing stopped at $stopped (the suite case reports it)"; fi
fi
if [ "$suite_ok" = 1 ]; then
  ts="$(tagcount "$both.tags" M12T7jTwin.Stmt)"; ps="$(tagcount "$both.tags" M12T7jPlant.Stmt)"
  tf="$(tagcount "$both.tags" M12T7jTwin.Models.Tag.Funs)"; pf="$(tagcount "$both.tags" M12T7jPlant.Models.Tag.Funs)"
  grep -E '^[a-z]+	' "$both.listing" | grep -F m12t7jtwin | LC_ALL=C sort > "$both.twin"
  grep -E '^[a-z]+	' "$both.listing" | grep -F m12t7jplant | sed -e 's/m12t7jplant/m12t7jtwin/g' -e 's/M12T7jPlant/M12T7jTwin/g' | LC_ALL=C sort > "$both.plant"
  if [ -z "$ts" ] || [ -z "$ps" ] || [ -z "$tf" ] || [ -z "$pf" ] || [ "$ts" -lt 1 ] || [ "$ps" != $((ts + 12)) ] || [ "$pf" != $((tf + 1)) ]; then
    fail suite "the tag entries are not the honest one and the thirteen forged (twin Stmt ${ts:-none}, plant Stmt ${ps:-none}, twin Funs ${tf:-none}, plant Funs ${pf:-none})"
  elif grep -qF "$marker" "$both.err"; then fail suite "the marker constant was evaluated during the listing"
  elif ! listed "$both"; then
    if [ "$stopped" = Types ]; then echo "UNDECIDED suite: the shared listing stopped at Types (the node case reports it)"
    else fail suite "the suites are refused (exit $rc): $(why "$both")"; fi
  elif ! grep -q '^statement	m12t7jtwin\.eqv	equivModel	' "$both.twin" || ! grep -q '^witness	m12t7jtwin\.achatesWitness	m12t7jtwin\.eqv$' "$both.twin"; then
    fail suite "the twin's statement and witness records are absent"
  elif grep -q '^refused	' "$both.listing" || ! grep -q '^verdict	bindings	ok$' "$both.listing"; then
    fail suite "a record is refused: $(grep -m1 '^refused	' "$both.listing" | cut -c1-200)"
  elif ! cmp -s "$both.twin" "$both.plant"; then
    fail suite "the forged tag entries changed the plant suite's records: $(diff "$both.twin" "$both.plant" | head -2 | tr '\n' ' ' | cut -c1-200)"
  else pass "suite: twin and plant list the same $(wc -l < "$both.twin") records (tag entries: twin $ts, plant $ps and $pf on the model), no marker"; fi
fi

if [ "$deep" = 1 ]; then
  # near, flat: an extension named beside the admitted one.
  dir="$work/near"
  mkdir -p "$dir/reg" "$dir/clean"
  cp "$here"/inputs/near/reg/*.lean "$dir/reg/"; cp "$here/inputs/near/clean/Near.lean" "$dir/clean/"
  near_case() { # near_case <name> <module> <the refused extension as the listing prints it>
    local name="$1" module="$2" want="$3"
    lean_c "$dir/reg" "$module" || { fail "$name" "$module did not compile: $(head -1 "$dir/reg/$module.build.log" | cut -c1-160)"; return; }
    cp "$dir/reg/$module.olean" "$dir/clean/$module.olean"
    list "$dir/clean" "$dir/$name" "$module"
    if ! refused_first "$dir/$name"; then fail "$name" "not refused before stdout (exit $rc, stdout $(wc -c < "$dir/$name.listing") bytes): $(why "$dir/$name")"
    elif ! grep -qF "input module $module: extension $want in .olean is not inert" "$dir/$name.err"; then fail "$name" "refused, but not on the entry of $want: $(why "$dir/$name")"
    else pass "$name: the entry of $want is refused before stdout"; fi
  }
  if ! lean_c "$dir/reg" Near || ! lean_c "$dir/clean" Near; then
    fail near "the registering module or its empty stand-in did not compile: $(cat "$dir/reg/Near.build.log" "$dir/clean/Near.build.log" 2> /dev/null | head -1 | cut -c1-160)"
  else
    near_case near NearUse "$tag'"
    near_case flat FlatUse "«$tag»"
  fi
  # suite-apart: the same names, two listings, byte for byte.
  for kind in twin plant; do
    suite_src "$work/apart-$kind" M12T7jSuite m12t7j "$kind"
  done
  if ! suite_build "$work/apart-twin" M12T7jSuite || ! suite_build "$work/apart-plant" M12T7jSuite; then
    fail suite-apart "a suite did not compile: $(cat "$work"/apart-*/M12T7jSuite/Models/Tag/Funs.build.log "$work"/apart-*/M12T7jSuite/Stmt.build.log 2> /dev/null | head -1 | cut -c1-160)"
  else
    list "$work/apart-twin" "$work/apart-twin" M12T7jSuite.Stmt; trc=$rc
    list "$work/apart-plant" "$work/apart-plant" M12T7jSuite.Stmt
    if [ "$trc" != 0 ] || ! listed "$work/apart-plant"; then fail suite-apart "a suite is refused (twin exit $trc, plant exit $rc): $(cat "$work/apart-twin.err" "$work/apart-plant.err" | head -1 | cut -c1-200)"
    elif grep -qF "$marker" "$work/apart-twin.err" "$work/apart-plant.err"; then fail suite-apart "the marker constant was evaluated during a listing"
    elif ! grep -q '2 verified, 0 refused, 0 bindings refused' "$work/apart-twin.listing"; then fail suite-apart "the twin's statement and witness are not both verified: $(head -1 "$work/apart-twin.listing" | cut -c1-200)"
    elif ! cmp -s "$work/apart-twin.listing" "$work/apart-plant.listing"; then fail suite-apart "the forged tag entries changed the listing: $(diff "$work/apart-twin.listing" "$work/apart-plant.listing" | head -2 | tr '\n' ' ' | cut -c1-200)"
    else pass "suite-apart: the twin's and the plant's listings are byte-identical ($(wc -c < "$work/apart-twin.listing") bytes)"; fi
    # use: the forged tag is live in an elaboration from source.
    if ! lean_c "$work/apart-twin" M12T7jSuite.Use; then
      fail use "the application does not elaborate against the twin: $(head -1 "$work/apart-twin/M12T7jSuite/Use.build.log" | cut -c1-160)"
    elif lean_c "$work/apart-plant" M12T7jSuite.Use; then
      fail use "the application elaborates against the plant: its forged tag on fn is not read, so the suite cases test nothing"
    elif ! grep -qi 'eliminator\|motive' "$work/apart-plant/M12T7jSuite/Use.build.log"; then
      fail use "the application fails against the plant for another reason: $(head -1 "$work/apart-plant/M12T7jSuite/Use.build.log" | cut -c1-160)"
    else pass "use: an application of fn from source elaborates against the twin and fails as an eliminator against the plant"; fi
  fi
  # dup: the admitted name cannot be registered by an input.
  dir="$work/dup"; mkdir -p "$dir"; cp "$here"/inputs/dup/*.lean "$dir/"
  if ! lean_c "$dir" Dup; then fail dup "the registering module did not compile: $(head -1 "$dir/Dup.build.log" | cut -c1-160)"
  elif lean_c "$dir" DupUse; then fail dup "Lean accepted a second registration of $tag: an input can now own the admitted name"
  elif ! grep -qF "'$tag' has already been used" "$dir/DupUse.build.log"; then fail dup "the import failed for another reason: $(head -1 "$dir/DupUse.build.log" | cut -c1-160)"
  else pass "dup: Lean refuses an input's registration of the admitted name"; fi
fi

if [ "$fails" = 0 ]; then echo "M12-T7j review: ok"; else echo "M12-T7j review: $fails FAIL"; fi
[ "$fails" = 0 ]
