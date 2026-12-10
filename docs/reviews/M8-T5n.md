status: approved

diff: main...M8-T5n

Base `bc1b72992` (`Merge M8-T5m`); implementation `fea7b3481`.

Implements branch M8-T5's `plan/M8-tasks.md`, M8-T5n;
`docs/notes/m8-t5b-binding.md`, “The tree, the names and the configuration
(round 7)” and Tests item 13; `docs/promise/proof-templates.md` sections 1
and 5 (both texts on M8-T5 `df0c21553750bff41ddde7b9922cc7392623ef8f`).
PLAN.md §4 D7, §11.6 proof-statement rule, §13 check 6.

Review `Scan.judge`'s identifier-leaf rule at every depth, the four names
and the guarded environment census (types and all values, including opaque
and theorem values). Check the quoted/rooted/unqualified/nested plants,
the alias definition, the substring control, and refusal of renaming and
export. `contradiction` meets the existing admission criterion through
Lean's builtin `MVarId.contradiction`; it runs no code supplied by the file.
The three files in `BuildConfig/` must be exactly main's configuration
files, byte for byte, with no extra file. Their enforcement is M8-T5o.

Validation passed: cold root Gradle build; every `make t0` and commit hook;
`lake build AchatesProof` including ScanTest; three configuration comparisons;
exec-keywords; three-prover snapshot, 39 files admitted, 12 statements and
12 witnesses, 24 verified and zero refused; `make proofs`; M8-T7-r5's F1,
F2 and control. Evidence/reproduction: `docs/notes/m8-t5n.md` and its driver.

**Required reviewer action from the task:** review and update
`tests/fixtures/review/M8-T5l/expected/admittedKinds.txt` for
`Lean.Parser.Tactic.contradiction`. The builder has not edited this fixture.
The one foreground gate failed on this exact expectation (61 ok rows, one
failure, three cancellations: Gradle, M4-T1e, generated-code build).
Wall 722.8 s, judged 2,786.7 of 2,400 CPU s; no cap or wall limit ended a
step. It is not a budget-only pass and was not rerun. A complete gate is
still required after the reviewer's update, before acceptance/merge.
Full table and probes: `docs/notes/m8-t5n-gate.md`.

## Round 1 (reviewer, 2026-10-27, on `4a277f542`; implementation `fea7b3481`): rejected

**Property.** Three parts:
- The leaf rule: the scan admits no identifier any of whose name components is `reduceBool`, `reduceNat`,
  `ofReduceBool` or `ofReduceNat`, at any depth of any command. The rule reads the parsed name, and atoms stay inert.
- The measurement: the four names are the measured set. That set is the last components of `Lean.reduceBool`,
  `Lean.reduceNat` and every constant whose type or value refers to them, opaque and theorem values included. It is
  measured over the environment a suite file can have, and the library's own test recomputes it there. Item 2's
  acceptance: "a toolchain or library change that adds a constant fails the build of the test module, the constant
  named".
- The configuration: `lean/AchatesProof/BuildConfig/` holds exactly `main`'s three configuration files, byte for byte.

`contradiction` must meet the list's criterion: Lean's own code closes the goal, and nothing of the file runs.

**Fixtures filed:** `tests/fixtures/review/M8-T5n/` (`run.sh`, about 16 s wall; `reads`: `path lean`). No wall-clock
check, so it is not a `TIMED_REVIEW_SETS` set. Each module must build with plain `lean` and print nothing.
- `Leaf.lean`: 36 plants are refused at the identifier, by `nativeReductionNames`, with the parsed name as the subject.
  The 31 given as source must also be refused at the identifier's own line and column. They cover these positions:
  - terms: a dot identifier, field access, `(x).f`, `|>.f`, a named argument, a structure-instance field, a binder, a
    match arm, `@`, `.{u}`, ``` `` ```, a numeric suffix, `?x`, an anonymous constructor in an `if`;
  - declarations and scopes: a declared name, `where`, `let rec`, a namespace body, `namespace`/`section`/`end` names,
    `open (…)`/`hiding`, a `set_option` name;
  - the library's commands: `achates_theorem`'s `model :=` and `achates_witness`;
  - tactics: under `first` and `▸`, `unfold`, `simp only`, `rw [….eq_def]`, `have` under two `open … in`, `#eval`;
  - hand-built trees: the second `choice` alternative, below a refused node below `choice`, a numeric component, macro
    scopes, and an ident whose raw text is `x` but whose parsed name is `Lean.reduceBool`.

  Controls admitted: `reduceBoolX`, `xreduceNat`, `ofReduceNat'`, `reduceBool_lemma`, a string, a doc comment, and the
  single component `«Lean.reduceBool»`. For the last one a `#check` shows that Lean does not resolve it ("Unknown
  identifier"). Passes on the branch.
- `Census.lean` runs two checks over every module of the package build (`AchatesProof`, `AchatesExec`) and of the
  toolchain (`Init`) whose import the scan admits (713):
  - (1) each must be in the import closure of `AchatesProof.ScanTest`. **Fails on the branch: F1.**
  - (2) the census over all 713 at once gives exactly the four. This passes: only `Lean.ofReduceBool` and
    `Lean.ofReduceNat` refer, of 212,301 constants.
- The shell part of `run.sh`: `BuildConfig/` holds exactly the three names, as regular files, each `cmp`-equal to
  `lean/<name>`. Passes. The blobs are also identical to `main`'s (`87532e69`, `f0c4453c`, `ba8ebf2d`), and `main`
  has not moved from the base.
- `scripts/gate.sh --prove-reads M8-T5n`: in the copy with only `lean/`, Leaf and BuildConfig pass and Census fails with
  the same F1 message as in the checkout. The declaration is enough; the set fails only on F1.

**Plants** (`tools/plants.sh <root> <fresh dir>`; committed, not run by `run.sh`; about 70 s):
- The null edit of `Scan.lean` passes `Leaf.lean`.
- Each of five weakenings fails `Leaf.lean`: last component only; no descent below a refused node; `ofReduceNat`
  dropped; substring match; raw text instead of the parsed name.
- Library plants append `def reviewM8T5nNative (b : Bool) : Bool := Lean.reduceBool b` to a module:
  - in `AchatesProof.CommonSpecs` (inside the closure), the product's `ScanTest.lean`, compiled fresh, fails with
    "native reduction census changed", as it should;
  - in `AchatesProof.Array` it exits 0 (F1). `Census.lean` names the planted constant in both.

**Reviewer action from the task, done:** `tests/fixtures/review/M8-T5l/expected/admittedKinds.txt` gains
`Lean.Parser.Tactic.contradiction`, inserted in the library's order; the header line, `run.sh`'s comment and the README
say why. The criterion holds:
- `Init/Tactics.lean:208`: `syntax (name := contradiction) "contradiction" : tactic` has no configuration item, so no
  `+native` and no `useDecide` switch can come from the file.
- `Lean/Elab/Tactic/BuiltinTactic.lean:315-316`: the tactic calls `MVarId.contradiction`.
- With the default `useDecide := true`, that function reduces `decide p` for a closed hypothesis with `whnf`. This is
  the same reduction of the file's terms as the admitted `decide`, and it reaches compiled code only through a term
  naming `Lean.reduceBool`, which the leaf rule refuses.

M8-T5l's `run.sh` passes again (Lists, Kind, Closure and Loop). Its `tools/plants.sh` null plant anchored on the
docstring this diff rewrote ("Leaves are inert."); I moved the anchor to the new docstring. All 15 plants then behave as
before (40 s).

### F1 — the census does not measure the environment a suite file has

The scan admits an import of any module whose root is `Init`, `AchatesExec` or `AchatesProof`, not only the module
`AchatesProof`. No other reader restricts imports: `scripts/scan_sources.lean`, `check_statements.lean` and
`proof-suite.sh` have no such rule. `ScanTest.lean` imports `AchatesProof` and `AchatesProof.TemplatesTest`, and its
comment says "Measure the widest import environment admitted to a suite file". Thirty of the 713 modules a suite file may
import are outside that closure, so the census never sees them:
- `AchatesProof.Array`, `Compare`, `Sealed`, `Runtime`, `Unsigned`, `Exn`, `Field`, `Jdk`, `JdkGrid`, `JdkGridCmp`,
  `JvmArrays`, `StepShapes`;
- the `Bridge*` and `Fixpoint*` modules, `RegistryChecks`, `ProofSupportAudit`, `ExecImports`, and the
  `Template*Checks` modules.

The three prover heads import two of them today: `AchatesProof.Array` (4 files) and `AchatesProof.Compare` (1).

The scenario: a library change appends a definition whose value is `Lean.reduceBool b` to `AchatesProof/Array.lean`.
The test module, compiled fresh against it, exits 0. The scan admits a suite file that imports `AchatesProof.Array` and
names the definition, since no component is one of the four. Item 2's acceptance, that such a change "fails the build of
the test module, the constant named", therefore holds only for the root's import closure. `Lean.reduceBool` and
`Lean.reduceNat` run a definition's compiled code when reduced, so this is the route the four names exist to close.

There is no route today: `Census.lean`'s own measurement over all 713 finds only the two axioms. F1 is a gap in the
guard against the next library or toolchain change, and the guard is the reason the measurement is a test.

The task text says "`import AchatesProof`, the widest a suite file has", so the premise is the spec's, and the builder
implemented it to the letter. Possible repairs, each of which `Census.lean` accepts:
- the test module imports every module under the admitted library roots, so every such module is in its closure. Lake
  then rebuilds the test when any of them changes. A census that walks the build directory at elaboration would not be
  rebuilt when a module it does not import changes.
- the scan admits only imports inside the measured closure. This would refuse the provers' `AchatesProof.Array` and
  `Compare` imports, so it is a change of the spec.

Owner: builder-trusted (`ScanTest.lean`), or the architect if the admitted imports are to change.

### What I tried that did not break it

- **Spellings of the leaf rule.**
  - Every quoted, rooted, unqualified, nested and hand-built shape listed under `Leaf.lean` is refused.
  - `«Lean.reduceBool»` is one component; it is admitted and does not resolve. `«Lean».«reduceBool»` and
    `open Lean in «reduceBool»` do resolve, and are refused by component.
  - Macro-scoped names keep the written components before `_@`.
  - The alias table of `import AchatesProof` (278 aliases) has no alias to any of the four.
  - `open … renaming`/`only`/`hiding` and `export` are refused by kind.
  - Name literals (`` `x ``) are refused by kind (`quotedName`, `name`). ``` ``x ``` is refused by kind and identifier.
- **Native reduction primitives in v4.34.1.**
  - `Lean.Meta.reduceNative?` (`Lean/Meta/WHNF.lean:980-989`) matches only `Lean.reduceBool` and `Lean.reduceNat`
    applied to a constant.
  - The kernel's C++ is not shipped. Its strings in `libleanshared.so` show only the pair `reduceBool`/`reduceNat`, next
    to "type checker failure, unexpected result value for 'Lean.reduceBool'".
  - `native_decide` and `bv_decide` go through `Lean.Meta.nativeEqTrue` (`Lean/Meta/Native.lean`), which runs
    `evalConst` on a closed term and adds an `_native.<tactic>.ax_<n>` axiom. Their kinds are outside the list, or the
    term is Lean's checker on Lean's certificate.
  - `Lean/Util/TestExtern.lean` builds a `reduceBool` term, but only for `test_extern`, which is outside the list.
- **What the census sees.**
  - A non-module importer loads every module at `OLeanLevel.private` (`importModulesCore`, `globalLevel == .private`
    implies `importAll`). The test therefore sees private declarations and theorem and opaque bodies, and so does a
    non-module suite file's build.
  - Every `Init.*` module (649) is in the closure of `import AchatesProof`.
  - Recursor rules are not inspected, but they are made from constructor types, which are.
  - A theorem whose proof applies `Lean.ofReduceBool` without a `reduceBool` subterm is not measured. Using it reduces
    nothing.
- **The snapshot.** I reran the builder's `docs/notes/m8-t5n/snapshot.py`, retargeted to `build/rv5n/snap1`. Prover
  heads `9d034924e`, `132a3b71e` and `c8f261e6e` equal the pins. Results: scan 0 (39 files admitted), build 0,
  `make proofs` 0, M8-T7-r5 `run.sh` 0, exec-keywords 0. The listing has 12 statements, 12 witnesses, 24 verified and
  0 refused.
- **Other sets on the branch:** M8-F1, M8-T1b, M8-T5e, M8-T5i, M8-T5j and M8-T5l all pass.

I did not run `make gate`. This set fails on F1 by design, and the merge needs a complete gate after the repair (the
request says so).

### Observations (not findings)

- **O1** (architect): the census's two roots are fixed by name. A toolchain that adds a third native-reduction
  primitive would not be measured by the test. For v4.34.1 I read it as two (above). This belongs to the toolchain
  upgrade's reading of the round-7 measurement.
- **O2** (architect, promise text): `proof-templates.md` section 5 and the binding note's "The names" say `bv_decide`'s
  term names `Lean.ofReduceBool`. In v4.34.1 it uses `Lean.Meta.nativeEqTrue` and an `_native.bv_decide.ax_<n>` axiom.
  No `Lean/` or `Std/` source names `ofReduceBool` outside `Init/Core.lean`. The conclusion stands: the file names none
  of the four, and Lean's checker runs on Lean's certificate.

## Round 2 repair (builder-trusted, 2026-10-27)

F1: `ScanTest` now statically imports every other `AchatesProof` submodule;
the closure covers all 713 admitted library/toolchain modules, and Lake
tracks their changes. The four-name comparison and scan rules are unchanged.
No fixture was edited. Leaf, Census and BuildConfig pass; the reviewer's
plants all behave as expected, including the previously missed `Array`
referrer, which now fails `ScanTest` and names the constant.

The single foreground gate reached its fixed wall limit on a busy host
(load 7.22), ending generated-code compilation and M5-T2c while they were
progressing; recorded under the session's busy-host rule, not rerun.
29 rows ran and passed, 63 memoized, two over limit, 76 not started;
Gradle's 42 test tasks all executed. This is not a complete green gate.
Evidence, exact table, progress observations and raw-log hashes:
`docs/notes/m8-t5n-round2.md`. Final `make t0`: passed (9.6 s tier wall);
the pre-commit hook repeats it.

## Round 2 (reviewer, 2026-10-27, on `7b239a4c0`; repair `7b239a4c0`): rejected

**Property.** As in round 1. Round 2 tests item 2's acceptance most closely: "a toolchain or library change that adds a
constant fails the build of the test module, the constant named". Such a constant is one whose type or value refers to
`Lean.reduceBool` or `Lean.reduceNat`, and the change may be made in any module a suite file can import.

**F1 is closed.**
- `ScanTest.lean` now imports the root and every other module under `lean/AchatesProof/`. The list is exactly the
  source tree, minus `ScanTest` itself, plus the root: I diffed the 45 entries of `find lean/AchatesProof -name '*.lean'`
  against its 45 imports.
- `Census.lean` (1) passes over all 713 admitted modules.
- `tools/plants.sh`: the plain `Array` row, which was WRONG in round 1, now makes the freshly compiled `ScanTest.lean`
  fail and name `reviewM8T5nNative`, and so does the `CommonSpecs` row.
- The null `Scan.lean` edit passes `Leaf.lean`, and each of the five weakenings still fails it.

**Fixtures filed in this round** (`tests/fixtures/review/M8-T5n/`):
- `run.sh`, new **collide step** (F2). It copies `CommonSpecs.lean` and adds two definitions:
  `def ReviewM8T5n.Hide.reduceBool (b : Bool) : Bool := Lean.reduceBool b` and
  `def reviewM8T5nWrap (b : Bool) : Bool := ReviewM8T5n.Hide.reduceBool b`. It compiles the copy alone, beside links to
  the package's other oleans. The product's `ScanTest.lean`, compiled fresh against that library, must then fail and
  name `ReviewM8T5n.Hide.reduceBool`. **Fails on the branch.**
- `Census.lean` (2) now also compares whole names: the measured constants must be exactly `Lean.reduceBool`,
  `Lean.reduceNat`, `Lean.ofReduceBool` and `Lean.ofReduceNat`. It passes.
- `tools/plants.sh`: the library rows take a kind (`plain` or `collide`), and their checks require the constant to be
  named, not one message text. New row `collide Array collide`: it reports WRONG on the branch (ScanTest exit 0). In
  that row the scan admits a suite file that names `reviewM8T5nWrap`, and `Census.lean` names the referrer. All nine rows
  take about 100 s.
- README updated.
- `run.sh` now takes about 30 s wall (28 CPU s): 14 s for Census's import of every module and 14 s for the collide
  step's compile. No check in it has a wall-clock limit, so it is not a `TIMED_REVIEW_SETS` set.
- `scripts/gate.sh --prove-reads M8-T5n`: in the copy that holds only `lean/`, the set fails only at the collide step,
  with the same F2 message. The declaration holds.

### F2 — the census compares last components, so a new referrer with a colliding last component is not measured

`ScanTest.lean` collects the constants whose type or value refers to `Lean.reduceBool` or `Lean.reduceNat`. It then
compares only the set of their last components with `nativeReductionNames`. A new referrer whose last component is
already one of the four therefore leaves that set unchanged, and the test stays green.

The scenario: a library change adds `def ReviewM8T5n.Hide.reduceBool (b : Bool) : Bool := Lean.reduceBool b` and a
wrapper, `def reviewM8T5nWrap (b : Bool) : Bool := ReviewM8T5n.Hide.reduceBool b`.
- `ScanTest.lean` compiled fresh against it exits 0 and prints nothing.
- The scan admits a suite file containing `def probe (b : Bool) := reviewM8T5nWrap b`: no component of that name is one
  of the four.
- The wrapper's value names only the referrer, and the referrer's value names `Lean.reduceBool`. Nothing measures the
  wrapper, so the suite reaches `Lean.reduceBool` by unfolding a name that is never measured.

The collision needs no contrived name. A helper `private def reduceBool (b : Bool) : Bool := Lean.reduceBool b` inside
`namespace AchatesProof` is named `_private.<module>.0.AchatesProof.reduceBool`, and its last component is `reduceBool`.
I checked this with `Name.components`. The same holds for a toolchain constant such as `Lean.Kernel.reduceBool`.

There is no route today: over all 713 modules, the measured whole names are exactly the four. Like F1, this is a gap in
the guard against the next library or toolchain change. Item 2 says "requires the set of last components of the
result to equal `nativeReductionNames` exactly", and the builder implemented that to the letter. Its acceptance, that
the change "fails the build of the test module, the constant named", does not hold for this change.

Repairs (the collide step requires only that the build fails and names the referrer, so it accepts either):
- Keep the component comparison, and also require the measured constants to be exactly `Lean.reduceBool`,
  `Lean.reduceNat`, `Lean.ofReduceBool` and `Lean.ofReduceNat` by whole name. I tried this in a copy of `ScanTest.lean`
  compiled under its own module name (`lean -R`). It builds clean on the branch, and against the plant it fails with
  "native reduction census changed: constants [Lean.reduceNat, ReviewM8T5n.Hide.reduceBool, …]".
- Or close the measured set transitively: add every constant whose type or value refers to a measured constant, until
  nothing is added. The wrapper's own component `reviewM8T5nWrap` then changes the set.

Owner: builder-trusted (`ScanTest.lean`). The whole-name check adds to item 2's comparison and replaces nothing. If
item 2's text should say so, that is the architect's.

### What I tried that did not break it (round 2)

- **Coverage of the repaired import list.** See "F1 is closed" above.
- **The scan cases in the wider environment.** `ScanTest`'s scan cases now parse in an environment that holds every
  module. The cases did not change in this round, and in round 1 they passed in the narrower environment of
  `import AchatesProof` + `TemplatesTest`. The real scan (`scan_sources.lean`) still parses each file in the file's own
  closure.
- **A module added later** (O3 below). I planted a new `AchatesProof.ReviewM8T5nNew` holding a referrer, in an olean
  directory beside links to the package's.
  - `ScanTest.lean`, which does not import it, exits 0.
  - `Census.lean`, pointed at that directory, fails over 714 modules and names `reviewM8T5nNewNative`.
- **Name literals.** The census reads `Expr.const` only, so a builder that makes the term from a name is invisible to
  it. Over the same environment (the 64 package modules and their closure; 212,301 constants), three constants hold
  `reduceBool`, `reduceNat`, `ofReduceBool` or `ofReduceNat` as a string literal:
  - `AchatesProof.Scan.nativeReductionNames`;
  - `Lean.elabTestExtern` (`test_extern`, a kind outside the list);
  - `Lean.Meta.reduceNative?` (the matcher, which acts only on a term that already names a root).

  Round 1 read all three.
- **Other sets on the branch.** M8-F1, M8-T1b, M8-T5e, M8-T5i, M8-T5j and M8-T5l all pass on `7b239a4c0`.

I did not run `make gate`. The set fails on F2 by design. The builder's round-2 gate ended at the wall limit with 76
rows not started, so the merge still needs a complete gate after the repair.

### Observations (not findings)

- **O3** (builder-trusted, architect): `ScanTest`'s import list is written by hand. A module added later under
  `lean/AchatesProof/` that is neither listed there nor imported by the root leaves the test green. This set's
  `Census.lean` (1) catches it at the gate: the set's key reads `lean`, and the test's comment points at the set. No
  form of the test can see a module it does not import, so this set is that guard. Removing or narrowing it would
  reopen F1 for new modules.
- **O1 and O2** from round 1 stand.


## Round 3 repair (builder-trusted, 2026-10-27)

F2: `ScanTest` now also compares the measured full names with the exact
four pinned constants in both directions, retaining the component check.
A new referrer with a colliding last component fails and is named in the
diagnostic. No fixture changes.

The library, every M8-T5n check (including collide), all nine plant rows and
`make t0` pass. The single foreground `make gate` finished every step:
all 174 rows passed (65 memoized), including all 150 review sets; no cap
or wall-limit stop. It exceeded only the CPU budget (wall 1,726.9 s;
judged 3,372.0 of 1,200 CPU s), which counts under CLAUDE.md and is not
rerun. Full table, timings and Lean API notes: `docs/notes/m8-t5n-round3.md`.
Diff remains `main...M8-T5n`; repair base `299ddf5ad`.

## Round 3 (reviewer, 2026-10-27, on `454ca8000`; repair `454ca8000`): approved

**Property.** As in rounds 1 and 2. Item 2's acceptance is "a toolchain or library change that adds a constant fails the
build of the test module, the constant named". Here that constant is one whose type or value refers to `Lean.reduceBool`
or `Lean.reduceNat`, in any module a suite file can import, whatever its last component.

**F2 is closed.** The repair adds one check to `ScanTest.lean`'s census. The measured constants must now equal
`Lean.reduceBool`, `Lean.reduceNat`, `Lean.ofReduceBool` and `Lean.ofReduceNat` by whole name, in both directions. The
component check stays, so `nativeReductionNames` is still pinned to the measurement. Together the two checks mean that
any new constant whose type or value names a root fails the test, under any name, and the error lists it. Nothing else
in the trusted paths changed: `Scan.lean`, `BuildConfig/` and the import list are as in round 2.
- `run.sh` passes: Leaf, Census, collide and BuildConfig all ok, in 29.8 s wall and 29.8 CPU s. The collide step, which
  failed in round 2, now gets a failing build of `ScanTest.lean` that names `ReviewM8T5n.Hide.reduceBool`.
- `tools/plants.sh` passes. All 15 rows behave as their row says, including the collide row that was WRONG in round 2.
- `scripts/gate.sh --prove-reads M8-T5n` passes in a copy holding only what the set declares.
- The import list still equals the source tree minus `ScanTest`, plus the root (45 entries).

**Fixtures filed in this round** (`tests/fixtures/review/M8-T5n/`). There is no new finding, so these are pins only. Both
are in `tools/plants.sh` and stay out of `run.sh`, so the gate's cost is unchanged.
- **`library private Array private`.** Appends `private def reduceBool (b : Bool) : Bool := Lean.reduceBool b` inside
  `namespace AchatesProof`, plus a public wrapper, to `AchatesProof.Array`. The constant is
  `_private.AchatesProof.Array.0.AchatesProof.reduceBool`: round 2's second collision, outside the root's closure.
  `ScanTest.lean` fails and names it, `Census.lean` names it, and the scan admits a suite file naming the wrapper.
- **`library decls CommonSpecs decls`.** Appends six referrers, one per declaration kind: an `opaque` body, a theorem's
  proof, a theorem's statement (`Lean.reduceNat`), a structure field's default (`S.f._default`), an `unsafe def`, and a
  constructor (`T.mk`, whose field type names `Lean.reduceBool`). `ScanTest.lean` fails and names all six. To check
  that the row discriminates, I compiled two weakened copies of the census:
  - without `allowOpaque := true`, the opaque one is no longer named;
  - without the type test, the constructor is no longer named.

  The theorem-statement plant is not a clean test of the type check: its value's binder holds the same term.
- README updated. The plants take about 165 s.

### What I tried that did not break it (round 3)

- **The repaired comparison.**
  - The private collision against the product test fails it with the private name listed.
  - Each declaration kind above is measured.
  - From the code (not planted): a toolchain or library change that removes `Lean.ofReduceNat`, or renames a root,
    also fails the test. The first fails the whole-name check, the second "missing native reduction constant".
- **Wrappers of the four.** Since any new direct referrer of a root now fails the test, a wrapper of one can only wrap
  `Lean.ofReduceBool` or `Lean.ofReduceNat`, which are axioms. A definition or theorem that applies them reduces nothing
  when a suite file uses it; the library's own build checked it once (round 1, "What the census sees").
- **Module-system files.** No file under `lean/AchatesProof` or `lean/AchatesExec` starts with `module`, so the
  non-module importer's `.private` load covers every body.
- **Other inputs.**
  - `main` has not moved from `bc1b72992`, and the three `BuildConfig/` blobs equal `main`'s.
  - The diff has no `docs/promise/**` change and no new `assumes` word, and outside `lean/AchatesProof/` it touches only
    documents and review fixtures.
- **Other sets on the branch.** M8-F1, M8-T1b, M8-T5e, M8-T5i, M8-T5j and M8-T5l all pass on `454ca8000`.
- **The gate.** I did not run `make gate`. The builder's round-3 gate (`docs/notes/m8-t5n-round3.md`) is complete: all
  174 rows passed, all 150 review sets included, and nothing was cancelled, left unstarted or stopped at the wall limit.
  Its wall time was 1,726.9 s of the 1,800 s limit, and it judged 3,372.0 CPU s against a 1,200 s share. Under
  CLAUDE.md, a gate that fails only on budget counts. Its M8-T5n row was ok (34.1 s wall, 29.3 judged CPU s). Neither
  of the two rows added here runs at the gate.

### Observations (not findings)

- **O4** (architect). The census reads `Expr.const` references only. Two library or toolchain changes would therefore
  add no measured constant:
  - an elaborator of an admitted kind that builds a term naming one of the four from a name literal. The admitted
    elaborators are the library's `achates_theorem` and `achates_witness`, plus Lean's builtins.
  - an attribute added to one of the four.

  Today, three constants hold any of the four as a string literal (round 2): `Scan.nativeReductionNames`,
  `Lean.elabTestExtern` and `Lean.Meta.reduceNative?`. None is an elaborator of an admitted kind. The binding note's
  reading of the `evalConst` routes by kind covers this case, and it is a reading done at each toolchain change, not a
  test. It belongs with O1.
- **O1, O2 and O3** from rounds 1 and 2 stand. O3 still matters: this set's `Census.lean` (1) is the only guard for a
  module added later outside `ScanTest`'s import list.
