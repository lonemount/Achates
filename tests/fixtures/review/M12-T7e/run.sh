#!/usr/bin/env bash
# M12-T7e, round 1 (docs/reviews/M12-T7e.md): the words audit over the manifest, and the header of scripts/lake.sh.
# The property. The words audit compares the `assumes` of every ACCEPTED entry of the manifest that the route hands
# scripts/tv-check.sh (in `make proofs` each model's golden manifest, in the deep tier's worker the fixture's), uncovered
# entries included, with Sem.expectedWords on the package's Ir.doc, the document whose term the validation check held.
# Ir.entries is no input; an ACCEPTED entry whose method the document lacks is refused; nothing that the package holds
# (a table, an attribute, code of its own) decides what the audit reads or whether it runs. The header of scripts/lake.sh
# names the starts of `lean` that are no call of the script as the code has them.
#   run.sh [--deep] [<repo root>]
#   CASES="<group> ..." run.sh --deep     only the named groups of the deep part: words worker proofs
# Every package is real: `bin/achates lean` writes it from inputs/words.ir.json (the IR of inputs/WordsAudit.java) or from
# a golden, tools/plants.py changes it, scripts/lake.sh builds it; the lister, the decision, the validation check and the
# worker are the checkout's. A case passes when the audit ends where the property says; the set fails on any FAIL line.
# No timed assertion. The gate's part is four cases (the README has the measure); the deep part is about 8 minutes
# without its `proofs` group, which copies lean/ and its build (about 730 MB) into a scratch checkout under build/ and
# runs `make proofs` there three times, two of them through the real replay of step 5a (the README has the time).
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
# A caller's settings of the worker's seams and of the emitter are not this set's (the gate's steps export theirs).
unset TV_CLI TV_LAKE TV_CHECK_STATEMENTS TV_AUDIT_AXIOMS TV_CHECK_PROOF TV_VALIDATION TV_EXPECTED TV_BUILT TV_OUT TV_REPORTS TV_CACHE TV_DEP_ROOTS
unset ACHATES_CLI RVE_PLANT RVE_ONLY RVE_REAL_CLI RVE_REAL_LAKE RVE_LAKE_LOG RVE_REAL_VALIDATION RVE_VALIDATION_LOG JOBS
"$root/bin/achates" --version > /dev/null || { echo "M12-T7e review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7e-review.XXXXXX")"
echo "M12-T7e review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
wanted() { [ -z "${CASES:-}" ] || [[ " $CASES " == *" $1 "* ]]; }
plants="$here/tools/plants.py"
lister="$root/scripts/check_statements.lean"
FIRST='review.WordsAudit#first([I)I'
GLOBALS='clinit_ok,no_stack_overflow,no_oom'
WANT="nonnull(0),unshared(0),$GLOBALS"

# The honest pair: the IR of WordsAudit.java, the checker's manifest of it, and the emitter's package.
ir="$here/inputs/words.ir.json"; mf="$work/honest.manifest.json"
"$root/bin/achates" check --out "$mf" "$ir" > "$work/check.log" 2>&1 &&
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$mf" --out "$work/base" "$ir" > "$work/emit.log" 2>&1 ||
  { echo "FAIL setup: the honest manifest and package were not written (see $work/check.log, $work/emit.log)"; echo "M12-T7e review: 1 FAIL"; exit 1; }

# package <part>: $work/p-<part>, the base package with the part of tools/plants.py, built; once for a part.
package() {
  local p="$work/p-$1"
  [ -f "$p/.built" ] && return 0
  [ -f "$p/.failed" ] && return 1
  mkdir -p "$p" && cp "$work/base/"*.lean "$work/base/"*.toml "$work/base/lean-toolchain" "$p/" &&
    python3 -I "$plants" package "$p" "$1" > "$work/p-$1.plant.log" 2>&1 &&
    bash "$root/scripts/lake.sh" --root "$root" -C "$p" build Types Consts Funs Ir Tv > "$work/p-$1.build.log" 2>&1 &&
    : > "$p/.built" || { : > "$p/.failed"; return 1; }
}
# audit <case> <package part> <manifest part> [bare]: the route's two steps after the validation check, as the worker has
# them: the listing with the route's manifest and IR (`bare`: with none, as before this task), then the decision.
# LRC is the lister's status, DRC the decision's (`-` when no listing was written); the files are $work/<case>.*.
audit() {
  local name="$1" part="$2" mpart="$3" bare="${4:-}"
  LRC=-; DRC=-
  package "$part" || { fail "$name" "the package of '$part' was not built (see $work/p-$part.plant.log, $work/p-$part.build.log)"; return 1; }
  python3 -I "$plants" manifest "$mf" "$work/$name.manifest.json" "$mpart" || { fail "$name" "the manifest of '$mpart' was not written"; return 1; }
  if [ "$bare" = bare ]; then
    bash "$root/scripts/lake.sh" --root "$root" -C "$work/p-$part" env lean --run "$lister" Types Consts Funs Ir Tv \
      > "$work/$name.listing" 2> "$work/$name.lister.err"; LRC=$?
  else
    bash "$root/scripts/lake.sh" --root "$root" -C "$work/p-$part" env lean --run "$lister" Types Consts Funs Ir Tv \
      --manifest Ir.doc "$work/$name.manifest.json" "$ir" > "$work/$name.listing" 2> "$work/$name.lister.err"; LRC=$?
  fi
  if [ "$LRC" = 0 ]; then
    bash "$root/scripts/check-proof-statements.sh" --decide --root "$root" --listing "$work/$name.listing" \
      > "$work/$name.decide.out" 2> "$work/$name.decide.err"; DRC=$?
  fi
  return 0
}
said() { tail -1 "$work/$1.decide.out" 2> /dev/null | cut -c1-200; }
# words <case> <package part> <manifest part> <manifest's words> <what>: the decision refuses, naming both word lists.
words() {
  local name="$1" line="REFUSED, IR Ir.doc, method $FIRST: manifest assumes are $4, Sem.expectedWords gives $WANT"
  audit "$1" "$2" "$3" || return
  if [ "$LRC" = 0 ] && [ "$DRC" = 1 ] && grep -qF -- "$line" "$work/$name.decide.err"; then pass "$name: $5: refused, both word lists named"
  else fail "$name" "$5: wanted the decision's '$line'; lister exit $LRC, decision exit $DRC: $(said "$name") $(head -1 "$work/$name.decide.err" 2> /dev/null | cut -c1-200)"; fi
}
# refused <case> <package part> <manifest part> <what> [bare]: the pair is not accepted: the lister or the decision ends
# with another status than 0 (the place is the repair's to choose; an accepted listing is the failure).
refused() {
  local name="$1"
  audit "$1" "$2" "$3" "${5:-}" || return
  if [ "$LRC" != 0 ] || [ "$DRC" != 0 ]; then pass "$name: $4: refused (lister exit $LRC, decision exit $DRC)"
  else fail "$name" "$4: the listing is written and the decision accepts it: $(said "$name")"; fi
}
# accepted <case> <package part> <manifest part> <entries> <what>: the decision accepts and counts the manifest's entries.
accepted() {
  local name="$1"
  audit "$1" "$2" "$3" || return
  if [ "$LRC" = 0 ] && [ "$DRC" = 0 ] && grep -qF "; $4 ACCEPTED manifest entries audited, " "$work/$name.decide.out"; then pass "$name: $5: accepted, $4 entries audited"
  else fail "$name" "$5: wanted $4 entries audited; lister exit $LRC, decision exit $DRC: $(said "$name") $(head -1 "$work/$name.lister.err" "$work/$name.decide.err" 2> /dev/null | cut -c1-240 | tr '\n' ' ')"; fi
}

# ---- the gate's part ----
# F1: Ir.doc's term is the writer's (the validation check accepts the package), its compiled code is another document's,
# in which `first` has no parameter; the manifest's row of `first` has lost nonnull(p0) and unshared(p0).
refused compiled doc-compiled drop "the manifest drops the words about a parameter and Ir.doc is compiled as another document (implemented_by)"
# F2: the Tv module's `initialize` block writes the listing in the lister's place; the same manifest.
refused initialize initialize drop "the manifest drops the words about a parameter and the package's initializer writes the listing"
# F3: a listing that names no manifest for the package's document (the lister's line before this task).
refused unnamed doc-compiled honest "a package's document with no manifest input" bare

# F4: the header of scripts/lake.sh and the row of docs/proof-regression.md against the code's starts of `lean`.
header() {
  local hdr row bad="" f fn n
  hdr="$(sed -n '/^# outside the record trees/,/Lake starts, and the tiers/p' "$root/scripts/lake.sh" | sed 's/^# \{0,1\}//' | tr '\n' ' ')"
  row="$(grep -m1 -F '| `scripts/lake.sh [--root DIR] [-C PKG] <lake arguments>` |' "$root/docs/proof-regression.md")"
  [ -n "$hdr" ] || bad="$bad; the header's passage (from 'outside the record trees' to 'Lake starts, and the tiers') is gone"
  for n in 'docs/promise/proof-templates.md section 1' 'scripts/gate-probe.sh' 'scripts/scan_sources.lean' \
           'AchatesProof.TvCheck.Stages.runStage' 'AchatesProof.TvCheck.ReplaySelfTest.compile'; do
    [[ "$hdr" == *"$n"* ]] || bad="$bad; the header does not name $n"
  done
  [[ "$hdr" =~ \ line\ [0-9] ]] && bad="$bad; the header names a start by its line"
  # The code: the probe's start, and every start of the running binary by a Lean program (IO.appPath) of the code trees
  # (scripts/lake.sh itself aside: its header may name the function).
  grep -q '^/usr/bin/env -i -C "\$here/\.\./lean" "\$lean" ' "$root/scripts/gate-probe.sh" || bad="$bad; scripts/gate-probe.sh has no start of \"\$lean\" with an empty environment"
  # The list is of the tree's files as the gate takes them (scripts/gate.sh, tree_files and scratch_make: `git ls-files -co
  # --exclude-standard`, the tracked files and the untracked ones that no ignore rule names), not of the index alone: the deep
  # tier's copy without the left-out paths is a repository with nothing added, where the tracked files are no file at all
  # (C2-T1p; C2-T1j's Red 1). Every path the list reads is in that copy: the pathspec leaves out what the key leaves out
  # (under docs and plan, and *.md), and agents/ is named here, so the key and the copy keep it (its two .toml are read).
  n="$(cd "$root" && git grep --untracked -l 'IO\.appPath' -- ':!docs' ':!plan' ':!tests/fixtures/review' ':!*.md' ':!scripts/lake.sh' | LC_ALL=C sort | tr '\n' ' ')"
  [ "$n" = "lean/AchatesProof/TvCheck/ReplaySelfTest.lean lean/AchatesProof/TvCheck/SelfTest.lean lean/AchatesProof/TvCheck/Stages.lean scripts/scan_sources.lean " ] ||
    bad="$bad; the files of the code trees that start the running binary are: $n"
  for f in "Stages.lean runStage" "ReplaySelfTest.lean compile"; do
    set -- $f
    fn="$(awk '/^(private |unsafe |partial )*def / { for (i = 1; i <= NF; i++) if ($i == "def") name = $(i + 1) } /cmd := \(← IO\.appPath\)/ { print name }' "$root/lean/AchatesProof/TvCheck/$1" | tr '\n' ' ')"
    [ "$fn" = "$2 " ] || bad="$bad; $1 starts the running binary in: $fn(the header names $2)"
  done
  [ "$(grep -c 'IO\.appPath' "$root/scripts/scan_sources.lean")" = 1 ] && grep -q 'IO\.Process\.spawn { cmd := (← IO\.appPath)\.toString, args := #\["--run", script, "--root", dir, "--child"\]' "$root/scripts/scan_sources.lean" ||
    bad="$bad; scripts/scan_sources.lean does not start its workers as the header says (one spawn of the running binary, --run of the script, --root, --child)"
  [ "$(grep -c 'IO\.appPath' "$root/lean/AchatesProof/TvCheck/SelfTest.lean")" = 1 ] && grep -q '"env", (← IO\.appPath)\.toString' "$root/lean/AchatesProof/TvCheck/SelfTest.lean" ||
    bad="$bad; SelfTest.lean's use of the running binary is no argument of a call of scripts/lake.sh"
  # What the passage says of the starts must hold of each one it names: the probe's parent is scripts/gate-probe.sh under
  # `env -i`, which is no call of the script and which the script does not check.
  [[ "$hdr" == *"Each runs the pinned binary and starts beneath a parent checked by this script"* ]] &&
    bad="$bad; the header says of all four starts that each starts beneath a parent checked by this script: the gate probe's parent is not"
  [[ "$hdr" == *"the validation stages use their check-owned reconstruction paths"* ]] &&
    bad="$bad; the header gives the validation stages 'their check-owned reconstruction paths': stage one's LEAN_PATH is the library's build alone"
  [[ "$row" == *"but two starts"* ]] && bad="$bad; docs/proof-regression.md's row of scripts/lake.sh still names two starts"
  [[ "$row" =~ scan_sources\.lean\`\ line\ [0-9] ]] && bad="$bad; docs/proof-regression.md's row names the scan's start by a line"
  grep -F 'Translation-validation records and their audits' "$root/docs/proof-regression.md" | grep -qF "The listing prints the row's words" &&
    bad="$bad; docs/proof-regression.md still says that the listing prints the Ir.entries row's words"
  if [ -z "$bad" ]; then pass "header: scripts/lake.sh's header and the doc's row name the code's starts of lean, each by name, and say of them what holds"
  else fail header "${bad#; }"; fi
}
header

# ---- the deep part ----
if [ "$deep" = 1 ] && wanted words; then
  accepted honest honest honest 2 "the honest package and manifest"
  accepted honest-uncovered uncovered honest 2 "an uncovered method, the honest manifest"
  words form uncovered drop "$GLOBALS" "the second opinion's form on a method with words about a parameter (no theorem, Ir.entries honest, the manifest's words fewer)"
  words form-empty uncovered empty "" "the second opinion's form as written (the manifest's assumes are [])"
  words covered honest drop "$GLOBALS" "a covered method whose manifest words are fewer (the validation check refuses it first on a route)"
  words swap uncovered swap "unshared(0),nonnull(0),$GLOBALS" "the manifest's words in another order"
  words twice uncovered twice "nonnull(0),nonnull(0),unshared(0),$GLOBALS" "a word twice in the manifest"
  words more uncovered more "nonnull(0),unshared(0),clinit_ok,closed_world,no_stack_overflow,no_oom" "a word more in the manifest"
  words short uncovered short "nonnull(0),unshared(0),clinit_ok,no_stack_overflow" "the last word gone from the manifest"
  refused other uncovered other "the manifest's words name a parameter the method does not have"
  accepted table-empty table-empty honest 2 "an empty Ir.entries, the honest manifest (the count is the manifest's)"
  words table-empty-drop table-empty drop "$GLOBALS" "an empty Ir.entries, the manifest's words fewer"
  words table-partial table-partial drop "$GLOBALS" "Ir.entries without the method's row, the manifest's words fewer"
  words table-lies table-lies drop "$GLOBALS" "Ir.entries repeats the manifest's fewer words"
  accepted table-lies-honest table-lies honest 2 "Ir.entries with fewer words, the honest manifest (the table is no input)"
  # A document that lacks the method: with the honest manifest both lines; with no word in the manifest, Sem.expectedWords
  # of an absent method is the empty list too, and the refusal by name alone decides.
  audit lacks doc-lacks honest
  if [ "$LRC" = 0 ] && [ "$DRC" = 1 ] && grep -qF "REFUSED, IR Ir.doc, method $FIRST: the ACCEPTED manifest entry has no method in Ir.doc" "$work/lacks.decide.err"; then
    pass "lacks: an ACCEPTED entry whose method Ir.doc lacks: refused by name"
  else fail lacks "wanted the refusal by name; lister exit $LRC, decision exit $DRC: $(said lacks)"; fi
  audit lacks-empty doc-lacks empty
  if [ "$LRC" = 0 ] && [ "$DRC" = 1 ] && [ "$(grep -c REFUSED "$work/lacks-empty.decide.err")" = 1 ] &&
     grep -qF "REFUSED, IR Ir.doc, method $FIRST: the ACCEPTED manifest entry has no method in Ir.doc" "$work/lacks-empty.decide.err"; then
    pass "lacks-empty: the same with no word in the manifest: the refusal by name alone decides"
  else fail lacks-empty "wanted the one refusal by name; lister exit $LRC, decision exit $DRC: $(said lacks-empty)"; fi
  # inputs/words.ir.json is the IR of inputs/WordsAudit.java.
  mkdir -p "$work/source" && javac -d "$work/source" "$here/inputs/WordsAudit.java" > "$work/source.log" 2>&1 &&
    "$root/bin/achates" extract --classpath "$work/source" --compiler javac --entry "$FIRST" --entry 'review.WordsAudit#zero()I' \
      --out "$work/source.ir.json" >> "$work/source.log" 2>&1 && cmp -s "$work/source.ir.json" "$ir" &&
    pass "source: inputs/words.ir.json is what achates extract writes from inputs/WordsAudit.java" ||
    fail source "inputs/words.ir.json is not the IR of inputs/WordsAudit.java (see $work/source.log)"
  # F1's other instances, and F1's twin: the honest manifest against a document compiled as another is no pass either.
  refused method-compiled method-compiled drop "the manifest drops the words about a parameter and the method record that Ir.doc names is compiled as another (implemented_by)"
  refused doc-init doc-init drop "the manifest drops the words about a parameter and Ir.doc is given another document by an initializer (init)"
  refused compiled-honest doc-compiled honest "the honest manifest against an Ir.doc compiled as another document"
fi

if [ "$deep" = 1 ] && wanted worker; then
  # The real worker of scripts/tv-build.sh on one unit, with its own package, report and memo directories. The emitter is
  # tools/emitter.sh (a wrong emitter whose checker wrote the manifest); TV_LAKE is tools/lake.sh (it answers the library
  # replay's call, one for a run, and logs the listing's arguments); TV_VALIDATION is tools/validation.sh (it logs its
  # arguments and becomes scripts/tv-check.sh).
  # worker_run <tag> <unit> <IR> <honest manifest> <package part> <manifest part>
  worker_run() {
    local tag="$1" unit="$2" t="$work/tv/$1"
    mkdir -p "$t/exp/ir/rv" "$t/exp/manifest/rv" "$t/built/rv/$unit" "$t/deps"
    cp "$3" "$t/exp/ir/rv/$unit.ir.json"
    python3 -I "$plants" manifest "$4" "$t/exp/manifest/rv/$unit.manifest.json" "$6" || { fail "$tag" "the manifest of '$6' was not written"; return 1; }
    : > "$t/lake.log"; : > "$t/validation.log"
    env TV_EXPECTED="$t/exp" TV_BUILT="$t/built" TV_OUT="$t/out" TV_REPORTS="$t/rep" TV_CACHE="$t/cache" TV_DEP_ROOTS="$t/deps" JOBS=1 \
      TV_CLI="$here/tools/emitter.sh" RVE_REAL_CLI="$root/bin/achates" RVE_PLANT="$5" \
      TV_LAKE="$here/tools/lake.sh" RVE_REAL_LAKE="$root/scripts/lake.sh" RVE_LAKE_LOG="$t/lake.log" \
      TV_VALIDATION="$here/tools/validation.sh" RVE_REAL_VALIDATION="$root/scripts/tv-check.sh" RVE_VALIDATION_LOG="$t/validation.log" \
      bash "$root/scripts/tv-build.sh" --root "$root" --fixtures "rv/$unit" > "$t/out.txt" 2> "$t/err.txt"
    echo $? > "$t/status"
    [ "$(grep -c '^replay$' "$t/lake.log")" = 1 ] || fail "$tag" "the stand-in on TV_LAKE answered $(grep -c '^replay$' "$t/lake.log") replay call(s) of the run; its part is one (see $t/lake.log)"
  }
  row() { awk -F'\t' 'found { print; exit } $0 == "packages\taccepted methods\ttheorems built\tfailures\tmemoized" { found = 1 }' "$work/tv/$1/out.txt" | tr '\t' ' '; }
  phase() { sed -n '/^failures by package and phase$/,$p' "$work/tv/$1/out.txt" | sed -n 2p | cut -f2; }
  memos() { find "$work/tv/$1/cache" -type f 2> /dev/null | wc -l; }
  validated() { grep -h '^tv-check: ' "$work/tv/$1/rep"/*.log 2> /dev/null | tail -1; }
  # stopped <tag> <what> [<phase> [<text in the unit's log>]]: the worker fails the unit (at the phase when one is
  # given), exits 1 and stores no pass.
  stopped() {
    local tag="$1" what="$2" want="${3:-}" text="${4:-}" status
    status="$(cat "$work/tv/$tag/status")"
    if [ "$status" != 1 ] || [ "$(row "$tag")" != "1 0 0 1 0" ] || [ "$(memos "$tag")" != 0 ] || { [ -n "$want" ] && [ "$(phase "$tag")" != "$want" ]; }; then
      fail "$tag" "$what: wanted exit 1${want:+ at '$want'} and no stored pass; exit $status, row '$(row "$tag")', phase '$(phase "$tag")', $(memos "$tag") stored; the validation check said '$(validated "$tag")'"
    elif [ -n "$text" ] && ! grep -qF -- "$text" "$work/tv/$tag/rep"/*.log; then
      fail "$tag" "$what: the unit's log lacks '$text'"
    else
      pass "$tag: $what: the worker stops at '$(phase "$tag")' and stores no pass (the validation check said '$(validated "$tag")')"
    fi
  }

  worker_run w-honest words "$ir" "$mf" honest honest
  if [ "$(cat "$work/tv/w-honest/status")" = 0 ] && [ "$(row w-honest)" = "1 2 2 0 0" ]; then pass "w-honest: the honest unit: two entries audited, two theorems, a stored pass"
  else fail w-honest "exit $(cat "$work/tv/w-honest/status"), row '$(row w-honest)', phase '$(phase w-honest)'"; fi
  # The route hands the listing the manifest and the IR it handed the validation check, and the package's own document.
  v="$(awk '$1 == "--manifest" { getline; m = $1 } $1 == "--ir" { getline; i = $1 } END { print m, i }' "$work/tv/w-honest/validation.log")"
  l="$(awk '$1 == "--manifest" { getline; d = $1; getline; m = $1; getline; i = $1 } END { print d, m, i }' "$work/tv/w-honest/lake.log")"
  if [ -n "$v" ] && [ "$l" = "Ir.doc $v" ] && [ "${v%% *}" = "$work/tv/w-honest/exp/manifest/rv/words.manifest.json" ]; then
    pass "w-same: the worker's listing is handed Ir.doc with the manifest and the IR that its validation check was handed"
  else fail w-same "the validation check was handed '$v', the listing '$l'"; fi
  worker_run w-form words "$ir" "$mf" uncovered drop
  stopped w-form "the second opinion's form through the worker" "manifest words or statement audit" "manifest assumes are $GLOBALS, Sem.expectedWords gives $WANT"
  worker_run w-compiled words "$ir" "$mf" doc-compiled drop
  stopped w-compiled "F1: fewer words in the manifest, Ir.doc compiled as another document"
  worker_run w-method words "$ir" "$mf" method-compiled drop
  stopped w-method "F1: fewer words in the manifest, the method record compiled as another"
  worker_run w-init words "$ir" "$mf" doc-init drop
  stopped w-init "F1: fewer words in the manifest, Ir.doc given another document by an initializer"
  worker_run w-initialize words "$ir" "$mf" initialize drop
  stopped w-initialize "F2: fewer words in the manifest, the package's initializer writes the listing"
  worker_run w-elsewhere words "$ir" "$mf" method-elsewhere drop
  stopped w-elsewhere "the method record compiled as another in a module outside the package's five" "validation check" "library.declaration"
  # A golden with a method the emitter does not cover: the manifest's row of that method loses its last word.
  unit=javac/java/tricky/ObjectMethodCalls; m='tricky.ObjectMethodCalls#countOwn(I)I'
  if [ -f "$root/tests/fixtures/expected/ir/$unit.ir.json" ]; then
    worker_run w-real calls "$root/tests/fixtures/expected/ir/$unit.ir.json" "$root/tests/fixtures/expected/manifest/$unit.manifest.json" honest "short:$m"
    stopped w-real "a golden's uncovered method whose manifest row lost no_oom" "manifest words or statement audit" "method $m: manifest assumes are"
  else
    fail w-real "the golden $unit is gone"
  fi
fi

if [ "$deep" = 1 ] && wanted proofs; then
  # `make proofs` on a scratch checkout (the suite, the scripts, the CLI's install, the library with its build, the goldens
  # the models name). One model's method loses its theorem (a wrong emitter, which the model check of step 2 reads too) and
  # its golden manifest row loses the words about its parameter: step 6 validates the model with one method uncovered, and
  # the audit of steps 7 and 9, which is handed the same golden, must refuse the row by document and method.
  R="$work/checkout"; adler=javac/java/tricky/AlgoAdler; m='tricky.AlgoAdler#adler32([B)I'
  mkdir -p "$R/docs/promise" "$R/frontend/cli/build"
  cp -a "$root/lean" "$root/scripts" "$root/bin" "$root/versions.toml" "$R/" && cp -a "$root/docs/promise/proof-templates.md" "$R/docs/promise/" &&
    cp -a "$root/frontend/cli/build/install" "$R/frontend/cli/build/" || fail proofs "the scratch checkout was not copied"
  find "$root/lean/ProofRegression" -name SOURCE | while IFS= read -r s; do
    for f in $(sed -n 's/^ir //p; s/^manifest //p' "$s"); do mkdir -p "$R/$(dirname "$f")"; cp -a "$root/$f" "$R/$f"; done
  done
  golden="$R/tests/fixtures/expected/manifest/$adler.manifest.json"
  # proofs <tag> <package part>: the model of AlgoAdler rewritten by the wrong emitter, then make proofs with it.
  proofs() {
    if ACHATES_CLI="$here/tools/emitter.sh" RVE_REAL_CLI="$root/bin/achates" RVE_PLANT="$2:$m" RVE_ONLY=/AlgoAdler.ir.json \
         bash "$root/scripts/proof-models.sh" --root "$R" --update "$adler" > "$work/proofs-$1.update.log" 2>&1; then
      ACHATES_CLI="$here/tools/emitter.sh" RVE_REAL_CLI="$root/bin/achates" RVE_PLANT="$2:$m" RVE_ONLY=/AlgoAdler.ir.json \
        bash "$root/scripts/proofs.sh" --root "$R" > "$work/proofs-$1.out" 2> "$work/proofs-$1.err"
      echo $? > "$work/proofs-$1.status"
    else
      echo update > "$work/proofs-$1.status"
    fi
  }
  step6() { grep -c '^tv-check: [0-9]* accepted, [0-9]* validated, 1 uncovered$' "$work/proofs-$1.out" 2> /dev/null; }
  if python3 -I "$plants" manifest "$root/tests/fixtures/expected/manifest/$adler.manifest.json" "$golden" "drop:$m"; then
    proofs words uncovered
    line="REFUSED, IR ProofRegression.Models.java.tricky.AlgoAdler.Ir.doc, method $m: manifest assumes are $GLOBALS, Sem.expectedWords gives $WANT"
    if [ "$(cat "$work/proofs-words.status")" = 1 ] && [ "$(step6 words)" = 1 ] && grep -q '^== 9\.' "$work/proofs-words.out" && grep -qF -- "$line" "$work/proofs-words.err"; then
      pass "proofs-words: make proofs validates the model with one method uncovered (step 6) and refuses its golden manifest's fewer words at step 9, by document and method"
    else fail proofs-words "exit $(cat "$work/proofs-words.status"), $(step6 words) model(s) with one uncovered method, last step '$(grep '^== ' "$work/proofs-words.out" 2> /dev/null | tail -1 | cut -c1-60)': $(tail -2 "$work/proofs-words.err" 2> /dev/null | tr '\n' '|' | cut -c1-300)"; fi
    # stopped_at <tag>: the last step make proofs began.
    stopped_at() { grep '^== ' "$work/proofs-$1.out" 2> /dev/null | tail -1 | cut -c1-70; }
    # F1 on this route: the same golden, and the model's Ir.doc compiled as another document. The source scan of step 3
    # reads a model's Ir module (not its Tv module) and refuses the attribute.
    proofs compiled doc-compiled
    if [ "$(cat "$work/proofs-compiled.status")" = 1 ]; then
      pass "proofs-compiled: F1 on make proofs: fewer words in the golden manifest and the model's Ir.doc compiled as another document do not pass; it stops at '$(stopped_at compiled)'"
    else fail proofs-compiled "F1: fewer words in the golden manifest, the model's Ir.doc compiled as another document: wanted exit 1; exit $(cat "$work/proofs-compiled.status"), last step '$(stopped_at compiled)': $(tail -1 "$work/proofs-compiled.out" 2> /dev/null | cut -c1-200)"; fi
    # F2 on this route: the same golden, and the model's Tv module (which step 3 does not read) ends in the initializer.
    proofs initialize initialize
    if [ "$(cat "$work/proofs-initialize.status")" = 1 ]; then
      pass "proofs-initialize: F2 on make proofs: fewer words in the golden manifest and a model's initializer that writes the listing do not pass; it stops at '$(stopped_at initialize)'"
    else fail proofs-initialize "F2: fewer words in the golden manifest, the model's Tv module ends in an initializer that writes the listing: wanted exit 1; exit $(cat "$work/proofs-initialize.status"), last step '$(stopped_at initialize)': $(tail -1 "$work/proofs-initialize.out" 2> /dev/null | cut -c1-200)"; fi
  else
    fail proofs "the golden manifest's plant was not written"
  fi
fi

if [ "$fails" -gt 0 ]; then echo "M12-T7e review: $fails FAIL"; exit 1; fi
echo "M12-T7e review: ok"
