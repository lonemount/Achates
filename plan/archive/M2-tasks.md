# M2 tasks — control flow, loops and recursion; ECJ and kotlinc

Written by the architect on 2026-10-01 (branch `M2-plan`) from `plan/M2.md`, PLAN §3, §6, §7, §9–§12, `STATUS.md`, `docs/runs/M1.md`, `docs/notes/gate-budget.md`, the M1 reviews and M1-S3 (`plan/M1-tasks.md`). The goal, acceptance and "Done when" of `plan/M2.md` still apply. This file splits the work, assigns roles and orders it. The reasons are in `docs/decisions.md`, entry "M2-plan". It replaces RUNBOOK §4's Day entries for M2 (RUNBOOK §6, "Changing the plan part way through"). Revised on 2026-10-01 (branch `M2-replan`, decision "M2-replan"): M2-T12 and the waiting rule for fixtures that test work not yet merged, M2-T1a's merge (steps 5 to 7) and M2-T1d's, and fixture branches that merge before the work they test. Revised on 2026-10-02 (branch `M2-S2`, decision "M2-S2", the checkpoint): `[M2.kotlin]` and the comparison operations in `plan/coverage.toml`; M2-F6 kept, with no waiting line; the files each F task writes and which of them wait, one "Waiting fixtures" line per file; the next gate reducer (M2-R1, M2-T13); M2-budget3 in the list. Revised on 2026-10-02 (branch `M2-plan2`, decisions "M2-plan2" and "M2-cores"): M2-T2c calls `Lifter.liftDocument` and computes no `M*`; M2-T2b translates kotlinc's `nop` and is followed by a test-writer step on its branch; `step` ranges stay refused until M4; M2-F7 writes `NestedLoopsTwoBreaks` for the rewrites' missing places; no reducer before M2-T6, M2-T6a measures a cold gate and M2-S3 checks it. Revised on 2026-10-03 (branch `M2-S3`; decisions "D2 at scale", "M2-S3" and "M2-over-budget"): M2-budget4 entered as the reducer; one `make gate` per task, with a run that fails only over budget counting; M2-S3's result. The switch to M3 is M3-S1, planned in `plan/M3.md`.

**Ids.** `M2-T<k>` is task k of `plan/M2.md`; a letter marks a split. Tasks 8 to 11 are new in `plan/M2.md`. `M2-F<k>` are the test-writer items in `plan/M2.md` order; F7 to F10 are new there. `M2-S<k>` are checkpoint steps: S1 switches the milestone line, S2 is the architect's checkpoint halfway through, S3 is the hand-off. `M2-R<k>` is a reviewer task that is not the review of a branch (M2-R1, added at M2-S2). `M2-budget3` (builder) was started on 2026-10-02 outside this list; M2-S2 entered it (decision "M2-S2", item 6). `M2-budget4` (builder) was started on 2026-10-02 the same way; M2-S3 entered it as the reducer (decision "M2-S3", item 3).

**Every task:**
- Claim it under "Tasks in progress" in `STATUS.md` when you start. Do not edit the task list (decision "STATUS task list").
- Run `make t0` before each commit (the hook does), and `make gate` once before you say done or request review. A run that fails only over its budget, with every step that finished `ok`, counts: record its table and the steps it cancelled, and do not rerun it. The merge gate decides (decision "M2-over-budget"). Run each acceptance line from the repository root, in a fresh shell, inside the agent image.
- Write what you learned about an API or spec to a new `docs/notes/<topic>.md`, one file per topic, so parallel branches do not conflict.
- **Review.** `ops/finish` sends a branch to review when it changes `frontend/{lift,structure,own,emit,kotlin}`, `lean/AchatesExec*` or `tests/fixtures/expected/`. A trusted task whose change lies elsewhere (M2-T1a: `docs/ir-spec.md`) requests review by writing `docs/reviews/<task>.md` with `status: requested`.
- **The milestone line** has said M2 since M2-S1 (merged 2026-10-01): `ecj`, `kotlinc` and the assembler are wired, and every part with `milestone: M2` is active unless it waits (below). `--milestone M<n>` and scratch copies outside the worktree test another milestone's behaviour. Never commit a change of the line: that is an S step's job.
- **New fixtures say `milestone: M2`,** also when their construct is an M1 one, so that they may lack goldens until M2-T6a (decision M1-plan, item 7).
- **A fixture that tests work not yet merged waits for it** (decision "M2-replan"; the tools read it since M2-T12). A line in `STATUS.md` "Waiting fixtures" gives the path (a file, or a directory ending in `/`) and the tasks without which the pipeline cannot model or refuse its parts as the header says. For M2's control flow those are M2-T2c, M2-T3b and M2-T3c; Kotlin adds M2-T2b. Such a part is printed `waiting`, and nothing judges it until each task named has a line in "Done this milestone".
  - **Only the architect writes a line** (decision "M2-waiting-lines"), and it comes before the fixture: without it, t0 judges the fixture in the commit that adds it. The test writer's lines were written at M2-S2, one per file: each F section below says, under "Where it writes", which files wait and which are judged at once. Write exactly those files. A file that no list names, or one that does not fit its list (below), is a question for the architect under "Needs a human", asked before the file's commit (decision "M2-waiting-lines", item 2). A reviewer asks the same way, unless a line already covers its set (`review/M2-T1a/`, `M2-T1d/`, `M2-T1e/`, `M2-T2a/`, `M2-T2b/`, `M2-T3b/`).
  - **A file on a "waits" list** has, in a judged method of some compiler's variant, the branch, switch, loop or call that the named tasks bring. If no variant does (a compiler folds the construct away, as `kotlinc` does a `when` with only `else`), `achates diff --with-waiting --profile smoke <file>` reports no `not-modeled` method: write that under "Needs a human" in the commit that adds the file, and the architect removes the line. A file on a **"judged at once"** list has no such construct: the pipeline models it today (decision "M2-S2", the trial), so it is judged in its own commit, and a mismatch is a finding.
  - A part with a golden, or of an earlier milestone, never waits (lint error). Making a part wait that the pipeline models today is relaxing a check.
  - **The builder of a task that fixtures wait for** (M2-T2b, M2-T2c, M2-T3b, M2-T3c): when you write your Done line, the fixtures that wait for your task and whose other tasks are done become active on your branch, and your `make gate` judges them. A mismatch is yours to fix or a finding to file, never a fixture to edit. To run them before that, use `--with-waiting`.
  - Never move a file out of the working tree to make a hook pass: the hook would judge a tree that is not the commit.
- **Scope of M2.** Static methods over `int`, `long` and `boolean`, as in M1, plus branches, switches, loops, `lcmp`, and `invokestatic` calls between such methods, recursion included (decision "M2-plan", item 5). Each method is still refused, with a reason code, for: references of any kind (`aconst_null`, `ifnull` and `ifnonnull` come in M3), arrays, fields, objects, instance calls, `void` returns, narrow types, exception handlers, `athrow`. A method is never lifted in part.
- **Gate budget** (decision "M2-plan", item 9). No budget changes. A cold `make gate` on main stays under 450 s, a quarter below the 600 s budget, and a cold `make t0` under 60 s. M2-T9 measures both. A task that pushes either over says so in its `STATUS.md` line, and M2-S2 plans the next reducer before more fixtures merge.
- **Reviewers.** Each set goes in `tests/fixtures/review/<task>/`, one directory per reviewed task as in M1 (`plan/M2.md` says `review/M2/`; this file replaces that). A set takes at most 30 s in the gate on a quiet machine; from M2-T13 the gate fails a set whose own processes use more than 60 CPU-seconds (decision "M2-S2", item 6). Put slower checks behind `run.sh --deep`, which `make deep` runs (M2-T9). A set that judges wall-clock time must be in `TIMED_REVIEW_SETS` in `scripts/gate.sh`: ask in `STATUS.md`, since that file is a builder's. If the pipeline cannot model a set's fixtures yet, the set waits: the line is the architect's (above); those of the sets of T1a, T1d, T1e, T2a, T2b and T3b are written.
- **Gate steps.** When you change or add a step, update the matching row of `docs/testing.md` §7 in the same commit. If a merge conflicts on neighbouring lines, keep both sides' steps.

| `scripts/gate.sh` step | Changed by |
|---|---|
| t0 and gate: `achates fixtures build` | M2-T4 (`ecj`, `kotlinc`, memoized per file), M2-T7 (`assembler`) |
| t0: the fixture steps | M2-T4: t0 builds and checks only the fixtures that `achates affected` selects, so that a cold t0 stays under 60 s |
| gate: `coverage rule (achates coverage)` | M2-T8: the tables of the current milestone are listed rather than failed; sub-tables have their own compilers |
| gate: `build of generated code` | M2-T3c (the fixpoint instance check on every package), M2-T9 (several fixtures in one package) |
| gate: `review fixtures: <set>` | M2-T9 (narrower memo keys; `run.sh --deep` in `make deep`) |
| gate: `conformance --profile quick` | M2-T3c (the new operations) |
| gate: `diff --profile quick, fixtures + generated` | M2-T5a (control flow and calls in the seed set), M2-T5b (Kotlin, `ecj`) |
| deep: `generator at scale` | M2-T5b (every compiler) |
| not a gate step: the mutant runner `mutation/RunCatalog.java` | M2-T10, M2-T11; M2-T6a runs it |
| every step that reads the active fixtures (lint, build, list, goldens, determinism, diff, coverage); the review sets' keys | M2-T12: waiting parts are not active; the keys carry the "Waiting fixtures" entries and which of their tasks are done |

## What differs from `plan/M2.md`

- **Task 1 splits five ways.** T1a (builder-trusted) writes the IR spec. T1b (builder) brings `frontend/ir` to it, on the same branch, because the module's tests and the M1-T1a reviewer's tools read the spec's examples and rule table (decision "M2-plan", item 12). T1c (builder-trusted) is the verifier rule: open item A6 and the M1-T2 review's `FrameTop`. T1d (builder-trusted) adds branches and switches to the lifter. T1e (builder-trusted) adds static calls.
- **`invokestatic` comes into M2, and `ifnull`/`ifnonnull` move to M3.** Recursion needs calls. No M2 value is a reference, so no M2 method can reach an `ifnull`.
- **Task 2 splits.** T2a writes the structurer on `javac`'s output. T2b covers the shapes ECJ and `kotlinc` produce. T2c (builder) wires the structurer into the CLI, as M1-T2b did for the lifter.
- **Task 3 splits.** T3a (builder-trusted) adds the runtime comparisons, which no task of `plan/M2.md` named. T3b (builder-trusted) is the emitter. T3c (builder) covers the new operations in the conformance harness, and adds the fixpoint instance check to the build of generated code.
- **Task 5 splits.** T5a writes Java with control flow and calls. T5b adds Kotlin output, and the seed set under every compiler.
- **Task 6 splits.** T6a (triage) writes the goldens of the M2 fixtures, runs the full gate and runs the mutants, and is reviewed. T6b (triage) is the acceptance record.
- **New tasks 8 to 11** (builder): the coverage rule during a milestone and four fixture-format questions (T8); gate growth (T9); the mutant runner runs the suites each entry names, plus two value-codec fixes (T10); rewrite mutants of the structurer's and the emitter's output (T11).
- **New test-writer items F7 to F10:** JVMS and pitfall fixtures for the M2 groups; fixtures of the unsupported features the catalog places in M2; conformance cases for the new operations; fixtures for the emitter's names (the M1-T6 finding).
- **The milestone switch is a task, early** (M2-S1, decision "M2-plan", item 1), not the hand-off of M1.
- **Statement nesting** is bounded at 32 levels; deeper nesting is outlined, never refused (decision "M2-plan", item 4).
- **`.asm` fixtures live in `tests/fixtures/java/<dir>/`** (decision "M2-plan", item 7): `agents/paths.toml` does not give the test writer `tests/fixtures/asm/**`.
- **Not built in M2:** `achates extract --unstructured`, and `achates lean --split-files`, which is deferred to M7 (decision "M2-plan", item 13).
- **New task 12** (builder, added at M2-replan): fixtures that test work not yet merged wait for named tasks. Fixture branches merge once it is in, with their entries, instead of waiting unmerged (decision "M2-replan").
- **New at M2-S2** (decision "M2-S2"): task 13 (builder), the review sets' 30 s as a CPU cap in the gate, and M2-R1 (reviewer), which brings every set under it; M2-budget3 (builder, started outside this list) is entered. The test writer's waiting lines are written, one per file, and each F section names its files.
- **New at M2-S3** (decision "M2-S3"): M2-budget4 (builder, started outside this list) is entered as the reducer. The switch to M3 is not M2-S3's: the trial at M3 failed on two missing goldens, so it is M3-S1, the first step of M3 (`plan/M3.md`).

## Summary

"Depends on" lists what must be merged before the task starts. "Merges after" lists what must be merged before its branch merges. For a fixture task, "T12; waits for X" means it merges once T12 is in (it is) and its gate is green: the architect's "Waiting fixtures" lines (M2-S2) hold its files that need X back until X is done. "Can run at the same time as" lists the tasks with no dependency on this one either way; "all but" leaves out T6a, T6b and S3 as well, which come after everything. RUNBOOK §2 decides how many actually run: at most three builder, builder-trusted or test-writer sessions at once from M2 on. Reviews, triage and the architect run alongside them. "Order", below, gives the sequence that respects the limit.

| Id | Tag | Role | Depends on | Merges after | Can run at the same time as |
|---|---|---|---|---|---|
| M2-T1a | trusted | builder-trusted | — | T1b (same branch), T12 (steps 5 to 7) | all but T1b, T1d, T1e, T2a, T2b, T2c, T3b, F4 |
| M2-T1b | untrusted | builder | T1a's spec commit (branch `M2-T1a`) | — | all but T1a, T1d, T1e, T2a, T2b, T2c, T3b |
| M2-T1c | trusted | builder-trusted | — | — | all but T1d, T1e, T2a, T2b, T2c, F6, S1, S2 |
| M2-T1d | trusted | builder-trusted | T1a+T1b, T1c | T1a (it started on T1a's branch) | all but T1a, T1b, T1c, T1e, T2a, T2b, T2c |
| M2-T1e | trusted | builder-trusted | T1d | — | all but T1a, T1b, T1c, T1d, T2b, T2c |
| M2-T2a | trusted | builder-trusted | T1d | — | all but T1a, T1b, T1c, T1d, T2b, T2c |
| M2-T2b | trusted | builder-trusted (+ test-writer step) | T2a, T1e, T4 | — | all but T1a, T1b, T1c, T1d, T1e, T2a, T4 |
| M2-T2c | untrusted | builder (+ reviewer step) | T2a, T1e | — | all but T1a, T1b, T1c, T1d, T1e, T2a |
| M2-T3a | trusted | builder-trusted | — | — | all but T3b, T3c, F6, F9, S2 |
| M2-T3b | trusted | builder-trusted | T1a+T1b, T3a | — | all but T1a, T1b, T3a |
| M2-T3c | untrusted | builder | T3a | — | all but T3a |
| M2-T4 | untrusted | builder | — | — | all but T2b, T5b, T9, F6, S1, S2 |
| M2-T5a | untrusted | builder | — | T2c, T3b, T3c | all but T5b |
| M2-T5b | untrusted | builder | T5a, T4 | T2b | all but T4, T5a |
| M2-T6a | untrusted | triage | every task above and S2 | — | — |
| M2-T6b | untrusted | triage | T6a | — | — |
| M2-T7 | untrusted | builder | — | — | all but F5 |
| M2-T8 | untrusted | builder | — | — | all but F6, S1, S2 |
| M2-T9 | untrusted | builder | T4 | — | all but T4, F6, S2 |
| M2-T10 | untrusted | builder | — | — | all but T11 |
| M2-T11 | untrusted | builder | T10 | — | all but T10 |
| M2-T12 | untrusted | builder | — | — | all |
| M2-T13 | untrusted | builder | M2-budget3 | R1 | all |
| M2-budget3 | untrusted | builder | — | — | all |
| M2-budget4 | untrusted | builder | — | — | all |
| M2-R1 | untrusted | reviewer | — | — | all |
| M2-F1 | untrusted | test-writer | — | T12; waits for T2c, T3b, T3c | all |
| M2-F2 | untrusted | test-writer | — | T12; waits for T2b, T2c, T3b, T3c | all |
| M2-F3 | untrusted | test-writer | — | T12; waits for T2b, T2c, T3b, T3c | all |
| M2-F4 | untrusted | test-writer | T1a | — | all but T1a |
| M2-F5 | untrusted | test-writer | T7 | T12; `UnsupIrreducible` waits for T2c | all but T7 |
| M2-F6 | untrusted | test-writer | S2 (kept) | — (judged at once: no waiting line) | all |
| M2-F7 | untrusted | test-writer | — | T12; waits for T2b, T2c, T3b, T3c | all |
| M2-F8 | untrusted | test-writer | — | S1 | all |
| M2-F9 | untrusted | test-writer | T3a | T3c | all but T3a |
| M2-F10 | untrusted | test-writer | — | S1 | all |
| M2-S1 | untrusted | triage (+ review) | T1c, T4, T8 | — | all but T1c, T4, T8, F6, S2 |
| M2-S2 | — | architect | S1, T3a, T8, T9 | — | all but T1c, T3a, T4, T8, T9, F6, S1 |
| M2-S3 | — | architect | T6b | — | — |

Tracks, for orientation:
- **IR and lifter:** T1a+T1b → (T1c) → T1d → T1e.
- **Structurer:** T1d → T2a → T2c; T2a + T1e + T4 → T2b.
- **Runtime and emitter:** T3a → T3c; T1a+T1b + T3a → T3b.
- **Compilers and the switch:** T4, T1c, T8 → S1 → S2.
- **Harness:** T7, T9 (after T4), T10 → T11, T5a → T5b.
- **Gate budget** (M2-S2): M2-budget3 (a CPU column) and M2-R1 (the review sets under the cap) → M2-T13 (the cap). At M2-S3: M2-budget4 (the order of the gate's steps, its memo, a shared build cache), the reducer after M2-T6a's cold gate.
- **Test writer:** F1–F3, F7, F8, F10 from day one; F4 after T1a; F5 after T7; F9 after T3a; F6 after S2. Every file and its waiting line: the F sections, "Where it writes".
- **Waiting fixtures:** T12 → T1a's merge (steps 5 to 7) → T1d's merge and review; fixture branches merge whenever they are green once T12 is in.
- **Close:** T6a → T6b → S3.

The longest chain is now T12 → T1a's merge → T1d's merge and review → T2a → T2c → T6a → T6b → S3.

---

## M2-T1a · [trusted] · builder-trusted — `docs/ir-spec.md`: control flow and static calls

Read PLAN §3.1, §6.1, §6.3, §7; `docs/ir-spec.md`; JVMS §2.11.7, §3.10–§3.11, §4.10.1 and §6.5 for each new instruction; D2; decisions "IR expression depth" and "M2-plan" (items 1, 3, 4, 5, 6, 13).

- **Constructs** (sections 0, 3, 4, 5, 8, 9): fix the members and meaning of `cmp`, `if`, `switch`, `loop`, `break`, `continue`, `call` and the outlining construct of the nesting rule (below).
  - `call` is reserved for M4 in section 8; it moves to M2 for `invokestatic` only, and is a statement, or the whole `value` of an `assign`, as section 8 already requires.
  - Order of effects: the arguments of a call, the selector of a switch, a condition with a division in it.
  - The M2 subset in section 0.
- **Versioning.** Adding constructs keeps `achates-ir/0.1`. No valid M1 document may become invalid or change meaning; the goldens on main are the test.
- **Lifter rules** (section 6), one per new instruction: `if<cond>`, `if_icmp<cond>`, `lcmp`, `goto`, `tableswitch`, `lookupswitch`, `invokestatic`, and `pop` or `pop2` of a call's result.
  - **The stack at a join.** A ternary, a `boolean` value made from a comparison, and a short circuit leave values on the stack where two paths meet. Say what the lifter does with them, and why it is sound (L3's argument).
  - **L13** for the nodes built from popped entries: comparisons and call arguments.
  - **Calls.** What `extract` does with a callee that is not an entry, with and without `--closure`. A callee with no model refuses its caller with `UNKNOWN_EXTERNAL:<callee id>`: one not on the class path, one that is refused, and one reached only through such a method. The `detail` is the callee's id.
  - The form in which the lifter hands a method to the structurer (blocks and their exits) may be described here or in the structurer's section. Its Java records are M2-T1d's.
- **Structurer rules** (a new section):
  - what structured IR a reducible control-flow graph becomes: loops from the loop-nesting forest, exits as `break`, `continue` and `return`, with tags where a loop has more than one exit; `if` and `switch` regions; fallthrough;
  - when a graph is irreducible, and the refusal `IRREDUCIBLE_CFG` (no node splitting);
  - output linear in the size of the bytecode (no code duplication);
  - deterministic. The goldens are what a structurer writes, so the policy is fixed here, as L3's is.
- **Nesting** (decision "M2-plan", item 4). Statements nest at most 32 levels. Deeper nesting is flattened by outlining, never refused.
  - Define the count and the outlining construct.
  - Compute the deepest JSON nesting a valid document can reach, and check that it stays below the reader's bound J = 256 (section 9). If it does not, raise J: that invalidates no document.
- **Refusal** (section 7):
  - the codes the M2 lifter and structurer write (`IRREDUCIBLE_CFG`, `UNKNOWN_EXTERNAL`), with `detail` and `at`, and V-RSN-3 extended to them;
  - the rows for branches and `invokestatic` change from refusal to translation;
  - the spelling of each lifter code's `detail`, which M1-F5 asked for.
- **Validator rules** (section 10, each with a patch) and **examples** (section 11): at least one per new node kind, plus a loop with two exits, a ternary used as a value, a switch with fallthrough, a labeled `continue`, direct and mutual recursion, and an outlined block.
- **Do not edit** L12's paragraph on the analysis or open item A6: M2-T1c edits those.
- **Commit the spec, then stop.** Write `M2-T1a: spec committed, M2-T1b next on this branch` under "Tasks in progress". M2-T1b continues on this branch. The gate is red until then: `frontend/ir`'s tests read section 10's table and section 11's examples.
- After M2-T1b's commit, request review in `docs/reviews/M2-T1a.md` (`status: requested`). The reviewer's questions:
  - Can a lifter and structurer that follow this spec write IR whose meaning differs from the bytecode? For example: a value held at a join and read after a local it reads has changed; a `break` that leaves the wrong loop; a case that falls through into the wrong case; a call's arguments evaluated in another order; an outlined block that loses an exit.
  - Can a valid document be one that the reader refuses?
  - Can a reducible graph be refused, or a method be refused for its nesting?

Acceptance (on branch `M2-T1a`, after M2-T1b):
```
grep -q 'UNKNOWN_EXTERNAL' docs/ir-spec.md && grep -qi 'outlin' docs/ir-spec.md && grep -q '^status: requested' docs/reviews/M2-T1a.md
./gradlew -q :frontend:ir:test
make gate          # green after the reviewer's step 3 (below)
```

**Steps on branch `M2-T1a`, in order:**
1. builder-trusted: the spec (this task).
2. builder: M2-T1b.
3. reviewer, before the verdict: bring `tests/fixtures/review/M1-T1a` (`Canon.java` reads every example and patch of the spec as M1 documents) in line with the amended spec. This follows a change of the spec, not a disagreement (as in M1-T2 round 2, step 1). Commit without a verdict.
4. `ops/finish -d M2-T1a`: review round 1.

**The merge** (decision "M2-replan", item 8). Round 1 approved the branch (`e0fde93`). Main has said M2 since M2-S1, so on main the reviewer's set `tests/fixtures/review/M2-T1a/` (89 ACCEPT methods with branches and calls) is active, and it is "not modeled" until M2-T2c and M2-T3b. It waits instead: its entry is in `STATUS.md` "Waiting fixtures". After M2-replan and M2-T12 are on main:

5. builder-trusted redoes the merge with main. The merge staged in `wt/M2-T1a` is of `6272485`, whose tools do not read the entries, and a merge in progress cannot take more commits:
   ```
   git show :docs/ir-spec.md > /tmp/ir-spec.resolved.md      # the staged resolution (A6: main's text; A7, A8 and section 13 kept)
   git merge --abort
   git diff --quiet 6272485 main -- docs/ir-spec.md          # if this fails, main's spec moved: resolve docs/ir-spec.md afresh
   git merge main                                            # docs/ir-spec.md conflicts as before
   cp /tmp/ir-spec.resolved.md docs/ir-spec.md
   ```
   Resolve `STATUS.md`: keep main's sections, "Waiting fixtures" among them, and the branch's own lines. `achates fixtures lint` prints the set's parts as `waiting`. Run `make t0`, then commit the merge. Its own changes (the paths that differ from git's automatic merge) are `docs/ir-spec.md` and `STATUS.md`. Nothing under `tests/fixtures/review/` changes in it. `make gate` is now red at `review fixtures: M2-T1c` only.
6. reviewer, in a separate commit after the merge commit: add `case lcmp -> Long.compare((Long) x, (Long) y);` to `tests/fixtures/review/M2-T1c/tools/Drive.java` (the switch at line 458, after `case lushr`; `git show M2-T1d:docs/notes/lcmp-m2-t1c-drive.diff | git apply`). It compiles only now, with `Ir.BinOp.lcmp` and main's M2-T1c set in one tree. It cannot go into the merge commit: the role check would block that commit, since builder-trusted may not change `tests/fixtures/review/**`. In the same commit, record in `docs/reviews/M2-T1a.md` that round 1's approval stands over the two commits after it (a merge with main, a one-line fix to another set). `make gate`: green.
7. `ops/finish -d M2-T1a`.

## M2-T1b · [untrusted] · builder — `frontend/ir` for the M2 constructs (on branch `M2-T1a`)

Read `docs/ir-spec.md` as M2-T1a left it on the branch; `docs/notes/ir-module.md`.

- Records, reader, canonical writer, JSON Schema and validator for every construct and rule the spec adds, as M1-T1b did. Walks stay within the bounds of the spec (no recursion deeper than J).
- The tests that read the spec, the example files and the invalid-document corpus follow the spec (`-Pregenerate`). Every example of section 11 round-trips byte for byte; every new rule has its file.
- `achates validate-ir` reports the new rules as it reports the old ones.
- Every M1 golden under `tests/fixtures/expected/ir/` still validates and re-serializes to the same bytes.

Acceptance:
```
./gradlew -q :frontend:ir:test
find tests/fixtures/expected/ir -name '*.ir.json' | while read -r f; do achates validate-ir "$f" > /dev/null || echo "FAIL $f"; done    # prints nothing
make gate          # only `review fixtures: M1-T1a` may fail, until the reviewer's step 3
```

## M2-T1c · [trusted] · builder-trusted — the verifier rule: open item A6 and `FrameTop`

Read `docs/ir-spec.md` L1, L12 and A6; decision "M2-plan", item 3; `docs/reviews/M1-T2.md` (`FrameTop`); `tests/fixtures/review/M1-T2/README.md`; JVMS §4.10.1.

- **Before the lifter translates a method that its scan does not refuse, the method's class has passed the pinned JVM's verifier.** The class and the classes it names on the class path are linked in a scratch class loader, without initialization: no `<clinit>` and no code of the class may run.
  - A class the verifier rejects is a `LiftFailure` for each such method (A6: a failure of the tool, never a refusal and never a lift). The methods that the scan refuses stay refused, with their reasons.
  - Say in `docs/notes/lift.md` how you force linking, and show that it initializes nothing.
- `TypeAnalysis.crossCheck` stays as it is. References are compared by kind until M3.
- In `docs/ir-spec.md`, rewrite L12's paragraph on the analysis and open item A6 to state the decision: no reason code, PLAN §7 unchanged, and the verifier's verdict comes first. Touch nothing else in the spec; M2-T1a is editing it.
- Tests: `FrameTop` (a frame that says `TOP` where the analysis says `int`, then `iload`) fails; a frame that is more precise than the analysis needs fails or verifies exactly as HotSpot does; a class with a `<clinit>` that would throw is lifted without running it; a refused method of a class that does not verify is still refused; the M1 lifts are byte for byte unchanged.
- The lifter's output on every fixture is unchanged (`achates fixtures golden`).
- Request review (`ops/finish` sends it: `frontend/lift` changed). The reviewer's questions: can a class that HotSpot rejects still be lifted? Can a method be given a body when its class does not verify? Can linking run code of the class?

Acceptance:
```
./gradlew -q :frontend:lift:test
d=$(mktemp -d) && git archive HEAD | tar -x -C "$d" && sed -i 's/^\*\*Milestone:\*\* M1/**Milestone:** M2/' "$d/STATUS.md" \
  && bash tests/fixtures/review/M1-T2/run.sh "$d" | grep -q '^ok   FrameTop'
make gate
```
The second line runs the M1-T2 reviewer's set on a copy of the commit whose milestone is M2, so `FrameTop` is judged rather than deferred.

## M2-T1d · [trusted] · builder-trusted — lifter: branches, switches, `lcmp`, the block form

Read `docs/ir-spec.md` (M2-T1a); PLAN §3.1, §3.3; JVMS §4.10.1, §6.5; `docs/notes/lift.md`.

- `frontend/lift` translates `if<cond>`, `if_icmp<cond>`, `lcmp`, `goto`, `tableswitch` and `lookupswitch` into the block form for the structurer, following the spec's rules: the stack at joins, L13 on comparisons, offsets and lines.
- **Types at every block entry** are the verifier's. Where a StackMapTable frame exists, the analysis and the frame agree (L1, L12).
- **Keep main green.** `Lifter.lift`, which `achates extract` calls today, gives exactly the bytes it gives now for every input until M2-T2c rewires the CLI. A method with a branch is still refused there with today's reason. The block form is a new entry point.
- Tests, on classes compiled from the module's own test sources (javac) and on classes assembled with ASM:
  - every new instruction and every condition, both outcomes;
  - nested ternaries, short circuits and `boolean` values made from comparisons;
  - switches dense and sparse, with negative keys and keys at `MIN` and `MAX`;
  - `goto_w`, `wide`;
  - blocks that the JVM reaches only through a switch's default.
  - An interpreter of the block form (test-only) agrees with the JVM on random valid programs with branches.
- Request review. The reviewer's question: which operand values or stack shapes at a join make the lifter's blocks compute something other than the bytecode?
- **The merge** (decision "M2-replan", item 9). M2-T1d started from M2-T1a's branch, so it merges after M2-T1a's step 7. Then builder-trusted:
  - merges main: in `docs/ir-spec.md`, main's A6 and this task's wording; then `STATUS.md`;
  - removes from the Done line the sentences on the red gate and on the directory moved out of the working tree, and the "Needs a human" item (decision "M2-replan" answers it);
  - marks `docs/notes/lcmp-m2-t1c-drive.diff` as applied;
  - runs `make t0`, commits, runs `make gate`, then `ops/finish -d M2-T1d` (review round 1; the request stands).

  From then on the tests read `tests/fixtures/review/M2-T1a` from main. The reviewer's set goes in `tests/fixtures/review/M2-T1d/`, which already has its entry.

Acceptance:
```
./gradlew -q :frontend:lift:test
achates fixtures golden          # unchanged
make gate
```

## M2-T1e · [trusted] · builder-trusted — lifter: static calls, the closure, `UNKNOWN_EXTERNAL`

Read `docs/ir-spec.md` (calls); decision "M2-plan", item 5.

- `invokestatic` to a static method on the class path, with M2 types, becomes `call`, following the spec. That includes `pop` and `pop2` of a discarded result, and the order of argument evaluation. L13 applies to the arguments.
- **The closure:** an entry point that lifts the entries and, transitively, the static methods they call. Recursive and mutually recursive methods are allowed: the IR records the calls, and the emitter (M2-T3b) groups them.
- **`UNKNOWN_EXTERNAL:<callee id>`** for a caller whose callee has no model, transitively, as the spec says. The reason's `at` is the call.
- As in M2-T1d, `Lifter.lift` keeps today's bytes until M2-T2c.
- Tests: chains of calls (evaluation order, with a callee that throws), direct and mutual recursion, a callee outside the class path (the JDK's `Math.abs`), a callee that is refused, a cycle containing a refused method, `pop` and `pop2`, a call as an argument of a call, determinism.
- Request review. The reviewer's question: can a call be lifted so that an argument is evaluated, or an exception thrown, in another order than the JVM's, or so that a caller is modeled while a callee it reaches has no model?

Acceptance:
```
./gradlew -q :frontend:lift:test
make gate
```

## M2-T2a · [trusted] · builder-trusted — `frontend/structure`

Read `docs/ir-spec.md` (the structurer's section, nesting); PLAN §6.1; D2; the M1-T2 notes on L3 and L13.

- The second trusted Gradle module (`frontend/structure`, the slot M0-T2 left). It turns the lifter's block form into a structured `Ir.Document` per the spec:
  - dominators and the loop-nesting forest;
  - loops with tagged exits (multi-level `break`, `continue`, `return`);
  - `if` and `switch` regions with fallthrough;
  - outlining beyond 32 levels of nesting;
  - `IRREDUCIBLE_CFG` for an irreducible graph.
  
  The output is validated by `IrValidator` before it is returned, as the lifter's is.
- **No duplication:** the size of the output is linear in the size of the input. Deterministic.
- Patterns of `javac` to cover in tests compiled from the module's own sources: every loop shape (`for`, `while`, `do`/`while`, `while (true)`), `break` and `continue` (also labeled), `return` inside nested loops, ternaries, short circuits, dense and sparse switches, fallthrough, switch expressions with `yield`, a `switch` inside a loop with `break` and `continue`, an `else if` chain longer than the nesting bound. ECJ and `kotlinc` come in M2-T2b.
- **Property tests:** random reducible graphs and random programs, with interpreters of the block form and of the structured IR (test-only, from the spec) that agree on every input; random irreducible graphs are refused, never structured. A deep-tagged variant runs at scale.
- Request review. `plan/M2.md`'s question: which control-flow graph shape does the structurer accept but structure wrongly?

Acceptance:
```
./gradlew -q :frontend:structure:test
make gate
```

## M2-T2b · [trusted] · builder-trusted — the structurer and the lifter on ECJ and `kotlinc` output

Read what M2-T4 wired (`docs/fixture-format.md` §5, `docs/notes/` on the compilers); `plan/M2.md` task 2.

- Compile the tests of `frontend/structure` and `frontend/lift` with ECJ and `kotlinc` too, through the pinned compilers that M2-T4 added to the build. Fix what breaks, in the structurer or the lifter.
- Patterns to cover:
  - ECJ's loop layouts and its short circuits and ternaries;
  - `kotlinc`'s `when` on ints (switches and `if` chains), `if` as an expression;
  - `until`, `downTo` and `step` ranges, and `repeat`;
  - `tailrec`;
  - the loop shapes `kotlinc` uses for ranges (a test before the loop, the condition at the bottom).
- A pattern that is reducible and still refused with `IRREDUCIBLE_CFG` is a bug here, not a refusal to keep. Record any pattern that stays refused in `docs/notes/structure.md` for the hand-off.
- **`nop`** (decision "M2-plan2", item 2; M2-F2's finding, `STATUS.md`). kotlinc writes a `nop` for a source line with no code of its own. Translate it as an instruction with no effect:
  - in `docs/ir-spec.md`, a row of section 6's table with no node (JVMS §6.5), and `nop` taken out of section 7's list of refused instructions;
  - a `nop` that no path reaches keeps the unreachable row of step 2;
  - you write which `at` and `line` a block that starts with a `nop` carries, in the text.
  
  Tests come from kotlinc's output in the finding's layouts: `while (true) {` and `when {` alone on a line, `continue` alone in a `for` body, `} while (false)` alone, an inline call inside another. The spec change is part of this task's review. Add to the reviewer's question: can a `nop` move a block cut, a line, an offset or a reason the record shows?
- **`step`** (decision "M2-plan2", item 3). A `step` range calls `kotlin.internal.ProgressionUtilKt.getProgressionLastElement`, whose code throws a new exception. The call stays `UNKNOWN_EXTERNAL` in M2. The loop after it is a pattern to structure like the others. It is not an `IRREDUCIBLE_CFG` to record.
- Request review. The question as for M2-T2a, for the two other compilers.
- **Waiting fixtures** wait for this task (`STATUS.md`; "Every task"): your Done line activates those whose other tasks are done, and your `make gate` judges them.
- **Then a test-writer step on this branch, after the review approves and before the merge** (decision "M2-plan2", item 2).
  - The test writer decides again, from the approved text of `docs/ir-spec.md` section 6 and never from the tool, the verdicts of M2-F2's four `REJECT UNSUPPORTED_INSN:nop` parts: `tests/fixtures/kotlin/tricky/WhileTrueBreak.kt#ownLine`, `KtWhenNoSubject.kt#signOwnLines`, `KtInlineFun.kt#nestedTwice` and `KtRepeat.kt#nestedRepeat`.
  - The test writer gives them `bound` and evidence as for the files' other parts, writes the reason in `CATALOG.md`'s notes, and runs `make gate`.
  - A part the pipeline then disagrees with is a finding for this task's builder, never a verdict to edit.
  - If the review does not approve the translation of `nop`, this step does not run and the four parts stay as they are.

Acceptance:
```
./gradlew -q :frontend:structure:test :frontend:lift:test
make gate
```

## M2-T2c · [untrusted] · builder — the structurer in the CLI

Read `docs/ir-spec.md`; decisions "M1-T2b" and "M2-T1e"; `docs/testing.md` §3 and §8.

- `achates extract` writes the document of `Lifter.liftDocument(cp, entries, compiler, closure, Structurer::structure)` (decision "M2-T1e", item 2, which refines "M2-T2a" item 3).
  - That call lifts the block form and calls the structurer for each method the lifter accepts. It then computes `M*` over both verdicts, refuses the rest with `UNKNOWN_EXTERNAL`, and validates the document.
  - **The CLI computes no `M*` of its own**: it does not call `Structurer.structure` itself and refuses no caller itself.
  - `--closure` sets `closure` (M2-T1e). Without it the run is the entries, and calls are handled as the spec says (7.1).
  - `--unstructured` is not built (decision "M2-plan", item 13): it fails with a message that names that decision.
- The fixture pipeline extracts each fixture's judged methods with their closure. The golden IR of a fixture holds every method of the closure, judged or not. Write this in `docs/testing.md` §3.
- `achates affected` follows calls: a method is affected when a method it can reach is (decision "M1-T7c", item 7, said "not followed" before M4).
- `achates diff` and `achates lean` work on documents with control flow and calls. A judged `ACCEPT` method whose callee was refused is "not modeled", as now.
- **Goldens.** No golden of a fixture under `tests/fixtures/java/` changes. The goldens that change are those of reviewer fixtures whose methods M2 now lifts (`review/M1-T1a/Refuse.java` `nb`, `review/M1-S1/Mixed.java` `viaHelper`: a branch and a call). Write them with `achates fixtures golden --update <those fixtures>` and list each changed method in your STATUS line: this is the intended change.
- **Waiting fixtures** wait for this task (`STATUS.md`; "Every task"): `review/M2-T1a/`, the reviewers' sets written after it, and the test writer's fixtures of control flow and calls. Your Done line activates those whose other tasks are done, and your `make gate` judges them. If M2-T3b and M2-T3c have merged, that is the 89 methods of `review/M2-T1a`.
- **Then a reviewer step on this branch, before `ops/finish`.** The reviewer brings their M1 sets and fixtures in line with the lifter that now translates branches and calls: the verdicts of the two methods above, the expected documents of `tests/fixtures/review/M1-T1a`, and the scope of the M1-S1 judge (`tools/Relift.java` is an M1 lifter). This follows a change of scope, not a disagreement.

Acceptance:
```
d=$(mktemp -d) && printf 'package p;\npublic class A { static int g(int a, int b) { while (b != 0) { int t = a %% b; a = b; b = t; } return a; } public static int f(int x) { return x > 0 ? g(x, 12) : -1; } }\n' > "$d/A.java" \
  && javac -g --release 21 -d "$d" "$d/A.java" \
  && achates extract --compiler javac --classpath "$d" --entry 'p.A#f(I)I' --closure --out /tmp/m2-a.json \
  && achates extract --compiler javac --classpath "$d" --entry 'p.A#f(I)I' --closure --out /tmp/m2-b.json \
  && cmp /tmp/m2-a.json /tmp/m2-b.json && achates validate-ir /tmp/m2-a.json
achates fixtures golden
make gate          # green after the reviewer's step
```

## M2-T3a · [trusted] · builder-trusted — `AchatesExec`: `lcmp` and the comparisons

Read PLAN §8 ("Comparisons"), D1, D2; `docs/naming.md` "Runtime"; decision "M1-T3"; `docs/reviews/M1-T3.md` (the non-blocking finding `wrapped`).

- `Java.lcmp` (−1, 0 or 1) and the int comparisons that `if<cond>` and `if_icmp<cond>` need, all signed. The IR's comparison ops come from M2-T1a; their names and signatures go in `docs/naming.md` "Runtime", which the test writer (M2-F9) and the conformance harness (M2-T3c) read.
- `AchatesProof`: JVMS theorems and `JdkGrid` rows for the new definitions, as for M1's operations.
- **The fixpoint check for generated code** (D2's silent fallback bottom; `plan/M2.md` "Carried"). Provide what M2-T3c's build step calls to check every `partial_fixpoint` definition of a generated package.
  - Decide the M1-T3 review's open point: whether the check also requires the root shape, so that a plain `def` around a hand-assembled `fix` fails.
  - Record the choice in decision "M1-T3" or a new entry.
- Request review (`lean/AchatesExec` changed).

Acceptance:
```
cd lean && lake build AchatesExec && lake build AchatesProof
make gate
```

## M2-T3b · [trusted] · builder-trusted — emitter: `if`, `switch`, loops, recursion, calls

Read PLAN §4 (D2, D7), §6.3; `docs/ir-spec.md` (M2-T1a); `docs/naming.md`; D2; decision "M1-T6"; `plan/M2.md` "Carried" (loop bounds, silent fallback bottom, `do` join points).

- `frontend/emit`:
  - `if` and `switch`;
  - a loop function per loop (`Class.method.loop<id>`), per D2 (`partial_fixpoint`). Each loop's result type is written as `JResult (…)` literally;
  - the tuple order of PLAN §6.3 (written parameters, then the locals live after the loop, then an exit tag when the loop has more than one exit);
  - the exit tags;
  - outlined blocks as functions of their own;
  - calls;
  - recursion across strongly connected components (`mutual` blocks where needed), with the other definitions in dependency order.
- `docs/naming.md` "Generated code": the names of loop and outlined-block functions, exit tags, the tuple order and the order of definitions.
- `--split-files` stays refused. Change its message to name decision "M2-plan" (deferred to M7) instead of M2.
- **Carried from `plan/M2.md`:**
  - confirm that `partial_fixpoint` accepts a loop body with an `if` in non-tail position;
  - list one such generated model in `docs/notes/emitter.md` under "For M8";
  - the instance check is M2-T3a's and M2-T3c's.
- **D2 at scale.** Measure elaboration time and the time per loop iteration on a few hundred random structured documents (the deep test), and write the numbers to `docs/notes/emitter.md` for M2-S3's decision.
- Tests: unit tests on hand-built documents, one per construct, and on the spec's examples. Packages built against `lean/` and run against the JVM, and against an interpreter of the structured IR (test-only), on edge and sampled inputs. Every package builds with no warning. Deep tier at scale.
- Request review. `plan/M2.md`'s question: which loop or exit does the emitter get wrong (an exit tag swapped, a tuple in the wrong order, a variable live after a loop that is not returned)?
- **Waiting fixtures** wait for this task (`STATUS.md`; "Every task"): your Done line activates those whose other tasks are done, and your `make gate` judges them.

Acceptance:
```
./gradlew -q :frontend:emit:test
make gate
```

## M2-T3c · [untrusted] · builder — conformance for the new operations; the fixpoint check in the build

Read `docs/naming.md` "Runtime" (M2-T3a); `docs/conformance-format.md`; decision "Conformance harness"; `scripts/build-generated.sh`.

- **Conformance:**
  - the operations M2-T3a adds go in `achates.conformance.Ops`, with JVM ground truth (a comparison's outcome on the JVM, through a branch, as `javac` compiles it) and the Lean runner lines in `lean/Conformance/Main.lean`. Their names are those of `plan/coverage.toml` `[M2]` `conformance` (M2-S2), the stems of their case files: `lcmp`, `icmpeq`, `icmpne`, `icmplt`, `icmpge`, `icmpgt`, `icmple`. `ifeq` to `ifle` are these with 0 and get no operation of their own (`docs/naming.md`, "Comparisons");
  - `--check-cases` lists them as missing until M2-F9;
  - `achates affected` maps a changed comparison to its operations;
  - add the vector round trip if the value format changes (it should not).
- **The build of generated code** runs M2-T3a's fixpoint check on every generated package.
  - The check is a separate module that imports the package's `Funs` and `AchatesProof`. Nothing the executable imports changes (D7).
  - Planted and caught: a package whose loop's result type has no `CCPO` instance (D2's trap), and a hand-written package whose bottom is not `div`.
- `docs/testing.md` §7 rows.
- **Waiting fixtures** wait for this task (`STATUS.md`; "Every task"): every fixture with a loop waits for the check. Your Done line activates those whose other tasks are done, and your `make gate` judges them.

Acceptance:
```
achates conformance --check-cases          # lists the new operations as missing until M2-F9
make gate
```

## M2-T4 · [untrusted] · builder — ECJ and `kotlinc` in the fixture build; `extract --compiler`

Read `docs/fixture-format.md` §5; `docs/notes/env.md`; `versions.toml` (`[ecj]`, `[kotlin]`); decision "M1-T2b", item 3; `frontend/fixture/src/main/java/achates/fixture/FixtureBuild.java`.

- **Each wired compiler runs its own compiler.** Today `FixtureBuild.compile` runs `javac` for every compiler. With the milestone at M2, the `ecj` variant would be `javac`'s class files under ECJ's name.
  - ECJ 3.46.100 and `kotlinc` 2.4.20 run from the pinned artifacts, through the Gradle version catalog: `org.eclipse.jdt:ecj` is there; add `org.jetbrains.kotlin:kotlin-compiler-embeddable` and `kotlin-stdlib` at `versions.toml`'s pin.
  - Run them in the process, never one JVM per file. Write the exact flags in `docs/fixture-format.md` §5 (`kotlinc` has no `-g`; it writes the debug tables itself).
  - A test shows, on one source, that the `ecj` and `javac` outputs differ, so the wrong compiler cannot pass unnoticed.
- **The pinned `kotlin-stdlib`** is on the compile class path of Kotlin fixtures, and on the class path of `jvm-run` and `extract` for them. Write this in §5.
- **Memoized per file** (key: the file's bytes, the compiler and its version, the flags, the class path). Compile side by side.
- **t0 builds only the affected fixtures.** t0's fixture steps take the fixtures that `achates affected` selects (PLAN §10.1: "goldens for affected fixtures"); the gate builds all. A cold t0 stays under 60 s with the M2 compilers on.
- **`achates extract --compiler` is required** unless every class path element is in the build directory's layout (`.../fixtures/<compiler>/...`), which names it. The fallback to `javac` goes, and so does decision "M1-T2b" item 3's last step: record the change in that decision.
- `docs/fixture-format.md` §5 and §12, `docs/testing.md`.
- **Trial for M2-S1.** In a scratch copy whose `STATUS.md` says M2, run `achates fixtures build`, `achates fixtures golden --update`, then `make gate`. Record in your STATUS line and in `docs/notes/compilers.md`:
  - every M1 fixture whose ECJ variant the M1 lifter refuses, or whose variant differs from `javac`'s in IR;
  - which gate steps fail, and why. Expected: none once M2-T1c and M2-T8 are in. Before that, `FrameTop` and the coverage step fail.

  Do not commit those goldens.

Acceptance:
```
achates fixtures build --milestone M2 --out build/fixtures && ls build/fixtures/ecj/java/spec/Arith/spec/Arith.class
d=$(mktemp -d) && printf 'package p;\npublic class A { public static int add(int a, int b) { return a + b; } }\n' > "$d/A.java" && javac -g --release 21 -d "$d" "$d/A.java" \
  && ! achates extract --classpath "$d" --entry 'p.A#add(II)I' --out /tmp/m2-x.json \
  && achates extract --compiler javac --classpath "$d" --entry 'p.A#add(II)I' --out /tmp/m2-x.json
make t0 && make gate
```

## M2-T5a · [untrusted] · builder — generator: control flow, loops, recursion, calls (Java)

Read PLAN §9.3 (item 2); `docs/generator.md`; decision "Generator v0"; `plan/M2.md` "Carried" (loop bounds).

- `achates gen` gains:
  - `if`/`else`, also nested and in `else if` chains, some longer than the nesting bound;
  - ternaries and short circuits;
  - dense and sparse switches with fallthrough;
  - loops of every shape (`for`, `while`, `do`/`while`), with `break`, `continue`, labeled ones and `return` inside them;
  - static calls between generated methods;
  - bounded recursion with a depth counter.
- **Every program terminates on every input:** loops have a fixed bound of at most a few thousand iterations, and recursion carries a depth counter. A program's methods stay within D13's 2 s on the model (about 370 ns per iteration, D2).
- Histogram bins for every opcode and `tricky:` token of `plan/coverage.toml` `[M2]`. A zero bin fails `--strict`. The same seed gives the same bytes.
- **Merges after M2-T2c, M2-T3b and M2-T3c,** because the gate diffs the seed set, and a method the pipeline cannot model yet fails it. Until then the branch is tested by its own unit tests, and waits.

Acceptance:
```
achates gen --seed 1 --count 50 --lang java --out /tmp/m2-g1 && achates gen --seed 1 --count 50 --lang java --out /tmp/m2-g2 && diff -r /tmp/m2-g1 /tmp/m2-g2
achates diff --method all --profile quick          # 0 mismatches, seed set included
make gate
```

## M2-T5b · [untrusted] · builder — generator: Kotlin output; the seed set under every compiler

Read M2-T5a; `docs/fixture-format.md` §5 (M2-T4); `plan/M2.md` "Done when".

- `--lang kotlin|both`: the primitive subset, with M2-T5a's control flow, in Kotlin: `when`, ranges with `until`, `downTo` and `step`, `repeat`, `if` as an expression.
- The gate's seed set is diffed under `javac`, `ecj` (Java) and `kotlinc` (Kotlin). The deep step "generator at scale" uses every compiler.
- **Merges after M2-T2b.**

Acceptance:
```
achates gen --seed 1 --count 50 --lang both --out /tmp/m2-k1 && achates gen --seed 1 --count 50 --lang both --out /tmp/m2-k2 && diff -r /tmp/m2-k1 /tmp/m2-k2
achates diff --method all --profile quick          # 0 mismatches; the report names the three compilers
make gate
```

## M2-T6a · [untrusted] · triage — goldens of the M2 fixtures, full gate, mutants

After every task above and M2-S2 have merged. On a fresh branch from main (`ops/agent -d triage M2-T6a start`):
- **Goldens:** write the golden IR and Lean of every M2 fixture under every wired compiler (`achates fixtures golden --update`). This task intends that change. No golden of an M1 fixture may change: if one does, stop and file it. Request review in `docs/reviews/M2-T6a.md` (`status: requested`).
  - The M1-S1 judge (`tests/fixtures/review/M1-S1`) is an M1 lifter and emitter. M2-T2c's reviewer step scoped it; if it fails on the new goldens, that is the reviewer's to bring in line, not a golden to change.
- **Gate:** run `make gate` twice. Write both tables to `docs/runs/M2.md` (`docs/runs/README.md`). File any failure under "Failures under triage".
  - Also run a cold `scripts/measure-t0.sh --tier gate` and write its CPU, quota, load and pressure lines to `docs/runs/M2.md`. If it stops over budget, also write which steps did not finish.
  - M2-S3 reads the CPU (decision "M2-plan2", item 5). This is a measurement, not a condition of this task.
- **Mutants:** `java mutation/RunCatalog.java --splice docs/runs/M2.md` runs every entry of `mutation/catalog.toml`: the runtime ones through the suites their `caught_by` names (M2-T10), the rewrite ones through M2-T11. A survivor is a finding for the test writer (PLAN §9.5).

Acceptance: `docs/runs/M2.md` has both gate tables and one line per mutant. Every active fixture has its goldens under each wired compiler. No part waits: `achates fixtures lint` prints no `waiting <fixture>` line (a part still waiting names a task id that is not this plan's; file it). `docs/reviews/M2-T6a.md` says `status: requested`.

## M2-T6b · [untrusted] · triage — acceptance record

Run it with `ops/agent triage M2-T6b runs`.
- Run `plan/M2.md`'s acceptance block on main, and add the entry to `docs/runs/M2.md`.
- Check each "Done when" item with its evidence:
  - zero mismatches under the three compilers, the seed set in both languages included (the diff summary per compiler);
  - every M2 tricky construct under each compiler that can produce it (`achates coverage --milestone M2`, which checks the M2 tables hard);
  - the D2 entry: M2-S3 writes it, from M2-T3b's numbers and this record.
- Update the "Last gate" line.

Acceptance: `docs/runs/M2.md` lists every acceptance command and every "Done when" item with a result.

## M2-T7 · [untrusted] · builder — the `.asm` assembler

Read `docs/fixture-format.md` §1, §5, §7; decision "M2-plan", item 7.

- `plan/M2.md` task 7, as written. A listing becomes a class file through ASM. An unknown mnemonic, an undefined or duplicate label, or a missing `.end` is an error, never a partial class. It is wired into `achates fixtures build` as compiler `assembler` (wired at M2). Its `fast` tests run on listings under its own test resources.
- **Where `.asm` fixtures live.** `tests/fixtures/java/<dir>/<Name>.asm`, beside the Java fixtures: the test writer may write there, and builders may not. Remove `tests/fixtures/asm/` as a root of the fixture discovery, and update `docs/fixture-format.md` §1 and §7 to say so.
- Not trusted code: it verifies nothing.
- On main before M2-F5 starts.

Acceptance:
```
./gradlew -q :frontend:fixture:test          # or the module the assembler lives in
achates fixtures lint && make gate
```

## M2-T8 · [untrusted] · builder — the coverage rule during a milestone; four format questions

Read `plan/coverage.toml` (its header and `[M2]`); `docs/fixture-format.md` §3, §4; decision "M1-T10c"; the four `M1-F5:` questions in `git show 0e54595:STATUS.md`; decision "M2-plan", item 2.

- **`achates coverage` without `--milestone`** (the gate's call):
  - The requirements of the tables of earlier milestones, under the compilers of those tables, are checked and fail the run.
  - Everything the current milestone's tables add is checked and printed as a list of what is still missing, with exit 0. That includes their own requirements and their widening of earlier requirements to more compilers. This is the rule for missing goldens (decision "M1-plan", item 7).
  - With `--milestone M<n>`, every table up to n is checked hard, as today. M2-T6b uses it.
- **Sub-tables `[M<n>.<name>]`** (`name` matches `[a-z][a-z0-9-]*`). Each one's requirements are checked under its own `compilers` only. It neither widens nor is widened by the main tables. `[M2.kotlin]` is the first (M2-S2).
- `plan/coverage.toml`'s header comment is the architect's: write the new rules in `docs/testing.md` §9, and in your STATUS line for M2-S2.
- **Format questions** (M1-F5), answered in `docs/fixture-format.md`, with a line each in decision "Fixture format v2":
  1. the `gen` hook in the implicit entry;
  2. `feature` in a method part;
  3. the spelling of a reason's detail: point to `docs/ir-spec.md` section 7 for the lifter's codes, and to `docs/ownership.md` from M3;
  4. the `promoted/<origin>` path.
- Tests on scratch trees: an earlier table's gap fails, a current table's gap is listed with exit 0, `--milestone` fails it, a sub-table's compilers, a malformed sub-table name.

Acceptance:
```
achates coverage                                   # at M1: unchanged output, ok
achates fixtures build --milestone M2 --out build/fixtures > /dev/null && { achates coverage --milestone M2 > /dev/null; test $? -eq 1; }   # [M2] hard: gaps, exit 1
make gate
```

## M2-T9 · [untrusted] · builder — gate growth

Read `docs/notes/gate-budget.md`, `docs/notes/t0-budget.md`, decision "A cold `make gate` well under its budget", decision "M2-plan", item 9; `scripts/gate.sh`, `scripts/build-generated.sh`, `scripts/memo.sh`.

M2 adds about 300 compiled fixture variants to M1's 68: `ecj` doubles the Java ones, and the Kotlin files arrive. It also adds about ten review sets. Measured today, a cold package costs 3.2 CPU-seconds, so 450 packages would be about 1,400 CPU-seconds, more than the whole budget on four cores. Without reducers, the cold gate goes over 600 s. Never raise a budget or drop a check.

1. **Measure** first: the parts of one package's cost (Lake start, elaboration, the C compile of each module, the link). Then choose.
2. **Fewer packages.** Build the fixtures of one compiler several to a package, as `achates diff` already does for generated programs (decision "M1-T7b", item 4): fixtures whose classes are disjoint share one package and one `main`.
   - The golden Lean stays one per fixture.
   - The memo key of a method's differential result stays the method's own fixture's Lean, so that a change to one fixture does not rerun its neighbours.
   - Say in `docs/notes/gate-budget.md` why the build of a merged package checks what the per-fixture build checked.
   - Target: at most half of today's CPU time per fixture.
3. **Narrower memo keys for the review sets.** Today any change reruns every set.
   - Leave out of each set's key the paths that no set reads: `docs/runs`, `docs/reviews`, `docs/notes`, `docs/decisions.md`, `plan/`, `PLAN.md`, `RUNBOOK.md`, `agents/`, and `STATUS.md` except its milestone value.
   - Leave out the other sets' directories, except those the set's `run.sh` names (`M1-S1` runs `M1-T1a`'s `Canon.java`).
   - The deep tier proves the keys. It runs each set once in a scratch copy from which the left-out paths are removed (`STATUS.md` reduced to its milestone line), so a set that reads one fails there, loudly.
   - Run each set's `run.sh --deep` in `make deep` when the set has one.
4. **Projection.** Measure a cold `make gate` and a cold `make t0` on main as it is (with `ecj` on, in a scratch copy at M2), and on a scratch copy grown to M2's size: about 400 fixture variants, for example generated programs placed as fixtures, and the ten new review sets stood in by copies of existing ones. Write the numbers to `docs/notes/gate-budget.md`.
5. If the projection is over 450 s, add reducers until it is under. Candidates: the determinism check only on the fixtures the build changed (argue it), smaller package chunks, a cap per review set. If nothing gets it there, write the gap in your STATUS line for M2-S2.

Acceptance:
```
scripts/measure-t0.sh --tier gate --second          # cold and second run, numbers in docs/notes/gate-budget.md
bash scripts/gate.sh --self-test
make gate
```

## M2-T10 · [untrusted] · builder — the mutant runner runs the suites each entry names; value-codec fixes

Read `mutation/RunCatalog.java`, `mutation/catalog.toml`; decision "M2-plan", item 10; the M1-T4b review findings on `frontend/value` (`git show 0e54595:STATUS.md`, "Findings").

- **`RunCatalog` runs the suite each entry's `caught_by` names,** cheapest first, and counts the entry as caught when any of them fails:
  - `conformance:<op>`, as today;
  - `diff:<profile>`: `achates diff --root <copy>` over the fixtures and the seed set;
  - `proofs:<module>`: `lake build AchatesProof` in the copy.
  
  It records which suite caught each entry. `rt-checkdivisor-low32` (`diff`, through `tests/fixtures/review/M1-S1/DivKept.java`) and `rt-exn-arith-chain` (`proofs`, through `AchatesProof.Runtime`'s chain theorem) are the test cases. Record the result for each in your STATUS line.
  - If `rt-exn-arith-chain` survives `proofs` too, no suite of v0.1 can see the chain: handlers are refused, and an outcome carries the class only. File a "Lemma requests" line for a theorem in `AchatesProof` that pins the chain (the trusted builder's), and a Findings line.
- **`frontend/value`:**
  - `Json.string()` accepts only ASCII hex digits in a `\u` escape, with a vector in `tests/values/achates-value-0.1.ndjson` (`dir` `in`, `sig` `(J)J`, `error` `syntax`; the fullwidth digits written as escapes);
  - `Outcome.Threw.isClassName` is linear and cannot overflow the stack (a name of 2,500 segments). `tests/fixtures/review/M1-T4b/known-diff.tsv` may then show a line that is no longer a difference: tell the reviewer in your STATUS line, since the file is theirs.

Acceptance:
```
java mutation/RunCatalog.java --only rt-checkdivisor-low32,rt-exn-arith-chain          # both caught (or the option the runner has)
./gradlew -q :frontend:value:test
make gate
```

## M2-T11 · [untrusted] · builder — rewrite mutants of the structurer's and the emitter's output

Read decision "M2-plan", item 10; `docs/ir-spec.md`; `docs/naming.md` "Generated code"; `mutation/RunCatalog.java` after M2-T10.

The test writer may not read `frontend/{lift,structure,emit}`, so it cannot write a `replace-def` of a Java method. The structurer's and emitter's planted bugs are written as rewrites of their output instead: a structurer bug shows as wrong IR, an emitter bug as wrong Lean.
- **New kinds** in `mutation/catalog.toml`:
  - `kind = "ir-rewrite"`, with `component` `lift` or `structure`: applied to every IR document between `achates extract` and `achates lean`;
  - `kind = "lean-rewrite"`, with `component` `emit`: applied to the generated Lean before it is built.
  
  The new field `rewrite = "<name>"` names one of these. Each applies at every place it matches, in every document of the run. An entry whose rewrite matches nothing in the suite is reported "not applicable" (a coverage gap for the test writer), never "caught".

  | `rewrite` | Kind | What it changes |
  |---|---|---|
  | `break-outer` | ir | a `break` that leaves an inner loop leaves the loop around it instead |
  | `continue-as-break` | ir | a `continue` becomes a `break` of the same loop |
  | `drop-else` | ir | an `if` loses its `else` |
  | `swap-arms` | ir | the two arms of an `if` are exchanged, the condition kept |
  | `cmp-strict` | ir | a strict comparison becomes non-strict, and the reverse (`<` and `<=`, `>` and `>=`) |
  | `fallthrough-break` | ir | a case that falls through ends instead |
  | `exit-tag-swap` | lean | two exit tags of a loop with two or more exits are exchanged where the loop is called |
  | `tuple-swap` | lean | two components of the same type in a loop function's result are exchanged |

  Fix each rewrite's exact matching in `docs/notes/mutation.md`. A new rewrite is a decision entry plus a row here, added at the architect's next checkpoint.
- `RunCatalog` runs a rewrite entry with the suite its `caught_by` names (`diff:smoke`, `diff:quick`), on a scratch copy of the build outputs. It never changes the tree.
- Tests: each rewrite on a hand-built document or Lean file changes what it should and nothing else.

Acceptance:
```
java mutation/RunCatalog.java --self-test          # or the tests of the runner, named in the STATUS line
make gate
```

## M2-T12 · [untrusted] · builder — fixtures that wait for a task (`STATUS.md` "Waiting fixtures")

Read decision "M2-replan"; `docs/fixture-format.md` §3.1 and the command table; `docs/testing.md`; `frontend/fixture` (`Milestone`, `Fixture.active`, `FixtureSet`, `FixtureBuild`, `FixtureList`), `frontend/cli` (`FixturesCommand`, `GoldenIr`, `DiffUnits`, `CoverageCommand`, `AffectedCommand`), `frontend/coverage`, `scripts/gate.sh` (`review_tree`, `review_scratch`, the self-test).

First, in the first free builder slot: M2-T1a and M2-T1d cannot merge without it.

- **The section.** The architect wrote it at M2-replan; keep its form:
  ```
  ## Waiting fixtures
  - `tests/fixtures/review/M2-T1a/` · M2-T2c, M2-T3b, M2-T3c · architect, 2026-10-01
  ```
  - It runs from the line `## Waiting fixtures` to the next line that starts with `## `.
  - Each line in it that starts with `- ` is an entry: a path between backticks, then ` · `, then one or more task ids separated by `, `, then optionally ` · ` and free text.
  - The path is relative to the repository root and under `tests/fixtures/`: a file, or a directory when it ends in `/`.
  - A task id is `M<n>-<name>`, with `<name>` matching `[A-Za-z0-9]+`.
  - Comments and blank lines are ignored. No section: nothing waits.
  - A line that starts with `- ` and does not parse is lint error `waiting-syntax`, at `STATUS.md:<line>`.
- **Done.** A task is done in either case:
  - the lines from `## Done this milestone` to the next `## ` include one that begins with `- <id> · `. That is exact: `- M2-T2c review · …` is not M2-T2c's line, and the task list's `- M2-T2c · untrusted · …` is in another section;
  - the `n` of its id is below the current milestone.
- **Active** (`docs/fixture-format.md` §3.1, which you rewrite).
  - A part is active when its milestone is at most the current one, and every task named by every entry that matches its file is done.
  - A part held back by entries alone is **waiting**. One whose milestone is later is deferred; deferred wins when both apply.
  - One function decides it, and every reader of the active set calls it: `fixtures lint|build|list|golden|ir|lean`, `diff` (the fixtures), `coverage`, `affected`. The determinism check and t0's steps go through those.
  - `--milestone` keeps its meaning. `--with-waiting` (on the same commands) treats waiting parts as active. It is for the builder of an awaited task, before its Done line.
- **Listed, never dropped.**
  - Wherever `deferred` lines are printed, print `waiting <key>::<selector> (<ids not done>)` for each waiting part, and a count.
  - `fixtures list --json` gives each part its waiting ids.
  - An entry that matches no fixture prints `waiting entry matches no fixture: <path>`. That is not an error: entries go in before their fixtures merge.
- **Guards** (lint errors, at line 0 of the fixture):
  - `waiting-active`: a part would wait, and its fixture has a golden IR or Lean module under some compiler (`tests/fixtures/expected/`; a reviewer's `expected/` directory is not a golden), or its milestone is earlier than the current one. A waiting entry holds back new work. It never switches off a check that runs.
  - `waiting-later`: an entry that matches the part names a task of a later milestone than the part's.
- **Gate keys** (`scripts/gate.sh`):
  - The review sets' keys (`review_tree`) carry what the tools read of `STATUS.md`: the milestone, the entries, and which of the ids they name are done. A Done line of a task that no entry names leaves every key as it is.
  - `review_scratch` (deep tier) keeps the same in the copy's `STATUS.md`, so a set sees the same active fixtures there as in the checkout.
  - `--self-test` gains checks: a Done line of a named task changes the keys; one of an unnamed task does not; a new entry changes them.
- `achates affected` keeps ignoring `STATUS.md`, as it does for the milestone line. Write in `docs/testing.md` that the gate, not t0, is the first to judge a part that a Done line activates. Also there: the rule, `--with-waiting`, the keys.
- Not trusted code; no review file.
- Fast tests, on scratch trees:
  - an M2 fixture under a directory entry is waiting in lint, build, list, golden, diff and coverage;
  - one of its two tasks done, still waiting; both done, active;
  - a task of an earlier milestone counts as done;
  - the task list's lines and review lines do not count;
  - a file entry beside a directory entry: their ids add up;
  - `waiting-active` (a golden; an M1 part), `waiting-later`, `waiting-syntax`;
  - `--with-waiting`; no section.

Acceptance:
```
./gradlew -q :frontend:fixture:test :frontend:cli:test :frontend:coverage:test
d=$(mktemp -d) && git archive HEAD | tar -x -C "$d" && mkdir -p "$d/tests/fixtures/review/M2-T1a" \
  && git show M2-T1a:tests/fixtures/review/M2-T1a/Joins.java > "$d/tests/fixtures/review/M2-T1a/Joins.java" \
  && achates fixtures lint --root "$d" | grep -q '^waiting review/M2-T1a/Joins.java::' \
  && sed -i 's/^## Done this milestone$/&\n- M2-T2c · x\n- M2-T3b · x\n- M2-T3c · x/' "$d/STATUS.md" \
  && ! achates fixtures lint --root "$d" | grep -q '^waiting review/M2-T1a/'
bash scripts/gate.sh --self-test
make gate
```
The second line copies a fixture of the reviewer's set into a scratch copy of the commit: it waits, and it is active once the three tasks have Done lines.

## M2-T13 · [untrusted] · builder — each review set within its 30 s, as a CPU cap

Added at M2-S2 (decision "M2-S2", item 6). Read decisions "M2-plan" item 9, "M2-T9" and "M2-S2"; `docs/notes/gate-budget.md` ("M2-T9", "What is left"); `scripts/gate.sh` as M2-budget3 leaves it (the CPU column of each step).

M2-T9's projection of a cold gate at M2's size is over 450 s on this host (about 570 s at the 2.2 cores' worth it gives a gate), and the review sets are the largest share of it. Decision "M2-plan" item 9 gives a set 30 s in the gate on a quiet machine, and several sets are over that already (M2-T1a, M2-T1d and M2-T2a, by their Done lines). The rule gets a check. No budget is raised and no check is dropped.

1. **Measure** each set alone, cold (no memo), in the agent image: wall and CPU, with the host's load. The CPU of a set is that of its own processes and, for a set that runs Gradle, what the daemon does for it (say how you count it). Table in `docs/notes/gate-budget.md`, "M2-T13".
2. **The cap.** In `scripts/gate.sh` the step `review fixtures: <set>` fails, with `OVER CAP` in its row, when the set's CPU is over 60 s: two cores' worth of the 30 s (decision "M2-S2"). A memoized set is not measured again. The tier budgets are unchanged. `run.sh --deep` (`make deep`) is not under the cap. The sets in `TIMED_REVIEW_SETS` are under it too.
   - If step 1 shows that 60 CPU-seconds is not what a set that takes 30 s alone on a quiet machine uses, commit the table, write the numbers in your STATUS line and stop: the architect sets the cap. Never choose it yourself.
   - `--self-test`: a set over the cap fails the gate, one under it passes, and the row shows the CPU.
   - `docs/testing.md` §7, the row of the step, in the same commit.
3. **Projection.** After M2-R1, redo M2-T9's projection at M2's size with the sets' measured CPU, and measure a cold `make gate` on main. Numbers in `docs/notes/gate-budget.md`. If it is still over 450 s at the cores this host gives, write the gap in your STATUS line: the next checkpoint plans the next reducer.

Not trusted code; no review file. **Merges after M2-R1** (without it the cap turns the gate red) and after M2-budget3 (it builds on its CPU column).

Acceptance:
```
bash scripts/gate.sh --self-test          # the cap fails a set over it
make gate                                 # every set under the cap; the cpu column filled
```

## M2-R1 · [untrusted] · reviewer — the review sets under the cap

Added at M2-S2 (decision "M2-S2", item 6). Run it with `ops/agent -d reviewer M2-R1 start`; it takes no builder slot. Read decision "M2-plan" item 9 ("slower checks go behind `run.sh --deep`"), M2-T13 above, `docs/notes/gate-budget.md`, each set's `README` and `run.sh`.

- Measure each set under `tests/fixtures/review/` alone, cold: `/usr/bin/time -f '%e s, %U + %S cpu' bash tests/fixtures/review/<set>/run.sh .` from the root (the gate's call), or the CPU column of `make gate` once M2-budget3 is merged. For a set that runs Gradle, add what the daemon does for it.
- A set over 60 CPU-seconds (or over 30 s alone on a quiet machine) keeps a part under that in its gate run, and moves the rest behind `run.sh --deep`, which `make deep` runs (M2-T9). **A check moves; it is never dropped.** The deep part runs every check at today's size. The gate part runs each kind of check on fewer inputs (fewer random programs, graphs or seeds), so that a change that breaks a check still fails the gate.
- Every set over the cap, also those of M0 and M1: the sets are reviewers' files, and this follows a change of the gate's rule, not a disagreement (as M2-T1a step 3).
- Each changed set's `README` says what runs in the gate and what in `--deep`, with the numbers. List them in your STATUS line.
- `make gate`, then `make deep` for the sets you changed, in the foreground.

Acceptance:
```
for r in tests/fixtures/review/*/run.sh; do /usr/bin/time -f "%U %S $r" bash "$r" . > /dev/null; done      # user + sys of each set at most 60
make gate
```
Merges before M2-T13.

## M2-budget4 · [untrusted] · builder — the gate's order, its memo, a build cache for all worktrees, the catalog's memo

Started on 2026-10-02 outside this list, from M2-T6a's failure (5) (`STATUS.md`, "Failures under triage"). It was entered at M2-S3 as the reducer that decision "M2-plan2" item 5 asks for: M2-T6a's cold gate used 1,592 CPU-seconds, over the 1,350 of that item (decision "M2-S3", item 3). The builder's own record is `docs/notes/budget4.md` and its decision on the branch. No budget is raised, no check is dropped and no rule changes.

What it does:
- **A queue for the gate's pool.** The ready step with the greatest expected time, plus the chain of steps behind it, starts first. The differential starts as soon as the packages are built, the Gradle build starts after the install, and the timed set runs last and alone.
- **Memo steps.** Golden, `make check-roles`, conformance, the determinism check and the differential are memoized on the whole tree and the tool versions. `make deep` runs the last three fresh.
- **A Gradle build cache shared by the worktrees.** Under the cache volume, with relative paths for the tests' inputs (`achates.convention.PathProperties`). The same change in `frontend/{emit,lift,structure}/build.gradle.kts` is trusted, so it is a patch (`docs/notes/budget4-trusted.patch`) for a builder-trusted step after this merges (`plan/M3.md`, "Carried from M2-S3").
- **`mutation/RunCatalog.java`.** A memo of each entry's verdict, and `--only` with `--splice` replaces only the named rows.

**Its numbers** decide whether M3-plan plans another reducer (decision "M2-S3", item 3). Record them in `docs/notes/budget4.md` section 5 and in the STATUS line:
- a cold `scripts/measure-t0.sh --tier gate` on the branch with main merged, the same command as M2-T6a's, with its table and its CPU, load, pressure and quota lines;
- two `make gate` runs in a row, with the second within the 30 s of PLAN §10.3.

The operator reads the merge's gate on main. If the cold CPU is over 1,350, or the merge's gate on main is over 450 s at load 8 or less, the next reducer is M3-plan's. Otherwise M2-T6a (5) closes here.

Acceptance:
```
bash scripts/gate.sh --self-test          # the queue, the memo steps
java mutation/RunCatalog.java --self-test
scripts/measure-t0.sh --tier gate         # cold; its table and CPU line recorded (a run over budget counts: decision "M2-over-budget")
make gate && make gate                    # the second within 30 s
```

## M2-F1 · [untrusted] · test-writer — Java tricky source, `tests/fixtures/java/tricky/`

Read `docs/fixture-format.md` (v2, with M2-T7's and M2-T8's changes when merged), `tests/fixtures/CATALOG.md`, `docs/ir-spec.md` (M2-T1a: the constructs and the nesting bound), PLAN §3.1, §9.3, the JVMS and the Java Language Specification. Do not read `frontend/{lift,structure,own,emit,kotlin}` or `lean/AchatesExec`.

- The catalog's §4.1 entries marked M2, Java files, among them:
  - ternaries: on `int`, on `long`, mixed widths, nested, inside a condition, yielding a `boolean`;
  - short circuits `&&` and `||`, mixed, and `&` and `|` on booleans;
  - labeled `break` and labeled `continue`;
  - `return` inside nested loops; nested loops with `continue` on the outer loop;
  - do-while, with `continue`; `while (true)` with `break`; `for` with `break` and `continue`; `for` with two variables; loops that run zero times; a `long` loop counter; steps other than 1; a loop whose only exit is a `return`;
  - dense, sparse and nested switches; fallthrough; `default` in the middle; `break` and `continue` inside a switch inside a loop; a Java 21 switch expression with `yield`;
  - compound assignments that mix widths, compound shifts, `x++` and `++x` used as values;
  - an `else if` chain, and a nesting of loops and ifs, deeper than the IR's nesting bound (`docs/ir-spec.md`).
- `compilers: javac, ecj` unless one cannot compile the construct (say why after the header). The Kotlin twins are M2-F2's.
- **Inputs:** loops iterate thousands of times, not millions (`plan/M2.md` "Carried"). Bound a parameter with the header's `bound` field, never with a mask in the body.
- Name the constructs with `plan/coverage.toml`'s `[M2]` tokens. Verdict and evidence come from the rule text, never from the tool.

**Where it writes** (decision "M2-S2"; "Every task" says what the lists mean). All in `tests/fixtures/java/tricky/`, `<Name>.java`:
- **waits** for M2-T2c, M2-T3b and M2-T3c (one line each in `STATUS.md`): `TernaryInt`, `TernaryLong`, `TernaryMixedWidth`, `TernaryNested`, `TernaryInCondition`, `TernaryBoolean`, `ShortCircuitAnd`, `ShortCircuitOr`, `ShortCircuitMixed`, `NonShortCircuit`, `LabeledBreak`, `LabeledContinue`, `ReturnInNestedLoops`, `NestedLoopsContinueOuter`, `DoWhile`, `DoWhileContinue`, `WhileTrueBreak`, `ForBreakContinue`, `ForMultiVar`, `LoopZeroIter`, `LoopLongCounter`, `LoopStepN`, `LoopInfiniteBounded`, `SwitchDense`, `SwitchSparse`, `SwitchFallthrough`, `SwitchDefaultMiddle`, `SwitchBreakInLoop`, `SwitchContinueInLoop`, `SwitchExpression`, `SwitchNested`, `AlgoPopCount`, `AlgoReverseBits`, `AlgoGcdIter`, `NestingElseIfChain`, `NestingDeep`. `NestingElseIfChain` (an `else if` chain) and `NestingDeep` (loops and ifs) are the two fixtures nested deeper than the bound; add them to `CATALOG.md` §4.1;
- **judged at once**: `TrickyCompoundLongInt`, `TrickyCompoundShift`, `TrickyIncDec`;
- not here: the `Recursion…` entries of §4.1 (M2-F3's), and the Kotlin twins (M2-F2's).

Acceptance:
```
achates fixtures lint tests/fixtures/java/tricky && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
The branch merges once its gate is green (M2-T12 is on main). The files on the "waits" list wait for M2-T2c, M2-T3b and M2-T3c (their lines were written at M2-S2 and replace M2-replan's directory line). When they become active, a disagreement is a finding for `STATUS.md`, never an edit to make it pass.

## M2-F2 · [untrusted] · test-writer — Kotlin tricky source, `tests/fixtures/kotlin/tricky/`

Read as for M2-F1, plus the Kotlin language specification and M2-T4's lines in `docs/fixture-format.md` §5.

- The catalog's §4.2 entries marked M2:
  - `when` on ints: constant branches, ranges (`in 1..5`), no subject, `else`;
  - `until`, `downTo`, `step`;
  - `repeat`;
  - an empty range, and a range that ends at `MAX_VALUE`;
  - `if` as an expression;
  - `tailrec`;
  - a user `inline fun` with a body that is not a lambda.
- The Kotlin twins of the §4.1 entries marked M2 with `J·K` (same stem as M2-F1's Java file, `compilers: kotlinc`, `milestone: M2`).
- Inputs bounded as in M2-F1. `covers` tokens: those of `plan/coverage.toml` `[M2.kotlin]` (M2-S2), which are the `[M2]` ones Kotlin can write and the Kotlin-only ones.

**Where it writes** (decision "M2-S2"; "Every task" says what the lists mean). All in `tests/fixtures/kotlin/tricky/`, `<Name>.kt`:
- **waits** for M2-T2b, M2-T2c, M2-T3b and M2-T3c: the §4.2 entries `KtWhenInt`, `KtWhenRanges`, `KtWhenNoSubject`, `KtWhenElse`, `KtUntil`, `KtDownTo`, `KtStep`, `KtRepeat`, `KtRangeEmpty`, `KtIfExpression`, `KtTailrec`; and the twins of M2-F1's files `TernaryInt`, `TernaryLong`, `TernaryMixedWidth`, `TernaryNested`, `TernaryInCondition`, `TernaryBoolean`, `ShortCircuitAnd`, `ShortCircuitOr`, `ShortCircuitMixed`, `NonShortCircuit`, `LabeledBreak`, `LabeledContinue`, `ReturnInNestedLoops`, `NestedLoopsContinueOuter`, `DoWhile`, `DoWhileContinue`, `WhileTrueBreak`, `ForBreakContinue`, `LoopZeroIter`, `LoopLongCounter`, `LoopStepN`, `LoopInfiniteBounded`, `SwitchDense`, `SwitchSparse`, `SwitchBreakInLoop`, `SwitchContinueInLoop`, `SwitchNested`, `AlgoPopCount`, `AlgoReverseBits`, `AlgoGcdIter`, `NestingElseIfChain`, `NestingDeep`. `LabeledBreak`, `LabeledContinue` and `NestedLoopsContinueOuter` are `J` in the catalog, but Kotlin has labels (`break@outer`) and `[M2.kotlin]` asks for them: make them `J·K`;
- **judged at once**: `TrickyCompoundLongInt`, `TrickyCompoundShift`, `TrickyIncDec`, `KtInlineFun` (the trial of decision "M2-S2": a straight-line `inline fun` is modeled today);
- no twin, and say so in the catalog: `ForMultiVar` (Kotlin's `for` has one variable), `SwitchFallthrough` (`when` does not fall through), `SwitchDefaultMiddle` (`else` is last), `SwitchExpression` (`yield`; `KtWhenElse` is Kotlin's form);
- the `Recursion…` twins are M2-F3's.

Acceptance:
```
achates fixtures lint tests/fixtures/kotlin && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges once its gate is green (M2-T12 is on main). The files on the "waits" list wait for M2-T2b, M2-T2c, M2-T3b and M2-T3c (lines written at M2-S2; they replace M2-replan's directory line).

## M2-F3 · [untrusted] · test-writer — bounded recursion and calls

Read as for M2-F1.

- `plan/M2.md`'s list: gcd, a bounded Fibonacci, mutual recursion of two static methods.
- The catalog's §1.13 entries marked M2: static calls with `int`, `long` and mixed descriptors; a chain of five calls (argument evaluation order); direct and mutual recursion.
- The §4.1 recursion entries: a depth counter, an explicit depth limit, a factorial whose result overflows `int` and `long`.
- A call whose callee throws; a call whose result is dropped.
- Java files with their Kotlin twins.
- Recursion depth bounded with `bound`, so that neither the JVM nor the model runs out of stack (the promise assumes no `StackOverflowError`, PLAN §13).

**Where it writes** (decision "M2-S2"; "Every task" says what the lists mean). Java files `<Name>.java`, Kotlin twins `<Name>.kt` with the same stem:
- **waits**, Java for M2-T2c, M2-T3b and M2-T3c, Kotlin for M2-T2b as well: in `tests/fixtures/{java,kotlin}/spec/` the §1.13 entries `CallStatic`, `CallChain`, `CallRecursion`, `CallMutualRecursion`, `CallCalleeThrows` (`CallCalleeThrows`, a call whose callee throws, is new: add it to `CATALOG.md` §1.13); in `tests/fixtures/{java,kotlin}/tricky/` the §4.1 entries `RecursionGcd`, `RecursionFibBounded`, `RecursionMutualParity`, `RecursionDepthCounter`, `RecursionOverflowFact`;
- a call whose result is dropped is `StackPop` (§1.10), M2-F7's file: do not write another.

Acceptance:
```
achates fixtures lint && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges once its gate is green (M2-T12 is on main); its lines were written at M2-S2.

## M2-F4 · [untrusted] · test-writer — planted bugs for the lifter, structurer and emitter

Read `docs/ir-spec.md`, `docs/naming.md` "Generated code" (when M2-T3b has written it), PLAN §6.3 and §9.5; the rewrite table in M2-T11 above. Do not read the trusted sources.

- `mutation/catalog.toml` entries of the kinds `ir-rewrite` and `lean-rewrite` (M2-T11). They cover at least `plan/M2.md`'s three: a `break` that exits the wrong loop, a `continue` treated as `break`, an exit tag swapped. Add others from the table. For each, say in `caught_by` which suite and which fixture or program should catch it.
- If a planted bug you want is not in the table, describe it in a Findings line in the table's terms (what changes in the IR or the Lean). The architect adds it at the next checkpoint.
- Runtime entries for M2-T3a's comparisons (`replace-def`, the M1 schema): a comparison made unsigned, `lcmp` with its sign inverted, a comparison off by one.

**Where it writes** (decision "M2-S2"). `mutation/catalog.toml` only: no fixture, no waiting line.

Acceptance:
```
test "$(grep -c '^kind = "ir-rewrite"\|^kind = "lean-rewrite"' mutation/catalog.toml)" -ge 3
make gate
```

## M2-F5 · [untrusted] · test-writer — the `.asm` listings

Read `docs/fixture-format.md` §7 (as M2-T7 leaves it), `CATALOG.md` §2, the JVMS (§4.9, §4.10.2.4 on `jsr`/`ret`, §4.10.1).

- The two listings the catalog plans: a `jsr`/`ret` subroutine in a class file of a version that allows it, and a loop with two entries. They go at `tests/fixtures/java/spec/<Name>.asm` (decision "M2-plan", item 7). Update the catalog's paths (§0, §2).
- Also, if the format allows it: the stack shapes no compiler emits for M2's types (`swap`, `pop2` of two ints).

**Where it writes** (decision "M2-S2"; "Every task" says what the lists mean). In `tests/fixtures/java/spec/`:
- **waits** for M2-T2c: `UnsupIrreducible.asm` (until the CLI runs the structurer, the lifter refuses the branch, not the graph);
- **judged at once**: `UnsupJsrRet.asm` (`jsr` and `ret` are refused by section 7's step 1 in M1 and in M2 alike), and the stack listings of M2's types, `StackSwap.asm` and `StackPop2Ints.asm` (`swap` and `pop2` are L2, translated since M1; add `StackPop2Ints` to the catalog, and give `StackSwap` the milestone its listing needs). If the `jsr` listing needs a branch other than `jsr` and `ret`, it needs a line for M2-T2c: ask first.

Acceptance:
```
achates fixtures lint && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges once its gate is green (M2-T12 is on main); the line of `UnsupIrreducible.asm` was written at M2-S2.

## M2-F6 · [untrusted] · test-writer — Kotlin twins of M1's `J·K` entries

M2-S2 kept it (decision "M2-S2", item 1: the twins cost at most about 5 % of a cold gate at M2's size, and `[M2.kotlin]`'s M1 opcodes need them).

- The Kotlin twins of the catalog's §1.1–§1.6, §1.10 and §5 entries marked M1 and `J·K`, in `tests/fixtures/kotlin/{spec,pitfall}/`, with `milestone: M2` (CATALOG §0).
- Where Kotlin has no form of the construct (chained assignment, which gives `dup` in Java), say so in the catalog instead of writing a twin.

**Where it writes** (decision "M2-S2"; "Every task" says what the lists mean). `tests/fixtures/kotlin/spec/<Name>.kt` for the §1.1–§1.6 and §1.10 entries marked M1 and `J·K`, `tests/fixtures/kotlin/pitfall/<Name>.kt` for the §5 ones, with the stem of the Java file. All **judged at once**: no waiting line, since the pipeline models `kotlinc`'s code for M1's constructs today (decision "M2-S2", item 2: eight such twins, 22 methods, all passed `achates diff`). None of these stems is on a "waits" list (`ConvBoolInt` and `BoolBranch` are M2 entries, M2-F7's).

Acceptance:
```
achates fixtures lint tests/fixtures/kotlin && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges once its gate is green. Its fixtures are judged in the commits that add them: a mismatch is a finding for `STATUS.md`, never an edit to make it pass.

## M2-F7 · [untrusted] · test-writer — JVMS and pitfall fixtures for the M2 groups

Read as for M2-F1.

- `tests/fixtures/java/spec/`: the catalog's entries marked M2 in:
  - §1.5 and §1.6: a `boolean` from an int expression and back; a `boolean` parameter as a branch condition; a `boolean` returned from a comparison;
  - §1.7: every `if<cond>` against zero, every `if_icmp<cond>`, `lcmp` under the six relations, `goto`, `tableswitch`, `lookupswitch`, negative and extreme keys, a switch with only `default`;
  - §1.10: a discarded `int` and a discarded `long` call result;
  - §1.14: returns from several places.
- `tests/fixtures/java/pitfall/`: the §5 entries marked M2 (a `boolean` made from an int; a loop counter run past `MAX`), and comparison pitfalls you find in the JVMS: signedness of comparisons, `lcmp` against an `int` comparison of truncated values.
- **Move to later milestones** the entries that need what M2 does not have: a switch on a `byte` or `char` selector (narrow types, M3); `athrow` of a fresh exception (`new` and a constructor call, M4); anything that compares a reference with `null` (M3). Update their `M` column.
- Java files with their Kotlin twins. Name the `[M2]` tokens.

**Where it writes** (decision "M2-S2"; "Every task" says what the lists mean). Java files `<Name>.java`, Kotlin twins `<Name>.kt` with the same stem:
- **waits**, Java for M2-T2c, M2-T3b and M2-T3c, Kotlin for M2-T2b as well: in `tests/fixtures/{java,kotlin}/spec/` `ConvBoolInt`, `BoolBranch`, `IfZero`, `IfIcmp`, `LongCmp`, `Goto`, `TableSwitch`, `LookupSwitch`, `SwitchNegKeys`, `SwitchDefaultOnly`, `StackPop`, `ExitReturnMulti`; in `tests/fixtures/{java,kotlin}/pitfall/` `PitBoolFromInt`, `PitLoopCounterOverflow`, `PitCompareWidening`, `PitCompareSigned`, `PitLcmpValues` (the catalog's names for the comparison pitfalls above);
- **judged at once**: `tests/fixtures/kotlin/spec/SwitchDefaultOnly.kt` (`kotlinc` drops a `when` with only `else`; `javac` keeps a `lookupswitch`, so the Java file waits);
- moved, no line: `SwitchOnNarrow` (M3), `ThrowFresh` and `ThrowConditional` (M4: `athrow` of a fresh exception);
- **waits**, added at M2-plan2 (decision "M2-plan2", item 4; M2-F4's finding in `STATUS.md`): `tests/fixtures/java/tricky/NestedLoopsTwoBreaks.java` (M2-T2c, M2-T3b, M2-T3c) and its twin `tests/fixtures/kotlin/tricky/NestedLoopsTwoBreaks.kt` (M2-T2b as well), one line each. The rewrites of `mutation/catalog.toml` have no place in today's fixtures for these constructs (`docs/notes/mutation.md`). Write a method for each:
  - an inner loop with two `break`s of its own inside an outer loop, and a statement after the inner loop that tells the two exits apart (`ir-break-outer`);
  - a loop that leaves two `int` locals, and one that leaves two `long` locals, with values that differ, both read after the loop by an expression that is not symmetric in them (`lean-tuple-swap`);
  - a `switch` statement in a loop whose case ends in `break`, followed by a statement of the loop's body that reads what the case wrote (`ir-fallthrough-break`). Put it in the Kotlin twin only if Kotlin can write it; otherwise say so in the catalog.

  Add the entry to `CATALOG.md` §4.1 (`J·K`). Add the new methods to the `caught_by` of the entries `ir-break-outer`, `lean-tuple-swap` and `ir-fallthrough-break` in `mutation/catalog.toml`. Bound the inputs as in M2-F1.

Acceptance:
```
achates fixtures lint tests/fixtures/java && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges once its gate is green (M2-T12 is on main); its lines were written at M2-S2, one per file, since `spec/` and `pitfall/` hold M1 fixtures.

## M2-F8 · [untrusted] · test-writer — the unsupported features the catalog places in M2

Read as for M2-F1, and PLAN §3.2, §7.

- The catalog's §2 entries marked M2: `float` and `double` arithmetic, a `float` parameter or return passed through, conversions to and from `double` and `float`, `fcmpl` and `dcmpg`; a lambda, a method reference, string concatenation; `try`/`catch`, `try`/`finally`, try-with-resources; a class literal.
- Java files with their Kotlin twins where Kotlin has the construct.
- Verdict, reason and evidence from PLAN §7 and `docs/fixture-format.md` §6.1, never from the tool.

**Where it writes** (decision "M2-S2"). `tests/fixtures/java/spec/Unsup<…>.java` and `tests/fixtures/kotlin/spec/Unsup<…>.kt`, the catalog's names (§2). All **judged at once**: the lifter's first step refuses each feature today as it will after M2-T2c, and a `REJECT` verdict is checked from M3 (`achates evidence`), so none waits.

Acceptance:
```
achates fixtures lint && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges after M2-S1.

## M2-F9 · [untrusted] · test-writer — conformance cases for the new operations

Read `docs/conformance-format.md`, `docs/naming.md` "Runtime" (M2-T3a), PLAN §8 ("Comparisons"), §9.2, JVMS §6.5 (`lcmp`, `if_icmp<cond>`, `if<cond>`). Do not read `lean/AchatesExec`.

- For each operation M2-T3a adds: the edge list, the exhaustive small-domain spec and the JVMS corner rows. Cover equal operands, neighbours at ±1, `MIN` against `MAX` both ways, zero against the extremes, and values whose truncation to `int` compares differently from the `long`.
- `MAX` goes back into the long domains of the M1 case files (`ladd` … `l2i`): `Domain.parse` handles it since M1-T5b (M1-F1's finding).
- No expected results: the JVM computes them. Update `CATALOG.md` §6.

**Where it writes** (decision "M2-S2"). `conformance/cases/<op>.case`, one per operation of `plan/coverage.toml` `[M2]` `conformance` (`lcmp`, `icmpeq` … `icmple`), and the M1 long case files: no fixture, no waiting line.

Acceptance:
```
achates conformance --check-cases
make gate
```
Merges after M2-T3c. A mismatch is a finding for `STATUS.md`.

## M2-F10 · [untrusted] · test-writer — fixtures for the emitter's names

Read `docs/naming.md` ("Generated code", "Names"), `docs/fixture-format.md`. The finding of M1-T6, as it stood: `git show 0e54595:STATUS.md`, "Findings".

- `tests/fixtures/java/spec/` (or the directory the catalog gives), static methods with no branch and no call, covering:
  - parameters named like Lean keywords or runtime names (`end`, `fun`, `Java`, `q1`);
  - a method whose name begins with `unsafe`, and one named `sorry`;
  - two overloads of one name (`int` and `long`);
  - a division whose result is dropped;
  - parameters named `_hyg` and `_root_`;
  - classes and packages with those names, where Java allows them.
- One Java file has one package, so a class `p.p.A` beside `p.A` needs an `.asm` listing (M2-T7).
- `docs/naming.md` says the emitter refuses some documents as a whole (names it cannot write). The fixture format has no verdict for that. Leave those cases to `tests/fixtures/review/M1-T6`, and say so in the catalog.
- Add the entries to `CATALOG.md`.

**Where it writes** (decision "M2-S2"). `tests/fixtures/java/spec/<Name>.java` (and the `.asm` listing), under names no "waits" list uses. All **judged at once**: straight-line methods, which the pipeline models today, so no waiting line.

Acceptance:
```
achates fixtures lint && achates fixtures build --milestone M2 --out build/fixtures
make gate
```
Merges after M2-S1.

## M2-S1 · [untrusted] · triage — the milestone switch, with the ECJ goldens of M1's fixtures

After M2-T1c, M2-T4 and M2-T8 have merged, and M2-T4's trial shows that the M1 lifter lifts every ECJ variant of an M1 fixture. If it does not, M2-S1 waits for M2-T2c, M2-T3b and M2-T3c, and the M2 fixtures stay deferred until then (decision "M2-plan", item 1). On a fresh branch from main (`ops/agent -d triage M2-S1 start`):
- Set `**Milestone:** M2` in `STATUS.md`. The rest of that line stays as the architect wrote it.
- `achates fixtures golden --update` writes the `ecj` IR and Lean of the 51 M1 fixtures that list `ecj`. `git status` must show only new files under `tests/fixtures/expected/{ir,lean}/ecj/`. A changed `javac` golden is a stop: file it.
- `make gate` twice, both green; start `docs/runs/M2.md` with both tables and the counts per compiler.
- Request review in `docs/reviews/M2-S1.md` (`status: requested`). The reviewer judges the ECJ goldens as the M1-S1 review judged `javac`'s: a second lifter on ECJ's class files, the M1-T1a reviewer's `Canon` against the JVM, and a second emitter. The reviewer files the set in `tests/fixtures/review/M2-S1/`.
- `STATUS.md`: remove the "Blockers" line on the switch.

Acceptance:
```
grep -q '^\*\*Milestone:\*\* M2' STATUS.md && achates fixtures golden && make gate
grep -q '^status: requested' docs/reviews/M2-S1.md
```

## M2-S2 · architect — checkpoint

After M2-S1, M2-T3a, M2-T8 and M2-T9 have merged (`ops/agent architect M2-S2 "Do M2-S2 in plan/M2-tasks.md"`):
- **`plan/coverage.toml`:**
  - add `[M2.kotlin]` (`compilers = ["kotlinc"]`) from the draft below;
  - add the comparison operations under M2-T3a's names to `[M2]` `conformance`;
  - fix anything M2-T4's trial or a Findings line shows a compiler cannot produce.
- **Kotlin twins of M1's entries** (`plan/M2.md` "Carried"): keep or drop M2-F6, from M2-T9's numbers (the cold gate with and without them). Write it to `docs/decisions.md` as "M2-S2". No rule changes either way. If dropped, the `[M2.kotlin]` requirements must still be met by the other Kotlin fixtures.
- **Budget:** if M2-T9's projection is over 450 s, plan the next reducer as a task here before more fixture branches merge.
- Add any rewrite the test writer asked for (M2-F4) to M2-T11's table, with a decision line.
- `STATUS.md`: the task list and the state of the switch.

Acceptance: `achates coverage` exits 0 at M2, `achates coverage --milestone M2` reads every table (exit 0 or 1, never 2), and `make gate` passes.

**Done 2026-10-02** (branch `M2-S2`, decision "M2-S2"): `[M2.kotlin]` and the six `icmp<cond>` operations are in `plan/coverage.toml`; nothing needed fixing for a compiler (every `[M1]` requirement is met under `ecj`, and `kotlinc` emits every opcode of `[M2.kotlin]`); M2-F6 is kept, with no waiting line; the test writer's waiting lines are written, one per file, and each F section lists its files; the next reducer is M2-R1 and M2-T13; M2-F4 has asked for no rewrite, so M2-T11's table is unchanged.

## M2-S3 · architect — D2 at scale, hand-off

After M2-T6b (`ops/agent architect M2-S3 "Do M2-S3 in plan/M2-tasks.md"`):
- `docs/decisions.md`, "D2 at scale". Record whether loops stay `partial_fixpoint` or move to fuel, with M0's evidence and M2's: M2-T3b's elaboration and iteration numbers, the gate runs of `docs/runs/M2.md`, and the deep run of the generator. This is RUNBOOK's `M2-D1`.
- `plan/M2.md` "Hand-off". List any compiler pattern still refused with `IRREDUCIBLE_CFG` that a fixture shows is reducible (M2-T2b's notes). Then set the milestone to M3 if a trial at M3 keeps the gate green. If it does not, plan the switch as M2-S1 did.
- **Budget** (decision "M2-plan2", item 5). Plan the next reducer, before M3's fixture branches merge, if either holds:
  - M2-T6a's cold gate used more than 1,350 CPU-seconds;
  - the operator reported a merge's gate on main over 450 s with the host at load 8 or less.

  Start from M2-T13's candidates (`docs/notes/gate-budget.md`). Otherwise record that neither holds.
- `STATUS.md`: empty "Waiting fixtures" with "Done this milestone" at the switch (an entry left naming an M2 task counts as done at M3, decision "M2-replan").

Acceptance: `STATUS.md` names M3 (or the step that switches it), with M2's leftovers listed, or none.

**Done 2026-10-03** (branch `M2-S3`; decisions "D2 at scale", "M2-S3" and "M2-over-budget"):
- **D2.** Loops and recursion take fuel, D2's fallback. `partial_fixpoint` stays an option in the emitter.
  - The deep run of the generator was not needed. The generator keeps its constants in the range where both modes build every program, results cannot separate the modes within D13's 2 s, and M2-T3b found the failure by its mechanism.
  - The switch itself is an M3 task (`plan/M3.md`, "Carried from M2-S3").
- **Hand-off.** No pattern is refused with `IRREDUCIBLE_CFG` where a fixture shows the graph is reducible. Four reducible patterns are refused for other reasons, and each has a place (decision "M2-S3", item 1).
- **The trial at M3.** One gate in a scratch copy, `docs/notes/m3-switch-trial.md`. It failed at the golden step: `review/M2-T6a/EmitShapes.java` has no goldens under javac or ECJ. The steps after it were not reached. The switch is M3-S1, planned in `plan/M3.md` as M2-S1 was.
- **Budget.** The first condition holds (1,592 CPU-seconds), and the second was not reported. The reducer is M2-budget4, entered above. M3-plan plans another only if its numbers leave the gate over, starting from the candidates listed in `plan/M3.md`.
- **`STATUS.md`.** "Waiting fixtures" and "Done this milestone" stay until M3-S1 empties them in the commit that sets M3 (decision "M2-S3", item 6).

---

## Kotlin coverage (M2-S2)

Written into `plan/coverage.toml` `[M2.kotlin]` at M2-S2 (decision "M2-S2", item 4). It is the draft that stood here (`git show 98c96d9:plan/M2-tasks.md`), plus the `[M2]` tricky tokens that Kotlin can write: `ternary@int`, `ternary@long` (an `if` expression), `for-break-continue`, `switch-dense`, `switch-sparse`, `switch-in-loop` (a `when` on an `Int`). `kotlinc` emits every opcode of the draft, so none went out. `DUP`, `DUP2`, `switch-fallthrough` and the pitfall tokens stay out, for the draft's reasons.

## Order

**Rule:** at most three builder, builder-trusted or test-writer sessions at once (RUNBOOK §2). When a slot frees, start the first task in this list whose dependencies are merged. Keep one slot on the longest chain (T1a+T1b → T1d → T2a → T2c) whenever one of its tasks is ready.

**Now (M2-S2, 2026-10-02).** Merged: T1a–T1d, T2a, T3a, T4, T7–T10, T12, S1; S2 with this revision. Running: M2-T3b (builder-trusted) and M2-budget3 (builder). M2-R1 starts now (reviewer: no slot). Then, as slots free:

1. M2-T1e: the longest chain is now T1e → T2c → T6a → T6b → S3.
2. M2-T3c, M2-F7, M2-F1, M2-F3. A fixture merged before the last of M2-T2c, M2-T3b and M2-T3c is judged in that task's own gate (decision "M2-replan", item 3), which is where a mismatch is cheapest.
3. M2-T13, once M2-budget3 and M2-R1 are merged, and before M2-T2c's Done line if it can be: that line activates most waiting fixtures, and with them the gate's growth.
4. M2-F2, M2-F5, M2-F6, M2-F4, M2-F9, M2-F8, M2-F10, M2-T5a, M2-T11.
5. M2-T2c (and its reviewer step), M2-T2b, M2-T5b.
6. M2-T6a, M2-T6b, M2-S3.

**Now (M2-S3, 2026-10-03).** Every task above is merged except M2-budget4 (builder), which is running. M2-S3 merges with this revision. M2-budget4 then merges with its numbers, and M3 starts from `plan/M3.md` ("Carried from M2-S3"): M3-plan first, then M3-S1, the switch.

**Merges.** Every branch that changes a reviewed path goes through `ops/finish`: T1a (with T1b), T1c, T1d, T1e, T2a, T2b, T2c (goldens), T3a, T3b, S1 and T6a. Fixture branches merge when their gate is green (M2-T12 is in): the architect's "Waiting fixtures" lines (M2-S2) hold back their files that need work not yet merged (decisions "M2-replan", "M2-waiting-lines", "M2-S2"). A fixture branch is never rebased onto unmerged work.

**Commands:**
```
ops/agent -d builder-trusted M2-T1a start
ops/agent -d builder M2-T1a "Do M2-T1b of plan/M2-tasks.md on this branch"      # after the spec commit (its STATUS line says so)
ops/agent -d reviewer M2-T1a "Do step 3 of M2-T1a in plan/M2-tasks.md"         # bring tests/fixtures/review/M1-T1a in line; no verdict
ops/finish -d M2-T1a                                                            # review round 1 of the spec
ops/agent -d builder M2-T12 start ; ops/finish -d M2-T12                         # first: M2-T1a and M2-T1d wait for it
ops/agent -d builder-trusted M2-T1a "Do step 5 of M2-T1a in plan/M2-tasks.md"   # redo the merge with main, commit it
ops/agent -d reviewer M2-T1a "Do step 6 of M2-T1a in plan/M2-tasks.md"          # Drive.java's case lcmp, a commit of its own
ops/finish -d M2-T1a                                                            # step 7: the merge into main
ops/agent -d builder-trusted M2-T1d "Do the merge of M2-T1d in plan/M2-tasks.md" ; ops/finish -d M2-T1d   # then review round 1
ops/agent -d builder-trusted M2-T1c start ; ops/agent -d builder M2-T4 start ; ops/agent -d builder M2-T8 start
ops/agent -d triage M2-S1 start ; ops/finish -d M2-S1                          # after T1c, T4, T8; review of the ECJ goldens
ops/agent -d builder M2-T2c start
ops/agent -d reviewer M2-T2c "Do the reviewer step of M2-T2c in plan/M2-tasks.md"   # after the builder's goldens; no verdict
ops/finish -d M2-T2c
ops/agent -d builder-trusted M2-T2b start
ops/finish -r M2-T2b                                                            # review rounds only (nop's spec change among them); no merge
ops/agent -d test-writer M2-T2b "Do the test-writer step of M2-T2b in plan/M2-tasks.md"   # after approval: the four nop parts, from the approved text
ops/finish -d M2-T2b                                                            # the merge (decision "M2-cores": its gate on four cores)
ops/agent architect M2-S2 "Do M2-S2 in plan/M2-tasks.md" ; ops/finish M2-S2
ops/agent -d reviewer M2-R1 start ; ops/finish -d M2-R1                         # the review sets under the cap (no slot)
ops/agent -d builder M2-T13 start ; ops/finish -d M2-T13                         # after M2-budget3 and M2-R1 are merged
ops/agent -d triage M2-T6a start ; ops/finish -d M2-T6a
ops/agent triage M2-T6b runs ; ops/finish M2-T6b
ops/agent architect M2-S3 "Do M2-S3 in plan/M2-tasks.md" ; ops/finish M2-S3
ops/finish -d M2-budget4                                                        # running since 2026-10-02; its numbers first (M2-budget4, above)
```
Every other task: `ops/agent -d <role> <id> start`, then `ops/finish -d <id>`.

## Reviewer scope

- `plan/M2.md` names the structurer and the loop emitter. This plan adds:
  - the IR spec (T1a);
  - the verifier rule (T1c);
  - the lifter's branches (T1d) and calls (T1e);
  - the structurer on the three compilers (T2a, T2b);
  - the comparisons and the fixpoint check (T3a);
  - the golden changes of T2c, and the goldens of S1 and T6a.
- Adversarial questions:
  - which control-flow graph shape from any of the three compilers does the structurer accept but structure wrongly;
  - which value held on the stack at a join is read after something it depends on has changed;
  - which loop exit or tuple component does the emitter mix up;
  - can a caller be modeled while a method it reaches is not;
  - can a class the JVM rejects be lifted.
- Each find becomes a fixture under `tests/fixtures/review/<task>/`.

## Carried to later milestones

- `plan/M3.md` "Carried":
  - `ifnull`, `ifnonnull`, `aconst_null`;
  - `TypeAnalysis.crossCheck` on classes of references, and a `SimpleVerifier` over the class path;
  - the switch to M3 has its own trial (M2-S3). The trial failed on two missing goldens, so the switch is M3-S1, together with the rest of "Carried from M2-S3" (fuel by default, the naming points, the budget condition).
- `plan/M4.md` "Carried": static calls arrive in M2. M4 adds instance calls, `invokespecial`, `invokevirtual` and summaries.
- `plan/M5.md` "Carried": `UNKNOWN_EXTERNAL` is written from M2. M5 adds the template entry and the JDK models.
- `plan/M7.md` "Carried": `--split-files`; a lift failure (A6) must not stop a scan of a library.
