status: approved
diff: main...M5-F3b-f2

# Review: M5-F3b-f2, round 3 (2026-10-12)

**Branch** `M5-F3b-f2` at `f5a47f31`. Since round 2 (`be3306b6`): `9b2a25e5`, `c818aa78`, `f5a47f31`. The only code change is
`mutation/RunCatalog.java`: one line in `commandEvidence` and one self-test case. `main` is still `b56be277`, and `git merge-tree`
with it is clean (`3f98713a`). Scope as the operator set it: F4's repair, the two documentation sentences, `run.sh` alone and
`--prove-reads`. Spec: decisions "M5-F3b-f2, F1", item 4, and "M5-F3b-f2, round 2"; `plan/M5-tasks.md`, M5-F3b-f2, "Amended at
round 2's blocker".

**Plainly, for the operator.** Approved. F4 is repaired by my one-line repair, word for word. The set passes whole on this head. No
other evidence path changed what it names. The branch is ready for the merge gate.

**The property.** Every FAILED line names the id, the step, the verdict's status and the evidence the classifier read. Under an
`internal-failure` part, that evidence is the part itself: the preflight exits 2 with status `harness error`, and the long run records
the entry as a harness error and goes on.

**Results on `f5a47f31`.**
- **`run.sh` alone:** exit 0, all 151 checks ok, including `ir-internal-beside`. W 8.2 s, 12.6 CPU s, load 0.4.
- **`scripts/gate.sh --prove-reads M5-F3b-f2`:** exit 0, "passes with only what it declares". W 14 s.
- **F4's repair is plant `repair-evidence-internal`, word for word.** I reverted it on this head (plant `unrepair`) and reran `run.sh`.
  Exactly one check fails, `ir-internal-beside`, and it names the CF2 decided part again. So the row still guards the repair.
- **Every other path the repair could touch** (probe `build/review-probes/f2r3/Probe3.java`, against the branch's runner; not filed,
  since nothing broke). For each output I ran the rewrite `judge` (with a report and without one) and the replace-def `judgeOne` (diff,
  conformance and proofs). For the preflight's replace-def diff path I also ran `suiteProblem`.
  - Outputs probed: decided part only; `internal-failure` only; decided then `internal-failure`; `internal-failure` then decided; F3
    `internal-error` beside `internal-failure`, in both orders; an L2 line, then `internal-failure`; two decided parts, then
    `internal-failure`.
  - Wherever there is an `internal-failure` part, every path names it, with status `harness error`. Decided-only output still names the
    decided part.
  - When the output has no `internal-failure` part, the new `commandEvidence` gives the same text as the old one. I checked seven
    outputs, including a method error that contains the words `internal-failure` and a part line without a path.
  - The java-patch FAILED line comes from `dumpFailures`, which the repair does not touch, and stand-in row `jp-lift-internal` passes.
    The java-patch "fixtures dump" and setup-command evidence go through `commandEvidence`, and the cases above cover them.
- **The documentation sentences** in `docs/mutation.md` and in `docs/testing.md`'s mutation paragraph say the same thing as the plan's
  line and decision "M5-F3b-f2, round 2". The preflight exits 2 on an `internal-failure` part. The long run records a harness error and
  goes on: `run` judges every entry, writes its reports, and exits 2 at the end if any verdict is a harness error.

**Fixtures.** None filed or changed this round; the set is round 2's. The plants' record `expected/plants.txt` stands. On this head,
`repair-evidence-internal` no longer applies, because its old text is gone. `unrepair` above is its inverse.

No gate (the builder's single gate at `c818aa78` stands, by the operator's order).

---

The builder's round-3 request follows as history.

# Review request: M5-F3b-f2, round 3 (2026-10-12)

Round 2's sole finding F4 (class F2) is repaired at `9b2a25e5`: `RunCatalog.commandEvidence` takes `internalFailure(r.out())` first when present, exactly the reviewer's `repair-evidence-internal` line. A rewrite's harness-error diagnostic therefore names the crash part even after a decided CF2 part. The self-test checks both harness-error status and exact evidence. Classification, kept statuses, catalog entries and the review fixtures are unchanged.

Implements `plan/M5-tasks.md`, M5-F3b-f2, "Round 1's repair", "Amended at M5-F3b-f3" and "Amended at round 2's blocker"; decisions "M5-F3b-f2, F1" items 1, 4 and 5, "M5-F3b-f3" item 3, and "M5-F3b-f2, round 2"; PLAN §9.5 and §10.3; `docs/mutation.md` and `docs/testing.md`'s mutation paragraph. P1's planting preflight and P3's validation against the document as rewritten remain; the CLI reads internal() and the runner reads only the internal-failure kind. P2's former cause-based reading is withdrawn. The docs now explicitly state that preflight exits 2 on internal-failure while the long run records a harness error and continues.

Acceptance on the repaired tree is complete, recorded at `c818aa78`. Saved isolated source self-test PASS (W7.863 s) and unchanged review/M5-F3b-f2 alone PASS (all 151 checks, W8.311 s) both finished before the provider interruption, so neither was repeated. One complete foreground eight-path preflight PASS, exit 0, W1297.234 s; the cut run does not count. `lift-cf2-name-only`'s focused exit 2 stands by the round-2 decision and was not repeated. One foreground make gate PASS, exit 0: all 107 check rows and 85 review sets ok (68 fresh, 17 memoized), W757.9/1800 s, C/f2328.4/2400.0 CPU s, Q4/1, f1.00. No cap failure, cancellation or limit end; no second gate. Full goldens, evidence and determinism pass, quick differential has zero mismatch/error, conformance 125/125. Complete output/table/timings: `docs/runs/M5.md`, "M5-F3b-f2 — round-2 F4 repair and completed acceptance"; raw logs/table: `docs/notes/m5-f3b-f2-data/round2-repair-*`; repair notes: `docs/notes/m5-f3b-f2.md`.

Requested round 3: rerun the unchanged set on the final branch head and review F4's repaired evidence priority with F1/F3 and the internal-failure reading retained. The operator requested this round after the builder's single gate. This is the third round; a third rejection goes to the person. STATUS marks the builder's task Done; the reviewer's verdict and operator's ops/finish remain next. No push.

---

The unchanged round-2 review follows as history.

status: rejected
diff: main...M5-F3b-f2

# Review: M5-F3b-f2, round 2 (step 1r-c, 2026-10-12)

**Branch** `M5-F3b-f2` at `bd53d91e`: the builder's step 1r-b at `fa8b21f9` (main `bb6e4c85` merged at `f3f52559`) and the architect's
answer at `bd53d91e`. Range `main...M5-F3b-f2`. `main` is `b56be277` (C1-S1b's records since); `git merge-tree` merges cleanly
(`93a1b873`). Spec: `plan/M5-tasks.md`, M5-F3b-f2, "Round 1's repair", "Amended at M5-F3b-f3" and "Amended at round 2's blocker";
decisions "M5-F3b-f2, F1", items 1, 4 and 5, "M5-F3b-f3", item 3, and "M5-F3b-f2, round 2"; `docs/notes/m5-f3b-f2-round2.md`.

**Plainly, for the operator.** Rejected, on one finding with a one-line repair.
- **F4 (class F2).** On a rewrite's run, a FAILED line can name the wrong part. When an `internal-failure` part follows a decided part,
  the status is right (`harness error`). But the line shows the decided part, not the `internal-failure` the classifier read.
- **F1 and F3 hold, and so does `lift-cf2-name-only` as decided.** Probe r3 on the real checkout: exit 2 and one FAILED line, with the
  id, step `apply/compile/dump`, status `harness error` and the `internal-failure` part.
- **`run.sh` alone** on `bd53d91e`: 150 checks ok, 1 FAIL (F4). It takes W 8.3 s and 12.6 CPU s (load 1.8).
- **`scripts/gate.sh --prove-reads M5-F3b-f2`:** the same single failure, and no undeclared read.
- **What the builder has to do before its gate:**
  1. The repair below, with a self-test case if it likes.
  2. `run.sh` alone must pass whole on the repaired head. The plant `repair-evidence-internal` is that repair, and under it the set
     passes whole.
  3. Then round 3, my rerun of the set on that head, and then 1r-b's continuation as planned (docs, acceptance, gate).
  - This is the second rejection. A third would go to the person.

**The property.**
- **The crash form** (decision "M5-F3b-f3", item 3).
  - An `internal-failure` part is written exactly where `internal()` is true. A decided failure keeps its reason-coded kind, cause or
    not, and nothing else of the failure is read.
  - The runner reads the kind alone. Beside any other line it is a harness error, never kept.
  - The preflight fails on it with exit 2, naming the id, the step, status `harness error` and the part (decision "M5-F3b-f2, round 2").
- **F2.** Every FAILED line gives the id, the step, the verdict's status and *the evidence the classifier read*.
- **F3.** Every launch is one new empty absolute class-path directory.

## Finding F4 (class F2): a rewrite's FAILED line names the first part line, not the `internal-failure` part the classifier read

- **What.** `oneRewrite` → `judge`: `suiteOutcome` returns `HARNESS_ERROR` because `internalFailure(out)` is not null. The verdict's
  detail is `commandEvidence(su.label(), r)`, and that takes the *first* line matching `PART_ERROR`, `DIFF_ERROR_DETAIL` or `L2: `.
  When a decided part (`ir-extract-failed`, `lean-emit-failed`, `manifest-failed`) comes before the `internal-failure` line in the
  run's output, the FAILED line shows the decided part.
  - The java-patch path (`dumpFailures`) and the replace-def path (`suiteProblem` first) name the `internal-failure` part, and pass.
- **Why it is wrong.** Decision "M5-F3b-f2, F1", item 4, asks for "the evidence the classifier read; for a crash that is the part
  line". Decision "M5-F3b-f2, round 2" asks for "status `harness error` and the `internal-failure` part". The reader of such a line is
  sent to the decided failure, which is not why the entry is a harness error.
- **Scenario.** An `ir-rewrite` whose run makes one unit's document invalid (`ir-extract-failed: ... the rewritten document is
  invalid: V-CST-1`, as P1's own case does) and crashes the emitter on a later unit (`EmitException.internal`, an `internal-failure`
  part). The FAILED line names V-CST-1.
- **Filed.** `expected/standin.tsv`, row `ir-internal-beside`. The stand-in's run prints CF2's decided part, then an `internal-failure`
  part, a mismatch and the summary. On the branch, the line ends `diff:smoke, exit 1: tests/fixtures/java/p/A.java:1:
  ir-extract-failed: javac: p.A#f(I)I: the class file cannot be read: CF2: duplicate method wait:()V`.
- **Smallest repair.** In `RunCatalog.commandEvidence`, take `internalFailure(r.out())` first when it is not null. Plant
  `repair-evidence-internal`: `String evidence = internalFailure(r.out()) != null ? internalFailure(r.out()) : r.out().lines()...`.
  Under it, `run.sh` passes whole.

## Fixtures filed and changed (`tests/fixtures/review/M5-F3b-f2/`)

- **`run.sh`.** The three stand-in launches follow M5-mutdeep-f6's rule: the runner is source-launched, with one new empty absolute
  class-path directory per launch. `RUNCATALOG` is resolved to an absolute path, since check 3 launches from the stand-in checkout. No
  expectation changed for the launches.
- **`tools/Cause7.java`.**
  - Section 2 is back in the crash form, through the real `GoldenIr.unit`. Each of these must give `internal-failure: javac: <the
    failure's own words>`, never its root:
    - `LiftFailure.internal`, root in the lifter, and root in the emitter;
    - `StructureFailure.internal`, root as the last cause in the structurer, and root in the checker;
    - L15's TOOL over CF2's decided failure of `java/lang/Object` (`lift-cf2-name-only`'s path);
    - `OwnException.internal` and `EmitException.internal`.
  - Section 2b, decided failures with a cause. TypeAnalysis' form and a structure failure stay `ir-extract-failed` with their words. A
    decided failure whose cause is an `UncheckedIOException` still ends the command.
  - Section 4: both `Error`s, in both forms, still end the command.
- **`tools/Plant7.java`.**
  - The four retired cases are rebuilt from the crash form's lines: LiftCrash under lift and structure, StructureCrash under structure
    and lift. Each is a harness error at the dump and in a suite. So are the other crash lines under a patch of their own component and
    of another (lift, structure, own, emit, ir).
  - CF2's two decided lines beside LinkTool's line, in two orders: a harness error by that part at the dump, a stop in a control's
    dump, a harness error in a suite.
  - The long run's `judgePatch`, `judge` and `judgeOne` on a diff with CF2's part, a crash part and 3 mismatches: `harness error`, not
    in `KEPT`. `suiteOutcome` reads it as `HARNESS_ERROR`.
- **The stand-in, 48 entries.**
  - `tools/judge7.py` parses F2's line form on every line: `step=` for the entry's kind, and `status=` failing for FAILED, caught or
    survived for ok. It matches the cause against the evidence.
  - Two old patterns accept F2's new evidence beside the old words: `ir-stops-before-any-run` (the part line the run stopped on) and
    `jp-class-missing` (`fixtures dump, exit 1: `). Round 1's anchored `^F3:`/`^F4:` patterns hold again under the parse.
  - New entries:
    - `jp-lift-internal`: a lift patch whose dump has CF2's decided part beside an `internal-failure` part, as `lift-cf2-name-only`'s has;
    - `rd-diff-internal` and `ir-internal-beside`: an `internal-failure` part beside a mismatch;
    - `ir-crash-beside-mismatch`: an F4 part beside a mismatch.
- **Power** (`probe/plants.sh`, `expected/plants.txt`): 28 of 31 plants bite.
  - Round 2's plants and their bites:
    - CLI: decides by the cause (17), writes the crash form by its root (24), forgets `EmitException.internal()` (5) or
      `StructureFailure.internal()` (8);
    - F3: round 1's `MutateCommand` from `5aa75230` (the 2 launch checks);
    - runner: reads the payload (14), keeps the harness error at the dump (16) or in a suite (12), takes CF2's decided lines beside the
      part as a catch (6), passes the preflight on it (4);
    - F2: evidence as `tail(out)` alone (10), no status on the line (54).
  - Inverses: main's `MutateCommand`, and F4's repair.
  - Equivalent: round 1's `judge-without-parts` (note N1).

## What I tried that did not break it

- **F1.**
  - `git diff main` has no P2 hunk. `PipelineFailures` adds only `isInternal` and `rethrowInternal`. `GoldenIr` and `DiffUnits` change
    only the kind, by `isInternal`. `root(e)`, the fatal rule, runs first.
  - CF2's real class files (a duplicate method, a duplicate field), TypeAnalysis' form and a structure failure with a cause stay
    `ir-extract-failed`.
  - Every crash form, whatever its root and wherever the root's frame is, is `internal-failure` with the failure's words.
  - Plant7 reads the decided lines as main does: a changed part, a catch by error.
- **F3.** Cause7's two launch checks: the self-test's and `--check-planting`'s launch name one empty directory. Round 1's
  `MutateCommand` fails both. The stand-in runs pass under f6's own `checkLauncherClassPath`. `merge-tree` with `b56be277` is clean.
- **F2.** Every stand-in line has the id, the step and the status. The five round-1 rows pass (`rd-suite-silent`, `ir-no-summary`,
  `ir-exit0-no-summary`, `ir-lake-fails`, `ir-emitter-refuses`), and the silent ones name the command, the exit and "no output". F4 is
  the one gap.
- **`lift-cf2-name-only`, probe r3** on the real checkout, a farm with the real lift module (`expected/probes.txt`, round 2). Exit 2:
  - `lift-cf2-name-only`: FAILED, `step=apply/compile/dump status=harness error`, with the part
    `assembler/java/spec/ArrStoreNarrow.error:1: internal-failure: assembler: spec.ArrStoreNarrow#boolStore(I)I: the JVM's check class
    failed for another reason than the verifier: ...`;
  - a real crash planted inside the lifter's wrapper (`rv-lift-crash`) reads the same way;
  - `lift-drop-check-index` is ok (changed 618). Stale, uncompilable and no-op patches each give their own status;
  - the memo, the scratch and `git status` are the same before and after;
  - W 70.1 s.
- **The long run.** The patch, rewrite and replacement judges: a crash part beside a mismatch is `harness error`, never in `KEPT`. A
  control's dump with one stops the run.

## Notes (no finding)

- **N1.** Round 1's plant `judge-without-parts` bites nothing on the merged runner. f6's `suiteOutcome` reads every diff run whose
  errors are not all L1 as a harness error before `judge` reaches `suiteProblem`, so those lines are dead for the preflight's diff
  suites. `ir-crash-beside-mismatch` pins the behaviour all the same.
- **N2.** The `step=` field names the kind's whole planting path (`apply/compile/dump`), not the step that failed. The status
  (`stale`, `does not compile`, `harness error`) tells them apart, and the round-2 amendment names `step apply/compile/dump`, so I read
  it as meeting item 4.
- **N3.** A java-patch FAILED line says "harness error: harness error: ..." (the verdict's status, then `dumpFailures`' own prefix). It
  is cosmetic.
- **N4.** `jp-class-missing`'s evidence is the dump's last stderr line, a stack frame, not the `NoClassDefFoundError` line above it. It
  gives the command and the exit as item 4 asks, but the first stderr line would name the cause better.

---

Round 2 request (builder, step 1r-b), kept as written:


# Round 2 request — step 1r-b, acceptance blockers recorded (2026-10-12)

Spec: `plan/M5-tasks.md`, M5-F3b-f2, "Round 1's repair" and "Amended at M5-F3b-f3"; decisions "M5-F3b-f2, F1", items 1, 4 and 5, and "M5-F3b-f3", item 3; PLAN §9.5 and §10.3; `docs/mutation.md` and `docs/testing.md`'s mutation paragraph. Main `bb6e4c85` merged at `f3f52559`, STATUS union cleanup `1230b955`. This request does **not** claim completed builder acceptance or readiness for merge.

F1: P2's cause-based reading is gone. CLI classification reads only the four component types' `internal()` flags; true writes `internal-failure` in part-producing commands, false keeps the existing reason-coded kind even with a cause. Existing machine-failure handling stays. The runner reads the new kind alone as a harness error, including beside a mismatch, never kept. F3: every source launch retains main's new empty absolute class-path directory; the product document case lives in the CLI's IrRewritesTest, with no reflective source self-test. F2: FAILED diagnostics name id, planting step, status and evidence, or command/exit/no output. P1 and P3 remain. No trusted or expected-file difference against main.

Validation: merged Gradle tests/install PASS after correcting scan's unwrapped runtime report handling; isolated source self-test PASS; T0 and normal hooks PASS. The unchanged review set's Cause7, Plant7 and eight-path selection PASS. Its three stand-in launches cannot run: `run.sh` uses `java -cp "$tmp/rc" RunCatalog`, which f6 correctly rejects before any entry. **Reviewer-owned prerequisite:** refresh those launches to source-launch the runner with a new empty absolute class-path directory, without changing verdict expectations. No fixture has been edited by the builder.

**Architect-owned acceptance blocker:** focused `lift-cf2-name-only --check-planting` FAILS, exit 2, W24.849 s. Main's JvmVerifier turns a reader failure during linking into TOOL/internal true. The mutant dump's first internal-failure is `assembler/java/spec/ArrStoreNarrow.error`, `boolStore(I)I`, "the reader failed during a link". Under the required reading it must be a harness error; the CLI cannot also satisfy the task's required planting PASS. A trusted repair or explicit acceptance decision is needed. No classification was relaxed. Detailed source reading and output: `docs/notes/m5-f3b-f2.md`; run record/logs: `docs/runs/M5.md`, "step 1r-b, blocked before full acceptance", and `docs/notes/m5-f3b-f2-data/repair-cf2.log`.

Stopped before the full eight-path preflight and the single gate. Task remains in progress. Request round 2 on the repaired readings, including the launch refresh, restored internal-failure cases, a decided failure with a cause, and the three plants required by 1r-c. The architect must resolve the real-plant blocker before builder acceptance can finish. No push.

---

Historical round 1: `status: rejected`.

# Review: M5-F3b-f2 — the planting preflight, cause readings and rewrites against the rewritten document (the reviewer step, round 1)

**Branch** `M5-F3b-f2` at `5aa75230`, range `main...M5-F3b-f2` (merge base `ef648c1a`; implementation `89671f6d`, gate checkpoint
`c217f7f0`, self-test loading fix in `5aa75230`). `main` is now `dd54dd5c` (M5-mutdeep-f6 and f7 merged since the base). Spec:
`plan/M5-tasks.md` M5-F3b-f2 (P1 to P3); `plan/C1.md`, "Carried from M5-S3", item 3; decision "M5-F3b-guards", items 1 and 5, which P2
amends; `docs/ir-spec.md` 2.6 (CF1 to CF4), V-CST-1, V-CLS-2. The operator's brief is in the task message. The builder's request is kept
below the verdict.

**Plainly, for the operator.** Rejected. The branch is **not** ready for the merge gate.
- **F1.** P2 turns one of the catalog's recorded catches into a harness error. M5-T6a recorded `lift-cf2-name-only` as caught by the
  lifter's CF2 failure. On this branch the preflight fails it as F3, and `--check-patches` fails it too. C1's run would record a harness
  error.
- **F2.** Some FAILED lines name no cause.
- **F3.** The branch does not merge with today's `main`: three files conflict with M5-mutdeep-f6, and its self-test loading fix is what f6 forbids.
- Apart from these, the preflight held on every planting path I broke. It exits 2 with the entry's id, and it keeps no verdict, report
  or scratch. The verdict memo and the checkout are unchanged around every run.
- I did not run the full eight-path preflight. The builder's single run on `89671f6d` stands, and no planting code changed after it.
- F1 is a question about the form, for the architect (see F1, "Route").

**The property.**
- **P1.** A broken planting path stops C1 in minutes. `--check-planting` runs each selected entry's own planting path at smoke, with no
  control, memo or report. It exits 2, naming the entry and the cause, when anything ends before a judged run, and it passes a plant
  that changes nothing. `--one-per-path` covers every (kind, component) of the catalog.
- **P2.** A crash hidden behind the lifter's or the structurer's "internal error" wrapper is read by its root, and the product's own
  reason-coded failures stay F1 ("No golden, fixture verdict, evidence result or reason code changes").
- **P3.** The rules of the whole document hold of the document the run builds.

## Fixtures filed

`tests/fixtures/review/M5-F3b-f2/` holds `run.sh`, `reads`, `README.md`, `tools/{Cause7.java, Plant7.java, judge7.py, standin.py}`,
`expected/{standin.tsv, plants.txt, probes.txt}` and `probe/{plants.sh, probes.sh, farm.py, catalog-real.toml, catalog-nolake.toml}`.
- **On the branch:** 89 checks ok, **13 FAIL** (F1: 6, F2: 5, F3: 2). It takes W 5.8 s and 8.5 CPU s alone (load 1.8).
- `scripts/gate.sh --prove-reads M5-F3b-f2` runs the set with only what it declares (`cli`, `mutation/RunCatalog.java`,
  `mutation/catalog.toml`) and gives the same 13 failures, with no undeclared read.
- It needs no `TIMED_REVIEW_SETS` line.
- **Power.** 17 of 17 plants make a check fail that passes unplanted (`expected/plants.txt`). The plants are 15 variants of the runner,
  main's `GoldenIr` and main's `IrRewrites`. The runner variants cover:
  - `--one-per-path` keyed by kind alone, or cut to 7 entries;
  - exit 0 on a failure, and an exception that does not count;
  - kept scratch, a memo directory made, a report written;
  - the declared profile in place of smoke, no `--stop-at-first-mismatch`;
  - "does not compile" passing, a build failure ignored, the mutant's dump unread, a stale patch passing;
  - `judge` without `suiteProblem`, a no-place failing run passing.

  Main's `MutateCommand` is the inverse plant: it passes the two launch checks.

## Findings

### F1 (P2): a reason-coded failure of the lifter that carries a cause is read as a crash

- **What.** `PipelineFailures.causedPipelineFailure` takes any `LiftFailure` or `StructureFailure` with a cause.
  `GoldenIr.unit` and `DiffUnits` then write that part as `internal-error` with the root's class and frame. But the lifter throws some
  of its own reason-coded failures with a cause:
  - `ClassFiles.reader` and `parse`: "the class file cannot be read: CF1/CF2/CF4: ...". The cause is the check's own
    `IllegalArgumentException`. `docs/ir-spec.md` 2.6, CF3, calls this "a tool failure under L12, with no refusal reason invented".
  - `JvmVerifier.fail`: L12's `MeasurementFailure`, "the JVM's check class failed for another reason than the verifier".
  - `TypeAnalysis.analyze` ("the method does not verify"), `TypeRows`, `Code.read` ("cut short"), `World` (the class path's I/O) and
    `ConstantExtraction`.
- **Why it is wrong.** P2 starts from N1 of `docs/reviews/M5-F3b.md`, about the two wrappers (`Lifter` 269/379/498, `Structurer`
  88/126/128/132). It promises that no reason code changes. Decision "M5-F3b-guards", item 1, makes F1 "a reason-coded refusal or
  failure ... the component decides, with a reason the texts define", and CF2 is such a reason.
- **The case (filed).** Take a class file with two methods `m()V`.
  - `main` writes `ir-extract-failed: javac: review.Cf2Method#f(I)I: the class file cannot be read: CF2: duplicate method m:()V`. That
    is F1: a changed part at the dump, a catch by error in a suite.
  - The branch writes `internal-error: javac: java.lang.IllegalArgumentException at achates.lift.ClassFiles.malformed: CF2: duplicate
    method m:()V`. For a lift patch, the runner reads it as F3 at the dump and in a suite.
  - The filed checks are Cause7's checks 1 and 2 (a duplicate method, a duplicate field) and Plant7's four CF2 readings. All pass with
    main's `GoldenIr` (plant `main-goldenir`).
- **In the catalog** (`expected/probes.txt`, r3):
  - M5-T6a recorded `lift-cf2-name-only` as caught, with 603 changed parts, by "the class file cannot be read: CF2: duplicate method
    <init>:(II)V".
  - On the branch, `bin/achates mutate --check-planting` reports "FAILED: F3: assembler/java/spec/ArrStoreNarrow.error:1:
    internal-error: assembler: achates.lift.JvmVerifier$MeasurementFailure at achates.lift.JvmVerifier.link: ...". So L12's link
    check is hit too.
  - `--check-patches` shares `checkPatch`, so it fails the entry the same way. C1's run would record a harness error.
  - The other 24 lift patches that M5-T6a recorded as caught pass the branch's preflight with M5-T6a's changed counts, so the catalog
    has one such entry today. Any lift plant whose effect reaches CF1–CF4, L12's link check, the analyzer or the Code reader turns from a
    catch into a harness error in the same way.
- **Route.** The builder implemented the form's words ("has a cause"). The form needs a way to tell the wrappers' crash from a
  reason-coded failure that has a cause. That way cannot be the output's words (rule 1), and it may be a trusted change (for example, a
  type of the wrappers' own). The architect decides.

### F2 (P1): a FAILED line can name no cause

- **What.** `checkPlanting` prints `FAILED: ` and `v.detail()`, and drops `v.status()`. For a harness error read by `suiteOutcome` or
  `judge`, the detail is `tail(out)`.
  - For a suite or a rewrite's run that ends with no output (exit 0 or 1), the line names nothing.
  - For an L2 build or an emitter refusal in a rewrite's run, the line shows only the summary line.
  - The brief asks for the path *and the cause*.
- **Filed.** Five rows of `expected/standin.tsv` fail: `rd-suite-silent`, `ir-no-summary`, `ir-exit0-no-summary`, `ir-lake-fails`
  (`L2`) and `ir-emitter-refuses`.
- **With the real CLI** (r4: `lake` cannot build). The replace-def's line names `L2`. The lean rewrite's line reads only "FAILED: 0 JVM
  timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches (108.3 s)".
- A crash's cause is accepted as its part line, with or without an F3/F4 prefix. So whichever reader (`judge`, or f6's
  `suiteOutcome` once merged) calls the run harness, it still counts as named.

### F3: the branch does not agree with `main`'s runner as it is today

- **The merge.** `git merge-tree main M5-F3b-f2` conflicts in `MutateCommand.java`, `MutateCommandTest.java` and `RunCatalog.java`.
  They conflict with M5-mutdeep-f6 ("reject harness catches and isolate class paths"), which merged after this branch's base.
- **The rule.** f6's `RunCatalog.execute` starts with `checkLauncherClassPath`: one empty absolute directory, "never the checkout or
  CLASSPATH", for `--self-test` too. f6's `MutateCommand.arguments(repo, launcherClassPath)` makes that directory for every launch.
- **The branch.** Its self-test loading fix in `5aa75230` gives the self-test's launcher the caller's product class path, and
  `plantingDocumentChecks` loads `IrRewrites` from that class path.
- **What the merge does.**
  - If the merge keeps f6, the self-test falls back to the install, which is the case the fix was made for: T0's Gradle test runs
    before `installDist`.
  - If the merge keeps the fix, every `bin/achates mutate --self-test` exits 2, and so does the gate's step "mutation runner
    self-test".
  - Either way the fix has to be redone under f6's rule.
- **What has run on what.** The single gate ran on `c217f7f0`, without the fix and without f6. The merged runner also changes the
  suite readers that the preflight shares: f6's `codeErrorsOnly`, `conformanceHasError` and `evidenceFailuresComplete`.
- **Filed.** Cause7's two launch checks: the self-test launch and the `--check-planting` launch each name one empty directory as the
  class path. Both fail on the branch and pass with main's `MutateCommand`.
- The stand-in prints the CLI's real forms (`achates.diff.Report`'s "<method> (<unit>): error: ...", `DiffUnits`' stop "before any
  run"), so its expectations stay valid under f6's readers.

## What I tried that did not break it

- **P1, the stand-in** (44 entries, everything but `bin/achates` and `lake` is RunCatalog's own code). Every broken path fails with
  exit 2, its id, and its path named on stderr before it runs. The broken paths were:
  - patches that are stale, do not compile, are missing, or touch another module;
  - F3, F4 and Error-root dumps, and a dump that cannot start because a class is missing from the copied install;
  - an absent definition, a replacement that names another definition, Lean refusing (L1), Lake failing (L2);
  - a suite that cannot start, one silent, a proof module that is absent;
  - a rewrite that matches nothing and fails, one that stops before any run, an unknown name, L1, L2, an untrusted crash, the
    component's own crash, an emitter refusal.

  Every working path passes, and a no-op plant is `not applicable`. In all three runs the scratch is removed, no memo store or report
  appears, and the checkout is unchanged. Suites run at smoke with `--stop-at-first-mismatch`, under `--tier deep` and under a declared
  `diff:quick` too. An exception alone fails the run.
- **P1 on the real checkout** (`expected/probes.txt`).
  - r2: six replace-def and rewrite entries, W18.7 s.
  - r3: six lift patches, W70.2 s. `lift-drop-check-index` gives changed 618, as in the builder's run. The stale, uncompilable and no-op
    patches read as they should, and a crash inside the lifter's wrapper is F3.
  - r4: a `lake` that cannot build, W113.1 s.
  - The verdict memo (744 files), the achates-mutants scratch, `git status` (untracked files included, which f4's whole-checkout key
    reads) and the reports are the same before and after each run.
  - One probe error of mine: r4's first try passed `lake` as a relative PATH entry, so the real `lake` ran. The record says so, and the
    rerun fixed it.
- **`--one-per-path`.** It takes all 8 (kind, component) pairs of the catalog, in catalog order, by an independent reading of
  `catalog.toml`. `select("all")` keeps all 242 entries. `parse` refuses a new kind or component, so nothing can be dropped silently.
- **Main's runner today, f4 and f5.**
  - The preflight neither reads nor writes the verdict memo.
  - It uses f5's `suiteOutcome` and `buildVerdict` (L1/L2).
  - The L1 prefix in `judge` is what `LeanBuild.failureMessage` writes.
  - The `suiteProblem` added to `judge` turns only F3/F4 part lines into harness errors (decision "M5-F3b-guards", item 1).
  - The baseline from the installed CLI gives M5-T6a's changed counts on 25 lift entries.
- **P2, the intended case.** Both wrappers are read by the root. A wrapped crash of another component is a catch, and wrapped `Error`s
  still end the command. A real crash patch in `Translator` gives F3 at `Translator.arrayRead`.
- **P3.** Four hand-written documents give the right result on the branch:
  - V-CLS-2, through a `throw` in each else;
  - V-CST-1 over three methods;
  - the fallback inside a method, in both orders.

  All four fail with main's `IrRewrites`. Each accepted step is validated against the exact state that follows it, so the result is
  valid by construction.
- **The self-test loading fix, on the branch alone.** The gate form and the direct form with an install pass. Only `--self-test` gets the
  class path. `internalType`'s install fallback is still exercised: the stand-in private class is on no product class path.

## Notes (no fixture)

- **N1.** The direct `java mutation/RunCatalog.java --self-test`, the plan's first acceptance line, fails on a checkout without an
  install ("NoSuchFileException: .../install/achates/lib"). With a stale install, it checks that install's `IrRewrites`.
- **N2.** A path is (kind, component), by the form.
  - The first runtime entry exercises only its conformance suite. A replace-def's proof and diff suites are not exercised by
    `--one-per-path`, and neither are a java-patch's suites (`patchSuite`, `jp-root`, evidence).
  - The stand-in shows that each of those readings fails closed when it does run.
- **N3.** The cost of a rewrite path depends on the scratch cache.
  - The first rewrite path pays a cold scratch cache: 1,128 s in the builder's run, where the ir-rewrite came first, and 587 s for a
    lean rewrite alone here (the builder's lean rewrite reused the warm cache: 35.9 s).
  - A rewrite that matches nothing runs its whole smoke diff.
- **N4.** `tail()` can be a stack frame. The missing-class dump shows "at achates.cli.Main.main(...)", not the `NoClassDefFoundError`
  line. This predates the branch.
- **N5.** `--check-patches`' failure lines no longer start with the plant's status ("stale: ", "does not compile: "), because
  `checkPatch` is now shared. The detail still says why: git apply's "patch does not apply", or javac's message.

## Round 2

The builder merges `main` first: F3, rule 5. The architect answers F1's form. The builder then fixes F1 and F2 and runs the merged
self-test fix under f6's rule. This set must pass on the merged branch, and the reviewer step reruns `probe/probes.sh r3` (about 70 s)
for `lift-cf2-name-only`.

## Step 1r-a: checks retired from review/M5-F3b-f2 (decision "M5-F3b-f2, F1", items 1 and 6)

The architect withdrew P2's new reading (`b1d3c1ae`): only a trusted change can tell a wrapped crash from a reason-coded failure that has
a cause. That change is M5-F3b-f3, after C1's step 7. So I retired the checks that pinned P2's reading of the wrapper form, and pinned
neither reading in their place:

- `tools/Cause7.java`, section 2, two checks: the lifter's wrapper (`LiftCrash`, "ends its part by the root's class and innermost
  achates frame") and the structurer's wrapper (`StructureCrash`, "by the root (the last cause), not by the wrapper").
- `tools/Plant7.java`, the four cases built from those two lines, two checks each (dump reading and diff-run reading): `LiftCrash` under
  lift and under structure, `StructureCrash` under structure and under lift.

Ten checks in all. Each passed on the branch at `5aa75230`. They held every bite of plant `main-goldenir`, which now bites nothing,
because main's reading is the right one again.

Kept: the CF2 checks (F1), the cause-free and `Error` checks, P3's four, the two launch checks (F3), `paths`, and the stand-in runs
(F2). At `b1d3c1ae`, `run.sh` alone (6 s, no gate) fails the same 13 checks as round 1: F1 6, F2 5, F3 2. Step 1r-b must make them
pass on the merged branch. The set's README, "Step 1r-a", has the same list.

For M5-F3b-f3's reviewer: a pin of the wrapper form belongs to that task's crash form (`internal()`), at each site the decision names.

---

status: requested
diff: main...M5-F3b-f2

Implements `plan/M5-tasks.md`, "M5-F3b-f2", P1–P3 and the builder acceptance; `plan/C1.md`, "Carried from M5-S3", item 3; PLAN §9.5 and §10.3; `docs/mutation.md` and `docs/testing.md`'s mutation paragraph. Base main `ef648c1a`, implementation `89671f6d`, acceptance checkpoint `c217f7f0`.

The preflight exercises the selected entry's planting path at smoke, without suite controls, mutation memo lookup/write, reports or equivalence judgements. Java patches share checkPatch with --check-patches and compare with an installed-CLI baseline dump. Rewrites share oneRewrite and the complete active-fixture extraction path before running a singleton smoke suite with --stop-at-first-mismatch. Runtime replacements share apply, buildVerdict and suite readers. --one-per-path selects the first catalog entry of each (kind, component) after target/id selection. Inapplicable plants pass; broken planting and F3/F4 parts fail with the entry id.

GoldenIr and generated DiffUnits emit caused LiftFailure/StructureFailure by the root's class and innermost Achates frame. Cause-free failures retain their original reason-coded form. Existing fatal-chain and node-stop handling stays active. IrRewrites validates all-places and fallback candidates against previously accepted methods, retaining the complete classes/constants. The self-test and module tests cover broken documents, F3 lift roots, no-op/selection rules, both wrapper forms, and drop-else over a hand-written f/g document with a shared constant.

M5-mutdeep-f4's whole-checkout verdict key is unchanged. M5-mutdeep-f5's summary/exit reader and L1/L2 classifier remain the authority; rewrite compile refusals now also require the explicit L1 prefix. These are untrusted runner/CLI and documentation changes.

The final audit found that Gradle's test precedes installDist in T0. A subsequent self-test loading repair supplies the caller's actual product classpath to the source launcher and uses it for the document probe; direct source launch retains the installed-API fallback. A source-only scratch checkout with no install verifies this path. Regular planting/mutation execution is unchanged. Include this repair in the reviewer step; it was verified by scoped tests and final T0 after the single gate, not a second gate.

Validation: final scoped CLI 44/44 tests pass; source runner self-test all checks pass, including the checkout without an install. Requested acceptance preflight ran exactly once on 89671f6d, all eight paths PASS, exit 0, W1265.477 s; no mutation verdict/report kept and scratch removed. One foreground gate on c217f7f0 PASS, exit 0: W619.3/1800 s, C/f1987.8/2400.0 CPU s, Q4/1, f1.00; all 105 check rows and 83 review sets pass, no cap failure, cancellation or limit end. Full output, table and probe readings: `docs/runs/M5.md`, "M5-F3b-f2 — planting preflight and cause readings". API/provenance and scoped/T0 timings: `docs/notes/m5-f3b-f2.md`.

Requested reviewer step: attack P1, P2 and P3 against their forms, with a plant for each, as plan/M5-tasks.md specifies. Then the operator owns ops/finish; this branch has not been pushed.
