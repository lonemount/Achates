# M4 tasks — objects, calls, the full ownership checker, near-miss generation, `achates scan`

Written by the architect on 2026-10-05 (branch `M4-plan`), from:
- `plan/M4.md`: the tasks, the test-writer list, the reviewer scope, the acceptance and every "Carried from" section;
- PLAN §1, §7, §9.3 to §9.5, §11, §12 and §13, and `STATUS.md`;
- `docs/runs/M3.md`: M3-genrun, M3-T15a and M3-T15b;
- decisions "M3-plan", "M3-integ", "M3-T4b-done", "M3-S4" and "M3-close";
- `docs/notes/gen-step-heap.md`, `docs/notes/m3-close-lake-race.md` and `docs/notes/m3-s4-handoff.md`;
- `tests/fixtures/CATALOG.md` (the entries marked M4) and `plan/coverage.toml`.

The goal, acceptance and "Done when" of `plan/M4.md` still apply. This file splits the work, assigns roles and orders it. The reasons are in `docs/decisions.md`, entry "M4-plan"; the evidence for the order is in `docs/notes/m4-plan.md`. "Commands" at the end has the `ops/agent` lines.

**Amended at M4-decide** (architect, 2026-10-05; decision "M4-decide", the person's decisions of that day): M4-T11b is closed with no change; M4-T11d is new (the generated packages' two lakefile settings); M4-T4a no longer waits for M4-T11b; the generator step runs as M4-genrun1 and M4-genrun2, and M4 closes on the second; M4-S2 and M4-S3 follow.

**Amended at M4-leaf** (architect, 2026-10-05; decision "M4-leaf", the person's answer to M4-T3a's optional question; evidence `docs/notes/leaf-classes.md`). In M4, a class that is not final is a type when no analysed class extends it, under `closed_world`. Inheritance, abstract classes and `super` calls stay refused. What that adds:
- **Task 16 is new:**
  - M4-T16a: promise v2, with its two reviews and the person's approval;
  - M4-T16b: the IR's class set shows the subclasses;
  - M4-T16c: the rules, an amendment of `docs/ownership.md`;
  - M4-T16d: the checker;
  - M4-T16e: the activation of the leaf fixtures.
- **M4-F9** writes the leaf fixtures. `OwnDispatchFinalMethod` and `OwnTypeNonFinal` move to it from F1b, and `CallFinalMethod` from F5b.
- **M4-T7b** adds leaf classes to `achates scan`'s `closed_world`.
- **M4-T3a's review goes on** on the final-only text.
- **Briefs that change:**
  - M4-T2a's step 1 waits for M4-T16b and writes the class set's new rule; its step 5 leaves the leaf lines;
  - M4-T5a merges after M4-T16d;
  - M4-T4a, T4b, T15a and T15b decide by the checker's type classes, not by `kind`;
  - every F task but F9 declares its classes `final`, unless the entry is about a non-final class;
  - M4-F2 waits for M4-T16d; M4-T3b and M4-R2 wait for the leaf tasks.

**Amended at M4-T8c** (architect, 2026-10-06; decision "M4-T8c", the person's answer (b) to M4-T8b's finding). Rule 3 of `docs/promise/licenses.md` read the root README of SV-Benchmarks as a contradiction, so no program could be taken. What that adds:
- **M4-T8c** (architect): promise v3, rule 3 worded for a README, `COPYRIGHT` or `NOTICE` text that states a license for the files being copied; the two reviews one after the other, then the person's approval on its branch;
- **M4-T8d** (builder, then a reviewer step since round 2 of M4-T8c): the adapter's rule-3 check follows the new words, after the approval;
- **M4-F2** waits for M4-T8d, its reviewer step included.

**Amended at M4-T8e** (architect, 2026-10-06; decision "M4-T8e", the person's request after M4-T8d's third rejection; evidence `docs/notes/rule3-readings.md`). M4-T8d is closed, rejected after three rounds (PLAN §11.8): each round added shapes to the lists that decide on the taking side, and the next found texts that say the same in other shapes. What that changes:
- **M4-T8e** (builder; reviewer step 0 before it, a reviewer step after it) takes M4-T8d's place, on a branch from `main`. A text that rule 3 reads as prose passes only through a reviewed reading of its exact bytes, and a file that states licenses by path only in a closed grammar; nothing on the taking side reads words. The person calls it round 4; `ops/finish -f builder M4-T8e` runs its review;
- **M4-replan8e** (architect) first brings decision "M4-T8e" to `main`, since it was recorded on branch `M4-T8d`;
- **M4-F2** waits for M4-T8e, its reviewer step included;
- **the promise** does not change (decision "M4-T8e", item 14).

**Ids.**
- `M4-T<k>` is task k of `plan/M4.md`. Tasks 11 to 15 are new at M4-plan, and task 16 at M4-leaf; both are in its table.
- A letter splits a task: `M4-T1a`, `M4-T1b`, …
- `M4-F<k>` are the test-writer tasks, F1 to F4 in the order `plan/M4.md` lists them. F5 to F8 are new, and F1 and F5 split in two. F9 is new at M4-leaf.
- `M4-S<k>` are the switch, the checkpoint and the hand-off. `M4-R<k>` are reviewer tasks.

**Amended at M4-S2** (architect, 2026-10-06; decision "M4-S2", the checkpoint; evidence `docs/notes/m4-s2-checkpoint.md`):
- `plan/coverage.toml`: `[M4]` asks for `DUP2_X1`, the rules of M4 per verdict and the ten field operations; `[M4.kotlin]` is new. Not `SWAP`: neither javac nor ECJ writes it;
- **M4-T15b** builds check (5) of the monitor, at a call, the evidence of `ALIAS_ARGS`. Its cli carries a document's class records through `IrRewrites` and `PackagePlan`. **M4-T6** judges `ALIAS_ARGS` by check (5);
- **M4-F7** writes the ten field stems. The catalog's rows `exn-classes` and `obj-init` get no stem;
- **M4-T17 is new** (builder): t0's Gradle step leaves the cli's slow tests to the gate;
- **M4-T2a's step 1** also makes an exception class whose name the value format cannot spell not modeled (2.6);
- the reducer's item 2 is not planned, since no lever measured so far brings the step under the mark (item 4). No gate reducer is planned yet: the continuation after `ops/finish M4-T10` reads the rule with M4-T10's keys (item 5). Amended at M4-T10e: the continuation reads it under `main`'s keys, and waits for no task.

**Amended at M4-T10e** (architect, 2026-10-07; decision "M4-T10e", the person's decision of about 12:15). M4-T10 is deferred to M5, and not merged.
- *Where its design ended.* Decision "M4-T10d", on branch `M4-T10`: whole-file keys, made sound by a build barrier. Landlock cannot make that barrier complete. The complete barrier needs fresh namespaces on an empty root, and so needs the containers' protections relaxed, which the person will not do under M4's time pressure.
- *What `main` keeps.* M3-T13d's whole-file keys and the readers of `achates affected`.
- *What stays open on `main`.* Two known gaps: a file that Lean reads at build, or that a program reads at start-up, is hashed by no key (findings 29 and 30 of `docs/reviews/M4-T10.md` on the branch). Nothing in the project does either today, and no M4 task adds such a read ("Every task").
- *What changes:*
  - M4-T10a and M4-T10b leave the order;
  - M4-T1e and M4-T4b, both merged, no longer merge after M4-T10;
  - M4-S2's continuation reads the merge gates under `main`'s keys and waits for no task;
  - M4-T9a does not wait for M4-T10;
  - M4-S3 names the deferral.
- *Where it goes.* `plan/M5.md`, task 7: tailored container profiles, a short security review, the person's choice, then decision "M4-T10d"'s design.
- *The branch.* `M4-T10` stays until the person drops it. Its notes are the evidence: `docs/notes/m4-t10c.md`, `m4-t10d.md` and `m4-t10d-build.md`.

## Every task

- **Claim it** under "Tasks in progress" in `STATUS.md` when you start. Do not edit the task list (decision "STATUS task list"). A step on another task's branch claims a line `<task> <role> step`.
- **Verification scope** (decision "M3-plan", item 8, unchanged). Run:
  - the task's acceptance lines, from the repository root, in a fresh shell, inside the agent image;
  - `make t0` before each commit (the hook does);
  - `make gate` **once** before you say done or request review. A run that fails only over its budget, with every step that finished `ok`, counts: record its table and the steps it cancelled, and do not rerun it (decision "M2-over-budget"). The merge gate decides;
  - `AFFECTED=1 make deep` only when the task changes a trusted component (`frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/AchatesExec*`; PLAN §10.4), and only once. Its step `generator at scale (9999 programs, fresh seed)` is never a task's: M4-genrun1 and M4-genrun2 run it (decision "M4-decide", item 3, which replaces decision "M4-plan", item 7). Record it as not run.

  Never rerun a whole tier or a whole catalog to refresh one result: one method is `achates diff --method <id>`, one set is its `run.sh`, one mutant is `java mutation/RunCatalog.java --only <id> --splice <record>`.
- **At most four containers at once** (the person's choice, 2026-10-04, after a measured trial; decision "M4-plan", item 8). Every session, every step on a branch, every review and every merge gate counts. "Order" says what goes first.
  - An agent container has 7 GB, so a JVM's default heap is about 1.75 GB. No task here needs more.
  - A task that finds it does need more writes that under "Needs a human". It never raises a limit.
- Write what you learned about an API or spec to a new `docs/notes/<topic>.md`, one file per topic, so that parallel branches do not conflict.
- **Review.** `ops/finish` sends a branch to review when it changes `frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/AchatesExec*` or `tests/fixtures/expected/`. A trusted task whose change is a doc requests review by writing `docs/reviews/<task>.md` with `status: requested`: M4-T1a's text, M4-T3a, M4-T3b, M4-T4a. A step listed as "reviewer step" in an untrusted task is requested the same way.
- **A reviewer step before round 1** (lesson of M3-T4b). A trusted task can change what a reviewer's set reads: a golden, a lifted form, the emitted form. Such a task has a reviewer step on its own branch, before round 1, that brings those sets to the change, so that the gate of the review request is green. The task's section names the sets.
- **Goldens.** A change that alters a golden carries the new golden in the same commit (PLAN §9.2; t0 judges the affected goldens). For a trusted change the reviewer confirms the diff; for an untrusted one, triage does (PLAN §11.6). Never commit a golden whose diff you have not read.
- **The milestone token** stays M3 until M4-S1 sets it to M4. Never commit a change of the token: that is S1's. From S1 on, every part with `milestone: M4` is active unless it waits.
- **New fixtures say `milestone: M4`.**
- **Waiting fixtures** (decisions "M2-replan", "M2-waiting-lines", "M2-S2" item 3 and "M4-plan" item 4). The lines are the architect's and are in `STATUS.md` now:
  - one line per file on an F task's "waits" list below, the Java file and the Kotlin twin each;
  - the review sets `tests/fixtures/review/M4-T1a/`, `M4-T3a/`, `M4-T1c/`, `M4-T1d/`, `M4-T1e/`, `M4-T2a/`, `M4-T2b/`, `M4-T4a/`, `M4-T4b/` and `M4-T6/`;
  - each names the ten tasks of the M4 pipeline: **M4-T1b, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T4b, M4-T6, M4-T15a, M4-T15b**;
  - `tests/fixtures/review/M4/` names M4-R2 alone;
  - the lines of M4-F9's files and of the review sets `review/M4-T16b/`, `M4-T16c/` and `M4-T16d/` name the ten and **M4-T16e** (decision "M4-leaf"). M4-T16e's Done line activates them, and M4-T2a's activation leaves them.

  A part under such a path is judged once every task named has its line under "Done this milestone". M4-T2a's activation commit writes the last two of those lines (M4-T1c's and its own) and removes the waiting lines (M4-T2a, step 5). Write exactly the files of your list. A file that no list names, or another review set that needs to wait, is a question for the architect under "Needs a human", asked before the file's commit. Removing a line is open to every role; adding or changing one is not.
- **What M4 brings into the pipeline** (`plan/M4.md`; `docs/ir-spec.md` section 8 as M4-T1a writes it):
  - final classes with fields, with their constructors and instance methods;
  - immutable value classes and records used as values;
  - a `throw` of a fresh exception: the JDK's exception constructors, and application exception classes;
  - `ldc` of a String as an exception's message;
  - instance calls and their dispatch;
  - calls whose descriptors carry arrays, narrow values, `void` and class types.

  What the pipeline does with everything else is said in `docs/ir-spec.md` and `docs/ownership.md`, not here. A method is never lifted in part.
- **Reviewers.**
  - Each set goes in `tests/fixtures/review/<task>/` and declares what it reads.
  - A set takes at most 60 CPU-seconds in the gate, read at a quiet machine's load (M3-T13c). Slower checks go behind `run.sh --deep`.
  - A set of M4 programs waits under its line (above).
  - Some sets have a headered fixture that is judged at once, on a trusted branch. The builder-trusted step after the reviewer's writes that fixture's goldens, and the next round confirms them.
- **The test writer's reading.** The test writer works from `docs/`, the JVMS and the Java and Kotlin language specifications. It never reads:
  - `frontend/{ir,lift,structure,own,emit,kotlin}` or `lean/AchatesExec`;
  - `mutation/patches/**`;
  - the planted-fault and prototype files under `docs/notes/` that quote product code. `agents/test-writer.md` names all three since `473959a8` (decision "M4-decide", item 5).
- **No file read at build or at start-up** (decision "M4-T10e", item 4). Until M5's barrier, the keys hash no file that Lean reads while it builds (`include_str`, an elaborator's or a command's `IO`) and no file that a program reads when it starts (an initializer). No task adds such a read to `lean/` or to the emitter's output. A task that needs one stops and asks under "Needs a human".
- **Gate steps.** When you change or add a step, update the matching row of `docs/testing.md` §7 in the same commit. If a merge conflicts on neighbouring lines, keep both sides' steps.

| `scripts/gate.sh` step | Changed by |
|---|---|
| gate: `diff --profile quick, fixtures + generated` | M4-T10b (keys, selection; deferred to M5, decision "M4-T10e"), M4-T11d (the build settings in a unit's key), M4-T15b (instance methods, constructors, the monitor over footprints), M4-T5a (`m4` in the seed set) |
| gate: `conformance --profile quick` | M4-T10b (keys; deferred to M5), M4-T1f (M4's operations, D10's cases) |
| gate: `build of generated code` | M4-T14 (the library's objects built once), M4-T10b (keys; deferred to M5), M4-T11d (the lakefile's two settings; `plant`) |
| gate: `golden IR and Lean of the fixtures` | M4-T1d (every manifest golden, once, if the manifest's form changes). M4-T11b, closed with no change, rewrites none (decision "M4-decide") |
| gate: `determinism check` | M4-T10b (keys; deferred to M5) |
| gate: `review fixtures: <set>` | M4-T12 (the throttle deltas in a set's row) |
| gate: `evidence --all` | M4-T6 (`shared-vs-copied`, `static-write`, instance methods) |
| gate: the near-miss quick set (new) | M4-T5b |
| gate: the licenses of the public fixtures (new) | M4-T8a; the record of rule 3 and its check against the reviewed readings: M4-T8e |
| gate: `coverage rule (achates coverage)` | `[M4]` (written at M4-plan; M4-S2 adds the rules) |
| deep: `--prove-keys` | M4-T10b (a plant per kind of edge; deferred to M5) |
| deep: `generator at scale` | M4-T14 (the race), M4-T11c (low priority, resumable), M4-T11d (the build settings); run by M4-genrun1 and M4-genrun2 (decision "M4-decide") |
| deep: the near-miss suite (new) | M4-T5b |
| t0: `gradle test (tag fast)`, and gate: `gradle build` | M4-T17 (a `gate` tag: t0 leaves those tests out, the gate runs them; decision "M4-S2", item 8) |

## What differs from `plan/M4.md`

- **Task 1 splits six ways.**
  - T1a (builder-trusted) writes every M4 construct into `docs/ir-spec.md`, the calls of task 2 included. T1b brings `frontend/ir` to it on the same branch.
  - T1c is the lifter for objects.
  - T1d is the checker for objects: "fields and field nullness".
  - T1e is the runtime: exceptions (D11), and what objects need from it.
  - T1f (builder) is conformance, with D10's `putfield` case.
- **Task 2 splits:** T2a is the lifter for calls, and the activation. T2b is the checker for calls.
- **Task 3 splits** (the person's request): T3a writes the rules for objects and calls into `docs/ownership.md`, with no code, first. T3b writes the fixture names and evidence kinds of every rule, last.
- **Task 4 splits:** T4a is `docs/naming.md` for objects, doc only; T4b is the emitter and the bridge.
- **Task 5 splits:** T5a is the feature set `m4`; T5b is `--near-miss`.
- **Task 8 splits:** T8a is the licenses (the SPDX pin, the matcher, the gate check); T8b is the adapter.
- **Task 9 splits:** T9a is the mutants and the gate; T9b is the acceptance record.
- **Task 10 splits:** T10a is the listing program and its decision; T10b is the keys, `achates affected` and the mutant runner. Both are on branch `M4-T10`, and its reviewer step comes after T10b. **Deferred to M5 at M4-T10e, not merged** (decision "M4-T10e"; `plan/M5.md`, task 7).
- **New tasks 11 to 15:**
  - 11: the reducer of the generator step, in the person's order (11a the probe, 11b smaller emitted Lean, 11c idle slots at low priority; item 2 is decided at M4-S2). At M4-decide, 11b closed with no change and 11d is new: the two lakefile settings the probe found (decision "M4-decide");
  - 12: the throttle deltas in a set's row;
  - 13: `achates lean` compares the manifest's verdicts with the checker's;
  - 14: the unit build that raced the first build of `AchatesExec`;
  - 15: the value format (15a) and the harness (15b) for objects. No task of `plan/M4.md` names them, and no object can be run without them, as M3-T16 was for arrays.
- **New reviewer tasks:**
  - M4-R1 brings `review/M2-T2a`'s structurer to the product before calls change what the structurer reads ("Findings");
  - M4-R2 is `plan/M4.md`'s reviewer scope, the whole checker.
- **Test writer:** F1 splits into F1a and F1b, and F5 into F5a and F5b. F5 to F8 are new:
  - F5: the JVMS fixtures of the M4 groups, calls, overloads and catalog §2's M4 entries;
  - F6: tricky source with objects, and Kotlin's `step` forms;
  - F7: conformance cases;
  - F8: the constructs the reviewers asked for in M2 and M3 ("Findings").
- **Steps:** M4-S1 is the switch, as M3-S1 was. M4-S2 is the checkpoint, M4-S3 the hand-off.
- **The pipeline goes in back to front** (next section).
- **Task 16, leaf classes** (decision "M4-leaf"). The person answered M4-T3a's question: a class that is not final and that no analysed class extends is a type, under `closed_world`. The task splits five ways, and three more tasks come with it:
  - T16a: promise v2 (architect, with the two reviews and the person's approval);
  - T16b: the IR's class set;
  - T16c: `docs/ownership.md`;
  - T16d: the checker;
  - T16e: the activation of the leaf fixtures (triage);
  - F9: the leaf fixtures (test writer);
  - T7b: the scan (builder).

## The order of the pipeline: consumers first, the lifter last

Decision "M4-plan", items 2 and 3; evidence in `docs/notes/m4-plan.md`.

- **Why.** 51 active (fixture, compiler) pairs are refused today at a construct that M4 lifts. Of them, 31 are the test writer's and 20 are in reviewers' sets.
  - If the lifter merged before the checker, the emitter and the harness could take what it lifts, those pairs would pass through an interim verdict first. That is a consumer's refusal of a node it does not know yet, or an accepted method that `achates lean` cannot emit, as in M3's `Deferred`.
  - Each move rewrites goldens and headers, and needs a test-writer step, a reviewer step and a confirmation. M3 learnt this late (decisions "M3-integ" and "M3-T4b-done"). M4 designs it in.
- **So the consumers merge first.** These are:
  - `frontend/ir` (T1b);
  - the checker (T1d, then T2b);
  - the runtime (T1e);
  - the emitter and bridge (T4b, after T4a);
  - the value format, the harness and `achates evidence` (T15a, T15b, T6).

  Until the lifter lands, no active document holds a node they handle, so their merges change no active golden. The one exception is planned: T1d rewrites every manifest golden once, if T3a changes the manifest's form. (T11b, which would have rewritten every Lean golden once, closed with no change: decision "M4-decide".)

  Each is tested on hand-written IR documents and the builder's own Java programs. Each reviewer attacks with documents of its own, as M3-T3b's did.
- **Then the lifter merges, once.**
  - T1c (objects) is reviewed and approved on its own branch. It commits no golden and never merges alone.
  - T2a (calls) starts from T1c's approved state. Its steps write the changed goldens of the 51 pairs, with their headers derived again by the test writer and its sets brought over by the reviewer, all before round 1.
  - After round 1, its activation commit writes the Done lines of T1c and T2a. Those are the last two of the ten tasks that every waiting line names. The same commit carries the goldens and evidence results of every M4 fixture it activates. Round 2 confirms them.
  - `ops/finish M4-T2a` merges both lifter tasks.
- **Interim safety.**
  - T1b keeps every consumer compiling. A new node that a consumer does not handle yet ends its run with an error that names the task that handles it: never a verdict, never output.
  - No lifted document holds such a node until T2a reaches `main`.

## Summary

"Depends on" lists what must be merged before the task starts, unless it names a branch. "Merges after" lists what must be merged before its branch merges. "Not at the same time as" lists the tasks it should not run beside, besides those it depends on or that depend on it ("—": none). Every other pair can run at the same time; the four-container limit and "Order" decide what actually runs.

| Id | Tag | Role | Depends on | Merges after | Not at the same time as |
|---|---|---|---|---|---|
| M4-S1 | untrusted | triage | M4-plan | — | — |
| M4-T10a | untrusted | builder | — | with T10b (branch `M4-T10`). **Deferred to M5, not merged** (decision "M4-T10e") | — |
| M4-T10b | untrusted | builder (+ reviewer step) | T10a (same branch) | **Deferred to M5, not merged** (decision "M4-T10e") | — |
| M4-T14 | untrusted | builder | — | — | — |
| M4-T11a | untrusted | builder-trusted | — | — | — |
| M4-T11b | trusted | builder-trusted (+ reviewer step before round 1) | T11a | closed with no change, never started (decision "M4-decide") | — |
| M4-T11c | untrusted | builder | T14 (T11b closed) | — | — |
| M4-T11d | untrusted | builder | — | — | — |
| M4-T12 | untrusted | builder | — | — | — |
| M4-T13 | untrusted | builder | — | — | — |
| M4-R1 | untrusted | reviewer | — | — | — |
| M4-T17 | untrusted | builder | — | — | — |
| M4-T1a | trusted | builder-trusted | — | with T1b (branch `M4-T1a`) | — |
| M4-T1b | trusted | builder-trusted | T1a's spec commit (branch `M4-T1a`) | — | — |
| M4-T3a | trusted | builder-trusted | T1a's spec commit (read on branch `M4-T1a`) | T1a+T1b | — |
| M4-T1c | trusted | builder-trusted | T1a+T1b | never alone: reaches `main` with T2a | — |
| M4-T1d | trusted | builder-trusted | T3a, T1a+T1b | — | — |
| M4-T2b | trusted | builder-trusted | T1d | — | — |
| M4-T1e | trusted | builder-trusted | T1a+T1b | — (it was T10; decisions "M4-T10c" and "M4-T10e") | — |
| M4-T1f | untrusted | builder | T1e | — | — |
| M4-T4a | trusted | builder-trusted | T3a, T1a+T1b; T1e's names and T15a's values, read on their branches | T1e, T15a | — |
| M4-T4b | trusted | builder-trusted (+ reviewer step before round 1) | T4a, T1e, T1d, T15a | — (it was T10; decisions "M4-T10c" and "M4-T10e") | — |
| M4-T15a | untrusted | builder | T1a+T1b, T3a | — | — |
| M4-T15b | untrusted | builder | T15a | — | — |
| M4-T6 | untrusted | builder (+ reviewer step) | T15b | — | — |
| M4-T2a | trusted | builder-trusted (+ test-writer step, reviewer step) | T1c approved (the branch starts from it), R1, T16b | for the activation: T1b, T1d, T1e, T2b, T4b, T6, T15a, T15b, F1a, F1b, F3, F5a, F5b, F6, F8; takes T1c to `main` | — |
| M4-T5a | untrusted | builder | T2a | T16d | — |
| M4-T5b | untrusted | builder | T5a | — | — |
| M4-T7 | untrusted | builder | — | — | — |
| M4-T8a | untrusted | builder | — | — | — |
| M4-T8b | untrusted | builder | T8a | — | — |
| M4-T8c | untrusted | architect (+ reviewer step, then second-opinion step; round 2: the revision, then two quick checks one after the other; the person's approval on the branch) | T8b | — | the two reviews one after the other on the branch, and then the two quick checks; the second does not read the first |
| M4-T8d | untrusted | builder (+ reviewer step) | T8c (approved and merged) | — | the reviewer step after the builder's commit, on the branch (decision "M4-T8c", item 17). **Closed: rejected after three rounds** (decision "M4-T8e"); not merged |
| M4-T8e | untrusted | reviewer step 0, then builder, then reviewer step (`ops/finish -f builder`) | T8c, M4-replan8e | — | takes M4-T8d's place (decision "M4-T8e") |
| M4-T3b | trusted | builder-trusted | T2a, F1a, F1b, F3, F5a, F5b, F6, F8, F9, T16e | — | — |
| M4-R2 | untrusted (a fix on its branch: trusted, builder-trusted) | reviewer | T2a, T6, T16d | — | — |
| M4-F1a | untrusted | test-writer | T3a, T1a+T1b | — | — |
| M4-F1b | untrusted | test-writer | T3a, T1a+T1b | — | — |
| M4-F2 | untrusted | test-writer (+ triage step, reviewer step) | T8a, T8b, T8e, T2a, T16d | — | — |
| M4-F3 | untrusted | test-writer | T3a, T1a+T1b | — | — |
| M4-F4 | untrusted | test-writer step, then builder step, then reviewer step | T3a, T4a (test-writer step); T2b, T4b (builder step) | — | — |
| M4-F5a | untrusted | test-writer | T1a+T1b | — | — |
| M4-F5b | untrusted | test-writer | T1a+T1b, T3a, T4a | — | — |
| M4-F6 | untrusted | test-writer | T3a, T1a+T1b | — | — |
| M4-F7 | untrusted | test-writer | T1e | T1f | — |
| M4-F8 | untrusted | test-writer | — | — | — |
| M4-T16a | untrusted | architect (+ reviewer step, second-opinion step; round 2: the revision and two quick checks; the person's approval on the branch) | — | — | the two review steps beside each other, and then the two quick checks; neither reads the other |
| M4-T16b | trusted | builder-trusted | T1a+T1b | — | — |
| M4-T16c | trusted | builder-trusted | T16a, T16b, T3a | — | — |
| M4-T16d | trusted | builder-trusted | T16c, T2b | — | — |
| M4-F9 | untrusted | test-writer | T16c | — | — |
| M4-T16e | untrusted | triage (+ the reviewer's confirmation of the goldens) | T2a, T16d, F9 | — | — |
| M4-T7b | untrusted | builder | T16d | — | — |
| M4-S2 | — | architect | T3a, T1d, T1e (the reducer's item 2: M4-genrun1 ended; the continuation: the operator's loads, decision "M4-T10e"; done 2026-10-07, decision "M4-S2, continuation") | — | — |
| M4-T9a | untrusted | triage (reviewed if it writes a golden) | every task above but S2, the two generator runs, and T10a and T10b (deferred to M5, decision "M4-T10e"); F4's three steps, F2, R2 and T3b included | — | — |
| M4-T9b | untrusted | triage | T9a | — | — |
| M4-S3 | — | architect | T9b, R2, M4-genrun2 green | — | — |
| M4-genrun1 | untrusted | triage (the person's step) | T11d, T14, T11c | — | — |
| M4-genrun2 | untrusted | triage (the person's step) | T5a | — | — |

## Order

Four containers at most. Start a task when what it depends on is merged and a slot is free, the lowest number first. A review, a step on a branch and a merge gate take a slot too. The two long tracks are the lifter (T1a, T1b, T1c, T2a) and the emitter (T4a, T4b; T11b closed with no change): give them the first free slot.

1. **M4-S1** (triage) goes first, as M3-S1 did. Beside it, the three that start the rest:
   - **M4-T10a** (builder): first in M4's order (`plan/M4.md`, task 10), so that the runtime changes of T1e and T4b rerun only what reads them. Deferred to M5 at M4-T10e, not merged;
   - **M4-T1a** (builder-trusted): the text that the lifter, the checker and the test writer wait for;
   - **M4-T11a** (builder-trusted): the reducer's probe, small.
2. **M4-T14** (builder, small). It must be merged before any generator step at scale.
3. **M4-T1b** on M4-T1a's branch, after its spec commit. Then the review of both, then `ops/finish M4-T1a`.
4. **M4-T3a** (builder-trusted; review), from M4-T1a's spec commit. It merges after M4-T1a.
5. **M4-T10b** on M4-T10's branch. Then its reviewer step, then `ops/finish M4-T10`. **Deferred to M5 at M4-T10e:** round 6 does not run in M4, and `ops/finish M4-T10` is not run (decision "M4-T10e").
6. **M4-T11d** (builder, small) and **M4-T11c** (builder), beside each other: the generator step's build settings and its low priority. Then **M4-genrun1**, the person's step, once both are merged (M4-T14 is). M4-T11b is closed with no change (decision "M4-decide").
7. **M4-T1e** (builder-trusted; review). Merged; it did not wait for M4-T10 (decisions "M4-T10c" and "M4-T10e").
8. **M4-T1c** (builder-trusted; review). Once approved it stays on its branch: never `ops/finish M4-T1c`.
9. **M4-T1d** (builder-trusted; review), then **M4-T2b**.
10. **M4-T15a** (builder), then **M4-T15b**, then **M4-T6** (with its reviewer step).
11. **M4-T4a** (builder-trusted; review), once M4-T3a and M4-T1a are merged. It reads M4-T1e's names and M4-T15a's values on their branches, and merges after both. Then **M4-T4b** (reviewer step; review).
12. **The test writer**, one session at a time, in this order:
    - **F5a**, **F1a**, **F1b**, **F3**, **F6**, **F8**;
    - **F5b**, after M4-T4a;
    - **F7**, after M4-T1e; it merges after M4-T1f;
    - **F4**'s test-writer step, after M4-T3a and M4-T4a;
    - **F9**, after M4-T16c (item 19).

    A branch merges when its gate is green; its files wait under their lines. Every F branch with waiting files is merged before M4-T2a's activation.
13. **The small tasks**, whenever a slot is free:
    - **M4-R1**, before M4-T2a's step 1;
    - **M4-T12**, early: it puts the throttle reading in the loaded gates that four containers will give;
    - **M4-T13**;
    - **M4-T17** (new at M4-S2), early: every commit to `frontend/cli` meets t0's Gradle step;
    - **M4-T1f**, after M4-T1e;
    - **M4-T7**;
    - **M4-T8a**, then **M4-T8b**;
    - **M4-T8c** (architect; decision "M4-T8c"), then its reviewer step and its second-opinion step, one after the other on its branch; round 2 and its two quick checks, one after the other; then the person's approval and `ops/finish M4-T8c`; then **M4-T8d** (builder), then its reviewer step: rejected after three rounds (decision "M4-T8e");
    - then **M4-replan8e** (architect: decision "M4-T8e" to `main`), then **M4-T8e**: the reviewer's step 0, the builder, the reviewer step, `ops/finish -f builder M4-T8e`.
14. **M4-T2a**, on a branch from `M4-T1c`:
    - steps 1 to 4 and round 1, as soon as M4-T1c is approved and M4-R1 and M4-T16b are merged;
    - the activation (step 5), once everything it merges after is in;
    - round 2, then `ops/finish M4-T2a`, which merges M4-T1c too;
    - then `ops/merge M4-T1c`.
15. **M4-S2** (architect), as soon as M4-T3a, T1d and T10 are merged. It does not wait for the activation. Its reducer item waits for M4-genrun1 to end (a continuation, if it has not). Done after `ops/finish M4-T1e` (decision "M4-T10c"). Its continuation waits for no task, only for the operator's loads (decision "M4-T10e").
16. **After the activation:**
    - **M4-T5a**, then **M4-T5b**. M4-T5a merges after M4-T16d (decision "M4-leaf");
    - **M4-R2**, once M4-T16d is merged too;
    - **F4**'s builder step (after M4-T2b and M4-T4b; it may start before the activation), then its reviewer step;
    - **F2**, with its triage and reviewer steps (after M4-T8a, M4-T8b, M4-T8e and M4-T16d);
    - **M4-T16e** (item 19);
    - then **M4-T3b**, after M4-F9 and M4-T16e too.
17. **M4-genrun2**, the person's step, once M4-T5a is merged (decision "M4-decide", item 3). M4 closes only when it is green.
18. **M4-T9a**, then **M4-T9b**, then **M4-S3**.
19. **Task 16, leaf classes** (decision "M4-leaf"), beside the rest. Its sessions take slots like any other.
    - **M4-T16a** (architect) at once, once M4-leaf is merged. Its reviewer step and its second-opinion step run beside each other once the draft is committed. Round 2 (the person's "yes"): the revision, then the two quick checks beside each other. Then the person reads and approves on the branch, and `ops/finish M4-T16a`.
    - **M4-T16b** (builder-trusted; review) as soon as M4-T1a is merged. It must be merged before M4-T2a's step 1.
    - **M4-T16c** (builder-trusted; review) once M4-T16a, M4-T16b and M4-T3a are merged.
    - **M4-F9** (test writer) once M4-T16c is merged, in the test writer's order of item 12.
    - **M4-T16d** (builder-trusted; review) once M4-T16c and M4-T2b are merged. Then **M4-T7b** (builder).
    - **M4-T16e** (triage) once M4-T2a, M4-T16d and M4-F9 are merged. Its `ops/finish` runs the reviewer's confirmation of the goldens.

---

## M4-S1 · [untrusted] · triage — the switch

On a fresh branch from `main`, after `ops/finish M4-plan`.

**`STATUS.md`:**
- The token becomes `**Milestone:** M4`. The line says what the token now means, as M3-S1's did.
- "Tasks in progress" and "Done this milestone" lose every line. They hold M3's lines and M4-plan's. The **M3** line names the commit that still holds them (`git show <base>:STATUS.md`, `<base>` being `main` at the switch), as the M2 line does.
- "Last gate" and "Last deep run": keep the newest line of each, and remove the older ones; they are in that same commit.
- "Waiting fixtures" keeps every line M4-plan wrote.

**Then:**
- `make gate`, once. At M4 the coverage step reads `[M4]`, written at M4-plan. What it asks is listed as pending, exit 0. Some sets read the milestone (`M1-T2`, `M1-S1`, `M2-T6a`; `plan/M3-tasks.md`, M3-S1). If one of them, or any other step, fails, file it and stop: the switch waits for its fix.
- The table goes into a new `docs/runs/M4.md`.

No golden is missing or written. No part has `milestone: M4` yet, so the switch activates nothing.

Acceptance:
```
grep -q '^\*\*Milestone:\*\* M4' STATUS.md && bin/achates fixtures lint && bin/achates coverage && make gate
```

## M4-T10a · [untrusted] · builder — what a definition uses, from Lean's elaborated environment: the program

**Deferred to M5, not merged** (decision "M4-T10e", 2026-10-07). This text, and M4-T10b's, are M4-plan's. Rounds 5 and 6 are in `plan/M4-tasks.md` on branch `M4-T10`. `plan/M5.md` task 7 carries the design of decision "M4-T10d".

`plan/M4.md`, task 10, the first part, on branch `M4-T10`:
- **The program.** It is an executable of `lean/lakefile.toml`, outside `lean/AchatesExec`, and it may import `Lean`.
  - It reads the environment of a built module: `AchatesExec`, a generated package's root, or the conformance runner.
  - For each constant declared there it prints the constants it uses and a hash of what was elaborated. It also prints each declaration's source range, for T10b's mutant runner.
  - The form is fixed, sorted and line-based.
- **What compiled code reads.** Pick the source from a probe and record why in `docs/decisions.md`:
  - (a) the kernel's terms, with `@[csimp]` theorems and the compiler's attributes added as edges and hashes;
  - (b) the compiled code the environment keeps for each definition.

  Anything the program cannot place goes into every key.
- **The Java side.** A reader of the form, with tests, where T10b's keys will call it.
- **`docs/testing.md` §8** gives the command.

Acceptance:
```
the command of docs/testing.md §8, run on AchatesExec (the program's own run)
./gradlew :frontend:verify:test :frontend:affected:test --console=plain
make t0
```
No gate here: T10b runs it once for the branch.

## M4-T10b · [untrusted] · builder, then a reviewer step — keys and selection from the listing

**Deferred to M5, not merged** (decision "M4-T10e"; see M4-T10a).

`plan/M4.md`, task 10, the rest, on branch `M4-T10`, after T10a. The task's text is the plan's, and its parts are:
- **Keys.** The body of `achates.verify.RuntimeKey.of` is replaced.
  - The runtime part of a differential or conformance key becomes the hashes of the constants in its closure.
  - M3-T13d's whole package and whole runner may narrow to the method's own definitions and the operation's own entry.
  - The build of a package keeps the whole runtime in its key, unless the listing shows that a narrower part is enough. A narrower part is, for example, what the package's last elaboration used, plus every instance, notation, macro and attribute of the runtime.
  - A key that cannot be computed is a miss. A runtime that does not build, or a program that fails, makes every result a miss. `make deep` runs fresh.
  - A generated package's build settings stay in the key of every result that runs its binary (M4-T11d; decision "M4-decide", item 1). Whichever of the two branches merges second keeps them.
- **`achates affected`.** The selection comes from the listing, and the keys and the selection come from the same code again.
  - `LeanSource`, `RuntimeChange`, `LeanBlocks` and the runner's cut (`Affected.Runner`) go.
  - Say where `--since <rev>`'s listing comes from. With none, everything is selected.
  - M3-T2's 93 methods with escaped names are covered.
- **The mutant runner.** `RunCatalog.apply` finds a definition by its source range, or the decision says why not.
- **Proof.** `--prove-keys` gains a plant for each kind of edge:
  - a `csimp` theorem changed;
  - an instance added that a package's elaboration picks;
  - a compiler attribute added;
  - a definition reached only through a notation or a macro.

  `scripts/measure-changes.sh` measures M3-T13a's four changes again, against `docs/notes/budget5.md`. The program's cost in the gate goes in the Done line.
- **Reviewer step** (`docs/reviews/M4-T10.md`): a stale key hides a failure.
  - `tests/fixtures/review/M3-T13a/` stays its set. Every probe passes, with keys that are no longer the whole runtime.
  - The reviewer tries the edges above, and any other way that compiled code or a package's elaboration reads a declaration.

Acceptance (`plan/M4.md`, task 10):
```
the program's own run on AchatesExec
./gradlew :frontend:affected:test :frontend:diff:test :frontend:conformance:test --console=plain
bash scripts/gate.sh --self-test
bash scripts/gate.sh --prove-keys          # once
bin/achates affected --since main --list methods
make gate
```

## M4-T14 · [untrusted] · builder — the unit build that raced the first build of `AchatesExec`

`plan/M4.md`, "Carried from M3-S4"; decision "M3-close", item 2; `docs/notes/m3-close-lake-race.md`.
- **The change.** `LeanBuild.library` (`frontend/cli`) runs once per process, under its lock, before the first unit. It now also builds the library's object files (for example the `static.export` facet, or the modules' `c.o.export`), or else the first package is built alone. `scripts/build-generated.sh` gets the same change.
- **The test.** Two units are built at once against a copy of `lean/` with no `.lake`. Without the change the test should show the race, or the note says it could not.
- **Measure.** Record the time the change adds to a warm run.

No pin, fixture or budget is involved.

Acceptance:
```
./gradlew :frontend:cli:test --console=plain      # with the new test
bash scripts/build-generated.sh --self-test
make gate
```

## M4-T11a · [untrusted] · builder-trusted — the reducer's probe: smaller emitted Lean

`plan/M4.md`, "Carried from M3-S4", reducer item 1, "A probe first"; decision "M3-S4", item 4. No product file changes.
- **The chunk.** One chunk of M3's run, made again: `bin/achates diff --method all --profile quick --no-fixtures --generated 25 --gen-seed 20261005 --gen-chunk 25` writes the three packages of chunk `c0000` (javac, ECJ, kotlinc).
- **The forms.** In copies outside the product, rewrite `Funs.lean` into each candidate form, one at a time, and measure each:
  - explicit binds in place of `do`;
  - types written where inference runs now;
  - shorter names;
  - fewer repeated `_root_.` paths;
  - any other form that keeps the meaning.
- **What to measure** for each form: the elaboration with the profiler, the size of `Funs.c`, the time of `clang -O3`, and the CPU of the whole `lake build`.
- **The meaning is kept** when the unit's differential rows on the rewritten package equal those on the original. `AchatesProof`'s templates (D3) must still elaborate against the form.
- **Write** `docs/notes/lean-size-probe.md`: the table, the commands, and which forms M4-T11b should take.

Acceptance: `make t0`. The note's commands reproduce its table.

## M4-T11b · [trusted] · builder-trusted, with a reviewer step before round 1 — smaller emitted Lean

**Closed with no change, never started** (decision "M4-decide", item 2, 2026-10-05). M4-T11a's probe measured ten forms of `Funs.lean`, the text up to 29 % smaller, and none cut the Lean step by more than 5 % or the C step beyond the noise (`docs/notes/lean-size-probe.md`). That is the outcome named below for three rejections: the current form stays, and M4-T4a and M4-T4b go on in it. No Lean golden is rewritten. The lever the probe did find is M4-T11d's. The brief as M4-plan wrote it:

`plan/M4.md`, "Carried from M3-S4", reducer item 1, "Then the change". It goes before M4-T4a, so that the Lean goldens are written again once.
- **The text and the emitter.** `docs/naming.md` ("Generated code") and the emitter take the forms of M4-T11a's note.
- **Goldens.** Every Lean golden is written again in the same commit.
- **Checks.**
  - `AchatesProof`'s templates (D3) are checked against the form.
  - The fixpoint check of `scripts/build-generated.sh` passes.
  - `review/M3-D2spike` still finds only sealed operations among the names written.
- **Measure** the build CPU of M4-T11a's chunk before and after. Also measure the CPU per unit of the generator step's first units under the three compilers (`--generated 100`, as M3-genfast measured). Put both in the Done line and the note; M4-S2 reads them.
- **Reviewer step before round 1.** The re-emitters learn the new form from the text: `review/M3-T4a` (`Reemit3`), `review/M2-T6a` (`Reemit2`), `review/M1-S1` (`Reemit`) and `review/M2-T3b` (`Emit`). Any other set red for the change comes too.
- **Review** (`ops/finish`): the diff of the goldens, which keeps every meaning.

**If the review rejects it three times** (PLAN §11.8), the current form stays, M4-T4a and M4-T4b go on in it, and M4-S2 plans the reducer again.

Acceptance:
```
./gradlew :frontend:emit:test --console=plain
bin/achates fixtures golden
(cd lean && lake build AchatesProof)
make gate
AFFECTED=1 make deep        # every step but the generator at scale, which is the person's
```

## M4-T11c · [untrusted] · builder — the generator step in idle slots, at low priority

`plan/M4.md`, "Carried from M3-S4", reducer item 3; after item 1 in the person's order.
- **The step.** `tier_deep`'s generator step runs at low priority: `nice`, and `ionice` where the host has it. It can also run as a command of its own.
- **Resume.** It goes on from its memoized units under the same seed (`docs/notes/gen-step-heap.md`). `docs/testing.md` says how to stop it and start it again.
- **Not this task's.** When the step runs, and where: M4-genrun1 and M4-genrun2, a triage session in a container of 4 cores at low CPU weight (decision "M4-decide", item 3).
- **The record.** A run at a small count, stopped and resumed, shows the resume.

Acceptance:
```
bash scripts/gate.sh --self-test
make gate
```

## M4-T11d · [untrusted] · builder — the generated packages' two build settings

Decision "M4-decide", item 1: the person's yes to `-fno-inline-functions`, the architect's to `compiler.reuse = false`. Evidence: `docs/notes/lean-size-probe.md`, "What does cut the build" (together −22 % of a unit's `lake build`, the same differential rows).
- **The lakefile.** `LeanPackage.lakefile` (`frontend/cli`) writes `compiler.reuse = false` in `leanOptions`, beside `autoImplicit = false`, and `moreLeancArgs = ["-fno-inline-functions"]`, as the probe's scratch lakefile did. `docs/naming.md`, "The package", quotes the new text and names the decision.
- **Only the generated packages.** `lean/lakefile.toml` stays as it is, so `AchatesExec`, `AchatesProof` and the conformance runner build as before. No generated module and no Lean golden changes.
- **`scripts/build-generated.sh`.** `plant` writes a package shaped like a generated one, so its lakefile takes the same two settings. The self-test's stand-in lakefile (a script Lake) needs none. A package's key already hashes its lakefile (`pkg_key`): the self-test shows that a changed setting is a miss.
- **The keys.** A unit's differential key holds the hash of its modules and its manifest (`DiffUnits`, `Unit.leanHash`), not its lakefile. Put the settings in it (or the lakefile's text with the path of `lean/` replaced), so that no result built with the old settings is read as one built with the new. Do the same for any other key of a result that runs a generated package's binary, and list them in the note. `achates affected` already selects every generated program when `LeanPackage` changes: check that it still does.
- **The settings take effect.** Check this once, without a timing: `lake build -v` of one package that `achates lean` writes shows `-Dcompiler.reuse=false` on the `lean` line of `Funs` and `-fno-inline-functions` on its C compiler's line. The probe measured the gain, and M4-genrun1 measures the step.
- **Tests.** `LeanCommandTest`'s assertion of the `leanOptions` line follows the change. Add a test of the lakefile's text, and a test that a changed setting changes a unit's key.
- **`docs/testing.md`.** §8's key of a differential result names the settings. Change the §7 rows of `build of generated code` and `diff --profile quick` if their text changes.
- **The gate is cold once.** Every unit's key and every package's key moves, so the differential and the package builds all run fresh. A run that fails only over its budget, with every step that finished `ok`, counts (decision "M2-over-budget").
- **Not this task's:**
  - the emitter's module tests' scratch packages (`frontend/emit`, trusted);
  - the review sets' own lakefiles (`M3-S1`, `M3-D2spike`, `M3-T13a`, `M2-T3b`, `M1-T6`). None reads the product's lakefile, so none goes red.
- **Beside M4-T10.** M4-T10b rewrites the differential key (`Unit`, `Diff`) and changes `scripts/build-generated.sh`. Whichever branch merges second merges `main` first and keeps the settings in the keys. (M4-T10 is deferred to M5, decision "M4-T10e". M5's task 7 keeps the settings in its keys.)

No pin, fixture, golden or budget is involved.

Acceptance:
```
./gradlew :frontend:cli:test :frontend:diff:test --console=plain
bash scripts/build-generated.sh --self-test
make gate
```

## M4-T12 · [untrusted] · builder — the throttle deltas in a set's row

`plan/M4.md`, "Carried from M3-S4"; decision "M3-S4", item 5.
- **The change.** `scripts/gate.sh` reads `nr_throttled` and `throttled_usec` from the cgroup's `cpu.stat` before and after each review set's run, and prints the deltas in the set's row. Without the file, the row prints `-`.
- **Unchanged:** the cap, the checks, the factor and the budget.
- **Also:** the `docs/testing.md` §7 row, and a `--self-test` case with a stand-in `cpu.stat`.

Acceptance:
```
bash scripts/gate.sh --self-test
make gate
```

## M4-T13 · [untrusted] · builder — `achates lean` compares the manifest's verdicts with the checker's

`plan/M4.md`, "Carried from M3-S4"; decision "M3-S4", item 8.
- **The check.** `achates lean` compares every entry of `--manifest` with the checker's own entry for the same document, and refuses a difference: exit 2, nothing written. A test uses a hand-edited manifest.
- **The messages** (STATUS "Findings"): the count `(refused by the lifter)` names both sources or says `refused`, and `LeanCommand.java`'s `(from M2)` goes.
- **Not this task's:** the emitter's `--split-files` message and its assertion in `LeanCommandTest`. They go when M7 builds the feature (decision "M4-plan", item 5e).

Acceptance:
```
./gradlew :frontend:cli:test --console=plain
make gate
```

## M4-T17 · [untrusted] · builder — t0's Gradle step leaves the cli's slow tests to the gate

New at M4-S2 (decision "M4-S2", item 8; M4-t0cost's finding under "Findings"). The cli's fast tests are 80 CPU s, three of them 47, so t0's `gradle test (tag fast)` step breaks first on a commit to `frontend/cli` on a busy host.
- **A tag, `gate`.** A test tagged `gate` runs in the gate's `gradle build` step and in `make deep`, and not in t0's step. Every other test runs where it runs today.
  - Tag `GeneratedArraysTest`, `LeanBuildTest` and `RunCommandTest` of `frontend/cli`. Tag another test only if its class takes 5 s or more alone on a quiet host, and name each one with its time in the Done line.
  - The mechanism is yours: a filter that t0's step passes, or a task of its own that `JavaModulePlugin` registers. Whichever it is, t0's memo entry is never read as the gate's: a pass of t0 is no pass of the gate's step.
  - **Not `deep`.** That would take the tests out of the merge gate as well.
- **Unchanged:** every budget, the gate's steps and what they run, `deepTest`, and the fan-out of a change under `frontend/verify`.
- **Also:** `achates fixtures golden --root .` throws `IllegalArgumentException: 'other' is different type of Path` in `FixturesCommand.Golden`. Make the root absolute first, with a test.
- **`docs/testing.md`:** the t0 row of §7 says which tag it leaves out and that the gate runs those tests.
- **Measure, for the Done line:** the step's time in t0 before and after, on one commit that touches `frontend/cli`, and the gate's `gradle build` step on the same tree.

Acceptance:
```
./gradlew :frontend:cli:test --console=plain
bash scripts/gate.sh --self-test
make gate
```

## M4-R1 · [untrusted] · reviewer — `review/M2-T2a`'s structurer brought to the product

STATUS "Findings", first entry. Before M4-T2a changes what the structurer reads:
- `tests/fixtures/review/M2-T2a/tools/Structure.java` no longer skips a method refused at `invokestatic`;
- it calls `Lifter.liftDocument` where the product does, so a caller of an irreducible callee is judged;
- the set stays green and under the cap.

Acceptance:
```
bash tests/fixtures/review/M2-T2a/run.sh .
make gate
```

## M4-T1a · [trusted] · builder-trusted — `docs/ir-spec.md`: the M4 constructs

The first commit of branch `M4-T1a`, doc only. Every M4 construct, calls included, so that the lifter, the checker and the test writer start from one text.
- **Types** (section 1): `L<class>;` for the analysed classes; `this` as the leading parameter (V-SIG-1); `V` and class types in a callee's descriptor.
- **Nodes** (section 3, from section 8's reserved list):
  - the place `field`, the expression `new`, a `store` to a field, `throw`;
  - the non-static `call`, and how its dispatch is recorded;
  - calls whose descriptors carry arrays, narrow types, `void` and class types.
- **Meaning and order of effects** (sections 4 and 5):
  - field reads and writes;
  - `new` with its `<init>`: `Object.<init>` as no step, and default-initialised fields. `clinit_ok` covers `new` (decision "M3-T9d");
  - a `throw` of a fresh exception: the JDK exception constructors `()` and `(String)` (D11), and application exception classes;
  - how a store and a throw are ordered while handlers stay out.
- **Correspondence** (section 6, the L-rules):
  - `new`, and `dup`/`dup_x1` around a constructor;
  - `getfield` and `putfield`, with the narrowing on `putfield` (D10: `boolean` masked; `byte`, `short` and `char` under standing condition 1, decision "M3-T9c");
  - `invokespecial`, `invokevirtual`, `invokeinterface`;
  - `athrow`, and `ldc` of a String only as an exception constructor's argument;
  - `checkcast` (decision "M4-plan", item 5a);
  - `if_acmp<cond>`: decision "M3-T1c-nullcmp"'s sorting into a `nullcmp` or the identity case. The text says at which step the sorting is asked, and what becomes of the reasons of a method that has `a == b` beside other reasons;
  - the identity-hash calls, and monitors;
  - `getstatic` and `putstatic`: what M4 lifts so that PLAN §7's two statics codes can be reported (a `putstatic` outside `<clinit>`; a write through a path rooted in a static). Reads of statics wait for M5. Settle it with M4-T3a.
- **L19 widened:**
  - arrays, narrow values, `void` and class types in a callee's descriptor;
  - a `boolean`, `byte`, `short` or `char` argument is linked only where the IR shows it in range (decision "M4-plan", item 5b);
  - records' `invokedynamic` methods when called.
- **7.1, the closure:**
  - instance callees and every dispatch target;
  - class-hierarchy analysis reads the classes it needs from the class path. "Outside" means a class that Achates did not read, directly or not (decisions "M3-T9c" and "M3-T9d");
  - the platform's classes as the person answers, or (a) by default (decision "M4-plan", item 5c);
  - the `java.lang.Error` chain: an application exception class is accepted only if `Error` is not in its superclass chain, and a `throw` of any other class whose chain has it is refused (decision "M3-T9c").
- **Refusal** (sections 7 and 9): a lone surrogate in a `detail` (decision "M3-S2", item 10). A `detail` is a non-empty string of Unicode scalar values. When the copied string holds a lone surrogate, the method is refused with the same code, each unpaired code unit replaced by U+FFFD.
- **Validator** (section 10, a new 10c for M4) and **examples** (section 11, `m4-…`, one per construct).
- **Section 8:** what stays reserved (`static` places, M5; `nullable` and `unsigned`, M6).

The review is requested after M4-T1b, for the text and the code together (`docs/reviews/M4-T1a.md`). Its set `review/M4-T1a/` waits under its line.

## M4-T1b · [trusted] · builder-trusted — `frontend/ir` for the M4 constructs

On branch `M4-T1a`, after the spec commit:
- the records, reader, writer and validator for every M4 node;
- the canonical bytes of every existing document are unchanged: every IR golden stays equal;
- the examples of section 11 round-trip;
- every consumer (`frontend/{lift,structure,own,emit}`) compiles. A node that a consumer does not handle yet ends the consumer's run with an error naming the task that handles it, never a verdict and never output (decision "M4-plan", item 3).

Acceptance (with M4-T1a's):
```
./gradlew :frontend:ir:test --console=plain
bin/achates fixtures golden
make gate
AFFECTED=1 make deep
```
The review approved (M4-T1a's request covers both).

## M4-T3a · [trusted] · builder-trusted — `docs/ownership.md`: the rules for objects and calls, no code

The spec that the checker and the test writer are written from (PLAN §11.2). Start from M4-T1a's spec commit, and read it with `git show M4-T1a:docs/ir-spec.md` until that branch merges. This task merges after it. If M4-T1a's review changes a node, follow it before your own review.
- **Types (section 3).**
  - Immutable value classes: final, every field final and of a primitive or immutable type, recursively. Records qualify; calling their `equals`, `hashCode` or `toString` does not.
  - Final classes with mutable fields are owned, and their heap is a forest.
  - Everything else.
- **Bindings and the analysis (sections 4 and 5).**
  - Access paths through fields and `this`.
  - `reads` and `writes` as paths, with their spelling (line 227: "M4 makes both lists paths").
  - Constructors: the object being built is the result, never in `writes`, and its fields start default-initialised (`same-behavior.md` 3.4; `soundness.md` 3.3).
- **The rules (section 6), each with a name** (the `rule:` token):
  - the field forms of the borrowed-parameter and fresh-allocation rules;
  - call sites by summary: arguments whose paths may overlap are allowed only if the callee writes none of them. A callee's words are not the caller's (`plan/M4.md`, "Carried from M3-T9a");
  - summaries per strongly connected component, iterated to a fixpoint;
  - the nullness of fields: definitely non-null, meaning assigned a non-null value on every constructor path before any read, and never assigned `null` or a possibly-null value elsewhere;
  - identity, monitors and statics, and which component reports each (with M4-T1a);
  - dispatch: exact, by class-hierarchy analysis, or unresolved;
  - records;
  - a `throw` of a fresh exception and the `Error` chain;
  - the callee-models rule for instance callees and every dispatch target.
- **The manifest (section 8).**
  - `nonnull`, `unshared` and `disjoint` over reference parameters, `this` included; a constructor's receiver is not one.
  - Footprints take in the final classes with mutable fields. `nonnull(p)` covers fields, except those the IR marks `nullable`.
  - `closed_world` is listed exactly when a call of the activation is resolved by class-hierarchy analysis.
  - `clinit_ok` covers `new`.
  - `in_range` for a narrow argument at a call site, where the checker states it.
  - The order of `assumes`.
  - Only the words of `docs/promise/assumptions.md` section 2. A word the rules need and the file lacks goes under "Needs a human" (a promise change): never invent one.
- **Reasons (section 7)** and **what still waits (section 10)**: M5's statics and constants, and M6's nullable types.
- **Sections 11 and 12:** examples, and the choices a reviewer should attack.
- **`docs/fixture-format.md` 6.1** is a builder's file. If its table must change, the request names the row, and M4-T15b's builder makes the change.
- **Fixture names for every rule** are M4-T3b's.

Review before the merge (`docs/reviews/M4-T3a.md`): the test writer starts from this text. Its set `review/M4-T3a/` waits under its line.

Acceptance: `make t0`; `make gate`; the review approved.

## M4-T1c · [trusted] · builder-trusted — the lifter for objects

From `docs/ir-spec.md` as M4-T1a wrote it, on branch `M4-T1c`:
- **Types:** the type analysis with class types, and `this`.
- **Construction:** `new` with its `<init>`, which covers the class's own constructors, `this(...)` chaining and field initialisers. `Object.<init>` is no step.
- **Fields:** `getfield` and `putfield`, with D10's narrowing.
- **Values:** immutable value classes and records.
- **Exceptions:** a `throw` of a fresh exception (D11's constructors, application exception classes) and the `Error` chain; `ldc` of a String as such a constructor's argument.
- **`checkcast` and `if_acmp<cond>`** as the text sorts them.
- **The lone surrogate** in a refusal's `detail`.
- **The structurer**, where these reach it.
- **Module tests** over class files for each construct, under javac, ECJ and kotlinc. An assembler listing covers what no compiler writes.

**This branch commits no golden and never merges alone** (decision "M4-plan", item 2). M4-T2a starts from its approved state and takes it to `main`.
- So its gate is red where M3's goldens pin a refusal that this lifter removes (`docs/notes/m4-plan.md` section 1): the golden step, `evidence --all` and the sets that pin M3's refusals.
- The request lists each red check and pair. Anything else that is red is the builder's to fix.
- No `AFFECTED=1 make deep` here: M4-T2a runs it once over both.

**Review** (`docs/reviews/M4-T1c.md`):
- the lifter against the text, with the reviewer's own class files in `review/M4-T1c/` (they wait under its line);
- the hand-made class file with a lone surrogate of decision "M3-S2", item 10;
- the adversarial question: a class file whose model differs from the JVM, or a construct lifted where the text refuses it.

Acceptance:
```
./gradlew :frontend:lift:test :frontend:structure:test :frontend:lift:deepTest --console=plain
make gate          # red only where this section allows
```
The review approved.

## M4-T1d · [trusted] · builder-trusted — the checker for objects (`frontend/own`)

From `docs/ownership.md` as M4-T3a wrote it:
- the type classes;
- paths through fields and `this`;
- constructors;
- the nullness of fields;
- the codes the text gives the checker for identity, monitors and statics.

**The manifest** is as section 8 says.
- If its form changes (paths in `reads` and `writes`), every manifest golden is written again in this commit, with its verdicts unchanged. `frontend/emit`'s reader of the manifest follows in the same commit.
- No other golden changes. A change of a verdict is a stop: say why under "Findings".

**Tests.** Until M4-T2a, no lifted document holds a field, a `new` or `this`. So module tests over hand-written IR documents carry the work, for every rule, path and code of the text.

**Leaf classes come later** (decision "M4-leaf"). Build the type classes from M4-T3a's text, which takes final classes only. M4-T16d will widen the class condition of the value-class and owned-class rules to leaf classes. Keep that condition in one place, so that M4-T16d changes it there and nowhere else.

**Review** (`docs/reviews/M4-T1d.md`):
- the checker against `docs/ownership.md`;
- `plan/M4.md`'s question for this part: find a program that checker v2 accepts and that shares mutable state, on hand-written IR or with a lifter of the reviewer's own;
- the set `review/M4-T1d/` waits under its line.

Acceptance:
```
./gradlew :frontend:own:test :frontend:emit:test --console=plain
bin/achates fixtures golden
make gate
AFFECTED=1 make deep
```

## M4-T2b · [trusted] · builder-trusted — the checker for calls

From M4-T3a's text, after M4-T1d:
- **Summaries** per parameter path, computed bottom-up over the call graph's strongly connected components and iterated to a fixpoint.
- **Call sites** against the callee's summary: arguments whose paths may overlap are allowed only where the callee writes none of them.
- **Dispatch:** every target of a call resolved by class-hierarchy analysis is checked, and `closed_world` goes in `assumes`.
- **A callee's `assumes` against the caller's:** the call is shown to be described by the callee's model, or refused.
- **Also:** a narrow argument's `in_range`, where the text gives it to the checker; records' methods.
- **M2's and M3's static calls** are judged as before. No golden changes; a change is a stop to explain.
- **Module tests** over hand-written IR: chains, mutual recursion, a summary merge that keeps every write, a call with two targets.
- **Leaf classes come later** (decision "M4-leaf"). M4-T16d adds a second reason to list `closed_world`: an activation that can hold an object of a leaf class. Compute the word's trigger, and its closure over the callees, in one place, so that M4-T16d adds a case there.

**Review** as for M4-T1d, for calls (`docs/reviews/M4-T2b.md`, set `review/M4-T2b/`).

Acceptance:
```
./gradlew :frontend:own:test :frontend:emit:test --console=plain
bin/achates fixtures golden
make gate
AFFECTED=1 make deep
```

## M4-T1e · [trusted] · builder-trusted — `AchatesExec`: exceptions, and what objects need from the runtime

- **Exceptions.** The JDK exception classes and their constructors `()` and `(String)` (D11), and application exception values, in `JExn` or as `docs/naming.md` "Exceptions" plans for M4.
  - Only the class is part of the outcome (`same-behavior.md`). The text says how the message is dropped.
- **Other operations.** Any operation the generated code needs for objects beyond a structure and its fields. Neither a structure nor a field is an operation (decision "D2 sealed"; `plan/M4.md`, "Carried from M3-D2").
  - Each is a `sealed def` with its companions.
  - `AchatesProof.Sealed` covers the namespace it lives in.
- **`docs/naming.md`, "Runtime"**, for the names. M4-T4a edits "Generated code", and reads these names on this branch until it merges.
- **Conformance** comes with M4-T1f and M4-F7.

**Review** (`docs/reviews/M4-T1e.md`). The reviewer extends `review/M3-D2spike`'s sealed set to the new operations.

It merges after M4-T10, so that the change reruns only the results that read it. Superseded: it merged before M4-T10 (decision "M4-T10c", item 6), and M4-T10 is deferred to M5 (decision "M4-T10e").

Acceptance:
```
(cd lean && lake build AchatesExec AchatesProof)
make gate
AFFECTED=1 make deep
```

## M4-T1f · [untrusted] · builder — conformance for M4

- The runner and the case format for M4-T1e's operations, under its names.
- **D10's case** (decision "M3-T9c"):
  - a `putfield` of a `boolean`, `byte`, `short` and `char` field and the read back, against the model;
  - `bastore` into a `boolean[]` in a class file of version 49 or 50.
- **`docs/conformance-format.md`**, including the sentence in its section 3 on `multianewarray`: it says "in the model", or names the allocation limit (`plan/M4.md`, "Carried from M3-S4").
- The cases themselves are M4-F7's.

Acceptance:
```
./gradlew :frontend:conformance:test --console=plain
bin/achates conformance --check-cases
make gate
```

## M4-T4a · [trusted] · builder-trusted — `docs/naming.md`: objects in generated code (doc only)

**When** (decision "M4-decide", item 2): once M4-T3a and M4-T1a+T1b are merged. M4-T11b closed with no change, so the form is the current one. Two parts below read other tasks' texts: the exceptions read M4-T1e's names (`docs/naming.md`, "Runtime"), and the bridge reads M4-T15a's values (`docs/value-format.md`). Read them on their branches, with `git show`, until they merge. If neither has its text yet, write the rest first and those two parts last. M4-T4a merges after M4-T1e and M4-T15a. A name or a format that their reviews change, it follows before its own review.

In "Generated code", in the current form:
- **Classes:** a final class with mutable fields as a structure, an immutable value class as a value; their fields, and `boolean` fields.
  - *What makes a class one or the other* is the checker's type class (`docs/ownership.md` section 3), never the record's `kind` alone.
  - *Why* (decision "M4-leaf"): from M4-T16c on, a class of kind `class` that no analysed class extends is a type too. It is written exactly as a final class with the same fields is, so the text needs no change when that rule lands.
- **`C.new`:** how a constructor's model starts from the default-initialised object, and the layout of its result (the constructed object is the result, never in `writes`; `plan/M4.md`, "Carried from M3-T9a" and "Carried from M3-T9c").
- **Instance methods:** `this` first; the tuple returns that contain `this` when it is written.
- **Calls:** calls of instance methods and of dispatch targets. A class's own methods are functions of the generated package, never runtime operations ("Carried from M3-D2").
- **Exceptions:** a `throw`, with M4-T1e's names.
- **The overload suffix for every descriptor**: `V`, `B`, `S`, `C`, arrays and class types (`plan/M4.md`, "Carried from M3-S4"). `FunctionNames` and `LeanNames` follow in M4-T4b.
- **The bridge** for structures, from M4-T15a's values.

**Review** (`docs/reviews/M4-T4a.md`). As M3-T4a's did, it asks whether the text is enough to write the emitter. The set `review/M4-T4a/` waits under its line.

Acceptance: `make t0`; `make gate`; the review approved.

## M4-T4b · [trusted] · builder-trusted, with a reviewer step before round 1 — the emitter and bridge for objects

- **The emitter** for M4-T4a's text:
  - structures and values, `C.new`, instance methods, tuple returns containing `this`, `boolean` fields, exceptions;
  - only `ACCEPTED` methods are emitted;
  - every `_root_.Java.<name>` it writes is a sealed operation.
- **The bridge:** the generated bridge for structures and, where needed, `lean/AchatesExec/Bridge` for M4-T15a's object values.
- **No `kind` test** (decision "M4-leaf"). Nothing in the emitter or the bridge reads a record's `kind` to decide whether a class is a structure or a value: that is the checker's type class. A leaf class (M4-T16c) then needs no change here. A module test emits a hand-written document whose class has kind `class` and is otherwise final-shaped, under a manifest that accepts its methods.
- **The overload suffix** in `LeanNames` (`frontend/emit`) and `FunctionNames` (`frontend/own`), changed together under `OwnNamesAgreeTest`.
- **Module tests** over hand-written IR documents and manifests: section 11's M4 examples, and the generated bridge read back by `achates run`.
- **Goldens.** No golden of an active fixture changes, since none holds an M4 construct before M4-T2a. A golden that the suffix changes (a document now admitted) is named in the request.
- **Reviewer step before round 1**, this branch's update of the sets:
  - the re-emitters learn the object forms from the text, on this branch's hand-written documents: `review/M3-T4a` (`Reemit3`), `review/M2-T6a` (`Reemit2`), `review/M1-S1` (`Reemit`) and `review/M2-T3b` (`Emit`);
  - `review/M3-D2spike` compares the names the emitter writes for objects with the sealed set (`plan/M4.md`, "Carried from M3-D2");
  - the sets run on the real goldens at M4-T2a's activation.

It merges after M4-T10, since it changes the runtime's bridge. Superseded: no longer (decision "M4-T10c", item 6); M4-T10 is deferred to M5 (decision "M4-T10e").

Acceptance:
```
./gradlew :frontend:emit:test :frontend:own:test --console=plain
bin/achates fixtures golden
make gate
AFFECTED=1 make deep
```

## M4-T15a · [untrusted] · builder — the value format for objects

`docs/value-format.md` and the Java codec (`frontend/value`):
- objects of the analysed classes: structures and value classes, by field name as the class declares them, nested objects, arrays in fields;
- a written object's `post`, and a constructor's result;
- `null` where the text allows it;
- an object of a class of kind `class` is coded as one of kind `final` with the same fields (decision "M4-leaf": a leaf class is a type from M4-T16c on).

Tests round-trip each. As M3-T16a did for arrays.

Acceptance:
```
./gradlew :frontend:value:test --console=plain
make gate
```

## M4-T15b · [untrusted] · builder — the harness for objects

- **The input builder** of `docs/fixture-format.md` 9.1 (`plan/M4.md`, "Carried from M3-T9a"):
  - the `gen(int seed)` hook first, then the default builder for objects: fields not null at any depth, every object distinct, depth 3;
  - every object it makes is of the declared class itself, never of a subclass. That is how the runs meet `closed_world` for a leaf class (decision "M4-leaf");
  - **the rule for a `gen` hook** (promise v2: `assumptions.md` section 5 and `soundness.md` section 7, as round 2 of M4-T16a wrote them; the reviewers' F2 and S5). 9.1 says that a hook returns an object whose class is the declared class itself, and that each object reachable from it through a field is of that field's declared class itself. The harness checks both with `getClass()` before the call; an input that fails the check is a fixture error, never run. The value format writes no class, so this check is what keeps an object of a subclass out of a run: an anonymous class or a hidden class that a hook made, say. Tests: a hook that returns an anonymous subclass, one that puts one in a field, and one that defines a hidden class;
  - an input that cannot satisfy the manifest's words is not run.
- **`achates jvm-run` and `achates diff`** for instance methods and constructors:
  - the JVM side calls the method on a receiver, or calls the constructor;
  - the model side's result is read as M4-T15a's values;
  - `DiffUnits` shapes cover objects.
- **The heap-shape monitor over footprints.**
  - Final classes with mutable fields are owned. Objects of immutable value classes may be shared (`same-behavior.md` 3.1, item 4).
  - A monitor that flags such sharing is stricter than the promise: a false alarm to fix ("Carried from M3-T9a").
  - Which objects are owned comes from the checker's type classes, never from `kind` alone. From M4-T16c on, a leaf class with mutable fields is owned too, and a monitor that misses it is weaker than the promise (decision "M4-leaf").
- **Check (5), at a call, for the evidence of `ALIAS_ARGS`** (decision "M4-S2", item 6; M4-F1a's finding). Today's 6.1 row cannot be met: the sharing is made inside the judged method and is over when it returns. This task builds the check in `HeapMonitor` (`frontend/jvmrun`), as an entry and a return that a caller opens and closes for one call. M4-T6 calls it from `achates evidence` at each call.
  - *The check.* At the entry of each call that an activation of the judged method makes to a method of the fixture's classes (in its body or in a callee's, recursive calls included), take the objects reachable from each reference argument, the receiver included. Leave out the objects of value classes, as a footprint does.
  - *The overlap.* The objects reachable from two or more of the call's arguments.
  - *The violation.* At the call's return, an object of the overlap whose own fields or elements differ from their values at the entry (primitives by value, references by identity). It is attributed to the activation.
  - *Only for evidence.* The differential's monitor of an accepted method does not run it: an accepted method may pass overlapping arguments to a callee that writes none of the places (`docs/ownership.md`, `call-sites`). PLAN §9.2's check 3 keeps its four checks.
  - *Tests,* over programs of your own:
    - one object passed twice to a callee that writes it (a violation), and to one that only reads it (none);
    - the write in a callee's callee (a violation);
    - an object and its array field passed together, the callee writing the array (a violation) or only a scalar field of the object (none);
    - two distinct objects (none).
- **Class records through the cli** (decision "M4-S2", item 7; M4-T1b's finding; `docs/notes/ir-spec-m4.md` section 8). `IrRewrites` (both places) and `PackagePlan` keep a document's `classes`. Today they build `new Ir.Document(methods)`, so a document with class types fails V-CLS-2 and V-TYP-1 after the cli rewrites it. A test with a document that has class records, through each of the three.
- **`docs/fixture-format.md`:**
  - 9.1's sentence on `this`: the constructed object is the result, never in `writes` ("Carried from M3-T9c");
  - any 6.1 row that M4-T3a's request names;
  - 6.1's row of `ALIAS_ARGS`: "sharing: check (5), at a call"; and 6.2's sentence on `monitor`, which says `ALIAS_ARGS` is shown by check (1), says check (5) (decision "M4-S2", item 6). The kind stays `monitor`.
- **`docs/testing.md`** §2.2 and §7.
- **Tests** over Java programs of the builder's own, for each monitor rule and each input shape. The model side is first exercised at M4-T2a's activation.

Acceptance:
```
./gradlew :frontend:jvmrun:test :frontend:diff:test :frontend:cli:test --console=plain
make gate
```

## M4-T6 · [untrusted] · builder, then a reviewer step — `achates evidence`: `shared-vs-copied`, `static-write`, instance methods

- **`shared-vs-copied`:** the witness gives different results when the same object is passed twice and when it is passed with a deep copy (PLAN §9.4).
- **`static-write`:** a static field's value differs before and after the witness call.
- **`diff+monitor`** for instance methods and constructors: the `PENDING` of `EvidenceJudge` goes. A monitor witness may be an instance method.
- **`ALIAS_ARGS`** is judged by M4-T15b's check (5), at a call (decision "M4-S2", item 6).
  - `Weave` also wraps the methods of the fixture's classes that an activation of a judged method calls, and `Probe` opens and closes the check around each such call while the activation runs.
  - `SharingChecks` gives the code check (5), and `docs/notes/evidence.md` says so.
  - The 12 `ALIAS_ARGS` parts of M4-F1a's files are its first users, at the activation.
- **`docs/fixture-format.md`** sections 6 and 8, as the modes need.
- **Reviewer step** (`docs/reviews/M4-T6.md`): each mode against PLAN §9.4 and the format. The set `review/M4-T6/` waits under its line.

Acceptance:
```
./gradlew :frontend:evidence:test :frontend:cli:test --console=plain
bin/achates evidence --all
make gate
```

## M4-T2a · [trusted] · builder-trusted, then a test-writer step and a reviewer step — the lifter for calls; the activation

**The branch** (decision "M4-plan", item 2).
- It starts from `M4-T1c` at the commit its review approved (`ops/agent -b M4-T1c`).
- `ops/finish M4-T2a` merges both tasks. `ops/finish M4-T1c` is never run.
- Afterwards, `ops/merge M4-T1c` finds nothing that `main` lacks, and removes its worktree.

**Step 1 (builder-trusted).**
1. The first commit is `git merge main`. `M4-T1c` holds no golden, so nothing should conflict. A conflict is a stop: run `git merge --abort`, then write under "Needs a human".
2. The lifter for calls, from `docs/ir-spec.md`:
   - `invokevirtual`, `invokespecial` (other than `<init>`, which M4-T1c lifts) and `invokeinterface`;
   - dispatch: exact, or by class-hierarchy analysis over the classes read from the class path, recorded as the text says; otherwise as the text says;
   - L19 widened, with narrow arguments linked only where the IR shows them in range;
   - 7.1's closure over instance callees and dispatch targets, the platform's classes as the text says;
   - the identity-hash calls, and records' `invokedynamic` methods;
   - **rule 4 of the class set** (`docs/ir-spec.md` 2.6, from M4-T16b; decision "M4-leaf"). The document holds each analysed class whose `super` is a member that is an object class of kind `class`. "Analysed" means the same classes as the class-hierarchy analysis above reads, from the same index. The index holds every class file of the run's class path other than the platform's, and is built in every run, whatever the entries and the closure (promise v2, `assumptions.md` section 1; M4-T16b's text). A class file that it cannot read is the failure that M4-T16b's text names;
   - **the two refusals for a class that cannot be written** (`docs/ir-spec.md` 2.6 and L34, from M4-T16b; decision "M4-T16a", item 5). A member that such a class extends is taken as one that cannot be written, and a call whose selections read such a class is `UNRESOLVED_DISPATCH`. The class is still read, by class-hierarchy analysis and the search for subclasses: the promise counts it as an analysed class;
   - **an exception class whose name the value format cannot spell** (decision "M4-S2", item 13; the reviewer's point 4 of `docs/reviews/M4-T1e.md`). `docs/value-format.md` section 7 spells a thrown class in ASCII only, and `Bridge.isClassName` reads the same set, so a throw of `p.Ä` is `bad-class-name` on both sides: never a pass, but never a check either. Say in 2.6 that such a class is not modeled, so its `new` is refused as an analysed class that is not modeled is (L35), and lift it so;
   - module tests over class files for each. For rule 4, cover a subclass that is a nested class, an anonymous class, a Kotlin object expression, a class in another root of the class path, a subclass that no entry's closure reaches in a run whose entry has no virtual call, a chain through a class that is not on the class path, a class file that cannot be read (the failure), and a subclass whose name the IR cannot write (an ASM-written class whose name holds `#`, say). For L34, an override in a class whose name the IR cannot write.
3. `bin/achates fixtures build --out build/fixtures`, then `bin/achates fixtures golden --update`. Read the diff.
   - What may change: the goldens of active parts that the M4 lifter (M4-T1c and this task) lifts further than M3's did. That is about 51 pairs (`docs/notes/m4-plan.md`, section 1), and no other.
   - List each changed pair in `docs/notes/lift-m4-calls.md`, with the construct that changed it.
   - Anything else is a stop.
4. `make t0`; commit.

**Step 2 (test-writer).**
- For each changed pair whose file is under `tests/fixtures/{java,kotlin}`, derive the part's header again from `docs/ir-spec.md`, `docs/ownership.md`, `docs/naming.md` and the JVMS, never from the tool.
- Step 1's list names the part and the construct, not the header. The expected cases include:
  - `CallStatic`'s `callPick` ("Carried from M3-plan");
  - `PitNullFirst` ("Carried from M3-T1c");
  - `ArrLength` and `ArrNested` ("Carried from M3-S2");
  - `KtStep` ("Carried from M2-plan").
- Mark the catalog. A header that stands against the tool is a finding under "Findings" for builder-trusted on this branch. No golden.

**Step 3 (reviewer).**
- Bring every set that pins an M3 refusal of an M4 construct to the M4 text: its headers derived again, and its tools that re-derive M3's lifter taught the M4 constructs, or the part skipped with a reason in the set's README.
- From step 1's list: `review/M1-S1`, `M1-T1a`, `M2-T1a`, `M2-T1e`, `M2-T2b`, `M3-T1a` and `M3-T1c`. `M3-T1a` includes the kotlinc package of `Intrinsics`, with the platform's method of decision "M3-S4" item 6. Also any other set that is red for the change.
- Write this task's set, `review/M4-T2a/`, which waits under its line.

**Step 4 (builder-trusted).**
- Fix every finding of steps 2 and 3.
- Run `bin/achates evidence --update` with the changed fixtures named, never `--all --update`. Read each result.
- Run `make gate` once. Any red is a stop, except a set of M4 programs that waits.
- Request round 1 in `docs/reviews/M4-T2a.md`, giving:
  - the range `<step 1's merge>..M4-T2a`;
  - the changed goldens and results: `git diff <merge> -- tests/fixtures/expected/`;
  - the lists of steps 2 and 3;
  - the gate's table;
  - for the reviewer, rule 4 of the class set (decision "M4-leaf"). A subclass that the document misses makes the checker take as a leaf a class that is not one. From M4-T16d on, that is an accepted method with a wrong model, and `closed_world` does not exclude it.

  M4-T1c's own commits are approved and are not reviewed again.

**Step 5 (builder-trusted): the activation commit.** It comes after round 1 is approved, and once these are merged: M4-T1b, T1d, T1e, T2b, T4b, T6, T15a, T15b (M4-T11b closed with no change), and the test writer's F1a, F1b, F3, F5a, F5b, F6 and F8. In order:
1. **Merge `main`** if `git merge-tree --write-tree HEAD main` shows no conflict, then `make t0` and commit. Otherwise do not merge: say so in `STATUS.md` and go on, and `ops/merge` brings `main` in.
2. **`STATUS.md`, in the working tree:**
   - the Done lines of M4-T1c and M4-T2a;
   - every waiting line whose tasks are exactly the ten removed. The section's heading and first comment stay. So do the line of `review/M4/` and the lines that also name M4-T16e: M4-F9's files and the review sets of M4-T16b, T16c and T16d, which M4-T16e activates (decision "M4-leaf").
3. **Write the goldens and results:** `bin/achates fixtures build --out build/fixtures`; `bin/achates fixtures golden --update`; `bin/achates evidence --all --update`.
4. **Check them:**
   - `git status --porcelain -- tests/fixtures/expected/` lists only new files;
   - each newly active (fixture, compiler) pair has its IR, manifest, Lean modules and evidence result;
   - `bin/achates fixtures golden` is ok, and `bin/achates evidence --all` exits 0;
   - `bin/achates fixtures lint` shows no waiting part outside `review/M4/` and the paths whose lines name M4-T16e;
   - read the diff.
5. **`make gate` once**, in the foreground.
   - It may be red only in a reviewer's set whose failing check pins the waiting state itself: a count of waiting parts, a path expected to wait, or a fixture expected to have no golden. The request names each.
   - If it fails only over its budget, run each cancelled step once, alone. That is not a second gate.
6. **`AFFECTED=1 make deep` once:** the lifter's and structurer's deep tests, `conformance --profile deep --affected` and `diff --profile deep --affected`. The generator step is the person's.
7. **Commit** as `M4: lift: Done lines of M4-T1c and M4-T2a; the goldens and evidence results of the fixtures they activate; the waiting lines removed`.
8. **Request round 2:** make the first line of the review file `status: requested (round 2)`, and add a section with the range, the counts of check 4, the gate's table and the deep run's.

**A stop**, at any step: evidence, the differential, a set or a golden fails on a newly active fixture, or a list shows a change that its step does not allow. Then nothing of the step is committed. Restore the tree, and write each failure under "Findings" with its owner:
- **A header in `tests/fixtures/{java,kotlin}`** that the manifest or the JVM contradicts: a test-writer step on this branch derives it again from the docs. If the header stands, the trusted component is wrong: builder-trusted fixes it on this branch, in any trusted module.
- **A reviewer's file:** a reviewer step on this branch.
- **A mismatch, or `not modeled`, on a header that stands:**
  - in a trusted module: builder-trusted, on this branch;
  - in the harness, the codec or `achates evidence`: a builder step on this branch.
- **A fixture whose evidence cannot be had:** PLAN §11.8 applies. The test writer drops it, with a note in `CATALOG.md`.

Then the step again. M4-T2a does not merge without its lines; if the findings do not close, the architect decides again.

**Round 2** is about the activation commit and any fix since round 1. The reviewer confirms that:
- the commit adds files and changes no golden or result that existed;
- the names and counts match the newly active pairs;
- the goldens are the approved code's output: the golden and determinism steps say so, and so does every set that derives goldens on its own, run on the new ones;
- each evidence result follows its header;
- any set that was allowed to be red is brought to the active state.

A rejection goes to builder-trusted as a fix round, and PLAN §11.8 counts it.

Acceptance:
```
./gradlew :frontend:lift:test :frontend:structure:test --console=plain
bin/achates fixtures golden && bin/achates evidence --all && bin/achates fixtures lint
make gate
AFFECTED=1 make deep
```

## M4-T5a · [untrusted] · builder — the generator: objects and calls (`m4`)

`plan/M4.md`, task 5:
- **What it generates:** final classes with fields, constructors, instance methods, instance and static calls (with arrays, narrow values and `void`), and value classes, in Java and Kotlin. The histogram has no zero bins for these features.
- **Leaf classes** (decision "M4-leaf"). A share of the generated classes is not final (Java without `final`, Kotlin `open class`, with `open` methods), and no generated class extends them. They are a feature of the histogram, with no zero bin.
  - *The merge.* M4-T5a merges after M4-T16d, the checker that accepts them, so that the scan test holds and M4-genrun2 exercises them. It may start before.
  - *The bound.* The share is bounded so that the run time of `m4` stays as M4-genrun2 plans it.
- **Bounded as `m3` is,** from the first commit (`plan/M4.md`, "Carried from M3-S4"; decision "M3-T8b"): every method calls `MethodSize`, under the same test. `m2` stays unbounded.
- **Where `m4` is used.** The gate's seed set and `diff --generated` take `m4`; record the decision. The default of `achates gen` stays `m2`, which `review/M3-T4a` reads.
- **The scan test:** every `m4` method is accepted under the three compilers.

Acceptance:
```
bin/achates gen --seed 1 --count 50 --features m4 --lang both --out /tmp/gen-m4     # no zero bins
bin/achates diff --method all --no-fixtures --profile quick --generated 50           # 0 mismatches
./gradlew :generator:test --console=plain
make gate
```

## M4-T5b · [untrusted] · builder — `--near-miss`

`plan/M4.md`, task 5, and PLAN §9.3.
- **The mode.** `achates gen --near-miss` takes a valid `m4` program, breaks exactly one ownership rule, and records the intended code from `docs/ownership.md`'s table. The rules it breaks include the leaf rule of `docs/ownership.md` section 3: a generated subclass of a leaf class (decision "M4-leaf").
- **The quick set** is a new gate step: extract and check only, no Lean. Every program is rejected with its intended code and no other ("Done when").
- **Its cost** goes in the Done line. It fits the gate's budget as the budget is.
- **The deep near-miss suite** in `tier_deep`, with a fresh seed.
- **Docs:** `docs/generator.md`, and `docs/testing.md` §7.

Acceptance:
```
bin/achates gen --near-miss --seed 1 --count 50 --features m4 --out /tmp/nm
./gradlew :generator:test :frontend:cli:test --console=plain
make gate
```

## M4-T7 · [untrusted] · builder — `achates scan`

PLAN §6.5, `plan/M4.md` task 7:
- **What it does:** analyze only, over a class path (extract with the closure, then check; no Lean), with `--entry` or `--all`.
- **The report:** per-method verdict, reason codes and source lines; the reason-code histogram; a near-miss list, whose definition goes in the docs; hazard flags.
- **Formats:** Markdown (`--report`) and JSON (`--json`). The JSON is documented, and `achates coverage` can read it, with a test ("Done when").
- **`closed_world`:** a scan whose filter leaves out a class that overrides a target lists it (`plan/M4.md`, "Carried from M3-T9c").

It needs nothing of M4 to start. Its report gets richer as the pipeline lands.

Acceptance:
```
bin/achates fixtures build --out build/fixtures
bin/achates scan --classpath build/fixtures --all --report /tmp/scan.md --json /tmp/scan.json
./gradlew :frontend:cli:test --console=plain
make gate
```

## M4-T7b · [untrusted] · builder — `achates scan`: `closed_world` for leaf classes

Decision "M4-leaf". After M4-T16d is merged.
- **What changed at promise v2** (round 2 of M4-T16a; `assumptions.md` section 1, "Analysed classes"). From M4 every class of a unit is an analysed class, whatever the scan's entries: the lifter's class-hierarchy analysis and its search for subclasses read them all. So no class of the unit can make a class look like a leaf class, or leave a `cha` target overridden, while the lifter follows its text. A class outside is one that the program's JVM gets from elsewhere: another jar, a mock, a proxy, a hidden class.
- **What it adds:** the report's `closed_world` part gets two lists.
  - *What code outside must not do.* For each accepted entry whose manifest lists `closed_world`: the leaf classes that its activation names, and its `cha` targets. A class from outside the unit that extends one of those classes, or overrides one of those targets, puts the runs that meet its objects outside A.
  - *A cross-check of the lifter.* Each class of the unit that extends, directly or not, a leaf class of an accepted entry's document, or overrides one of its `cha` targets. When the lifter follows the text this list is empty. A line in it is a finding against the lifter (`STATUS.md`, "Findings"), not a result of the scan.
- **Where the facts come from.** Which classes are leaf classes is read from the document: the records of kind `class` that no record names as `super` (`docs/ir-spec.md` 2.6, rule 4), and the type classes that the checker reports. The classes of the unit are read from its class files, as the overriders of `docs/scan.md` section 7 are now.
- **`docs/scan.md` section 7:** its sentence "A scan that leaves a class out (an `--entry` scan does: …)" goes, since an `--entry` scan reads every class of the unit too, and the overrider list becomes the cross-check. Say what the two lists mean.
- **Tests:** class files with a leaf class and no subclass (in the first list); a leaf class with a subclass in the unit (no leaf class, the entry refused, in no list); a document with a subclass's record left out, given to the cross-check (in the second list).

Acceptance:
```
./gradlew :frontend:scan:test :frontend:cli:test --console=plain
make gate
```

## M4-T8a · [untrusted] · builder — the licenses of public programs

`plan/M4.md`, "Carried from M3-T9c"; `docs/promise/licenses.md` sections 2 and 3.
- **The pin.** Before the first copy, pin the version of the SPDX License List in `versions.toml`, with a decision entry.
- **The texts.** Keep the allowlist's license texts at that version.
- **The matcher.** It matches a license file's text under the SPDX License List Matching Guidelines, mechanically. Where it does not decide, the program is skipped.
- **The gate check.** Every `tests/fixtures/public/<set>/<OrigClass>/` holds a license file and a `SOURCE.md` whose SPDX identifier is on the allowlist.

Acceptance:
```
./gradlew test --console=plain        # the matcher's tests: exact text, the variations the guidelines allow, a text that must not match
bash scripts/gate.sh --self-test      # the new check, on a stand-in tree
make gate
```

## M4-T8b · [untrusted] · builder — the public-program adapter

`plan/M4.md`, task 8; PLAN §9.3.
- **What it adapts.** An SV-COMP style `main` with assertions and nondeterministic inputs becomes a method with parameters. The doc says how an assertion's failure shows.
- **What it keeps.** The LICENSE files. It uses M4-T8a's matcher before any copy.
- **The source.** Pin the source (the sv-benchmarks commit) in `versions.toml`, with a decision entry.
- **The output** is `tests/fixtures/public/<set>/<OrigClass>/` with a `SOURCE.md`, which the test writer commits (M4-F2).
- **Docs:** `docs/fixture-format.md`.

Acceptance:
```
./gradlew test --console=plain        # the adapter's tests, over a few programs
make gate
```

## M4-T8c · [untrusted] · architect, then a reviewer step and a second-opinion step, round 2 and its two quick checks, then the person's approval — promise v3: `licenses.md` rule 3

The person's answer (b) of 2026-10-05 (about 18:40) to M4-T8b's "Needs a human" entry (decision "M4-T8b", item 6): on the pinned commit, rule 3 skipped every program of SV-Benchmarks for one sentence of the root README. On its own branch, as M4-T16a was. Decision "M4-T8c".
- **The change** (`docs/promise/licenses.md`, rule 3). A README, `COPYRIGHT` or `NOTICE` text contradicts only where it states a license for the files being copied: by naming them, a directory that holds them, or the whole tree or project ("this project is licensed under X" still contradicts). A statement about an unnamed part of the tree ("most of the programs are under … such as Apache 2.0 or GPL") states no license for these files and does not contradict. The headers, the package metadata and every other rule stay as they are.
- **The opening line:** **Version 3**, true before and after the approval, as v2's lines are.
- **The check against M4-T8b's data** (`docs/licenses.md` section 4, `docs/notes/adapter-svcomp.md`): `jpf-regression`'s 104 Apache-2.0 programs pass; `jbmc-regression` and `algorithms` stay skipped for their own reasons; what a GPL program in a mixed tree meets under rules 1 to 3.
- **For the person:** `docs/notes/promise-v3-summary.md`: each changed sentence, old and new, and why; what newly passes and what still fails.
- **The reviews,** one after the other on this branch once the draft is committed: the reviewer step writes `docs/reviews/promise-v3.md`; then the second-opinion step (`promise-second-opinion`) writes `docs/reviews/promise-v3-second.md` and does not open `promise-v3.md`. Each starts from `git diff main...HEAD -- docs/promise/` and the promise-package section of its role prompt (`ops/merge` asks for both files on the branch).
- **The approval** is the person's alone, on the branch, after both reviews (the lines in "Commands"). A revision is this task's round 2 on the same branch, with both reviews again (`promise-v3-r2.md`, `promise-v3-second-r2.md`). Then `ops/finish M4-T8c`.
- **What follows:** M4-T8d.
- **Round 2** (the person's "yes" of 2026-10-05, about 20:00, after both round-1 reviews: `docs/reviews/promise-v3.md`, F1 to F5; `docs/reviews/promise-v3-second.md`, S1 to S6, and O1 and O2 outside the diff). The architect answers every finding in `licenses.md`, with no loosening; a case that stays unclear is a skip as unclear, never a copy. Each answer: `docs/notes/promise-v3-summary.md`, section 8 (8.2 the reviewer's, 8.3 the second opinion's, 8.1 and 8.4 to 8.7 for both), and decision "M4-T8c", items 12 to 21. In short:
  - rule 3 lets a statement that names such a license through in two cases only: a share of the tree, at its root, that a word of quantity alone bounds; and parts named by paths that upstream holds and that hold none of the files. Every other such statement is a skip;
  - a statement is read with its headings, list labels and table cells;
  - a statement with no subject, a plain word or a pointing word speaks of its file's directory (at the root, the tree), and in a jar of the jar;
  - the files that state licenses by path (`.reuse/dep5`, `debian/copyright`, `REUSE.toml`, `<name>.license`) are a fourth place;
  - a statement that withholds permission, or says the license is unknown, counts as naming such a license;
  - rule 4 reads a README's choice only where it is given to the files;
  - `SOURCE.md` records what rule 3 read, and the gate checks the record;
  - M4-T8d gains a reviewer step (below).
- **The quick checks (round 2),** one after the other on the branch once the revision is committed: the second starts once the first has ended and committed. Each confirms only that its own round-1 findings are closed by the text. Neither looks for new findings, files a fixture, or runs a gate:
  - *The reviewer's:* it reads `git diff 87004b95...HEAD -- docs/promise/`, `licenses.md` where the diff touches it, its own `docs/reviews/promise-v3.md`, the M4-T8d section below, and the lead of section 8 and sections 8.1, 8.2 and 8.4 to 8.7 of the summary. It does not read `docs/reviews/promise-v3-second*.md` or section 8.3. For each of F1 to F5 it says closed, or not closed and the sentence that leaves it open. It writes `docs/reviews/promise-v3-r2.md`, with a pointer from `docs/reviews/promise-v3.md`.
  - *The second opinion's:* it reads the same diff, file and section, its own `docs/reviews/promise-v3-second.md`, and the lead of section 8 and sections 8.1 and 8.3 to 8.7. It does not read section 8.2, `docs/reviews/promise-v3.md` or `promise-v3-r2.md`. It does the same for S1 to S6, O1 and O2, writes `docs/reviews/promise-v3-second-r2.md`, and points to it from `docs/reviews/promise-v3-second.md`.
- **Then the person** approves on the branch, or asks for round 3. Then `ops/finish M4-T8c`, once the operator has checked that both round-2 files are committed.

Acceptance (each round): `make t0`; `make check-roles`; `make check-promise` fails on exactly `licenses.md` ("changed since approval") until the person approves. No `make gate` on this branch before the approval, as for M4-T16a: no gate step reads this file but the promise check, the role check and the license module's test of the allowlist table, which v3 does not change. The merge gate decides.

## M4-T8d · [untrusted] · builder, then a reviewer step — the adapter's rule 3 follows promise v3

**Closed: rejected after three rounds** (2026-10-06; PLAN §11.8; decision "M4-T8e"). `docs/reviews/M4-T8d.md` on branch `M4-T8d` has the three rounds. The branch is not merged: M4-T8e takes code from it, and its set and its record move to M4-T8e's branch. The person drops it after M4-T8e merges. The text below is the task as it was planned; M4-T8e says what of it is carried.

After `ops/finish M4-T8c` (v3 approved and merged); before M4-F2. Read: `docs/promise/licenses.md` rule 3 (with rule 4's choice and section 3's record) as v3 words it after round 2; decision "M4-T8c", items 12 to 21; `docs/notes/promise-v3-summary.md`, sections 5, 8.1, 8.5 and 8.6.
- **The change** (`frontend/adapter`: `Licensing`, `Mentions`, `Upstream`). M4-T8b's rule-3 check reads the four places of rule 3 as round 2 words them:
  - *What names such a license:* a license's identifier, name, URL or text. Two kinds of statement count too:
    - one that withholds permission ("proprietary", "confidential", "not for redistribution", "used with permission", "may not be copied", "may not be redistributed"), but not "All rights reserved" in a copyright notice, and not the notice of a covering license ("you may not use this file except in compliance with the License");
    - one that says the license is unknown or not given.

    A word of license in a statement that names no license and is neither kind names nothing (the pin's "The programs are under different licenses, which are specified either via a file `LICENSE*.txt` …"). A word that the adapter cannot place may stay `LICENSE_UNCLEAR`, but the pin's sentence must read as naming nothing.
  - *Headers and metadata:* as before.
  - *The files that state licenses by path:* `.reuse/dep5`, `debian/copyright` and `REUSE.toml` at the root, a `REUSE.toml` between the root and the files, and a copied file's `<name>.license`.
    - In dep5 and Debian's form, every `Files` paragraph whose patterns (`*`, `?`) match a file to be copied (the `.java` file and the license and `NOTICE` files kept) or name a directory that holds it. In `REUSE.toml`, every annotation whose paths do.
    - Such an entry with such a license is `LICENSE_CONTRADICTION`.
    - A `LicenseRef-<x>` is read through `LICENSES/LicenseRef-<x>.txt`. Only a text that names no license and says only that the license is in a license file of the directory concerned adds nothing; any other text, or none, is `LICENSE_UNCLEAR`.
    - An entry the adapter cannot match is `LICENSE_UNCLEAR`.
  - *A README, `COPYRIGHT` or `NOTICE` file,* statement by statement:
    - a statement is a sentence, a line that is not part of one, a badge or link, or a table row, with its headings (Markdown `#` lines and underlined ones), list labels and table cells;
    - what each statement gives a license to follows rule 3's four bullets;
    - case 1 and case 2 pass, and nothing else does;
    - every other statement that names such a license is `LICENSE_CONTRADICTION` where it gives the license to the files, a directory that holds them, the tree or project, or a share of one of these, and `LICENSE_UNCLEAR` otherwise.
    - Recognise statements by their wording, never by a file's path or hash.
  - *Rule 4:* a choice in a README, `COPYRIGHT`, `NOTICE` or by-path file counts only where it is given to the files, a directory that holds them, or the tree.
- **The paths of upstream** are those of the pinned commit's tree (`git ls-tree -r --name-only HEAD`; the blobless fetch holds the trees), not of the sparse checkout. Case 2's "a path that upstream holds", the resolution of a path or a name, and "a directory that holds them" are decided on that list. For a stand-in tree that is not a git checkout (`--no-pin-check`), they are the directory's files.
- **The fetch.** `scripts/fetch-sv-benchmarks.sh` adds `.reuse` and `debian` to its sparse checkout (`git sparse-checkout set java LICENSES .reuse debian`), so that every by-path file of rule 3 at the root is read: the cone always checks out a root file such as `REUSE.toml`, but not `debian/copyright`, which would go unread at a later pin (the pin has none; a gap the second opinion noticed in its round-2 quick check and could not file there; decision "M4-T8c", item 22). Its self-test, on a stand-in repository that has both, checks that `.reuse/dep5` and `debian/copyright` are checked out and that a directory not asked for still is not.
- **`SOURCE.md`** (`licenses.md` section 3; its format in `docs/fixture-format.md` section 13):
  - the upstream path of each kept license file and `NOTICE` file;
  - the copied file's `<name>.license`, kept beside the copy as `<OrigClass>.java.license`;
  - **what rule 3 read**: one line per text read (README, `COPYRIGHT`, `NOTICE`, metadata or by-path file, by upstream path), then one line per statement or entry in them that names such a license or a `LicenseRef-<x>`. Each such line gives the text's path and line, the statement verbatim with the headings, labels or cells it is read with, and its case: `share of the tree, at its root`; `paths that hold none of the files: <paths>`; or `LicenseRef that adds nothing: "<text>"`.

  The output stays a function of the checkout, the pin and the license list (`docs/fixture-format.md` 13.1).
- **The gate's check of the record** (`achates licenses check`: `frontend/license`, `PublicLicenses` and `SourceMd`; not the adapter's classes):
  - each `SOURCE.md` under `tests/fixtures/public/` has the record;
  - each statement line names one of the three cases;
  - its own code re-applies what the record shows:
    - for case 1, the text's path is at the root, the statement has a word of quantity of rule 3's list, and it has none of the bounding or pointing words (rule 3's lists, in the check's own table);
    - for case 2, no recorded path is the copied file's upstream path or a directory above it;
    - for a `LicenseRef`, the recorded text names no license.

  The gate's self-test (`scripts/gate.sh --self-test`, the licenses-check part) gains: a `SOURCE.md` without the record; one whose case is not of the list; a case-1 line from a README below the root, and one with "this"; a case-2 path that holds the file.
- **Narrower, never looser.** The adapter may skip a text it cannot read with certainty; it may not take a program that the words skip.
- **Tests,** at least one stand-in tree for each case, in `frontend/adapter` (and `frontend/license` for the record's check):
  1. *the whole tree:*
     - a root README "This project is licensed under the GPL", and "Some of the programs in this repository are under the GPL";
     - a `NOTICE` beside the set's license file: "Portions of this project are licensed under the GPL";
  2. *a directory that holds the files:* "The programs in `jpf-regression` are under the GPL" and "The programs in `java/` …" in the root README; "These programs are under the GPL" in the set's README;
  3. *the files by name or path:* a README that names the program's file, its task directory, or a bare file name ("Every `Main.java` is under the GPL");
  4. *the pin, verbatim:* the root README (its headings, its "License" section, its SPDX header) and `java/README.md`;
  5. *case 1 and its bounds:*
     - "Most of the programs are under the GPL" in the root README (the test at `AdapterTest` that expects a skip for it changes, naming decision "M4-T8c");
     - the same sentence in the set's README and in `java/README.md`;
     - "Most of the Java programs …" in the root README;
     - "Some of the programs may not be redistributed" in the root README;
  6. *a share of a named place:* "Some of the programs in this directory are under the GPL" (the set's README and the root README); "Some of these programs …"; "Some of the programs in `java/` …";
  7. *no subject, a plain word, a pointing word:*
     - in the set's README: "License: GPL-2.0"; a shields.io badge with "## License / GPL-3.0"; "Everything here is under the GPL"; "This software is licensed under the GPL"; "The programs are under the GPL"; "All programs in this set are GPL-3.0";
     - an `SPDX-License-Identifier: CC-BY-4.0` line in `java/README.md`;
     - the same lines in the root README;
  8. *headings, labels, rows,* in the root README:
     - "#### jpf-regression" over "Most of the programs are under the GPL";
     - a table row `| jpf-regression | Apache-2.0; a few programs GPL |`;
     - a list item "- jpf-regression: most programs GPL";
     - "## This repository" over "Most of the programs are under the GPL";
  9. *case 2:*
     - "The programs in `c/` are under the GPL" with `c/` in the commit's tree and not in the sparse checkout (a stand-in git repository fetched by the script's own path);
     - the same with `c/` in neither;
     - "Some of the programs in `c/` …";
     - "Some of the programs in `java/` and `c/` …";
     - in `java/README.md`, a path that resolves against the root only, and one that resolves to nothing ("The programs in `regression/` …");
     - a path of another repository ("The programs from `src/tests/gov/nasa/jpf/symbc` are under the GPL", in the set's README);
  10. *a part named otherwise,* in the root README: "The programs taken from JBMC …", "The Java programs …", "The NASA programs …"; and each of these naming the covering file's license;
  11. *the covering license:* "Some of the programs in this directory are under the Apache License 2.0; the others give their license in the program header", in the set's README, beside a covering Apache-2.0 file;
  12. *the by-path files:*
      - `.reuse/dep5` with a paragraph for the set naming the GPL;
      - one naming the covering license;
      - the pin's `LicenseRef-in-text-file` paragraph and text;
      - a `LicenseRef-unknown` paragraph with the pin's text;
      - a `LicenseRef-<x>` with no text;
      - two matching paragraphs, the last naming the covering license and an earlier one the GPL;
      - a paragraph for other paths only;
      - a `REUSE.toml` at the root and one in the set;
      - `Main.java.license` with the GPL, and with the covering license (kept beside the copy);
  13. *withholding and unknown:*
      - "The programs in this directory are proprietary and may not be redistributed" in the set's README;
      - "The license of these programs is unknown";
      - a header with "Confidential";
      - the pin's header ("All rights reserved", "you may not use this file except in compliance with the License");
  14. *rule 4:* "Most of the programs may be used under MIT OR ISC" in the root README, and "These programs: MIT OR ISC" in the set's README, each with MIT and ISC covering files;
  15. *a GPL program in a mixed tree* (the summary, section 5):
      - a GPL license file that covers it;
      - a listed license file with a header that names the GPL;
      - the same with a README that states the GPL for its directory;
      - the same with only a root sentence of case 1;
  16. *headers and metadata unchanged:* a header, or a `pom.xml`'s `<licenses>`, that names another license, beside a README that names none;
  17. *the record:* the `SOURCE.md` of a program taken under each passing case holds its line, and the gate's check passes it; each self-test case of the gate's check above.
- **On the pinned tree:**
  - `jpf-regression`: 104 written, each compiling under `javac` and `ecj`, with a record holding the root README's line 51 as case 1 and `.reuse/dep5`'s paragraph for `java/jpf-regression/` as a `LicenseRef` that adds nothing, and `achates licenses check` ok on them;
  - `jbmc-regression` and `algorithms`: skipped for the reasons of `docs/notes/adapter-svcomp.md` section 2, none for a README or `.reuse/dep5`.

  A difference from `docs/notes/promise-v3-summary.md` section 8.5 is a finding for the architect, not a change of the rule.
- **Docs:**
  - `docs/licenses.md` section 4: rule 3's row, "What a text names", the by-path files, the record; the finding becomes the v3 reading;
  - `docs/notes/adapter-svcomp.md` sections 2 and 4: the table under v3, the run's time;
  - `docs/fixture-format.md` section 13: the record's lines, the `.license` file, and a skip code's text if it changes.
- **Not touched:** `docs/promise/`, fixtures, `tests/fixtures/public/` (M4-F2 copies the programs), `tests/fixtures/review/` (the reviewer's).
- **The reviewer step,** once the builder's work is committed on the branch (decision "M4-T8c", item 17). The reviewer runs on another model than the builder (`agents/models.toml`).
  - *It reads:* `docs/promise/licenses.md`, `docs/notes/promise-v3-summary.md` sections 5 and 8, both round-1 reviews and both round-2 quick checks of v3, this section, and `git diff main...HEAD`. It does not read the builder's notes.
  1. It builds stand-in trees, each with the outcome it reads from the words (taken, or skipped), for:
     - each case of rule 3;
     - each scenario of the two reviews;
     - anything else it can construct that the words keep out.
  2. It files them as `tests/fixtures/review/M4-T8d/`: the trees, and a `run.sh` that runs `bin/achates adapt --no-pin-check --all-reasons` on each and compares taken and skipped.
     - A tree that the words keep out and the adapter takes is red.
     - A tree that the words take and the adapter skips is printed as narrower and is not red. The exceptions are the pin's root README verbatim and a statement that names only the covering license, which must be taken.
     - The gate runs the set from then on, so a later adapter that reads more loosely turns the gate red.
  3. It reads the pin's texts of rule 3 against the 104 records under `build/adapted` (its own fetch, and the commit's tree):
     - every text on the way is listed;
     - every statement or entry that names such a license is recorded, with the case the words give;
     - nothing that the words keep out is taken.
  4. It writes `docs/reviews/M4-T8d.md`. A fix is the builder's, on the branch; after three rounds of disagreement the change is rejected (PLAN §11.8).

Acceptance:
```
./gradlew :frontend:adapter:test :frontend:license:test :frontend:cli:test --console=plain
scripts/fetch-sv-benchmarks.sh --self-test && scripts/fetch-sv-benchmarks.sh
bin/achates adapt --out build/adapted --all-reasons   # jpf-regression 104 written, each with its record of rule 3 (the summary, 8.5); jbmc-regression and algorithms skipped for their own reasons
d=$(mktemp -d) && mkdir -p "$d/tests/fixtures/public" && cp -r build/adapted/jpf-regression "$d/tests/fixtures/public/" && bin/achates licenses check --root "$d"   # ok on the 104, the record's check included
make gate
```
The reviewer step's: `bash tests/fixtures/review/M4-T8d/run.sh .` green on the branch, and `make gate` once.

## M4-T8e · [untrusted] · reviewer step 0, then builder, then a reviewer step — rule 3 by reviewed readings (round 4)

Decision "M4-T8e"; evidence `docs/notes/rule3-readings.md`. M4-T8d was rejected after three rounds (PLAN §11.8). This task takes its place with a new design, on a branch from `main`, after `ops/finish M4-replan8e`; before M4-F2. The person calls it round 4. Its review has its own rounds in `docs/reviews/M4-T8e.md`, and `ops/finish -f builder M4-T8e` runs them, so that a rejection goes to the `builder`.

Every step reads: `docs/promise/licenses.md` (v3) rules 3 and 4 and section 3; decisions "M4-T8e" and "M4-T8c" (items 10 and 12 to 21); `docs/notes/promise-v3-summary.md` section 8.5; `docs/notes/rule3-readings.md`.

**The design, in one paragraph.** A text that rule 3 reads as prose (README, `COPYRIGHT`, `NOTICE`, metadata, each header comment, each `LicenseRef` text, each free-text value of a by-path entry) passes only if a reviewed reading of its exact bytes says, statement by statement, what it names. The adapter applies the reading mechanically against the covering licenses and the text's place. A file that states licenses by path passes only in a closed grammar. Anything else is unclear. No word list, name table, statement reader or heading reader decides anything on the taking side.

**Reviewer step 0: the set, before the builder.**

On the new branch, before the builder starts.
- **Bring the record and the set** from branch `M4-T8d`, without merging it:
  - `git checkout M4-T8d -- docs/reviews/M4-T8d.md tests/fixtures/review/M4-T8d`;
  - then `git mv tests/fixtures/review/M4-T8d tests/fixtures/review/M4-T8e`. The instructions that `ops/finish` gives the reviewer and the builder name `tests/fixtures/review/M4-T8e/`.
  - The set's `README.md` says where it came from, and that rounds 1 to 3 are in `docs/reviews/M4-T8d.md`.
- **`must`** (decision "M4-T8e", item 11). In `cases.py`, drop `must` from 10d, 10e, 10f, 11a, 11b, 12b, 12k, 14a and 14b. 4a, 4b and 13d keep it. Change nothing else: no tree, no `expect`, no record.
- **The floor** of `run.sh` is the judge's own count after that change.
- **No new probe yet, and no gate.** The set is red on `main`'s adapter, which takes no tree.
- Claim and record the step in `STATUS.md`, as a line `M4-T8e reviewer step 0`. Commit.

Acceptance (step 0): `git diff --stat main...HEAD` shows only `docs/reviews/M4-T8d.md`, `tests/fixtures/review/M4-T8e/` and `STATUS.md`; `bash tests/fixtures/review/M4-T8e/run.sh .` runs to its verdict (red until the builder's commit).

**The builder (round 4).**

On the branch after step 0. Code comes from branch `M4-T8d` by `git show M4-T8d:<path>` or `git checkout M4-T8d -- <path>`. Never merge that branch: it carries the reader this task leaves out.

- **The texts of rule 3** (decision "M4-T8e", item 3), found as on `main` and on branch `M4-T8d`. The search may take more, never less.
- **The readings** (item 4).
  - A table in `frontend/license`, keyed by the SHA-256 of a text's exact bytes, with no normalization. The name and format are yours.
  - Each reading is for one kind of text. For each statement that names a license or is one of the two kinds, it holds: the line, the words, the headings, labels or cells it is read with, the identifiers named (or that it names a license with no identifier on the allowlist), what it gives the license to, whether it is one of the two kinds, and whether it states a choice. For a `LicenseRef` text, it holds whether the text adds nothing. It also holds where its text was read.
  - The pin's eight readings: `docs/notes/rule3-readings.md`, section 3, and what each text says, summary 8.5.
  - A test recomputes each hash from a committed copy of its text, and checks that each recorded line holds the recorded words. The pin's texts are Apache-2.0: keep their SPDX lines, and say so beside the copies.
- **Applying a reading** (item 4), per program, against the covering licenses:
  - a statement that names only covering licenses, is not one of the two kinds and states no choice: nothing;
  - case 1, only in a README, `COPYRIGHT` or `NOTICE` file at the root;
  - a `LicenseRef` text that adds nothing;
  - anything else: a skip;
  - a prose text with no reading: `LICENSE_UNCLEAR`, with its path and hash.
- **The header** (item 5): every comment before the first type declaration needs a reading of kind header, and a `\u` escape there is unclear.
- **The by-path files** (item 6): the closed grammar of `.reuse/dep5` and `debian/copyright`, of `REUSE.toml` and of `<name>.license`, over the whole file. Patterns are strict, and matching may take more, never less. In each entry for a file to be copied, the license identifiers are covering ones or a `LicenseRef` that adds nothing, and every other value has a reading.
- **Not taken** (item 7): case 2, and a choice stated in a README, `COPYRIGHT`, `NOTICE` or by-path file. Each is unclear.
- **The record and the check** (item 8):
  - `SOURCE.md`'s record keeps branch `M4-T8d`'s format;
  - `achates licenses check` passes a case-1 line or a `LicenseRef` line only when it is a reviewed reading's, at a path of the right kind, and fails every other line, case 2 included;
  - each crafted record of the set fails with the reason it names.
- **Carry and leave out** (item 9).
  - *Carried:* the fetch with `.reuse` and `debian`; `ByPath`, made strict; the `.license` copy and the record in `Adapter`; `Rule3Record`'s writer and reader; `PublicLicenses`; the gate's self-test cases of the record; their tests; the M4-T8d entries of `docs/runs/M4.md`.
  - *Left out:* `Statements`, `Gives`, `Rule3`, the branch's `Mentions` changes, `LicenseNames`, `spdx/names.tsv`, `Rule3Record.check`'s grammar.
  - If you keep a word list anywhere, it may only skip: say where in the request.
- **Narrower, never looser.** Where the design does not take a text, the program is unclear.
- **Tests** (`frontend/adapter`, `frontend/license`), at least:
  - the pin's stand-in, taken, with its record;
  - each kind of text with one byte changed, and with no reading;
  - a reviewed README below the root, and under another covering license;
  - a reviewed header comment under another covering license;
  - a `\u` escape in the header;
  - each rule of the by-path grammar, in and out;
  - matching that takes more;
  - each case of the check, and M4-T8d's self-test cases.
- **Docs:**
  - `docs/licenses.md` section 4: rule 3 by readings, and how a reading is added (with the decision entry of a new pin, and a reviewer step that checks it);
  - `docs/fixture-format.md` 13.3: the record, unchanged, and the skip reasons;
  - `docs/notes/adapter-svcomp.md`: the table under M4-T8e.
- **Not touched:** `docs/promise/`, fixtures, `tests/fixtures/public/` (M4-F2 copies the programs), `tests/fixtures/review/`.
- **The request.** Once the acceptance passes and `make gate` has run once, write `docs/reviews/M4-T8e.md`, its first line `status: requested`. Then give:
  - the diff range `main...M4-T8e`;
  - decision "M4-T8e" and this section, "The reviewer step (round 4)";
  - the readings' path;
  - the set, `tests/fixtures/review/M4-T8e/`;
  - any word list kept, and where.

  Move M4-T8e to "Done this milestone" in `STATUS.md` with the result, and commit.

Acceptance (the builder's):
```
./gradlew :frontend:adapter:test :frontend:license:test :frontend:cli:test --console=plain
bash scripts/gate.sh --self-test
scripts/fetch-sv-benchmarks.sh --self-test && scripts/fetch-sv-benchmarks.sh
bin/achates adapt --out build/adapted --all-reasons   # jpf-regression: 104 written, each with the record of summary 8.5 (README.md line 51, case 1; .reuse/dep5 line 167, a LicenseRef that adds nothing); jbmc-regression and algorithms skipped first by rule 2
d=$(mktemp -d) && mkdir -p "$d/tests/fixtures/public" && cp -r build/adapted/jpf-regression "$d/tests/fixtures/public/" && bin/achates licenses check --root "$d"   # ok on the 104
bash tests/fixtures/review/M4-T8e/run.sh .           # green, with no file of the set changed
make gate
```

**The reviewer step (round 4).**

Once the builder's request is committed. The reviewer runs on another model than the builder (`agents/models.toml`).
- **It reads:** `docs/promise/licenses.md`, decision "M4-T8e", `docs/notes/rule3-readings.md`, this section, `docs/reviews/M4-T8d.md` (its own three rounds), the request, and `git diff main...HEAD`. It does not read the builder's notes.
1. **The set as step 0 left it:** `bash tests/fixtures/review/M4-T8e/run.sh .` is green.
2. **The readings, the core of the step.** For each reading, check:
   - its hash is its text's, and its kind is the text's;
   - every statement of the text that names a license (by identifier, name, URL or text) or is one of the two kinds is listed, with what the words give it; and nothing more.

   For the pin, check with `tools/pin8d.py` and summary 8.5. A reading that says less than the words is a finding.
3. **That nothing on the taking side reads words.** File each probe in the set (groups 33 on, records r23 on), for at least these:
   - the pin's texts with one byte changed, a line added, CRLF, a BOM;
   - a reviewed text in another place: the root README below the root, as a root `NOTICE`, as metadata;
   - a reviewed text under another covering license;
   - the header: a comment with no reading, a `\u` escape, a comment between the package line and the class;
   - the by-path grammar, each rule, and matching (patterns that Debian's or REUSE's rules match);
   - the check: a record that cites a reviewed statement with another line, path, kind of file or heading, and a `LicenseRef` text from a README;
   - the search for the texts (names and places of README, `COPYRIGHT`, `NOTICE`, metadata and `.license` files);
   - anything else the words keep out.
4. **The pin**, as in M4-T8d's part 3:
   - 104 adapted, with the record of summary 8.5, and `tools/pin8d.py` 0 FAIL on them;
   - `licenses check` ok on them;
   - `jbmc-regression` and `algorithms` skipped first by rule 2.
5. **The verdict.** Write `docs/reviews/M4-T8e.md`: `status: approved`, or `status: rejected (round N)` with each finding a red line of the set. Run `make gate` once, and commit.

A fix is the builder's, on this branch, through `ops/finish -f builder M4-T8e`. After three rounds of disagreement this design is rejected too, and decision "M4-T8e", item 15, holds.

Acceptance (the reviewer's): `bash tests/fixtures/review/M4-T8e/run.sh .` green on the branch, and `make gate` once.

## M4-T3b · [trusted] · builder-trusted — `docs/ownership.md`: fixture names and evidence kinds for every rule (last)

- **The names.** For every rule of section 6, the M3 rules included: its accept and reject fixtures (Java and Kotlin, by path), and the evidence kind each declares. Read them from the active fixtures: their `covers` tokens, headers and evidence results.
- **A gap.** A rule without an accept or a reject fixture is a finding for the test writer, never a sentence.
- Doc only.

**Review** (`docs/reviews/M4-T3b.md`): every name exists, covers its rule, and has a passing result.

Acceptance:
```
bin/achates coverage
bin/achates evidence --all
make gate
```
The review approved.

## M4-R2 · [untrusted] · reviewer (a fix on its branch: trusted, builder-trusted) — the whole checker

`plan/M4.md`, "Reviewer scope". The adversarial question: find a program the checker accepts that shares mutable state.
- **Each find** is a fixture in `tests/fixtures/review/M4/` with `monitor` evidence.
- **The set waits** under its own line (`review/M4/` · M4-R2).
- **When the review approves**, a builder-trusted step on this branch writes M4-R2's Done line together with the set's goldens and evidence results, in one commit after one gate. The reviewer confirms them in a short round.
- **A fix of a finding** is builder-trusted, on this branch, with `AFFECTED=1 make deep`. Rounds go on until approved, as in M3-R2, and PLAN §11.8 counts them.
- **The leaf rule is part of the whole checker** (decision "M4-leaf"). Attack it from both sides: a subclass that reaches an accepted method's activation without `closed_world` in its manifest, and a leaf class taken as one though a class extends it.

Acceptance:
```
bash tests/fixtures/review/M4/run.sh .
make gate
```

## Task 16: leaf classes (decision "M4-leaf")

The person's answer to M4-T3a's optional question (2026-10-05): in M4, a class that is not final is a type when no analysed class extends it, under `closed_world`. Inheritance, abstract classes and `super` calls stay refused.
- **Words.** A *leaf class* is a class whose record has `kind` `class`, whose `super` is `java.lang.Object`, and that no analysed class extends. The checker treats it as it treats a final class.
- **Why it is sound, and what the promise must say:** `docs/notes/leaf-classes.md`, sections 2 and 3.
- **Every task below:** "Every task" applies.

### M4-T16a · [untrusted] · architect, then a reviewer step and a second-opinion step, then the person's approval — promise v2

On its own branch, as the M3-T9 rounds were. Mark the changed files as a v2 draft in their opening lines; v1 stays approved on `main` until the person approves v2.
- **The places** (`docs/notes/leaf-classes.md` section 3; the person named the first and the sixth):
  1. `assumptions.md` section 2, `closed_world`: the third case. No class outside the analysed classes that is a subclass, directly or not, of a leaf class is loaded before or during the activation. Add an example. Keep "outside the analysed classes": a subclass that the lifter fails to put in the document must give a counterexample, not an execution outside A;
  2. `assumptions.md` section 1, "Footprint": a leaf class with mutable fields is an owned mutable type, as a final class is. Without it, the words `disjoint` and `unshared` do not cover such objects (the note's example);
  3. `assumptions.md` section 1: the term "leaf class". Also "Analysed classes", if the classes read to find subclasses are not already "the classes that class-hierarchy analysis read";
  4. `assumptions.md` section 2 ("Listed for") and section 4: when a manifest lists `closed_world` for a leaf class. The activation can hold or compare an object of one, through:
     - a parameter's, the result's, a local's or a `new`'s type, and the types those reach through fields, directly or not;
     - the method's own class, for an instance method or a constructor (a constructor of a leaf class runs under a subclass's `super(…)`);
     - the methods it calls, directly or not.

     The rule must be one that the checker computes from the IR alone. Section 4's "three facts" become four;
  5. `assumptions.md` section 5: how the tests meet it (the input builder makes an object of the class itself; the fresh loader loads only the analysed classes);
  6. `same-behavior.md` section 2: the row for an object of a leaf class;
  7. `soundness.md` 3.1, "Where A is narrower than PLAN's list": `closed_world` now speaks of more than dispatch. The table's row stays, and PLAN §13 needs no edit.
- **Points to settle** (the note, section 3):
  - whether "loaded" covers a hidden class (`Lookup.defineHiddenClass`; JVMS §5.3). If in doubt, write "loaded or created". The approved part of the word, overrides of a `cha` target, has the same gap;
  - a class with an analysed class's name and other bytes, in another loader or another version: say which text puts it outside A;
  - the cost, for the summary: frameworks that subclass at run time (CGLIB proxies, mocks, Kotlin's all-open with Spring) make executions outside A.
- **A stop.** No new word. If the step needs one, or a stronger standing condition, stop: write it under "Needs a human" for the person, and draft nothing more.
- **For the person:** `docs/notes/promise-v2-summary.md`. It gives each changed sentence, old and new, and why. It lists what the claim no longer covers and what it newly covers.
- **The record:** decision "M4-T16a" in `docs/decisions.md`.
- **The reviews,** beside each other on this branch once the draft is committed; neither reads the other:
  - the reviewer step writes `docs/reviews/promise-v2.md`;
  - the second-opinion step (`promise-second-opinion`) writes `docs/reviews/promise-v2-second.md`.

  Each starts from `git diff main...HEAD -- docs/promise/` and the promise-package section of its role prompt (`ops/merge` asks for both files on the branch).
- **The approval** is the person's alone, on the branch. The person reads the summary, the diff and both reviews, and then either approves or asks for a revision. A revision is this task's next round on the same branch, with both reviews again (`promise-v2-r2.md`, `promise-v2-second-r2.md`). Then `ops/finish M4-T16a`.
- **The person's answers of 2026-10-05**, to section 6 of the first draft's summary (`e7951d65`). They came before any review, so the revision (decision "M4-T16a") is still round 1, and the reviews keep the names `promise-v2.md` and `promise-v2-second.md`.
  1. *The finer condition.* `closed_world`'s leaf case is a run condition: no object that the activation meets is an instance of a subclass, outside the analysed classes, of a leaf class that the activation names. The dispatch case is brought into line, per call, with v1's words; v1's condition implies it. The M6 match case stays as v1 wrote it (`plan/M6.md`, "Carried from M4-T16a"). This replaces place 1's "is loaded before or during the activation".
  2. *A class whose name the IR cannot write.* The promise has no wording for it. The lifter refuses instead: M4-T16b writes the IR spec's text ("A class that cannot be written"), and M4-T2a's step 1 builds it.
  3. *Tests.* No test exercises the new case, as for v1's dispatch case.
- **Round 2** (the person's "yes" of 2026-10-05, after both round-1 reviews: `docs/reviews/promise-v2.md`, F1 and F2; `docs/reviews/promise-v2-second.md`, S1 to S6). The architect answers every finding in the three files, with no new word, and records each answer in `docs/notes/promise-v2-revision.md` (section 1 the reviewer's, section 2 the second opinion's, section 3 what is routed) and in the summary (section 8). Decision "M4-T16a", round 2. The answers in short:
  - *F1, S4:* "Analysed classes" from M4 is every class whose class file is on the class path of the Achates run (a scan's unit), other than a platform class, whatever the entries; class-hierarchy analysis and the search for subclasses read them all in every run; a class file there that cannot be read is a failure of the tool. Routed: M4-T16b, M4-T2a's step 1, M4-T7b;
  - *F2, S5:* `soundness.md` section 7 lists the leaf row's clause "the object's class is `C` itself" with what no run exercises; `assumptions.md` section 5 says that `closed_world` is not covered by "never a pass", and that a `gen` hook must return objects of the declared classes, which the harness checks. Routed: M4-T15b (`docs/fixture-format.md` 9.1 and the check);
  - *S1:* the footprint example takes a scalar field; *S2:* the chain through a class outside is said the same way in case 2, the leaf row, `soundness.md` 3.1 and section 7; *S3:* the lifter's row of `soundness.md` 6.1 trusts it for the class records, rule 4's among them; *S6:* each file's opening line stays true after the approval.
- **The quick checks (round 2)**, beside each other on the branch once the revision is committed. Each confirms only that its own round-1 findings are closed by the text. Neither looks for new findings, files a fixture, or runs a gate:
  - *The reviewer's:* read `git diff 4969b4c3...HEAD -- docs/promise/`, the three files where the diff touches them, its own `docs/reviews/promise-v2.md`, and the lead and sections 1, 3 and 4 of `docs/notes/promise-v2-revision.md`; not `docs/reviews/promise-v2-second*.md` or section 2 of the note. For F1 and F2: closed, or not closed and the sentence that leaves it open. Write `docs/reviews/promise-v2-r2.md`; point to it from `docs/reviews/promise-v2.md`.
  - *The second opinion's:* read the same diff and files, its own `docs/reviews/promise-v2-second.md`, and the lead and sections 2, 3 and 4 of the note; not section 1, or `docs/reviews/promise-v2.md` and `promise-v2-r2.md`. For S1 to S6, the same. Write `docs/reviews/promise-v2-second-r2.md`; point to it from `docs/reviews/promise-v2-second.md`.

  If a quick check finds a finding not closed, the person decides: approve with it, or ask for round 3 (`-r3`). `ops/merge` asks only for the round-1 files, so the operator checks that both round-2 files are committed before `ops/finish M4-T16a`.

Acceptance: `make t0`; `make check-roles`; `make check-promise` fails on exactly the changed files ("changed since approval") until the person approves. No `make gate` on this branch before the approval, as for M3-T9b to M3-T9f: no gate step reads these files but the promise check and the role check. The merge gate decides.

### M4-T16b · [trusted] · builder-trusted — `docs/ir-spec.md` 2.6: the class set shows the subclasses

After `ops/finish M4-T1a`. No promise approval is needed: the rule only puts facts into the document.
- **2.6, rule 4 of the class set:** the set holds each analysed class whose `super` is a member that is an object class of kind `class`.
  - "Analysed" is the set that L34's class-hierarchy analysis reads, so that the word `closed_world` and the analysis speak of one set.
  - **Which set that is** (promise v2, `assumptions.md` section 1, "Analysed classes", as round 2 of M4-T16a wrote it; the reviewers' F1 and S4). From M4, every class whose class file is on the class path of the `achates extract` run (for `achates scan`, the unit's search path), other than a platform class, whatever the entries. Write it into 2.6's word "analysed class" and into L34's "the class files of the run":
    - L34 and rule 4 read every such class file in every run, whether or not a method of the run has a call that needs them. The entries, a scan's mode and 7.1's closure choose which methods are judged, never which classes are read;
    - to read a class file is to parse it. A class that cannot be linked (L12) is still read, and so is one that cannot be written;
    - a class file on that class path that the lifter cannot read is a failure of the tool, never a class left out. Say for which methods: at least every method whose document has a member of kind `class` or a `cha` call (the whole run is the simplest);
    - a class whose class file is not on that class path is not analysed.
  - Say what a reader takes from it: a member of kind `class` that no record names as `super` has no analysed subclass.
  - An analysed class whose superclass's class file is not on the class path gets no record: `closed_world`'s case 2 covers it (*A chain through a class outside*; `docs/notes/leaf-classes.md` section 2).
- **2.6's sentence on what the checker refuses** ("a class whose `super` is neither…"), aligned with `docs/ownership.md` section 3, unless M4-T1a's review already did (M4-T3a's finding for the owner of 2.6).
- **A class that cannot be written** (the person's answer of 2026-10-05; decision "M4-T16a", item 5). The promise counts every class that Achates read as an analysed class, whether a document can write it or not: v1's definition, which v2 keeps. So 2.6's "the lifter treats it as a class that it did not read, which is the sound direction" goes. It is not sound where a reader takes a missing record for a fact: rule 4, and class-hierarchy analysis. Write this text, in 2.6's words (tighten the wording if needed; the reviewer checks the meaning against this):
  > A class *cannot be written* when its name, or the name or the descriptor of one of its fields, holds a character that the rule of 2.2 forbids or an unpaired surrogate. It is still an analysed class if the lifter read it (`docs/promise/assumptions.md` section 1, "Analysed classes"). It has no record, and it is neither an object class nor a modeled exception class, so a method that needs its record is refused by the rows of section 7 for such a class. Elsewhere a reader takes a class that has no record as unknown, which is the sound direction. In two places a missing record would be read as a fact, and there the lifter refuses instead:
  > - *Rule 4 of the class set.* A member that a class that cannot be written names as its `super` is taken as a class that cannot be written too: it has no record, and the methods that need one are refused. Otherwise no record would name the member as `super`, and it would look like a leaf class (`docs/ownership.md` section 3).
  > - *L34, step 2.* When a class whose selection step 2 computes, or a superclass or superinterface of one that the selection reads, cannot be written, the instruction is refused: `UNRESOLVED_DISPATCH`.
  - Put the second bullet's rule in L34's step 2 too, and the first in rule 4.
  - Section 7's rows already refuse a type, a `new` or a field of a class that is not an object class. Check that each reads the new word.
  - If a `detail` would then hold a character that section 7 forbids in a detail (a control character in a class name), say how it is written, as section 7 does for an unpaired surrogate.
- **L34's "Why it is sound": its reach** (decision "M4-T16a", item 4; `docs/notes/promise-v2-summary.md`, section 5, point 4). It says that `closed_world` makes every class that can be the receiver's an analysed class. The word gives less: it excludes a class outside the analysed classes only when the class overrides or implements the target. Two receivers slip through:
  - *G1:* an outside class that inherits an override from an abstract analysed class, or a default from an analysed interface, whose selection L34 does not compute;
  - *G2:* an outside class that overrides the resolved method of an abstract owner but not the target.

  Neither can happen while the checker takes only final and leaf classes as types: the receiver is then an analysed class whose selection L34 computed. Write that reach into the paragraph, and that a milestone which takes as a type a class with analysed subclasses repairs L34 first (`plan/M6.md`, "Carried from M4-T16a"). No change to the analysis in M4.
- **V-CLS-2** admits the new records: a record is reached as well when its `super` is a record of kind `class`. Add a patch for it.
- **Section 11:** an example `m4-leaf`, with a non-final class that has a subclass record and one that has none. The examples that exist do not change.
- **`frontend/ir`:** the validator, and the example round-trips. Every IR golden stays equal.
- **The lifter's part is not here.** It is M4-T2a's step 1, with the class-hierarchy analysis, which reads the same classes, and the two refusals for a class that cannot be written.
- A note: `docs/notes/ir-spec-leaf.md`.

**Review** (`docs/reviews/M4-T16b.md`; `ops/finish` runs it, `frontend/ir` changes). The adversarial question: a document in which a class looks like a leaf though an analysed class extends it, one that cannot be written included, or that the validator refuses though the lifter must write it. Set `review/M4-T16b/`, which waits under its line.

Acceptance:
```
./gradlew :frontend:ir:test --console=plain
bin/achates fixtures golden
make gate
AFFECTED=1 make deep
```
The review approved. It must be merged before M4-T2a's step 1.

### M4-T16c · [trusted] · builder-trusted — `docs/ownership.md`: the leaf rule (amendment, no code)

Once M4-T16a (v2 approved), M4-T16b and M4-T3a are merged. **First,** remove from `STATUS.md` M4-T3a's "Needs a human" entry "should M4 take non-final classes and inheritance as types?": it is answered (decision "M4-leaf").
- **Section 3:**
  - rules 1 and 2 take a class of kind `final`, or a leaf class. A leaf class is a record of kind `class` with `super` `java.lang.Object` that no record of the document names as `super` (`docs/ir-spec.md` 2.6, rule 4);
  - everything else stays open: abstract classes, interfaces, a class that a record extends, and a class with another superclass (inheritance, `super.m()`);
  - read the class-flow paragraph again for leaf classes.
- **Section 8:** `closed_world`'s trigger, as v2's `assumptions.md` section 4 states it, per method and over the closure of the callees; an example manifest.
- **Section 0:** the promise rows it rests on (v2).
- **Section 10:** the first row narrowed.
- **Sections 11 and 12:** examples (13's `useBase` and a dispatch through a leaf class), and the "strictness" choice rewritten.
- **`rule:` tokens.** No new token: the leaf condition is part of `type-classes`, and its `closed_world` part of `dispatch`. If the text needs a token of its own, the request says so, and the architect adds it to `[M4]`.
- **The evidence:** extend the prototype of `docs/notes/ownership-m4/` to classes of kind `class`, with and without subclasses.
  - The heap may hold an object of a subclass that the document lacks, a class outside the analysed classes. Every accepted method whose run meets one must list `closed_world`.
  - Planted faults: a class taken as a leaf though a record extends it; the word not listed through a field type; the word not listed for a leaf class's constructor.
  - Results in `docs/notes/ownership-leaf.md`.
- `docs/fixture-format.md` 6.1 needs no row (no new code). If it does, the request names it.

**Review** (`docs/reviews/M4-T16c.md`, `status: requested`; `ops/finish` runs it). The adversarial question: an accepted method whose activation meets an object of a subclass of a leaf class, outside the analysed classes, without `closed_world` in its manifest. Set `review/M4-T16c/`, which waits under its line.

Acceptance: `make t0`; `make gate`; the review approved.

### M4-T16d · [trusted] · builder-trusted — the checker for leaf classes (`frontend/own`)

Once M4-T16c and M4-T2b are merged. From M4-T16c's text:
- **The type classes:** the class condition of the value-class and owned-class rules, in the one place where M4-T1d keeps it;
- **`closed_world`:** the second trigger, in the one place where M4-T2b computes the word, with its closure over the callees.
- **Module tests** over hand-written IR, with records of subclasses: each planted fault of M4-T16c's prototype fails a test.
- **Goldens.** None of the test writer's is expected to change: their M4 classes are `final` ("The test-writer tasks"), and F9's files wait. If M4-T16d merges after M4-T2a's activation, an active part with a non-final class that nothing extends can move: one of M1 to M3, or a reviewer's. Each moved golden, header or set's result is named in the request, and is handled as M4-T2a's steps 2 to 4 do:
  - a test-writer step on this branch derives the header again;
  - a reviewer step brings a set to the text;
  - builder-trusted writes the goldens.

  All of that comes before round 1.

**Review** (`docs/reviews/M4-T16d.md`; set `review/M4-T16d/`, which waits under its line): the checker against the text, and M4-T16c's adversarial question on the code.

Acceptance:
```
./gradlew :frontend:own:test :frontend:emit:test --console=plain
bin/achates fixtures golden
make gate
AFFECTED=1 make deep
```

### M4-T16e · [untrusted] · triage, then the reviewer's confirmation — the activation of the leaf fixtures

Once M4-T2a, M4-T16d and M4-F9 are merged. The lines of M4-F9's files and of the review sets `review/M4-T16b/`, `M4-T16c/` and `M4-T16d/` name the ten tasks and M4-T16e, so they activate with this task's Done line. The steps follow M4-T2a's step 5:
1. **Merge `main`,** if `git merge-tree --write-tree HEAD main` shows no conflict.
2. **`STATUS.md`:** the Done line of M4-T16e, and the lines that name M4-T16e removed.
3. **Write the goldens and results:** `bin/achates fixtures build --out build/fixtures`; `bin/achates fixtures golden --update`; `bin/achates evidence --update`, with the newly active fixtures named.
4. **Check them:**
   - `git status --porcelain -- tests/fixtures/expected/` lists only new files, and only for the newly active parts;
   - `bin/achates fixtures golden` and `bin/achates evidence --all` pass;
   - `bin/achates fixtures lint` shows no waiting part outside `review/M4/`;
   - read the diff.
5. **`make gate` once,** in the foreground.
6. **Commit** as `M4: triage: M4-T16e: the goldens and evidence results of the leaf fixtures; the waiting lines removed`.

**A stop** is as in M4-T2a: nothing of the step is committed, and each failure goes under "Findings" with its owner:
- a header: a test-writer step on this branch;
- a reviewer's file: a reviewer step;
- a trusted module: builder-trusted, on this branch, which makes the branch a reviewed one;
- the harness: a builder step.

**Review:** `ops/finish M4-T16e` sends it to review, since it adds goldens. The reviewer confirms what round 2 of M4-T2a confirms: new files only, names and counts, the approved code's output, and each result following its header.

Acceptance:
```
bin/achates fixtures golden && bin/achates evidence --all && bin/achates fixtures lint
make gate
```

## M4-S2 · architect — checkpoint

As soon as M4-T3a, T1d and T10 are merged (M4-T11b closed with no change). Amended: M4-T1e in place of M4-T10 (decision "M4-T10c"), and the continuation waits for no task (decision "M4-T10e"):
- **`plan/coverage.toml`:**
  - `[M4]` gets the `rule:` tokens of M4-T3a's names, each `@accept` and `@reject`;
  - the conformance operations under M4-T1e's names;
  - `DUP2_X1` and `SWAP`, if M4-T1a lifts them and javac or ECJ writes them;
  - `[M4.kotlin]`, from a probe of what kotlinc writes for M4's constructs, as M3-S2 did.
- **The reducer's item 2** (decision "M4-decide", items 2 and 3).
  - *The measure:* M4-genrun1's wall time at 4 cores (`docs/runs/M4.md`). If M4-genrun1 has not ended when M4-S2 runs, this item is decided in a continuation of M4-S2 once it has.
  - *The rule:* plan item 2 (a module per program or per definition, built once by content: the emitter's layout, a trusted change) only if the step is still long, which the person set at **over 2 hours at 4 cores**.
  - *Also read:* M4-T11a's probe (`docs/notes/lean-size-probe.md`), and the lever it leaves in the Lean step: D2's `partial_fixpoint` machinery, about 21 % of it (the note, "Decided at M4-decide"). A change there is a change of D2's form (trusted; decision "D2 sealed"), not of the text.
- **The gate's reducer rule** (decision "M3-plan", item 4): the merge gates since M4-plan, with the load that `ops/gate` logs before and after each (since `473959a8`), and M4-T10b's `scripts/measure-changes.sh` against `docs/notes/budget5.md`. Amended at M4-T10e: the merge gates under `main`'s keys, and no script ("The continuation", below).
- **The review sets' CPU:** any `OVER CAP` since M4-T12, read with its throttle deltas (decision "M3-S4", item 5).
- **Waiting lines** asked for under "Needs a human".

Acceptance: `make t0`; `bin/achates coverage` (pending, exit 0).

**Result (architect, 2026-10-06; decision "M4-S2"; `docs/notes/m4-s2-checkpoint.md`).** Started under decision "M4-T10c" item 6, after `ops/finish M4-T1e`.
- *Coverage:*
  - `[M4]` gets `DUP2_X1`, the eight rules of M4 with both verdicts, `monitors` and `statics` as rejects, and the ten field operations. Not `SWAP`: javac and ECJ wrote it in none of 48 probed methods;
  - `[M4.kotlin]`: what kotlinc writes for M4's constructs, and the rules but `records`;
  - with every waiting file, 709 of 725 items are met; the 16 left are M4-F5b's, M4-F3's and M4-F7's. The gate's call exits 0 with 114 pending.
- *The reducer's item 2:* not planned.
  - M4-genrun1 is over the mark: 43.8 CPU s a unit is 3.65 h at four free cores, and the run took about 10 h.
  - The item's ceiling is under 8 % of the builds. With `partial_fixpoint` and the bridge, the measured levers are at most about 27 % of a unit, which leaves 2.7 h.
  - The levers that remain are the person's.
- *The gate's reducer rule:* no reducer yet. M4-T1e's merge gate, about 480 s, is the one single run over 450 s. Its load is in `ops/gate`'s host log. The continuation reads it with M4-T10's keys and measure. Amended at M4-T10e: it reads it under `main`'s keys.
- *The review sets' CPU:* the three `OVER CAP` readings since M4-T12 are `M1-T6` under throttling. Alone it takes about 38 CPU s: the host's.
- *Waiting lines:* the line of `OwnNullFieldReadEarly.kt` goes; no other was asked for.
- *Routed:* `ALIAS_ARGS`'s evidence and the cli's class records to M4-T15b and M4-T6; the stems to M4-F7; an exception class that the value format cannot spell to M4-T2a's step 1; t0's Gradle step to M4-T17 (new).
- **The continuation** (amended at M4-T10e; decision "M4-T10e", item 7). Before the amendment it ran after `ops/finish M4-T10`, with M4-T10b's script and the merge gates under M4-T10's keys.
  - *When.* It waits for no task, only for the loads that the operator gives ("Needs a human").
  - *What it reads.* The merge gates on `main` since M4-plan, under `main`'s keys (M3-T13d's), with their loads. M4-T1e's and M4-T4b's merges changed the runtime, so in their gates every differential, conformance and package-build result ran again.
  - *No script.* `scripts/measure-changes.sh` would measure the keys that `docs/notes/budget5.md` already measured, so it is not run.
  - *If the rule asks for a reducer* (decision "M3-plan", item 4: a merge gate on `main` over 450 s at load 8 or less). The one on record is the import closure: decision "M4-T10d", item 7, on branch `M4-T10`, a trusted change of the emitter. The continuation routes it to M5, beside `plan/M5.md` task 7, since M4 has no runtime change left.
  - No budget, cap or step moves.

  Acceptance: `make t0`.

  **Result of the continuation (architect, 2026-10-07; decision "M4-S2, continuation"; `docs/notes/m4-s2-checkpoint.md` section 9).**
  - *The loads:* 79 runs of `ops/gate` since 2026-10-05, from the operator. A gate alone puts the four-core host at a load of about 8 to 10. So the rule's "load 8" is the host's load from other work: the 1-minute load before the gate, checked against the mean over the run.
  - *The rule is met.* M4-T4b's merge gate was green in 508.7 s at load 1.73, with a mean over the run of about 10, which is the gate's own load. Four more first runs began at 8 or less and were cut at about 600 s (M4-T15a, M4-T15b, M4-T17, M4-T14), with other work coming in during them.
  - *The import closure on record would have cut neither runtime merge.* M4-T4b's `Bridge/Json.lean` and M4-T1e's `Java/Exn.lean` are in every package's import closure.
  - *Routed to M5-plan,* which chooses the reducer from the step tables of those gates (the operator gives them; "Needs a human"). M4 builds none, and no budget, cap or step moves.

## M4-T9a · [untrusted] · triage (reviewed if it writes a golden) — mutants and the gate

- `java mutation/RunCatalog.java --check-patches`, then `--splice docs/runs/M4.md` once, with M4-F4's entries among the others.
- Each entry is caught or classified (PLAN §9.5). A survivor is a test gap for the test writer, never closed by a count.
- A fixture without a golden or a result: write it, and ask a reviewer to confirm (decision "M3-T4b-done").
- `make gate` once.

Acceptance:
```
java mutation/RunCatalog.java --check-patches
java mutation/RunCatalog.java --splice docs/runs/M4.md
make gate
```

## M4-T9b · [untrusted] · triage — the acceptance record

Into `docs/runs/M4.md`:
- `plan/M4.md`'s acceptance block, once;
- each "Done when" item, with its evidence;
- the top three reason codes in the fixture and public-program sets, for M4-S3.

Acceptance:
```
make gate
bin/achates scan --classpath build/fixtures --all --report /tmp/scan.md --json /tmp/scan.json   # exit 0, or 2 as below
bin/achates coverage --milestone M4 --scan /tmp/scan.json
java --dry-run -cp <unit> <class>                                                                # for each entry of Failures
```

The scan's step (decision "M4-T9b, the scan acceptance"): the report and the JSON are written and `coverage --scan` reads the JSON. The scan exits 0, or exits 2 when each entry of Failures names a class that meets both of these:
- the pinned JDK rejects it alone: `java --dry-run` stops with a `LinkageError` before the main-method check;
- the README of its set, or its fixture's header, says that HotSpot rejects that compiler's class.

On `build/fixtures` since the review sets are built into it, exit 2 is the answer that `docs/scan.md` sections 2 and 6 and `docs/ir-spec.md` L12 require: ECJ's `review/M3-T1a/MergeFrame` and `MergeRefuse`. Any other failure is a failure of the tool, and the step fails.

## M4-S3 · architect — hand-off

`plan/M4.md`, "Hand-off":
- `STATUS.md` says the work is M5. The token is M5-S1's to set.
- The top three reason codes (M4-T9b).
- Any `assumes` word the checker needed that `assumptions.md` lacks: that is the person's.
- The leftovers routed in `docs/decisions.md`.
- M4-T10's deferral (decision "M4-T10e"): the two known gaps on `main`, findings 29 and 30, and `plan/M5.md` task 7. Also whether branch `M4-T10` is still there.

M4 does not close until M4-R2 is approved and **M4-genrun2 is green** (decision "M4-decide", item 3). If a trusted path changed on `main` after M4-genrun2's `HEAD`, M4-S3 names the change. Whether the step runs again is the person's question, as at M3-S4.

Acceptance: `make t0`.

**Result (architect, 2026-10-08; decision "M4-S3"; evidence `docs/notes/m4-s3-handoff.md`).**
- **M4 is closed, and the work is M5.**
  - Every task is merged except M4-T11b (closed), M4-T8d (closed, replaced by M4-T8e) and M4-T10a/b (deferred to M5).
  - M4-R2 is approved, and M4-T9b's acceptance record is green.
  - M4-genrun2 is green on `9693b8d4`: 516,648 of 516,648 methods pass, after one resume of five units that timed out under load.
  - M5-S1 sets the token.
- **No trusted path changed on `main` after `9693b8d4`.** M4-T5b, M4-T9a, M4-T9b and M4-genrun2 changed only the cli, the generator's near-miss path and the gate's near-miss steps. So no rerun question arises.
- **The top three reason codes:**
  - `UNKNOWN_EXTERNAL`, `UNSUPPORTED_INSN` and `UNSUPPORTED_TYPE` over the whole tree and in the fixtures;
  - in the public programs, `FLOAT` is third.
- **No `assumes` word is lacking.** The manifests use eight words, all of section 2.
- **M4-T10's deferral.**
  - Findings 29 and 30 still name nothing the project does at `1318e2a1`.
  - `plan/M5.md` task 7 carries the barrier.
  - Branch `M4-T10` (`e1d6009e`) and `wt/M4-T10` are still there, and so is branch `M4-T8d`, which the person drops.
- **M4's lessons are decision "M4-S3", items 6 to 12.** Rules 1 to 5 and a builder task are in `plan/M5.md`, "Carried from M4-S3". The leftovers of `STATUS.md` are routed to `plan/M5.md`, `plan/C1.md` and `plan/M7.md` (item 13).

## M4-genrun1, M4-genrun2 · [untrusted] · triage — the deep tier's generator step at scale (the person's step)

Decision "M4-decide", item 3: the person's decision of 2026-10-05, which replaces decision "M4-plan", item 7. Each runs as M3-genrun did (`docs/runs/M3.md`, "M3-genrun").
- **When.**
  - **M4-genrun1:** once, after M4-T11d, M4-T14 and M4-T11c are merged. It is the deep evidence of the new build settings over every unit. Its wall time is M4-S2's measure for the reducer's item 2: the step is still long over 2 hours at 4 cores.
  - **M4-genrun2:** once, after M4-T5a is merged, so with `m4` programs (classes and calls). **M4 closes only when it is green.**
- **Where.** A triage session on its own branch, in a container of 4 cores at a low CPU weight. The operator sets both when starting it ("Commands").
- **The command.**
  - First `./gradlew -q :frontend:cli:installDist`, and `lake build AchatesExec` in `lean/`.
  - Then `tier_deep`'s step, unchanged: 9,999 programs, a fresh seed (the day's), `--gen-chunk 25`, the quick profile. It runs at M4-T11c's low priority, by the command `docs/testing.md` gives.
  - Never a lower count, another chunk size or another profile.
- **Resume.** If the session or the container stops, a continuation runs the same command with the same seed, and the memoized units are not run again. An environment error in a unit, such as M3's race, is resumed once the same way.
- **Record.** Write a section of `docs/runs/M4.md` per run, as M3-genrun's: the table, the wall time and CPU, the host's load, `HEAD`, the seed and the logs. Update the "Last deep run" line. This is one step, not the tier, so there is no `verified/` update.
- **Not green:** a mismatch, a timeout, a method not modeled, or an error left after the resume.
  - File it under "Failures under triage" and classify it (PLAN §9.6). Do not run the step again to gain confidence.
  - A timeout on a method that updates a structure in a loop is read first against `compiler.reuse = false` (decision "M4-decide", item 1): build that one package with the setting off, and nothing else.

Acceptance: the command exits 0, after the resume if there was one; its section in `docs/runs/M4.md`.

---

## The test-writer tasks

**What every F task reads.**
- `docs/fixture-format.md`, `tests/fixtures/CATALOG.md`;
- `docs/ir-spec.md` (from M4-T1a), `docs/ownership.md` (from M4-T3a), `docs/naming.md` (from M4-T4a, where a task says so);
- PLAN §3, §7, §8, §9.3 and §9.4;
- the JVMS, and the Java and Kotlin language specifications.

It never reads the paths in "Every task", "The test writer's reading".

**How the headers are made.**
- Verdicts, reasons, evidence and witnesses come from the rule texts, never from the tool or from this file.
- `covers` tokens are those of `plan/coverage.toml` (`[M4]`); the `rule:` tokens are M4-T3a's names, which M4-S2 adds.
- A Java file and its Kotlin twin share a stem. Where Kotlin cannot write the construct, say so in the catalog and write no twin.
- Each F branch merges when its gate is green; its files wait under the lines listed. A file that does not fit its list is a question for the architect ("Every task").
- **Classes are `final`** (decision "M4-leaf"). In every F task but M4-F9, a class whose fields, constructors or instance methods a part uses is declared `final` in Java (Kotlin's classes are final unless `open`), unless the entry's feature is about a class that is not final.
  - A class that is not final and that nothing extends is M4-F9's construct.
  - An entry elsewhere that is about a non-final class gives it the subclass, or the `abstract`, that its feature names.
  - This keeps each part's construct what its entry says while M4-T16c's rule is pending.

### M4-F1a · [untrusted] · test-writer — ownership: fields, call sites, identity, monitors, statics

At least 50 ownership fixtures over F1a and F1b together (`plan/M4.md`), with accept and reject shapes for every rule that M4-T3a writes, and evidence, in Java and in Kotlin where possible. Here, catalog §3.1 to §3.4, §3.6 and §3.7. The constructs `plan/M4.md` names:
- `x.add(x)` where `add` writes `this`;
- storing a parameter's array into a field;
- returning an internal array;
- a ternary over two parameter paths;
- `tab[i] = tab[j]` (M3 has the array form, `OwnTabIJ`; write the forms through a field);
- static array writes;
- `a == b` on objects;
- mutual recursion.

Also:
- the field forms of the M3 rules, the nine entries that M3-F1 marked M4: `OwnParamWriteInPlace`, `OwnStoreFieldFromField`, `OwnStoreParamToField`, `OwnReturnField`, `OwnFreshMoveField`, `OwnFreshMoveThenWrite`, `OwnMoveTwice`, `OwnMoveThenReturn` and `OwnAmbigTernary` ("Carried from M3-plan");
- call sites and summaries;
- identity, including an identity hash;
- monitors;
- statics.

**Where it writes:** `tests/fixtures/{java,kotlin}/ownership/`. **Waits**, Java and Kotlin twin:
- §3.1: `OwnParamWriteInPlace`, `OwnStoreFieldFromField`, `OwnStoreParamToField`, `OwnStoreToTwoFields`, `OwnReturnField`, `OwnReturnThis`, `OwnReturnFieldOfParam`;
- §3.2: `OwnFreshMoveField`, `OwnFreshMoveThenWrite`, `OwnCtorFreshField`, `OwnMoveTwice`, `OwnMoveThenReturn`;
- §3.3: `OwnAmbigTernary`;
- §3.4: `OwnArgsSelf`, `OwnArgsSelfReadOnly`, `OwnArgsDisjoint`, `OwnArgsSameArray`, `OwnArgsInterior`, `OwnArgsSameRow`, `OwnArgsFreshAndParam`, `OwnSummaryTransitive`, `OwnSummaryReadOnlyChain`, `OwnSummaryMutualWrite`, `OwnSummaryMutualRead`, `OwnSummarySelfRecursion`;
- §3.6: `OwnIdentityEq`, `OwnIdentityNe`, `OwnIdentityHashCode`, `OwnIdentityObjectHash`, `OwnIdentityNullTest`;
- §3.7: `OwnMonitorBlock`, `OwnMonitorMethod`, `OwnMutableStaticCounter`, `OwnMutableStaticStore`, `OwnStaticArrayWrite`, `OwnStaticArrayWriteLocal`, `OwnStaticArrayWriteNested`.

### M4-F1b · [untrusted] · test-writer — ownership: nullness, dispatch, type classes, exceptions, records

Catalog §3.8 to §3.11. The constructs `plan/M4.md` names:
- a field that may hold `null`;
- `throw new IllegalArgumentException("x")`;
- a record used as a value;
- a call of a record's `equals`.

Also:
- a class whose superclass chain has `java.lang.Error`, thrown, beside a `throw` of the JDK's own `Error` classes (decision "M3-T9c"): the new entry `OwnExnErrorChain` (add it to §3.11);
- dispatch through final classes, private methods, a single target found by class-hierarchy analysis, interfaces with one and with two implementations, overrides and abstract methods;
- the type classes of §3.10.

`OwnDispatchFinalMethod` and `OwnTypeNonFinal` are M4-F9's, not this task's (decision "M4-leaf"). So is any class of a fixture here that is not final and that nothing extends; where an entry here needs a non-final class, give it a subclass, or make it abstract, as its feature says.

**Where it writes:** `tests/fixtures/{java,kotlin}/ownership/`.
- **Waits**, Java and Kotlin twin:
  - §3.8: `OwnFieldAllPaths`, `OwnNullFieldUnset`, `OwnNullFieldReadEarly`, `OwnNullFieldSetter`;
  - §3.9: `OwnDispatchFinalClass`, `OwnDispatchPrivate`, `OwnDispatchCha`, `OwnDispatchInterfaceOne`, `OwnDispatchOverride`, `OwnDispatchInterfaceTwo`, `OwnDispatchAbstract`;
  - §3.10: `OwnTypeImmutableValue`, `OwnTypeImmutableNested`, `OwnTypeFinalMutable`, `OwnTypeObject`, `OwnTypeInterface`, `OwnTypeString`, `OwnTypeBoxed`, `OwnTypeGeneric`, `OwnTypeFinalFieldMutableObj`;
  - §3.11: `OwnExnThrowFresh`, `OwnExnAppClass`, `OwnExnAppSetsField`, `OwnExnErrorChain`.
- **Waits**, Java only: `OwnNullFieldNull`, `OwnNullFieldMaybe`, `OwnExnThrowNonFresh`, `OwnRecordValue`, `OwnRecordEquals`, `OwnRecordHashCode`, `OwnRecordToString`.
- **Waits**, Kotlin only: `OwnKtNullableField`, `OwnKtLateinit`, `OwnKtValNonNull`.

### M4-F2 · [untrusted] · test-writer, then a triage step and a reviewer step — the first mined public programs

After M4-T8a, M4-T8b, M4-T8e with its reviewer step (rule 3 by reviewed readings; decisions "M4-T8c" and "M4-T8e") and the activation (M4-T2a merged), and after M4-T16d, so that Achates sorts the programs with the leaf rule in place and no header moves later (decision "M4-leaf"):
- **The sets.** Run the adapter over the pinned SV-COMP sets of catalog §7 (`jbmc-regression`, `jpf-regression`, `algorithms`). Copy only what the license check passes, with its LICENSE file and `SOURCE.md`, into `tests/fixtures/public/<set>/<OrigClass>/`. Anything unclear is skipped (PLAN §11.6).
- **The headers.** Each program is sorted by Achates into accept and reject fixtures, as `plan/M4.md` says, and is kept only if its evidence passes (PLAN §9.4).
  - Where a reject's evidence is `none`, confirm from `docs/ir-spec.md` and `docs/ownership.md` that the method has the construct that the reason names.
  - A disagreement is a finding, never a header written to match.
- **Triage step:** the goldens and evidence results of the new active fixtures.
- **Reviewer step:** the goldens are the approved pipeline's output, and each result follows its header.

These files do not wait: the pipeline is complete when this task starts.

### M4-F3 · [untrusted] · test-writer — Java-to-Rust pitfalls with objects

`plan/M4.md`: null handling and defensive copies; catalog §5. Also the comparisons with `null` of decision "M3-T1c-nullcmp" ("Carried from M3-T1c"):
- `t == a`, where `t` is a local that holds only `null`;
- `null == o` on an object.

`null == a` on an array stays `PitNullFirst`, whose header M4-T2a's test-writer step derives again.

**Where it writes:** `tests/fixtures/{java,kotlin}/pitfall/`.
- **Waits**, Java and Kotlin twin: `PitObjDefensiveCopy`, `PitObjEqualsLike`.
- **Waits**, Java only: `PitNullFieldRead`, `PitNullDefensiveCopy`, and the new `PitNullFirstLocal` and `PitNullFirstObject` (add both to §5).

### M4-F4 · [untrusted] · test-writer step, then a builder step, then a reviewer step — mutant entries for the checker and the emitter

`plan/M4.md`, in the kinds the catalog has (decision "M3-mutkinds"):
- the rule for arguments whose paths may overlap at a call site, switched off;
- a summary merge that drops a write;
- `this` dropped from a returned tuple.

The steps:
- **Test-writer step,** after M4-T3a and M4-T4a. Write the entries in `mutation/catalog.toml`, from `docs/ownership.md` and `docs/naming.md`. Name each entry's `caught_by` from the fixtures and suites that should catch it. A bug that no kind can plant is a finding for a builder, not something to write around.
- **Builder step,** after M4-T2b and M4-T4b, `main` merged first: the patches of the `java-patch` entries; `--check-patches --with-waiting`; the gate.
- **Reviewer step:** each patch against its entry (`docs/reviews/M4-F4.md`). M4-T9a runs the entries.

Acceptance: `java mutation/RunCatalog.java --self-test`; `java mutation/RunCatalog.java --check-patches --with-waiting` (builder step); `make gate`.

### M4-F5a · [untrusted] · test-writer — the JVMS fixtures of M4: objects, fields, constructors, exits

Catalog §1.1, §1.10, §1.11 and §1.14:
- a String constant into an exception constructor;
- `dup_x1` over a field store;
- `new` and `getfield`;
- fields of each type: `int`, `long`, `byte`, `short`, `char`, `boolean` (D10), an array, another final class;
- defaults; constructor chaining; `Object.<init>`; instance initialisers;
- an immutable value class; a static nested class;
- throws: fresh, of the JDK's classes, checked, of an application's class, conditional.

**Where it writes:** `tests/fixtures/{java,kotlin}/spec/`.
- **Waits**, Java and Kotlin twin: `ConstStringToExn`, `StackDupField`, `ObjNewGet`, `FieldInt`, `FieldLong`, `FieldByte`, `FieldShort`, `FieldChar`, `FieldBoolean`, `FieldArray`, `FieldDefaults`, `FieldNestedObject`, `CtorChain`, `CtorObjectInit`, `CtorInstanceInit`, `ImmutableValue`, `StaticNestedClass`, `ThrowFresh`, `ThrowJdk`, `ThrowAppExn`, `ThrowConditional`.
- **Waits**, Java only: `ThrowChecked`.

### M4-F5b · [untrusted] · test-writer — calls, overloads, narrow arguments, catalog §2's M4 entries

After M4-T4a (the overload suffix). It covers catalog §1.13, §1.17 and §2.
- **Calls:** `invokevirtual` on a final class, private methods, a single target by class-hierarchy analysis, an interface with one implementation, `super.m()`, the JDK exception constructors. Also calls that pass or return arrays, narrow values or `void` (`CallVoid`, `CallReturnsArray`; "Carried from M3-plan"). A final method of a non-final class (`CallFinalMethod`) is M4-F9's (decision "M4-leaf").
- **A `boolean` argument** (`CallBoolArg`, "Carried from M3-plan"), and **`byte`, `short` and `char` arguments** (the new `CallNarrowArgs`): each argument taken from a conversion, an array load, a parameter of the caller, a call's result and arithmetic.
- **An assembler listing** that passes an `int` outside the parameter's type: the new `CallNarrowArgRange.asm`.
- **Overload pairs by each kind of type** ("Carried from M3-S4"): narrow, array, `void` and class types. These are the new `NamesOverloadNarrow`, `NamesOverloadArray`, `NamesOverloadVoid` and `NamesOverloadClass`.
- **Catalog §2's M4 entries:** `synchronized` blocks and methods, `checkcast`, `instanceof`, collections, maps, string operations, string parameters, a `switch` on a string, boxing, `assert`, an interface with several implementations.

**Where it writes:** `tests/fixtures/{java,kotlin}/spec/`.
- **Waits**, Java and Kotlin twin: `CallBoolArg`, `CallVoid`, `CallReturnsArray`, `CallInstance`, `CallPrivate`, `CallCha`, `CallInterfaceSingle`, `CallSuper`, `CallExnCtor`, `CallNarrowArgs`, `NamesOverloadNarrow`, `NamesOverloadArray`, `NamesOverloadVoid`, `NamesOverloadClass`, `UnsupSynchronizedBlock`, `UnsupSynchronizedMethod`, `UnsupCollection`, `UnsupMap`, `UnsupStringOps`, `UnsupStringParam`, `UnsupStringSwitch`, `UnsupBoxing`, `UnsupAssert`, `UnsupInterfaceMulti`.
- **Waits**, Java only: `UnsupCheckcast`, `UnsupInstanceof`.
- **Waits**, assembler: `java/spec/CallNarrowArgRange.asm`.
- Add the new entries to §1.13 and §1.17.

### M4-F6 · [untrusted] · test-writer — tricky source with objects; Kotlin's `step` forms

Catalog §4.1:
- recursion over an array, and varargs ("Carried from M3-plan");
- methods called on objects, and a builder style.

Kotlin ranges with `until … step` and with a variable stride (decision "M2-plan2", item 3; "Carried from M2-plan"): new `KtStepUntil` and `KtStepVariable` in §4.2. `KtStep`'s own header is derived again by M4-T2a's test-writer step.

**Where it writes:** `tests/fixtures/{java,kotlin}/tricky/`.
- **Waits**, Java and Kotlin twin: `RecursionArray`, `ObjectMethodCalls`, `ObjectBuilderStyle`.
- **Waits**, Java only: `ArrVarargs`.
- **Waits**, Kotlin only: `KtStepUntil`, `KtStepVariable`.

### M4-F7 · [untrusted] · test-writer — conformance cases for M4

A case file for each M4 operation under M4-T1e's names (catalog §6: `getfield` and `putfield`, the exception classes, `Object.<init>`), with edge values per `docs/conformance-format.md` as M4-T1f extends it. Also D10's cases:
- `putfield` of each narrow type;
- `bastore` into a `boolean[]` in a class file of version 49 or 50 ("Carried from M3-T9c").

**Amended at M4-S2** (decision "M4-S2", items 1 and 3; M4-T1e's finding). The stems are the ten operations of `docs/naming.md` "Fields (M4)" without `Java.`, as `plan/coverage.toml` `[M4]` asks: `getfield`, `getfieldZ`, `getfieldB`, `getfieldS`, `getfieldC`, `putfield`, `putfieldZ`, `putfieldB`, `putfieldS` and `putfieldC`. The catalog's rows `exn-classes` and `obj-init` have no operation: the IR drops an exception's constructor and message, and `Object.<init>` is no node (`docs/ir-spec.md` L33, L35). So mark the two rows of §6 as having no stem, with that reason, and write no case for them.

These are not fixtures, so there are no waiting lines. The branch merges after M4-T1f.

Acceptance: `bin/achates conformance --check-cases`; `make gate`.

### M4-F8 · [untrusted] · test-writer — constructs the reviewers asked for in M2 and M3

The open entries under "Findings" (owner: the test writer):
- a method with no parameter that loops forever, beside one that answers;
- `tailrec` with a loop and a `Long`;
- a user's `inline fun` with a local of its own, called twice in one expression;
- a `when` with 25 or more range arms;
- `x in 5..10` and `x !in a..b` as expressions.

They are new entries in M4, so their headers say `milestone: M4` and they wait like the rest. Close the entries in "Findings" when the files are in.

**Where it writes:** `tests/fixtures/{java,kotlin}/tricky/`.
- **Waits**, Java and Kotlin twin: `LoopForeverBeside`.
- **Waits**, Kotlin only: `KtTailrecLoopLong`, `KtInlineLocalTwice`, `KtWhenManyRanges`, `KtRangeInExpr`.

### M4-F9 · [untrusted] · test-writer — classes that are not final (leaf classes)

Decision "M4-leaf". After M4-T16c is merged: the headers come from `docs/ownership.md` as M4-T16c amends it, `docs/ir-spec.md` 2.6 as M4-T16b amends it, and `docs/promise/assumptions.md` (v2) for `closed_world`. Catalog §1.13, §3.9, §3.10 and §4. The constructs:
- a mutable class that is not final, as a parameter, as `this` of its own instance methods, and built by its constructor;
- the same class with every field `final` and of a primitive type, as a parameter and as a result;
- `invokevirtual` of a method of such a class that is neither private nor final, and of a `final` method of it;
- a final class with a field whose type is such a class, passed to a method that reads only another field of the final class;
- a static method that builds such an object with `new` and returns it;
- the same class with a subclass in the same fixture that no part names, as a parameter;
- the Kotlin twins, with `open class` and `open fun`.

Every class of a fixture here that the entry is not about is `final`.

**Entries.**
- Moved here from F1b and F5b (their plans in the catalog stay): `OwnDispatchFinalMethod` (§3.9), `OwnTypeNonFinal` (§3.10), `CallFinalMethod` (§1.13).
- New: `OwnDispatchLeaf` (§3.9), `OwnTypeLeafValue`, `OwnTypeLeafField`, `OwnTypeLeafCtor`, `OwnTypeLeafExtended` (§3.10), `CallLeaf` (§1.13). Add them to the catalog.
- `OwnKtOpenClass` (§4, planned for M6): write it now, as an M4 entry, or mark it in the catalog as covered by `OwnTypeNonFinal.kt`.

**Where it writes:** `tests/fixtures/{java,kotlin}/ownership/` and, for the `Call…` entries, `tests/fixtures/{java,kotlin}/spec/`.
- **Waits**, Java and Kotlin twin, under lines that name the ten tasks and M4-T16e:
  - `ownership/`: `OwnDispatchFinalMethod`, `OwnTypeNonFinal`, `OwnDispatchLeaf`, `OwnTypeLeafValue`, `OwnTypeLeafField`, `OwnTypeLeafCtor`, `OwnTypeLeafExtended`;
  - `spec/`: `CallFinalMethod`, `CallLeaf`.
- **Waits**, Kotlin only: `kotlin/ownership/OwnKtOpenClass.kt`, if written.
- M4-T16e activates them.

## Every F task's acceptance

```
bin/achates fixtures lint && bin/achates fixtures build --out build/fixtures
make gate
```
Until the activation, the files on a "waits" list print `waiting`. Their build and lint run now; `--with-waiting` judges them as if every task were done.

## Reviewer scope

- **Trusted branches:** M4-T1a (with T1b), T3a, T1c, T1d, T2b, T1e, T4a, T4b, T2a (rounds 1 and 2), T3b (M4-T11b closed with no change), and task 16's T16b, T16c and T16d. The adversarial question of `plan/M4.md` is put to M4-T1d and M4-T2b for their parts, and to M4-R2 for the whole checker, the leaf rule included. M4-T2a's round 1 also attacks rule 4 of the class set (decision "M4-leaf").
- **Reviewer steps before round 1, on trusted branches:**
  - M4-T4b: the re-emitters and `M3-D2spike`;
  - M4-T2a: the sets that pin M3's refusals;
  - M4-T16d: any set whose result the leaf rule moves.
- **Reviewer steps on untrusted branches:**
  - M4-T10: stale keys, with `review/M3-T13a` (deferred to M5, decision "M4-T10e");
  - M4-T6: evidence;
  - M4-F4: each patch against its entry;
  - M4-F2: the goldens of the public fixtures;
  - M4-T9a: a golden, if it writes one;
  - M4-T16e: the goldens of the leaf fixtures (its `ops/finish`).
- **Promise-package reviews:** M4-T16a's reviewer step (`docs/reviews/promise-v2.md`) and second-opinion step (`docs/reviews/promise-v2-second.md`), beside each other, neither reading the other; then their quick checks of round 2 (`promise-v2-r2.md`, `promise-v2-second-r2.md`).
- **Reviewer tasks:** M4-R1 (`review/M2-T2a`) and M4-R2 (the whole checker, `review/M4/`).

## Where each "Carried from" item of `plan/M4.md` went

| Item | Where |
|---|---|
| M2-plan: instance calls, `invokespecial`, `invokevirtual`, dispatch, summaries on M2's calls | M4-T1a (text), M4-T2a (lifter), M4-T2b (checker) |
| M2-plan2: Kotlin `step` ranges, `KtStep` | `KtStep`'s header: M4-T2a's test-writer step. `until … step` and the variable stride: M4-F6. The standard library's callee: M4-T1a's 7.1 (the platform), and M5's library models |
| M3-plan: the field forms of the M3 rules | M4-F1a |
| M3-plan: calls that pass or return arrays, narrow values, `void` | M4-T1a (L19), M4-T2a, M4-T2b; M4-F5b (`CallVoid`, `CallReturnsArray`), M4-F6 (`RecursionArray`, `ArrVarargs`) |
| M3-plan, M3-T9a: `CallBoolArg`; `boolean`, `byte`, `short`, `char` arguments | Decision "M4-plan", item 5b; M4-T1a, M4-T2a; M4-F5b (`CallBoolArg`, `CallNarrowArgs`, `CallNarrowArgRange.asm`); `CallStatic`'s `callPick`: M4-T2a's test-writer step |
| M3-D2: sealed operations, `AchatesProof.Sealed`'s namespace, `review/M3-D2spike` for objects; a class's methods are package functions | M4-T1e; M4-T4b's reviewer step; M4-T4a, M4-T4b |
| M3-T9a: `this` and object parameters, footprints, `nonnull` over fields | M4-T3a (text), M4-T1d |
| M3-T9a: `closed_world` exactly when class-hierarchy analysis resolves a call | M4-T3a, M4-T2a (the IR's record), M4-T2b |
| M3-T9a: call sites; a callee's words are not the caller's | M4-T3a, M4-T2b |
| M3-T9a: the input builder of 9.1 | M4-T15b |
| M3-T9a: constructors start from a default-initialised object | M4-T4a, M4-T4b |
| M3-T9a: the monitor's shape rule over footprints; immutable objects shared | M4-T15b |
| M3-T9c: no model throws an `Error` (the chain rule) | M4-T1a, M4-T1c; M4-F1b (`OwnExnErrorChain`) |
| M3-T9c: narrow fields; D10's case for four types and `bastore` in a version 49 or 50 class file | M4-T1a (text), M4-T1c; M4-T1f (harness), M4-F7 (cases); M4-F5a (`Field*`) |
| M3-T9c: the constructed object is the result; 9.1's sentence; the tuple's layout | M4-T15b (`docs/fixture-format.md`), M4-T4a (`docs/naming.md`) |
| M3-T9c, M3-T9d: `closed_world` and "outside", directly or not | M4-T1a (7.1), M4-T2a; M4-T7 (a scan whose filter leaves out an overrider) |
| M3-T9c: task 8 and licenses | M4-T8a (pin, matcher, gate check), M4-T8b, M4-F2 |
| M3-T9d: an instance method entered whatever the state of its class | Nothing to build (`plan/M4.md` says so) |
| M3-T9d: `clinit_ok` and `new` | M4-T1a, M4-T3a |
| M3-S2: `[M4]` asks `MONITOR` and `UNSUPPORTED_TYPE` | `plan/coverage.toml` `[M4]`, written at M4-plan |
| M3-S2: `checkcast` to an array type | Decision "M4-plan", item 5a; M4-T1a, M4-T1c; `ArrLength` and `ArrNested`: M4-T2a's test-writer step |
| M3-S2: a lone surrogate in a `detail` | M4-T1a (sections 7 and 9), M4-T1c, with the reviewer's hand-made class file in M4-T1c's review |
| M3-T1c: `if_acmp<cond>` with a `null` operand; `IDENTITY` | M4-T1a (the step of the sorting, the reasons beside), M4-T1c; `PitNullFirst`: M4-T2a's test-writer step; `t == a`, `null == o`: M4-F3 |
| M3-S4: the generator step's reducer, item 1 | M4-T11a; M4-T11b closed with no change, and M4-T11d takes the probe's lever (decision "M4-decide") |
| M3-S4: reducer item 2 | M4-S2 decides from M4-genrun1: "long" is over 2 hours at 4 cores (decision "M4-decide") |
| M3-S4: reducer item 3 | M4-T11c (`tier_deep`); the host: M4-genrun1 and M4-genrun2, a triage session at 4 cores and low CPU weight (decision "M4-decide") |
| M3-S4: task 5 bounded as `m3` | M4-T5a |
| M3-S4: the overload suffix | M4-T4a (text), M4-T4b (`LeanNames`, `FunctionNames`), M4-T4b's reviewer step (the re-emitters); M4-F5b (pairs) |
| M3-S4: `achates lean` and the manifest's verdicts | M4-T13 |
| M3-S4: a method of the platform that the closure lifts | Decision "M4-plan", item 5c; (a), confirmed by the person on 2026-10-05 (decision "M4-decide", item 4); M4-T1a (7.1), M4-T2a, and M4-T2a's reviewer step for `review/M3-T1a/Intrinsics` |
| M3-S4: the gate's reading of a set over its cap | M4-T12 |
| M3-S4: the sentence of `docs/conformance-format.md` section 3 | M4-T1f |
| M3-close: the unit build that raced `AchatesExec` | M4-T14 |
| Task 10 | M4-T10a, M4-T10b; deferred to M5, not merged (decision "M4-T10e"; `plan/M5.md`, task 7) |

## Commands

What the operator runs (RUNBOOK §1, §2), in "Order"'s order, four at a time.
```
ops/agent -d triage M4-S1 start
ops/agent -d builder M4-T10 start                  # M4-T10a; then: ops/agent -d builder M4-T10 continue "M4-T10b (plan/M4-tasks.md)."
                                                   # then: ops/agent reviewer M4-T10 "Reviewer step of M4-T10 (plan/M4-tasks.md)."; then: ops/finish M4-T10
                                                   # deferred to M5 at M4-T10e (decision "M4-T10e"): round 6 does not run in M4, and ops/finish M4-T10 is not run;
                                                   # branch M4-T10 stays until the person drops it (plan/M5.md, task 7, reads it)
ops/agent -d builder-trusted M4-T1a start          # then: ops/agent -d builder-trusted M4-T1a continue "M4-T1b: frontend/ir for the M4 constructs (plan/M4-tasks.md)."; then: ops/finish M4-T1a
ops/agent -d builder-trusted M4-T11a start
ops/agent -d builder M4-T14 start
ops/agent -d builder-trusted M4-T3a start          # from M4-T1a's spec commit, read with git show; it merges after M4-T1a
                                                   # M4-T11b: closed with no change, never started (decision "M4-decide")
ops/agent -d builder M4-T11d start
ops/agent -d builder M4-T11c start                 # beside M4-T11d (M4-T14 is merged)
ACHATES_DOCKER_ARGS="$ACHATES_DOCKER_ARGS --cpus=4 --cpu-shares=<low>" ops/agent -d triage M4-genrun1 start
                                                   # after ops/finish M4-T11d and M4-T11c; <low>: under Docker's default 1024, the operator's value
                                                   # if it stops: the same variable, ops/agent -d triage M4-genrun1 continue "Resume the step with the same seed (plan/M4-tasks.md)."
ops/agent -d builder-trusted M4-T1e start          # merged; it did not wait for M4-T10 (decisions "M4-T10c" and "M4-T10e")
ops/agent -d builder-trusted M4-T1c start          # review approved; never ops/finish M4-T1c: it reaches main with M4-T2a
ops/agent -d builder-trusted M4-T1d start
ops/agent -d builder-trusted M4-T2b start          # after ops/finish M4-T1d
ops/agent -d builder M4-T15a start
ops/agent -d builder M4-T15b start
ops/agent -d builder M4-T6 start                   # then: ops/agent reviewer M4-T6 "Reviewer step of M4-T6 (plan/M4-tasks.md)."
ops/agent -d builder-trusted M4-T4a start          # after ops/finish M4-T1a and M4-T3a; it merges after M4-T1e and M4-T15a
ops/agent -d builder-trusted M4-T4b start          # then: ops/agent reviewer M4-T4b "Reviewer step of M4-T4b (plan/M4-tasks.md): the re-emitters and M3-D2spike learn the object forms."; then: ops/finish M4-T4b
ops/agent -d test-writer M4-F5a start              # then F1a, F1b, F3, F6, F8, F5b, F7, one at a time; F9 after ops/finish M4-T16c
ops/agent -d test-writer M4-F4 start               # the test-writer step; then: ops/agent -d builder M4-F4 "Builder step of M4-F4 (plan/M4-tasks.md): merge main first; the patches; the gate."
                                                   # then: ops/agent -d reviewer M4-F4 "Reviewer step of M4-F4 (plan/M4-tasks.md)."; then: ops/finish M4-F4
ops/agent -d reviewer M4-R1 start
ops/agent -d builder M4-T12 start
ops/agent -d builder M4-T13 start
ops/agent -d builder M4-T17 start                  # new at M4-S2 (decision "M4-S2", item 8)
ops/agent -d builder M4-T1f start
ops/agent -d builder M4-T7 start
ops/agent -d builder M4-T8a start
ops/agent -d builder M4-T8b start
                                                   # M4-T8c, promise v3 (licenses rule 3; decision "M4-T8c"): the draft is committed on branch M4-T8c; then the two reviews,
                                                   # one after the other on the branch (the second starts once the first has ended and committed); both done, 2026-10-06:
ops/agent reviewer M4-T8c "Promise-package review v3: the reviewer step of M4-T8c (plan/M4-tasks.md). Follow the promise-package section of your role prompt, starting from git diff main...HEAD -- docs/promise/, and write docs/reviews/promise-v3.md."
ops/agent promise-second-opinion M4-T8c "Promise-package review v3, second opinion: the second-opinion step of M4-T8c (plan/M4-tasks.md). Follow the promise-package section of your role prompt, starting from git diff main...HEAD -- docs/promise/, and write docs/reviews/promise-v3-second.md. Do not read docs/reviews/promise-v3.md."
                                                   # round 2 (the person's "yes" of 2026-10-05, about 20:00): ops/agent -d architect M4-T8c continue "Revise promise v3, round 2 ..." (done);
                                                   # then the two quick checks of round 2, one after the other (the second starts once the first has ended and committed):
ops/agent reviewer M4-T8c "Promise v3, the reviewer's quick check (round 2) of M4-T8c (plan/M4-tasks.md, M4-T8c, 'The quick checks'). Read git diff 87004b95...HEAD -- docs/promise/, docs/promise/licenses.md where the diff touches it, docs/reviews/promise-v3.md, the M4-T8d section of plan/M4-tasks.md, and the lead of section 8 and sections 8.1, 8.2 and 8.4 to 8.7 of docs/notes/promise-v3-summary.md; do not read docs/reviews/promise-v3-second*.md or section 8.3 of the note. Confirm only whether F1 to F5 are closed by the text: closed, or not closed and the sentence that leaves it open. No new findings, no fixture, no gate. Write docs/reviews/promise-v3-r2.md and point to it from docs/reviews/promise-v3.md."
ops/agent promise-second-opinion M4-T8c "Promise v3, the second opinion's quick check (round 2) of M4-T8c (plan/M4-tasks.md, M4-T8c, 'The quick checks'). Read git diff 87004b95...HEAD -- docs/promise/, docs/promise/licenses.md where the diff touches it, docs/reviews/promise-v3-second.md, the M4-T8d section of plan/M4-tasks.md, and the lead of section 8 and sections 8.1 and 8.3 to 8.7 of docs/notes/promise-v3-summary.md; do not read section 8.2 of the note, docs/reviews/promise-v3.md or docs/reviews/promise-v3-r2.md. Confirm only whether S1 to S6, O1 and O2 are closed by the text: closed, or not closed and the sentence that leaves it open. No new findings, no fixture, no gate. Write docs/reviews/promise-v3-second-r2.md and point to it from docs/reviews/promise-v3-second.md."
                                                   # the person alone: read docs/notes/promise-v3-summary.md (section 8 for round 2), git diff main...M4-T8c -- docs/promise/, both reviews and both quick checks; to approve, on the host:
                                                   #   cd wt/M4-T8c && scripts/approve-promise.sh && git add docs/promise/APPROVED.lock && git commit -m "M4: promise: approve v3" --trailer "Role: human"
                                                   # round 3 instead: ops/agent -d architect M4-T8c continue "Revise promise v3, round 3: <what> (plan/M4-tasks.md)."; then the two quick checks again, one after the other (promise-v3-r3.md, promise-v3-second-r3.md)
ops/finish M4-T8c                                  # after the person's approval commit; first check that promise-v3-r2.md and promise-v3-second-r2.md are committed
ops/agent -d builder M4-T8d start                  # after ops/finish M4-T8c; before M4-F2
ops/agent reviewer M4-T8d "Reviewer step of M4-T8d (plan/M4-tasks.md, M4-T8d, 'The reviewer step')."   # after the builder's commit on branch M4-T8d; a fix: ops/agent builder M4-T8d "Fix of the reviewer's findings of M4-T8d (plan/M4-tasks.md)."
ops/finish M4-T8d                                  # after the reviewer step; before M4-F2. Not run: rejected after three rounds (decision "M4-T8e")
                                                   # M4-T8e (decision "M4-T8e"; round 4 for the person): first decision M4-T8e to main, from the last commit of branch M4-T8d:
ops/agent -d architect M4-replan8e "Bring decision M4-T8e to main (plan/M4-tasks.md, 'Amended at M4-T8e'): git cherry-pick the last commit of branch M4-T8d, whose subject starts 'M4: plan: decision M4-T8e'. It holds only architect paths. Keep every change main has. In STATUS.md keep main's lines and take that commit's changes to the M4 block (Amended at M4-T8e), to the M4 task list, to the answered M4-T8c entry and to Needs a human (its M4-T8e entries); leave out every other line of branch M4-T8d: STATUS.md merges with the union driver, which brings back lines that main removed (at least M4-T8d's line under Tasks in progress and the answered entry 'should M4 take non-final classes and inheritance as types?'), so check git diff main -- STATUS.md and remove them. make t0; commit."
ops/finish M4-replan8e
ops/agent reviewer M4-T8e "Reviewer step 0 of M4-T8e (plan/M4-tasks.md, M4-T8e, 'Reviewer step 0'): bring docs/reviews/M4-T8d.md and the set from branch M4-T8d, the set as tests/fixtures/review/M4-T8e; drop must from the nine trees decision M4-T8e names; the floor; no new probe, no gate. Commit."
ops/agent -d builder M4-T8e start                  # after the reviewer's step 0; the builder's round 4 ('The builder (round 4)'), ending with the request in docs/reviews/M4-T8e.md
ops/agent reviewer M4-T8e "Reviewer step of M4-T8e, round 4 (plan/M4-tasks.md, M4-T8e, 'The reviewer step (round 4)')."   # after the builder's request is committed
ops/finish -f builder M4-T8e                       # a rejection goes to: ops/agent builder M4-T8e fix; then the reviewer again (review); at most three rounds; then ops/merge; before M4-F2
                                                   # task 16, leaf classes (decision "M4-leaf"), beside the rest:
ops/agent -d architect M4-T16a start               # after ops/finish M4-leaf: the promise v2 draft and its summary
ops/agent -d reviewer M4-T16a "Promise-package review v2: the reviewer step of M4-T16a (plan/M4-tasks.md). Follow the promise-package section of your role prompt, starting from git diff main...HEAD -- docs/promise/, and write docs/reviews/promise-v2.md."
ops/agent -d promise-second-opinion M4-T16a "Promise-package review v2, second opinion: the second-opinion step of M4-T16a (plan/M4-tasks.md). Follow the promise-package section of your role prompt, starting from git diff main...HEAD -- docs/promise/, and write docs/reviews/promise-v2-second.md. Do not read docs/reviews/promise-v2.md."
                                                   # the two reviews beside each other, once the draft is committed (done: round 1)
                                                   # round 2 (the person's "yes" of 2026-10-05): ops/agent -d architect M4-T16a continue "Revise promise v2, round 2 (plan/M4-tasks.md) ..." (done); then the two quick checks beside each other:
ops/agent -d reviewer M4-T16a "Promise v2, the reviewer's quick check (round 2) of M4-T16a (plan/M4-tasks.md, M4-T16a, 'The quick checks'). Read git diff 4969b4c3...HEAD -- docs/promise/, the three files where the diff touches them, docs/reviews/promise-v2.md, and the lead and sections 1, 3 and 4 of docs/notes/promise-v2-revision.md; do not read docs/reviews/promise-v2-second*.md or section 2 of the note. Confirm only whether F1 and F2 are closed by the text: closed, or not closed and the sentence that leaves it open. No new findings, no fixture, no gate. Write docs/reviews/promise-v2-r2.md and point to it from docs/reviews/promise-v2.md."
ops/agent -d promise-second-opinion M4-T16a "Promise v2, the second opinion's quick check (round 2) of M4-T16a (plan/M4-tasks.md, M4-T16a, 'The quick checks'). Read git diff 4969b4c3...HEAD -- docs/promise/, the three files where the diff touches them, docs/reviews/promise-v2-second.md, and the lead and sections 2, 3 and 4 of docs/notes/promise-v2-revision.md; do not read section 1 of the note, docs/reviews/promise-v2.md or docs/reviews/promise-v2-r2.md. Confirm only whether S1 to S6 are closed by the text: closed, or not closed and the sentence that leaves it open. No new findings, no fixture, no gate. Write docs/reviews/promise-v2-second-r2.md and point to it from docs/reviews/promise-v2-second.md."
                                                   # the person alone: read docs/notes/promise-v2-summary.md, git diff main...M4-T16a -- docs/promise/, both reviews and both quick checks; to approve, on the host:
                                                   #   cd wt/M4-T16a && scripts/approve-promise.sh && git add docs/promise/APPROVED.lock && git commit -m "M4: promise: approve v2" --trailer "Role: human"
                                                   # a revision instead: ops/agent -d architect M4-T16a continue "Revise promise v2, round 3: <what> (plan/M4-tasks.md)."; then both checks again (promise-v2-r3.md, promise-v2-second-r3.md)
ops/finish M4-T16a                                 # after the person's approval commit; first check that promise-v2-r2.md and promise-v2-second-r2.md are committed
ops/agent -d builder-trusted M4-T16b start         # after ops/finish M4-T1a; then ops/finish M4-T16b (review); before M4-T2a's step 1
ops/agent -d builder-trusted M4-T16c start         # after ops/finish M4-T16a, M4-T16b and M4-T3a; then ops/finish M4-T16c (review)
ops/agent -d test-writer M4-F9 start               # after ops/finish M4-T16c; one test-writer session at a time
ops/agent -d builder-trusted M4-T16d start         # after ops/finish M4-T16c and M4-T2b; then ops/finish M4-T16d (review)
ops/agent -d builder M4-T7b start                  # after ops/finish M4-T16d
ops/agent -d triage M4-T16e start                  # after ops/finish M4-T2a, M4-T16d and M4-F9; then ops/finish M4-T16e (the reviewer confirms the goldens)
ops/agent -d -b M4-T1c builder-trusted M4-T2a start "Step 1 of M4-T2a (plan/M4-tasks.md): the first commit merges main; the lifter for calls; the changed goldens and their list."
                                                   # once M4-T1c is approved and M4-R1 and M4-T16b are merged
ops/agent test-writer M4-T2a "Test-writer step of M4-T2a (plan/M4-tasks.md)."
ops/agent reviewer M4-T2a "Reviewer step of M4-T2a (plan/M4-tasks.md)."
ops/agent -d builder-trusted M4-T2a continue "Step 4 of M4-T2a (plan/M4-tasks.md): the findings, the evidence results, one gate, the round-1 request."
ops/finish -r M4-T2a                               # round 1 only; stops once approved
ops/agent -d builder-trusted M4-T2a continue "Step 5 of M4-T2a (plan/M4-tasks.md): the activation commit. Anything red that the step does not allow is a stop: commit none of it, write the findings."
ops/finish M4-T2a                                  # round 2, the merge gate and the merge; M4-T1c comes with it
ops/merge M4-T1c                                   # nothing main lacks: removes wt/M4-T1c
ops/agent -d architect M4-S2 start                 # after M4-T3a, T1d, T10; if M4-genrun1 has not ended: later, ops/agent -d architect M4-S2 continue "The reducer's item 2, from M4-genrun1 (plan/M4-tasks.md)."
ops/agent -d architect M4-S2 continue "The continuation of M4-S2 (plan/M4-tasks.md, M4-S2, 'The continuation', amended at M4-T10e): the gate's reducer rule, from the merge gates on main under main's keys. The loads: <the output of grep -H 'host load' ~/.achates-logs/*/*-gate.log>."
                                                   # once the operator has the loads ("Needs a human"); it waits for no task
ops/agent -d builder M4-T5a start                  # after ops/finish M4-T2a; ops/finish M4-T5a only after ops/finish M4-T16d
ops/agent -d builder M4-T5b start
ACHATES_DOCKER_ARGS="$ACHATES_DOCKER_ARGS --cpus=4 --cpu-shares=<low>" ops/agent -d triage M4-genrun2 start   # after ops/finish M4-T5a; M4 closes only when it is green
ops/agent -d reviewer M4-R2 start                  # after the activation and ops/finish M4-T16d; a fix: ops/agent builder-trusted M4-R2 "Fix of M4-R2's findings (plan/M4-tasks.md)."
ops/agent -d test-writer M4-F2 start               # after ops/finish M4-T8e, the activation and ops/finish M4-T16d; then: ops/agent triage M4-F2 "Triage step of M4-F2 (plan/M4-tasks.md)."
                                                   # then: ops/agent reviewer M4-F2 "Reviewer step of M4-F2 (plan/M4-tasks.md)."; then: ops/finish M4-F2
ops/agent -d builder-trusted M4-T3b start          # after ops/finish M4-F9 and M4-T16e too
ops/agent -d triage M4-T9a start
ops/agent -d triage M4-T9b start
ops/agent -d architect M4-S3 start
```
A step on an untrusted branch that is marked "reviewer step" or "triage step" runs as `ops/agent <role> <task> "<step> of <task> (plan/M4-tasks.md)."`. `ops/finish <task>` runs the review rounds of a trusted branch.
