# Reviewer fixtures for M3-T6 (`achates evidence`)

The reviewer step of M3-T6 (`plan/M3-tasks.md`): the results under `tests/fixtures/expected/evidence/` and the attribution of the
monitor's findings to activations (`docs/fixture-format.md` 6.2), against `docs/fixture-format.md` sections 3.2, 6, 8, 10 and 12.1 and
`docs/notes/evidence.md`. Verdict: `docs/reviews/M3-T6.md`.

**The property.** For every judged method of every active part under every wired compiler, the result says that the verdict and reasons
equal the manifest's by the rules of 3.2 and that each evidence kind of the part passed, where `monitor` passes only when the witness ran
an activation of that method in which the monitor found a check that 6.1 names for each sharing code (a finding outside an activation of
the method, or one that was there before it, is not the method's), `diff+monitor` is the differential's result under its own key, `none`
runs nothing, and the kinds of M4-T6 are pending; a result that is not what the run gives, a stale one, or a missing one of an earlier
milestone fails; no fixture is edited.

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Four checks, about 20 CPU s alone on the gate's C1 JVMs; `--deep` adds the kotlinc probes, the slow witness, Arith through `diff` then `evidence` on a private store, and the waiting ownership fixtures (about 90 s wall). |
| `tools/results.py` | The judge of the 532 committed results, written from the text with no product code: it imports the M3-T3c review's `headers.py` (the header parsing and the resolution of parts to ids), reads each manifest golden and `achates fixtures list --json`, and checks each file's schema, key, compiler, ids (the set and the order: parts, then the class file), verdict, manifest status, reasons as the manifest has them, kinds (the part's and what 6.1 derives from its codes), statuses (no `fail`; `pending` only where 12.1 allows), details (none on `diff+monitor` or `none`), and that every active, built (fixture, compiler) pair has a result and none is stale. `--plant` changes copies in memory (a status flipped, a method dropped, a reason changed, the manifest status flipped, a kind swapped, the verdict flipped, a row count added) and requires each to be reported. |
| `tools/probes/*.java`, `*.kt` | Programs with a fixture header but no marker on line 1: `run.sh` puts the marker there when it copies them into a scratch root (`versions.toml`, `lean/lean-toolchain`, a `STATUS.md` with the milestone), builds the root with `achates fixtures build --root` and judges it with `achates evidence --root --verbose`. They are not fixtures of this checkout. Each probe's header says what its parts claim; the comment above the class says what it probes. |
| `tools/attribution.txt` | The lines `achates evidence --verbose` must print for the probes, per method and compiler: activations, the checks reported, the verdict and reason messages of 3.2, the pending kinds. Comments say which rule each line is from. |
| `tools/expected/Right.evidence.json` | The result `--update` must write for `Right.java` (five REJECT parts that agree with the manifest under javac), byte for byte. |
| `reads` | What the set reads (`docs/testing.md` section 7): the CLI, the active set (`status waiting`), the fixture sources, the manifest and evidence goldens, `versions.toml` and `lean/lean-toolchain` for the scratch roots. |

## The checks

1. `tools/results.py` on every file under `tests/fixtures/expected/evidence`: 532 files, 4,078 methods (3,846 `diff+monitor`, 232 `none`, all `pass`), 0 failures, every active built pair has a result, 7 plants reported. Since M4-T2a's step-4 prerequisite also the 9 derivations of 6.2 and 8 plants of M4's forms (below).
2. The probes (javac and ECJ, 100 expected lines since the M4-T2a reviewer step, which dropped `Instance`'s "the header says ACCEPT, the manifest says REJECTED": the M4 lifter lifts the instance method and the checker accepts it): recursion is one activation (`Recurse`); a call from a helper class counts and two calls are two activations (`Helper`); a judged method called inside another judged method's activation has its own, and the callee's store is attributed to the caller too (`Nested`); a throw ends an activation whose arguments are judged (`Throws`); `long`, `double`, `byte`, `boolean`, `char`, `short`, `float` and an object parameter go through the wrapper unchanged and the result comes back (`Wide`, `Shapes.len`); a `StackOverflowError` unwinds every wrapper frame and the next call is an activation again (`Overflow`); a store into the class's own static is check 2, the argument returned is checks 3 and 1, a fresh array is nothing (`Statics`); a judged method the witness never calls fails with "ran no activation" (`Uncalled`); a call from another thread is not an activation (`Threaded`); each witness runs in a fresh loader, so a class's static state does not survive from one part's run to the next (`Fresh`); overloads, `static synchronized`, a `throws` clause, a `private static` method, `void` with no parameters, `boolean` and `double` returns, a nested class and the witness in the primary class all weave and verify (`Shapes`); a `<clinit>` call counts as an activation (`Clinit`, observed: note N1); the pending kinds and the instance method are `pending`, never `pass` (`Pending`, `Instance`); the seven contradictions of 3.2 are each reported with the manifest's reasons (`Wrong`), and a fixture with no document says so (`Native`). **F1** (`Innocent`): an innocent method whose arguments the witness aliased before the call, or passed twice, or aliased in a helper that then calls it, must get no check 1. **Round 1: fails on the branch**, which reports `checks [1]` for all three (the monitor judges the shape after the call alone and the wrapper never looks at the shape at entry). Round 2: fixed (the findings the entry already had, by text, are dropped from the activation's). **F2** (`Discount`, round 2): the discount by text is fooled by a path change: `swap` permutes rows 0 and 1 of an array whose rows 0 and 2 the witness aliased, so the same row is shared twice before and after and the branch credits it with check 1 because the finding now names `arg0[1]`; `fill` (a fresh row stored into two rows the witness had aliased: the method's sharing, same text) is hidden, which is conservative (the evidence fails) and is pinned so; `fillF` (the same on a forest) and `addAlias` (a third reach of the witness's shared row) pass. **Round 2: `swap` fails on the branch.** Round 3: fixed by the array (`Probe` counts, by identity, the paths that reach each array at entry and at exit, and drops a rule 1 finding whose array is reached no more often than at entry; the round 2 discount by words is kept as an extra hide, so `fill` stays `monitor fail`). **`Reach`** (round 3) tries the count: a method that moves two sharings between rows, or one across two parameters, leaving every count as at entry is hidden (conservative, like `swap`); one that nulls one of three reaches is hidden; the move followed by a throw is judged the same in `exitThrown`; `return m` after the swap of F2, a pre-aliased row returned, and a pre-aliased row stored into a fresh returned array are the method's (checks 1 and 3); on an `int[][][]`, the shared row moved from one middle array to the other (2 to 2) is hidden and a third reach (2 to 3) is credited. All as pinned on the branch. **Two roots** (since M5-mutdeep-f2's step 5, 2026-10-16; below), both made by `mkroot`. Root A holds every probe but `Instance`, and its run must exit 1: its failures are the code's and the manifest's alone. Root I holds `Instance` alone, and its run must exit 2 and print its `evidence: ` summary line. Neither root has the Lean runtime, so the library's build for `Instance`'s differential fails in root I. That failure is the harness's (L2), and MC6 (`plan/M5-tasks.md`, M5-mutdeep-f2) ends a run with an L2 with exit 2, whatever its units gave. Each line of `tools/attribution.txt` is read from the log of the root that holds its probe.
3. The witness memo follows the bytes: `Uncalled`'s witness is changed to call `never`, the root is rebuilt and `never` has its activation.
4. The result rules of 12.1 on a root with `Right.java` (M3) and `Old.java` (M2): with no result yet the run fails for `Old` (missing, an earlier milestone) and lists `Right`; `--update` writes both and `Right`'s is `tools/expected/Right.evidence.json`; the next run finds both equal, exit 0; a status changed in a stored result is reported, exit 1; a stale file fails `--all` and not a run on a path, and `--update --all` removes it and leaves the others; `Wrong.java` under `--update` gets no file, its seven failures are printed, exit 1.

`--deep`: the kotlinc probes (an object's `@JvmStatic` methods, a top-level function whose facade class is the primary class, a recursion); the slow witness is refused by the build check's 20 s before `achates evidence` ever sees it; on a private store `achates diff` stores Arith's 8 results and `achates evidence` reads the 8 under the same key and adds nothing; the waiting ownership fixtures under `--with-waiting`: 35 monitor checks pass, none fail (their reasons wait for M3-T1c, as the builder's record says).

## Read again for M4's forms (M4-T2a step-4 prerequisite, reviewer, 2026-10-07)

The M4-T2a step-4 retry (`docs/notes/m4-t2a-step4-retry.md`) found `tools/results.py` failing six result files, eleven methods, read
again here from `docs/fixture-format.md` sections 2, 3, 6.2, 10 and 12.1 and `docs/notes/evidence.md`:

- **Kinds.** `derived_kinds` took the union of 6.1's kinds, `none` included, so the step-2 headers `UNSUPPORTED_INSN:ldc, IDENTITY` and
  `EXCEPTION_HANDLER, IDENTITY` (evidence `shared-vs-copied`) were said to want `none, shared-vs-copied`. 6.2 says `none` only if every
  code is `none`, and section 3 never combines `none` with another kind: a `none` code beside another adds nothing. The old reading
  was also loose: a header that declared `none, shared-vs-copied` for such a part equalled its union and passed; it fails now.
- **Details.** The reader forbade every detail on `diff+monitor`. 12.1 forbids what depends on the profile, the seed, a count of rows
  or the machine; a pending check's reason for being pending is none of these. `PENDING_DETAIL` pins the one text each pending kind may
  carry, the texts `tools/attribution.txt` already pins for `Instance` and `Pending` (`an instance method: the differential compares
  static methods (M4)`; `checked by M4-T6`). A pending check with any other detail fails, so does that text on a passing check, and
  a detail on a passing `diff+monitor` or on `none` fails as before. Pending stays allowed only where it was (`static-write`,
  `shared-vs-copied`, an instance method's `diff+monitor`). The old reader allowed any detail on a pending `static-write` or
  `shared-vs-copied`; it is now the pinned text or none.

`--plant` keeps the seven plants and adds: the derivation on nine literal reason sets (accept, all `none`, the two step-2 sets, 6.2's
`MUTABLE_STATIC, ALIAS_STORE`, four kinds mixed, unknown codes), and eight plants judged against an unchanged control, each by
its own message: on the first result whose part mixes `none` with another kind, the header's `evidence` set to `none` beside its
kinds, to `none` alone, and with `static-write` added; on the first result's first method, a row count after the instance text of
a pending differential, that text on a passing differential, a static method's pending differential, a seed after `checked by
M4-T6`, and the instance text on a pending `shared-vs-copied`. Power: the old union, stripping any pending detail, any pinned text
for any kind, stripping on a passing check, no rule for pending details and a static method's pending differential allowed, each
put into a copy of the reader, fail one or more of these.

Checked on a scratch copy with the builder's two saved patches applied (`docs/notes/m4-t2a-step4-candidate.patch`,
`docs/notes/m4-t2a-step4-results-candidate.patch`): `run.sh` all ok, 992 files, 7,665 methods (14 pending), 0 failures. On the branch
without them the old and the new reader both fail the same 48 stale results. `main`'s M4-T6 reading (no check pending) merges with
this one with no conflict in `results.py`, and the merged reader still reports all 8 plants (`tools/attribution.txt` already
conflicts with `main` on the `Instance` and `Pending` lines: a reviewer's merge).

## What was tried that did not break the change

The wrapper: every parameter type and width, overloads, nested classes, `synchronized`, `throws`, private methods, a witness in the woven class, ECJ's and kotlinc's shapes, a `<clinit>` that calls a judged method while `HeapMonitor.before` reads the class's statics, a `StackOverflowError` through every wrapper frame (the depth counter comes back to 0: no skew), a throw after the store. The attribution: recursion, helpers, nested judged methods, a second thread, an uncalled method, two witnesses on one class with static state. The memo: a changed witness is not served from the store; the stored result is read on the second run and says the same; `diff+monitor` reads under the differential's key with no second run (the shared `/cache/achates` store gets files from other worktrees' runs, which first looked like a second run: the private store settles it). The results: the 532 files agree with the headers, the manifests and the harness on every id, verdict, status, reason, kind and order (kotlinc's manifests list methods sorted, the results follow the class file, as `EvidenceFile` says); the seven plants are caught. The 3.2 rules: every contradiction in `Wrong.java` is reported with the right message, and the five agreements in `Right.java` pass.

## Re-derived at M4-T6's review (reviewer, 2026-10-07)

M4-T6 revised `docs/fixture-format.md` 12.1: every evidence kind passes or fails, none is `pending`, and `diff+monitor` reads the differential for instance methods too. What this set read from the old text, read again from the new one (`docs/reviews/M4-T6.md`):

- `tools/attribution.txt`: `Pending#put` is `static-write pass` (the fresh array stored into the null static `c` changes the snapshot during the activation); `Pending#same` is `shared-vs-copied pass` (`true` with one array twice, `false` with a copy, in two fresh loaders); `Instance#inc` is `diff+monitor fail: the differential: ` (the checker of the M3 scratch root rejects it, so there is no passing result; the root has no Lean runtime either, and the pin is the status, not the cause). Its line "the header says ACCEPT, the manifest says REJECTED" is unchanged. Six lines (javac and ECJ); the other 96 are unchanged.
- `tools/results.py`: no committed check may be `pending` (it allowed `pending` for `static-write`, `shared-vs-copied` and an instance method's `diff+monitor`); an eighth plant (a check set to `pending`) must be reported. 992 files, 7,665 methods at this review.
- `--deep` 4: the ownership fixtures that waited at M3-T6 are active now and are judged without `--with-waiting` (35 monitor checks pass, exit 0). Since M4-F1a the directory also holds M4 fixtures waiting for M4-T2a's activation; `--with-waiting` judged them before their lifter exists (87 of 122 monitor checks failed on this branch; on `main` the monitor refused their instance methods outright, "comes with M4"). The M4-T6 set judges their `static-write` and `shared-vs-copied` parts.

## M4-T2a step-5 fourth attempt: the sweep of the activation (reviewer, 2026-10-08)

On the scratch activation (1,409 results, 9,866 methods, all `pass`) the third mixed-part plant was not reported: the first result whose
part mixes `none` with another kind is now `ecj/java/ownership/OwnMutableStaticCounter`, whose kind is `static-write` already, so
"`static-write` added" changed nothing. The plant adds the first of `static-write`, `shared-vs-copied` and `monitor` that the part does
not have (here `shared-vs-copied`). On the activation: 1,409 files, 9,866 methods, 8 plants reported, 0 failures; on the branch the
first mixed part is unchanged and `static-write` is still the one added.

**M5-T2c reviewer step (2026-10-09).** The probes Wrong (wrongDetail), Right and Old (tryCatch2) called `Math.abs` for an UNKNOWN_EXTERNAL that E2 links from M5; they call `Integer.sum(II)I`, which E1 does not list, and `tools/attribution.txt` and `tools/expected/Right.evidence.json` name it (line counts kept).

## M5-T1-f1, step 1a4 (2026-10-11)

`tools/results.py`'s copy of fixture-format.md 6.1 takes the row that M5-T1-f1's step 0a added: `VERIFIER_CHOICE`, evidence `none`
(a cautious rule). The six `VerifierChoice*` files' results (a scratch activation's) derive `none` for their REJECT parts by it.

## M5-T1-f1, the merge of main after M5-T10b (2026-10-11)

`reads` is main's. Step 1a4 had declared every fixture (1,221 `fixture` lines) so that the deep tier's proof would copy the gate's
build outputs for `fixtures list --json`. Since M5-T10b the set builds them itself (`fixtures build --out <tmp>`, then `list
--built`), so those lines are gone and main's `path gradle/libs.versions.toml` and `path tests/fixtures/public` are what the set
reads. On the merge `a89622b6`: all ok alone (1,884 files, 12,239 methods; 27.6 CPU s), and `--prove-reads M3-T6` passes.

## Read again for MC6's L2 exit (M5-mutdeep-f2, step 5, reviewer, 2026-10-16)

Check 2 is split across two roots: the twenty-seventh note of 2026-10-16 to the fourth amendment of `plan/M5-tasks.md`, Я1, and decision
"M5-mutdeep-f2, step 5, a review whose probes require an L2 run's old exit" (`docs/notes/m5-mutdeep-f2-n27.md`).

- **Why.** Since MC6, a CLI run with an L2 ends with exit 2, whatever its units gave. Check 2 had one root. It held the probes that
  contradict the manifest (exit 1) and `Instance`, whose differential needs a library build that, by design, fails on this root: the
  root has no Lean runtime. The build tool's own error, with no failed job, is an L2. So the gate on `aa22a1cd` was red at check 2's
  exit alone (`exit 2 (wanted 1 ...)`), with all 100 attribution lines found and the other 14 checks ok. That record is plant (я1).
  `main`'s rule, 0 or 1 only, gives 1 for the same failure. On `main` the set stays as it is, and this change merges with f2.
- **What changed, in `run.sh` only.** `mkroot` makes root A with the 18 other probes and root I with `Instance.java`. Both use the same
  `build` and the same `evidence` helper with `--all --verbose`. Root A must exit 1, as before; root I must exit 2 and have an
  `evidence: ` line. `expect` takes `<probe>=<log name>` pairs. `Instance`'s two lines are read from root I's log and the other 98
  from root A's, so 100 lines are judged, none may be missing, and `n -ge 70` stays. A line whose probe is in neither root is still
  counted and read from root A's log, so the split drops no line. If root I does not build, its log is empty and `Instance`'s lines are
  missing. The load and verify check reads both logs; before the split, `Instance`'s output was in the one log. The second run from the
  memo, the store check and check 3 stay on root A. `reads`, `tools/` and every other set are unchanged, and no file is added or
  removed. `--deep`'s `expect kt "kotlinc"` names no pair (3 lines, as before).
- **Powers.**
  - Root A's exit 1 now comes from the code's and the manifest's failures alone.
  - The 100 lines are kept, and so is `Instance#inc`'s `diff+monitor fail` on a root without the runtime: the pin is the kind's
    status, not the cause.
  - Gained: a CLI that loses L2's identity (an understating recorder, or a 0/1 exit) gives 1 on root I, which is red.
- **Measured** (the plants' copies, on the installed CLI of `aa22a1cd`, whose sources this branch has not changed since):
  - root A: `98 method(s) judged, 34 pass, 0 pending, 64 fail, milestone M3, 0 differential result(s) read`;
  - root I: `2 method(s) judged, 0 pass, 0 pending, 2 fail, milestone M3, 2 differential result(s) read`.
- **The plants.** Each plant ran in its own scratch copy of the set (this commit's `run.sh`, blob `50cede0c`), beside a copy of the
  M3-T3c set's `headers.py`. Each ran from the checkout by the gate's command with a scratch store. None is committed. Each exits 1
  with the one FAIL named below; every other check is as in the unplanted run, whose 14 ok lines are all the lines it prints.
  - (я1) The gate's record on `aa22a1cd`, today's check 2 on one root:
    `FAIL achates evidence on the probes: exit 2 (wanted 1: ...)`.
  - (я2) A wrapper of `bin/achates` gives root I's exit 2 as 1:
    `FAIL achates evidence on Instance alone, root I: exit 1 (wanted 2: ...)`, 14 ok.
  - (я3) A wrapper gives root A's exit 1 as 2. It fired on both of root A's `--all` runs; only the first run's exit is judged:
    `FAIL achates evidence on the probes of root A: exit 2 (wanted 1: ...)`, 14 ok.
  - (я4) `Instance`'s javac line is removed from root I's log before the attribution check:
    `FAIL 1 of 100 expected lines are missing from the runs`, with `missing from probesI:` naming that line; 13 ok.
  - (я5, added here) Root I's `evidence: ` line is removed from its log: `FAIL root I's run has no 'evidence: ' summary line`, 14 ok.

  With an empty store, (я2) took 126.0 s wall; the others took 14.3 s each with the store filled. The 1-minute load was 1.3 to 2.0.
- **Tried, and it held.** With a synthetic log of every expected line and an extra line for a probe in no root, `expect` counted 102
  and missed none. Read from one log, `Instance`'s two lines were missed. With root I's log empty, they were missed and named.
- **The set's own run on this commit,** by its own command with a scratch store, is recorded in `STATUS.md` (Tasks in progress).

**M6-T3a-f2 (reviewer, 2026-10-20): 6.1's new row.** fixture-format.md 6.1 gained `OBJECT_METHOD` (evidence `none`, a cautious rule) on M6-T3a-f2. `tools/results.py`'s `TABLE` is a copy of 6.1 and gained that one row; before, it refused a bare `OBJECT_METHOD` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row and deciding `none` (taken), `monitor`, `static-read`, `shared-vs-copied` (refused) and `OBJECT_METHOD, ALIAS_STORE` (`monitor` only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M6-T3a-f2, sets before the gate").

## Since M6-G4's reviewer step on the review sets (2026-10-20)

A document fixture (`tests/fixtures/java/document/<Name>.ir`, `docs/fixture-format.md` section 15) runs no evidence kind and has no
result file. `tools/results.py` reads the kind from the list (`extension` `ir`, `compilers` `[document]`): it asks no result of it, a file
at its result path (`document/<stem>.evidence.json`) fails as stale, and the list must hold at least 8 (`--min-documents`). With
`--plant`, two plants of that rule (a file at the path, and the fixture listed under javac) are reported. Before this, step 1 failed with
"no result for the active, built fixture java/document/X.ir under document", once for each of the 8. `docs/reviews/M6-G4.md`, "Step 6".

## M6-F7, the set at the gate (reviewer, 2026-10-21)

Triage's gate on M6-F7 (`f9d691912`, lane T, `docs/runs/M6-F7-gate.log`) was red in this set alone, at two checks:
- check 1: `no manifest golden assembler/java/spec/AllStatic{Field,Link,New}.manifest.json`, then `no result for the active, built fixture` for the same three;
- check 1b.

The three are the test writer's `java/spec/AllStatic{Link,New,Field}.asm`: `ACCEPT`, `diff+monitor`, `milestone: M6`, group none, written from `docs/ir-spec.md` L12, L31 and L32. Triage's step gave them evidence results and no other golden.

- **Read against the texts: the set stays as it is.**
  - These fixtures need their goldens:
    - `docs/fixture-format.md` 3.1: a fixture of the current milestone may lack its goldens only until that milestone's S1 step. M6-S1 is done.
    - `STATUS.md`'s milestone line: "an active one needs its goldens".
    - `plan/M6-tasks.md`, "Every F task's steps", item 2: the triage step writes "the goldens and evidence results" of the group-none files.
    - Section 10: an `ACCEPT` part needs its golden IR and Lean.
    - 12.1: the evidence takes "the checker's manifest (the one `fixtures golden` compares)", and the result holds that manifest's status and reasons. Check 1 compares those with the manifest golden. With no golden it has nothing to compare against and fails, as the text requires; this is no pin.
  - The product agrees. `achates fixtures golden` on the three gives:
    - `golden IR: 3 document(s), 0 equal, 3 missing (listed)`;
    - `golden manifests: 3 manifest(s), 0 equal, 3 missing (listed)`;
    - `golden Lean: 15 module(s) in 3 package(s), 0 equal, 3 package(s) missing (listed)`.

    Each is marked `listed, not failing: a fixture of M6`. The tool lists them, and its golden step would pass. That they must exist after S1 is the texts' rule, and this set is where it shows.
  - Nothing that the set pins moves with the new fixtures:
    - `--min-files 532` and `--min-methods 4078` are floors.
    - 1b plants on the first ordinary result by path, now `assembler/java/spec/AllStaticField`, and wants exactly its two failures.
  - A result with no manifest golden is reported twice: `no manifest golden`, then `no result for the active, built fixture`. The `continue` leaves its pair unseen. So the six lines are three fixtures. 1b's red is the base's red seen through the plant: six FAIL lines instead of two. Not changed: merging the two lines would read better but would change no verdict.
- **Shown on scratch copies (not committed).**
  - On a scratch root holding only the three files (`**Milestone:** M6`), `fixtures golden --update` wrote the tool's goldens: 3 IR documents, 3 manifests (each method `ACCEPTED`, no reasons) and 15 Lean modules.
  - With those three manifests added to a copy of `tests/fixtures/expected/manifest`, `tools/results.py --plant` on the branch's results gives: `1959 files, 12433 methods, ... 0 (fixture, compiler) pairs without a result, 87 stop pair(s) with none wanted, 8 plants reported, 0 failures` (14 of 14 derivations, 9 of 9 reading plants).
  - 1b on that copy gives exactly its two failures: `AllStaticField` missing and `StopCf1CalledClass` stale.
  - On the branch as it is, the same reader gives the gate's 6 failures, and 1b gives 6 FAIL lines.
  - So the set accepts the three once their goldens exist, and the committed evidence results agree with the tool's manifests in status and reasons.
- **Finding F1 (owner: triage, M6-F7's triage step).** The three AllStatic fixtures lack their IR, manifest and Lean goldens.
  - Triage writes them with `achates fixtures golden --update` on the three paths and reads them against the headers; then the gate.
  - Nothing is the test writer's: the headers agree with the tool (5 judged methods, `ACCEPT`/`ACCEPTED`, `diff+monitor` pass).
- **Runs on `f9d691912`** (lane S1, cores 12-15, nproc 4).
  - This set alone, by the gate's command: red, `M3-T6 review: 2 failed (the gate part)`. Check 1 and 1b fail as above; checks 2 to 4 are ok (100 attribution lines). 24.2 s wall, 35.8 CPU s, load 2.4.
  - Every set under `tests/fixtures/review/` alone, as the gate gives them: 113 sets, 112 ok. This one is the only red. None is over its cap.
  - The plain sets' highest raw CPU is 58.9 s (M3-T3b).
  - M4-T2b's two loaded runs read 82.2 and 80.2 raw CPU s at load 9. Run again alone with the gate's probe sampler beside it, they judge 45.8 and 46.1 CPU s (f 1.74 and 1.73).
  - Each set's result is in `records/M6-F7-sets.txt`: 2,402 s of wall in all, load 2.4 to 12.0.

## M6-F7, main merged after M6-G4-r (reviewer, 2026-10-22)

Both sections above are kept as written: `main`'s (document fixtures, `tools/results.py` and `run.sh`) and this branch's (the set
at the gate, README only). Neither changes the other's checks. The set alone on the merge, as a gate gives it (lane L2, cores 9,11):
ok, `M3-T6 review: 0 failed (the gate part)`, 15.7 s wall, 20.7 CPU s at load 1.8.
- Check 1: 1,975 files and 12,494 methods, all pass.
- 1b plants on `assembler/java/spec/AllStaticField` and gets exactly its two failures.
- The document rule lists 8 fixtures and reports 2 of 2 plants.

**M12-T10a (reviewer, 2026-10-30): 6.1's new row.** fixture-format.md 6.1 gained `CTOR_EARLY_STORE` (evidence `none`, a cautious rule; detail the storing constructor's id) on M12-T10a. `tools/results.py`'s `TABLE` is a copy of 6.1 and gained that one row; before, it gave `?` for `CTOR_EARLY_STORE`, so it refused a bare `CTOR_EARLY_STORE` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (22 rows) and deciding `CTOR_EARLY_STORE` and `CTOR_EARLY_STORE:<id>` with `none` (taken), with a witness, `monitor`, `static-read`, `shared-vs-copied` (refused), and `CTOR_EARLY_STORE, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M12-T10a, sets before the gate").

**C2-T1w (reviewer, 2026-11-21): 6.1's new row.** fixture-format.md 6.1 gained `FIXPOINT_BLOCK` (evidence `none`, a cautious rule: a method with a function in a `mutual` block above the model-size bound, `docs/ownership.md` section 7) on C2-T1w. `tools/results.py`'s `TABLE` is a copy of 6.1 and gained that one row; before, it gave `?` for `FIXPOINT_BLOCK`, so it refused a bare `FIXPOINT_BLOCK` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (23 rows) and deciding `FIXPOINT_BLOCK`, `FIXPOINT_BLOCK:<detail>` and `FIXPOINT_BLOCK, UNKNOWN_EXTERNAL` with `none` (taken), with a witness, `monitor`, `static-write`, `static-read`, `shared-vs-copied` (refused), and `FIXPOINT_BLOCK, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code yet (C2-T1x's fixtures will), so the set's output did not move; it passed alone on the branch before and after (`tests/fixtures/review/M5-T1a/README.md`, "C2-T1w, the set at the gate").
