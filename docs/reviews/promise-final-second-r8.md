status: rejected

Recommendation: amend the census claim at F1 before approval. This is the independent second opinion, not the person's approval or refusal of the package. No ninth round is started by this review.

## Property and scope

Every suite statement must have exactly its approved schema at admissible holes, with a decidable witness in its own module; the build, scan, listing, audit and cache must enforce the guards the package actually promises. A model theorem establishes only its stated model property, not JVM correspondence, and weak instances must not be represented as stronger results.

Reviewed the change from `81d9db0a6` and all six current promise documents, with PLAN §9, the cited ownership, IR and naming rules, and the requested mechanics read using `git show main:<path>`. No review file or note was opened. The initial tree was clean. The first-parent prerequisite check found both required merges. Mechanics: main `2b9a07bde`; promise: `90f742679`; prover heads: M8-T3a `9d034924e`, M8-T3b `132a3b71e`, M8-T3c `c8f261e6e`. Lane L1, cores 8 and 10; no performance claim.

## F1 — the promise describes a comprehensive census; the implementation explicitly provides a tripwire with an exception

**Sentence.** `proof-templates.md` §1: “the gate's census refuses any other invocation of `lake` or `lean` in `Makefile`, `scripts/`, `ops/` or `bin/`”. Section 5 correspondingly asks the reviewer to establish “that the census finds no other `lake` or `lean`” in those roots. Neither passage gives the census's supported forms or its allowed entry.

**Scenario and evidence.** In a scratch repository, track `scripts/probe.sh` containing `l\ake --version`. Main's `scripts/lake.sh --census` exits 0 and prints `census ok`. The shell resolves it to `lake --version`. The same holds for `l''ake --version`. The bare spelling is refused with exit 1. The probe substitutes a shell function which only prints `CALLED lake --version`; no actual Lake, configuration, file operation or child process runs in the probe. Thus the supported-forms census cannot establish the sentence's universal assertion, even for ordinary shell quoting.

There is also an intentional exception on the real tree: `scripts/gate-probe.sh:24` directly invokes the absolute toolchain Lean executable, with an empty environment and no elan proxy. The census accepts it by its path and preceding `readonly lean=...` assignment. Its purpose is host measurement, not a checkout build. This is consistent with the builder's rule, but contradicts an unqualified “any other invocation” or “no other” reading of the promise.

The wrapper's own header already says what it does: a tripwire for enumerated forms, with other forms left to the reviewer, and one allowed entry. The package omits both qualifications. This finding does not show an unguarded current Lake build, a wrong theorem, or a failure of the three preflight checks.

**Filed evidence.** `tests/fixtures/review/M8-T7-r8/run.sh [<repo root>]`, with its README. On the reviewed main implementation it reports two failures and exits 1; it also records the bare-spelling control and the allowed host-probe entry. These are shell-check fixtures, not JVM verdict files; the marker and `achates evidence` do not apply (`docs/fixture-format.md` §1).

**Repair.** State in §§1 and 5 that the census is a tripwire over its documented forms and tracked files, explicitly except the absolute-path host probe, and make inspection of all checkout Lake routes (including newly introduced invocation forms) the review obligation. Retain the concrete claim that the current checkout build routes use the preflight wrapper. Alternatively, if comprehensive refusal is intended, supply and review a design that enforces it; adding these two spellings alone does not establish it. Adapt this evidence set to the chosen wording in the reviewer follow-up.

**Owner.** M8-T5b for the package and the template's account of its guard. The builder (M8-T5p's check) only if the person chooses stronger enforcement instead of accurately stating the existing tripwire. No Templates.lean or prover-statement change is requested.

## What did not break

**Binding and checks.** Read `Templates.lean` through `verify` and both command paths: the common hole checker, generated-module provenance and proper-prefix exclusion, model/block reach roots and matcher exception, expression substitution into the schema, binder types/names, theorem-kind check, witness inputs, and type comparisons. The library's tests build all four schemas at zero and two parameters. The built schema values match the four fenced blocks and their fingerprints. The listing checks tags before kind/range classification, verifies every tag, and binds each witness to its statement's module. The audit consumes the same enumeration, including internal declarations and certificate axioms. I found no statement weaker than its schema through these paths.

Read `Scan.lean`'s full syntax list, options, import roots, identifier-leaf rule and refusal rendering, and `ScanTest.lean`'s measurement and cases. A fresh `open Lean in` probe naming `ofReduceBool` is refused with `ofReduceBool in nativeReductionNames (the component ofReduceBool)` before any suite build. The import driver reads suite headers without importing suite modules. The pinned Lean source `Lean/Meta/Tactic/BVDecide/Prover/Bitblast.lean`, `LratCert.toReflectionProof`, confirms the certificate-verifier application described by the amendment; the native-reduction census test builds.

Read `proof-suite.sh`, all phases of `proofs.sh` and the statement check, `scan_sources.lean`, `check_statements.lean`, and the axiom audit. The shared definition includes the root and Models; unsupported entry kinds and invalid module paths stop its readers. Read the three pins and compared each with main's configuration: byte-equal. Read the wrapper's preflight and exec, the bootstrap/generated-package/check calls, both tiers' first two steps, `proofs_tree`, and its `pk()` and tier-order tests. The key reads regular-file bytes independently of git's ignore rules; `.lake` is excluded while the always-run preflight rejects tracked entries there. The suite build follows the scan and model check.

Fresh wrapper controls under `build/`: an unchanged configuration reaches a logging Lake stand-in with the original arguments; a regular or dangling `lakefile.lean`, changed toolchain, linked configuration file, and tracked `.lake` entry each exit 1 without reaching the stand-in. The stand-in only logs; it writes no marker file.

**Vacuity and limits.** A fresh `exnFree` with `pre := fun _ => False`, proved by `False.elim hpre`, builds as a theorem but the complete pipeline rejects its missing witness. A precondition naming its model is refused by the hole reach rule. A fresh `loopInv` with `post := fun _ _ => True` and a valid normal-return witness verifies; this is expressly admitted by §§3.2, 4 and 5, not an undisclosed guarantee of an informative invariant. Singleton preconditions, constant specifications on constant domains, and all-throw/all-diverge equivalences remain admitted on the stated terms. The twelve submitted statements do not use those routes to disguise their named properties.

**The prover statements.** Read `git diff main...<branch> -- lean/ProofRegression/` for each branch; built one scratch snapshot of main plus those diffs and this branch's amended promise text. `scripts/proofs.sh` passes: 39 files admitted, nine models match the emitter, 12 statements and 12 witnesses, four templates; the listing records 24 verified and 0 refused, and the axiom audit passes.

| Branch | Statements and reading against the template |
|---|---|
| M8-T3a | `sum_correct`: full non-null arrays, signed sum reduced modulo 2^32. `gcdEuclid_correct`, `gcd_correct`: Nat.gcd on nonnegative signed inputs, including zero. `gcdSubtract_eq_gcdEuclid`: positive inputs and a separately written, terminating consumer Euclidean function. Each has its own valid witness. |
| M8-T3b | `popTricks_counts_set_bits`: all 32-bit inputs. `crc32Step_is_crc32_byte_step`: all accumulator/byte inputs and the eight-step reflected-polynomial specification. `adler32_is_rfc1950_adler32`: non-null arrays and the modulo-65521 fold. `crc32_returns_on_every_array`: normal termination for every non-null array, with no checksum-value assertion. |
| M8-T3c | `search_exnFree`: every non-null array, without sortedness. `search_loopInv`: sorted arrays; successful lookup or the signed insertion-point specification, with a normal-return witness. `dotPrefix_exnFree`: non-null first array and sufficient second-array length, also allowing null second input when the first is empty. `triSum_loopInv`: all signed inputs, the wrapped sum over pairs below the nonnegative length, with a normal-return witness. |

**Rest of the package.** The null-row amendment distinguishes a representable Lean `none` from a JVM value admitted by the comparison relation and A. The launch amendment explicitly excludes main-jar/module launches and says this frame is not checked. The [JAR specification's executable-jar attributes](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html) support the distinction between manifest exports/opens and an ordinary class-path launch; the [JVMS initialization rules](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5) retain the own-class/activation distinction used by `clinit_ok`. No new assumes word was introduced.

PLAN §9 cannot confirm divergence, the continuity argument, every possible environment satisfying A, a user's extraction/launch provenance, or the informativeness of arbitrary future holes. The package identifies those limits. In particular, the proof suite covers fixture models only, not generated-program or corpus models; the amended evidence table says so. These are limitations, not additional open findings.

## Validation record

Raw output stays under `build/`: `r8-proofs.log` (passing snapshot), `r8-negative.log` (missing-witness refusal and admitted weak instance), `r8-reach.log`, `r8-native.log`, `r8-preflight.log`, `r8-census.log`. Reproduce the positive snapshot by archiving main's `lean/`, `scripts/`, `Makefile` and `versions.toml` under build, applying the three stated prover diffs there, copying this branch's promise files and main's goldens named by each model's SOURCE, then running that snapshot's `scripts/proofs.sh` with `ACHATES_CLI` pointing to this checkout's `bin/achates`. No tracked product file was changed.

The required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed (exit 0, `build/r8-gradle.log`). Repository tier results are appended below when complete.

`make gate` ran once in the foreground on the promise branch and failed at `make check-promise`: the five changed draft documents have no human-approved lock update. The parallel Gradle build was cancelled; later steps (including proof/review steps) were not run, so this is not a passing gate. The separate snapshot proof run and census reproducer above are the evidence for this review. No tier limit or share was raised, and no gate was repeated.

| Gate step | Result | Wall seconds | CPU seconds |
|---|---|---:|---:|
| content hash | ok | 0.8 | — |
| install CLI | ok | 0.3 | 0.3 |
| fixture lint/build/list | ok | 0.8 / 3.4 / 2.0 | 0.5 / 2.0 / 0.7 |
| forbidden keywords | ok | 0.3 | 0.0 |
| mutation runner self-test | ok | 67.9 | 44.4 |
| deep verdict judge self-test | ok | 1.0 | 0.9 |
| check-promise | FAILED (2) | 0.0 | 0.0 |
| Lake libraries/conformance | ok | 53.9 | 22.4 |
| Gradle build | cancelled | — | — |
| coverage | ok | 3.4 | 0.9 |
| public licenses | ok | 8.6 | 2.3 |
| gate shell accounting | accounting | — | 293.5 |

Gate total: wall 189.5 s, budget 600 s, limit 1800 s; C=368.5, factor=1.00, judged=368.5, Q=2/1, share=1200.0. Raw table: `build/r8-gate.log`. Recorded here because the reviewer's writable documentation paths exclude `docs/runs/`.

`make t0` passed before commit: wall 6.0 s, C=6.9, factor=1.00, judged=6.8, Q=2/1, share=120.0 (`build/r8-t0.log`). Shell syntax and whitespace checks passed. The commit hook runs t0 again.
