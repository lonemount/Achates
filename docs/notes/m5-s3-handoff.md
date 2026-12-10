# M5-S3 — the hand-off to checkpoint C1: the evidence

Written by the architect at M5-S3 (2026-10-11), on branch `M5-S3` from `main` at `4ffb0626` (Merge M5-t0cost). This note is cited as "the note, section n" by decision "M5-S3". The M12 data is in `docs/notes/m5-s3-m12.md`.

What was read:
- `STATUS.md`, `plan/M5.md`, `plan/M5-tasks.md`, `plan/C1.md`, PLAN §1, §11, §12 and §13;
- `docs/runs/M5.md` (M5-T6a, first and second run; M5-T6b; M5-F3b-f1) and `docs/runs/M5-mutation.md`;
- `docs/reviews/M5-F3b.md` (round 1's notes N1 to N8; "F2 catches in M5-T6a's run") and `docs/reviews/M5-F3b-f1.md` (N1 to N3);
- `docs/notes/m5-f3b-f1.md`, decisions "M5-t0cost", "M5-timedcalls", "M5-mutdeep", "M5-F3b-order" and "M4-S3";
- every unmerged branch with `git log` and `git show <branch>:STATUS.md`, `:plan/M5-tasks.md` and its reviews, without opening any other worktree;
- the code where a note names it: `Lifter.java` (the wrappers at 268, 379 and 498; `culprit` at 538), `Structurer.java` 45 to 70, `LiftFailure.java`, `Affected.DIFF_TOOL`.

No product command ran. `make t0` runs in the commit hook.

## 1. M5 is closed

- **Every task of `plan/M5-tasks.md` is merged except these:**
  - those carried to C1's window (section 3);
  - M5-T7c, deferred by the person;
  - M5-T11, optional;
  - M5-timedcalls-f1 to f5, withdrawn by the person (section 7).
- **Merged:**
  - task 1: M5-T1a, T1b (inside T1c's merge), T1c, T1d and T1-f2;
  - task 2: M5-T2a, T2b, T2c and T2d;
  - M5-T3, T4, T5, T6a, T6b, T7a, T7b, T8, T9 and T10a;
  - the test writer's F1a to F1c, F2a, F2b, F3a, F3b and F4;
  - the follow-ups M5-T8-f1, M5-cpubudget, M5-cpubudget-f1, M5-T1d-d3, M5-deeprow-f1, M5-mutdeep-f1, M5-F3b-f1, M5-diffmemo and M5-t0warm;
  - the architect's decisions M5-S2, M5-followups, M5-deeprow, M5-mutdeep, M5-timedcalls, M5-F3b-guards, M5-F3b-order and M5-t0cost.
- **The acceptance record is green** (M5-T6b, `docs/runs/M5.md`, "M5-T6b, the acceptance record", on `e4e61208`, merged `a9a1962b`).
  - `make gate` once: PASS, exit 0, W 220.4 of 600 s, C 576.4 of 2,400 CPU s, f 1.00, Q 4. All 106 rows ok.
  - The `mutate` line: "105 of 105 entries come from the memo, 0 to run", all caught, 47.7 s.
- **"Done when" holds.**
  - *Zero mismatches.* The quick differential passes 14,122 of 14,122 methods (2,788,065 rows), evidence 12,168 of 12,168, quick conformance every operation, and the mutation controls 3,119,509 rows.
  - *Every JDK model has conformance cases.* `achates coverage` meets 764 of 764 requirements, the 34 operations of the models among them.
  - *The harness runs end to end in C1's form.* M5-T6a ran the whole catalog: 242 entries, 212 caught, 3 survived, 27 not applicable, 0 stale, 0 that do not compile, 0 harness errors. The kill rate is 87.60 %.
- **No trusted path changed after the trees those runs read.** `git diff 857c08a7 main` and `git diff e4e61208 main` over `frontend/{ir,lift,structure,own,emit}`, `lean/AchatesExec.lean` and `lean/AchatesExec` are empty. `main` differs from M5-T6a's branch point only in `docs/`, `plan/` and `STATUS.md`. The last merge that changed a trusted path is `bf7b6392` (Merge M5-T2c).
- **The milestone token stays M5 through C1.** C1's hand-off sets M6. The token is an input of every mutation verdict key and decides which fixtures are judged, so moving it now would move every key and every fixture's state at once.

## 2. The trusted components, for C1's tags

At `main` = `4ffb0626618dbf4cc40fde3bcb824a515e4713c6f`:

| Component | Path | Tree | `src/main` tree | Last merge that changed it |
|---|---|---|---|---|
| IR | `frontend/ir` | `2fef0cb10c99505a8df24af23092d47e7b3f4468` | `22b561aa90ad` | `bf7b6392` Merge M5-T2c |
| lifter | `frontend/lift` | `15aa29168baa4eb237cb62ef1e94092db4b8fccb` | `c1dcb2e4d657` | `bf7b6392` Merge M5-T2c |
| structurer | `frontend/structure` | `435e155c618ad62b55c5e4267238be7066b1b504` | `ea961c67de84` | `7f4bc4eb` Merge M5-T1c |
| checker | `frontend/own` | `0e5979954f689c9b24a293f17cf646e5137cfbd5` | `16eccc05beb2` | `bf7b6392` Merge M5-T2c |
| emitter | `frontend/emit` | `c954ed352a5a9029908609a0d8c21e61b06bd5bc` | `ee267eed43bd` | `bf7b6392` Merge M5-T2c |
| runtime | `lean/AchatesExec.lean` (blob) | `4d8d3abe268c5de3d89d357292d452b6e3572f4b` | — | `b9d9eabb` Merge M5-T2b |
| runtime | `lean/AchatesExec` | `3436be3101f681896117c31e821c6b21242b7625` | — | `b9d9eabb` Merge M5-T2b |
| JDK models | `lean/AchatesExec/Jdk` (5 files) | `e9c10bafae8d3edf299c2e0653e096bc76df9743` | — | `b9d9eabb` Merge M5-T2b |

- The Kotlin metadata reader (`frontend/kotlin`) does not exist yet. It comes in M6.
- Triage reads the values again when step 1 starts, with `git rev-parse HEAD:<path>` and `git log --first-parent -1 --format=%H HEAD -- <path>`.
- **Three branches of the window change these paths:**
  - M5-T1-f1: `frontend/ir` and `frontend/lift`;
  - M5-T2-f1: `frontend/lift`;
  - M5-T7d: `frontend/emit`, its tests and build file only. That moves the module's tree, but not its `src/main` tree.
- The `src/main` column is there so that C1 can key a record on what runs. Which of the two trees `verified/` keys on is triage's choice at step 1, recorded there.

## 3. The branches not merged, and C1's window

State at M5-S3, read from each branch. "Behind" is the count of `main`'s commits that the branch lacks.

| Branch | Head | Behind | State | Trusted paths |
|---|---|---|---|---|
| `M5-T10b` | `6422c48d` | 0 | approved at `1add4742`, the port to `main`; the operator's `ops/finish` was running while this was written | none |
| `M5-T1-f1` | `86c2a46a` | 19 | steps 0 to 1a4 done; 1a4 brought all 81 review sets to the text and each passes alone on a scratch activation. Step 1b (the activation, one gate) and the reviewer step remain. Decision "M5-T1-f1, the tool JVM's arguments" is on the branch | ir, lift |
| (M5-T2-f1) | on `M5-T1-f1` | — | design J1 to J7 passed its step 0 (round 2, no finding). Its trusted builder starts after M5-T1-f1 merges | lift |
| `M5-T7d` | `9a177a02` | 133 | steps 1 and 2 done. Step 3 (reviewer) rejected it on F1 and F2 at `1f89f5b2`; the architect's answer is at `9a177a02`. Next: 3a (a short design round), 3b (the builder's repair), 3c (the reviewer's reading), 4 (the domain armed, one gate) | emit (tests, build file) |
| `M5-deeprow-f2` | `4d985e42` | 114 | Done on its branch. Its gate reached the limit on a busy host and is retained under that rule; the merge gate must be green | none |
| `M5-deeprow-f3` | `4b0fa60e` | 114 | implemented. Its one gate failed on the emitter test's fixed 300 s Lean build under load (not acceptance), so it needs one gate on a quiet host. The reviewer must also refresh `review/M5-deeprow-f1`'s two `--deep` plant matchers, which match nothing after f3's refactor | none |
| `M5-mutdeep-f2` | `37542a0a` | 64 | step 0 round 1 rejected (F1); the architect's redesign (MC5) and the interim rule are done. Round 2 is next. Its `plan/M5-tasks.md` edits sections that `main` has since rewritten | none |
| `M5-mutdeep-f3` | `84673c5d` | 160 | claim commit; the work is staged, uncommitted, in its worktree. It waits for M5-t0cost-f1 and f2 (decision "M5-t0cost", item 5) | none |
| `M5-timedcalls-f1` | `dd8683ca` | 25 | four rounds rejected; withdrawn; kept as a record (section 7) | none |
| `M4-T10` | `d12a7873` | 632 | the person keeps it; M5-T7c, deferred, would continue on it | none |

Not started, with no branch: M5-t0cost-f1 and f2, M5-T10c, M5-T11, and M5-F3b-f2 (new, section 6).

**Which branches move the differential's keys.** These touch `Affected.DIFF_TOOL` outside `src/test`:
- M5-T7d (`LeanBuild`, `BatchProcess`, `Harness`, `Hashes`);
- M5-deeprow-f2 (`BatchProcess`, `Harness`, `OpResult`, `Diff`);
- M4-T10;
- M5-mutdeep-f3 (`frontend/conformance`), by decision "M5-t0cost";
- M5-t0cost-f1 (the worker's jars), by its section.

M5-T10b and M5-T1-f1 do not. M5-deeprow-f3 changes the lines of the methods that have a `len` bound, and so only their results.

## 4. Task 7 and M5-T10

- **7a** (the two container profiles) is done. The profiles are not installed. **7b** (the security review) is done and kept.
- **7c** is deferred by the person ("we can make decision on this when the actual issue shows up"). Branch `M4-T10` keeps its commits. The question whether 7c's review counts M4-T10's five rounds stays open, and moot until 7c resumes.
- **7d**, the tripwire for findings 29 and 30, is in C1's window (section 3). Until it merges, findings 29 and 30 stay open on `main`, and "no file read at build or at start-up" holds with no end date.
- **M5-T10a** is merged (`3f825762`). **M5-T10b** is approved and was being merged at M5-S3.
- **M5-T10c** (Lean at the grain of a key) passed its step 0 with M5-T10b's (rounds 2 and 3, no finding in the reducer). Its builder follows M5-T7d's builder, on a branch from `main`, then a reviewer step. Its section is on branch `M5-T7d` until that merges.
- **None of the three is in "Done when".** M5-T7d merges in the window if it is ready with the other branches that move keys. Otherwise it merges, as M5-T10c does, outside C1's runs: after step 7.

## 5. The M12 data

`docs/notes/m5-s3-m12.md`. Since M1 there are 49 structural bugs, 8 of the IR and 1 of a Lean definition, and 143 untrusted. On the strictest reading there are at least 29 structural against 1 Lean-definition. No structural bug escaped the gate; six untrusted ones did. All 30 mutants that were not caught are structural. On this data the rule's first condition holds under every reading. C1's step 7 decides, with C1's own data added.

## 6. The mutation record's gaps, for C1's step 4

There are 30 entries that were not caught: 27 not applicable and 3 survived (`docs/runs/M5-mutation.md`). Triage named them in `docs/runs/M5.md` ("M5-T6a, second run", step 2, line 2), and the reviewer read the three that no note named (`docs/reviews/M5-F3b.md`, "The three non-catches"). By owner:

**(a) With M5-T1-f1's activation: 7 entries.** Their `caught_by` names one of M5-F3b's six held fixtures (`tests/fixtures/java/spec/*.held`):
- `lift-const-d1-nestmate-link` (`StaticNestmateRead`);
- `lift-const-d1-owner-subclass-link` (`StaticReadViaSubclass`);
- `lift-const-d1-descriptor-ignored` and `emit-const-name-from-class-only`, the one survivor of `emit` (`StaticSameNameTypes`);
- `lift-const-d3-aconst-null-allowed` and `lift-const-null-value-unchecked` (`StaticClinitNullConst`, `StaticNullTop`);
- `lift-const-d4-version50-allowed` (`StaticTableV50`).

The files stayed held through M5 by the operator's call, under the person's standing OK. The test writer's request for six waiting lines (2026-10-09) was never answered (lesson L4). Their activation goes with M5-T1-f1's, because L38.4 now gives `VERIFIER_CHOICE` where `StaticTableV50.asm.held`'s header and the entry `lift-const-d4-version50-allowed` still name `CLINIT_SIDE_EFFECT` (M5-T1-f1's reviewer). The steps, on branch `M5-T1-f1` before its step 1b:
1. architect: six waiting lines, one per file, each naming M5-T1-f1;
2. test writer: `git mv` each `.held` to its name; derive each header again from the text (L38.4, L12, section 7; the fixture checklist); bring the entry's `bug` and `spec` to the text; `bin/achates evidence --with-waiting` over the six under every compiler (rule 2 (a));
3. step 1b's activation removes these lines with its own six and writes their goldens. Its one gate covers them.

**(b) Fixtures for the test writer at C1's step 4: 6 entries.**
- N8: `lift-const-d4-all-fields-not-fixed` needs one reader of A, with `B = A` declared and read by no method. `lift-jdk-arraycopy-merge-typed-linked` needs an `arraycopy` whose operand is an `Object` parameter or a merge of `int[]` and `long[]`.
- N2's fixtures that do not hold the case:
  - `lift-const-d2-superclass-not-object-allowed` needs a JDK superclass;
  - `own-statics-store-into-owned-tree-allowed` needs a row of a static stored into a fresh array;
  - `own-jdk-arraycopy-unequal-paths-accepted` needs a direct `arraycopy`, not a lifted wrapper. Its `REJECT ALIAS_ARGS` needs evidence that check 5 gives only at a fixture call. Decision "M5-S2", item 5 made opening check 5 at a linked JDK call "a later change, if coverage asks for it", and this entry asks. The architect places it at C1's step 4, with (c).
- `own-statics-pass-to-static-reader-allowed` needs a lifted callee that reads a table through `getstatic` (the reviewer's probe `BOwn#passR`).

**(c) What the harness's suites can see: 17 entries, the architect's at C1 before step 3.**
- 13 entries whose real suite the catalog names as a review set (`review/M5-T1a`, `review/M5-T1-f2`, `review/M5-T2a`). They name `evidence:all` and `diff:smoke` only because RunCatalog requires a java patch to name one: the D2 writer scan, the second `<clinit>`, a handler, a reused loader, CF1 to CF4, `InterfaceMethodref`.
- 2 entries unreachable through the lifter (N2), since the lifter refuses every store through a static first: `own-statics-array-write-allowed` and `own-statics-array-write-local-alias-missed`.
- **The two survivors that are gaps of the suites, not of the fixtures:**
  - `own-extracted-constants-word-not-listed`: 45 manifests lose the word;
  - `own-jdk-externals-list-direct-only`: 26 manifests lose an id.

  No suite of the harness reads a manifest's `assumes` or `externals`. Evidence compares verdicts and reasons, and the harness does not count a changed golden as a catch. The fixtures already hold both cases, so they are not the test writer's: a suite that compares the manifest is more than a fixture. The gate does catch both. Its golden step compares every manifest byte for byte, and `review/M3-T3c` (`Manifests3c`) derives each manifest's `assumes` and `externals` again from the IR and the text, independently of the checker. `review/M4-T2a` plants the word's removal.

So C1's target "at least 90 % caught by the gate" and the harness's kill rate measure different things. The gate runs the review sets and the golden comparisons. The harness runs conformance, the differential, evidence and the proofs.

The question is the architect's, at C1 before step 3, by rule 1: a closed form with a step 0, then a builder (RunCatalog), then the test writer's `caught_by`. It has two halves:
- *a review set as a suite* (`review:<set>`), run on the mutant's install, its pass on the control required;
- *a manifest field as an oracle*: a mutant's value of a field that a review set derives independently in every gate (`assumes` and `externals`) is compared with the control's, and a difference is a catch.

Until that is decided and built, the 17 count against the target, as C1's step 4 says. Today they are 7.0 points of 242: 212 of 242 caught is 87.6 %; with the 17 it would be 94.6 %.

## 7. The timed calls

Decision "M5-timedcalls, closed by the person". In short:
- The four rounds rejected four forms.
- The clock's reading held in rounds 3 and 4. What failed in rounds 2, 3 and 4 was the check that ties the rule to the code (F3, F6, F8, F10, F11), and in rounds 3 and 4 the words for the person (F9, F12).
- The person chose to keep today's limits ("Option A then"), not to give up coverage for a narrower variant.
- The branch is kept unmerged, as a record.

## 8. M5-t0cost, and the gate's cost

- Decision "M5-t0cost" is merged (`4ffb0626`). Neither M5-t0cost-f1 nor f2 has started.
- M5-T6b's line has run, so the window of "Order" item 8 is over. Item 16's order applies: f2, then f1, then the branches that move the differential's keys, back to back.
- M5-T10b's merge comes first, by the operator's call. It moves no differential key. It changes the CLI, so the review sets keyed on the install run once again in the next gate, and its reducer then narrows which of them run.
- **On a cold store the gate reads 90 to 108 % of its CPU share** (2,152.4 and 2,589.3 of 2,400 CPU s on record), and `review/M3-R2` reads 94 % of its cap. Such a gate counts under the budget-only rule when every step is ok: record it, do not rerun it.
- f2 bounds M3-R2's gate portion by construction. It is first, so that the set does not fail its cap first on a busy host.
- **What "M5-t0cost", item 3 left for M5-S3** (to read f1's measurement and weigh the route by construction) cannot be done: f1 has not run. It moves to C1's window. The architect reads f1's numbers when f1 requests its review, and before C1's step 2, whose deep reads pay the regeneration at 5,060 candidates per object parameter (`plan/C1.md`, "Amended at M5-t0cost").

## 9. The reviewers' notes and the builder's finding

- **N1 of `docs/reviews/M5-F3b.md`.** The lifter's and the structurer's wrappers (`Lifter.java` 268, 379, 498; `Structurer.java` 88, 126, 128, 132) turn an exception of their own code into a reason-coded `LiftFailure` or `StructureFailure`, "internal error: …".
  - So a planted lift or structure patch that crashes in its own code reads as F1: a catch by a reason code, where it is F3 in substance.
  - None occurred in M5-T6a's run (the reviewer's step 6: no `ir-extract-failed` detail carries the wrapper).
  - Both wrappers keep the exception as the cause (`LiftFailure(id, msg, e)`). So the root cause can be read with no trusted change: it is in the chain, not in the words.
  - Routed to M5-F3b-f2, part P2.
- **N1 of `docs/reviews/M5-F3b-f1.md`.** `IrRewrites.valid` checks a candidate against `doc.methods()`, while V-CST-1 and V-CLS-2 are rules of the whole document. Only a hand-written document can meet it today. The reviewer's fix keeps `docs/mutation.md`'s rule: validate each candidate against the document as rewritten so far. Routed to M5-F3b-f2, part P3.
- **N2 of the same review, and the builder's finding on `Structurer.java` 56.** Three trusted constructions build a document without its constants:
  - the structurer's list API;
  - `Lifter.java` 117, the M1 straight-line `lift`;
  - `Lifter.java` 538, `culprit`, which builds one-method documents only to name a method in a `LiftFailure` that is thrown anyway.

  All three fail closed. No production path calls the first two. The third can name a static reader in place of the true culprit; that is the message only. Decided as a contract in decision "M5-S3", item 7. Routed to `plan/M6.md`.
- **N3 of the same review.** A pack made only of fixtures with constants is built and run first from a cold store, because the gate's quick differential reads unit results keyed by each member's own text. No such pack exists on `main`. If the held fixtures activate before C1's step 2, step 2's full build may be the first build of one. Triage reads a failure there as a finding, never as load (`plan/C1.md`, "Carried from M5-S3").

## 10. The lessons, and their evidence

- **L1. A long run of the mutation harness starts with a cheap run of its planting paths.**
  - M5-T6a's first run stopped after 2.2 hours (3,451 s and 4,610 s), when all six `ir-rewrite` entries ended as harness errors: "45 error(s) before any run".
  - The cause was in `frontend/cli`: `IrRewrites` rebuilt a document without its constants (`new Ir.Document(out, doc.classes())`). It had been there unnoticed since M5-T1d merged, because no `ir-rewrite` entry had run since. M4-S2 item 7 had found the same shape for `classes`.
  - Every key moved with the fix, so the run started again from step 1.
  - M5-F3b-f1's builder ran the eight rewrite paths at smoke with no control (`docs/notes/m5-f3b-f1/PlantingProbe.java`). A cold first one took 604 s; the others took 35 to 174 s each.
  - Any one `ir-rewrite` entry at smoke shows the error at its first command.
- **L2. A rule that must hold at every site of a kind needs a choke point that the runtime enforces, or it claims no completeness.**
  - M5-timedcalls-f1 went four rounds. The clock's reading held from round 3 on.
  - Every round from 2 to 4 failed on the check that binds the rule to the code by reading the source: F3 and F6 (the census and its check list cases), F8 (a check by method passes a site that stopped), F10 and F11 (a callback, a handed-out process id, a line that also holds the wall clock).
  - In rounds 3 and 4, the words to the person over-claimed what the list covers (F9, F12).
  - The forms that held in M5 put the guarantee where the JVM or the kernel enforces it:
    - M5-T8-f1's unique ids from the JUnit Platform, against four classes (round 3, no finding);
    - M5-T7d's single entry point for every Lean run;
    - M5-T1a's JVM's own loader.
  - The person also answered the trade only at the end. Asked whether a narrower variant gave anything up, the person declined it for its coverage: "what if I don't want to sacrafice anything", "esp. the coverage".
- **L3. Process (the operator's account).**
  - (a) A merge of `main` whose conflicts fall in two roles' files cannot be committed by either role under the role-path hook. The person committed M5-T10b's as `human`, through `ops/sh`.
  - (b) A session's shell tool moves a command to the background at ten minutes: M5-T6a's lines, "tool-cut at 600 s, run on and read". Long lines are waited for in bounded loops of under ten minutes, as `ops/wait` does (plan change 3, P4).
  - (c) A round beyond the third is the person's to allow, even under the person's standing OK, and the operator asks each time.
    - The person allowed M5-T1a's rounds 4 and 5, M5-T2c's round 4, M5-T7d's rounds 4 to 6 and M5-timedcalls-f1's round 4.
    - M5-T1a's round 6 and M5-T7d's round 7 were allowed by the operator under the standing OK, before the rule was stated.
- **L4. A request for a waiting line is answered by the next architect session.** A held file is invisible to every tool: lint, coverage, evidence, the harness. M5-F3b's six held fixtures (asked for 2026-10-09) were never given lines, and 7 of the 30 non-catches name them.
- **L5. A review set's gate portion is bounded by construction** (decision "M5-t0cost", item 4). A set whose gate portion walks every golden grows with the corpus. M3-R2 went from about 25 CPU s at M3 to 56 to 61 of its 60, and M3-T4a to 55. Each such set reads a fixed list in its gate portion and keeps the whole walk behind `--deep`.
- **L6. M4-S3's rules held.**
  - Rule 1 (the by-construction design and its step 0): no code was built on a form that a round rejected.
  - Rule 2 (a dry run before an activation): M5-T1d's and M5-T2c's activations each ran once. M5-T1d's dry run found the stale headers and readers first; it took 81 evidence failures in 40 files to their owners. M5-T2c's dry run was green, and its activation's gate still found one stale reader, `review/M2-T6a`'s.
  - Rule 4 (resources for long runs) held for M5-T6a: 4 CPUs with priority, 12 GB, no merge gate beside it.
  - The window rule of M5-F3b-order computed every verdict once: M5-T6b's line read 105 of 105 from the memo.

## 11. `STATUS.md`: where each entry went

The text of every removed entry is in `git show 4ffb0626:STATUS.md`.

- **Tasks in progress:** every line was of a task that is merged (M5-T6b's note, M5-F3b, M5-T2c, M5-T8-f1, M5-deeprow-f1, M5-cpubudget-f1, M5-F4, M5-T2a, M5-t0warm). They are removed. Only M5-S3's own claim was in progress, and it moves to "Done this milestone".
- **Blockers:** M5-T8-f1's entry is resolved, since it merged at `bd1cd6a0`. Removed.
- **Findings:**
  - removed as resolved or closed:
    - the M5-T2c ownership-patch handoff (re-pinned before T2c's gate);
    - M5-T2c's B2 (done);
    - the `RunCatalog` refusal of `jdk` (M5-T5 merged; M5-T6a ran 26 `jdk` entries);
    - M5-T2c round 3's F5 (round 4 approved; N11 is M5-T2-f1's);
    - the three closed M5-F4 entries;
  - routed to `plan/M6.md` (decision "M5-S3", item 7):
    - the coverage asks of M5-T2c (merge-main, F2, step 4a);
    - M5-F2b's `OwnStaticNonFinalRead`, now writable with `static-read` (decision "M5-T1d-d3");
    - M5-T2a's N8 (a raw U+0085 in a checker detail);
    - M5-F4's `module-info` finding.
- **Failures under triage:**
  - M5-T1d's dry run: resolved by its activation. Removed.
  - The `sizeFromElem` row: closed by M5-deeprow-f1 (merged `7880c1b4`). Its builder's deep run of the method passed 5,060 rows per compiler with zero mismatches and zero timeouts. No whole deep has run since, so C1's step 2 is the row's first run in the whole route. Removed.
  - M5-F4's F1, the `module-info` class: routed with its finding to `plan/M6.md`.
- **Needs a human:**
  - removed as answered:
    - the structurer's list API (item 7);
    - the six waiting lines (item 8);
    - the running M5-F3b session (done);
    - plan change 5, both entries (decision "M5-timedcalls, closed by the person");
    - M5-F3b-guards;
    - the gate's limit-cleanup defect (fixed by M5-cpubudget-f1, merged `1e1ac40c`);
    - M5-T2c's N12 and N13;
    - fixture-format 6.1 and L38.2 (answered by `static-read`);
    - the duplicate "For the architect, from M5-F1b", which the union driver had brought back beside its answered copy;
    - every "Answered and closed" entry;
    - R5-N2 and R6-N1, answered: the person's code for version 50 (`VERIFIER_CHOICE`) is on branch `M5-T1-f1` with its PLAN edit, and closes when that merges;
    - the operator's step tables for M5-plan (M5-T10 was designed without them);
    - the answered M4-T10e entry (its open part is M5-T7d's);
  - kept, the person's or the operator's and still open:
    - `static-read` in two PLAN lines;
    - task 7: 7c deferred, and the rounds question;
    - the readings of rule 3;
    - the generator step's length, for C1's step 2;
    - the promise word for the interface loophole;
    - "final classes" in PLAN;
    - promoting `IrreducibleCallee.asm`;
    - the agent container's limits;
    - the M3 PLAN edits.
