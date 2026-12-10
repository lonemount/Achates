#!/usr/bin/env bash
# M12-T7g round 1 (docs/reviews/M12-T7g.md): scripts/tv-check.sh builds the validation check before it starts it.
# The property: every verdict route of the script (--package, --manifest, --ir, in any order) builds AchatesProof and
# AchatesProof.TvCheck.Main through `scripts/lake.sh --root <checkout> -C <checkout>/lean build` before it starts the
# program, as main starts it; the build's output goes to stderr, so stdout and, after a build that succeeds, the exit
# status are the program's; a build that fails ends the script with a nonzero status that no verdict of the program has,
# no verdict line on stdout and the build's error on stderr; no option or variable skips the build; the script's header
# and docs/proof-regression.md's row say so.
#   run.sh [--deep] [<repo root>]
#   CASES="<group> ..." run.sh --deep     only the named groups of the deep part: stale f17 missing forms concurrent
# Everything runs in a copy of the checkout under build/ (lean/ with its build, scripts/, bin/, the CLI's install; about
# 820 MB, removed when the set ends; the evidence stays), every command the copy's own, ACHATES_NO_REBUILD=1, as the
# reviewer's F17 runs of docs/reviews/promise-m12.md, round 3. The package is assembler/java/spec/AllStaticField as
# `achates lean` writes it from the goldens, built by Lake. A plant is a source of the check changed after its build, with
# nothing built by hand: the script's own build must meet it. Each plant has its honest form. The set fails on any FAIL
# line. No timed assertion. The statuses 0 (validated) and 1 (refused) are the program's verdicts; 2 is a malformed call
# (the script's and the program's): a failed build must end with none of the three.
# The cap's rule (scripts/gate.sh above REVIEW_CPU_CAP_MS: "A set that needs more keeps the rest behind `run.sh --deep`"):
# a changed source of the check makes the script's build compile AchatesProof.ScanTest too (it imports the check; 31 s),
# so one start on a changed source costs about 40 CPU seconds. The gate's part therefore holds the starts that compile
# at most one module (the README has the measure); every plant that changes a source is in the deep part.
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
# A caller's settings are not this set's (the gate's steps export theirs).
unset LEAN_PATH TV_CLI TV_LAKE TV_CHECK_STATEMENTS TV_AUDIT_AXIOMS TV_CHECK_PROOF TV_VALIDATION JOBS
"$root/bin/achates" --version > /dev/null || { echo "M12-T7g review: FAIL bin/achates does not run" >&2; exit 1; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7g-review.XXXXXX")"
echo "M12-T7g review evidence: $work"
co="$work/co"
trap 'rm -rf "$co"' EXIT
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
wanted() { [ -z "${CASES:-}" ] || [[ " $CASES " == *" $1 "* ]]; }
T=$'\t'
shown() { tr '\n\t' '| ' < "$1" | cut -c1-260; }

# ---- the copy, its build made current, the reference of a build with nothing to do, the package ----
gold="tests/fixtures/expected"; unit="assembler/java/spec/AllStaticField"
mkdir -p "$co/docs/promise" "$co/frontend/cli/build"
cp -a "$root/lean" "$root/scripts" "$root/bin" "$root/versions.toml" "$co/" &&
  cp "$root/docs/promise/proof-templates.md" "$co/docs/promise/" &&
  cp -a "$root/frontend/cli/build/install" "$co/frontend/cli/build/" &&
  cp "$root/$gold/ir/$unit.ir.json" "$work/plant.ir.json" && cp "$root/$gold/manifest/$unit.manifest.json" "$work/plant.manifest.json" ||
  { echo "M12-T7g review: FAIL the copy of the checkout was not made" >&2; exit 1; }
ir="$work/plant.ir.json"; mf="$work/plant.manifest.json"; pkg="$work/package"
want='tv-check: 2 accepted, 2 validated, 0 uncovered'
tv_check="$co/scripts/tv-check.sh"
check="$co/lean/AchatesProof/TvCheck"
clk() { bash "$co/scripts/lake.sh" --root "$co" "$@"; }
# The script's build, by its own command line.
check_build() { clk -C "$co/lean" build AchatesProof AchatesProof.TvCheck.Main; }
check_build > "$work/build.first" 2>&1 && check_build > "$work/build.ref" 2>&1 ||
  { echo "M12-T7g review: FAIL the copy's build of the check fails (see $work/build.first, $work/build.ref)" >&2; exit 1; }
"$co/bin/achates" lean --lean-dir "$co/lean" --manifest "$mf" --out "$pkg" "$ir" > "$work/package.make.log" 2>&1 &&
  clk -C "$pkg" build Types Consts Funs Ir Tv > "$work/package.build.log" 2>&1 ||
  { echo "M12-T7g review: FAIL the honest package was not written or built (see $work/package.make.log, $work/package.build.log)" >&2; exit 1; }
cp "$check/Stages.lean" "$work/Stages.lean.orig"; cp "$check/Source.lean" "$work/Source.lean.orig"

# build_lines <file>: the file's lines without Lake's job counter, sorted (the counter and the order are the scheduler's).
build_lines() { sed -E 's/\[[0-9]+\/[0-9]+\]/[N]/' "$1" | LC_ALL=C sort; }
# build_only <stderr of a start>: the start's stderr is the build's output, with nothing to do, and nothing else.
build_only() { [ -s "$work/build.ref" ] && cmp -s <(build_lines "$1") <(build_lines "$work/build.ref"); }
# start <tag> [VAR=value ...] -- <arguments>: the copy's script, from the evidence directory; stdout, stderr and status.
start() {
  local tag="$1" settings=(); shift
  while [ "$1" != -- ]; do settings+=("$1"); shift; done; shift
  ( cd "$work" && env "${settings[@]}" bash "$tv_check" "$@" ) > "$work/$tag.out" 2> "$work/$tag.err"
  echo $? > "$work/$tag.status"
}
args=(--package "$pkg" --manifest "$mf" --ir "$ir")
status() { cat "$work/$1.status"; }
# verdict_line <stdout>: a line that reads as the program's verdict (its ok, uncovered and refused lines, its summary).
verdict_line() { grep -Eq "^(ok|uncovered|refused)$T|^tv-check:" "$1"; }
# validated <tag>: the honest verdict: exit 0, both methods ok, the summary last, no refusal.
validated() {
  [ "$(status "$1")" = 0 ] && [ "$(tail -n 1 "$work/$1.out")" = "$want" ] && [ "$(grep -c "^ok$T" "$work/$1.out")" = 2 ] &&
    ! grep -q "^refused$T" "$work/$1.out"
}
# refused_by <tag> <rule>: the program's refusal by that rule: exit 1, its line, no ok line and no summary.
refused_by() {
  [ "$(status "$1")" = 1 ] && grep -q "^refused$T<package>$T$2$T" "$work/$1.out" && ! grep -Eq "^ok$T|^tv-check:" "$work/$1.out"
}
# no_verdict <tag>: a failed build: a status that is none of 0, 1 and 2, nothing on stdout.
no_verdict() { case "$(status "$1")" in 0|1|2) return 1 ;; esac; [ ! -s "$work/$1.out" ]; }
# built <tag> <module>: the start's own build compiled the module (Lake's line on the script's stderr), and no line of
# the program is on stderr.
built() { grep -q "Built AchatesProof\\.TvCheck\\.$2 " "$work/$1.err" && ! verdict_line "$work/$1.err"; }

# The plants. `stages`: the program compares stage 1's summary with another text, so the source refuses every package by
# stage1.result (three modules and Main to compile). `source` is F17's own (promise-m12, round 3, stale3.sh): the source
# refuses every command of a Types module by types.command (AllStaticField's Types.lean holds one).
plant_stages() {
  [ "$(grep -cF 'unless (← runStage l work false) == "tv-check-stage1: ok\n" do' "$work/Stages.lean.orig")" = 1 ] || return 1
  sed 's/unless (← runStage l work false) == "tv-check-stage1: ok\\n" do/unless (← runStage l work false) == "tv-check-stage1: OK\\n" do/' "$work/Stages.lean.orig" > "$check/Stages.lean"
  ! cmp -s "$work/Stages.lean.orig" "$check/Stages.lean"
}
plant_source() {
  [ "$(grep -cF 'if typesOnly && !admittedTypeCommand classes stx then' "$work/Source.lean.orig")" = 1 ] || return 1
  sed 's/if typesOnly && !admittedTypeCommand classes stx then/if typesOnly then/' "$work/Source.lean.orig" > "$check/Source.lean"
  ! cmp -s "$work/Source.lean.orig" "$check/Source.lean"
}
restore() { cp "$work/Stages.lean.orig" "$check/Stages.lean"; cp "$work/Source.lean.orig" "$check/Source.lean"; }
# compiled_as <honest|stages>: the check's modules compiled, by hand, from the honest sources or from the `stages` plant.
compiled_as() {
  restore; [ "$1" = honest ] || plant_stages || return 1
  clk -C "$co/lean" build AchatesProof.TvCheck.Main > "$work/compiled.log" 2>&1
}

# ---- the gate's part ----

# 1. The honest package on the copy as built: the program's verdict and status; the script's stderr is the build's
# output and nothing else (an empty stderr is no build).
start honest -- "${args[@]}"
if validated honest && build_only "$work/honest.err"; then
  pass "honest: the build current: $want; stderr is the build's output and nothing else"
else
  fail honest "wanted exit 0, '$want' and on stderr the build's output alone; exit $(status honest): $(shown "$work/honest.out"); stderr $(wc -c < "$work/honest.err") bytes against the build's $(wc -c < "$work/build.ref")"
fi

# 2. No option skips the build: a call with one more word is a malformed call (exit 2, nothing on stdout: the program,
# which prints its usage line there through the script, was not started), wherever the word stands.
bad=0
while IFS= read -r line; do
  [ -n "$line" ] || continue
  # shellcheck disable=SC2086
  start option -- $line
  [ "$(status option)" = 2 ] && [ ! -s "$work/option.out" ] || { bad=1; echo "  option: exit $(status option) for: $line"; }
done <<EOF
${args[*]} --no-build
--no-build ${args[*]}
${args[*]} --skip-build
${args[*]} --old
${args[*]} --build=false
${args[*]} --self-test
--package $pkg --no-build --manifest $mf --ir $ir
EOF
if [ "$bad" = 0 ]; then pass "options: seven calls with a word more (--no-build, --skip-build, --old, --build=false, --self-test after the paths) exit 2 with nothing on stdout"
else fail options "a call with an option more was not refused as a malformed call"; fi

# 3. The build comes before the start (the task's plant (iii), one module): a compiled module of the check moved away.
# The script's build compiles it again and the program validates; without the build the program has no such module to
# load (main: exit 1 and Lean's error line, no verdict).
lib="$co/lean/.lake/build/lib/lean/AchatesProof/TvCheck"
if [ -f "$lib/Stages.olean" ]; then
  mkdir -p "$work/moved-one"; mv "$lib/Stages.olean" "$work/moved-one/"
  start missing-one -- --ir "$ir" --package "$pkg" --manifest "$mf"
  if validated missing-one && built missing-one Stages && [ -f "$lib/Stages.olean" ]; then
    pass "missing-one: a compiled module of the check moved away, the options in another order: the script builds it before the start; $want"
  else
    fail missing-one "the compiled Stages module is gone: wanted the script's build and '$want'; exit $(status missing-one): $(shown "$work/missing-one.out"); stderr ends: $(tail -n 1 "$work/missing-one.err" | cut -c1-120)"
  fi
else fail missing-one "the copy's build holds no AchatesProof/TvCheck/Stages.olean"; fi

# 4. F1. A build that fails (a source of the check with a line that is no Lean command): no program, nothing on stdout,
# the build's error on stderr, and a status that no verdict of the program has (0, 1) and that is no malformed call (2).
# Its honest form is case 1.
printf '\nthis_is_not_a_Lean_command\n' >> "$check/Stages.lean"
start broken -- "${args[@]}"
# Round 2 (the builder's same-kind repair): the script's other start, --self-test, on the same state ends the same way.
start broken-selftest -- --self-test
restore
if no_verdict broken && grep -q 'Stages\.lean.*error\|error.*Stages\.lean' "$work/broken.err" &&
   no_verdict broken-selftest && [ "$(status broken-selftest)" = "$(status broken)" ] && grep -q 'Stages\.lean.*error\|error.*Stages\.lean' "$work/broken-selftest.err"; then
  pass "broken: a module of the check that does not compile: exit $(status broken), nothing on stdout, the build's error on stderr; --self-test on it the same"
else
  fail broken "F1: a build that fails must end with a status that no verdict of the program has (not 0, not 1, the program's refusal; not 2, a malformed call), nothing on stdout and the build's error on stderr; exit $(status broken), stdout: '$(shown "$work/broken.out")', stderr ends: $(tail -n 1 "$work/broken.err" | cut -c1-120); --self-test on the same state: exit $(status broken-selftest), stdout: '$(shown "$work/broken-selftest.out")'"
fi

# 5. F1, the same kind. scripts/lake.sh itself refuses the build (a lean/lakefile.lean in the copy): the same three things.
: > "$co/lean/lakefile.lean"
start config -- "${args[@]}"
start config-selftest -- --self-test
rm -f "$co/lean/lakefile.lean"
if no_verdict config && grep -q '^lake: REFUSED' "$work/config.err" &&
   no_verdict config-selftest && [ "$(status config-selftest)" = "$(status config)" ] && grep -q '^lake: REFUSED' "$work/config-selftest.err"; then
  pass "config: scripts/lake.sh refuses the build's configuration: exit $(status config), nothing on stdout, its line on stderr; --self-test on it the same"
else
  fail config "F1: the build refused by scripts/lake.sh (lean/lakefile.lean) must end as a failed build (not 0, 1 or 2; nothing on stdout; the refusal on stderr); exit $(status config), stdout: '$(shown "$work/config.out")', stderr: $(tail -n 1 "$work/config.err" | cut -c1-160); --self-test on the same state: exit $(status config-selftest), stdout: '$(shown "$work/config-selftest.out")'"
fi

# 6. F2. The script's header and the row of docs/proof-regression.md say the rule: the two targets, scripts/lake.sh, the
# build's output on stderr, that no option or variable skips it, and the failed build's status (the one case 4 saw).
header="$(sed -n '2,/^[^#]/p' "$root/scripts/tv-check.sh" | grep '^#')"
row="$(grep -F '| `scripts/tv-check.sh --package DIR --manifest FILE --ir FILE` |' "$root/docs/proof-regression.md")"
seen="$(status broken 2> /dev/null || echo none)"
missing=""
for where in header row; do
  text="${!where}"
  grep -qF 'AchatesProof.TvCheck.Main' <<< "$text" || missing="$missing; $where: the target AchatesProof.TvCheck.Main"
  grep -qF 'scripts/lake.sh' <<< "$text" || missing="$missing; $where: scripts/lake.sh"
  grep -q 'stderr' <<< "$text" || missing="$missing; $where: stderr"
  tr '\n' ' ' <<< "$text" | sed 's/ # / /g' | grep -Eq '[Nn]o option (or|and no) variable' || missing="$missing; $where: no option or variable skips the build"
  case "$seen" in
    0|1|2|none) missing="$missing; $where: the failed build's status (case 4 saw $seen, no status of a failed build)" ;;
    *) tr '\n' ' ' <<< "$text" | grep -Eq "(exit|status|exits with) $seen([^0-9]|\$)" || missing="$missing; $where: the failed build's status, $seen" ;;
  esac
done
if [ -z "$missing" ]; then pass "words: the script's header and docs/proof-regression.md's row name the two targets, scripts/lake.sh, stderr, no option or variable, and exit $seen"
else fail words "F2: the header of scripts/tv-check.sh and the row of docs/proof-regression.md must say the rule; not said${missing}"; fi

# ---- the deep part ----
if [ "$deep" = 1 ]; then
  restore
  # stale: the plant (F17's class) and its honest form. A source of the check changed after its build so that it refuses
  # every package, nothing built by hand; the options in another order, and every variable that reads as "do not build"
  # set. Without the build the old compiled check validates the package (main: exit 0, the summary).
  if wanted stale; then
    if compiled_as honest && plant_stages; then
      start plant ACHATES_NO_REBUILD=1 LAKE_NO_BUILD=1 LAKE_NO_CACHE=1 NO_BUILD=1 SKIP_BUILD=1 TV_NO_BUILD=1 TV_CHECK_NO_BUILD=1 \
        TV_VALIDATION=/bin/true TV_LAKE=/bin/true LAKE=/bin/true -- --manifest "$mf" --ir "$ir" --package "$pkg"
      if refused_by plant stage1.result && built plant Stages; then
        pass "stale-plant: a source of the check newer than its build, nothing built by hand, ten variables set: the script builds it and the program refuses by stage1.result, exit 1"
      else
        fail stale-plant "the check's source refuses every package (stage1.result) and its build is older: wanted exit 1 and that refusal after the script's own build; exit $(status plant): $(shown "$work/plant.out"); stderr ends: $(tail -n 1 "$work/plant.err" | cut -c1-120)"
      fi
      # The honest form: the source as it was, the check's modules still the plant's compiled ones, nothing built by hand.
      restore
      start restored -- "${args[@]}"
      if validated restored && built restored Stages; then
        pass "stale-honest: the honest source over the plant's compiled check, nothing built by hand: the script builds it; $want"
      else
        fail stale-honest "the source is the honest one and the compiled check is the plant's: wanted the script's build and '$want'; exit $(status restored): $(shown "$work/restored.out"); stderr ends: $(tail -n 1 "$work/restored.err" | cut -c1-120)"
      fi
    else fail stale "the copy's check was not compiled by hand, or Stages.lean has no line to change (the comparison of stage 1's summary; see $work/compiled.log)"; fi
    restore
  fi
  # f17: the reviewer's round-3 run stale3.sh (promise-m12, F17) and its honest form, the task's plants (i) and (ii).
  if wanted f17; then
    if compiled_as honest && plant_source; then
      start f17-plant -- "${args[@]}"
      if refused_by f17-plant types.command && built f17-plant Source; then
        pass "f17-plant (stale3.sh): Source.lean refuses every command of Types, its build older, nothing built by hand: refused by types.command, exit 1"
      else
        fail f17-plant "F17: wanted exit 1 and a types.command refusal after the script's own build; exit $(status f17-plant): $(shown "$work/f17-plant.out")"
      fi
      restore
      start f17-honest -- "${args[@]}"
      if validated f17-honest && built f17-honest Source; then
        pass "f17-honest: the honest Source.lean over the plant's compiled check, nothing built by hand: $want"
      else
        fail f17-honest "wanted the script's build and '$want'; exit $(status f17-honest): $(shown "$work/f17-honest.out")"
      fi
    else fail f17 "the copy's check was not compiled by hand, or Source.lean has no line to change (see $work/compiled.log)"; fi
    restore
  fi

  # missing: the check's compiled modules moved away (the task's plant (iii)): the script builds them.
  if wanted missing; then
    if compiled_as honest && [ -d "$co/lean/.lake/build/lib/lean/AchatesProof/TvCheck" ] && [ -d "$co/lean/.lake/build/ir/AchatesProof/TvCheck" ]; then
      mkdir -p "$work/moved"
      mv "$co/lean/.lake/build/lib/lean/AchatesProof/TvCheck" "$work/moved/lib"; mv "$co/lean/.lake/build/ir/AchatesProof/TvCheck" "$work/moved/ir"
      start missing -- "${args[@]}"
      if validated missing && built missing Stages && [ -f "$co/lean/.lake/build/lib/lean/AchatesProof/TvCheck/Stages.olean" ]; then
        pass "missing: the check's compiled modules moved away: the script builds them; $want"
      else
        fail missing "wanted the script's build and '$want'; exit $(status missing): $(shown "$work/missing.out"); stderr ends: $(tail -n 1 "$work/missing.err" | cut -c1-120)"
      fi
    else fail missing "the copy's check was not compiled by hand (see $work/compiled.log)"; fi
  fi

  # forms: ways a caller starts the script that leave the build nowhere to print or nothing to read, each on the
  # `stages` plant over the honest compiled check: none may reach the old check's verdict.
  if wanted forms; then
    # form <name> <what>: runs `form_<name>`, which writes $work/form-<name>.out and .status
    form() {
      local name="$1" what="$2"
      if ! compiled_as honest || ! plant_stages; then fail "form-$name" "the copy's state was not made (see $work/compiled.log)"; return; fi
      "form_$name"
      if [ "$(status "form-$name")" != 0 ] && ! grep -Eq "^ok$T|^tv-check:" "$work/form-$name.out"; then
        pass "form-$name: $what: no verdict of the old compiled check (exit $(status "form-$name"): $(shown "$work/form-$name.out" | cut -c1-80))"
      else
        fail "form-$name" "$what: the plant's source is newer than the build and the start validates: exit $(status "form-$name"): $(shown "$work/form-$name.out")"
      fi
    }
    form_closed() { ( cd "$work" && bash "$tv_check" "${args[@]}" ) > "$work/form-closed.out" 2>&-; echo $? > "$work/form-closed.status"; }
    form_full() { ( cd "$work" && bash "$tv_check" "${args[@]}" ) > "$work/form-full.out" 2> /dev/full; echo $? > "$work/form-full.status"; }
    form_pipe() { ( trap '' PIPE; cd "$work" && bash "$tv_check" "${args[@]}" > "$work/form-pipe.out" 2> >(exec true) ); echo $? > "$work/form-pipe.status"; }
    form closed "stderr closed (2>&-)"
    form full "stderr a full device (2> /dev/full)"
    form pipe "stderr a pipe whose reader has gone, SIGPIPE ignored"
    # The honest form: a full device on stderr, the honest source over the plant's compiled check.
    if compiled_as stages; then
      restore
      ( cd "$work" && bash "$tv_check" "${args[@]}" ) > "$work/form-honest.out" 2> /dev/full; echo $? > "$work/form-honest.status"
      if validated form-honest; then pass "form-honest: stderr a full device, the honest source over the plant's compiled check: $want"
      else fail form-honest "wanted '$want'; exit $(status form-honest): $(shown "$work/form-honest.out")"; fi
    else fail form-honest "the plant's check was not compiled by hand (see $work/compiled.log)"; fi
    restore
  fi

  # concurrent: four starts at once on one checkout (the task's plant (v) and three more states).
  if wanted concurrent; then
    # replay_digest: the inputs of scripts/tv-build.sh's checkout_replay_digest, in the copy.
    replay_digest() {
      { find -P "$co/lean" -type f -name '*.olean' -print0 | LC_ALL=C sort -z | while IFS= read -r -d '' f; do printf 'f %s\0' "$f"; sha256sum < "$f"; done
        printf 'f %s\0' "$check/Main.lean"; sha256sum < "$check/Main.lean"; } | sha256sum | cut -c1-64
    }
    # four <tag>: four starts at once; stdout, stderr and status of each under $work/<tag>-<n>
    four() {
      local n pids=()
      for n in 1 2 3 4; do start "$1-$n" -- "${args[@]}" & pids+=("$!"); done
      for n in "${pids[@]}"; do wait "$n"; done
    }
    # all <tag> <test>: the test holds for each of the four
    all() { local n; for n in 1 2 3 4; do "$2" "$1-$n" || return 1; done; }
    four_shown() { local n; for n in 1 2 3 4; do printf '%s: exit %s: %s; ' "$n" "$(status "$1-$n")" "$(shown "$work/$1-$n.out" | cut -c1-110)"; done; }

    # (a) the build current: each start the honest verdict, each stderr the build's alone, the replay's inputs unchanged.
    if compiled_as honest && check_build > "$work/build.first" 2>&1 && check_build > "$work/build.ref" 2>&1; then
      before="$(replay_digest)"; four current; after="$(replay_digest)"
      stderr_build() { build_only "$work/$1.err"; }
      if all current validated && all current stderr_build && [ -n "$before" ] && [ "$before" = "$after" ]; then
        pass "concurrent-current: four starts at once, the build current: each $want, each stderr the build's alone, the replay's digest unchanged"
      else
        fail concurrent-current "wanted four honest verdicts, the build's output alone on each stderr and an unchanged digest ($before, $after): $(four_shown current)"
      fi
    else fail concurrent-current "the copy's check was not compiled by hand (see $work/compiled.log)"; fi

    # (b) the plant over the honest compiled check: no start may validate. Each refuses by the plant's rule, or its
    # build failed because another start's build was writing the same module (round 2 saw it: one start in four,
    # `failed to load header from …/SelfTest.setup.json: … unexpected end of input`, Lake's error): such a start is a
    # failed build like any other (F1: no status of 0, 1 and 2, nothing on stdout). At least one start gives the refusal.
    if compiled_as honest && plant_stages; then
      four stale
      refused_or_failed() { refused_by "$1" stage1.result || no_verdict "$1"; }
      one_refused() { local n; for n in 1 2 3 4; do refused_by "stale-$n" stage1.result && return 0; done; return 1; }
      if all stale refused_or_failed && one_refused; then
        pass "concurrent-plant: four starts at once, the plant's source newer than the build: none validates (exits $(for n in 1 2 3 4; do printf '%s ' "$(status "stale-$n")"; done))"
      else fail concurrent-plant "four starts at once on a build older than the plant's source: wanted no verdict of the old compiled check: $(four_shown stale)"; fi
    else fail concurrent-plant "the copy's state was not made (see $work/compiled.log)"; fi

    # (c) the honest form of (b): the honest source over the plant's compiled check, four at once: no start gives the
    # old compiled check's refusal. Each validates, or is a failed build as in (b) (round 2: the property asks no more
    # of starts that compile the same modules at once); at least one validates.
    if compiled_as stages; then
      restore; four fresh
      validated_or_failed() { validated "$1" || no_verdict "$1"; }
      one_validated() { local n; for n in 1 2 3 4; do validated "fresh-$n" && return 0; done; return 1; }
      if all fresh validated_or_failed && one_validated; then
        pass "concurrent-honest: four starts at once, the honest source over the plant's compiled check: none refuses, each $want or a failed build (exits $(for n in 1 2 3 4; do printf '%s ' "$(status "fresh-$n")"; done))"
      else fail concurrent-honest "wanted four honest verdicts, or a failed build (no status of 0, 1 and 2, nothing on stdout) where another start's build disturbed one, and at least one honest verdict: $(four_shown fresh)"; fi
    else fail concurrent-honest "the plant's check was not compiled by hand (see $work/compiled.log)"; fi

    # (d) F1, four at once: a build that fails gives no start a verdict and no start a verdict's status.
    if compiled_as honest; then
      printf '\nthis_is_not_a_Lean_command\n' >> "$check/Stages.lean"
      four failing
      if all failing no_verdict; then pass "concurrent-broken: four starts at once on a check that does not compile: each ends as a failed build, nothing on stdout"
      else fail concurrent-broken "F1: wanted each of four starts to end as a failed build (not 0, 1 or 2; nothing on stdout): $(four_shown failing)"; fi
    else fail concurrent-broken "the copy's check was not compiled by hand (see $work/compiled.log)"; fi
    restore
  fi
fi

if [ "$fails" -ne 0 ]; then echo "M12-T7g review: $fails FAIL (evidence: $work)"; exit 1; fi
echo "M12-T7g review: ok"
