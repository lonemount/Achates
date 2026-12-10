# M5-F3b-f2 — planting preflight and cause readings

Builder, 2026-10-11; base `ef648c1a`, claim `d7d26f2f`. Implements P1–P3 of `plan/M5-tasks.md`, M5-F3b-f2; C1's carried preflight; PLAN §9.5 and §10.3. Four operator-provided cores, commands in the foreground, no host-load wait or budget change.

## API readings and implementation

`LiftFailure` and `StructureFailure` already preserve their cause in the three-argument constructor. `GoldenIr.unit` and `DiffUnits.generated` formerly printed those wrappers as `ir-extract-failed` after only checking for fatal causes. They now print the root's existing `PipelineFailures.internal` representation when either wrapper has a cause. Cause-free wrappers retain their original rule/message. The fatal-chain and node-stop checks still run before any part line is produced. `RunCatalog.internalComponent`, `dumpFailures`, and `suiteProblem` retain the existing R2 classifier.

`IrRewrites.valid` formerly made its candidate list from the original document on every call. It now copies the current output list, so both the all-places attempt and each fallback candidate see earlier accepted methods. A hand-written scalar-table document has f and g each reading T only in its else, with r assigned before the if. Dropping either else alone is valid; dropping both leaves an unused constant. The first drop is accepted and the second skipped, leaving one place, one skipped place, and T unchanged. This avoids the reviewer's bytecode example's separate unassigned-local rule.

`DiffCommand` extracts and rewrites all active fixture documents before `Diff.run` starts methods. `oneRewrite` shares this exact path with preflight, with a singleton smoke suite list; the differential already adds `--stop-at-first-mismatch`. Java preflight shares `checkPatch` with `--check-patches`, using one installed-CLI dump as its changed-part baseline and no rebuilt suite control. Runtime replacements share `copyLean`, `apply`, `buildVerdict`, suite functions, and `judgeOne`. Failed Lake builds are read with f5's L1/L2 classifier. Rewrites also refuse F3/F4 part lines and require the explicit L1 prefix for a failed Lake build to be called a compile refusal. Suite summaries and the whole-checkout verdict key remain intact.

Preflight branches before mutation memo lookup, controls, equivalence proofs, reports and splice writes. Its local readings are never stored as mutation verdicts. Ordinary suite caches use disposable scratch paths, as required by PLAN §10.3; cleanup removes them unless `--keep` is requested. Entries run sequentially and completed per-entry trees are removed. `--one-per-path` filters in catalog order after target/id selection. Only one declared suite runs, at smoke irrespective of the requested tier.

## Validation

Claim T0 PASS: W46.3 s, C/f54.7/240 CPU s; hook PASS W8.8 s, C/f10.1/240, Q4/1, f1.00.

Initial focused tests: 42/43 pass; the source runner failed to compile because the new HashSet import was missing. Added the import. The first standalone self-test then found the new assertion incorrectly expecting operation ishl with an empty caseOps list; that existing API returns all when no case files have been indexed. Corrected the exact expectation for that test input. No production operation selection changed for this correction.

Final focused CLI validation: 43/43 tests pass (GoldenIrTest, IrRewritesTest, MutateCommandTest). The runner's self-test includes malformed rewrite documents, no-op plants, first-per-path selection, the emitted lift root crash read as F3, and the installed product's hand-written f/g document through IrReader, IrRewrites, IrWriter and IrValidator without a build or suite. Standalone self-test PASS, W1.924 s, U5.763 s, S0.251 s. Implementation T0 PASS W109.9/180 s, C/f229.5/240 CPU s, Q4/1, f1.00: all 1,884 IR and manifest goldens and 9,732 Lean modules equal, selected smoke 4,221/4,221 methods, 190,569 rows, zero mismatches/errors. Final source T0 PASS W53.8 s, C/f81.7/240 CPU s; implementation hook PASS W21.9 s, C/f39.5/240. Implementation commit `89671f6d`.

The requested `bin/achates mutate --check-planting --one-per-path --tier quick` ran exactly once, in the foreground on that commit: **PASS, exit 0**, all eight paths ok, W1265.477 s (21m5.477s), bash U1613.291 s, S538.431 s. Those bash CPU times are not the tier's cgroup budget reading. The IR rewrite path took 1128.0 s; observed new package builds and advancing fixture groups throughout, no stall. Java changed-part counts: lift 618, own 17, emit 96, ir 126. No C1 mutation verdict memo or report was kept; the default scratch directory was removed. Full preflight output and the eventual single gate table/timings are in `docs/runs/M5.md`.

Acceptance-record T0 PASS W8.9 s, C/f10.5/240 s; its hook PASS W9.0 s, C/f10.4/240. Checkpoint `c217f7f0` retains the unchanged implementation and passing preflight.

The single foreground `make gate` on that checkpoint **PASS, exit 0**: W619.3/1800 s, C/f1987.8/2400.0 CPU s, Q4/1, f1.00. All 105 check rows and all 83 review sets pass (65 fresh, 18 memoized); no cap failure, cancellation, unstarted step or wall-limit termination. This is a normal pass within the CPU share despite wall time above 600 s. Quick differential 14,157/14,157 methods and 2,797,659 rows, zero mismatches/errors; conformance 125/125; evidence 12,239/12,239 and all 1,884 stored results equal; determinism 1,227/1,227 fixtures. Full table/probe readings/output summary: `docs/runs/M5.md`. No second gate or preflight. Task moved to Done and the reviewer step requested in `docs/reviews/M5-F3b-f2.md`.

## Final audit: self-test classes before installation

After the gate, inspecting `frontend/cli/build.gradle.kts` and `scripts/gate.sh` showed that T0's Gradle command runs test before installDist, with no test dependency on installation. The new reflective document self-test would therefore fail in a fresh checkout, or inspect stale installed classes. This was a validation dependency I introduced, and corrected before the completion commit. Only the --self-test path changed: MutateCommand supplies its JVM/application-loader classpath to the source launcher; RunCatalog first uses those product classes and falls back to the installed API for standalone `java mutation/RunCatalog.java --self-test`. Regular planting and mutation runs are unchanged.

Focused validation after the repair: GoldenIrTest 20/20 and IrRewritesTest 17/17 pass; final MutateCommandTest 7/7 pass, including a source-only scratch checkout containing the runner and its pinned Lake-report resources, with no installed directory created. Combined scoped checks 44/44. The source-only check exercises the entire source self-test, including the actual IrRewrites API. Gate/preflight are retained on c217f7f0/89671f6d, respectively, and were not rerun; final T0 and its hook cover the completion tree. The reviewer request explicitly includes this loading repair.

Final handoff T0 PASS after the loading repair: W142.9/180 s, C/f162.6/240 CPU s, Q4/1, f1.00, every check ok. Wall above 60 s is within the fixed limit and CPU share. The normal commit hook runs T0 again; no gate or acceptance rerun.

## Step 1r-b — round 1 repair on main bb6e4c85 (2026-10-12)

Merged main first, including M5-F3b-f3's four `internal()` flags and M5-mutdeep-f4/f5/f6/f7. The three expected conflicts keep main's whole-checkout key, suite summary/exit reading and isolated source launcher, with this branch's P1/P3. Removed P2's cause-based reading and reflective product-class self-test. The existing CLI `IrRewritesTest.dropElseOnTwoMethodsValidatesAgainstEarlierRewritesAndKeepsTheConstant` owns the product document case. Every source launch, including self-test and planting, still uses a new empty absolute directory and removes it afterward.

Repeated the CLI catch search from f3's note. It finds GoldenIr (three catches), DiffUnits, ExtractCommand, CheckCommand, LeanCommand, Manifests, Scanner (four catches), and PackagePlan (an additional catch beyond the earlier census). `PipelineFailures.isInternal` reads only the four types' flags. GoldenIr and generated DiffUnits write `internal-failure: <compiler>: <message>` when true; decided failures, including CF2 with a cause, retain their previous part kinds/messages. Existing machine-failure and node handling remains. Commands without part lines follow their existing unwrapped failure handling. Scanner's unwrapped runtime exception is a report failure, not an exception escaping to picocli; its description treats the internal form as that runtime form. PackagePlan lets an internal tool failure escape its optional pack fallback.

The runner reads the part kind alone. A dump's `internal-failure` stops both mutant and control checks; any suite output with that kind is a harness error, including beside an oracle mismatch, and is not in KEPT. Existing `internal-error` R2 and decided F1 readings remain. Diagnostics print id, step, status and evidence, or command, exit and `no output`. No default, verdict key value, profile or kept-status set changed. GoldenIr's required change intentionally moves extraction keys once; no unrelated change in that class. No trusted or expected-file difference against merged main.

Initial merged Gradle validation found one failure in ScanCommandTest: rethrowing an internal scan failure incorrectly escaped to picocli's exit 1 instead of the existing scan report/exit 2. Corrected Scanner to the existing unwrapped runtime report behavior; no test expectation changed. The first run's log is retained in `m5-f3b-f2-data/repair-module.log`.

Merged module validation (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) passes after the scan correction. Unchanged review/M5-F3b-f2 passes Cause7, Plant7 and all eight path-selection checks, but its stand-in launches stop before any entry: run.sh still uses a populated compiled-class path (`java -cp "$tmp/rc" RunCatalog`) that main's f6 rejects. Owner: reviewer; no fixture edited and no launcher rule relaxed. Standalone log `m5-f3b-f2-data/repair-review.log` (W3.174, U4.786, S0.456 s). This launcher refresh belongs to the reviewer, alongside 1r-c's restored internal-failure checks.

Isolated source self-test PASS, W7.758 s, U24.143 s, S0.682 s (`java --class-path <new empty directory> mutation/RunCatalog.java --self-test`). Merge-tree T0 PASS, W42.3/180 s, C/f78.9/240 CPU s, Q4/1, f1.00; every row ok and all 1,884 IR/manifests plus 9,732 Lean goldens equal. Logs in the data directory.

### Acceptance blocker: lift-cf2-name-only

Focused real planting command, once on merged implementation `f3f52559` / STATUS cleanup `1230b955`:

```
bin/achates mutate --check-planting --only lift-cf2-name-only --targets lift --tier quick
```

Exit **2**, W24.849 s, bash U70.985 s, S7.671 s. Entry fails at apply/compile/dump after 19.9 s:

```
planting lift-cf2-name-only                       FAILED: step=apply/compile/dump status=harness error: harness error: assembler/java/spec/ArrStoreNarrow.error:1: internal-failure: assembler: spec.ArrStoreNarrow#boolStore(I)I: the JVM's check class failed for another reason than the verifier: java.lang.IllegalStateException: the reader failed during a link (19.9 s)
```

Main's `ClassFiles.reader` constructs a decided LiftFailure for its private Malformed (CF2). Main's `JvmVerifier.Loader.loadClass` catches a LiftFailure and throws `IllegalStateException("the reader failed during a link", failure)`; the TOOL reading at `JvmVerifier.fail` then constructs `LiftFailure.internal`. G4's P measurement can carry the same tool problem. Thus this entry can yield `internal()` true even though its direct CF2 failures remain decided. The f3 review already records the changed deepest cause of this plant's cf-nest55 row (`docs/reviews/M5-F3b-f3.md`, "The sweep"); it did not exercise the subsequent CLI flag reading. The failure above is the first dump part, not a root-based classification by this branch.

This conflicts with the acceptance sentence that this plant passes preflight. The required reading cannot make it pass: internal-failure is a harness error for every payload and component. Owner: architect, with a builder-trusted repair if the architect chooses one. No trusted path, fixture, rule, keep decision or comparison was changed to make it pass. No named fallback exists. Stopped here: full eight-path preflight **not launched**, single gate **not launched**, task **in progress**, no Done claim. The reviewer launch refresh is the other independent blocker. The operator's C1 slot is released rather than spent on a known blocked acceptance.

Merge commit `f3f52559` hook T0 PASS W22.1 s, C/f39.9/240 s; standalone STATUS-cleanup T0 PASS W9.0 s, C/f10.5/240, cleanup commit `1230b955` hook PASS W9.0 s, C/f10.6/240. Q4/1, f1.00 throughout. No push.

Stopping-record T0 PASS, W8.9/180 s, C/f10.5/240 CPU s, Q4/1, f1.00; every row ok. Normal commit hook remains enabled. Round 2 request explicitly records the two outstanding owners and does not claim merge readiness.

## Round 2 F4 repair and step 1r-b continuation (2026-10-12)

Starting head `be3306b6`, the reviewer's unchanged round-2 set. `commandEvidence` now takes `internalFailure(r.out())` first when present, the reviewer's `repair-evidence-internal` repair. The existing classification already gives a harness error beside a decided part or mismatch; the diagnostic now names the part that caused it. The self-test adds a decided CF2 part before the internal-failure part and checks both status and exact evidence. No fixture, catalog entry, classification or kept-status set changes.

The isolated source self-test passes once: W7.863 s, U24.377 s, S0.707 s. The unchanged `bash tests/fixtures/review/M5-F3b-f2/run.sh .` passes once, all 151 checks: W8.311 s, U11.190 s, S1.480 s, including `ir-internal-beside`. Logs: `m5-f3b-f2-data/round2-repair-self-test.log` and `round2-repair-review.log`. This is the repaired set-alone acceptance, before the preflight and gate. The focused `lift-cf2-name-only` run is not repeated: its recorded exit 2 is its acceptance under decision "M5-F3b-f2, round 2".

One sentence each in `docs/mutation.md` and `docs/testing.md` states that preflight exits 2 on an internal-failure part while the long run records that entry as a harness error and continues. The operator's order supersedes the reviewer's note: round 3 is requested after the single gate, on the final head. All long commands run sequentially in the foreground; no load wait, extra acceptance run or resource adjustment.

Resumed after the provider interruption. The saved self-test and set-alone logs both finish successfully on this unchanged repair, so neither is repeated. `round2-repair-preflight.log` ends after starting `ir-break-outer`; that interrupted run does not count. Its log is retained, and a separate complete foreground preflight follows the repair commit.

Repair committed through the normal hook as `9b2a25e5`. Before it, T0 PASS W53.0/180 s, C/f81.4/240 CPU s; hook T0 PASS W9.2/180 s, C/f10.9/240, Q4/1, f1.00. An initial timing-wrapper invocation exited 127 because `/usr/bin/time` is absent, before Achates launched (`round2-repair-preflight-launcher.log`). Bash timing then measured the single full foreground acceptance run.

Full `bin/achates mutate --check-planting --one-per-path --tier quick` on `9b2a25e5`: **PASS, exit 0**, all eight paths, W1297.234 s, bash U1623.801 s, S541.311 s (not tier C/f). `ir-break-outer` took 1141.2 s and made continuous progress through new package builds and fixture groups. Java changed-part counts stay lift 618, own 17, emit 96, ir 126. The runtime and JDK replacements and both rewrite paths pass. Full output: `round2-repair-preflight-full.log`. No focused CF2 repeat, kept mutation verdict or report; default scratch removed.

One foreground `make gate` on the same repair: **PASS, exit 0**, W757.9/1800 s, C/f2328.4/2400.0 CPU s, Q4/1, f1.00. Wall time above 600 s is within the limit and the CPU share. Every final check row is ok; full IR/manifests/Lean goldens equal (1884/1884/9732), determinism 1227/1227 fixtures, quick differential 14157/14157 methods, 2797659 rows, zero mismatch/error/timeout/crash; evidence 12239/12239 and all 1884 stored results equal. The gate's M5-F3b-f2 set passes whole (W19.8 s, C/f14.6 s). Some stored loaded-class cuts miss the new CLI dependency; the gate's normal whole-set fallback passes and relearns those cuts, so these are not failed final rows. Raw output/table and probe readings: `round2-repair-gate.log` and `round2-repair-gate.table`. Complete T1 summary/output/timings appended to `docs/runs/M5.md`. No second gate, deep run or parameter change.

All 107 check rows and 85 review sets pass (68 fresh, 17 memoized); conformance 125/125. Acceptance checkpoint `c818aa78` committed the complete output/table through the normal hook. Checkpoint T0 PASS W9.0 s, C/f10.5/240 CPU s; hook PASS W8.9 s, C/f10.5/240, Q4/1, f1.00. Moved both in-progress task records to one Done line and requested round 3 naming F4 in `docs/reviews/M5-F3b-f2.md`, preserving the rejected round-2 review as history. No implementation changes after the passing gate. Reviewer verdict and operator merge remain next; no push.
