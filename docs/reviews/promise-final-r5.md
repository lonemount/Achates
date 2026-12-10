status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 5

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 6u), 2026-10-27, lane L1 (cores 8 and 10), nothing timed. Branch `M8-T5` at `803ac5dc3`. `main` at `0de268dc6`, which is not merged into `M8-T5`, so the mechanics were read from `main` and run on a snapshot. Prover branches: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`, unchanged since round 2. Precondition: the line "M8-T7 second opinion, promise final round 5" is in `STATUS.md`, and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet. Round 4's three findings and three observations are resolved. On the snapshot, `make proofs` passes end to end: 24 tagged declarations are verified and none refused (12 statements, 12 witnesses), and the audit passes. Two new findings are open. Each is a sentence of the package that the check, as built on `main`, does not keep:
- **F18.** The axiom audit never sees a statement whose name is an internal detail (`_nd`). The listing reads tags first, so such a statement still counts, but its proof's axioms are never judged. A `native_decide` proof passes `make proofs`, against section 5's "every other axiom is refused … so no such proof passes". `verify` also accepts a tagged `axiom`. I raised this as observation O1 of `docs/reviews/M8-T5j.md`. It is still in `main`'s `STATUS.md` "Findings", and round 5's text does not address it.
- **F19.** The source refusal skips `lean/ProofRegression/Models/`, and `proof-models.sh --check`, which refuses a file there, runs after the build. So a command in a `Models/` file runs at the build, in the gate. Section 1 says the scan guards that "no code of a file runs while Lean elaborates, at the build". This is F16's class, at the one directory the scan leaves out.

Both repairs are small and need no schema change. F18 is a rule in `print_axioms.lean` or a `$thm` rule, plus a kind test in `verify`. F19 is moving the models check before the build, or scanning `Models/`.

**Disclosure.** The precondition read of `STATUS.md` printed M8-T7's round-5 line. It names its two findings: nested interpolation hiding `run_tac` from the scan, and the root `ProofRegression.lean` left out of the listing. I did not pursue either, and neither is filed here. F18 is my own earlier observation. F19 came from reading `proofs.sh` and `scan_sources`. I read no other review of the package and no note.

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F15** (a quoted `«command_elab»` attribute passes the scan; the check takes the tag's word) | **Resolved.** Both halves of the person's rule hold on `main`. The tie: `Templates.verify` recomputes the statement from the tag's record and compares types with `Expr.equal`. Both commands call it on their own output (`elabTheorem` after `setParam`; `elabWitness` on the theorem first, then on the witness). `check_statements.lean` calls it on every tagged declaration of the listed modules, and `decide` refuses every `refused` line. The scanner: `flush` and `optcheck` strip `«»`, and the lexer passes quoted text into the code. The check's self-test (`--self-test`, ok) holds the quoted form of every `DENY_ATTRS` name, with and without `local`/`scoped`. Review set `M8-T5j` (forged records on real theorems, each refused for its own reason) passes against the snapshot (3.5 s). |
| **F16** (the gate builds before the scan) | **Resolved** for the files the scan reads. `proofs.sh` runs `--scan` before its first `lake build`. The gate's step is `make --no-print-directory proofs`, and nothing else, which its step test pins (`gate.sh` 2654–2655). The step test's order plant is pinned too (2656–2674). My probe: a `ProofRegression/Order5.lean` whose only effect is `run_cmd Lean.logError …` gives exit 1, "nothing was built", no `== lake build` line and no olean. `Models/` is outside the scan: F19. |
| **F17** (the native axioms described wrongly) | **Resolved** as text. Section 5 now says the audit admits the three standard axioms, lists `bv_decide`'s certificate axioms apart by name and type, and refuses every other axiom, among them `Lean.trustCompiler` and `native_decide`'s axiom. Section 1 calls these "one class of exceptions". Both match `audit-axioms.sh`'s header for the declarations the audit sees. For the declarations it does not see, see F18. |
| O1 (zero objects in the `$model` row) | Resolved: "and their zero objects (`C.«#T»`, `C.«#zero»` …)". |
| O2 (`set_option debug.*`) | Resolved in code: `DENY_OPT_PREFIXES='debug.'`, with quoted spellings normalized. The code also refuses `sat.solver` (`DENY_OPTIONS`), which the doc does not name (O1 below). |
| O3 (the range sentence's scope) | Resolved: section 1 now names `structure`, `inductive`, `def` and `theorem` as adding only what Lean makes itself. |
| F1–F14 | Resolved in earlier rounds; nothing in this diff reopens them. |

## 2. New findings

### F18. The axiom audit skips a statement whose name is an internal detail; `verify` accepts a tagged axiom

**The sentences.** Section 5, "Proof technique is not locked": the audit "lists what each proof rests on … every other axiom is refused, among them `Lean.trustCompiler` …, so no such proof passes, and `native_decide`'s own axiom". Section 1: "An axiom is never a statement of the suite (it has no proof …)". Section 1 also says a tag that reached a declaration by any route "makes a statement only of what its schema gives at holes that pass".

**The code.** `scripts/print_axioms.lean`, `isAudited`, starts with `!(userName n).isInternalDetail`, so no name with a component starting with `_` (or of the form `match_<n>`, `proof_<n>`, `eq_<n>`) is audited. `$thm` has no rule ("—" in section 2's table), and `check_statements.lean` lists a tagged declaration whatever its name (step 1). `verify` compares `(← getConstInfo decl).type` and never asks what kind of declaration it is.

**Scenario (run on this round's snapshot).** `tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh build/rvpf5/snap build/rvpf5/nd2` adds `lean/ProofRegression/ProbeNd.lean`: M8-T3b's Crc32Step statement and proof, plus one `have _ : 2 + 2 = 4 := by native_decide`, written as `achates_theorem funCorrect _nd …` with its `achates_witness`.
- **Name `_nd`:** `make proofs` exits 0 ("audit-axioms: ok", "check-proof-statements: ok (13 statements, 13 witnesses, 4 templates in the doc)"). The listing has `statement ProofRegression.ProbeNd._nd funCorrect 833ae01b…` and `# left out (axiom, the audit's): ProofRegression.ProbeNd._nd._native.native_decide.ax_1`, an axiom the audit never judges.
- **Name `nd`:** the same file is refused by the audit.

Log: 37,884 bytes, sha256 `bad7ae7d5a229841…`. The tool exits 1 while this is open.

By the same rule, a tagged `axiom` passes `verify`, both as a statement and as a witness (shown in M8-T5j's O1). With an internal-detail name, nothing refuses it. A tag can reach an axiom only by code running at elaboration, which the scan guards against. The `native_decide` route needs none of that: it is an ordinary theorem name.

**Repair.**
- (a) `print_axioms.lean` audits every declaration that carries a tag, and every declaration with a declaration range, whatever its name. The internal-detail skip stays only for the untagged, rangeless declarations Lean makes. *Or* the command refuses a `$thm` that is an internal detail: section 2's `$thm` row gets a rule, recomputed by `verify` from the declaration's name.
- (b) `verify` refuses a declaration that is not a `thmInfo`. That would make section 1's "an axiom is never a statement" true of tagged declarations too.
- (c) Section 5's audit sentence says which declarations the audit reads.

**Owners.** The builder, for `print_axioms.lean` (the check). The builder-trusted task, for `Templates.lean` (the kind test, and the `$thm` rule if chosen). M8-T5b, for the text: the `$thm` row and section 5.

### F19. A command in a file under `lean/ProofRegression/Models/` runs at the build, before `proof-models.sh --check` refuses the file

**The sentences.** Section 1: "The source refusal (the scan) guards something else: that no code of a file runs while Lean elaborates, at the build, with the gate's permissions …". It says the check refuses "before any build (the first step of `make proofs`; the gate's `proofs` step is `make proofs` …)". Section 2's `$model` row says `ProofRegression.Models.*` are the modules `proof-models.sh --update` writes and "`--check` holds to it, refusing any other file there".

**The code.** `scan_sources` finds files with `-not -path 'lean/ProofRegression/Models/*'`. `proofs.sh` runs, in order: the scan (step 1), `lake build AchatesProof ProofRegression` (step 2, whose glob builds every module under `ProofRegression/`, `Models/` included), then `proof-models.sh --check` (step 3). So nothing refuses a `Models/` file before the build compiles it.

**Scenario (run).** On a copy of the snapshot (`build/rvpf5/mp1`), add `lean/ProofRegression/Models/Probe.lean` holding `import Lean` and `run_cmd Lean.logInfo "models-probe: this command ran at the build"`. `scripts/proofs.sh --root build/rvpf5/mp1` prints:
- `== the source refusal …` (passes);
- `== lake build …`, then `✔ Built ProofRegression.Models.Probe` and `info: ProofRegression/Models/Probe.lean:2:0: models-probe: this command ran at the build`;
- only then `proof-models: FAIL: Models/. has no SOURCE …`.

Exit 1, after the command ran. Log: 35,189 bytes, sha256 `29bac51e13acd16b…`. A line added to an existing generated `Funs.lean` is the same case, refused only at step 3. A prover's branch can carry either, and the gate's merge run builds it.

**Repair.** Make every refusal of a file under `lean/ProofRegression/` come before the build. Either run `proof-models.sh --check` before `lake build` in `proofs.sh` (it needs only the CLI and the goldens, not the suite's build), or scan `Models/` too. A step test should pin the order with a `Models/` plant, as the `Order.lean` test does for the suite. Section 1's guard sentence should then say it covers `Models/`, and by which step. Note for the builder: the check run alone (`check-proof-statements.sh` without `proofs.sh`) imports the statement modules, and so `Models/`, with initializers enabled, and it never runs the models check.

**Owners.** The builder, for `proofs.sh`, the gate step test and possibly `scan_sources`. M8-T5b, for section 1's sentence.

## 3. The provers' statements against the amended templates

No schema changed: the four fingerprints stand, and the doc's blocks hash to `Templates.fingerprints`, which the values step confirms on the snapshot. The prover branches are unchanged since round 4, where I read each of the twelve statements against its template. On the snapshot, all twelve and their twelve witnesses are recomputed by `verify` with none refused (`# check_statements: 11 modules, 262 declarations, 220 without a source range left out, 4 axioms left to the audit, 24 verified, 0 refused`). Breakdown:
- `funCorrect`: Adler32, Crc32Step, GcdIter, GcdRec, PopTricks, WrapSum.
- `exnFree`: BinSearch, DotPrefix, Crc32ExnFree.
- `loopInv`: BinSearch, TriSum.
- `equivModel`: GcdSubtract.

The audit passes, with the four `bv_decide` certificate axioms listed apart. Nothing for a prover.

## 4. What held, and what I tried that did not break it

- **`verify` against section 2.** Read line by line:
  - fingerprint and exact holes;
  - `$model` by module root and `generatedParent?`;
  - binder count, names (`r`, `hpre`, `_root_`, the placeholder table) and types (`Expr.equal` to the model's domains);
  - every hole through `checkHole` (closed, defeq to the table's type, the reach walk from `modelReachRoots`);
  - `checkFn`;
  - the schema re-elaborated from `schemas`' bytes with the recorded expressions, compared by `Expr.equal`, which respects binder names;
  - for a witness: the theorem verified, inputs against binder types, the loopInv inputs against the statement's, and the type `Kernel.isDefEq` to `pre` at the inputs.

  The syntax-only rules (the `_root_` spelling, coercion insertion) are the command's alone, as item 42 says. The schema's text depends only on hygienic Init notation and `_root_.JResult.ok`, and the commands that could redefine notation are on the deny list.
- **The check.** `verifyTagged` treats both a thrown and a logged error as a refusal. `decide` refuses every `refused` line. The scan alone (`--scan`) reads no doc and builds nothing. The self-tests of the check and the audit pass on the snapshot.
- **Templates.** No vacuous instance beyond those section 5 already lists: the witness excludes an unsatisfiable `pre`; loopInv's witness is in both the statement and `achates_witness`; `$fn` cannot reach the model, even through a theorem about it, because the walk reads types.
- **Lexer.** I read it. Beyond its self-test and the order probe, no lexer probe is filed in this round.

## 5. Observations (not findings)

- **O1.** The scan also refuses `set_option sat.solver` (`DENY_OPTIONS`). Section 1 and section 5's reading list name only options under `debug`. The scan refuses more than the doc says, which is the sound side. The text could name the list, or say "under `debug`, and those `docs/notes/m8-t5k.md` adds".

## Appendix: probes (all under `build/rvpf5/`, not committed)

- Snapshot `snap`: `git archive main lean scripts docs/promise Makefile ops/lib.sh tests/fixtures/expected`, plus the three prover branches' `lean/ProofRegression`, plus `M8-T5`'s `proof-templates.md`, plus a copy of `lean/.lake`. `ACHATES_CLI=$PWD/bin/achates bash snap/scripts/proofs.sh --root snap`: exit 0 in 64 s.
- F18: `ln -s $PWD/bin t5j/bin` (the tool finds the CLI through its own tree), then `bash t5j/tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh snap nd2`: exit 1, "OPEN (_nd: make proofs exit 0, the audit ok; nd: exit 2, refused)".
- F19: `mp1` as above. Order: `ord1` with `ProofRegression/Order5.lean`.
- `bash t5j/tests/fixtures/review/M8-T5j/run.sh $PWD/build/rvpf5/snap`: "M8-T5j review: ok".
