# M12-T9 review set: the build's cases (docs/reviews/M12-T9.md, "The build: round 1"). Sourced by run.sh, which
# gives `root`, `here`, `tmp`, `deep`, `r3_roots`, `ok` and `fail`. Not run on its own.
#
# The property (the request): every declaration that a validated theorem rests on and that a module of its package
# declares is replayed through the kernel with its check forced, from the library's imports, as a step of the
# validation check's program before its item 3, on every route that check runs; `make proofs` replays the suite's
# other declarations the same way; no object that the package's build wrote reaches the kernel; the kernel variant
# and every plant are refused by their rule's name, and the honest package is accepted.
#
# Every package is real: `bin/achates lean` writes it from inputs/plant.ir.json and scripts/lake.sh builds it. A
# plant is a copy of it with one more module (or one module replaced), written by tools/Plant.lean with the
# toolchain's own `saveModuleData` (no kernel ever saw its declarations), compiled by `lean -o` (the kernel
# variant), or changed in one stored word by tools/patch.py. tools/Drive.lean calls the product's own package
# replay (`replayPackage`, the step `validateTerms` starts with) on a package, one process for each; `full` is the
# whole route, scripts/tv-check.sh. The worker cases run scripts/tv-build.sh on stand-ins of its seams
# (tools/worker/). The gate's part is below `---- the gate's part ----`; `run.sh --deep` adds the rest.
export ACHATES_NO_REBUILD=1
# A caller's settings of the worker's seams are not this set's (the gate's steps export theirs).
unset TV_CLI TV_LAKE TV_CHECK_STATEMENTS TV_AUDIT_AXIOMS TV_CHECK_PROOF TV_VALIDATION TV_EXPECTED TV_BUILT TV_OUT TV_REPORTS TV_CACHE TV_DEP_ROOTS JOBS
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t9-review.XXXXXX")"
trap 'rm -rf "$tmp" "$work"' EXIT
T=$'\t'
blib=.lake/build/lib/lean
lk() { bash "$root/scripts/lake.sh" --root "$root" "$@"; }
program() { lk -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" "$@"; }

# ---- the honest package ----
ir="$work/plant.ir.json"; mf="$work/plant.manifest.json"; cp "$here/inputs/plant.ir.json" "$ir"
formed=0
if "$root/bin/achates" check --out "$mf" "$ir" > "$work/check.log" 2>&1 &&
   "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$mf" --out "$work/honest" "$ir" > "$work/make.log" 2>&1 &&
   lk -C "$work/honest" build Types Consts Funs Ir Tv > "$work/honest.build.log" 2>&1; then
  formed=1
else
  fail "B-honest the honest package was not written or built: $(tail -n 3 "$work/check.log" "$work/make.log" "$work/honest.build.log" 2> /dev/null | tr '\n' '|' | cut -c1-300)"
fi

# shared <name>...: one process of tools/Drive.lean --shared (the library imported once, then replayPackage's steps
# by the product's own functions) for the packages; a line for each in $work/shared.out
shared() {
  local n a=()
  for n in "$@"; do a+=("$work/$n"); done
  lk env lean --run "$here/tools/Drive.lean" --shared "$root" "${a[@]}" > "$work/shared.out" 2>&1
  echo $? > "$work/shared.status"
}
# real <name>: the product's replayPackage itself on $work/<name>, a process of its own; its line in $work/<name>.real
real() {
  lk env lean --run "$here/tools/Drive.lean" "$root" "$work/$1" > "$work/$1.real" 2>&1
  echo $? > "$work/$1.real.status"
}
# The cases: `c <name> <ERE of the driver's line after the name> <what>`; judged by `judge <name> <file> <label>`.
names=(); declare -A eres whats
c() { names+=("$1"); eres[$1]="$2"; whats[$1]="$3"; }
judge() {
  local got; got="$(sed -n "s/^$1$T//p" "$2" | head -n 1)"
  if printf '%s\n' "$got" | grep -Eq "^${eres[$1]}"; then ok "B-$1$3 ${whats[$1]}: $(printf '%s' "$got" | cut -c1-150 | tr '\t' ' ')"
  else fail "B-$1$3 ${whats[$1]}: wanted /${eres[$1]}/, got: $(head -n 3 "$2" | cut -c1-300 | tr '\n\t' '| ')"; fi
}
# full <name>: scripts/tv-check.sh on $work/<name>; stdout, stderr and status under $work
full() {
  ( cd "$work" && bash "$root/scripts/tv-check.sh" --package "$work/$1" --manifest "$mf" --ir "$ir" ) > "$work/$1.full.out" 2> "$work/$1.full.err"
  echo $? > "$work/$1.full.status"
}
# refused_full <name> <ERE of the detail> <what>: exit 1, the kernel rule's line with that detail, and no ok line
refused_full() {
  full "$1"
  if [ "$(cat "$work/$1.full.status")" = 1 ] && grep -Eq "^refused$T<package>${T}kernel$T$2" "$work/$1.full.out" &&
     ! grep -q "^ok$T" "$work/$1.full.out" "$work/$1.full.err"; then
    ok "B-$1 (the whole check) $3: $(grep "^refused$T<package>${T}kernel$T" "$work/$1.full.out" | head -n 1 | cut -c1-150 | tr '\t' ' ')"
  else
    fail "B-$1 (the whole check) $3: wanted exit 1, a kernel refusal /$2/ and no ok line; exit $(cat "$work/$1.full.status"): $(tr '\n\t' '| ' < "$work/$1.full.out" | cut -c1-300)"
  fi
}
# planted <name> (<kind> <module>)...: $work/<name>, the honest package with each module's .olean written by
# tools/Plant.lean (a `.lean` file of that name makes it a module of the package, as the program's own plants do)
plant_args=()
planted() {
  local name="$1" kind mod arg; shift
  cp -a "$work/honest" "$work/$name"
  while [ $# -ge 2 ]; do
    kind="$1"; mod="$2"; shift 2; arg=-
    case "$kind" in again*) arg="$work/honest/$blib/$mod.olean" ;; esac
    [ -f "$work/$name/$mod.lean" ] || printf 'import Lean\n' > "$work/$name/$mod.lean"
    plant_args+=("$kind" "$work/$name/$blib/$mod.olean" "$arg")
  done
}
write_plants() {
  [ ${#plant_args[@]} -gt 0 ] || return 0
  lk env lean --run "$here/tools/Plant.lean" "${plant_args[@]}" > "$work/plants.log" 2>&1 ||
    fail "B-plants tools/Plant.lean did not write the plants: $(tr '\n' '|' < "$work/plants.log" | cut -c1-300)"
  plant_args=()
}
K="refused$T<package>${T}kernel$T"

if [ "$formed" = 1 ]; then
  # ---- the gate's part ----
  # The kernel variant (the plan's condition; the design's plant 1): Funs's value changed, the theorem under
  # debug.skipKernelTC with an ill-typed proof. `lean -o` accepts both files; the whole check refuses by `kernel`.
  cp -a "$work/honest" "$work/kernel"
  python3 -I - "$work/kernel" << 'PY' > "$work/kernel.edit.log" 2>&1
import sys
d = sys.argv[1]
funs = open(d + '/Funs.lean').read(); tv = open(d + '/Tv.lean').read()
bad = 'by\n  run_tac do (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)'
assert '.ok 0#32' in funs and 'theorem ' in tv and 'by\n  achates_tv' in tv
open(d + '/Funs.lean', 'w').write(funs.replace('.ok 0#32', '.ok 1#32'))
open(d + '/Tv.lean', 'w').write(tv.replace('theorem ', 'set_option debug.skipKernelTC true in\ntheorem ').replace('by\n  achates_tv', bad))
PY
  if LEAN_PATH="$work/kernel/$blib" lk env lean -R "$work/kernel" -o "$work/kernel/$blib/Funs.olean" "$work/kernel/Funs.lean" > "$work/kernel.build.log" 2>&1 &&
     LEAN_PATH="$work/kernel/$blib" lk env lean -R "$work/kernel" -o "$work/kernel/$blib/Tv.olean" "$work/kernel/Tv.lean" >> "$work/kernel.build.log" 2>&1; then
    refused_full kernel 'rv\.Plant\.value\.tv: \(kernel\) declaration type mismatch' "the kernel variant, which the build accepts"
  else
    fail "B-kernel the kernel variant did not compile (the plant needs the build to accept it): $(tr '\n' '|' < "$work/kernel.edit.log" | cut -c1-200) $(tr '\n' '|' < "$work/kernel.build.log" | cut -c1-300)"
  fi

  # Hand-made files, one process of the writer for all of them.
  lake_name="$(lk env lean --run "$here/tools/Plant.lean" --lake-name 2> /dev/null | sed 's/[.[\*^$]/\\&/g')"
  planted dupbase-bad dupbase-bad Za;   planted dupbase-good dupbase-good Za; planted dupbase-def dupbase-def Za
  planted dupextra-bad dupextra-bad Za; planted rec-thm rec-thm Za;           planted unsafe-ind unsafe-ind Za
  planted quot quot Za;                 planted partial-def partial-def Za;   planted typeintype typeintype Za
  planted cycle cycle-a Za cycle-b Zb;  planted numimport numimport Za;       planted again-proof again-proof Tv
  planted again again Funs
  if [ "$deep" = 1 ]; then
    planted dupbase-type dupbase-type Za; planted dupextra-good dupextra-good Za; planted dupextra-def dupextra-def Za
    planted rec-def rec-def Za;           planted ctor-alone ctor-alone Za;       planted rec-alone rec-alone Za
    planted selfless selfless Za;         planted ctor-missing ctor-missing Za;   planted ctor-kind ctor-kind Za
    planted axiom-unsafe axiom-unsafe Za; planted mvar mvar Za;                   planted fvar fvar Za
    planted loose loose Za;               planted levelmvar levelmvar Za;         planted self self Za
    planted missing cycle-a Za;           planted anonimport anonimport Za;       planted dotdot dotdot Za
    # `missing` is a module of the package (it has a source) with no file; `nobase` is the same import with no
    # source either: a name that no entry owns (M12-T7h: the owner is decided before a file is looked for).
    printf 'import Lean\n' > "$work/missing/Zb.lean"; planted nobase cycle-a Za
    planted module-flag module-flag Za;   planted empty empty Za;                 planted good good Za
    planted again-partial again-partial Funs
  fi
  write_plants

  # 11.2: in the package mode a stored word is never read (the decoder computes it). N2: a module's file that is a link.
  cp -a "$work/honest" "$work/stored-data"
  python3 -I "$here/tools/patch.py" "$work/honest/$blib/Funs.olean" "$work/stored-data/$blib/Funs.olean" expr-data rv.Plant.value > "$work/stored-data.patch.log" 2>&1 ||
    fail "B-stored-data tools/patch.py: $(tr '\n' '|' < "$work/stored-data.patch.log" | cut -c1-200)"
  cp -a "$work/honest" "$work/filelink"; mv "$work/filelink/$blib/Funs.olean" "$work/filelink-Funs.olean"
  ln -s "$work/filelink-Funs.olean" "$work/filelink/$blib/Funs.olean"

  # The gate's packages, one process (the library imported once); the honest package's counts are the measure.
  gate_names="dupbase-bad dupbase-good dupbase-def rec-thm unsafe-ind quot partial-def typeintype cycle numimport again-proof again stored-data filelink"
  shared honest $gate_names
  h_line="$(sed -n "s/^honest$T//p" "$work/shared.out" | head -n 1)"
  h_added="$(printf '%s' "$h_line" | cut -f2)"; h_origins="$(printf '%s' "$h_line" | cut -f5)"
  if printf '%s\n' "$h_line" | grep -Eq "^ok$T[1-9][0-9]*${T}0${T}0$T[1-9][0-9]*\$"; then
    ok "B-honest the product's package replay accepts the honest package ($h_added declarations added, none dropped)"
  else
    fail "B-honest the product's package replay on the honest package (exit $(cat "$work/shared.status")): $(head -n 3 "$work/shared.out" | tr '\n\t' '| ' | cut -c1-300)"
    h_added=0; h_origins=0
  fi
  [ -n "$lake_name" ] || fail "B-dupextra tools/Plant.lean named no theorem of Lake.Util.String"
  same="ok$T$h_added${T}0${T}0$T$h_origins\$"
  # 12.6, a copy against a base module's (the self-test's `dup` plants are two decoded copies): the kept copy is
  # the library's; the package's copy is checked under a fresh name, and only then dropped.
  c dupbase-bad "${K}Nat\\.add_comm: _achates_dup\\.[0-9]+: \\(kernel\\) declaration type mismatch" "a library theorem's name and statement with an ill-typed proof is refused, naming it"
  c dupbase-good "ok$T$h_added${T}0${T}1$T$h_origins\$" "the same with the library's own proof is accepted, one copy checked and dropped"
  c dupbase-def "${K}Nat\\.add_comm: declared twice" "a definition under a library theorem's name is refused"
  c dupbase-type "${K}Nat\\.add_comm: declared twice" "a theorem under a library theorem's name with another statement is refused"
  # the same against a toolchain module that the library lacks (the program's additional import; replayPackage itself)
  c dupextra-bad "$K$lake_name: _achates_dup\\.[0-9]+: \\(kernel\\) declaration type mismatch" "a copy, with an ill-typed proof, of a theorem of a toolchain module that the library lacks is refused, naming it"
  c dupextra-good "ok$T[0-9]+${T}0${T}1$T$h_origins\$" "the same with its own proof is accepted, one copy checked and dropped"
  c dupextra-def "$K$lake_name: declared twice" "a definition under that theorem's name is refused"
  # 12.5: the kinds that the toolchain's replay does not send to the kernel, and a name that the kernel makes itself.
  c rec-thm "${K}rvp\\.I\\.rec: (\\(kernel\\) constant has already been declared|not added by the kernel)" "a theorem under the name of a recursor that the kernel makes is refused"
  c rec-def "${K}rvp\\.I\\.rec: (\\(kernel\\) constant has already been declared|not added by the kernel)" "a definition under a recursor's name is refused"
  c unsafe-ind "${K}No such constructor rvp\\.I\\.mk" "a safe constructor of an inductive marked unsafe is refused"
  c ctor-alone "${K}No such constructor rvp\\.I\\.mk" "a constructor of a library type, alone, is refused"
  c rec-alone "${K}No such recursor rvp\\.I\\.rec" "a recursor alone is refused"
  c quot "${K}rvp\\.q: a quotient constant" "a quotient constant in a file is refused before the replay"
  c selfless "${K}rvp\\.A: inductive not in its all" "an inductive that its own all does not name is refused"
  c ctor-missing "${K}rvp\\.I: missing constructor rvp\\.I\\.mk" "an inductive whose constructor is in no file is refused"
  c ctor-kind "${K}rvp\\.I: missing constructor rvp\\.I\\.mk" "an inductive whose constructor's name is a definition is refused"
  c partial-def "${K}rvp\\.bad: \\(kernel\\) unknown constant 'rvp\\.p'" "a theorem of False that rests on a constant marked partial is refused"
  c axiom-unsafe "${K}rvp\\.bad: \\(kernel\\) unknown constant 'rvp\\.ax'" "a theorem of False from an axiom marked unsafe is refused"
  c typeintype "${K}rvp\\.U: \\(kernel\\) declaration type mismatch" "a definition that no kernel saw (Type : Type) is refused"
  c mvar "${K}rvp\\.m: \\(kernel\\) declaration has metavariables" "a metavariable is refused"
  c fvar "${K}rvp\\.f: \\(kernel\\) declaration has free variables" "a free variable is refused"
  c loose "${K}rvp\\.l: \\(kernel\\)" "a loose bound variable is refused"
  c levelmvar "${K}rvp\\.lm: \\(kernel\\) declaration has metavariables" "a level metavariable is refused"
  # 11.4, 12.1: the closure.
  c cycle "${K}Z[ab]: import cycle" "two package modules that import each other are refused"
  c self "${K}Za: import cycle" "a module that imports itself is refused"
  c missing "${K}Za: import Zb: Zb: no module file" "an import of a module of the package with no file is refused"
  c nobase "${K}Za: import Zb: Zb: not a module of the library" "an import of a name that no entry owns (no source, no file, no root of the library or the toolchain) is refused"
  c numimport "${K}Za: import Za\\.1: Za\\.1: invalid module name" "an import with a numeric component is refused (N1), naming the module that holds it"
  c anonimport "${K}Za: import \\[anonymous\\]: \\[anonymous\\]: invalid module name" "an import of the anonymous name is refused"
  c dotdot "${K}Za: import «\\.\\.»\\.Zb: «\\.\\.»\\.Zb: invalid module name" "an import with a .. component is refused"
  c module-flag "${K}Za: module-system file" "a file marked as one of the module system is refused"
  c filelink "${K}Funs: Funs: real path outside its entry" "a package module whose .olean is a link out of the build entry is refused (N2)"
  # The honest files, changed or written again.
  c again-proof "${K}rv\\.Plant\\.value\\.tv[^:]*: \\(kernel\\) declaration type mismatch" "the honest Tv with its proofs replaced by True.intro is refused"
  c again-partial "${K}rv\\.Plant\\.value\\.tv: \\(kernel\\) unknown constant 'rv\\.Plant\\.value'" "the honest Funs with its function marked partial is refused"
  c again "$same" "the honest Funs written again by the writer is accepted as Lean's file is (the plants' control)"
  c stored-data "$same" "the honest package with a stored Expr.data word changed is accepted as the honest one is (the word is not read)"
  c empty "$same" "one more module with no constant is accepted (a control)"
  c good "ok$T$((h_added + 1))${T}0${T}0$T$((h_origins + 1))\$" "one more module with one true theorem is accepted (a control)"
  for n in $gate_names; do judge "$n" "$work/shared.out" ""; done
  real dupextra-bad; judge dupextra-bad "$work/dupextra-bad.real" ""

  # In the suite mode every stored field of a decoded object is compared (12.3): one changed word each, by the
  # product's decoder (`readModule bytes true`, tools/Strict.lean --stored), then two through the program.
  mkdir -p "$work/suite/src" "$work/suite/honest"; cp "$here/inputs/Sm.lean" "$work/suite/src/Sm.lean"
  if lk env lean -R "$work/suite/src" -o "$work/suite/honest/Sm.olean" "$work/suite/src/Sm.lean" > "$work/suite.build.log" 2>&1; then
    stored_cases='name-hash|rvs.t|Name\.hash: stored
str-length|rvs.t|String\.length: stored
str-term|rvs.t|String\.terminator: stored
expr-data|rvs.t|Expr\.data: stored
value-data|rvs.t|Expr\.data: stored
level-data|rvs.lv|Level\.data: stored
nat-alloc|rvs.big|Nat\.alloc: stored
nat-limbs|rvs.big|Nat\.limbs: stored
binder|rvs.t|enumeration 4 outside
safety|rvs.big|enumeration 3 outside
rc|rvs.t|reference count
tag|rvs.t|unsupported object tag 244
forward|rvs.t|pointer not to an earlier object
root-fields|rvs.t|pointer not to an earlier object'
    stored_files=("$work/suite/honest/Sm.olean"); patched=1
    while IFS='|' read -r kind const _; do
      mkdir -p "$work/suite/$kind"
      python3 -I "$here/tools/patch.py" "$work/suite/honest/Sm.olean" "$work/suite/$kind/Sm.olean" "$kind" "$const" >> "$work/suite.patch.log" 2>&1 || patched=0
      stored_files+=("$work/suite/$kind/Sm.olean")
    done <<< "$stored_cases"
    lk env lean --run "$here/tools/Strict.lean" --stored "${stored_files[@]}" > "$work/stored.out" 2>&1
    missing=""
    grep -qx "honest${T}accepted" "$work/stored.out" || missing="honest"
    while IFS='|' read -r kind const want; do
      grep -Eq "^$kind${T}refused$T.*$want" "$work/stored.out" || missing="$missing $kind"
    done <<< "$stored_cases"
    if [ "$patched" = 1 ] && [ -z "$missing" ]; then
      ok "B-stored the decoder with the suite mode's comparison accepts the honest file and refuses each of 14 files with one stored word changed, naming the field (a name's hash, a string's length and terminator, an expression's and a level's data, a bignum's size and limb address, an enumeration's byte, a reference count, a tag, a forward pointer, a field count)"
    else
      fail "B-stored wanted the honest file accepted and each changed word refused by its field; not so for:$missing: $(tr '\n\t' '| ' < "$work/stored.out" | cut -c1-400) $(tail -n 2 "$work/suite.patch.log" 2> /dev/null | tr '\n' '|')"
    fi
    program --replay-dir "$work/suite/honest" --replay-modules Sm > "$work/suite-honest.out" 2>&1; s1=$?
    program --replay-dir "$work/suite/name-hash" --replay-modules Sm > "$work/suite-hash.out" 2>&1; s2=$?
    if [ "$s1" = 0 ] && grep -Eq '^replay: ok: 3 declarations of 1 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped, with --replay-dir$' "$work/suite-honest.out" &&
       [ "$s2" = 1 ] && grep -Eq '^replay: refused kernel: Sm: .*Name\.hash: stored [0-9]+, computed [0-9]+$' "$work/suite-hash.out"; then
      ok "B-suite the program's suite mode accepts the honest module (its line ends ', with --replay-dir') and refuses the one with a name's stored hash changed: $(cut -c1-60 "$work/suite-hash.out")…"
    else
      fail "B-suite wanted the ok line (exit 0) and the Name.hash refusal (exit 1); exit $s1: $(head -n 1 "$work/suite-honest.out" | cut -c1-200); exit $s2: $(head -n 1 "$work/suite-hash.out" | cut -c1-200)"
    fi
    # 12.2, 12.7: the suite mode's command line.
    program --replay-modules Init > "$work/cl-init.out" 2>&1; c1=$?
    program --replay-dir "$work/suite/honest" --replay-dir "$work/suite/honest" --replay-modules Sm > "$work/cl-twice.out" 2>&1; c2=$?
    program --replay-modules Sm --replay-dir "$work/suite/honest" > "$work/cl-after.out" 2>&1; c3=$?
    program --replay-dir "$root/lean" --replay-modules Sm > "$work/cl-overlap.out" 2>&1; c4=$?
    if [ "$c1" = 1 ] && grep -qx "replay: refused kernel: Init: not the checkout's file" "$work/cl-init.out" && [ "$c2" = 2 ] && [ "$c3" = 2 ] &&
       [ "$c4" = 1 ] && grep -q '^replay: refused kernel: .*: overlapping entries$' "$work/cl-overlap.out" &&
       ! cat "$work"/cl-*.out | grep -q '^replay: ok'; then
      ok "B-line the suite mode refuses a module of the toolchain as a root (not the checkout's file), --replay-dir twice or after the modules (exit 2), and a directory that holds the checkout's build (overlapping entries)"
    else
      fail "B-line exits $c1 $c2 $c3 $c4 (wanted 1 2 2 1): $(cat "$work"/cl-*.out | tr '\n' '|' | cut -c1-400)"
    fi
  else
    fail "B-stored inputs/Sm.lean did not compile: $(tr '\n' '|' < "$work/suite.build.log" | cut -c1-300)"
  fi

  # 11.3, 12.9: the decoder against the toolchain's reader, binder names, binder information and mdata included.
  lk env lean --run "$here/tools/Strict.lean" "$work/honest/$blib"/{Types,Consts,Funs,Ir,Tv}.olean "$work/suite/honest/Sm.olean" \
    "$root/lean/$blib/AchatesExec/Sem/Tv.olean" "$root/lean/$blib/AchatesProof/Tv/Tactic.olean" > "$work/strict.out" 2>&1; st=$?
  if [ "$st" = 0 ] && grep -Eq '^strict: 8 files, [1-9][0-9]* constants, [1-9][0-9]* with a binder in the type, 0 differ$' "$work/strict.out"; then
    ok "B-strict the decoder's constants equal the toolchain reader's, by Expr.equal and field by field, on the honest package's five files, a module of the set and two library modules ($(tail -n 1 "$work/strict.out"))"
  else
    fail "B-strict exit $st: $(tail -n 4 "$work/strict.out" | tr '\n' '|' | cut -c1-400)"
  fi
fi

# ---- the deep worker (scripts/tv-build.sh), on stand-ins of its seams ----
# worker_tree <dir>: a stand-in checkout with one unit, the library's build one file, and the program's main file
worker_tree() {
  mkdir -p "$1/root/tests/fixtures/expected/ir/rv" "$1/root/tests/fixtures/expected/manifest/rv" "$1/root/build/fixtures/rv/a" \
    "$1/root/lean/AchatesProof/TvCheck" "$1/root/lean/.lake/build/lib/lean"
  printf '{"unit":"a"}\n' > "$1/root/tests/fixtures/expected/ir/rv/a.ir.json"
  printf '{"ir_sha256":"%064d"}\n' 0 > "$1/root/tests/fixtures/expected/manifest/rv/a.manifest.json"
  printf 'class a\n' > "$1/root/build/fixtures/rv/a/a.class"
  printf 'def main : IO Unit := pure ()\n' > "$1/root/lean/AchatesProof/TvCheck/Main.lean"
  printf 'compiled library\n' > "$1/root/lean/.lake/build/lib/lean/AchatesProof.olean"
  : > "$1/calls"; : > "$1/lake"; : > "$1/check.lean"
}
# worker <dir> <tag> [VAR=value ...]: the worker on the stand-in checkout, the memo key the script's own (TV_DEP_ROOTS empty)
worker() {
  local t="$1" tag="$2"; shift 2
  env RVM_CALLS="$t/calls" RVM_LAKE="$t/lake" TV_CLI="$here/tools/worker/achates" TV_LAKE="$here/tools/worker/lake" \
    TV_AUDIT_AXIOMS="$here/tools/worker/pass" TV_CHECK_PROOF="$here/tools/worker/pass" TV_VALIDATION="$here/tools/worker/tv-check.sh" \
    TV_CHECK_STATEMENTS="$t/check.lean" TV_DEP_ROOTS= TV_CACHE="$t/cache" JOBS=1 "$@" \
    bash "$root/scripts/tv-build.sh" --root "$t/root" --fixtures "${RVW_GLOB:-rv/a}" > "$t/$tag.out" 2> "$t/$tag.err"
  echo $? > "$t/$tag.status"
}
wrow() { awk -F'\t' 'found { print; exit } $0 == "packages\taccepted methods\ttheorems built\tfailures\tmemoized" { found = 1 }' "$1" | tr '\t' ' '; }

# B2 (12.4: "It takes the digest once the checkout's library is built"). The worker's replay is of `AchatesProof`,
# and the check's L is `AchatesProof`: the worker's Lake call before its first digest must build that module, not
# only the replay program (whose imports do not reach it). With a library source newer than its build, the replay
# otherwise reads the stale build, the first package's Lake build then writes the library's build, and the honest
# run fails by the digest's rule (`--deep`, case `stale`, shows that run on a copy of this checkout).
worker_tree "$work/w-built"
worker "$work/w-built" run
first_build="$(grep -n ' build ' "$work/w-built/lake" | head -n 1)"
replay_at="$(grep -n -- ' --replay-modules AchatesProof$' "$work/w-built/lake" | head -n 1 | cut -d: -f1)"
if [ "$(cat "$work/w-built/run.status")" = 0 ] && [ -n "$replay_at" ] && [ "${first_build%%:*}" -lt "$replay_at" ] &&
   printf '%s\n' "${first_build#*:}" | grep -Eq ' build (.* )?AchatesProof( |$)'; then
  ok "B-built the worker builds the library (AchatesProof) before its first digest and the library replay"
else
  fail "B-built B2: before its first digest and the library replay, the worker's Lake call builds '${first_build#*: }' (exit $(cat "$work/w-built/run.status")): the module AchatesProof, which the replay reads and every package's check imports, is not among its targets"
fi

# B1 (12.4: "A difference fails the run"). A run whose library build changed fails; the same command again, with
# nothing changing, must check the package again: a pass made in the failed run is not a pass of this one.
worker_tree "$work/w-memo"
worker "$work/w-memo" run1 RVM_MUTATE="$work/w-memo/root/lean/.lake/build/lib/lean/AchatesProof.olean"
worker "$work/w-memo" run2
m1="$(cat "$work/w-memo/run1.status") $(wrow "$work/w-memo/run1.out")"; m2="$(cat "$work/w-memo/run2.status") $(wrow "$work/w-memo/run2.out")"
if [ "$m1" != "1 1 1 1 0 0" ] || ! grep -qx "tv-build: FAIL: the library's build changed during the run" "$work/w-memo/run1.err"; then
  fail "B-memo the control: a library build that changes during the run did not fail the run: '$m1': $(tr '\n' '|' < "$work/w-memo/run1.err" | cut -c1-200)"
elif [ "$m2" = "0 1 1 1 0 0" ] && [ "$(wc -l < "$work/w-memo/calls")" = 2 ]; then
  ok "B-memo after a run that failed because the library's build changed, the same command checks the package again (no pass is read from that run)"
else
  fail "B-memo B1: after 'tv-build: FAIL: the library's build changed during the run' (exit 1), the same command exits ${m2%% *} with the row '${m2#* }' (packages, accepted, theorems, failures, memoized) and $(wc -l < "$work/w-memo/calls") call(s) of the validation check in the two runs: the failed run stored the package's pass and this run read it"
fi

# B1's repair, round 2 (the passes are stored by `run`, after its last digest, from the workers' records). Two
# units, two workers at once: a run that the digest's rule fails stores neither pass; a run in which one package
# is refused stores the other's pass and nothing of the refused one; a later run reads exactly the stored passes.
worker_tree "$work/w-memo2"
mkdir -p "$work/w-memo2/root/build/fixtures/rv/b"
printf '{"unit":"b"}\n' > "$work/w-memo2/root/tests/fixtures/expected/ir/rv/b.ir.json"
printf '{"ir_sha256":"%064d"}\n' 1 > "$work/w-memo2/root/tests/fixtures/expected/manifest/rv/b.manifest.json"
printf 'class b\n' > "$work/w-memo2/root/build/fixtures/rv/b/b.class"
w2() { local tag="$1"; shift; RVW_GLOB='rv/*' worker "$work/w-memo2" "$tag" JOBS=2 "$@"
  printf '%s %s; calls %s; stored %s\n' "$(cat "$work/w-memo2/$tag.status")" "$(wrow "$work/w-memo2/$tag.out")" "$(wc -l < "$work/w-memo2/calls")" \
    "$(find "$work/w-memo2/cache" -type f -exec cat {} + 2>/dev/null | LC_ALL=C sort | tr '\t\n' ' |')"; }
n1="$(w2 run1 RVM_MUTATE="$work/w-memo2/root/lean/.lake/build/lib/lean/AchatesProof.olean")"
n2="$(w2 run2 RVM_FAIL_UNIT=b)"
n3="$(w2 run3)"
n4="$(w2 run4)"
if [ "$n1" = "1 2 2 2 0 0; calls 2; stored " ] && [ "$n2" = "1 2 1 1 1 0; calls 4; stored ok rv/a 1 1|" ] &&
   [ "$n3" = "0 2 2 2 0 1; calls 5; stored ok rv/a 1 1|ok rv/b 1 1|" ] && [ "$n4" = "0 2 2 2 0 2; calls 5; stored ok rv/a 1 1|ok rv/b 1 1|" ]; then
  ok "B-memo2 two packages: a run failed by the digest's rule stores no pass, a run with one package refused stores the other's pass only, and later runs read exactly the stored passes"
else
  fail "B-memo2 (exit, row, validation calls so far, the memo's lines) run 1, the library's build changing: '$n1'; run 2, unit b refused: '$n2'; run 3: '$n3'; run 4: '$n4'"
fi

# ---- the deep part (run.sh --deep): by hand, about 20 CPU minutes ----
if [ "$deep" = 1 ] && [ "$formed" = 1 ]; then
  # The deep part reads the suite's build: B-strict (every file) reads each file of it, and B-census is the
  # product's replay of step 5a's roots, which refuses a root with no file. The set builds what it reads (M12-S7:
  # the gate's part read a build that `make proofs` was still making): the suite here, as step 5 of
  # scripts/proofs.sh builds it (run.sh has built the library). A build with nothing to do writes no file.
  suite_lib="$( . "$root/scripts/proof-suite.sh" && printf '%s\n' "$SUITE_LIB" )"
  if [ -n "$suite_lib" ] && lk build "$suite_lib" > "$work/suite.lake.log" 2>&1; then
    ok "B-suite-build the suite is built for the deep part (lake build $suite_lib: $(tail -n 1 "$work/suite.lake.log" | cut -c1-80))"
  else
    fail "B-suite-build lake build ${suite_lib:-<no suite library>} (what B-strict and B-census read) failed: $(tail -n 3 "$work/suite.lake.log" 2> /dev/null | tr '\n' '|' | cut -c1-300)"
  fi
  # Every case through the product's replayPackage itself, a process each (about 2.4 CPU s each).
  for n in "${names[@]}"; do
    [ "$n" = dupextra-bad ] && continue
    real "$n"; judge "$n" "$work/$n.real" " (replayPackage)"
  done
  [ "$(sed -n "s/^dupextra-good$T//p" "$work/dupextra-good.real" | cut -f2)" -gt "$h_added" ] ||
    fail "B-dupextra-good the additional module's constants are not among the replayed ones"
  # The whole check: the honest package, the library-theorem copy, and a constructor's own limit (12.3: never an ok).
  full honest
  if [ "$(cat "$work/honest.full.status")" = 0 ] && [ "$(cat "$work/honest.full.out")" = "ok${T}rv.Plant#value(I)I
tv-check: 1 accepted, 1 validated, 0 uncovered" ]; then ok "B-honest (the whole check) the honest package is accepted"
  else fail "B-honest (the whole check): exit $(cat "$work/honest.full.status"): $(tr '\n\t' '| ' < "$work/honest.full.out" | cut -c1-300)"; fi
  refused_full dupbase-bad 'Nat\.add_comm: _achates_dup\.[0-9]+: \(kernel\) declaration type mismatch' "the library theorem's copy with an ill-typed proof"
  cp -a "$work/honest" "$work/bvar"
  bvar=0
  python3 -I "$here/tools/patch.py" "$work/honest/$blib/Tv.olean" "$work/bvar/$blib/Tv.olean" bvar-big '*' > "$work/bvar.patch.log" 2>&1 && bvar=1
  if [ "$bvar" = 1 ]; then
    full bvar
    if [ "$(cat "$work/bvar.full.status")" = 1 ] && grep -q "^refused$T<package>${T}stage2\\.run$T" "$work/bvar.full.out" && ! grep -q "^ok$T" "$work/bvar.full.out" "$work/bvar.full.err"; then
      ok "B-bvar (the whole check) a bound variable index at the constructor's limit (2^20) ends stage 2 without an ok line: refused by stage2.run"
    else fail "B-bvar (the whole check): exit $(cat "$work/bvar.full.status"): $(tr '\n\t' '| ' < "$work/bvar.full.out" | cut -c1-300)"; fi
  else fail "B-bvar tools/patch.py found no bound variable in the honest Tv: $(tr '\n' '|' < "$work/bvar.patch.log" | cut -c1-200)"; fi
  # Every changed word through the program's suite mode.
  bad=""
  while IFS='|' read -r kind const want; do
    program --replay-dir "$work/suite/$kind" --replay-modules Sm > "$work/suite-$kind.out" 2>&1; s=$?
    { [ "$s" = 1 ] && grep -Eq "^replay: refused kernel: Sm: .*$want" "$work/suite-$kind.out"; } || bad="$bad $kind"
  done <<< "$stored_cases"
  [ -z "$bad" ] && ok "B-suite (every word) the program's suite mode refuses each of the 14 changed files by kernel, naming the field" ||
    fail "B-suite (every word) not refused as wanted:$bad"
  # A module of ordinary Lean (floats, byte arrays, thunks, tasks, macros, an initializer, mutual and nested
  # inductives, bv_omega and omega proofs): the decoder, the comparison and the replay accept it (no honest refusal).
  mkdir -p "$work/feat/src" "$work/feat/o"; cp "$here/inputs/Feat.lean" "$work/feat/src/Feat.lean"
  lk env lean -R "$work/feat/src" -o "$work/feat/o/Feat.olean" "$work/feat/src/Feat.lean" > "$work/feat.build.log" 2>&1
  program --replay-dir "$work/feat/o" --replay-modules Feat > "$work/feat.out" 2>&1; f1=$?
  lk env lean --run "$here/tools/Strict.lean" "$work/feat/o/Feat.olean" > "$work/feat.strict" 2>&1; f2=$?
  if [ "$f1" = 0 ] && grep -q '^replay: ok: [1-9][0-9]* declarations of 1 modules' "$work/feat.out" && [ "$f2" = 0 ]; then
    ok "B-feat a module of ordinary Lean constructs is decoded, compared and replayed: $(cut -c1-110 "$work/feat.out"); $(tail -n 1 "$work/feat.strict")"
  else fail "B-feat exit $f1, $f2: $(head -n 2 "$work/feat.out" | tr '\n' '|' | cut -c1-300) $(tail -n 2 "$work/feat.strict" | tr '\n' '|' | cut -c1-200)"; fi
  # The decoder against the toolchain's reader on every .olean of the checkout's build (about 4.5 CPU minutes).
  mapfile -t all_oleans < <(find "$root/lean/$blib" -name '*.olean' | LC_ALL=C sort)
  lk env lean --run "$here/tools/Strict.lean" "${all_oleans[@]}" > "$work/strict-all.out" 2>&1; sa=$?
  [ "$sa" = 0 ] && ok "B-strict (every file) $(tail -n 1 "$work/strict-all.out")" ||
    fail "B-strict (every file) exit $sa: $(grep -c '^DIFFER' "$work/strict-all.out") differ: $(grep '^DIFFER' "$work/strict-all.out" | head -n 3 | tr '\n' '|' | cut -c1-300)"
  # The product's replay of step 5a's roots against round 3's census of the same inputs (tools/Round3.lean
  # --deep-all): the modules, the copies dropped, the constants not added, and N.
  program --replay-modules "${r3_roots[@]}" > "$work/product.out" 2>&1; p=$?
  lk env lean --run "$here/tools/Round3.lean" --deep-all "$root/lean/$blib" "$root/lean" "${r3_roots[@]}" > "$work/census.out" 2>&1
  p_line="$(grep '^replay: ok: ' "$work/product.out" | sed -n 's/^replay: ok: \([0-9]*\) declarations of \([0-9]*\) modules replayed from the toolchain, \([0-9]*\) unsafe or partial not added, \([0-9]*\) duplicate theorems checked and dropped$/\1 \2 \3 \4/p')"
  c_n="$(grep -a '^R3-deep-replay N: ' "$work/census.out" | sed -n 's/^R3-deep-replay N: \([0-9]*\) constants.*copies not kept: \([0-9]*\)$/\1 \2/p')"
  c_skip="$(grep -a '^R3-deep-replay the replay: ACCEPTED' "$work/census.out" | sed -n 's/.*unsafe or partial not added: \([0-9]*\);.*/\1/p')"
  c_mods="$(grep -a '^R3-deep-fields ' "$work/census.out" | tail -n 1 | sed -n 's/^R3-deep-fields [^:]*: \([0-9]*\) modules.*/\1/p')"
  set -- $p_line $c_n
  if [ "$p" = 0 ] && [ $# = 6 ] && [ "$2" = "$c_mods" ] && [ "$3" = "$c_skip" ] && [ "$4" = "$6" ] && [ $(($1 + $3)) = "$5" ]; then
    ok "B-census the product's replay of step 5a's roots agrees with the census: $(head -n 1 "$work/product.out")"
  else
    fail "B-census exit $p: the product '$(head -n 1 "$work/product.out" | cut -c1-200)'; the census: N and copies '$c_n', not added '$c_skip', modules '$c_mods'"
  fi
  # `stale` (B2 and B1 with nothing standing in): a copy of this checkout, one library source with a theorem more
  # than its build, the worker twice on the plant unit. Wanted: the first run builds the library, replays that
  # build and passes; the second reads its pass.
  co="$work/co"; mkdir -p "$co/docs/promise" "$co/frontend/cli/build" "$co/tv/exp/ir/rv" "$co/tv/exp/manifest/rv" "$co/tv/built/rv/plant" "$co/tv/deps"
  cp -a "$root/lean" "$root/scripts" "$root/bin" "$root/versions.toml" "$co/"; cp "$root/docs/promise/proof-templates.md" "$co/docs/promise/"
  cp -a "$root/frontend/cli/build/install" "$co/frontend/cli/build/"
  cp "$ir" "$co/tv/exp/ir/rv/plant.ir.json"; cp "$mf" "$co/tv/exp/manifest/rv/plant.manifest.json"
  printf '\ntheorem rvStaleLibrary : True := trivial\n' >> "$co/lean/AchatesProof/Templates.lean"
  for r in 1 2; do
    ( cd "$co" && env TV_EXPECTED="$co/tv/exp" TV_BUILT="$co/tv/built" TV_OUT="$co/tv/out" TV_REPORTS="$co/tv/rep" TV_CACHE="$co/tv/cache" \
        TV_DEP_ROOTS="$co/tv/deps" JOBS=1 bash "$co/scripts/tv-build.sh" --root "$co" --fixtures 'rv/plant' ) > "$co/tv/run$r.out" 2> "$co/tv/run$r.err"
    echo $? > "$co/tv/run$r.status"
  done
  s1="$(cat "$co/tv/run1.status") $(wrow "$co/tv/run1.out")"; s2="$(cat "$co/tv/run2.status") $(wrow "$co/tv/run2.out")"
  if [ "$s1" = "0 1 1 1 0 0" ] && [ "$s2" = "0 1 1 1 0 1" ] && [ "$(head -n 1 "$co/tv/run1.out")" = "$(head -n 1 "$co/tv/run2.out")" ]; then
    ok "B-stale a library source newer than its build: the worker builds it, replays that build and passes; the second run reads the pass"
  else
    fail "B-stale B2, B1: on a checkout whose library source is newer than its build, run 1: '$s1' ($(tr '\n' '|' < "$co/tv/run1.err" | cut -c1-120); $(head -n 1 "$co/tv/run1.out" | cut -c1-60)…), run 2: '$s2' ($(head -n 1 "$co/tv/run2.out" | cut -c1-60)…); wanted '0 1 1 1 0 0' then '0 1 1 1 0 1' on one replay line"
  fi
fi
