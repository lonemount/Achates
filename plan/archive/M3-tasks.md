# M3 tasks — arrays, narrow types, ownership v1, heap-shape monitor, evidence, promise package v1

Written by the architect on 2026-10-03 (branch `M3-plan`) from `plan/M3.md`, PLAN §6–§13, `STATUS.md`, `docs/runs/M2.md` (M2-budget4's entry), `docs/notes/budget4.md`, `docs/notes/m3-switch-trial.md`, `docs/reviews/M2-R2-report.md`, `docs/reviews/M2-T6a.md`, `docs/ir-spec.md` sections 1 and 8, `docs/value-format.md`, `docs/fixture-format.md`, `tests/fixtures/CATALOG.md` and `scripts/gate.sh`. The goal, acceptance and "Done when" of `plan/M3.md` still apply; this file splits the work, assigns roles and orders it. The reasons are in `docs/decisions.md`, entry "M3-plan". It replaces RUNBOOK §4's Day entries for M3 (RUNBOOK §6, "Changing the plan part way through"); "Commands" at the end has the `ops/agent` lines.

**Amended at M3-D2** (architect, 2026-10-03; decision "D2 sealed"). Loops and recursion stay `partial_fixpoint`, and the runtime's operations are sealed against the kernel. The changes:
- M3-T11 no longer switches the default to fuel. It becomes a trusted task: the emitter's random tests at scale build the default form.
- M3-T4a, T1c and T3c no longer wait for M3-T11, and M3-T11 leaves the budget set.
- M3-T2 declares its operations with `sealed def` and extends `AchatesProof.Sealed` to them.
- M3-T4a presents `partial_fixpoint` as the form and fuel as the fallback in `docs/naming.md`.
- M3-T8 decides the small-constant rule under the new decision.
- M3-T9b states PLAN §13 as written, with no fuel bound, and does not wait for a PLAN edit.
- M3-S3 loses its clause about D2.
- New task M3-T17: `achates affected` and the mutant runner read `sealed def`.

**Amended at M3-T13a's third review** (architect, 2026-10-03; decision "M3-T13a split"). M3-T13a's review was rejected three times (PLAN §11.8). Its keys learned which runtime definitions a result reads by reading Lean source as text, and each round found Lean syntax that the reader misses. The person chose to split it. The changes:
- M3-T13a is closed, and its branch is not merged.
- New task M3-T13d (builder, then a reviewer step), on a branch from `main`. It carries over what the reviews found sound. The runtime part of every key is one function, which returns the hash of the whole runtime, so no key reads Lean as text.
- M3-T13d also fixes two things in `scripts/gate.sh`. The Gradle build stops reinstalling the CLI while other steps use it, and `review/M3-T2` becomes a timed set.
- Everything that waited for M3-T13a now waits for M3-T13d:
  - M3-T13b, T16a, T5, T6 and T7 merge after it;
  - M3-S2 depends on it;
  - it is in the budget set, so every fixture branch merges after it.
- Dependencies read from Lean's elaborated environment are M4-T10, early in M4 (`plan/M4.md`).
- The person drops branch `M3-T13a` after M3-T13d merges.

**Amended at M3-T9b** (architect, 2026-10-03; decision "M3-T9b"). `ops/merge` refuses a branch that changes `docs/promise/*.md` without both promise reviews, so M3-T9a cannot merge alone. The changes:
- M3-T9a's commits merge with M3-T9b's: branch `M3-T9b` starts from M3-T9a, and `ops/finish M3-T9a` is not run.
- M3-T9b runs now, not late; its reviewer step and M3-T10 follow on its branch.
- M3-T3a depends on M3-T9b (merged) instead of M3-T9a; M3-T1a merges after M3-T9b.
- A word that M3-T3a or T3b needs and the drafts lack is M3-T9c (architect), and both reviews run again on it, before M3-S3.
- The word `zero_or_one(p)` is now `in_range(p)`, for every parameter of type `Z`, `B`, `S` or `C`.

**Amended at M3-T9c** (architect, 2026-10-03; decision "M3-T9c"). The person read the two reviews of v1 and asked for a revision before approving: M3-T9c, on its own branch from `main`. The changes:
- M3-T9c revises the four drafts (`docs/notes/promise-v1-revision.md` says what was done for each finding); then both reviews run again on its branch, and `ops/finish M3-T9c`. M3-S3 waits for it.
- M3-T3a takes five points from the revision (its section): `writes`, the document's digest, `null` left behind, the intrinsics, and the order of `assumes` with the new kinds.
- M3-T3c: `achates lean` refuses a manifest written from another document.
- M3-T1a: A7 says that the initializer of the entry's own class runs before the activation.
- `plan/M4.md`, `M5.md`, `M6.md` and `M7.md` get "Carried from M3-T9c".

**Amended at M3-T9d** (architect, 2026-10-03; decision "M3-T9d"). The person read the two round-2 reviews and asked for one more revision before approving. The person also decided that `frontend/ir` becomes trusted code. The changes:
- M3-T9d, on a branch that starts from M3-T9c, revises the four drafts for the round-2 findings (`docs/notes/promise-v1-revision.md` section 4). Then both reviews run a third round on its branch, and `ops/finish M3-T9d` merges M3-T9c's commits with its own, as M3-T9b merged M3-T9a's. `ops/finish M3-T9c` is not run. M3-S3 waits for M3-T9d.
- `frontend/ir` becomes trusted code through a governance change that the person makes after M3-T1a (with T1b) merges: `agents/paths.toml`, `CLAUDE.md`, PLAN §11.2 and §13. M3-T1b stays an untrusted task on branch `M3-T1a`. From the change, a task that changes `frontend/ir` is `[trusted]`: builder-trusted, then a review. No M3 task after M3-T1a+T1b plans to change it; one that needs to splits that part out as a trusted task.
- `plan/M4.md` to `plan/M7.md` get "Carried from M3-T9d".

**Amended at M3-T9e** (architect, 2026-10-03; decision "M3-T9e"). The person read the two round-3 reviews, which found no gap that breaks the claim, and chose a last small revision before approving. The changes:
- M3-T9e, on a branch that starts from M3-T9d, revises the drafts for N7 and N8 (`docs/reviews/promise-v1-r3.md`) and S25 to S29 (`docs/reviews/promise-v1-second-r3.md`); `docs/notes/promise-v1-revision.md` section 5 says what was done for each. Then two quick checks on its branch: the reviewer and the second opinion each confirm only that their own round-3 findings are closed. `ops/finish M3-T9e` merges M3-T9c's and M3-T9d's commits with its own; `ops/finish M3-T9d` is not run. M3-S3 waits for M3-T9e.
- The governance change for `frontend/ir` is the person's option B: the operator applies it right after M3-T1a (with T1b) merges.
- **New task M3-R2** (reviewer): an adversarial review of all of `frontend/ir`, with fixtures, after M3-T1a merges and after the governance change, before M3 closes. All of its code up to M3-T1b was built as untrusted code; `soundness.md` 6.4 now says so, and names M3-R2. M3-T15a waits for M3-R2, and M3-S4 does not close M3 without it. M3-S3 does not wait for it.
- M3-T1a: A7 points to `clinit_ok` as M3-T9d defined it (each class that the activation needs initialized, an erroneous one included).
- `plan/M5.md` and `plan/M7.md`: their "Carried from M3-T9d" lines follow the revised text.

**Amended at M3-T9f** (architect, 2026-10-03; decision "M3-T9f"). M3-T9e and M3-T1a are merged, and the person applied the governance change for `frontend/ir` in `946b110`, with P1 (in M3-T9e's wording) and P6. PLAN §13's trusted line now names `frontend/ir` and `jackson-core` in its first sentence, and the CLI, Lean's elaborator and Lean's core library in a second ("On the path, and built as untrusted code or Lean's"). The changes:
- M3-T9f, on a branch from `main`, brings `soundness.md` section 6, `docs/notes/promise-v1-summary.md` and `docs/notes/promise-v1-revision.md` in line with PLAN as now written, with no other change of meaning (revision note, section 6). Then two quick checks on its branch, round 5: each confirms only that the package quotes and describes PLAN §13 as of `946b110`, and that nothing else changed. M3-S3 waits for `ops/finish M3-T9f`.
- `frontend/ir`'s history and M3-R2 are now in `soundness.md` 6.1, with the rest of PLAN's list; M3-R2, M3-S3 and M3-S4 point there.
- A further round, if the person asks for one, is M3-T9g.

**Amended at M3-S2** (architect, 2026-10-04; decision "M3-S2"). The checkpoint. The changes:
- `plan/coverage.toml`: `[M3]` is complete. It asks for the rules per verdict, the reason codes and the 44 operations, with `DUP_X2`, `DUP2_X2` and `ANEWARRAY`. `[M3.kotlin]` and `[M3.assembler]` are new. `MONITOR` and `UNSUPPORTED_TYPE` go to `[M4]` (`plan/M4.md`, "Carried from M3-S2").
- No waiting line goes: every file still needs M3-T1c.
- **New task M3-R3** (reviewer): the header of `tests/fixtures/review/M3-T1a/Nulls.java`. It must merge before the last of the seven pipeline tasks writes its Done line.
- No shared regeneration of IR and Lean.
- No reducer is planned yet: no merge gate's load is on record. M3-S4 reads the rule again.
- M3-F7 also names the 44 operations in `tests/fixtures/CATALOG.md` §6, and renames `ArrStoreNarrow.asm.pending`. M3-F5 asked for that file's waiting line, which is now in `STATUS.md`.
- Two items go to M4-plan (`plan/M4.md`, "Carried from M3-S2"): Kotlin's `checkcast` on arrays, and a lone surrogate in a refusal's `detail`.

**Amended at M3-T1c-nullcmp** (architect, 2026-10-04; decision "M3-T1c-nullcmp"). The architect's step on branch `M3-T1c` decided `PitNullCompare#nullFirst`: javac writes `null == a` as `if_acmpne` against `aconst_null`. The changes:
- The text does not change in M3: L16 and section 7 keep refusing every `if_acmp<cond>`. No builder-trusted step is added to M3-T1c before its review.
- M3-T1c's test-writer step also moves `nullFirst` out of `pitfall/PitNullCompare.java` into a new javac-only fixture, `pitfall/PitNullFirst.java`. Its waiting line is in `STATUS.md`. M3-F6's "waits" list names it.
- The rule goes to M4, with `IDENTITY` (`plan/M4.md`, "Carried from M3-T1c").

**Amended at M3-integ-merge** (architect, 2026-10-04; decision "M3-integ-merge", which amends "M3-integ"). M3-T4b's builder could not commit the merge of `main`. On the merged tree, a test of M3-T6 (`EvidenceJudgeTest`, `frontend/cli`) still expects arrays unlifted. M3-T6's pinned evidence results also change: 17 follow the 25 manifests, and three are stale until the four headers are derived again. The changes:
- **The merge commit is the untrusted builder's.** It contains the 25 manifests, the 17 evidence results (written with the fixtures named, never `--all --update`), the test's two lines and the `STATUS.md` marks, all in that one commit. It merges `main` at `473959a`.
- **`evidence --all` may be red at M3-T4b's gate,** on the four headers' methods and their three stale results only, until the review derives the headers again. M3-T4b's builder then writes those three results in a commit of their own.
- **Placement.** This paragraph sits above "Ids.", after this branch's M3-T1c-nullcmp paragraph, although it amends M3-integ's below. It was recorded on `M3-T4b` before the merge of `main`. `main` added M3-mutkinds' and M3-integ's paragraphs right after "Ids.", so a paragraph written there on this branch would conflict.

**Ids.** `M3-T<k>` is task k of `plan/M3.md`; a letter marks a split. Tasks 11 to 16 are new in `plan/M3.md` (decision "M3-plan", item 1): 11 to 13 place the items of "Carried from M2-S3". `M3-F<k>` are the test-writer items in `plan/M3.md`'s order; F5 to F7 are new there. `M3-S<k>` are steps: S1 switches the milestone line, S2 is the architect's checkpoint, S3 is the person's approval of promise v1, S4 the hand-off. `M3-R1` and `M3-R2` are reviewer tasks that are not the review of a branch, as M2-R1 was. A *step* on another task's branch (a test-writer step, a triage step, a reviewer step) has no id of its own: it is part of that task and its branch.

**Amended at M3-mutkinds** (architect, 2026-10-04; decision "M3-mutkinds"). M3-F4 found no kind for two mutants of `plan/M3.md`: `ALIAS_STORE` switched off, and a dropped `check.index`. The changes:
- **New kind `java-patch`.** A planted bug in a trusted Java component is a patch of its source. The runner applies it in a scratch copy and builds the module there, so the product has no switch for it.
  - The test writer writes the entry (the bug and `caught_by`).
  - A builder writes the patch.
  - The reviewer checks the patch against the entry.
- **New task M3-T18:** a test-writer step, then a builder step, then a reviewer step.
- **M3-F4 merges as is**, and no longer after M3-T1c.
- **M3-T15a** waits for M3-T18, and runs its entries with the rest.
- `plan/M5.md` gets "Carried from M3-mutkinds": the other checker entries, and task 5 decided for Java components.

**Amended at M3-integ** (architect, 2026-10-04; decision "M3-integ"). M3-T1c, approved, could not merge `main`: with M3-T3c's checker, the checker accepts methods that M3-T1c's emitter defers (`Deferred`) and four reviewer headers keep `REJECT` until M3-T4b, so `review fixtures: M3-T3c` is red and `achates lean --manifest` refuses four documents. The changes:
- **M3-T1c and M3-T4b reach `main` together.** M3-T4b's branch starts from `M3-T1c` (`ops/agent -b M3-T1c`), and `ops/finish M3-T4b` merges both. `ops/finish M3-T1c` is never run.
- **The staged merge in `wt/M3-T1c` is aborted** by the person. Afterwards `ops/merge M3-T1c` only removes the worktree.
- **M3-T4b's first commit merges `main`**, with the 25 manifest goldens written again in the same commit (builder-trusted).
- **M3-T4b's builder writes both Done lines.** Its review also covers the 25 manifests, and derives the four headers again.
- **M3-T18's builder step splits:** 2a once M3-T6 is merged, and 2b (the `lift` patch) once M3-T4b is merged.
- **M3-T15a** waits for M3-T4b, which brings M3-T1c, as before.
- **Placement.** This paragraph and M3-mutkinds' sit below "Ids." on purpose. M3-T1c's branch added "Amended at M3-T1c-nullcmp" right after M3-S2's paragraph, so `main` must not change that place before M3-T4b's builder has merged `main`. Any later amendment goes below this one.

**Amended at M3-T4b-done** (architect, 2026-10-04; decision "M3-T4b-done"). M3-T4b's builder ran its gate with the two Done lines in the tree. All seven pipeline tasks were then done, so 460 (fixture, compiler) pairs became active with no golden and no evidence result. The product lists a missing golden or result of an M3 fixture and does not fail on it. Two reviewer sets do fail on it: `review/M3-T6` check 1 and `review/M3-D2spike`. The builder withheld the lines. The changes:
- **One commit on M3-T4b activates the fixtures.** M3-T4b's builder writes it after one `make gate` on that tree. It holds the Done lines of M3-T1c and M3-T4b, the goldens (IR, manifest, Lean) and the evidence result of every pair the lines activate, and the waiting lines removed. **Review round 2** confirms the goldens and results. Then `ops/finish M3-T4b`.
- **M3-T15a no longer writes the M3 goldens or removes the waiting lines.** It keeps the mutants, its gate and the record. It writes a golden only for a fixture that is still without one when it starts, and is reviewed if it does.
- **M3-T8 and M3-T18's step 2b** still wait for M3-T4b merged, which now includes the activation.
- **The generator step** stays as the person decided: once, unattended, after M3-T8 merges. It also waits for M3-memcap, the memory cap of a model process, so that one row cannot get the run killed.

## Every task

- **Claim it** under "Tasks in progress" in `STATUS.md` when you start. Do not edit the task list (decision "STATUS task list"). A step on another task's branch claims a line `<task> <role> step`.
- **Verification scope** (decision "M3-plan", item 8). Run:
  - the task's acceptance lines, from the repository root, in a fresh shell, inside the agent image;
  - `make t0` before each commit (the hook does);
  - `make gate` **once** before you say done or request review. A run that fails only over its budget, with every step that finished `ok`, counts: record its table and the steps it cancelled, and do not rerun it (decision "M2-over-budget"). The merge gate decides;
  - `AFFECTED=1 make deep` only when the task changes a trusted component (`frontend/{lift,structure,own,emit,kotlin}`, `lean/AchatesExec*`, and `frontend/ir` from the governance change of decision "M3-T9d"; PLAN §10.4), and only that. Untrusted tasks run no deep tier unless their acceptance names one step of it.
  
  Never rerun a whole tier or a whole catalog to refresh one result: one method is `achates diff --method <id>`, one set is its `run.sh`, one mutant is `java mutation/RunCatalog.java --only <id> --splice <record>`.
- **At most three containers at once** (decision "M2-cores"): every session, every step on a branch and every merge gate counts. "Order" below says what goes first.
- Write what you learned about an API or spec to a new `docs/notes/<topic>.md`, one file per topic, so that parallel branches do not conflict.
- **Review.** `ops/finish` sends a branch to review when it changes `frontend/{lift,structure,own,emit,kotlin}`, `lean/AchatesExec*` or `tests/fixtures/expected/`. A trusted task whose change lies elsewhere (M3-T1a, M3-T3a, M3-T4a: docs) requests review by writing `docs/reviews/<task>.md` with `status: requested`. A step listed as "reviewer step" in an untrusted task is requested the same way.
- **Goldens.** A change that alters a golden carries the new golden in the same commit (PLAN §9.2; t0 judges the affected goldens). For a trusted change the reviewer confirms the diff; for an untrusted one, triage (PLAN §11.6). Never commit a golden that you have not read the diff of.
- **The milestone line** says M2 until M3-S1 sets it to M3 (decision "M3-plan", item 9). Never commit a change of the token: that is S1's. From S1 on, every part with `milestone: M3` is active unless it waits.
- **New fixtures say `milestone: M3`.** A part with a golden, or of an earlier milestone, never waits.
- **Waiting fixtures** (decisions "M2-replan", "M2-waiting-lines", "M3-plan" item 6). The lines are the architect's and are in `STATUS.md` now:
  - every file on an F task's **"waits"** list below, one line each, and the directories `tests/fixtures/java/ownership/` and `tests/fixtures/kotlin/ownership/`;
  - the review sets `tests/fixtures/review/M3-T1a/`, `M3-T1c/`, `M3-T2/`, `M3-T3a/`, `M3-T3b/`, `M3-T3c/`, `M3-T4b/`, `M3-T16b/`;
  - each names the seven tasks of the M3 pipeline: **M3-T1c, M3-T2, M3-T3b, M3-T3c, M3-T4b, M3-T16a, M3-T16b**. A part under such a path is judged once all seven have their line under "Done this milestone".
  
  Write exactly the files of your list. A file no list names, or another review set that needs to wait, is a question for the architect under "Needs a human", asked before the file's commit (decision "M2-waiting-lines", item 2). Removing a line is open to every role; adding or changing one is not.
- **The builder of a task that fixtures wait for** (the seven): when you write your Done line, the fixtures that wait for your task and whose other tasks are done become active on your branch, and your `make gate` judges them. A mismatch is yours to fix or a finding to file, never a fixture to edit; until it is closed the Done line is withheld, as M2-T2c's was. If your Done line is the one that activates fixtures, their goldens and evidence results go in the same commit, after your gate (decision "M3-T4b-done"). To run them earlier, use `--with-waiting`.
- **Scope of M3** (decision "M3-plan", item 2). Static methods, as in M2, over `int`, `long`, `boolean`, `byte`, `short`, `char` and arrays of primitive element type, one or more dimensions, with branches, loops and the static calls of M2 (L19: `I`, `J`, `Z` descriptors only). Still refused, with a reason code: fields, `this`, objects other than primitive arrays, instance calls, a call whose descriptor has another type than `I`, `J`, `Z`, exception handlers, `athrow`, `float`, `double`. A method is never lifted in part.
- **Reviewers.** Each set goes in `tests/fixtures/review/<task>/`. From M3-T13b, a set declares what it reads (M3-R1 writes the declarations of the existing sets); a new set comes with its declaration. A set takes at most 30 s in the gate on a quiet machine, checked as 60 CPU-seconds read at a quiet machine's load (M3-T13c). Slower checks go behind `run.sh --deep`. A set of array programs waits under the line the architect wrote for it (above).
- **Gate steps.** When you change or add a step, update the matching row of `docs/testing.md` §7 in the same commit. If a merge conflicts on neighbouring lines, keep both sides' steps.

| `scripts/gate.sh` step | Changed by |
|---|---|
| gate: `diff --profile quick, fixtures + generated` | M3-T13d (keys, selection), M3-T5 (monitor on), M3-T16a (values), M3-T8 (arrays in the seed set) |
| gate: `conformance --profile quick` | M3-T13d (keys), M3-T7 (exhaustive narrow operands, array operations) |
| gate: `build of generated code` | M3-T13d (keys, only the packages needed) |
| gate: `determinism check` | M3-T13d (keys), M3-T3c (the manifest) |
| gate: `golden IR and Lean of the fixtures` | M3-T3c (manifest goldens); one regeneration read by the later steps: M3-S2 decides (`docs/notes/budget5.md` section 5, carried by M3-T13d) |
| gate: `review fixtures: <set>` | M3-T13b (keys from a declaration), M3-T13c (the cap at a quiet load), M3-T13d (`review/M3-T2` timed; no CLI reinstalled under the sets) |
| gate: `evidence --all` | M3-T6 (replaces `skipped (M3)`) |
| gate: `coverage rule (achates coverage)` | M3-T14 (rules per verdict, reason codes) |
| gate: `gradle build` | M3-T13d (no reinstall of the CLI while other steps use it) |
| deep: the proofs of the keys | M3-T13d, M3-T13b |

## What differs from `plan/M3.md`

- **Task 1 splits three ways:** T1a (builder-trusted) writes the M3 constructs into `docs/ir-spec.md`; T1b (builder) brings `frontend/ir` to it on the same branch; T1c (builder-trusted) is the lifter. `aconst_null`, `ifnull`, `ifnonnull` and the references in the type check (carried from M2-plan) are T1a's and T1c's.
- **Task 3 splits three ways:** T3a writes this milestone's rules and the manifest into `docs/ownership.md`, no code, so the test writer starts from the rules; T3b is the checker; T3c (builder) wires it into the pipeline, makes `achates lean` refuse to run without a manifest, and adds manifest goldens.
- **Task 4 splits:** T4a is the ten open points of `docs/naming.md` (from M2-S3), doc only; T4b is the emitter.
- **Task 9 splits:** T9a drafts `assumptions.md`, `same-behavior.md`, `licenses.md` early (T3a's manifest uses only `assumptions.md`'s words); T9b drafts `soundness.md` (PLAN §13 as written; decision "D2 sealed") and carries the two reviews; task 10 is T9b's second-opinion step.
- **New tasks 11 to 18:** fuel by default (11; since M3-D2, the emitter's random tests in the default form), the trusted half of M2-budget4 (12), the reducer (13a, 13b, 13c; 13d replaced 13a after its third review, decision "M3-T13a split"), the coverage rule for rules and reason codes (14), triage (15a, 15b), the value format for M3 (16a, 16b), the tools that read the runtime's text on `sealed def` (17, added at M3-D2), the mutants of the trusted Java components (18, added at M3-mutkinds). **New M3-R1** (reviewer): each set's declaration.
- **New test-writer items F5 to F7:** the JVMS fixtures of the M3 groups and M3's unsupported features; tricky source and the null and order pitfalls; conformance cases.
- **The `this.w` forms** of `plan/M3.md`'s test-writer list are M4's: M3 has no fields and no `this` (`docs/ir-spec.md` section 8). F1 writes each rule over array parameters. **Calls that pass or return arrays** (`CallVoid`, `CallReturnsArray`, `RecursionArray`, `ArrVarargs`) are M4's, and `CallBoolArg` waits for v1's answer on `boolean` arguments (`plan/M4.md`, "Carried from M3-plan").
- **Not in M3:** non-ASCII selectors (M2-F10; no M3 fixture needs one; `plan/M6.md`).

## Summary

"Depends on" lists what must be merged before the task starts. "Merges after" lists what must be merged before its branch merges. "Budget set" is S1, T13b, T13c, T13d and R1: every fixture branch merges after it (decision "M3-plan", item 3; M3-T11 left it at M3-D2, decision "D2 sealed", because it no longer rewrites a golden; M3-T13d took M3-T13a's place, decision "M3-T13a split"). "Not at the same time as" lists the tasks it should not run beside, besides those it depends on or that depend on it ("—": none); every other pair can run at the same time, and the three-container limit and "Order" decide what actually runs.

| Id | Tag | Role | Depends on | Merges after | Not at the same time as |
|---|---|---|---|---|---|
| M3-S1 | untrusted | triage (+ reviewer step) | — | — | — |
| M3-T11 | trusted | builder-trusted | — | — | — |
| M3-T17 | untrusted | builder | — | — | — |
| M3-T12 | trusted | builder-trusted | — | — | — |
| M3-T13c | untrusted | builder | — | — | T13a, T13b (all three change the review and memo code of `scripts/gate.sh`; T13c is small and goes first) |
| M3-T13a | untrusted | closed: rejected after three rounds (PLAN §11.8), not merged; replaced by T13d | — | — | — |
| M3-T13d | untrusted | builder (+ reviewer step) | — | — | — |
| M3-T13b | untrusted | builder | — | T13d, T13c | T13c |
| M3-R1 | untrusted | reviewer | T13b | — | — |
| M3-T9a | untrusted | architect | — | with T9b (branch `M3-T9b`; decision "M3-T9b") | — |
| M3-T1a | trusted | builder-trusted | — | T1b (same branch), T9b | — |
| M3-T1b | untrusted | builder | T1a's spec commit (branch `M3-T1a`) | — | — |
| M3-T2 | trusted | builder-trusted | — | T17 | T4a (`docs/naming.md`: different sections, one at a time) |
| M3-T16a | untrusted | builder | — | T13d | — |
| M3-T16b | trusted | builder-trusted | T16a, T2 | — | — |
| M3-T3a | trusted | builder-trusted | T9b, T1a+T1b | — | — |
| M3-T4a | trusted | builder-trusted | — | — | T2 |
| M3-T14 | untrusted | builder | — | — | — |
| M3-T1c | trusted | builder-trusted (+ test-writer step) | T1a+T1b | S1; merges with T4b (branch `M3-T4b` starts from it; decision "M3-integ") | — |
| M3-T3b | trusted | builder-trusted | T3a | — | — |
| M3-T3c | untrusted | builder (+ test-writer step, reviewer step) | T3b | S1 | — |
| M3-T4b | trusted | builder-trusted | T1c (its branch starts from `M3-T1c`; decision "M3-integ"), T2, T3a, T4a, T16a | T3c, T16b; takes T1c to `main` with it | — |
| M3-T5 | untrusted | builder | T3a | T13d, T3c | — |
| M3-T6 | untrusted | builder (+ reviewer step) | T5, T3c | T13d, T13b | — |
| M3-T7 | untrusted | builder | T2 | T13d | — |
| M3-T8 | untrusted | builder | T4b | T5 | — |
| M3-T9b | untrusted | architect (+ reviewer step; T10) | T9a (its branch starts from it) | — | — |
| M3-T10 | untrusted | promise-second-opinion | T9b's draft (on branch `M3-T9b`) | — | the reviewer step of T9b may run beside it; neither reads the other |
| M3-T9c | untrusted | architect (+ reviewer step, second-opinion step) | T9b merged | — | the two review steps beside each other; neither reads the other |
| M3-T9d | untrusted | architect (+ reviewer step, second-opinion step) | T9c (its branch starts from it) | — | the two review steps (round 3) beside each other; neither reads the other |
| M3-T9e | untrusted | architect (+ reviewer's quick check, second opinion's quick check) | T9d (its branch starts from it) | — | the two quick checks (round 4) beside each other; neither reads the other |
| M3-T9f | untrusted | architect (+ reviewer's quick check, second opinion's quick check) | T9e merged; the governance change (`946b110`) | — | the two quick checks (round 5) beside each other; neither reads the other |
| M3-R2 | untrusted (a fix on its branch is trusted: builder-trusted) | reviewer | T1a+T1b merged; the governance change for `frontend/ir` | — | — |
| M3-F1 | untrusted | test-writer | T3a | budget set | — |
| M3-F2 | untrusted | test-writer | T1a+T1b | budget set | — |
| M3-F3 | untrusted | test-writer | T3a | budget set | — |
| M3-F4 | untrusted | test-writer | T1a+T1b, T2, T3a | T2, T3b (T1c dropped at M3-mutkinds: merges as is) | — |
| M3-F5 | untrusted | test-writer | T1a+T1b | budget set | — |
| M3-F6 | untrusted | test-writer | T1a+T1b | budget set | — |
| M3-F7 | untrusted | test-writer | T2 | T7 | — |
| M3-R3 | untrusted | reviewer | — | before the last Done line of the seven pipeline tasks (M3-T1c, T2, T3b, T3c, T4b, T16a, T16b) | — |
| M3-S2 | — | architect | T1a, T2, T3a, T13d, T14 | — | — |
| M3-T18 | untrusted | test-writer step, then builder, then a reviewer step | F4 (merged), for the test-writer step; T3c and T6 (merged), for builder step 2a; T4b (merged, with T1c), for builder step 2b (decision "M3-integ") | T4b, T6 | — |
| M3-T15a | untrusted | triage (reviewed if it writes a golden; decision "M3-T4b-done") | S2 and every task above except the promise tasks (T9b to T9f, T10); M3-R2 and M3-T18 included; T1c merged with T4b | — | — |
| M3-S3 | — | person (operator session) | T9e merged with both reviews (round 3) and both quick checks (round 4); the governance change for `frontend/ir` (done, `946b110`); T9f merged with both quick checks (round 5) | — | — |
| M3-T15b | untrusted | triage | T15a, S3 | — | — |
| M3-S4 | — | architect | T15b, R2 | — | — |

## Order

Three containers at most. Start a task when what it depends on is merged and a slot is free, the lowest number first. A review, a step on a branch and a merge gate take a slot too.

1. **M3-S1** (triage; then its reviewer step). First, as M2-S1 was.
2. **M3-T11** (builder-trusted; a short review): the emitter's random tests in the default form (since M3-D2; no golden changes).
3. **M3-T13c** (builder): small, and it stops the `OVER CAP` failures of loaded agent gates for every task after it. **M3-T17** (builder) beside it: small, and M3-T2 merged after it.
4. **M3-T12** (builder-trusted; a short review): every worktree's first Gradle run gets faster.
5. **M3-T13d** (builder; reviewer step), now: M3-T13a was rejected after three rounds and split (decision "M3-T13a split"). M3-T13b may run beside it and merges after it.
6. **M3-T9a** (architect), then **M3-T9b** on a branch that starts from it (architect; PLAN §13 as written, decision "D2 sealed"); then its reviewer step and **M3-T10** beside each other; then `ops/finish M3-T9b`, which merges both (decision "M3-T9b"). M3-T3a waits for the vocabulary on `main`.
7. **M3-T1a**, then **M3-T1b** on the same branch, then the review: the test writer and the lifter wait for the spec. Right after `ops/finish M3-T1a`, the operator applies the governance change for `frontend/ir` (the person's option B; decision "M3-T9e"; done in `946b110`); then **M3-R2** (reviewer), which takes a slot as a review does.
8. **M3-T2** (builder-trusted).
9. **M3-T3a** (builder-trusted; review): the test writer's F1 and F3 start from it.
10. **M3-T13b** (builder), merged after T13d; then **M3-R1** (reviewer).
11. **M3-T16a** (builder), **M3-T4a** (builder-trusted), **M3-T14** (builder): small.
12. **M3-T1c** (builder-trusted; test-writer step; review). Approved; it does not merge alone: it reaches `main` with M3-T4b (item 17; decision "M3-integ").
13. **M3-T3b** (builder-trusted; review).
14. The test writer, one session at a time, in this order: **F5**, **F2**, **F1**, **F6**, **F3**, then **F4** and **F7** when their dependencies are in. A branch merges when the budget set is in and its gate is green; its files wait under their lines.
15. **M3-T16b**, **M3-T7**, **M3-T5**.
16. **M3-T3c** (builder; test-writer step; reviewer step).
17. **M3-T4b** (builder-trusted; review), on a branch from `M3-T1c` (decision "M3-integ"). It can start at once: what else it depends on is merged. Its first commit merges `main`. Its builder writes M3-T1c's Done line with its own, and those lines activate every waiting fixture. The goldens and evidence results of those fixtures go in the same commit, and the waiting lines go out of it. Review round 2 confirms them (decision "M3-T4b-done"). `ops/finish M3-T4b` merges both tasks; then `ops/merge M3-T1c` removes `wt/M3-T1c`.
18. **M3-S2** (architect) as soon as its dependencies are in; it does not wait for 13 to 17. Done (decision "M3-S2"). It adds **M3-R3** (reviewer, small), which runs as soon as a slot is free. It must merge before the last of the seven pipeline tasks writes its Done line.
19. **M3-T6** (builder; reviewer step), **M3-T8** (once M3-T4b is merged with the activation). Then **the generator step of `make deep`**, the person's: it runs once, unattended at 4 cores, after M3-T8 and M3-memcap are merged, and M3 closes only when it is green (decision "M3-T4b-done", item 6).
20. **M3-T9c** (architect): run at the person's request after the reviews of M3-T9b (decision "M3-T9c"), on its own branch; then its reviewer step and second-opinion step beside each other (done); it does not merge alone. Then **M3-T9d** (architect), at the person's request after the round-2 reviews (decision "M3-T9d"), on a branch from M3-T9c; its reviewer step and second-opinion step (round 3) beside each other; then `ops/finish M3-T9d`, which merges M3-T9c's commits too. Then **M3-T9e** (architect), the last small revision at the person's request after the round-3 reviews (decision "M3-T9e"), on a branch from M3-T9d; its two quick checks (round 4) beside each other; then `ops/finish M3-T9e`, which merges M3-T9c's and M3-T9d's commits too. Then **M3-T9f** (architect), on a branch from `main` after the governance change (decision "M3-T9f"): the package follows PLAN §13 as `946b110` wrote it; its two quick checks (round 5) beside each other; then `ops/finish M3-T9f`. A word that M3-T3a or T3b asks for later under "Needs a human" is a further round on the same terms (M3-T9g), before M3-S3. (M3-T9b moved to item 6 at M3-T9b.)
21. **M3-T18** (added at M3-mutkinds), one session at a time on one branch, then **M3-T15a** (triage; review):
    - M3-T18's **test-writer step** as soon as `ops/finish M3-F4` has run (a short session, docs only);
    - its **builder step** in two parts (decision "M3-integ"): **2a** once M3-T6 is merged, beside M3-T4b; **2b** (the `lift` patch, the gate) once M3-T4b is merged. Each starts by merging `main` into the branch;
    - its **reviewer step**;
    - then `ops/finish M3-T18`, before M3-T15a starts.
22. **M3-S3** (the person approves v1), **M3-T15b**, **M3-S4**.

---

## M3-S1 · [untrusted] · triage (reviewed) — the switch

`plan/M3.md`, "Carried from M2-S3", has the steps; `docs/notes/m3-switch-trial.md` the trial. On a fresh branch from main:
- `achates fixtures golden --update` writes the missing goldens of `review/M2-T6a/EmitShapes` under `javac` and `ecj`. `git status` must show only new files under `tests/fixtures/expected/{ir,lean}/{javac,ecj}/` for it: 2 IR documents and 10 Lean modules. A changed golden is a stop: file it.
- `STATUS.md`: the token becomes `**Milestone:** M3`. "Waiting fixtures" loses the **M2** lines, the ones that name M2 tasks; the M3 lines written at M3-plan stay (decision "M3-plan", item 6). "Done this milestone" loses its M2 lines. The line about M2 names the commit that still holds them, as the M1 line does.
- `make gate`, once. At M3 the coverage step reads `[M3]` (written at M3-plan): what it adds is listed as pending, exit 0. The trial never reached the steps after the golden step (among them the sets that read the milestone: `M1-T2`, `M1-S1`, `M2-T6a`). If one fails, file it and stop: the switch waits for its fix. The table goes into `docs/runs/M3.md`.
- The review request in `docs/reviews/M3-S1.md`. **Reviewer step:** judge the new goldens as the M2-T6a review judged the others (`tests/fixtures/review/M2-T6a/`: `M2Goldens`, `Reemit2`).

Acceptance:
```
grep -q '^\*\*Milestone:\*\* M3' STATUS.md && achates fixtures golden && make gate
```

## M3-T11 · [trusted] · builder-trusted — the emitter's random tests in D2's form

Rewritten at M3-D2 (decision "D2 sealed"). The default stays `partial_fixpoint`, so this task switches nothing: no golden changes, and `achates lean`, `scripts/build-generated.sh`, `docs/testing.md` §7 and `Reemit2` stay as they are. The old triage and reviewer steps go with the switch. M2-T3b put the emitter's tests at scale on fuel because `partial_fixpoint` did not build their documents. With the sealed runtime it does (`docs/notes/d2-spike.md`), so what is left is to point those tests at the form that ships:
- **`RandomFlowRunTest`.**
  - The gate's test (seed `0xF10`, the 52-method document that the plain runtime could not build) runs in `Recursion.FIXPOINT`.
  - The deep test (`0xF11`, 60 documents) runs in both forms. Fuel is the named fallback, so it keeps a test at scale.
- **`ScaleFlowTest`** (deep): every document builds, in both forms and both constant groups. Today the full-range `partial_fixpoint` rows are exempt; the exemption goes, and the test becomes the regression test of the decision.
- **Fuel stays an option of the emitter** (`LeanEmitter.Options(false, FUEL)`; `docs/naming.md`, "Fuel"), not of `achates lean`. `ControlFlowTest` and `ControlFlowRunTest` keep both forms.
- **Record once**, in the Done line and `docs/notes/d2-scale.md`: the build time of the deep test's package in each form (CPU and wall, and the load). The spike built nothing over 52 methods ("What this does not show"), so this is the first `partial_fixpoint` build at the deep tier's size.
- **If it fails.** A document that builds with fuel and fails in the kernel with `partial_fixpoint` is the event of decision "D2 sealed", item 5. Put it under "Findings" for the architect, with the package. Do not exempt it in the test and do not change the default.

Acceptance:
```
./gradlew :frontend:emit:test --console=plain
make gate
AFFECTED=1 make deep          # frontend/emit changed: its deepTest runs ScaleFlowTest and RandomFlowRunTest's deep test
```
The review checks that no assertion became weaker: the gate's test runs the same document and the same rows as before, and every `ScaleFlowTest` row must build.

## M3-T17 · [untrusted] · builder — `achates affected` and the mutant runner read `sealed def`

Added at M3-D2 (decision "D2 sealed", item 6; `docs/notes/sealed-tools.md` has both probes). Since the runtime's operations are `sealed def`, two tools that read `lean/AchatesExec` as text miss them:
- **`frontend/affected` (`LeanSource`).**
  - *The fault.* A line `sealed def f …` does not start a command, so the operations are read as part of `namespace Java`, and a change to an operation's body marks nothing dirty.
  - *The fix.* Read it as the named definition `<namespace>.f`, with its text. The macro's module (`AchatesExec/Java/Sealed.lean`) stays context. Write a rule for any other modifier or keyword the runtime uses before `def`, and use that rule; do not keep a list that a new keyword silently escapes. A command whose first word the reader does not know is context, which taints its module and its importers (the safe direction).
  - *Tests.* A body change of a sealed operation makes it dirty and selects the methods and conformance operations that mention it. An added `sealed def` whose name ends in a mentioned name counts. A change to the macro's module taints its importers. Each probe of the note becomes a test.
- **`mutation/RunCatalog.java` (`apply`).**
  - *The fault.* A `replace-def` looks for `^def <name>` and fails on every operation of `Java` (81 of the 83 entries).
  - *The fix.* `apply` finds the `sealed def` and replaces its body, and **the replacement stays sealed**. A plain `def` would fail `AchatesProof.Sealed`, or bring back the kernel's failure in a package, so the mutant would count as killed for a reason that is not its behaviour.
  - *What stays.* The catalog's text stays `def Java.f …` (the test writer writes from `docs/naming.md`). A plain `def` target (`JExn.arithmeticException`) is replaced as today.
  - *Tests.* `--self-test` gains a sealed definition in a scratch tree: it is applied and sealed afterwards, and a target with no definition is still refused.
- `docs/testing.md` (§8 for `affected`, the mutation section for the runner): one sentence each.

Acceptance:
```
./gradlew :frontend:affected:test --console=plain
java mutation/RunCatalog.java --self-test
java mutation/RunCatalog.java --only rt-ishl-mask6 --out /tmp/rt-ishl-mask6.md   # once: one runtime mutant through the real tree; its verdict in the Done line
make gate
```
Merges before M3-T2 and M3-T13a: their `AFFECTED=1 make deep` and their keys read the runtime through this code. If either branch already exists, it merges `main` after this task.

## M3-T12 · [trusted] · builder-trusted — the trusted half of M2-budget4

`git apply docs/notes/budget4-trusted.patch` (`frontend/{emit,lift,structure}/build.gradle.kts`: the tests' locations as `PathProperties`, their inputs with `PathSensitivity.RELATIVE`). No code change; if the patch no longer applies, redo the same change by hand and say so. The review checks that no input of a test task is dropped, only made path-independent (`docs/notes/budget4.md`, section 3).

Acceptance:
```
./gradlew :frontend:emit:test :frontend:lift:test :frontend:structure:test --console=plain
make gate
```
Record once, in the Done line: a fresh directory's `./gradlew build --console=plain` after the shared cache holds the results (`docs/notes/budget4.md`, probe D: 14 of 14 `test` tasks from the cache). No deep tier: no code changes.

## M3-T13c · [untrusted] · builder — the review sets' cap, read at a quiet machine's load

Decision "M3-plan", item 5.
- A fixed **probe**: a JVM start, a small `javac` compile and run, and a Lean elaboration of a fixed file, a few CPU-seconds in all. Its quiet CPU is measured on this host at load 2 or less and committed beside it (for example a line of `scripts/gate-costs.tsv`), with the measurement in `docs/notes/`.
- The gate runs the probe while the review sets run (at least when the first starts and when the last ends; say which and why). The **factor** is the probe's CPU over its quiet CPU, never below 1. A set is `OVER CAP` when its CPU divided by the lowest factor measured while it ran is over 60 seconds (`REVIEW_CPU_CAP_MS` is unchanged). The row shows the raw CPU, the factor and the judged CPU; the table prints the probe's readings.
- Nothing else changes: an `OVER CAP` still fails the run and is not memoized; the timed set is under the cap too; on a quiet host the judgement is today's.
- `gate.sh --self-test`: a set over the cap with a factor of 1 fails; the same CPU with a factor of 2 passes; a factor read below 1 counts as 1; the probe's own failure fails the gate (it is never skipped).

Acceptance:
```
bash scripts/gate.sh --self-test
make gate
```

## M3-T13a · [untrusted] · builder, then a reviewer step — results keyed as PLAN §10.3 says; golden-driven selection

**Closed: rejected after three rounds** (2026-10-03; PLAN §11.8; decision "M3-T13a split"). `docs/reviews/M3-T13a.md` on branch `M3-T13a` has the three rounds. The branch is not merged: it is where M3-T13d takes its code from, and the person drops it after M3-T13d merges. The text below is the task as it was planned; M3-T13d says what of it is carried.

Decision "M3-plan", item 4. PLAN §10.3 items 1 to 3; `docs/testing.md` §8 for the rules of `achates affected`.
- **Keys.** Each result is keyed on what it read and wrote, and on nothing else:
  - a differential result: the class files of the method's unit (as today), the method's generated Lean and the package's commands that are not definitions, the runtime definitions that Lean mentions closed under mention, the inputs, profile, seed and timeout, the JDK and Lean versions, and the code of the comparison and of the JVM side. It replaces `execHash` (every `AchatesExec` source) and the hash of the whole package;
  - the JVM's ground truth: as today (class files, method, inputs, JDK, runner);
  - a conformance result: per operation, its case file, the runtime definitions its runner line mentions closed under mention, the harness, the versions, the profile;
  - the build of a package: its modules and the runtime definitions they mention closed under mention, the Lake and Lean versions, the script (not all of `lean/`);
  - the determinism check: per fixture, its class files and the CLI's build (not the whole tree).
  
  "Mentions" uses the rules of `achates affected`, from the same code: a name stands for every runtime definition whose name ends in it (an added definition with such a name counts as a change); a command that is no definition taints its module and its importers.
- **Selection.** The gate regenerates IR and Lean once and the steps after it read that output. The differential runs only the methods whose key has no result, and the gate builds only the packages they need, plus any package whose build key has no result (the build check). `achates affected --since <rev>` prints the same selection, from the same code.
- **Kept:** the whole-tree memo stays in front of these steps (a second gate in a row within 30 s); every step stays in the table; a key that cannot be computed counts as a miss; `make deep` runs everything fresh (`GATE_FRESH`).
- **Proof.** `gate.sh --self-test` and the modules' tests: each key changes with each of its inputs and not with anything else (a runtime definition a method mentions; one it does not; an added definition whose name ends in a mentioned name; an `instance` or `open` in an imported module; a class file of the unit; the comparison's code). A deep step, runnable alone, plants each of those changes in a scratch copy, runs the selection and a fresh run of the same tree, and fails if a method outside the selection has a different result.
- **Numbers**, once each, in `docs/notes/budget5.md` and the Done line: in a scratch copy with a warm store, one `make gate` after each of four changes: a note; a lifter change that leaves every IR the same; an emitter change that changes one fixture's Lean; a new runtime definition that no method mentions. For each, the CPU and the steps that ran. Compare with the cold breakdown of `docs/notes/budget4.md`, section 5; do not measure the old keys again.
- **Reviewer step** (a stale key hides a failure): construct changes whose fresh result differs while the key stays the same, and file them as findings or as a set (its gate part under the cap; the rest `--deep`); `docs/reviews/M3-T13a.md`.

Acceptance:
```
bash scripts/gate.sh --self-test
./gradlew :frontend:diff:test :frontend:conformance:test :frontend:affected:test --console=plain
bin/achates affected --since main --list methods
make gate
```
plus the deep proof step alone, once. Merges before M3-T5, T6, T7 and T16a (they change the same code or key their results on it).

## M3-T13d · [untrusted] · builder, then a reviewer step — results keyed by what they read, with the whole runtime; two fixes to the gate

Decision "M3-T13a split".

**Where the code comes from.** A branch from `main`. The code comes from branch `M3-T13a` (`e8f61d0`):
- take files or hunks with `git show M3-T13a:<path>` or `git checkout M3-T13a -- <path>`;
- never merge the branch: it carries the reader this task leaves out, and the review set, which is the reviewer's.

**Carry over** (`git diff main...M3-T13a`):
- *The differential.* `Diff`, with a Lean part that can be swapped; here it is the unit's whole package (`unit.leanHash()`, as on `main`). `JvmRunner` goes in the tool hash. A key that cannot be computed is a miss, and nothing is stored.
- *Conformance.* `Harness`, per operation: the case file, the rows, the profile, the versions, the harness's code, the whole runner (`lean/Conformance/`) and the runtime part. The value vectors: the same, without the case file. Also `Hashes.jarContents` (a jar hashed by its entries).
- *The build of each package* (`scripts/build-generated.sh`): the package's files, the runtime part, the Lake files, the fixpoint check's file and its imports, the tool versions and the script. The gate builds only the packages whose key has no result. `lean_build_check` fails on a runtime warning, once.
- *The determinism check*, per fixture and its directory: `scripts/determinism.sh` as round 2 of the review left it, with its self-test.
- *Proof and tools.* `gate.sh --prove-keys` (a step of `make deep`) and `scripts/measure-changes.sh`.
- *Docs.* `docs/testing.md` §8 ("Keys"), describing these keys; `docs/notes/budget5.md` (see "Numbers").
- *The record.* `docs/reviews/M3-T13a.md` as it is, and M3-T13a's entry of `docs/runs/M3.md`.

**Leave out:**
- `Mentions`, `PackageKeys`, `MentionKeys`, `Runner` (`Mentions.Operations`), M3-T13a's changes to `LeanSource`, and their tests.
- `achates affected --package-keys` as M3-T13a wrote it: it printed the key that `Mentions` computed.

`LeanSource` stays as on `main`, for `achates affected` only.

**No key reads Lean as text.** No class or script that cuts, tokenizes or greps Lean source computes any part of a key. That includes `import` lines. Where M3-T13a's key used such a part, the key uses one of these instead:
- the whole of what was cut: the unit's package, the runner, `lean/AchatesProof/`;
- or what Lean itself reports (`lake env lean --deps`).

**The runtime part is one function.**
- *Who calls it.* Every key that reads the runtime: from Java directly, and from the scripts through the CLI. Use one JVM start for all packages, as `--package-keys` did; the option's name is yours.
- *What it returns today.* The hash of `lean/AchatesExec.lean`, the `.lean` files under `lean/AchatesExec/`, and what they import. That is Lean core only, and the toolchain and the Lake files stand for it (`lean-toolchain`, `lakefile.toml`, `lake-manifest.json`). `Fingerprints.execSources` computes exactly this on `main`.
- *A test.* It asks Lean (`lake env lean --deps`), not the text, and fails if a runtime module imports a module of `lean/` outside the runtime.
- *Later.* M4-T10 replaces the function's body, and nothing else should need to change then. `docs/testing.md` §8 says where the function is.

**`achates affected`** stays as on `main`. Add a test: for each planted change of `--prove-keys`, or each change of the unit tests, every method that `achates affected` lists has a moved key.

**`--prove-keys`** keeps M3-T13a's plants. Its expectations follow these keys:
- a runtime plant keeps no result that reads the runtime;
- a fixture's source keeps every result outside its package;
- the comparison's code reruns every differential result.

It fails when a kept result differs from the fresh run's, or when a plant that changes a result moves none of the keys.

**Two fixes to `scripts/gate.sh`.**
- *The Gradle build does not reinstall the CLI while other steps use it.*
  - What happened: in M3-T9c's merge gate, a review set failed with "Could not find or load main class achates.cli.Main". The log is `~/.achates-logs/M3-T9c/20261003-105344-gate.log`, line 911, on the host. If you need the lines around it, ask the operator under "Needs a human".
  - The setup: the gate's step `gradle build` is `./gradlew -q build :frontend:cli:installDist`. It runs beside the review sets and every step that runs `bin/achates`. `install_step` has already installed the CLI before it, possibly from the memo store.
  - The likely cause: Gradle's `installDist` re-syncs the install directory when its own record of it does not match.
  - What to do: confirm the cause. Then make sure no step can see a partly written install, and say how (for example, the install step owns the install, and the Gradle step does not write it).
  - `gate.sh --self-test` gains a check that would have caught it.
- *`review/M3-T2` becomes a timed set:* `TIMED_REVIEW_SETS=(M1-T4b M3-T2)`. Its `run.sh` check 2 gives `tools/Strict.lean` 8 s of wall clock (the reviewer's finding on M3-T2; `STATUS.md`, "Findings"). Update `docs/testing.md` §7 if it names the timed sets.

**Numbers.** No new measurement (decision "M3-T13a split", item 10). `budget5.md`:
- keeps M3-T13a's table, marked as measured with M3-T13a's keys;
- says, for each of the four changes, what M3-T13d's keys rerun, worked out from the keys:
  - a new runtime definition reruns every differential method, operation and package;
  - one fixture's Lean reruns the methods of its package under each compiler;
  - the note and the lifter change rerun what they did before.

**Reviewer step** (a stale key hides a failure): `docs/reviews/M3-T13d.md`.
- *The set.*
  - Bring `tests/fixtures/review/M3-T13a/` from branch `M3-T13a` (`git checkout M3-T13a -- tests/fixtures/review/M3-T13a`).
  - Adapt the tools that compute a key to the new function: `tools/Keys.java` calls `Mentions`, and `tools/deep-package.sh` calls `achates affected --package-keys`.
  - Keep every probe and every check. All must pass: any runtime change moves the key.
- *Then the rest:*
  - the parts of each key that are not the runtime's: a package's files, the runner, the fixpoint check's imports, the determinism directory, the jars, the tool hashes;
  - that no key reads Lean as text;
  - the two gate fixes.
- *New probes* go in the same set. Its README gets a section for M3-T13d. Its gate part stays under the cap, and the rest goes behind `--deep`.

Acceptance:
```
bash scripts/gate.sh --self-test
./gradlew :frontend:diff:test :frontend:conformance:test :frontend:affected:test :frontend:cli:test --console=plain
bash scripts/gate.sh --prove-keys      # once: the deep proof of the keys
make gate
```
Merges before M3-T13b, T16a, T5, T6 and T7, which change the same code or key their results on it. It is in the budget set, so every fixture branch merges after it.

## M3-T13b · [untrusted] · builder — the review sets keyed on what they read

Decision "M3-plan", item 4.
- A set may declare what it reads, in a file of its directory (the form is yours; `docs/testing.md` says it): paths; the IR, Lean and manifests that the gate's regeneration produced for named fixtures under named compilers; the CLI's build, where the set drives the CLI on inputs that are not fixtures; the part of `STATUS.md` the tools read. The gate keys a set that has a declaration on exactly that, plus the tool versions. A set with no declaration keeps today's key (`review_tree`).
- The deep tier proves each declaration, per set and runnable alone: the set passes in a scratch copy without the paths it does not declare (as `review_scratch` does now for the left-out paths), with a CLI that refuses a fixture outside its declaration.
- `gate.sh --self-test`: a declared path, a declared output and a declared part of `STATUS.md` each change the key; an undeclared path does not; no declaration gives today's key; the proof fails a set that reads an undeclared path or drives the CLI on an undeclared fixture. The builder cannot write `tests/fixtures/review/`: test with sets made in a scratch copy.

Acceptance:
```
bash scripts/gate.sh --self-test
make gate
```

## M3-R1 · [untrusted] · reviewer — every set declares what it reads

After M3-T13b. For each set under `tests/fixtures/review/`: write its declaration, run the proof of it alone (the set's own cost, once), and fix the declaration until it passes. A set whose quiet CPU (alone, load 2 or less) is above 48 CPU-seconds takes the cuts its reviewer named (M2-T3b: decision "M2-plan2", item 5), behind `run.sh --deep`; no check is dropped. `docs/reviews/M3-R1-report.md`.

Acceptance: the proof step for every set, and `make gate` once.

## M3-T9a · [untrusted] · architect — promise drafts: `assumptions.md`, `same-behavior.md`, `licenses.md`

Marked `DRAFT`. `plan/M3.md` task 9 and "For task 9 (M3-T9)":
- `assumptions.md`: the `assumes` vocabulary, each word with what a JVM state must satisfy (PLAN §6.2, §13): at least `nonnull(p)`, the disjointness and unshared footprints of the arguments, `closed_world`, `no_stack_overflow`, `no_oom`; and a decision on each "Needs a human" item: `boolean` arguments (A1), a class whose `<clinit>` throws or has side effects (A7), the inputs of `docs/fixture-format.md` 9.1 for fixture-class parameters and `this` (decide them, or say that they are M4's), a `bound` as a test-input restriction.
- `same-behavior.md`: return value exact; updated objects and arrays element by element; exception class only; timeout never matches; "both diverge" recorded; a constructed object as the result (9.1).
- `licenses.md`: the allowlist of `plan/M3.md`.

Acceptance: `make check-promise` warns (lock absent) and passes; `make t0`. It merges with M3-T9b, not early: `ops/merge` refuses promise files without both reviews (decision "M3-T9b", item 10), so M3-T3a and M3-T16a read the drafts once M3-T9b is merged. `soundness.md` is M3-T9b's.

**Drafted** (2026-10-03, decision "M3-T9a"). There are nine words, defined for v0.1 so that M4 and M5 list theirs with no promise change. A manifest lists exactly the words of `assumptions.md` section 4. Two words are new: `zero_or_one(p)` (A1) and `clinit_ok` (A7). M3-T9b renamed the first `in_range(p)` and widened it to `byte`, `short` and `char` (decision "M3-T9b", item 6). A return agrees only if the shape after the call agrees too (`same-behavior.md` 3.1, item 4). What the other tasks take from the drafts is in their sections: M3-T1a, T3a, T5, T6, T16a and T9b.

## M3-T1a · [trusted] · builder-trusted — `docs/ir-spec.md`: the M3 constructs

The M3 rows of section 8 become constructs of section 3, with lifting rules, validator rules and examples:
- places `elem`; `alen`; `newarray` and `multianewarray` with all dimensions; `i2b`, `i2s`, `i2c`; the null tests (`ifnull`, `ifnonnull`) and `aconst_null`; `store` to an `elem`; `check.nonnull`, `check.index`, `check.newsize`; `return` without a value; the types `B`, `S`, `C` and `[<t>` for primitive element types and nested primitive arrays;
- the `boolean[]` rule (D10; how the IR knows a `[Z`), the narrow types at the boundary (closes A3), what a reference local is;
- the order of the checks and the store against the JVM's (section 5, "throwing statements keep the bytecode order");
- the stack rules for what array code needs (`dup2` on an array and an index; say whether `dup_x2` and `dup2_x2` are lifted);
- section 7: `anewarray` and a `multianewarray` with fewer dimensions than its type refused with `NULL_ELEMENTS`; `float[]` and `double[]` with `FLOAT`; any other reference type with `UNSUPPORTED_TYPE`; `if_acmpeq`/`if_acmpne` refused (M4's `IDENTITY`); calls stay L19's;
- Kotlin's `Intrinsics.checkNotNullParameter`, `checkNotNull` and `checkNotNullExpressionValue`: what the IR records for such a call (the checker's rule is M3-T3a's);
- the type check compares references by class, with a `SimpleVerifier` that knows the class path; the verifier rule of M2-T1c stays (carried from M2-plan);
- section 12: A1 and A7 point to the words that the drafts give them, `in_range(p)` and `clinit_ok` (`docs/promise/assumptions.md`; decision "M3-T9b"). `in_range(p)` also covers the `byte`, `short` and `char` parameters that close A3: the JVMS narrows them on return, not on entry. L19 keeps refusing a call that passes a `boolean` until M4. The branch merges after M3-T9b, whose files these point to. A7 also says that the initializer of the entry's own class runs before the activation, as part of the call, and that `clinit_ok` speaks of each class that the activation needs initialized, a class that is erroneous already included (`assumptions.md` sections 1 and 2; decisions "M3-T9c" and "M3-T9d").

Then M3-T1b on the same branch, then the review (`docs/reviews/M3-T1a.md`).

## M3-T1b · [untrusted] · builder — `frontend/ir` for the M3 constructs (on branch `M3-T1a`)

The schema, the validator's rules, the reader and writer, and the spec's examples as tests, as M2-T1b did.

Acceptance (with M3-T1a):
```
./gradlew :frontend:ir:test --console=plain
make gate
```

## M3-R2 · [untrusted] · reviewer — all of `frontend/ir`, reviewed as trusted code

Added at M3-T9e (decision "M3-T9e"), at the person's request. `frontend/ir` becomes trusted code by the person's governance change (decision "M3-T9d"), which the operator applies right after M3-T1a (with T1b) merges. All of its code from before the change, M0 to M3-T1b, was built as untrusted code, and no review judged it as trusted code. `docs/promise/soundness.md` 6.1 says that M3-R2 reviews all of it, after the change and before M3 closes (6.4 until M3-T9f). Start it once the change is on `main` (`946b110`).

It is not the review of a branch. This section is the request (there is no `docs/reviews/M3-R2.md` until the reviewer writes it):
- *The diff* is the whole module as it stands on `main`: `git diff 4b825dc642cb6eb9a060e54bf8d69288fbee4904 main -- frontend/ir` (the first hash is git's empty tree).
- *The spec* is `docs/ir-spec.md` (the document's form, the records, section 10's validator rules and the version rule of section 0) and `docs/promise/soundness.md` 6.1 (what `frontend/ir` and `jackson-core` are trusted for, and how `frontend/ir` was built) and 6.4 (what checks them).
- *Aim at:*
  - the reader, with Jackson's streaming parser under it: a text that it reads although `IrWriter` could not have written it, or reads otherwise than it was written (string escapes, non-ASCII names, numbers at the edges of `int` and `long`, keys repeated or missing, the encoding, deep nesting);
  - the writer: a document that it writes and that the reader reads back otherwise, or that the validator then refuses;
  - the validator: a document that breaks a rule of section 10 and passes, or one that keeps every rule and fails;
  - the records: a value that a constructor lets through and the spec forbids.

The set `tests/fixtures/review/M3-R2/` comes with its declaration and its `run.sh`, under the cap (60 CPU-seconds at a quiet machine's load; slower checks behind `run.sh --deep`). `docs/reviews/M3-R2.md` gives the property, the fixtures, what was tried that did not break it, and `status: approved` or `status: rejected`.

**A finding** is fixed on the same branch by a trusted change: a builder-trusted session on branch `M3-R2` (its line is in "Commands"), then the reviewer's next round, as for a trusted branch. Three rounds without agreement end as PLAN §11.8 says. A golden that a fix changes is in the fix's commit (PLAN §9.2). Then `ops/finish M3-R2`.

Acceptance:
```
bash tests/fixtures/review/M3-R2/run.sh .
./gradlew :frontend:ir:test --console=plain
make gate
```
and `docs/reviews/M3-R2.md` says `status: approved`. If a fix changed `frontend/ir`, also `AFFECTED=1 make deep` once (a trusted component; "Every task").

M3-T15a waits for M3-R2, and M3-S4 does not close M3 without it.

## M3-T1c · [trusted] · builder-trusted (+ test-writer step) — the lifter for M3

From M3-T1a's spec: `frontend/lift`, and `frontend/structure` where the null tests and the void return reach it. The `SimpleVerifier` of the type check. The IR and Lean goldens that change (the refusals of earlier fixtures) are written in the same commit.
- **Findings, not edits.** Earlier fixtures whose header the spec now contradicts (a reason `UNSUPPORTED_INSN:astore` or `aload` where M3 lifts the local, or a narrow type, `void` or array refused before) are listed under "Findings" for the test writer; no fixture is edited by the builder.
- **Test-writer step** (on the branch, before the review): for each finding, derive the header again from `docs/ir-spec.md` and `docs/fixture-format.md`, never from the tool; a header that the spec does not decide is a finding for the reviewer. Do not read `frontend/{lift,structure,own,emit,kotlin}` or `lean/AchatesExec`. **Also** (decision "M3-T1c-nullcmp", item 3): move `nullFirst` from `pitfall/PitNullCompare.java` to a new fixture `pitfall/PitNullFirst.java` with `compilers: javac`, derive its header from L16 and section 7 as they stand, correct `PitNullCompare`'s class comment, and add the catalog row. The decision lists the steps (a) to (d).
- **Review** after the test-writer step, of the final state: the code, the goldens, the headers. `docs/reviews/M3-T1c.md`.

Acceptance:
```
./gradlew :frontend:lift:test :frontend:structure:test --console=plain
achates fixtures golden
make gate
AFFECTED=1 make deep
```

**After the review** (decision "M3-integ"). The review approved the branch at `a52aef6`, and the branch does not merge alone. Merged with `main`, its lifter gives the checker methods that its emitter defers until M3-T4b (`Deferred`), and four reviewer headers keep `REJECT` until M3-T4b's review, so `review fixtures: M3-T3c` is red. So M3-T4b's branch starts from `M3-T1c`, and `ops/finish M3-T4b` takes both to `main`. Never run `ops/finish M3-T1c`. M3-T4b's builder writes this task's Done line, with the gate on the merged tree that this review asked for. Once M3-T4b is merged, `ops/merge M3-T1c` finds nothing `main` lacks and removes `wt/M3-T1c`.

## M3-T2 · [trusted] · builder-trusted — `AchatesExec`: arrays and narrow types

- `JArray` (D4; its named fallback is `Array`), `newarray` zero-initialised, `multianewarray` with every inner array created, `arraylength`, the typed loads and stores with PLAN §8's narrowing (`baload` sign-extends, a `boolean[]` holds 0/1, `bastore` truncates and masks for `boolean[]`, `caload` zero-extends, `saload` sign-extends), `i2b`, `i2s`, `i2c`, NegativeArraySizeException and ArrayIndexOutOfBoundsException.
- **The index test** (carried from M1-plan, D3 "What follows"): decide whether it is the single comparison `i.toNat < a.length` (`Java.laload_neg_redundant` in `lean/Spikes/D3.lean`); record it in `docs/decisions.md`.
- The names in a new section "Arrays (M3)" of `docs/naming.md`, as M2-T3a wrote "Comparisons". Do not touch "Control flow (M2)": that is M3-T4a's.
- **Every operation is a `sealed def`** (decision "D2 sealed", item 2; `docs/naming.md`, "Sealed definitions"). That covers the loads, stores, `arraylength`, `newarray`, `multianewarray`, the checks, `i2b`, `i2s` and `i2c`: anything the emitter can write as `_root_.Java.<name>`.
  - *What is not an operation.* `JArray` is a type, as `JInt` is, and values such as `Java.Exn.*` are not operations. "Arrays (M3)" says which of its names are operations.
  - *Proofs.* Proofs in `AchatesProof` that open one of them rewrite with its equation (`Java.f_def`, declared by `seal_equations`), with `bv_decide` after `simp only [f_def, …]`. That includes the index test's lemma if it moves from `lean/Spikes/D3.lean`.
- **`AchatesProof/Sealed.lean` covers them:**
  - it scans the `opaque` constants too: any `opaque` constant of the library that is not a holder `Java.f.holder : Java.Sealed @Java.f.real` with the value `⟨@Java.f.real, _⟩` fails. That is the M3-D2spike review's finding: an `opaque Java.f : T` with no value passes today, and `tests/fixtures/review/M3-D2spike/tools/Library.lean` catches it in the gate meanwhile;
  - it reaches the namespace where the operations are. If they are not directly in `Java`, the scan widens to them in the same change;
  - the pinned count (36) becomes the new one;
  - it adds one kernel probe for an array operation that checks its index, beside the four.
  
  Plant two mutants in a scratch copy, a plain `def` array operation and a valueless `opaque` beside them, and name in the Done line the line of the check that catches each.
- **Reviewer:** the set `tests/fixtures/review/M3-D2spike/` (`tools/Library.lean`, `tools/Compiled.lean`) must reach the new operations. Its kernel probe builds ground arguments from scalar binder types, so the reviewer of this branch extends it to array arguments, or says why a probe of the operation through its scalar companions suffices.
- No `sorry`, `axiom`, `@[implemented_by]`, `unsafe`.
- Merges after M3-T17, so that its `AFFECTED=1 make deep` selects the methods and operations a change of a sealed definition reaches.

Acceptance:
```
env -C lean lake build AchatesExec AchatesProof           # AchatesProof.Sealed prints the new count
bash scripts/exec-keywords.sh
make gate
AFFECTED=1 make deep
```

## M3-T16a · [untrusted] · builder — the value format for M3

`docs/value-format.md` and `frontend/value`: the readers of `B`, `S` and `C`; arrays of every primitive element type and nested primitive arrays (section 3's "Open (M3)" proposal, or a reasoned change of it), `null` for a null array; `void` outcomes; `post` with the written parameters only, aligned with the manifest's `writes` (section 6); errors for each. The JVM side (`frontend/jvmrun`) and the differential read and write them. Inputs for array parameters are generated as PLAN §9.2 says (edge values first; lengths 0, 1, a few small and one larger), satisfying the manifest's assumptions (PLAN §9.2). `docs/promise/assumptions.md` section 5 says how: no `null` array and no `null` row where `nonnull(p)` holds, every array built afresh, and a `B`, `S` or `C` input in its type's range (`in_range(p)`; decision "M3-T9b"). `docs/value-format.md` section 8 names `docs/promise/same-behavior.md` section 5 as the rule that its table implements.

Acceptance:
```
./gradlew :frontend:value:test :frontend:jvmrun:test :frontend:diff:test --console=plain
make gate
```

## M3-T16b · [trusted] · builder-trusted — the Lean bridge for the M3 values

`lean/AchatesExec/Bridge/Json.lean` and `Serve.lean` read and write M3-T16a's spellings into M3-T2's types, with the same refusals as the Java codec. Also the M1-T4b review's finding (`STATUS.md`, "Findings"): `Json.members`'s duplicate check is quadratic in the number of members; this is the edit it was waiting for.

Acceptance:
```
env -C lean lake build AchatesExec
bin/achates conformance --ops all --profile quick
make gate
AFFECTED=1 make deep
```

## M3-T3a · [trusted] · builder-trusted — `docs/ownership.md`: the M3 rules, no code

PLAN §7 is the summary; this file is the spec the test writer and the checker are written from (PLAN §11.2). For M3:
- the type classes as far as M3 needs them: primitive arrays and nested primitive arrays as owned mutable types; everything else `UNSUPPORTED_TYPE`;
- access paths: a static path for each reference local, rooted at a parameter or a fresh allocation site; symbolic indices captured at the load; locals as reborrows;
- the rules, **each with a name** (the `rule:` token of `covers`, `docs/fixture-format.md` 3.3): parameters are borrowed (a store of a parameter's array or of a part of it into an array slot; a return of one); fresh allocations may be moved into a slot and the local rebinds, or returned; two different paths that merge at a join; null elements; nullness of parameters (`nonnull(p)`), and what holds for locals; Kotlin's intrinsics as no-ops under `nonnull(p)`;
- the read and write summary of each parameter;
- the manifest (PLAN §6.2): every field, its order and spelling; `assumes` uses only the words of `docs/promise/assumptions.md` (the drafts of M3-T9a and M3-T9b, merged with M3-T9b). It lists exactly the words of that file's section 4, and this file fixes their order. A word the rules need and the draft lacks goes under "Needs a human" (a promise change; M3-T9c drafts it before M3-S3); never invent one;
- the code-to-evidence table (`docs/fixture-format.md` 6.1): take it over or point to it;
- which rules wait for M4 (field paths, `this`, call summaries, `ALIAS_ARGS`).
- from the revision of the drafts (decision "M3-T9c"):
  - `writes` lists reference parameters only, and `returns.updated` lists the same parameters (`soundness.md` 3.3);
  - the manifest records the SHA-256 of the IR document that it was computed from (the field's name and spelling are this file's), so that a manifest names its document (`soundness.md` section 1);
  - `null` left behind: a method that can return `null`, or leave `null` in a written parameter or anywhere reachable from one or from the result, is refused, since a `null` equals no model value there (`same-behavior.md` section 2). The rule has a name, and its reason is `NULL_ELEMENTS` or a code this file adds to `docs/fixture-format.md` 6.1 in the same change;
  - the intrinsics are no-ops only on a value that `nonnull(p)` makes non-null, and this file says which values those are (`assumptions.md`, `nonnull(p)`); on any other value the call is modeled or the method refused;
  - `nonnull(p)` is listed for every reference parameter, and the order of `assumes` covers it and `in_range(p)`.

Fixture names for every rule are M4-T3's. Review before the merge (`docs/reviews/M3-T3a.md`): the test writer starts from this text.

Acceptance: `make t0`; `make gate`; the review approved.

## M3-T3b · [trusted] · builder-trusted — the checker v1 (`frontend/own`)

From M3-T3a: an IR document in, a manifest out, as a library (the CLI is M3-T3c's). Module tests over IR documents written by hand, for every rule, path and code of M3-T3a.

Reviewer scope (`plan/M3.md`): the checker against `docs/ownership.md`; find a program checker v1 accepts whose model diverges from the JVM after a later write. The set waits under its line.

Acceptance:
```
./gradlew :frontend:own:test --console=plain
make gate
AFFECTED=1 make deep
```

## M3-T3c · [untrusted] · builder, then test-writer, then reviewer — the checker in the pipeline

- `achates check ir.json --out manifest.json` (PLAN §6.5).
- The pipeline runs the checker between `extract` and `lean` everywhere: `fixtures golden`, `diff`, the determinism check, the build of generated code, `affected`, the mutant runner.
- **The manifest becomes required** (carried from M1-plan): `achates lean` refuses to run without `--manifest`. The emitter honours it from M3-T4b. It also refuses a manifest whose document digest (M3-T3a) is not that of the IR document it is given (decision "M3-T9c"; `docs/promise/soundness.md` section 1).
- **Manifest goldens** beside the IR and Lean goldens (`tests/fixtures/expected/manifest/<compiler>/…`), compared and written by `achates fixtures golden`, and covered by the determinism check. The commit that adds them writes them for every active fixture.
- Fixtures whose header the checker's verdict or reasons contradict: findings for the test writer, as in M3-T1c.
- **Test-writer step** on the branch, before the review, as in M3-T1c, from `docs/ownership.md`.
- **Reviewer step** of the final state: the manifests against `docs/ownership.md` and the headers; `docs/reviews/M3-T3c.md`.

Acceptance:
```
bin/achates extract --compiler javac --classpath build/fixtures/javac/java/spec/Arith --entry 'spec.Arith#add(II)I' --out /tmp/ir.json
bin/achates check /tmp/ir.json --out /tmp/m.json
achates fixtures golden
make gate
```

## M3-T4a · [trusted] · builder-trusted — `docs/naming.md`: the ten open points

The ten readings of the M2-T6a review (`docs/reviews/M2-T6a.md`, "What the text does not say", (1) to (10)) go into "Control flow (M2)", in a commit of its own, with no code or golden change. The review checks them against `tests/fixtures/review/M2-T6a/tools/Reemit2.java` (`docs/reviews/M3-T4a.md`). The text and `Reemit2` are both in the `partial_fixpoint` form, the default (decision "D2 sealed"), so the task waits for nothing.

In the same commit or the next one, also doc only, `docs/naming.md` presents **`partial_fixpoint` as the form and fuel as the fallback**:
- "Recursion and the order of definitions" already writes blocks with `partial_fixpoint`.
- "Fuel (the fallback of D2)" ends "It is the form that always builds: `docs/notes/emitter-m2.md` has the programs that `partial_fixpoint` does not build". That is no longer true. Write instead that with the sealed runtime `partial_fixpoint` builds those programs (`docs/notes/d2-spike.md`), and that fuel is the named fallback, an option of the emitter that `achates lean` does not offer (decision "D2 sealed", items 3 and 5).
- "Sealed definitions" cites decision "D2 sealed" where it cites the spike, and keeps its rule that every runtime operation is a `sealed def`.
- No sentence anywhere in the file calls fuel the default or what `achates lean` writes.

Acceptance: `make t0`; `make gate` (`review fixtures: M2-T6a` passes); the review approved.

## M3-T4b · [trusted] · builder-trusted — the emitter for M3

- Arrays, narrow types, the checks and `void` methods, with the names of `docs/naming.md` ("Arrays (M3)", M3-T2).
- Written array parameters returned as updated values: the signatures of PLAN §6.3, `JResult (ret × p₁' × …)` for the parameters the manifest's `writes` lists.
- Only `ACCEPTED` methods are emitted (carried from M1-plan); a `REJECTED` one gets the refusal comment.
- The generated bridge for M3-T16a's values.
- `docs/naming.md`: the M3 text, after M3-T4a's points.
- The Lean goldens that change, in the same commit, in the `partial_fixpoint` form (decision "D2 sealed"). Every `_root_.Java.<name>` it writes is one of M3-T2's sealed operations: the reviewer's set `review/M3-D2spike` compares that set with the goldens.
- Its Done line activates the waiting fixtures whose other tasks are done ("Every task").

**The branch and its first commit** (decision "M3-integ"). The branch starts from `M3-T1c` at `a52aef6`, M3-T1c's approved state, and is created with `ops/agent -b M3-T1c`. The first commit is the merge of `main`, made by this task's builder before any emitter change:
1. `git merge main`. No file should conflict: `STATUS.md` and `docs/decisions.md` merge by union, and `plan/M3-tasks.md` was arranged for it. If a file does conflict, run `git merge --abort`, write the conflict under "Needs a human", and stop.
2. `bin/achates fixtures golden --update`. Read the diff. Exactly the 25 manifest goldens that decision "M3-integ" lists may change; no IR or Lean golden may. Anything else is a stop, as in step 1.
3. In `STATUS.md`, mark the entries that the decision supersedes: the "Needs a human" item "Operator: M3-T1c needs three more sessions", and the last sentence of the M3-T1c review line.
4. `make t0`, then commit as `M3: emit: merge main into M3-T4b (M3-T1c's lifter with M3-T3c's checker; 25 manifest goldens written again)`.

After this commit, the gate is red in `review fixtures: M3-T3c`, checks 2 and 3, until the emitter writes every method of `Deferred` and the reviewer has derived the four headers again. Do not run the gate here: one gate, at the end.

**`Deferred` goes.** Every method it lists is emitted or refused as the manifest says, and `DeferredTest` goes with it (decision "M3-T1c" item 3). Every `ACCEPTED` entry of every manifest golden names a function that the Lean golden defines.

**Done lines.** This task's builder writes M3-T1c's Done line and its own, in one commit, after its `make gate` on the merged tree. That gate may be red only where a reviewer's set pins something this task replaces:
- the four reviewer headers below (`review fixtures: M3-T3c`, check 3);
- `Deferred`, in the sets that M3-T1c's review taught to list or skip deferred methods. These are `review/M3-T1c` (`Deferred`), and the re-emitters of `M1-S1`, `M2-T6a` and `M3-T4a`.

The review request names each such red check, and the review changes those sets, as M3-T16b's review changed the set it pinned. Anything else that is red is the builder's to fix or a finding. With both lines in, all seven pipeline tasks are Done ("Every task").

**The review request** (`docs/reviews/M3-T4b.md`) names:
- the range `<merge>..M3-T4b`, where `<merge>` is the first commit above;
- the merge's own changes, the 25 manifest goldens: `git diff <merge>^2 <merge> -- tests/fixtures/expected/manifest/`;
- the four reviewer headers that M3-T1c's review kept at M2's `REJECT` until this review (`docs/reviews/M3-T1c.md`, "The headers of the reviewers' nine methods"; `STATUS.md`, "Findings"): `review/M1-T1a/Refuse.java` `arrays([I[I)I` and `v()V`, `review/M2-T2b/NopCallee.asm` `voidCallee(I)V`, and `review/M2-T2b/NopDead.asm` `nopBesideRefused(I)I`. The reviewer derives them again from the text in round 1.

M3-T1c's own commits, up to `a52aef6`, are approved and are not reviewed again.

Acceptance:
```
./gradlew :frontend:emit:test --console=plain
achates fixtures golden
make gate
AFFECTED=1 make deep
```

**Amended at M3-integ-merge** (decision "M3-integ-merge"). This paragraph replaces the steps of "The branch and its first commit", and it adds to "Done lines" and "The review request".
- **The merge commit is made by the untrusted `builder`,** in one commit, since `make t0` needs all of it:
  1. `git merge --no-commit --no-ff 473959a` (`main` at the decision). A conflict is a stop: `git merge --abort`, then "Needs a human".
  2. `bin/achates fixtures build --out build/fixtures` and `bin/achates fixtures golden --update`. Exactly the 25 manifests of decision "M3-integ" may change (compare the names); no IR or Lean golden may.
  3. Write the evidence results with the fixtures named. With `--all`, `--update` would delete the three stale results.
     ```
     bin/achates evidence --update tests/fixtures/java/spec/UnsupJsrRet.asm \
       tests/fixtures/java/spec/Unsup{Lambda,MethodRef,TryCatch,TryFinally,TryResources}.java \
       tests/fixtures/kotlin/spec/Unsup{Lambda,MethodRef,TryCatch,TryFinally}.kt \
       tests/fixtures/review/M2-T1a/Refusals.asm tests/fixtures/review/M2-T1e/Shape.asm
     ```
     - It writes the 17 results the decision lists. Each change must be a part's `reasons` following its manifest.
     - Then `bin/achates evidence --all` must fail on the four headers' methods and the three stale results (`javac/review/M1-T1a/Refuse`, `assembler/review/M2-T2b/NopCallee`, `…/NopDead`), and on nothing else.
  4. `frontend/cli/src/test/java/achates/cli/EvidenceJudgeTest.java`, lines 154 and 155. They become `assertEquals(List.of(), shows.problems())`, with the comment saying that the checker now gives the header's reason.
     - Run the class alone first.
     - Another assertion that fails because it states that arrays are unlifted changes the same way, and the commit message names it.
     - Any other red test is a stop.
  5. In `STATUS.md`, the two marks of the old step 3, and the session's line.
  6. `make t0`, then commit as `M3: merge: main at 473959a into M3-T4b (M3-T1c's lifter with M3-T3c's checker; 25 manifest goldens and 17 evidence results written again; EvidenceJudgeTest follows the lifted arrays)`.

  Anything else that changes is a stop. No gate runs here, and no emitter work is done.
- **Done lines: one more check may be red.** `evidence --all` may fail, at this task's gate, on the four headers' methods and their three stale results, and on nothing else. Its exit condition is the same as check 3's. If an allowed red check stops the tier before other steps run, run each of those steps once, alone, and list its result in the request; this is not a second gate.
- **The review request** gives the merge's own changes as `git diff <merge>^2 <merge> -- tests/fixtures/expected/ frontend/cli/`: the 25 manifests, the 17 evidence results and the test. It names the role that made the merge commit. It also says that the three stale results are written by this task's builder in the first commit after the round that derives the four headers again.
- **After that round.** Run `bin/achates evidence --update tests/fixtures/review/M1-T1a/Refuse.java tests/fixtures/review/M2-T2b/NopCallee.asm tests/fixtures/review/M2-T2b/NopDead.asm`. `bin/achates evidence --all` must then exit 0. Run `make t0` and commit. The commit changes those three results and `STATUS.md`, nothing else.
  - If the round approved, no further round is needed for this commit.
  - If it rejected, the commit is part of the fix round.
- **Sessions:**
  ```
  ops/agent -d builder M3-T4b "Merge commit of M3-T4b, as decision M3-integ-merge item 2 and plan/M3-tasks.md (M3-T4b, 'Amended at M3-integ-merge') say: merge main at 473959a; the 25 manifest goldens; the 17 evidence results with the twelve fixtures named, never evidence --all --update; EvidenceJudgeTest lines 154-155; the two STATUS marks; make t0; commit. No gate, no emitter work. Anything the lists do not name is a stop."
  ops/agent -d builder-trusted M3-T4b continue "The merge commit is made (plan/M3-tasks.md, M3-T4b, 'Amended at M3-integ-merge'). Go on from 'Deferred goes'. Your gate may be red only where the plan says, now including evidence --all on the four headers' methods and their three stale results."
  ops/finish -r M3-T4b                     # review rounds only; stops once approved
  ops/agent -d builder-trusted M3-T4b "The three evidence results after the review round that derived the four headers again (decision M3-integ-merge item 5): evidence --update on the three fixtures, evidence --all exits 0, make t0, commit."   # skip if a fix round already wrote them
  ops/finish M3-T4b                        # merges M3-T1c with it
  ops/merge M3-T1c                         # nothing main lacks: removes wt/M3-T1c
  ```

**Amended at M3-T4b-done** (decision "M3-T4b-done"). This replaces the Done-lines step of "Done lines" and of the sessions above. Round 1 is approved and the three stale results are written (`c560241`). The Done lines activate every waiting fixture: 460 (fixture, compiler) pairs that have no golden and no evidence result.
- **The activation commit** (builder-trusted, on this branch), in order:
  1. **Merge `main`, if it merges cleanly.** Check with `git merge-tree --write-tree HEAD main`; if there is no conflict, run `git merge main`, then `make t0` and commit. A clean merge has no paths of its own. `main` has M3-genfast, which changes code that every differential key holds. Merged here, this session's gate computes the results that the merge gate will read. If it conflicts or `make t0` is red, run `git merge --abort`, say so in `STATUS.md`, and go on without it; `ops/merge` brings `main` in.
  2. **`STATUS.md`, in the working tree:**
     - the Done lines of M3-T1c and M3-T4b under "Done this milestone";
     - every line under "Waiting fixtures" removed, with the comments that head them. All of them name the seven pipeline tasks, and a part with a golden never waits. The section's heading and its first comment, which gives the form, stay.
  3. **Write the goldens and the results:** `bin/achates fixtures build --out build/fixtures`, then `bin/achates fixtures golden --update`, then `bin/achates evidence --all --update`. No result is stale since `c560241`, so `--all` deletes nothing; a deletion is a stop.
  4. **Check them:**
     - `git status --porcelain -- tests/fixtures/expected/` lists only new files. Nothing is modified or deleted.
     - Each newly active (fixture, compiler) pair has one IR, one manifest, five Lean modules and one evidence result. `review/M3-T6` check 1 counted 460 pairs; the request explains any other count.
     - `bin/achates fixtures golden` is ok, `bin/achates evidence --all` exits 0, and `bin/achates fixtures lint` reports 0 waiting parts.
     - Read the diff ("Every task", "Goldens").
  5. **`make gate` once,** in the foreground. It may be red only in a reviewer's set whose failing check pins the waiting state itself: a count of waiting parts, a path expected to wait, or a fixture expected to have no golden or result. The request names each such check, and round 2 brings the set.
     - If the run fails only over its budget, with every step that finished ok, run each cancelled step once, alone. That is not a second gate.
     - Anything else that is red is a stop (below).
  6. **Commit** as `M3: emit: Done lines of M3-T1c and M3-T4b; the goldens and evidence results of the fixtures they activate; the waiting lines removed`.
  7. **Request round 2.** Make the first line of `docs/reviews/M3-T4b.md` `status: requested (round 2)`, and add a section that gives:
     - the range: the commit of step 6, and step 1's merge if one was made;
     - the counts of step 4;
     - the gate's table, with any allowed red and any step run alone.
     
     Commit.
  
  No `AFFECTED=1 make deep`: this commit changes no trusted component. A fix made under "A stop" does change one; it runs `AFFECTED=1 make deep` once.
- **A stop.** Evidence, the differential, a set or a golden may fail on a newly active fixture. Then nothing of steps 2 to 6 is committed. Restore the tree, and write each failure under "Findings": the fixture, the compiler, the method, the failing check, and its owner.
  - **A header in `tests/fixtures/{java,kotlin}`** that the manifest or the JVM contradicts: a test-writer step on this branch derives it again from the docs, never from the tool. If the header stands, the checker or the emitter is wrong: a builder-trusted fix on this branch.
  - **A reviewer's file:** a reviewer step on this branch.
  - **A mismatch, or `not modeled`, on a header that stands:** a builder-trusted fix on this branch.
  
  Then the activation again, from step 2. A fixture whose evidence cannot be had follows PLAN §11.8: the test writer drops it, with a note in `CATALOG.md`. M3-T4b does not merge without the lines; if the findings do not close, the architect decides again.
- **Round 2** (`ops/finish M3-T4b` runs it) is about the activation commit and any fix on the branch, not the emitter again. The reviewer confirms that:
  - the commit adds files and changes no golden or result that existed;
  - the names and counts match the newly active pairs;
  - the goldens are the approved code's output. The gate's golden and determinism steps check that, and so does every reviewer set that derives goldens on its own, run on the new ones; M3-T3c's set, for one, writes the manifests again from the IR goldens;
  - each evidence result follows its fixture's header;
  - any set that was allowed to be red is brought to the active state.
  
  A rejection goes to builder-trusted as a fix round (`ops/finish`), and PLAN §11.8 counts it.
- **Sessions:**
  ```
  ops/agent -d builder-trusted M3-T4b "The activation commit of M3-T4b (decision M3-T4b-done; plan/M3-tasks.md, M3-T4b, 'Amended at M3-T4b-done', steps 1 to 7): merge main if it merges cleanly; the Done lines of M3-T1c and M3-T4b and the waiting lines removed; fixtures golden --update and evidence --all --update for every newly active fixture, new files only; make gate once; one commit; then the round-2 request. Anything red that the amendment does not allow is a stop: commit none of it, write the findings."
  ops/finish M3-T4b                        # round 2, then the merge gate and the merge; M3-T1c comes with it
  ops/merge M3-T1c                         # nothing main lacks: removes wt/M3-T1c
  ```

## M3-T5 · [untrusted] · builder — the heap-shape monitor

`achates jvm-run --heap-check` with PLAN §9.2's four rules, rule (2) applied to the returned reference as well as to the arguments (`docs/promise/same-behavior.md` 3.1, item 4; decision "M3-T9a"), identity-based reachability (`IdentityHashMap`) and deep copies of the arguments that the manifest's summary marks as unwritten (rule 4). On in every differential run of an accepted method: the gate's, `make deep`'s, and the evidence runner's (M3-T6). A violation fails the row. A differential result's key includes the monitor's code and the summary it read (M3-T13d's keys). Unit tests over Java programs of the builder's own for each rule; the M3 form of PLAN §9.2's example is `static void f(int[][] a, int[][] b) { a[0] = b[0]; }`. `docs/testing.md` §2.2.

Acceptance:
```
./gradlew :frontend:jvmrun:test :frontend:diff:test --console=plain
make gate
```
The first gate after it re-runs every method once: the monitor's code is in every key.

## M3-T6 · [untrusted] · builder, then a reviewer step — `achates evidence`

- `achates evidence <fixture>|--all` for `diff+monitor`, `monitor` and `none` (`shared-vs-copied` and `static-write` are M4-T6's).
- `docs/fixture-format.md` v2 as M1-T10a left it: attribution to activations; reason sets of several kinds; the code-to-evidence table; a fresh class loader per run; `<clinit>` order (carried from M1-plan).
- `docs/fixture-format.md` 9.1: its two sentences that wait for M3-T9 point to the drafts instead. One is about two parameters of the same class: they are always disjoint (`assumptions.md`, `disjoint`). The other is "until … drafted": the words are in `assumptions.md` and the constructed object is in `same-behavior.md` 3.4.
- `diff+monitor` reads the differential's result under its key, never a second run.
- The verdict and reasons of every judged part must equal the manifest's.
- Results in `tests/fixtures/expected/`, written for every active fixture in the commit that adds the step.
- The gate step `evidence --all` replaces `skipped (M3)`, and the gate fails a fixture whose evidence does not pass. It rechecks every fixture that entered on the differential alone in M1 and M2.
- A fixture that fails is a finding for the test writer; no fixture is edited.
- **Reviewer step:** the results (`tests/fixtures/expected/` changed) and the attribution; `docs/reviews/M3-T6.md`.

Acceptance:
```
bin/achates evidence --all
make gate
```

## M3-T7 · [untrusted] · builder — conformance for M3

Exhaustive over `byte`, `short` and `char` operands for the unary operations, in the quick profile (`plan/M3.md` "Done when"); array operations (`newarray`, `multianewarray`, `arraylength`, the typed loads and stores, with length and index edges) in the harness, the runner lines and `docs/conformance-format.md`. Results keyed as M3-T13d. M3-F7's cases merge after it.

Acceptance:
```
bin/achates conformance --ops all --profile quick
make gate
```

## M3-T8 · [untrusted] · builder — the generator: arrays

Arrays as parameters, locals and results, with small sizes; the histogram has no zero bin for an M3 feature; every program is accepted by the checker (near misses are M4's). Java and Kotlin; the gate's seed set (seed 1, 50 programs) gains them. Decide whether the small-constant rule of decision "M2-T5a" item 3 goes, keeping termination and the cost model, and record it. Under decision "D2 sealed" the rule has lost its reason: with the sealed runtime, every full-range document of M2-T3b's table built in both forms (`docs/notes/d2-spike.md`). Constants over their whole range would make the gate's seed set and C1's generator run a regression test of the sealing at the generator's scale.

Acceptance:
```
bin/achates gen --seed 1 --count 50 --features m3 --lang both --out /tmp/gen-m3    # the new feature set; prints the histogram
make gate
```

## M3-T14 · [untrusted] · builder — the coverage rule for rules and reason codes

PLAN §9.3: "every ownership rule has an accept and a reject fixture; every reason code is triggered by at least one reject fixture". A `rule:` requirement can ask for an `ACCEPT` part and a `REJECT` part separately; a table key lists reason codes, each met by an active judged `REJECT` part whose reasons hold it. `docs/testing.md` §9. M3-S2 writes the requirements.

Acceptance:
```
./gradlew :frontend:coverage:test --console=plain
bin/achates coverage
make gate
```

## M3-T9b · [untrusted] · architect, a reviewer step and M3-T10 — `soundness.md` and the two reviews

`soundness.md`: PLAN §13 as written, the three "if and only if" bullets with no fuel bound (decision "D2 sealed", item 4; the person reverted plan-change-1 in `afefb50`). Loops and recursion are `partial_fixpoint` definitions over sealed runtime operations, and the trusted base is §13's: sealing adds nothing to it (`docs/notes/plan-change-2.md`, "Not edited: §13"). Then `docs/notes/promise-v1-summary.md`: what the person reads first, with every decision the draft takes and where. Any assumption word M3-T3a or M3-T3b asked for under "Needs a human" is decided here. The claim's "any JVM state that satisfies A" is `assumptions.md` section 3's: the words and the two standing conditions. `soundness.md` also says what the manifest's `externals` means for the claim (`assumptions.md` section 6 leaves it to it), and carries into its evidence table that no test confirms a divergence (`same-behavior.md` section 5).
- **Reviewer step:** `docs/reviews/promise-v1.md` (PLAN §11.7; gaps before the person sees it).
- **M3-T10** · promise-second-opinion: `docs/reviews/promise-v1-second.md`, without reading the first review.
- Then `ops/finish M3-T9b` (the lock is absent: the gate warns). A revision after the person's reading is M3-T9c, and both reviews run again on it.

Acceptance: `make check-promise`; `make t0`; both reviews committed.

**Drafted** (2026-10-03, decision "M3-T9b"), on branch `M3-T9b`, which starts from M3-T9a so that all four files go to the reviews together:
- *`soundness.md`.* The claim word for word, and how each part reads (section 3): "satisfies A" as `assumptions.md` section 3 defines it, every execution the JVMS allows, `div` as the least fixed point's bottom. Then what it does not cover, calls and `externals` (only JDK models; the template is outside the promise), the trusted base (§13's list; three parts of the path named and not added, a question for the person), the evidence with what each row does not show, and what a counterexample leads to.
- *M3-T9a's drafts, revised.* `in_range(p)` replaces `zero_or_one(p)` for `Z`, `B`, `S`, `C`; `clinit_ok` covers an initializer that the activation waits for on another thread; standing condition 1 speaks of the analysed class path.
- *No word was asked for:* M3-T3a and T3b have not started. A word that they need later is M3-T9c.
- *For the person:* `docs/notes/promise-v1-summary.md`.
- *Next on this branch:* the reviewer step and M3-T10, beside each other, neither reading the other; then `ops/finish M3-T9b`, which merges M3-T9a's commits too. Do not run `ops/finish M3-T9a`.

## M3-T9c · [untrusted] · architect, a reviewer step and a second-opinion step — revision of promise v1

The person read both reviews of v1 (`docs/reviews/promise-v1.md`, `docs/reviews/promise-v1-second.md`) and asked for a revision before approving. On branch `M3-T9c`, from `main` with M3-T9b merged:
- the four drafts address every finding graded A by the second opinion, and the reviewer's findings the architect agrees with; the person's choices on the reviewer's questions: the two-group reading of "satisfies A" (F1), the footprint borrowed whole and said loudly (F3), `closed_world` widened in v1 (F4);
- `docs/notes/promise-v1-revision.md`: for each finding of both reviews, what was done or why not, and the PLAN edits proposed for the person (PLAN §13 stays as written);
- `docs/notes/promise-v1-summary.md` updated for the person.

Then, on the branch, beside each other:
- **Reviewer step:** read the revised drafts and `git diff main...M3-T9c -- docs/promise/`, and rewrite `docs/reviews/promise-v1.md` for the revision (round 2), saying for each earlier finding whether the text now closes it.
- **Second-opinion step** (promise-second-opinion): rewrite `docs/reviews/promise-v1-second.md` for the revision (round 2). It reads the drafts, the diff and its own round-1 file (from `git show main:docs/reviews/promise-v1-second.md`), not `docs/reviews/promise-v1.md` and not `docs/notes/promise-v1-revision.md`, which quotes the first review.

`ops/merge` requires both files to change on the branch. Then `ops/finish M3-T9c`, and M3-S3.

Acceptance: `make check-promise` (warns: lock absent); `make t0`; both review steps committed.

**Revised** (2026-10-03, decision "M3-T9c"). Both review steps done (round 2): `docs/reviews/promise-v1-r2.md` and `docs/reviews/promise-v1-second-r2.md`. **Superseded by M3-T9d** for the merge: `ops/finish M3-T9c` is not run, and its commits merge with M3-T9d's.

## M3-T9d · [untrusted] · architect, a reviewer step and a second-opinion step — promise v1, round 3

The person read the two round-2 reviews and asked for one more revision before approving. The person also decided that `frontend/ir` becomes trusted code. On branch `M3-T9d`, which starts from M3-T9c (the revised drafts and all four reviews), with `main` merged:
- the four drafts address the round-2 findings: the reviewer's N1 to N6 and the second opinion's S2 (its open half) and S20 to S24;
- `docs/promise/soundness.md` 6.4 says that `frontend/ir` is built as trusted code, and that the command line, Lean's elaborator and Lean's core library stay on the path as untrusted code or Lean's;
- `docs/notes/promise-v1-revision.md` section 4: for each finding, what was done or why not; and the PLAN edits, as proposals (PLAN §13 stays as written);
- `docs/notes/promise-v1-summary.md` updated for the person.

Then, on the branch, beside each other:
- **Reviewer step (round 3):** read the revised drafts, `git diff M3-T9c...M3-T9d -- docs/promise/` and `docs/notes/promise-v1-revision.md` section 4. Write `docs/reviews/promise-v1-r3.md`, saying for each round-2 finding (N1 to N6) whether the text now closes it, and what the revision opened; point to it from `docs/reviews/promise-v1.md`.
- **Second-opinion step (round 3):** read the revised drafts, the same diff, its own round-1 and round-2 files, and `docs/notes/promise-v1-revision.md` sections 4.2 to 4.4; not section 4.1, `docs/reviews/promise-v1*.md` other than its own, or the earlier sections of the note, which quote the first review. Write `docs/reviews/promise-v1-second-r3.md`, saying the same for S2 and S20 to S24; point to it from `docs/reviews/promise-v1-second.md`.

**The merge check does not see round 3.** `ops/merge` step 4 asks that `docs/reviews/promise-v1.md` and `promise-v1-second.md` change on the branch, and M3-T9c's round-2 pointers already change both. So the operator checks that `promise-v1-r3.md` and `promise-v1-second-r3.md` are committed before `ops/finish M3-T9d` (`STATUS.md`, "Needs a human").

Acceptance: `make check-promise` (warns: lock absent); `make t0`; both round-3 review files committed.

**Revised** (2026-10-03, decision "M3-T9d"). Both review steps done (round 3): `docs/reviews/promise-v1-r3.md` (N1 to N6 closed; new: N7, N8) and `docs/reviews/promise-v1-second-r3.md` (S2 and S20 to S24 closed, S21 in intent and S24 for its scenario; new: S25 to S29). **Superseded by M3-T9e** for the merge: `ops/finish M3-T9d` is not run, and its commits merge with M3-T9e's.

## M3-T9e · [untrusted] · architect, then two quick checks — promise v1, the last small revision

The person read the two round-3 reviews, which found no gap that breaks the claim, and chose a last small revision before approving. On branch `M3-T9e`, which starts from M3-T9d (the drafts as M3-T9d revised them, and the reviews of all three rounds):
- the drafts close N7 and N8 (`docs/reviews/promise-v1-r3.md`) and S25 to S29 (`docs/reviews/promise-v1-second-r3.md`); `docs/notes/promise-v1-revision.md` section 5 says what was done for each;
- `soundness.md` 6.4 says how `frontend/ir` is built: as trusted code from the person's governance change, which the operator applies right after M3-T1a merges; its code from before the change was built as untrusted code, and M3-R2 reviews all of it, before M3 closes (S25);
- M3-R2 is in this plan, with its acceptance;
- `docs/notes/promise-v1-summary.md` is updated for the person.

Then, on the branch, beside each other, two quick checks. Each confirms only that its own round-3 findings are closed by the text. Neither looks for new findings, files a fixture, or runs a gate:
- **The reviewer's quick check (round 4):** read `git diff M3-T9d...M3-T9e -- docs/promise/`, the drafts where the diff touches them, its own round-3 file, and `docs/notes/promise-v1-revision.md` section 5; not `docs/reviews/promise-v1-second*.md`. For N7 and N8: closed, or not closed and the sentence that leaves it open. Write `docs/reviews/promise-v1-r4.md`; point to it from `docs/reviews/promise-v1.md`.
- **The second opinion's quick check (round 4):** read the same diff and drafts, its own round-3 file, and the lead of section 5 and sections 5.2 to 5.4 of the revision note; not section 5.1, the earlier sections of the note, or `docs/reviews/promise-v1*.md` other than its own. For S25 to S29, the same. Write `docs/reviews/promise-v1-second-r4.md`; point to it from `docs/reviews/promise-v1-second.md`.

If a quick check finds a finding not closed, the person decides at M3-S3: approve with it, or ask for one more round (M3-T9f).

**The merge check does not see round 4.** As for round 3, `ops/merge` step 4 is met by M3-T9c's round-2 pointers. So the operator checks that `promise-v1-r4.md` and `promise-v1-second-r4.md` are committed before `ops/finish M3-T9e`, which merges M3-T9c's and M3-T9d's commits too.

Acceptance: `make check-promise` (warns: lock absent); `make check-roles`; `make t0`; both round-4 files committed.

**Revised** (2026-10-03, decision "M3-T9e"). Both quick checks found every finding closed (`docs/reviews/promise-v1-r4.md`, `promise-v1-second-r4.md`). Merged (`515a7f5`).

## M3-T9f · [untrusted] · architect, then two quick checks — promise v1 follows PLAN §13 as of `946b110`

The person applied the governance change for `frontend/ir` in `946b110`, with P1 (in M3-T9e's wording) and P6. PLAN §13's trusted line now has two sentences: the first names the IR's records, reader, writer and validator (`frontend/ir`) with `jackson-core` under the reader; the second, "On the path, and built as untrusted code or Lean's:", names the CLI, Lean's elaborator and Lean's core library. `soundness.md` section 6 still quoted the old line. On branch `M3-T9f`, from `main` at `946b110`:
- `soundness.md` section 6 quotes the line as `946b110` wrote it; 6.1 has `frontend/ir` and `jackson-core` with the rest of PLAN's list, and `frontend/ir`'s history and M3-R2 with them; 6.4 has the three parts of PLAN's second sentence, and says how PLAN's sentence describes them;
- `docs/notes/promise-v1-summary.md` and `docs/notes/promise-v1-revision.md`: every sentence that says PLAN or §13 is not edited, or that P1 is a proposal, says it for its round; the revision note's section 6 lists the changes;
- no other change of meaning.

Then, on the branch, beside each other, two quick checks (round 5). Each confirms only that the package quotes and describes PLAN §13 as of `946b110`, and that nothing else changed. Neither looks for new findings, files a fixture, or runs a gate:
- **The reviewer's quick check:** read `git show 946b110 -- PLAN.md`, `git diff 946b110...M3-T9f -- docs/promise/ docs/notes/promise-v1-summary.md docs/notes/promise-v1-revision.md`, and `soundness.md` section 6; not `docs/reviews/promise-v1-second*.md`. Write `docs/reviews/promise-v1-r5.md`; point to it from `docs/reviews/promise-v1.md`.
- **The second opinion's quick check:** read `git show 946b110 -- PLAN.md`, `git diff 946b110...M3-T9f -- docs/promise/ docs/notes/promise-v1-summary.md`, `soundness.md` section 6, and section 6 of the revision note; not the earlier sections of the note or their diff, or `docs/reviews/promise-v1*.md` other than its own. Write `docs/reviews/promise-v1-second-r5.md`; point to it from `docs/reviews/promise-v1-second.md`.

If a quick check finds that the package does not follow PLAN, or that something else changed, the person decides at M3-S3: approve with it, or ask for one more round (M3-T9g).

**The merge check.** This branch starts from `main`, so `ops/merge` step 4 asks again that `docs/reviews/promise-v1.md` and `promise-v1-second.md` change on it; the two pointers meet it. The operator still checks that `promise-v1-r5.md` and `promise-v1-second-r5.md` are committed before `ops/finish M3-T9f`.

Acceptance: `make check-promise` (warns: lock absent); `make check-roles`; `make t0`; both round-5 files committed.

**Revised** (2026-10-03, decision "M3-T9f").

## M3-S2 · architect — checkpoint

When M3-T1a, T2, T3a, T13d and T14 are merged:
- `plan/coverage.toml` `[M3]`: the `rule:` tokens of `docs/ownership.md`, each asked as accept and reject; the reason codes `ALIAS_STORE`, `ALIAS_RETURN`, `AMBIGUOUS_PATH`, `NULL_ELEMENTS`; the conformance operations under M3-T2's names; `DUP_X2` and `DUP2_X2` if M3-T1a lifts them. `[M3.kotlin]` after one probe of what kotlinc emits (a scratch fixtures build, as M2-S2's trial 4).
- The waiting lines against M3-T1a and M3-T3a: a line goes where its file needs no task left.
- The reducer's numbers: M3-T13a's measurement as M3-T13d's `docs/notes/budget5.md` marks it (what M3-T13d's keys rerun for each change), and the merge gates on main since. One regeneration of IR and Lean for every step (`budget5.md` section 5): decide it here. If a merge gate on main went over 450 s at load 8 or less, plan the next reducer (one Lake workspace for the packages first; decision "M3-plan", item 4).

**Done** (2026-10-04, decision "M3-S2"; the evidence is in `docs/notes/m3-s2-checkpoint.md`):
- **`[M3]`** gains the opcodes `DUP_X2`, `DUP2_X2` (M3-T1a lifts them) and `ANEWARRAY`. It also gains the seven `rule:` tokens of `docs/ownership.md` section 6, each `@accept` and `@reject`.
- **`[M3]` `reasons`** are the four codes above plus the lifter's codes that an M3-or-earlier catalog entry triggers: `UNKNOWN_EXTERNAL`, `UNSUPPORTED_INSN`, `FLOAT`, `INVOKEDYNAMIC` and `EXCEPTION_HANDLER`. `MONITOR` and `UNSUPPORTED_TYPE` have only M4 entries in the catalog and go to `[M4]`. `IRREDUCIBLE_CFG` is `[M3.assembler]`'s, since only an assembler listing writes it.
- **`[M3]` `conformance`** has M3-T7's 44 operations.
- **`[M3.kotlin]`** follows the probe: kotlinc writes no `MULTIANEWARRAY`, `DUP_X2` or `DUP2_X2`. It keeps the rules per verdict.
- **The check.** Counting every waiting fixture, all of the table is met except the 44 case files of M3-F7.
- **The waiting lines stay.** Every file needs M3-T1c, the six `REJECT`-only ones included.
- **The reducer.** The merge gates of M3-T13b, T7 and T5 took about 455, 534 and 551 s, but no gate records its load. The packages took 35 s of M3-T5's, and its 17 review sets 1,232 s. So no reducer is planned now. `ops/gate` logging the load is asked of the person, and M3-S4 reads the rule again.
- **One regeneration** is not done.
- **The items under "Findings" and "Needs a human" that named M3-S2:**
  - `ArrStoreNarrow.asm`'s waiting line is added, and M3-F7 renames the file;
  - Kotlin's `checkcast` on arrays and the lone surrogate go to M4;
  - the M3-T1b note is closed by `946b110`.

## M3-R3 · [untrusted] · reviewer — the header of `review/M3-T1a/Nulls.java`

`tests/fixtures/review/M3-T1a/Nulls.java` (the M3-T1a review, round 1) has a file-level `// bound: n in -3..40`. Six of its method parts name no parameter `n`: `switchNull`, `objNull`, `lenNull`, `storeNull`, `paramNull` and `nullIndex`. `achates fixtures build` refuses each with `bound-target`, under javac and ecj (12 errors; `docs/notes/m3-s2-checkpoint.md` section 4).

The file waits under the set's line, so no gate sees it yet. When the last of the seven pipeline tasks writes its Done line, its branch's fixture build fails here, and that builder may not edit a fixture. So the set's owner fixes the header first: a method-level `bound` where a method has an `n`, or whatever `docs/fixture-format.md` 9.2 allows. The set must judge what it judged. This is a set change, as "M2-T6a set" was, and not a review of a branch.

Acceptance:
```
bin/achates fixtures build --with-waiting --out /tmp/r3 tests/fixtures/review/M3-T1a    # 0 errors
bash tests/fixtures/review/M3-T1a/run.sh .
make gate
```

## M3-T18 · [untrusted] · test-writer step, then builder, then a reviewer step — mutants of the trusted Java components (`java-patch`)

Added at M3-mutkinds (decision "M3-mutkinds"), from M3-F4's finding. Two mutants of `plan/M3.md` had no kind in `mutation/catalog.toml`: a dropped `check.index` (the lifter) and `ALIAS_STORE` switched off (the checker). The new kind `java-patch` plants a patch of one trusted module's source in a scratch build, so the product gets no code for it. The decision fixes:
- the schema (its item 1);
- how the runner plants a patch (item 2);
- the suites (item 3) and the verdicts (item 4);
- who writes what (item 5).

**1. Test-writer step** (first, once `ops/finish M3-F4` has run).
- *Read:* the decision's items 1, 3, 4, 5 and 7; `docs/ir-spec.md`, `docs/ownership.md`, `docs/notes/mutation.md`, PLAN §9.5.
- *Never open:* `mutation/patches/`; the planted-fault scripts and patches under `docs/notes/` (`*/mutate.py`, `*/mutants.*`, `*.patch`), which quote trusted sources; any `frontend/**` source.
- *Entries.* Write `java-patch` entries for the two mutants of `plan/M3.md` that M3-F4 could not write:
  - the lifter writes no `check.index` before an array access (component `lift`);
  - the rule behind `ALIAS_STORE` switched off (component `own`). Two rules give that code (`docs/ownership.md` section 6), so the entry names the one it switches off, or there is one entry for each.
  - In each entry, `bug` says what the component does instead, in the docs' words, and `caught_by` names the suites and fixtures, as for every entry.
- *Catalog.* In `tests/fixtures/CATALOG.md`, the last bullet of the M3-F4 note and the line "Not yet written" follow the new kind, and the header of `mutation/catalog.toml` names it.
- *The finding.* Close M3-F4's finding in `STATUS.md`. The other entries it lists are M5's (`plan/M5.md`, "Carried from M3-mutkinds").
- *No `--self-test` and no gate in this step.* The runner learns the kind in the next step, whose gate covers these commits; `make t0` runs in the hook.

**2. Builder step** (after the test-writer step). The `evidence` suite needs M3-T6 on `main`, and the lifter's patch needs M3-T1c's lifter. M3-T1c reaches `main` only with M3-T4b (decision "M3-integ"), so the step runs in two parts. Each part starts by merging `main` into the branch.
- **2a, once M3-T6 is merged** (it may run beside M3-T4b). Everything below except the patch of the `lift` entry. Its patches are those of the `own` entries, and its trial may use them. Run `--check-patches` for the entries that have a patch. No gate: write where you stopped under "Tasks in progress", then commit.
- **2b, once M3-T4b is merged.** The `lift` entry's patch, against the lifter that M3-T1c wrote. Then `--check-patches --with-waiting` for every entry, `make gate` once, and the Done line.

What the step does:
- *`mutation/RunCatalog.java`: the kind,* as items 2 to 4 of the decision say.
  - The schema's checks.
  - The patch applied to a scratch copy of the module's sources. The module compiled with the build's options (`JavaModulePlugin`) against the install's other jars, its resources taken from its installed jar.
  - A copy of the install with that jar replaced. The control built by the same path.
  - The suites `diff:<profile>` and `evidence:all`, with the mutant's CLI, on the scratch root and memo store.
  - The count `changed`, and the verdicts: `stale`, `does not compile`, `not applicable`, `caught` (with how: mismatch, heap violation, verdict or reasons, error), `survived`, harness error.
  - The memo key with the patch's bytes. No output of the runner prints a patch.
- *`--check-patches [--with-waiting]`:* for each `java-patch` entry, apply, compile and count `changed`; no suite. The builder, the reviewer and triage use it.
- *The CLI:* whatever `achates evidence` lacks to run on a scratch root, with a scratch memo store and another install, as `achates diff` does. How `evidence` gets the differential's results there goes in `docs/notes/mutation.md`.
- *The patches:* `mutation/patches/<id>.patch` for the test writer's entries, by the rules of the decision's item 5.
- *The control failure M3-F4 saw.* A `diff:quick` control in a scratch copy failed on a missing `…/AchatesExec/Java/Bool.c.o.export` after `lake build` had to rebuild. Find the cause in the copy of `lean/` from the code and the error. Fix it if you find it; otherwise record it in `docs/notes/mutation.md`. No run only to reproduce it.
- *`--self-test`* checks, with no compile:
  - the kind's fields, refused fields and refused suites;
  - a patch outside its component's main sources, and a missing patch;
  - the verdicts on made-up results;
  - a patch that does not apply, on a scratch tree (`stale`).
- *A trial, not kept,* in a scratch catalog: one patch for each suite kind, through the whole path with its control, and caught. Its verdicts go in the Done line.
- *Docs:* `docs/notes/mutation.md`, a section "Java patches" with no patch text; `docs/testing.md` section 5, one sentence.
- *Not run here:* the suites of the test writer's entries. Their fixtures are array fixtures that wait for the seven pipeline tasks, so the result would be "not applicable" and decide nothing (decision, item 8). M3-T15a runs them. After M3-T4b's activation commit the fixtures are active, but step 2b still does not run these suites: M3-T15a runs them once (decision "M3-T4b-done").

**3. Reviewer step.** Check each patch against its entry's `bug` and `spec`: it plants that bug, in that component, and changes nothing else. `--check-patches` gives `changed` as a sanity check: a patch that changes many more parts than its bug implies is suspect. Write `docs/reviews/M3-T18.md` with `status: approved` or the findings. A disagreement follows PLAN §11.8; an entry whose patch is rejected is listed as not planted.

Acceptance:
```
java mutation/RunCatalog.java --self-test
java mutation/RunCatalog.java --check-patches --with-waiting                   # each java-patch entry applies, compiles and changes some output
java mutation/RunCatalog.java --catalog /tmp/m3-t18-trial.toml --out /tmp/m3-t18-trial.md   # the builder's trial, not kept: caught, with its control
make gate                                                                     # once, by the builder, at the end of its step (2b)
```
And `docs/reviews/M3-T18.md` says `status: approved`. Untrusted: `ops/finish` needs the gate; the operator runs it after the reviewer step.

## M3-T15a · [untrusted] · triage (reviewed if it writes a golden) — mutants, the gate

After S2 and every task except the promise tasks (M3-T9b to M3-T9f, M3-T10); M3-R2 and any fix on its branch included, and M3-T18. M3-T1c is on `main` once M3-T4b is (decision "M3-integ"). The goldens of the M3 fixtures (IR, Lean, manifest, evidence) are M3-T4b's activation commit's, and the waiting lines went out in that commit (decision "M3-T4b-done"). A fixture that is still without a golden or result when this task starts gets it here, with `achates fixtures golden --update` and `achates evidence --update <fixture>`. None is expected. The mutants of `mutation/catalog.toml` with M3-F4's entries and M3-T18's `java-patch` entries (`RunCatalog` with its memo; a rerun of one entry with `--only … --splice`). For a `java-patch` entry (decision "M3-mutkinds", items 4 and 10):
- `stale` or `does not compile` is a builder step on this branch: the patch is refreshed, with the reviewer's check if its changed lines differ. It is not a survivor.
- `not applicable` or `survived` is a gap for the test writer.
- The record gives `changed` and how each catch was made.

The suites of the test writer's `java-patch` entries run here, once, on the active fixtures. `make gate` once, with 0 waiting parts in `achates fixtures lint`. The record in `docs/runs/M3.md`. Reviewed if it writes a golden or a result (`tests/fixtures/expected/` changed).

## M3-T15b · [untrusted] · triage — the acceptance record

After M3-T15a and S3. `plan/M3.md`'s acceptance block, once, and each "Done when" item, in `docs/runs/M3.md`. The record also gives the result of the generator step, read from the person's run (decision "M3-T4b-done", item 6). It does not run the step again.
```
make gate
bin/achates evidence --all
make check-promise
```

## M3-S3 · the person — approve promise package v1

After `ops/finish M3-T9f`. `plan/M3.md`, "Human touchpoint"; RUNBOOK §4 "M3", Day 31: read the four files, `docs/notes/promise-v1-summary.md`, `docs/notes/promise-v1-revision.md`, both reviews (round 3) and the quick checks (rounds 4 and 5); `scripts/approve-promise.sh`; commit the lock with `Role: human`. `soundness.md` 6.1 says that `frontend/ir` is trusted code from the governance change, so the change (decisions "M3-T9d" and "M3-T9e") is in before the approval; it is (`946b110`). M3-R2 need not be done by then: 6.1 says that it runs after the change and before M3 closes.

## M3-S4 · architect — hand-off

`plan/M3.md`, "Hand-off": `STATUS.md` says the work is M4 (the token is M4-S1's); any assumption word the checker needed that `assumptions.md` lacks; leftovers routed in `docs/decisions.md`. M3 does not close until M3-R2 is merged with `status: approved`, as `soundness.md` 6.1 says; if it is not, M3-S4 writes that under "Blockers" and stops. Nor does it close until the generator step is green, as the person decided on 2026-10-04 (decision "M3-T4b-done", item 6). If a trusted change merges after that run, the run no longer covers the final code. Whether the step runs again is then the person's question: M3-S4 writes it under "Needs a human" and does not decide it.

**Result (2026-10-05, decision "M3-S4"; evidence in `docs/notes/m3-s4-handoff.md`).** The hand-off is prepared, and M3 stays open on one condition, the generator step (`STATUS.md`, "Blockers").
- *The conditions:* M3-R2 is on `main` with `status: approved`. M3-T15b's acceptance record is green, and every "Done when" item is met. The generator step (session `M3-genrun`, seed 20261005, on `eae57c87`) had no result when this session ended: 320 of its 1,200 packages were built at 09:26 UTC.
- *Assumption words:* none lacking. The 992 manifests use the seven words of `assumptions.md` section 2, and only those.
- *The rerun question does not arise.* Since `eae57c87` no trusted path changed, and nothing that the step runs changed.
- *The leftovers* are routed in the decision, and M4's items are in `plan/M4.md`, "Carried from M3-S4".
- *What is left, a continuation of this task (architect):* read the step's result. If its command exited 0, write the closing line in `STATUS.md` (the work is M4; M4-plan plans it, and M4-S1 sets the token) and take the item out of "Blockers". Then `make t0` and commit. If the step failed, its failure goes to triage under "Failures under triage" and M3 stays open; whether the step runs again after a fix is the person's question.
  ```
  ops/agent -d architect M3-S4 continue "The generator step has ended: read its result (M3-genrun's record or wt/M3-genrun/build/deep-logs/m3-genrun.log). If it exited 0, write the closing line and empty Blockers as decision M3-S4 item 1 says; otherwise route the failure to triage and leave M3 open. make t0; commit."
  ```

**Continuation (2026-10-05, decision "M3-close").** M3 is closed.
- *The step is green.* M3-genrun's record (`docs/runs/M3.md`, "M3-genrun", merged in `ccf3e8d6`) has two runs. Run 1 exited 1, with 215 errors in one unit and no row of it run. Run 2, the same command resumed from its memoized units, exited 0 over all 1,200 units: 261,789 methods pass, 0 mismatches, 0 timeouts, 0 not modeled, 59,794,803 rows. The decision's item 1 says why that meets "the command exits 0". No trusted path changed since `eae57c87`.
- *Written:* the closing line in `STATUS.md` (the work is M4; M4-plan plans it, M4-S1 sets the token). "Blockers" is empty.
- *Routed:* the run's one failure, a unit build that raced the first build of `AchatesExec` (infrastructure, not urgent), to `plan/M4.md`, "Carried from M3-S4" (decision item 2; note `docs/notes/m3-close-lake-race.md`).
- *Restored:* "Failures under triage" had seven closed entries again, brought back by the merge of `main` into `M3-genrun`. They are removed as decision "M3-S4" item 11 says (decision item 3).
- *Checks:* `make t0` in the foreground. No gate: plan, decision, a note and `STATUS.md` only.

---

## The test-writer tasks

Every F task reads `docs/fixture-format.md`, `tests/fixtures/CATALOG.md`, `docs/ir-spec.md` (from M3-T1a), `docs/ownership.md` (from M3-T3a), PLAN §3, §7, §8, §9.3, the JVMS, the Java and Kotlin language specifications. Never `frontend/{lift,structure,own,emit,kotlin}` or `lean/AchatesExec`. Verdicts, reasons, evidence and witnesses come from the rule texts, never from the tool or from this file. `covers` tokens are `plan/coverage.toml`'s (`[M3]` now; the `rule:` tokens from M3-T3a's names). A Java file and its Kotlin twin share a stem; where Kotlin cannot write the construct, say so in the catalog and write no twin. Each F branch merges when the budget set is in and its gate is green; its files wait under the lines listed. A file that does not fit its list is a question for the architect ("Every task").

### M3-F1 · [untrusted] · test-writer — accept and reject fixtures for every M3 ownership rule

- Every rule of `docs/ownership.md` for M3 gets at least one accept and one reject fixture with its evidence, Java with Kotlin twins: borrowed parameters, fresh allocations and moves, merge points, null elements, nullness of parameters (catalog §3.1, §3.2, §3.3, §3.5, §3.8).
- **Over static methods with array parameters** (decision "M3-plan", item 2). The constructs `plan/M3.md` lists, in that form:
  - a write into a parameter's array at an index;
  - a store of one parameter's array into another parameter's two-dimensional array, and of one row into another slot of the same array;
  - a return of a parameter's array or of one of its rows;
  - a return of a fresh array; a fresh row moved into a slot, then written through the local, then returned;
  - a reference chosen by a condition between two parameters' arrays, then written through;
  - `new int[n][]`, `new int[2][3][]`, an array of a final class's objects, Kotlin's `Array<IntArray>(n) { … }`;
  - a parameter dereferenced with no null check, and one checked against `null` first.
- Catalog entries written with `this.w` or `x.w` are M4's: mark them `M4` and, where a rule then lacks an M3 entry of that shape, add one over array parameters.
- Evidence and witness drivers as `docs/fixture-format.md` sections 6 and 8 require for the verdict the rules give.

**Where it writes:** `tests/fixtures/java/ownership/` and `tests/fixtures/kotlin/ownership/`. **Waits:** both directories, one line each (every file there is of M3 or later).

### M3-F2 · [untrusted] · test-writer — narrow types, width pitfalls, bounds

`b += 1` on a `byte`, and the same on `short` and `char`; signed-byte and `char` width pitfalls; casts that narrow; the `boolean[]` rule; bounds edges: index −1, the length, length−1, an empty array, `MAX_VALUE` and `MIN_VALUE`, a `long` index cast to `int`, a negative size, a negative or zero inner dimension, a write loop that ends in a bad index, the order of the null test, the index test and the store.

**Where it writes** (catalog §4.1 and §5; Java `<Name>.java`, Kotlin twin `<Name>.kt`):
- **waits**, Java and Kotlin twin: in `tricky/` `TrickyByteCompound`, `TrickyShortCompound`, `TrickyCharCompound`; in `pitfall/` `PitNarrowChain`, `PitByteCast`, `PitByteSignedLoad`, `PitByteCompare`, `PitByteCompound`, `PitByteStoreTrunc`, `PitShortCast`, `PitShortSignedLoad`, `PitShortCompound`, `PitCharUnsigned`, `PitCharArith`, `PitCharIncWrap`, `PitCharCompare`, `PitCharToInt`, `PitBooleanArray`, `PitBoundsMinusOne`, `PitBoundsLength`, `PitBoundsLastValid`, `PitBoundsEmpty`, `PitBoundsMaxIndex`, `PitBoundsLongIndex`, `PitBoundsNegSize`, `PitBoundsWriteThenThrow`, `PitBoundsOrder`;
- **waits**, Java only: `pitfall/PitBoundsMulti`.

### M3-F3 · [untrusted] · test-writer — Kotlin array parameters and the intrinsics

Kotlin functions with `IntArray`, `LongArray` and `ByteArray` parameters, read and written, so that kotlinc's `Intrinsics.checkNotNullParameter` is exercised; `checkNotNull` and `checkNotNullExpressionValue`; `for (x in a)`, `a.indices`, `IntArray(n) { … }`, `intArrayOf(…)`.

**Where it writes** (catalog §1.16 and §4.2; `KtArrayParams` is new: add it to §1.16):
- **waits**: `kotlin/spec/KtIntrinsicsNoop.kt`, `kotlin/spec/KtIntrinsicsCheckNotNull.kt`, `kotlin/spec/KtArrayParams.kt`, `kotlin/tricky/KtForInArray.kt`, `kotlin/tricky/KtIntArrayInit.kt`, `kotlin/tricky/KtIntArrayOf.kt`.

### M3-F4 · [untrusted] · test-writer — mutant entries

In `mutation/catalog.toml`, in the entry kinds the catalog has: a missing sign extension on `baload`; a dropped `check.index`; the rule behind `ALIAS_STORE` switched off. Name each entry's `caught_by` from the fixtures and suites that should catch it. Written from `docs/naming.md` (M3-T2's names), `docs/ir-spec.md` and `docs/ownership.md`. A runtime replacement is written `def Java.<f> …`, as the catalog's entries are; the runner keeps the operation sealed (M3-T17). If the catalog has no kind that can plant one of them (a checker rule, for instance), file it under "Findings" for a builder (the mutant runner) rather than writing around it. M3-T15a runs them.

Acceptance: `java mutation/RunCatalog.java --self-test`; `make gate`.

**Result** (decision "M3-mutkinds"). The branch has 22 `replace-def` entries, including the sign extension on `baload`. It filed `ALIAS_STORE` off and the dropped `check.index` under "Findings", as this section asks. **It merges as is:**
- its "merges after" no longer names M3-T1c;
- the two entries go to M3-T18, as `java-patch` entries, and its test-writer step closes the finding.

### M3-F5 · [untrusted] · test-writer — the JVMS fixtures of the M3 groups; M3's unsupported features

The M3 instruction groups of catalog §1 and the M3 entries of §2: `aconst_null`; reference locals; `i2b`, `i2s`, `i2c`; null tests; a `switch` on a narrow selector; arrays of every element type, `arraylength`, nested rows, `multianewarray` in two and three dimensions and with zero dimensions; a negative size; compound and literal array stores; a null local indexed; narrow parameters and returns; the stack forms of array code; a `void` exit and an array exit; arrays of `double`, of objects, and a partial `multianewarray`.

**Where it writes** (catalog §1 and §2; `spec/`):
- **waits**, Java and Kotlin twin: `ConstNull`, `LocalsRef`, `ConvI2B`, `ConvI2S`, `ConvI2C`, `SwitchOnNarrow`, `ArrInt`, `ArrLong`, `ArrByte`, `ArrShort`, `ArrChar`, `ArrBoolean`, `ArrLength`, `ArrNested`, `ArrNegSize`, `ArrCompound`, `ArrLiteral`, `ArrNullLocal`, `NarrowParams`, `StackDupArr`, `ExitReturnVoid`, `ExitReturnRef`, `UnsupDoubleArray`, `UnsupObjectArray`, `UnsupPartialMulti`;
- **waits**, Java only: `IfNull`, `MultiNew2D`, `MultiNew3D`, `MultiNewZeroDim`;
- **not here:** `CallVoid`, `CallReturnsArray`, `CallBoolArg` (M4; mark them so in the catalog).

### M3-F6 · [untrusted] · test-writer — tricky source with arrays; null and order pitfalls

Evaluation order of `a[i] = i = 2` and of operands with array writes; a short circuit whose right operand writes an array or may throw; enhanced `for`; `a[i++] = a[i]`; copying and reversing with two indices; a bubble sort; prefix sums in place; an Adler-style checksum and a CRC step over `byte[]`; a multi-limb addition over `long[]`; a comparison with `null`; a `null` local used; the `nonnull` assumption against a local.

**Where it writes** (catalog §4.1 and §5):
- **waits**, Java and Kotlin twin: in `tricky/` `TrickyEvalOrder`, `ShortCircuitEffect`, `ArrEnhancedFor`, `ArrIndexIncrement`, `ArrCopyLoop`, `ArrBubbleSort`, `ArrPrefixSum`, `AlgoAdler`, `AlgoCrcStep`, `AlgoLimbAdd`; in `pitfall/` `PitNullLocalUse`, `PitNullNotAssumedLocal`, `PitEvalOrderOperands`;
- **waits**, Java only: `pitfall/PitNullCompare`; `pitfall/PitNullFirst` (javac only), split out of `PitNullCompare` in M3-T1c's test-writer step (decision "M3-T1c-nullcmp");
- **not here:** `RecursionArray`, `ArrVarargs` (M4; mark them so in the catalog).

### M3-F7 · [untrusted] · test-writer — conformance cases for the M3 operations

A case file for each M3 operation under M3-T2's names (catalog §6): `i2b`, `i2s`, `i2c`, `newarray`, `multianewarray`, `arraylength`, the typed loads and stores; edge values per `docs/conformance-format.md` as M3-T7 extends it. Not fixtures: no waiting lines; the branch merges after M3-T7. `plan/coverage.toml` `[M3]` `conformance` lists the 44 operations by their stems (M3-S2). Catalog §6 names them too: M3-T7 asked M3-S2 to add them there, and the catalog is the test writer's file. The same session renames `tests/fixtures/java/spec/ArrStoreNarrow.asm.pending` to `ArrStoreNarrow.asm` (M3-F5's file). Its waiting line is in `STATUS.md` since M3-S2, so the file waits like the other M3-F5 files.

Acceptance: `bin/achates conformance --check-cases`; `make gate`.

## Every F task's acceptance

```
achates fixtures lint && achates fixtures build --out build/fixtures
make gate
```
At M3 the files on a "waits" list print `waiting` until the seven tasks are done; their build and lint run now.

## Reviewer scope

- Trusted branches: M3-T1a (with T1b), T1c, T2, T3a, T3b, T4a, T4b, T11, T12, T16b. The adversarial question of `plan/M3.md`: a program checker v1 accepts whose model diverges from the JVM after a later write (T3b; also T1c and T4b for their parts).
- Reviewer steps on untrusted branches: M3-S1 (goldens), M3-T13d (stale keys; it reuses the set of M3-T13a), M3-T3c (manifest goldens, headers), M3-T6 (evidence results), M3-T18 (each patch against its catalog entry), M3-T15a (goldens).
- M3-R1: the declarations.
- M3-R2: all of `frontend/ir`, after the governance change.
- The promise draft: `docs/reviews/promise-v1.md`, the reviewer step of M3-T9b, and again the reviewer steps of M3-T9c (round 2) and M3-T9d (round 3), and the quick checks of M3-T9e (round 4) and M3-T9f (round 5).
- From the governance change of decision "M3-T9d", `frontend/ir` is a trusted path: a change to it is reviewed as the trusted branches are.

## Carried to later milestones

- `plan/M4.md`, "Carried from M3-plan": the `this.w` forms of the M3 rules; calls that pass or return arrays, narrow values or `void`; `CallBoolArg` and L19's `boolean` arguments once v1 has decided A1.
- `plan/M6.md`, "Carried from M3-plan": non-ASCII selectors (M2-F10).

## Commands

What the operator runs (RUNBOOK §1, §2), in "Order"'s order; three at a time.
```
ops/agent -d triage M3-S1 start
ops/agent -d builder-trusted M3-T11 start
ops/agent -d builder M3-T13c start
ops/agent -d builder M3-T17 start
ops/agent -d builder-trusted M3-T12 start
ops/agent -d builder M3-T13d start                 # then: ops/agent reviewer M3-T13d "Reviewer step of M3-T13d (plan/M3-tasks.md)." (not M3-T13a: rejected, not merged)
ops/agent -d architect M3-T9a start                # not merged alone: its commits merge with M3-T9b (decision "M3-T9b")
ops/agent -d architect M3-T9b start                # a branch from M3-T9a
ops/agent reviewer M3-T9b "Promise-package review v1: follow the promise-package section of your role prompt and write docs/reviews/promise-v1.md."
ops/agent promise-second-opinion M3-T9b "Promise-package review v1, second opinion (M3-T10): write docs/reviews/promise-v1-second.md. Do not read docs/reviews/promise-v1.md."
                                                   # then: ops/finish M3-T9b
ops/agent -d architect M3-T9c start                # the revision, at the person's request (decision "M3-T9c")
ops/agent reviewer M3-T9c "Promise-package review v1, round 2: the reviewer step of M3-T9c (plan/M3-tasks.md). Rewrite docs/reviews/promise-v1.md for the revised drafts."
ops/agent promise-second-opinion M3-T9c "Promise-package review v1, second opinion, round 2: the second-opinion step of M3-T9c (plan/M3-tasks.md). Rewrite docs/reviews/promise-v1-second.md. Do not read docs/reviews/promise-v1.md or docs/notes/promise-v1-revision.md."
                                                   # not ops/finish M3-T9c: its commits merge with M3-T9d (decision "M3-T9d")
ops/agent -d architect M3-T9d start                # round 3, at the person's request (decision "M3-T9d"); a branch from M3-T9c
ops/agent reviewer M3-T9d "Promise-package review v1, round 3: the reviewer step of M3-T9d (plan/M3-tasks.md). Write docs/reviews/promise-v1-r3.md and point to it from docs/reviews/promise-v1.md."
ops/agent promise-second-opinion M3-T9d "Promise-package review v1, second opinion, round 3: the second-opinion step of M3-T9d (plan/M3-tasks.md). Write docs/reviews/promise-v1-second-r3.md and point to it from docs/reviews/promise-v1-second.md. Do not read docs/reviews/promise-v1.md, promise-v1-r2.md or promise-v1-r3.md, or docs/notes/promise-v1-revision.md outside sections 4.2 to 4.4."
                                                   # round 3 done; not ops/finish M3-T9d: its commits (and M3-T9c's) merge with M3-T9e (decision "M3-T9e")
ops/agent -d architect M3-T9e start                # the last small revision, at the person's request (decision "M3-T9e"); a branch from M3-T9d
ops/agent reviewer M3-T9e "Promise-package review v1, quick check (round 4): the reviewer's quick check of M3-T9e (plan/M3-tasks.md). Confirm only that N7 and N8 are closed by the text; no new findings, no fixtures, no gate. Write docs/reviews/promise-v1-r4.md and point to it from docs/reviews/promise-v1.md. Do not read docs/reviews/promise-v1-second*.md."
ops/agent promise-second-opinion M3-T9e "Promise-package review v1, second opinion, quick check (round 4): the second opinion's quick check of M3-T9e (plan/M3-tasks.md). Confirm only that S25 to S29 are closed by the text; no new findings, no fixtures, no gate. Write docs/reviews/promise-v1-second-r4.md and point to it from docs/reviews/promise-v1-second.md. Do not read docs/reviews/promise-v1.md, promise-v1-r2.md, promise-v1-r3.md or promise-v1-r4.md, or docs/notes/promise-v1-revision.md outside the lead of section 5 and sections 5.2 to 5.4."
                                                   # then: check both round-4 files are committed; ops/finish M3-T9e (done)
ops/agent reviewer M3-T9f "Promise-package review v1, quick check (round 5): the reviewer's quick check of M3-T9f (plan/M3-tasks.md). Confirm only that the package quotes and describes PLAN §13 as of 946b110 and that nothing else changed; no new findings, no fixtures, no gate. Write docs/reviews/promise-v1-r5.md and point to it from docs/reviews/promise-v1.md. Do not read docs/reviews/promise-v1-second*.md."
ops/agent promise-second-opinion M3-T9f "Promise-package review v1, second opinion, quick check (round 5): the second opinion's quick check of M3-T9f (plan/M3-tasks.md). Confirm only that the package quotes and describes PLAN §13 as of 946b110 and that nothing else changed; no new findings, no fixtures, no gate. Write docs/reviews/promise-v1-second-r5.md and point to it from docs/reviews/promise-v1-second.md. Do not read docs/reviews/promise-v1.md or promise-v1-r*.md, or docs/notes/promise-v1-revision.md outside section 6."
                                                   # then: check both round-5 files are committed; ops/finish M3-T9f; then M3-S3
ops/agent -d builder-trusted M3-T1a start          # then: ops/agent builder M3-T1a "M3-T1b: frontend/ir for the M3 constructs (plan/M3-tasks.md)."
                                                   # right after ops/finish M3-T1a: the operator applies the governance change for frontend/ir (option B; decision "M3-T9e")
ops/agent -d reviewer M3-R2 start                  # after the governance change; a fix of a finding: ops/agent builder-trusted M3-R2 "Fix of M3-R2's findings in frontend/ir (plan/M3-tasks.md)."
ops/agent -d builder-trusted M3-T2 start
ops/agent -d builder-trusted M3-T3a start
ops/agent -d builder M3-T13b start                 # then, merged: ops/agent -d reviewer M3-R1 start
ops/agent -d builder M3-T16a start
ops/agent -d builder-trusted M3-T4a start
ops/agent -d builder M3-T14 start
ops/agent -d builder-trusted M3-T1c start          # then: ops/agent test-writer M3-T1c "Test-writer step of M3-T1c (plan/M3-tasks.md)."
                                                   # review approved; never ops/finish M3-T1c: it merges with M3-T4b (decision "M3-integ")
ops/agent -d builder-trusted M3-T3b start
ops/agent -d test-writer M3-F5 start               # then F2, F1, F6, F3, F4, F7
ops/agent -d builder-trusted M3-T16b start
ops/agent -d builder M3-T7 start
ops/agent -d builder M3-T5 start
ops/agent -d builder M3-T3c start                  # then: ops/agent test-writer M3-T3c "Test-writer step of M3-T3c (plan/M3-tasks.md)."
git -C wt/M3-T1c merge --abort                     # the person, after ops/finish M3-integ: drops the staged merge of main (decision "M3-integ", item 2)
ops/agent -d -b M3-T1c builder-trusted M3-T4b start "First commit: the merge of main, as plan/M3-tasks.md (M3-T4b, 'The branch and its first commit') and decision M3-integ item 3 say."
                                                   # then the sessions of M3-T4b's "Amended at M3-integ-merge"; then the activation commit (decision "M3-T4b-done"):
ops/agent -d builder-trusted M3-T4b "The activation commit of M3-T4b (decision M3-T4b-done; plan/M3-tasks.md, M3-T4b, 'Amended at M3-T4b-done', steps 1 to 7): merge main if it merges cleanly; the Done lines of M3-T1c and M3-T4b and the waiting lines removed; fixtures golden --update and evidence --all --update for every newly active fixture, new files only; make gate once; one commit; then the round-2 request. Anything red that the amendment does not allow is a stop: commit none of it, write the findings."
                                                   # then: ops/finish M3-T4b (round 2, merge gate; merges M3-T1c too); then: ops/merge M3-T1c (nothing main lacks: removes wt/M3-T1c)
ops/agent -d architect M3-S2 start
ops/agent -d reviewer M3-R3 start                  # before the last Done line of the seven pipeline tasks (decision "M3-S2", item 4)
ops/agent -d builder M3-T6 start
ops/agent -d builder M3-T8 start                   # once M3-T4b is merged (with the activation)
                                                   # then, the person's: the generator step, once, unattended at 4 cores, after M3-T8 and M3-memcap are merged (decision "M3-T4b-done", item 6)
                                                   # M3-T18 (decision "M3-mutkinds"): first ops/finish M3-F4, then the three steps, one at a time
ops/agent -d test-writer M3-T18 "Test-writer step of M3-T18 (plan/M3-tasks.md): the java-patch entries. Never open mutation/patches/, the planted-fault scripts and patches under docs/notes/, or frontend sources."
ops/agent -d builder M3-T18 "Builder step 2a of M3-T18 (plan/M3-tasks.md): merge main first; the java-patch kind in mutation/RunCatalog.java and the patches of the own entries; not the lift patch; no gate."   # once M3-T6 is merged
ops/agent -d builder M3-T18 "Builder step 2b of M3-T18 (plan/M3-tasks.md): merge main first; the lift entry's patch, --check-patches --with-waiting, make gate, the Done line."   # once M3-T4b is merged
ops/agent -d reviewer M3-T18 "Reviewer step of M3-T18 (plan/M3-tasks.md): each patch in mutation/patches/ against its catalog entry; docs/reviews/M3-T18.md."
                                                   # then: ops/finish M3-T18
ops/agent -d triage M3-T15a start                  # after ops/finish M3-T18
ops/agent -d triage M3-T15b start                  # after the person's approval (M3-S3)
ops/agent -d architect M3-S4 start
```
A step on an untrusted branch that is marked "reviewer step" or "triage step" runs as `ops/agent <role> <task> "<step> of <task> (plan/M3-tasks.md)."`; `ops/finish <task>` runs the review rounds of a trusted branch.
