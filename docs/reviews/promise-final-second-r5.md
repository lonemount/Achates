status: rejected

Recommendation: do not approve the amended final package while F1 and F2 remain open. This is the independent second opinion for M8-T7, round 5; the person decides whether to approve and whether to authorize another round.

Property: every admitted suite statement must have exactly its template's schema at checked holes and a checked, same-module witness of its precondition. Source refusal must precede execution of file-supplied elaborator code, both in `make proofs` and in the gate's proof step.

Reviewed on lane L1 (cores 8 and 10), 2026-10-27. The initial tree was clean. Main `0de268dc6` contains both required merges, M8-T5j and M8-T5k. The package is M8-T5 at `32ad3a4be`, compared with approval `81d9db0a6`; implementation files were read using `git show main:<path>`. No prior review or note was opened. The three prover diffs were `git diff main...<branch> -- lean/ProofRegression/`, at M8-T3a `9d034924e`, M8-T3b `132a3b71e`, and M8-T3c `c8f261e6e`.

## F1 — nested string interpolation hides executable tactic code from the scan

**Sentence:** `proof-templates.md` section 1 says the scan guards “that no code of a file runs while Lean elaborates”; sections 1 and 5 require that refusal before any suite build. Main's `check-proof-statements.sh`, `scan_file`, claims to follow Lean's lexical rules and to read interpolation expressions as code.

**Scenario:** `tests/fixtures/review/M8-T7-r5/Interpolation.lean` contains this definition after importing Lean:

```lean
def probe : String := s!"{let s := "x"; (by
  run_tac Lean.logInfo "M8_T7_R5_INTERPOLATION_EXECUTED"
  exact s : String)}"
```

Main's `--scan` returns **0**. Lean accepts the definition and prints `M8_T7_R5_INTERPOLATION_EXECUTED`. There is no file or process IO in the probe. The scanner's `instr == 1` branch treats the opening quote of the nested `"x"` as the end of the surrounding string and resets the interpolation depth. Its closing quote starts a new string, so the following `run_tac` disappears from the scanned code. This is a lexical-state defect, not a missing spelling in `DENY_COMMANDS`.

The failure survives the real entry point: a copy of main under `build/m8-t7-r5/main`, with the three prover suites and the amended document, built this file during `make proofs`. The axiom audit and statement check then passed. Recomputing tags cannot prevent an effect already performed at elaboration, and ordinary definitions like this one need no statement tag.

**Repair:** track nested code/string/interpolation contexts as Lean does, or conservatively refuse the interpolation forms the scanner cannot parse. Test nested ordinary and raw strings, comments and quoted identifiers within interpolations, and code resumed after each. Pin the refusal through `proofs.sh` as well as `--scan`; the current entry-point tests use a plainly visible `run_cmd` and do not exercise this lexer boundary.

**Owner:** builder, M8-T5k follow-up. M8-T5b owns any amendment to the package's assurance. No defect in `Templates.verify` is needed for this failure.

## F2 — the root library module escapes the witness obligation

**Sentence:** `proof-templates.md` section 4: “a statement without a witness in its module … is refused by `scripts/check-proof-statements.sh` … and the suite does not build.” Section 1 also requires recomputation for every tagged declaration in the suite.

**Scenario:** put this in `lean/ProofRegression.lean`, and import `ProofRegression` from a child module under `lean/ProofRegression/`:

```lean
import AchatesProof
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs
achates_theorem exnFree rootVacuous (a : JInt) (b : JInt) where
  (pre := fun _ _ => False)
  (model := _root_.tricky.AlgoGcdIter.gcdEuclid) := by
  contradiction
```

There is no witness, and none could satisfy `False`. The command constructs a valid instance of its schema; the missing-witness check is supposed to exclude it. Main builds this root module, scans it, includes it in the axiom audit and in the gate's proof key, yet the statement check reports **12 statements, 12 witnesses**, omitting `rootVacuous` entirely. The complete `make proofs` returns **0** with this file and F1's probe present.

Cause: the shell's `check()` enumerates only `find ProofRegression ...`, while `scan_sources()` includes both that directory and `ProofRegression.lean`. The Lean listing's `definedIn` filters by the explicit module list, so merely importing the root through a child does not include its declarations. This is a library-root enumeration gap, not a name trick or a failure of the axiom audit. The current prover path allowlist excludes the root file; that limits who may change it, but does not implement the promised suite check or stop the library from building it.

The retained fixture `RootVacuous.lean` uses a one-parameter identity stand-in to isolate the statement checker. `run.sh` places it at the root, then places the identical statement in a child module as a control. Root: check exits **0**. Child: exits **1**, naming `rootVacuous has no witness`. The full-pipeline experiment above separately used the actual generated GCD model, whose emitter comparison passed.

**Repair:** derive the scan, listing and audit module sets from one definition of the suite, including an existing `ProofRegression.lean`. Keep Models excluded only where intended. Include a root-only library, an imported root, and a root theorem without a witness in the entry-point tests. A root-module statement must receive the same `verify`, fingerprint and witness checks as a child-module statement.

**Owner:** builder, M8-T5k follow-up. M8-T5b owns any clarification of suite scope. None of M8-T3a/b/c's twelve statements is this counterexample.

## Checks that did not break

Read the six current promise documents and the changed text against PLAN sections 6.3, 9 and 13; ownership's nullable boundary and manifest rules; naming's outcome, method, namespace and recursion rules; and fixture-format's scope. The new launch condition explicitly excludes main-jar/module launches and admits that the document cannot attest its launch. The nullable-row amendment distinguishes representability by `none` from equality to a JVM input. I found no additional open contradiction in those changes or a new `assumes` word.

In main's `Templates.lean`, both commands call `verify` after adding their records. Statement verification reconstructs the schema through the same checked-type path and compares expressions, rather than accepting a tag or only logical equivalence. It rechecks model provenance, generated-name prefixes, binder names/types, closed holes and their dependency closure; the dependency walk includes types, theorem/opaque bodies and the recorded packed recursion definition, exempting only registered matchers from the root-name test. Witness verification checks its target, inputs, type and the loop witness agreement. Coercion insertion and root spelling remain syntax checks on the command path, as the text distinguishes. The built library's actual schema values and four fingerprints matched the document. The library's tests, including all four zero-parameter schemas and forged records, built on main. No additional weaker-schema instance was found.

The audit's implemented acceptance is name **and** certificate-type shape for native BV auxiliaries, not independent certificate replay. Its apparent allowance of `Lean.ofReduceBool` does not admit the dependency closure's `Lean.trustCompiler`; the latter is refused. The amended text makes that distinction. The shell rejects the listing's `refused` records and checks same-module witnesses for declarations it actually lists. Its self-tests and the audit's self-tests pass; these facts do not close F1 or F2.

The gate's queued proof command is `make --no-print-directory proofs`; `proofs.sh` scans first, builds, compares models, audits axioms, and checks statements. Its step tests cover that order and key changes. The ordering itself is correct; F1 passes the first step, and F2 falls outside the later enumeration.

Each prover statement was read against the amended template and its holes, then built with main's library:

| Branch / statement | Template and substantive reading |
|---|---|
| T3a `sum_correct` | `funCorrect`: all non-null integer arrays, wrapping sum; witness includes signed overflow. |
| T3a `gcdEuclid_correct`, `gcd_correct` | `funCorrect`: both nonnegative inputs, natural gcd converted to 32 bits; includes zero, not just the witness. |
| T3a `gcdSubtract_eq_gcdEuclid` | `equivModel`: positive inputs, a hand-written terminating Euclid function; positivity excludes the subtraction algorithm's zero-input nontermination. |
| T3b `adler32_is_rfc1950_adler32` | `funCorrect`: all non-null byte arrays; independent fold modulo 65521, including unsigned interpretation of high bytes. |
| T3b `crc32Step_is_crc32_byte_step` | `funCorrect`: every CRC and byte; eight polynomial steps, not a copy or projection of the model. |
| T3b `popTricks_counts_set_bits` | `funCorrect`: every 32-bit input; fold counting set bits. |
| T3b `crc32_returns_on_every_array` | `exnFree`: all non-null arrays, both loops; no result correctness implied. |
| T3c `search_exnFree` | `exnFree`: all non-null arrays and keys, no sortedness needed for termination. |
| T3c `search_loopInv` | `loopInv`: sorted arrays; found-index or insertion-point postcondition; normal return on the same witness. |
| T3c `triSum_loopInv` | `loopInv`: every signed input; modular nested pair sum, zero for nonpositive input; return at 4. |
| T3c `dotPrefix_exnFree` | `exnFree`: sufficient second-array length; a null second array allowed only when the first is empty. |

No supplied precondition is unsatisfiable or witness-only, no specification reaches its own model, and neither loop postcondition is `True`. The templates intentionally still admit weak instances: `loopInv` with `post := fun _ _ => True` and one returning witness; `exnFree` restricted to one returning input; a constant specification on a constant method; a consumer alias for an unrelated model. Sections 3–5 disclose these cases and assign their relevance to the prover review. F2 is different: it admits an unsatisfiable precondition despite the stated witness obligation.

The package also expressly leaves propositions beyond PLAN section 9's tests: an endlessly spinning accepted loop cannot be confirmed divergent by a timeout; an interior row written and detached from an argument is outside the post-call comparison; a user-supplied package can be rebuilt against the wrong runtime revision without a revision attestation; an initializer or another loader can violate conditions that the evidence's fresh-loader construction avoids; licensing provenance is read by the adapter, not re-read from upstream by the gate. These are stated limits, not new unexplained promises. The initialization and stack reading was checked against [JVMS 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5) and [JVMS 2.5.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.5.2).

## Reproduction and validation

The committed regression command is `tests/fixtures/review/M8-T7-r5/run.sh [<repo root>]`. Against main's implementation copied under `build/`, it exits 1 with exactly F1 and F2 failing and its child-module control passing. These are Lean/checker probes, not bytecode verdict fixtures; `docs/fixture-format.md` section 1 excludes `.lean` and drivers from the marker format and from `achates evidence`.

For the full experiment, copy main's `lean/`, `scripts/`, `Makefile` and `bin/` under `build/`; overlay only the three branches' changed `lean/ProofRegression/` files and M8-T5's `docs/promise/*.md`; make the golden fixture files available there. First build and check the unmodified twelve statements. Add the two small files described in F1/F2, then run `ACHATES_CLI=<this worktree>/bin/achates make -C <copy> proofs`. All probes affect only logs or Lean declarations. No product or promise file was edited.

Deciding output: baseline build succeeds; `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`; `proof-models: ok (9 model(s) match the emitter)`; with probes, the interpolation marker is printed, `audit-axioms: ok`, the same 12/12 listing, and `proofs: ok`. The full log is `build/m8-t7-r5/proofs-with-probes.log`, 38,151 bytes, SHA-256 `a18e05deecbd4e4a65e5af4bdc7b9e0443e3824cd153d16b80557c48a3744b57`; raw logs are not committed.

The required root Gradle warm-up completed successfully. Main's gate self-test was also run in the partial scratch copy: the proof-step order/key tests pass, but the overall self-test fails on unrelated checks requiring repository inputs omitted from that copy (including the Gradle wrapper/install checks). That is not a passing gate or evidence of a product defect; its output is `build/m8-t7-r5/gate-self-test.log`. Final commit checks are recorded in the STATUS entry. No full milestone gate: M8-T5's acceptance explicitly defers that to the merge after human approval (`plan/M8-tasks.md`, M8-T5); this round changes review evidence and STATUS only.
