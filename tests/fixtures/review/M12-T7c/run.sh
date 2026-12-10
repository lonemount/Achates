#!/usr/bin/env bash
# M12-T7c round 1 (docs/reviews/M12-T7c.md): the validation check's wiring: scripts/tv-check.sh, the two routes that run it
# (scripts/proofs.sh, the worker of scripts/tv-build.sh), a user's line, the words audit and the listing's module rule.
# The property: the script and the routes add no verdict. The script starts the validation program by the command line of
# the program's review request, hands it paths only, prints on stdout nothing but the program's lines and exits with its
# status; each route runs it on every package and stops on its refusal; the words audit compares the words of each accepted
# entry with Sem.expectedWords; a Sem.tv statement outside a model's Tv module is refused.
#   run.sh [--deep] [<repo root>]
#   CASES="<group> ..." run.sh --deep     only the named groups of the deep part: phase plants worker proofs
# Every package is real: `bin/achates lean` writes it (through tools/emitter.sh where a wrong emitter is the plant),
# scripts/lake.sh builds it, and the program is the checkout's. A plant passes when the route stops where the property says;
# the set fails on any FAIL line. No timed assertion. The gate's part is six cases, about 45 CPU seconds on branch M12-T9
# (the README has the measure, case by case); --deep is about 5 minutes without its `proofs` group, which copies
# lean/ and its build, about 730 MB, into a scratch checkout under build/ and runs `make proofs` there three times, each
# with the real replay of step 5a (about 30 minutes).
# M12-T9 step 2, the set cap's rule (scripts/gate.sh above REVIEW_CPU_CAP_MS; decision "M2-S2" item 6: "A set that needs more
# keeps the rest behind `run.sh --deep`"): with seven cases the part was 62 to 64 CPU seconds against the 60, so the seventh,
# `phase` (20 CPU seconds, two worker runs), is the `phase` group of the deep part, unchanged.
# M12-T9: in every worker run the worker's once-per-run library replay (`--replay-modules AchatesProof`, about 150 CPU
# seconds, the same for every run) is answered by tools/lake.sh on the worker's TV_LAKE seam; every other call of the seam
# goes to the real scripts/lake.sh. No case here tests that replay: `make proofs` (step 5a) and review/M12-T9 do.
# M12-T7g: scripts/tv-check.sh builds the check (AchatesProof, AchatesProof.TvCheck.Main, through scripts/lake.sh) before each
# start, and that build's output is the script's stderr; stdout and, after a build that succeeds, the status stay the
# program's. So where a case was filed with "nothing on stderr" (`honest`, and every plant read by `passed_through`) it now
# wants the script's stderr to be the build's output and nothing else: the driver brings the checkout's build up to date,
# takes that build's output once more (Lake replays the same lines for a build with nothing to do) and compares each
# start's stderr with it, line for line (`build_only`). The program's own stderr is not there: the script sends it to its
# stdout (2>&1), where `same_lines` compares it with the direct start's. Nothing of a case is dropped.
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
# A caller's settings of the worker's seams and of the emitter are not this set's (the gate's steps export theirs).
unset TV_CLI TV_LAKE TV_CHECK_STATEMENTS TV_AUDIT_AXIOMS TV_CHECK_PROOF TV_VALIDATION TV_EXPECTED TV_BUILT TV_OUT TV_REPORTS TV_CACHE TV_DEP_ROOTS
unset ACHATES_CLI TVC_PLANT TVC_ONLY TVC_REAL_CLI TVC_REAL_LAKE TVC_LAKE_LOG JOBS
"$root/bin/achates" --version > /dev/null || { echo "M12-T7c review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7c-review.XXXXXX")"
echo "M12-T7c review evidence: $work"
# The build that scripts/tv-check.sh runs before each start, by its own command line. The first call makes the checkout's
# build current (a start of the script would otherwise print the modules it compiles); the second is the reference: what
# the build prints when it has nothing to do.
check_build() { bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" build AchatesProof AchatesProof.TvCheck.Main; }
check_build > "$work/build.first" 2>&1 && check_build > "$work/build.ref" 2>&1 ||
  { echo "M12-T7c review: FAIL the checkout's build of the check fails (see $work/build.first, $work/build.ref)" >&2; exit 1; }
# build_lines <file>: the file's lines without Lake's job counter, sorted (the counter and the order are the scheduler's).
build_lines() { sed -E 's/\[[0-9]+\/[0-9]+\]/[N]/' "$1" | LC_ALL=C sort; }
# build_only <stderr of a start>: the start's stderr is that build's output and nothing else.
build_only() { [ -s "$work/build.ref" ] && cmp -s <(build_lines "$1") <(build_lines "$work/build.ref"); }
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
wanted() { [ -z "${CASES:-}" ] || [[ " $CASES " == *" $1 "* ]]; }
tv_check="$root/scripts/tv-check.sh"
plants="$here/tools/plants.py"
T=$'\t'

ir="$work/plant.ir.json"; mf="$work/plant.manifest.json"
cp "$here/inputs/plant.ir.json" "$ir"
"$root/bin/achates" check --out "$mf" "$ir" > "$work/check.log" 2>&1 ||
  { echo "M12-T7c review: FAIL achates check on the plant document (see $work/check.log)" >&2; exit 1; }
printf '#!/usr/bin/env bash\nexit 0\n' > "$work/pass.sh"; printf '#!/usr/bin/env bash\nexit 1\n' > "$work/refuse.sh"
chmod +x "$work/pass.sh" "$work/refuse.sh"

# formed <name> [<plant>]: $work/<name>, the plant document's package with the plant's edit, built as the worker builds it.
formed() {
  local name="$1" plant="${2:-$1}"
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$mf" --out "$work/$name" "$ir" > "$work/$name.make.log" 2>&1 &&
    python3 "$plants" edit "$work/$name" "$plant" >> "$work/$name.make.log" 2>&1 ||
    { fail "$name" "the package was not written (see $work/$name.make.log)"; return 1; }
  bash "$root/scripts/lake.sh" --root "$root" -C "$work/$name" build Types Consts Funs Ir Tv > "$work/$name.build.log" 2>&1 ||
    { fail "$name" "the package does not build (see $work/$name.build.log)"; return 1; }
}
# wrapper <tag> <dir to run in> <arguments...>: the script; its stdout, stderr and status under $work.
wrapper() {
  local tag="$1" dir="$2"; shift 2
  ( cd "$dir" && bash "$tv_check" "$@" ) > "$work/$tag.out" 2> "$work/$tag.err"
  echo $? > "$work/$tag.status"
}
# direct <tag> <package> <manifest> <ir>: the review request's line of the program, from the checkout's root; stdout and stderr in one file.
direct() {
  ( cd "$root" && bash scripts/lake.sh --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
      --package "$2" --manifest "$3" --ir "$4" ) > "$work/$1.out" 2>&1
  echo $? > "$work/$1.status"
}
# The program names a scratch directory of its own in a stage line; two runs differ in that name only.
same_lines() { cmp -s <(sed -E 's/tv-check-stages-[0-9]+/tv-check-stages-N/g' "$1") <(sed -E 's/tv-check-stages-[0-9]+/tv-check-stages-N/g' "$2"); }
# passed_through <name> <what> <rule> <manifest>: the script on the plant package gives the program's lines and status: exit 1,
# the rule's refusal on stdout, no ok line, on stderr the build's output and nothing else (M12-T7g; nothing at all before
# it), and on stdout line for line what the request's command prints on its stdout and stderr.
passed_through() {
  local name="$1" what="$2" rule="$3" m="${4:-$mf}" status
  wrapper "$name.w" "$work" --package "$work/$name" --manifest "$m" --ir "$ir"
  direct "$name.d" "$work/$name" "$m" "$ir"
  status="$(cat "$work/$name.w.status")"
  if [ "$status" != 1 ] || [ "$(cat "$work/$name.d.status")" != 1 ]; then
    fail "$name" "$what: the script exits $status, the program $(cat "$work/$name.d.status"); both must be 1"
  elif ! grep -q "^refused$T[^$T]*$T$rule$T" "$work/$name.w.out" || grep -q "^ok$T" "$work/$name.w.out"; then
    fail "$name" "$what: no $rule refusal on the script's stdout, or an ok line: $(tr '\n' '|' < "$work/$name.w.out" | cut -c1-300)"
  elif ! build_only "$work/$name.w.err"; then
    fail "$name" "$what: the script's stderr is not the build's output alone (compare $work/$name.w.err and $work/build.ref): $(diff <(build_lines "$work/build.ref") <(build_lines "$work/$name.w.err") | grep '^[<>]' | head -n 3 | tr '\n' '|' | cut -c1-300)"
  elif ! same_lines "$work/$name.w.out" "$work/$name.d.out"; then
    fail "$name" "$what: the script's output is not the program's (compare $work/$name.w.out and $work/$name.d.out)"
  else
    pass "$name: $what: the script passes the program's $rule refusal and exit 1 through"
  fi
}

# worker_run <tag> <unit glob> [VAR=value ...]: scripts/tv-build.sh on the units of $work/tv, with its own package, report and
# memo directories; the seams are the given ones and TV_LAKE, which is tools/lake.sh: it answers the library replay's call
# (one for a run, counted here: any other number is a FAIL) and hands every other call to the real scripts/lake.sh.
# The summary's row, the failure lines and the memo count are read by `row`, `phase` and `memos`.
mkdir -p "$work/tv/exp/ir/rv" "$work/tv/exp/manifest/rv" "$work/tv/built/rv/plant" "$work/tv/deps"
cp "$ir" "$work/tv/exp/ir/rv/plant.ir.json"; cp "$mf" "$work/tv/exp/manifest/rv/plant.manifest.json"
worker_run() {
  local tag="$1" glob="$2" answered; shift 2
  : > "$work/tv/$tag.lake"
  env TV_EXPECTED="$work/tv/exp" TV_BUILT="$work/tv/built" TV_OUT="$work/tv/out-$tag" TV_REPORTS="$work/tv/rep-$tag" \
    TV_CACHE="$work/tv/cache-$tag" TV_DEP_ROOTS="$work/tv/deps" JOBS=1 TVC_REAL_CLI="$root/bin/achates" \
    TV_LAKE="$here/tools/lake.sh" TVC_REAL_LAKE="$root/scripts/lake.sh" TVC_LAKE_LOG="$work/tv/$tag.lake" "$@" \
    bash "$root/scripts/tv-build.sh" --root "$root" --fixtures "$glob" > "$work/tv/$tag.out" 2> "$work/tv/$tag.err"
  echo $? > "$work/tv/$tag.status"
  answered="$(wc -l < "$work/tv/$tag.lake")"
  [ "$answered" = 1 ] || fail "$tag" "the stand-in on TV_LAKE answered $answered call(s) of the run; its part is one, the library replay (see $work/tv/$tag.lake)"
}
# The summary's row is the line under the summary's header (the worker prints the library replay's line before the summary).
row() { awk -F'\t' 'found { print; exit } $0 == "packages\taccepted methods\ttheorems built\tfailures\tmemoized" { found = 1 }' "$work/tv/$1.out" | tr '\t' ' '; }
phase() { sed -n '/^failures by package and phase$/,$p' "$work/tv/$1.out" | sed -n 2p | cut -f2; }
memos() { find "$work/tv/cache-$1" -type f 2> /dev/null | wc -l; }
# stopped <tag> <what> <phase> [<text in the log>]: the worker fails the unit at the phase, exits 1 and stores no pass.
stopped() {
  local tag="$1" what="$2" want="$3" text="${4:-}" status
  status="$(cat "$work/tv/$tag.status")"
  if [ "$status" != 1 ] || [ "$(row "$tag")" != "1 0 0 1 0" ] || [ "$(phase "$tag")" != "$want" ] || [ "$(memos "$tag")" != 0 ]; then
    fail "$tag" "$what: wanted exit 1 at '$want' and no stored pass; exit $status, row '$(row "$tag")', phase '$(phase "$tag")', $(memos "$tag") stored"
  elif [ -n "$text" ] && ! grep -qF -- "$text" "$work/tv/rep-$tag"/*.log; then
    fail "$tag" "$what: the unit's log lacks '$text'"
  else
    pass "$tag: $what: the worker stops at '$want'"
  fi
}
emitter="TV_CLI=$here/tools/emitter.sh"

# ---- the gate's part ----

if formed honest && formed swap; then
  # 1. The honest package, from another directory than the checkout's, absolute paths: exit 0, the summary, and on stderr
  # the build's output and nothing else (M12-T7g; nothing at all before it).
  want="$(python3 "$plants" expect "$mf" "$work/honest/Tv.lean")"
  wrapper honest.w "$work" --ir "$ir" --manifest "$mf" --package "$work/honest"
  if [ "$(cat "$work/honest.w.status")" = 0 ] && [ "$(tail -n 1 "$work/honest.w.out")" = "$want" ] && build_only "$work/honest.w.err"; then
    pass "honest: the script on the package as written, from another directory: $want"
  else
    fail honest "wanted exit 0, '$want' and on stderr the build's output alone; exit $(cat "$work/honest.w.status"): $(tr '\n' '|' < "$work/honest.w.out" | cut -c1-300); stderr against $work/build.ref: $(diff <(build_lines "$work/build.ref") <(build_lines "$work/honest.w.err") | grep '^[<>]' | head -n 3 | tr '\n' '|' | cut -c1-300)"
  fi

  # 2. P1 of round 1 (the function swapped), the plant the task's entry names: the refusal on stdout, the program's status.
  passed_through swap "P1, binding: the theorem is about another function" statement.term

  # 3. F1. A user's line from the checkout's root with paths relative to it (the form of every other command of the docs).
  # The files exist; the script hands the program the paths as typed and scripts/lake.sh starts the program in lean/, where
  # they name nothing. Passes when the honest package is accepted, or when the script itself says it wants absolute paths
  # (exit 2, nothing on stdout, the program not started); fails when the honest package is refused.
  rel="${work#"$root"/}"
  wrapper relative.w "$root" --package "$rel/honest" --manifest "$rel/plant.manifest.json" --ir "$rel/plant.ir.json"
  status="$(cat "$work/relative.w.status")"
  if [ "$status" = 0 ] && [ "$(tail -n 1 "$work/relative.w.out")" = "$want" ]; then
    pass "relative: the user's line with paths relative to the caller's directory: $want"
  elif [ "$status" = 2 ] && [ ! -s "$work/relative.w.out" ]; then
    pass "relative: the script refuses relative paths itself (exit 2, nothing on stdout)"
  else
    fail relative "F1: the honest package, named by paths relative to the directory the user is in, is refused: exit $status: $(tr '\n' '|' < "$work/relative.w.out" | cut -c1-240)"
  fi
fi

# 4. A call that is not the documented one starts nothing: exit 2, nothing on stdout.
bad=0
while IFS= read -r line; do
  # shellcheck disable=SC2086
  wrapper usage.w "$work" $line
  [ "$(cat "$work/usage.w.status")" = 2 ] && [ ! -s "$work/usage.w.out" ] || { bad=1; echo "  usage: exit $(cat "$work/usage.w.status") for: $line"; }
done <<EOF

--package $work/honest
--package $work/honest --manifest $mf --ir
--package $work/honest --manifest $mf --ir $ir --ir $ir
--package $work/honest --manifest $mf --ir $ir extra
--self-test extra
EOF
if [ "$bad" = 0 ]; then pass "usage: six malformed calls exit 2 with nothing on stdout"; else fail usage "a malformed call was not refused as one"; fi

# 5. F3 (a). The worker, a wrong emitter (P1's package for the plant document), and the decision's seam TV_CHECK_PROOF set to
# a stand-in that passes, as a test of the listing's decision sets it. The validation check is not the decision: the worker
# must still stop at it. (With no seam at all it does: `worker` group of the deep part.)
worker_run seam 'rv/plant' "$emitter" TVC_PLANT=swap TV_CHECK_PROOF="$work/pass.sh"
if [ "$(cat "$work/tv/seam.status")" = 1 ] && [ "$(phase seam)" = "validation check" ] && [ "$(memos seam)" = 0 ] &&
   grep -q "^refused$T[^$T]*${T}statement.term$T" "$work/tv/rep-seam"/*.log; then
  pass "seam: with the decision's seam stubbed the worker still stops P1 at 'validation check'"
else
  fail seam "F3: TV_CHECK_PROOF (the decision's seam) replaced the validation check: P1's package ends exit $(cat "$work/tv/seam.status"), row '$(row seam)', phase '$(phase seam)', $(memos seam) pass stored"
fi

# 6. F3 (b). The two readers of the listing read the records the listing writes and no others: a record of another arity is
# unreadable (exit 2), as the header of each reader says. The control is the same listing in the current records.
H='# check_statements: 5 modules, 2 declarations, 0 without a source range left out, 0 axioms left to the audit, 0 verified, 0 refused, 0 bindings refused; 0 declarations of the library audited'
printf '%s\n' "$H" "entry${T}Ir.doc${T}p.A#f()I${T}clinit_ok${T}clinit_ok" "tv${T}p.A.f.tv" "verdict${T}bindings${T}ok" > "$work/now.listing"
printf '%s\n' "$H" "entry${T}Ir.doc${T}p.A#f()I${T}0${T}clinit_ok${T}clinit_ok" "tv${T}p.A.f.tv${T}p.A#f()I${T}Ir.doc${T}0${T}clinit_ok" "verdict${T}bindings${T}ok" > "$work/old.listing"
readers() { # readers <listing>: the two exit statuses
  bash "$root/scripts/check-proof-statements.sh" --decide --root "$root" --listing "$1" > "$1.decide" 2>&1; printf '%s ' $?
  bash "$root/scripts/audit-axioms.sh" "$1" > "$1.audit" 2>&1; printf '%s' $?
}
now="$(readers "$work/now.listing")"; old="$(readers "$work/old.listing")"
if [ "$now" != "0 0" ]; then fail records "the control listing in the current records is not read: exits $now (see $work/now.listing.decide)"
elif [ "$old" = "2 2" ]; then pass "records: six-field entry and tv records, which the listing does not write, are unreadable to both readers"
else fail records "F3: both readers must find a six-field entry or tv record unreadable (exit 2 2); the decision and the audit exit $old"; fi

# ---- the deep part ----

if [ "$deep" = 1 ] && wanted phase; then
  # F2. The gate part's seventh case until M12-T9 step 2, moved here unchanged under the set cap's rule (the README says why
  # this one). The worker's phase names say what each checks. The name of the phase that runs scripts/audit-axioms.sh is read from a
  # run in which that audit refuses (a stand-in); what the audit admits is read from a real package whose Tv holds a definition
  # on a bv_decide certificate (no Sem.tv theorem rests on it; the validation check is stubbed here, it is not this phase).
  worker_run name 'rv/plant' TV_VALIDATION="$work/pass.sh" TV_AUDIT_AXIOMS="$work/refuse.sh"
  worker_run cert 'rv/plant' "$emitter" TVC_PLANT=sidecert TV_VALIDATION="$work/pass.sh"
  axiom_phase="$(phase name)"
  if [ "$(cat "$work/tv/name.status")" != 1 ] || [ -z "$axiom_phase" ]; then
    fail phase "the worker did not stop at the axiom audit's phase with a stand-in that refuses (exit $(cat "$work/tv/name.status"), see $work/tv/name.out)"
  elif [ "$(cat "$work/tv/cert.status")" = 1 ] && [ "$(phase cert)" = "$axiom_phase" ]; then
    pass "phase: '$axiom_phase' refuses a package that rests on a bv_decide certificate"
  elif [ "$(cat "$work/tv/cert.status")" != 0 ]; then
    fail phase "the package with a certificate in Tv stopped elsewhere: exit $(cat "$work/tv/cert.status"), phase '$(phase cert)' (see $work/tv/rep-cert)"
  else
    case "$axiom_phase" in
      *standard*) case "$axiom_phase" in
          *bv_decide*|*certificate*) pass "phase: '$axiom_phase' names the certificates it admits" ;;
          *) fail phase "F2: the phase named '$axiom_phase' passes a package that rests on $(grep -ho '[^ ]*_native.bv_decide[^ ]*' "$work/tv/rep-cert"/*.log | head -1): the name says the three standard axioms, the audit admits bv_decide's certificates" ;;
        esac ;;
      *) pass "phase: '$axiom_phase' does not claim the three standard axioms alone" ;;
    esac
  fi
fi

if [ "$deep" = 1 ] && wanted plants; then
  # Round 1's plants of both promise reviews and the entry's, each through the script and by the request's line.
  plant() { formed "$1" && passed_through "$@"; }
  plant instance "P2: a Sem.Abs instance in Funs" instance.module
  plant bvdecide "P4: bv_decide under the tv proof" axioms.standard
  plant native "native: native_decide under the tv proof" axioms.standard
  plant missing "missing: no theorem" theorem.missing
  plant empty "empty: no theorem and no entry" theorem.missing
  plant misthm "the method's theorem proved in Funs" theorem.module
  for m in manifest words writes; do python3 "$plants" manifest "$mf" "$work/$m.manifest.json" "$m"; done
  [ -d "$work/honest" ] && for m in manifest:theorem.missing words:statement.term writes:statement.term; do
    cp -a "$work/honest" "$work/${m%%:*}"
    passed_through "${m%%:*}" "the manifest's ${m%%:*} differs, the package as written" "${m##*:}" "$work/${m%%:*}.manifest.json"
  done
fi

if [ "$deep" = 1 ] && wanted worker; then
  # The worker with no seam but the emitter: each plant of a wrong emitter stops at the validation check with the program's line.
  for p in swap:statement.term bvdecide:axioms.standard native:axioms.standard missing:theorem.missing empty:theorem.missing \
           instance:instance.module misthm:theorem.module; do
    worker_run "w-${p%%:*}" 'rv/plant' "$emitter" TVC_PLANT="${p%%:*}"
    stopped "w-${p%%:*}" "a wrong emitter's ${p%%:*}" "validation check" "$T${p##*:}$T"
  done
  # A manifest that is not the checker's never reaches a package: the emitter itself refuses it.
  for m in manifest words writes; do
    python3 "$plants" manifest "$mf" "$work/tv/exp/manifest/rv/$m.manifest.json" "$m"
    cp "$ir" "$work/tv/exp/ir/rv/$m.ir.json"; mkdir -p "$work/tv/built/rv/$m"
    worker_run "w-m-$m" "rv/$m"
    stopped "w-m-$m" "the manifest's $m differs from the checker's" "generation"
  done
  # The listing and the decision alone (the validation check stubbed): a Sem.tv statement outside Tv, four forms.
  for p in misthm misdef misforall mismdata; do
    worker_run "l-$p" 'rv/plant' "$emitter" TVC_PLANT="$p" TV_VALIDATION="$work/pass.sh"
    stopped "l-$p" "the listing alone, $p" "manifest words or statement audit" "rv.Plant.value.tv"
  done
  # The words audit reads the manifest and no longer Ir.entries (the task of the manifest words audit): a row of the table
  # that loses a word, the case `w-row` of this group until then, changes nothing the audit reads, and the same plant on
  # the manifest's row of the same golden's uncovered method is the case `w-real` of that task's review set.
  # The honest package passes, its pass is stored, and the second run reads it.
  worker_run w-honest 'rv/plant'; first="$(cat "$work/tv/w-honest.status") $(row w-honest) $(memos w-honest)"
  worker_run w-honest 'rv/plant'; second="$(cat "$work/tv/w-honest.status") $(row w-honest)"
  if [ "$first" = "0 1 1 1 0 0 1" ] && [ "$second" = "0 1 1 1 0 1" ]; then pass "w-honest: the package as written passes every phase and is memoized"
  else fail w-honest "wanted '0 1 1 1 0 0 1' then '0 1 1 1 0 1'; got '$first' then '$second'"; fi
fi

if [ "$deep" = 1 ] && wanted proofs; then
  # `make proofs` on a scratch checkout: the suite, the scripts, the CLI's install, the library with its build.
  R="$work/checkout"; P="$R/lean/ProofRegression"; adler=javac/java/tricky/AlgoAdler
  mkdir -p "$R/docs/promise" "$R/frontend/cli/build"
  cp -a "$root/lean" "$root/scripts" "$root/bin" "$root/versions.toml" "$R/" && cp -a "$root/docs/promise/proof-templates.md" "$R/docs/promise/" &&
    cp -a "$root/frontend/cli/build/install" "$R/frontend/cli/build/" || fail proofs "the scratch checkout was not copied"
  find "$root/lean/ProofRegression" -name SOURCE | while IFS= read -r s; do
    for f in $(sed -n 's/^ir //p; s/^manifest //p' "$s"); do mkdir -p "$R/$(dirname "$f")"; cp -a "$root/$f" "$R/$f"; done
  done
  proofs() { bash "$root/scripts/proofs.sh" --root "$R" > "$work/proofs-$1.out" 2> "$work/proofs-$1.err"; echo $? > "$work/proofs-$1.status"; }
  mod=ProofRegression.Models.java.tricky.AlgoGcdIter
  stmt="_root_.Sem.tv _root_.$mod.Ir.doc \"tricky.AlgoGcdIter#gcdEuclid(II)I\" _root_.tricky.AlgoGcdIter.gcdEuclid [] [.clinitOk, .noStackOverflow, .noOom]"
  hand() { printf 'import AchatesProof\nimport %s.Tv\n%s : %s := _root_.tricky.AlgoGcdIter.gcdEuclid.tv\n' "$mod" "$1" "$stmt"; }

  # (a) the checkout as it is: every model validated, 54 in all.
  proofs honest
  n="$(grep -c '^tv-check: ' "$work/proofs-honest.out")"; sum="$(sed -n 's/^tv-check: [0-9]* accepted, \([0-9]*\) validated.*/\1/p' "$work/proofs-honest.out" | awk '{ s += $1 } END { print s + 0 }')"
  if [ "$(cat "$work/proofs-honest.status")" = 0 ] && [ "$n" = 9 ] && [ "$sum" = 54 ] && grep -qx 'proofs: ok' "$work/proofs-honest.out"; then
    pass "proofs-honest: make proofs on a copy of the checkout: nine models, 54 validated, ok"
  else fail proofs-honest "exit $(cat "$work/proofs-honest.status"), $n models, $sum validated: $(tail -2 "$work/proofs-honest.err" | tr '\n' '|' | cut -c1-300)"; fi

  # (b) a hand-written file of the suite that states Sem.tv of a model's method: as a theorem the source scan refuses it
  # before any build; as a definition (the scan admits it) the decision refuses it by name.
  hand "theorem handThm" > "$P/HandThm.lean"
  bash "$root/scripts/check-proof-statements.sh" --scan --products-checked --root "$R" > "$work/scan.out" 2> "$work/scan.err"; rc=$?
  if [ "$rc" = 1 ] && grep -qF 'lean/ProofRegression/HandThm.lean:3:0: Lean.Parser.Command.theorem outside admittedKinds' "$work/scan.out" "$work/scan.err"; then
    pass "proofs-hand-theorem: a hand-written Sem.tv theorem is refused by the source scan"
  else fail proofs-hand-theorem "the scan exits $rc: $(head -2 "$work/scan.out" "$work/scan.err" | tr '\n' '|' | cut -c1-300)"; fi
  rm -f "$P/HandThm.lean"
  hand "def handDef" > "$P/HandDef.lean"; hand "def handPi (_u : Unit)" > "$P/HandPi.lean"
  proofs hand
  if [ "$(cat "$work/proofs-hand.status")" = 1 ] && grep -q '^== 9\.' "$work/proofs-hand.out" &&
     grep -qF 'REFUSED, statement handDef has no achates_template attribute' "$work/proofs-hand.err" &&
     grep -qF 'REFUSED, statement handPi has no achates_template attribute' "$work/proofs-hand.err"; then
    pass "proofs-hand-def: a hand-written definition of type Sem.tv (plain, and under a parameter) is refused by the decision"
  else fail proofs-hand-def "exit $(cat "$work/proofs-hand.status"): $(tail -3 "$work/proofs-hand.err" | tr '\n' '|' | cut -c1-300)"; fi
  rm -f "$P/HandDef.lean" "$P/HandPi.lean"
  find "$R/lean/.lake" \( -name 'HandDef*' -o -name 'HandPi*' \) -type f -exec rm -f {} +

  # (c) a wrong emitter: one model's Tv proves its first theorem over a bv_decide certificate, and the model check (step 2)
  # reads the same emitter, so the product is "what the emitter writes now". The axiom audit of step 8 admits the certificate;
  # the route must stop at step 6 with the program's refusal on stdout.
  if ACHATES_CLI="$here/tools/emitter.sh" TVC_REAL_CLI="$root/bin/achates" TVC_PLANT=bvdecide TVC_ONLY=/AlgoAdler.ir.json \
       bash "$root/scripts/proof-models.sh" --root "$R" --update "$adler" > "$work/proofs-update.log" 2>&1; then
    ACHATES_CLI="$here/tools/emitter.sh" TVC_REAL_CLI="$root/bin/achates" TVC_PLANT=bvdecide TVC_ONLY=/AlgoAdler.ir.json proofs plant
    if [ "$(cat "$work/proofs-plant.status")" = 1 ] && grep -q "^refused$T[^$T]*${T}axioms.standard$T" "$work/proofs-plant.out" &&
       grep -q '^== 6\.' "$work/proofs-plant.out" && ! grep -q '^== 7\.' "$work/proofs-plant.out" &&
       grep -qF 'proofs: FAIL: the validation check refused lean/ProofRegression/Models/java/tricky/AlgoAdler' "$work/proofs-plant.err"; then
      pass "proofs-plant: a model whose theorem rests on a bv_decide certificate stops make proofs at step 6, the program's line on stdout"
    else fail proofs-plant "exit $(cat "$work/proofs-plant.status"): $(grep -n '^==' "$work/proofs-plant.out" | tail -1) $(tail -1 "$work/proofs-plant.err" | cut -c1-200)"; fi
  else fail proofs-plant "the plant model was not written (see $work/proofs-update.log)"; fi
fi

if [ "$fails" -gt 0 ]; then echo "M12-T7c review: $fails FAIL"; exit 1; fi
echo "M12-T7c review: ok"
