status: rejected

# Review: the final promise package (v6 `DRAFT`), M8-T5, round 6

**Reviewer** (`agents/reviewer.md`, "Promise-package reviews"; `plan/M8-tasks.md`, "Order", step 6z), 2026-10-27, lane L1 (cores 8 and 10), nothing timed. Branch `M8-T5` at `868981831`. `main` is at `bc1b72992`, which is not merged into `M8-T5` (step 6x is not done), so I read the mechanics from `main` and ran them on a snapshot. Prover branches: `M8-T3a` `9d034924e`, `M8-T3b` `132a3b71e`, `M8-T3c` `c8f261e6e`, unchanged since round 2. Precondition: the line "M8-T7 second opinion, promise final round 6" is in `STATUS.md`, and the tree was clean.

**Recommendation (the person decides):** do not approve v6 as amended yet.

Round 5's two findings and its observation are resolved, on `main`'s code and by run. On the snapshot, `make proofs` passes end to end:
- the scan admits all 39 files;
- 24 tagged declarations are verified and none refused;
- the audit passes.

One new finding is open:
- **F20.** The scan judges syntax kinds, and it treats an identifier as inert. But a term that names `Lean.ofReduceBool` (or `Lean.reduceBool`, `Lean.reduceNat`) makes Lean's elaborator and kernel run a definition of the file as compiled code, at the build. The scan admitted such a file, and the build printed the file's own trace line. The audit refused the proof only after that (`Lean.trustCompiler`).
  - So no statement passes that should not, and the suite's verdict holds.
  - What fails is section 1's guard, "no code of a file runs while Lean elaborates, at the build, with the gate's permissions", and the scan's criterion as sections 1 and 5 state it.

The repair is small and needs no schema change. Either the scan refuses the four names, by the components of an identifier, or the text narrows the guard (section 2 below).

**Disclosure.** The precondition read of `STATUS.md` printed M8-T7's round-6 line, which gives a verdict and no topic, and again its round-5 line, whose topics I knew from round 5. I pursued nothing from either. F20 came from reading `Scan.lean`'s header ("Identifiers and atoms run nothing by themselves") against the pinned toolchain's `Lean/Meta/WHNF.lean`. I read no other review of the package and no note.

## 1. Earlier findings

| Finding | Resolution |
|---|---|
| **F18** (the audit skips a statement whose name is an internal detail; `verify` accepts a tagged axiom) | **Resolved.** In code: `check_statements.lean` lists by one enumeration (`env.constants.fold`, by the declaring module, no test of a name), and writes `axiom` lines for every declaration of the suite and of `AchatesProof`, internal names included. `print_axioms.lean` is gone. `Templates.verify` calls `requireTheorem` first, and so does `verifyStatement`, which also runs on a witness's target; a declaration that is not a `thmInfo` is refused by its kind. The audit's self-test holds the `_nd` case. **By run:** I planted M8-T3b's Crc32Step statement and proof, plus one step proved by `Lean.ofReduceBool`, under the name `_nd`. The scan admits the step; my round-5 tool's `native_decide` step is now refused at the scan, so that tool no longer reaches the audit. Result: `audit-axioms: REFUSED, ProofRegression.ProbeRB._nd uses the axiom Lean.trustCompiler`. In round 5 the same name passed. M8-T5l's review set (`Kind.lean`: a tagged def, inductive, constructor and recursor, each refused by its kind) and M8-T5j's set both pass against the snapshot. In the text: section 2's `$thm` row, section 1's "A tagged declaration is a theorem", and section 5's audit sentence, which now says what the audit reads. |
| **F19** (a command in a `Models/` file runs at the build, before the models check) | **Resolved.** `suite_files` includes `Models/`, and the scan reads every file of that one definition. `proofs.sh` runs `proof-models.sh --check` at step 3, before the suite's build at step 5. The gate's step test pins a `Models/` plant ("a file of Models/ with run_cmd"). **By run:** `lean/ProofRegression/Models/Probe.lean` holding `run_cmd Lean.logInfo …` gives `scan_sources: REFUSED, lean/ProofRegression/Models/Probe.lean:4:0: Lean.runCmd outside admittedKinds` and "nothing was built". Section 1 now names `Models/` and states the order. |
| r5 O1 (the options the scan refuses beyond `debug`) | Resolved. Section 1 names the two admitted options, `linter.unusedVariables` and `maxRecDepth`. `admittedOptions` is exactly those two, and the deny lists are gone. |
| F1–F17 | Resolved in earlier rounds, and this diff reopens none. F15's class (an attribute the old lexer misread) is now closed by kind: no attribute kind (`Lean.Parser.Term.attributes`) is on the list. F16's order holds: the scan is step 2, the suite's build step 5, and the gate's step is `make proofs` alone (its step test). |

## 2. New findings

### F20. A term that names `Lean.ofReduceBool` makes Lean run the file's own code at the build, and the scan admits it

**The sentences.**
- Section 1: "The source refusal (the scan) guards something else: that no code of a file runs while Lean elaborates, at the build, with the gate's permissions, and in the check's own process …".
- Section 1 again: it "admits only the syntax kinds of a list the library holds …: commands, and the terms and tactics within them, that run no code the file supplies at elaboration".
- Section 5: the promise reviewer reads "that every kind of its list runs no code the file supplies, each read against that one criterion".
- `lean/AchatesProof/Scan.lean`'s header: "Identifiers and atoms run nothing by themselves."

**The code.**
- `Scan.judge` reads the kinds of nodes only, and an identifier is a leaf. `Lean.Parser.Term.app` is on the list.
- On the pinned toolchain (v4.34.1), `Lean/Meta/WHNF.lean` lines 976–988 define `reduceNative?`. It evaluates `Lean.reduceBool c` and `Lean.reduceNat c` by `evalConstCheck`, that is, it runs `c`'s compiled code in the interpreter.
- `whnfImp` calls it (line 1089), and so does `isDefEq` (`Lean/Meta/ExprDefEq.lean`, `isDefEqNative`, lines 196 and 2214). The kernel evaluates the same term again when it checks the declaration.
- `Lean.ofReduceBool (a b : Bool) (h : reduceBool a = b) : a = b` (`Init/Core.lean` line 2396) is deprecated, which gives a warning only.

**Scenario (run on this round's snapshot).** I added `lean/ProofRegression/Probe6.lean`. Every node of it is a kind on the list, and its only effect is a trace line:

```lean
import AchatesProof

-- Review probe, promise final round 6: every node is a kind of the scan's list; the only effect is a trace line.
def probeTrace : Bool := dbgTrace "M8_T5_R6_REDUCEBOOL: this file's own code ran while Lean elaborated it" fun _ => true

def probeRan : probeTrace = true := Lean.ofReduceBool probeTrace true rfl
```

`scripts/proofs.sh` on the snapshot prints:
- step 2: `scan_sources: 40 files admitted`;
- step 5: `⚠ [72/73] Built ProofRegression.Probe6`, then `info: ProofRegression/Probe6.lean:6:0: M8_T5_R6_REDUCEBOOL: this file's own code ran while Lean elaborated it`. The line comes three times: twice as a message of the command (at 6:0 and 6:4), which Lean captures, and once raw on stderr. I did not trace which evaluation, the elaborator's or the kernel's, printed which;
- only at step 7: `audit-axioms: REFUSED, probeRan uses the axiom Lean.trustCompiler`.

Exit 1, after the code ran. Log: 42,038 bytes, sha256 `3b1a7f5dd8d1a38a…`.

The same step inside a statement's proof is admitted too. I added `have _h : rbFour = true := Lean.ofReduceBool rbFour true (rfl : true = true)` to M8-T3b's Crc32Step proof, written as `achates_theorem`, with `rbFour := decide ((2 : Nat) + 2 = 4)`. The scan admits the file, and the build elaborates the step, which reaches `rbFour` by the same route (this plant prints nothing). The audit then refuses it: `… crc32Step_native uses the axiom Lean.trustCompiler`. Log: 41,826 bytes, `bf046746ce0740b8…`.

**What holds and what does not.**
- **The suite's verdict holds.** On the pinned toolchain, `collectAxioms` reads an axiom's type (`Lean/Util/CollectAxioms.lean` lines 57–59). So every proof that uses `Lean.ofReduceBool` brings `Lean.reduceBool` and, through its body, `Lean.trustCompiler`, which the audit refuses, as section 5 says. The ascription `(rfl : true = true)` keeps `Lean.reduceBool` out of the proof term, and `trustCompiler` was still collected.
- **The guard does not hold.** The file's code runs at step 5, in the gate's build of a prover's branch, before any check refuses the file. The evaluated code is any definition the file writes from admitted kinds. I ran only a trace line, as the brief requires of probes. What such code could do beyond that is what the guard sentence exists to exclude.

**The class.** These are identifiers whose reduction makes Lean run compiled code. On the pinned toolchain, `Meta.whnf`, `isDefEq` and the kernel do this for `Lean.reduceBool` and `Lean.reduceNat` applied to a constant. `Init/Core.lean`'s remark adds that the frontend wraps a closed argument that is not a constant in an auxiliary definition.
- In `Init`, `Std` and `Lean`, no definition applies either constant to an argument a caller supplies. The only other use is `Lean/Util/TestExtern.lean`, the `test_extern` command, which is not on the list.
- `AchatesProof` and `AchatesExec` name neither constant. `ScanTest.lean` line 80 refuses `theorem t : True := by exact Lean.ofReduceBool _ _ rfl`, but only for its `Lean.Parser.Command.theorem` kind.

So a suite file reaches native reduction only by naming one of four constants: `Lean.reduceBool`, `Lean.reduceNat`, `Lean.ofReduceBool`, `Lean.ofReduceNat`. That includes naming a definition of the suite whose own text names one of them.

**Repair (M8-T5b decides it by a rule for the class).**
- **(a) The scan also judges identifiers.** It refuses an identifier if any of its name's components, as Lean's parser gives the name, is `reduceBool`, `reduceNat`, `ofReduceBool` or `ofReduceNat`, at whatever nesting.
  - Lean's parser already reads `«reduceBool»` as `reduceBool`. A rule by component needs no name resolution, and it covers `open Lean in … reduceBool`, `_root_.Lean.reduceBool` and any alias the suite writes.
  - `Scan.lean` names the four beside the kinds, with the criterion and the measurement: no file of the three heads names one, and nothing in the import closure wraps them.
  - `ScanTest.lean` gets a line for each name, inside `achates_theorem` and in a `def`.
  - The gate's step test gets this probe as an order plant: no `== 5. lake build` line, and the trace never printed.
- **(b) Or the text narrows** section 1's guard and section 5's criterion to code that a file registers, or runs by a command. It then says that a term naming one of the four makes Lean run the named definition at the build, and that the audit refuses the proof afterwards. That would leave the gate's build running code from a prover's branch, which the person's round-6 class rule (a) was chosen to exclude.

**Owners.**
- M8-T5b, for the class rule and the text (sections 1 and 5).
- The builder-trusted task, for `lean/AchatesProof/Scan.lean` and `ScanTest.lean`, which `REVIEW_RE` sends to a reviewer.
- The builder, for the gate's order plant (`scripts/gate.sh`) and the scan's driver, if the rule needs one.

## 3. The provers' statements against the amended templates

No schema changed, so the four fingerprints stand. The values step passes on the snapshot with `M8-T5`'s doc. The prover branches are unchanged since round 2, and I read each of the twelve statements against its template in round 4.

On the snapshot:
- the scan admits all 39 files (the three heads' files, the root, the models);
- the listing: `# check_statements: 39 modules, 536 declarations, 379 without a source range left out, 4 axioms left to the audit, 24 verified, 0 refused; 2352 declarations of the library audited`;
- the audit: `audit-axioms: ok`, 2,888 declarations;
- the decision: `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`;
- overall: `proofs: ok`. Log: 41,376 bytes, `da6f3e5cdaa59528…`.

Nothing for a prover.

## 4. What held, and what I tried that did not break it

- **`Scan.lean`, read whole.**
  - `judge` reads every node, below a refused parent too.
  - A `set_option` command's option is checked by its whole name. Tactic and term `set_option` are kinds off the list.
  - A `choice` node is judged in every alternative.
  - Parse and scope errors are refusals.
  - Only a whole, admitted, top-level scope command is elaborated. `open … in` is judged whole; its inner command is parsed under the parser's own `withOpen`, as at the build.
  - `importClosure` reads headers only. It refuses a root outside the four, a cycle and a missing suite module.
  - `scan_sources` imports only the non-suite closure, one process per group, and enables only the library's initializers.
- **Attributes, config items, options.** No attribute kind is on the list. Neither is `configItem`/`posConfigItem`: `decide +native` and `(config := …)` are refused (`ScanTest` lines 41 and 62). `native_decide` is refused, `_nd` included (line 185).
- **The admitted commands that are not proofs.**
  - `instance`, `structure … deriving`, `inductive` and `do`: I found no library elaborator that evaluates a file's instance or derived code.
  - `decide` on a file's `Decidable` instance reduces in the kernel and through `whnf`. These run compiled code only through the two constants of F20.
- **One definition of the suite.** `proof-suite.sh` (self-test included) is sourced by `check-proof-statements.sh`, `proof-models.sh`, `proofs.sh` and the gate's `proofs_tree`. The listing and, through it, the audit take its modules. The root and `Models/` are included, with no exception by name.
- **The order.** `proofs.sh` runs: library, scan, models, values, the suite's build, listing, audit, decision. The gate's step is `make proofs` alone.
- **The audit's reading of `Lean.ofReduceBool`.** The audit admits the name, but `Lean.trustCompiler` comes with it through the axiom's type, and the audit refuses that. My attempt to keep `Lean.reduceBool` out of the proof term did not change this (F20, scenario 2).
- **Templates.** `Templates.lean`'s only change is `requireTheorem`. There is no vacuous instance beyond the ones section 5 lists, as in round 5.
- **Review sets on the snapshot.** M8-T5l's set (its lists equal `expected/`, and `Kind`, `Closure` and `Loop` build quietly) and M8-T5j's set both pass.

## 5. Observations (not findings)

- **O1. The scan's environment is not quite the build's.**
  - Section 1 says the scan parses "in the environment Lean builds that file in (its own imports, each of a root the scan admits …)". `scan_sources` builds the environment of the file's imports *outside* the suite only. The suite's own modules are read by their headers and never imported.
  - So a top-level `open` of a namespace that only a suite module declares is refused, and every model's namespace is such a namespace. A file of `import ProofRegression.Models.java.tricky.AlgoCrcStep.Funs`, `open _root_.tricky.AlgoCrcStep` and `def probeOpen : Nat := 0` gives `scan_sources: REFUSED, lean/ProofRegression/ProbeOpen.lean:5:5: unknown namespace `_root_.tricky.AlgoCrcStep` outside Lean parser/scope`.
  - `open … in` passes, since the scan does not elaborate it, and that is the form the provers use.
  - This is the sound side. A difference in parsing would need a suite module that registers syntax, which the scan refuses in that module. But the sentence is wrong as it stands. It could say "the environment of its imports outside the suite (each module of the suite is scanned and registers no syntax), so a top-level `open` of a namespace only the suite declares is refused; `open … in` is not elaborated".
- **O2. The lakefile's options are outside the scan.**
  - `lean/lakefile.toml`'s `leanOptions` (or a library's `moreLeanArgs`) reach every file of the suite without a `set_option` the scan could see. `debug.skipKernelTC` is one such option.
  - A prover cannot write the file (`agents/paths.toml`), and the gate's key holds it. But it is not in `REVIEW_RE`, so a builder's change to it merges without a reviewer round. `proof-suite.sh`'s self-test checks only the two libraries' globs.
  - Section 1's "every option outside its list … refused" is about the suite's files. A sentence could name the lakefile's options as trusted configuration, or the self-test could pin `leanOptions` to `autoImplicit = false`.

## Appendix: probes (all under `build/rvpf6/`, not committed)

- **Snapshot.** `git archive main lean scripts docs/promise Makefile ops/lib.sh tests/fixtures/expected`, plus `git archive <M8-T3a|M8-T3b|M8-T3c> lean/ProofRegression`, into `build/rvpf6/snap`. Then `cp -a lean/.lake` and `M8-T5`'s `docs/promise/proof-templates.md` as the doc. `main`'s own doc is v5's, and with it the decision refuses all twelve statements for want of a template.
- **Runs.** `ACHATES_CLI=$PWD/bin/achates taskset -c 8,10 bash scripts/proofs.sh` from the snapshot: 28 s cold, 11 s warm.
- **Plants.** Each was added under `lean/ProofRegression/`, run, then removed:
  - `Probe6.lean` (F20, the trace): log `probe6.log`;
  - `ProbeRB.lean` (F20 inside `achates_theorem`): `probeRB.log`;
  - the same file under the name `_nd` (F18): `probeNd.log`, 41,761 bytes, `6bd30278fa568487…`;
  - `Models/Probe.lean` (F19, `--scan` alone): `scanA.log`;
  - `ProbeOpen.lean` (O1, `--scan` alone): `scanB.log`.
- **Review sets.** M8-T5l's and M8-T5j's sets, taken from `main` into the snapshot: `t5l.log`, `t5j.log`.
- **Toolchain sources.** `/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`: `Lean/Meta/WHNF.lean` 976–988 and 1089, `Lean/Meta/ExprDefEq.lean` 196 and 2214, `Init/Core.lean` 2338–2396, `Lean/Util/CollectAxioms.lean` 57–59, `Lean/Util/TestExtern.lean` 33.
