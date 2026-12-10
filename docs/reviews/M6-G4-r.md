status: approved
The state carried from M6-G4 (decision "M6-G4-merge", items 4 and 7): round 1 on the code was M6-G4's, rejected on F1, in `docs/reviews/M6-G4.md`, carried here byte for byte. Round 2 below rejected on F1 and F2; repair `ac2f315e3` answers both. R5 runs again before round 3, the last (PLAN §11.8). Round 3 below: rejected (three rounds) on F3, round 2's F1 not closed in full; R5 again had stopped at its ancestor check, and `main` is now merged (`a39960ce9`).
The person allowed a fourth round for F3 (to the operator, 2026-10-21 about 09:25 -0700: "4th round for both", this task and M6-S1-f2). The request for that limited round is appended below; every earlier round is retained. Round 4 below: approved, no finding; F3 is closed.
Diff range: `main...M6-G4-r`.
Implements: `docs/notes/m6-g4.md` (DF1 to DF7, DP1 to DP5; DF8 read as TB, its paragraph "At the merge"), `plan/M6-tasks.md`, "M6-G4" and "M6-G4 · merged by replay", decision "M6-G4-merge". TB itself (`docs/ownership.md` section 1, `MethodAnalysis.checkPathLimit`) is `main`'s, from M6-T4b-f1, and not in this diff.

# Review of M6-G4-r: M6-G4 replayed by role onto `main`

## The record carried from M6-G4

`docs/reviews/M6-G4.md` is carried byte for byte: its blob equals branch M6-G4's at `001bf3092`. It holds:
- step 0: round 1 rejected (`ed55b8bf`), round 2 rejected (`1dd96cf3`), round 3 approved (`c22db457`; DF8, the array paths bounded by D);
- the reviewer's step on the review sets (the note's step 6, the plan's step 5; `c5621640e`): no finding, 103 of 103 sets ok;
- round 1 on the code (`93755762a`), rejected on F1: DF2's own refusals inside the unit surfaced as internal errors (F4). The builder's
  repair is `4c3a35f1c`, and R1 carried it;
- the builder's round-2 request, then two reviewer waits for the gate. The second (`001bf3092`) moved round 2 to this branch, as R6.

The rounds count on. Round 1 was M6-G4's, round 2 (R6) is next, and round 3 is the last.

## R4: the reviewer's port (reviewer, 2026-10-21)

**What this step is.** The plan's R4: the reviewer's 29 files of M6-G4 carried onto `main`. Each conflict is resolved with both sides'
checks kept and none loosened. `review/M3-T18`'s pins are transcribed from R3 (b)'s record. `review/M6-G4`'s P4 and P5 are read with TB
in DF8's place. Every review set runs once, alone; `--prove-reads` runs on the changed sets; step 5's deep sets are read again. This
step judges no product change: that is R6's.

**The property.** Each review set checks on `main` what it checked on both sides: `main`'s checks (M6-T1e's re-pins, M6-G3's stop
kind, M6-T4b-f1's re-pins) and M6-G4's (step 5's document readings, round 1's set). No check is loosened, and every set passes on this
tree. `review/M6-G4` still shows that a planted checker whose array paths grow past the bound ends with no manifest, and that the same
checker without the bound does not end.

**Lane and load.** The container was on lane T's cores, not L2 as the brief says: `cpuset.cpus.effective` read `0,2,4,6`, nproc 4,
`memory.max` 7516192768. The host's 1-minute load from other lanes was 2.2 to 15.2 over the step (sampled at each run's start and end). Nothing else of mine ran beside the
sweep or the deep run.

**First check, item (m).** `git merge-base --is-ancestor main HEAD` exited 1: `main` was `068797b70`, the head `168a11121`.
`git merge-tree --write-tree --name-only --no-messages HEAD main` named no file (exit 0, tree `e92ab4256`). So, by item (m), I merged
`main` first: `39109e35a`, a clean merge whose tree is merge-tree's `e92ab4256`. It brings M6-T3a-f2 and M6-S1-f5-defer. Of code and
fixtures it moves only `frontend/fixture`'s `ReasonCodes` (6.1's new `OBJECT_METHOD` row) and its test. Nothing under `frontend/own`,
`frontend/ir`, `mutation/` or the fixtures and goldens moves, and no fixture header names `OBJECT_METHOD`. It also changes five review
sets (`C1-S4`, `M3-T6`, `M5-T1a`, `M6-F1`, `M6-F4`: 6.1's row copied into their tables), which ran below.

The union files merged with both blocks whole. In `docs/runs/M6.md` both sides insert after the same line: M6-G4's 5-line block, then
M6-T3a-f2's 224 lines, each contiguous, with the line count `main`'s plus this branch's. In `STATUS.md` and `docs/decisions.md` they
insert at different places.

**The port.** `git diff --binary afb69cb3e M6-G4 -- tests/fixtures/review docs/reviews/M6-G4.md | git apply --3way` exited 1 with
seven files unmerged, not the plan's six. The seventh, `review/M3-T6`'s `tools/results.py`, conflicts with the line that M6-T3a-f2 added,
which arrived in the merge above. The other 22 files applied: ten new, 12 clean.

### The seven unmerged files, each resolution

In each file both sides only add: `main`'s M6-G3 stop-fixture rule or M6-T1e paragraph, and M6-G4's document-fixture rule or paragraph.
Each is resolved as `main`'s text plus M6-G4's, and no line of either side is lost.
- **`M3-T18/expected/check-patches.tsv`.** `main`'s header paragraphs (M5-T2-f1's ten lines out, M6-G3's seven out) come first. Then
  M6-G4's paragraph, then a new paragraph recording this transcription (below). The pins are `main`'s three remaining lines minus the
  two statics lines: `lift-cf2-name-only` (harness error), `lift-jdk-link-interface-methodref` and
  `own-jdk-arraycopy-unequal-paths-accepted` (`not applicable`). Taking a `not applicable` pin out tightens the check: the entry must now
  print `changed <n>` with n > 0.
- **`M3-T6/tools/results.py`.** Both counters stay, `missing = stop_pairs = 0` and `documents, doc_line = 0, None`. Both summaries stay:
  the `document fixtures:` line, then `main`'s `results:` line with its stop pairs. The auto-merged parts keep both rules: the
  document-result check before the source lookup, M6-G3's stale stop result after it, and the listing loop skipping `is_document` and
  then the stops. `TABLE` keeps M6-T3a-f2's `OBJECT_METHOD` row.
- **`M3-T6/run.sh`.** The header gets M6-G3's paragraph, then M6-G4's. The body gets check 1b (M6-G3's plant: a result moved to a stop
  fixture's path, exactly two failures), then M6-G4's document check. 1b's `results.py` call runs the document rule too (it has the
  listing), and its "exactly two failures" holds, since no document has a result file.
- **The READMEs of `M3-T3c`, `M3-T4a`, `M3-T6` and `M5-F3a`.** `main`'s paragraph (M6-T1e's step, or M6-T3a-f2's 6.1 row), a blank
  line, then M6-G4's section.

### What else changed, adapting to `main`

- **Section 14 is section 15 on `main`.** `main`'s `docs/fixture-format.md` has M6-G3's stop fixtures at section 14 and the document
  fixtures at section 15 (R1's port; R2 renumbered `CATALOG.md` and `catalog.toml` the same way). M6-G4's lines in the sets cited
  section 14 for documents in 47 places over 17 files: messages, comments and READMEs. I renumbered those that M6-G4 added, and never
  M6-G3's stop citations. Where a check greps a message, its producer and the grep changed together (`Manifests3c` and `M3-T3c/run.sh`;
  `results.py`'s two document plants). Apart from the conflicts, the R4 note and `review/M6-G4`, every staged file equals
  `git merge-tree --write-tree main M6-G4`'s blob (`b1ed1b88e`) once that blob's "section 14" is read as 15. Ten equal it as they stand,
  `docs/reviews/M6-G4.md` among them.
- **`review/M3-T18`'s pins, transcribed from R3 (b).** R3 (b)'s `--check-patches` line on M6-G4-r (`docs/runs/M6.md`, "M6-G4-r — R3 (b)",
  1, at `4b4124db`, which holds `main`'s 21 changed patches) prints the following, and the full lines are in triage's
  `build/m6-g4-r-patches.txt`:
  - `own-statics-array-write-allowed`: `applies, compiles, changed 6`;
  - `own-statics-array-write-local-alias-missed`: `changed 2`;
  - `own-jdk-arraycopy-unequal-paths-accepted`: `changed 0 (no fixture part is changed)`;
  - every other own and ir entry: `changed <n>` with n > 0. Three of them carry an F2 note, `(<k> ended by another component: ...)`,
    which `checkpatches.py` admits (O1 of step 5).

  So the two statics pins go and the arraycopy pin stays. The lift pins are `main`'s: R3 (b) ran `--targets own,ir`. The merge since
  `4b4124db` moves no patch and nothing under `frontend/own` or `frontend/ir`. The README gets a paragraph saying so, with the
  pin count on `main` (3, where M6-G4's text says 10).
- **`review/M6-G4`'s P4 and P5, read with TB in DF8's place.** TB's message keeps "array path" for a path of index steps:
  `document.S#loop()V: the array path S(document.T#R:[[I)[k][k][k] has 3 steps, more than L = 2 (the limit on paths) (docs/ownership.md
  section 1, "Limits"): no manifest`. On `probes/selfmove.json` L is 2, DF8's D: the locals are `[[I`, `[I` and `I`, and there is no
  class type.

  The plan's reading did not hold as written. With TB's message in place of DF8's, P4 failed: the catalog's
  `own-statics-store-into-owned-tree-allowed` alone, on `main`'s checker, ends at exit 0 with a manifest,
  `REJECTED STATIC_ARRAY_WRITE@12`. That is the entry's bug: the control gives `ALIAS_STORE@12 STATIC_ARRAY_WRITE@12`. P5 (TB's call
  removed) ended the same way. The cause is TJ2 (`tj2`, around `rewriteMove` in `move`, M6-T4b-f1). It leaves out each tail of a
  rewritten path that the slot's type does not give, so the loop's paths stay within the types' levels and never meet the bound
  (O1 below). To keep what P4 and P5 check, I measured three plants:

  | plant | `MethodAnalysis` | `check` on `probes/selfmove.json` (`ulimit -t`) |
  |---|---|---|
  | P4a `p4a-selfmove` | the catalog patch (P4 until now) | exit 0, `REJECTED STATIC_ARRAY_WRITE@12` (pinned: `expected/selfmove-p4a.txt`) |
  | P4 `p4-selfmove-no-tj2` | the patch, and `move` returns `rewriteMove(...)` without `tj2(...)`: the move as at round 1's F1 | exit 2, no manifest, TB's message above |
  | P5 `p5-selfmove-no-tj2-no-tb` (`--deep`) | P4, and TB's `checkPathLimit(st);` at the dispatcher removed | killed by the 6 CPU s limit (exit 137) |

  Check 4 asks the control (`expected/selfmove.txt`, unchanged), P4a's pin, and P4's exit 2, absent manifest and TB's message, with
  the path's form, the limit 2, section 1's "Limits" and "no manifest". `--deep` 5 asks P5 to be still running at 6 CPU s. Nothing that
  P4 and P5 checked is dropped. P4a is new, so the catalog patch alone stays judged on this document. `tools/plants.py`'s `patch-text`
  kind now takes a list of exact texts, each of which must occur once. Run alone: `run.sh --deep`, exit 0, 18 s wall.

### Every review set's `run.sh`, once, alone

All 114 sets with a `run.sh`, in name order, each as the gate runs it (`bash <set>/run.sh .` from the root), one at a time, with nothing
else of mine running. This was after the merge, the port and the edits above, and after the warm-up had built the install. 08:15:31 to
08:34:17 UTC. **114 exit 0, none other.** In total 1,120.4 s wall and 1,491.2 CPU s (the children's user and system time, by bash's
`times`; wall from consecutive end times). The highest is `M6-T4b` at 44.9 CPU s, under a set's 60 CPU s cap. The changed sets, the
merge's five and the timed sets:

| set | exit | wall s | CPU s | load (1 min) |
|---|---:|---:|---:|---:|
| M3-T18 | 0 | 0.2 | 0.2 | 9.31 |
| M3-T3c | 0 | 9.9 | 15.2 | 9.12 |
| M3-T4a | 0 | 18.7 | 23.4 | 9.63 |
| M3-T6 | 0 | 14.4 | 21.5 | 9.43 |
| M4-T2a | 0 | 7.8 | 9.1 | 8.92 |
| M5-F3a | 0 | 8.4 | 12.6 | 10.41 |
| M6-G4 | 0 | 11.8 | 15.4 | 3.43 |
| C1-S4 | 0 | 5.1 | 7.3 | 8.53 |
| M5-T1a | 0 | 6.9 | 8.7 | 4.39 |
| M6-F1 | 0 | 6.3 | 12.3 | 3.13 |
| M6-F4 | 0 | 10.9 | 17.1 | 3.39 |
| M1-T4b (timed) | 0 | 13.2 | 15.4 | 14.54 |
| M3-T2 (timed) | 0 | 4.2 | 4.2 | 9.70 |
| M5-T10b (timed) | 0 | 51.6 | 22.4 | 5.93 |
| M5-cpubudget (timed) | 0 | 43.9 | 24.1 | 4.40 |

What the changed checks print:
- `M3-T6`: 1b moves `ArrStoreNarrow`'s result to `StopCf1CalledClass.asm` and gets exactly its missing pair and the stale stop result.
  The document line reads `8 listed ..., 0 with a result file or another listing; 2 of 2 plants reported`. The results line reads 1,956
  files, 12,428 methods, 0 failures.
- `M3-T3c`: 1,964 manifests, 8 of them documents with their `.ir` and no Lean golden. The headers are 1,964 documents with 0 failures,
  and the Lean-at-document and document-flip plants are each reported.
- `M3-T4a`: "document goldens 8, with a Lean package 0", and the planted package is seen.
- `M4-T2a`: 0 failures, and both document plants are reported.
- `M3-T18`: 103 patches parsed. `checkpatches --self-test` reads 3 pins (2 not applicable, 1 harness error) and catches 23 of 23 plants.
- `M6-G4`: check 1 is green (P1 and P2 `manifest-failed`, evidence closes `fail`), and so is check 4 as above.

**`--prove-reads`.** `scripts/gate.sh --prove-reads M3-T18 M3-T3c M3-T4a M3-T6 M4-T2a M5-F3a M6-G4 C1-S4 M5-T1a M6-F1 M6-F4`: exit 0,
119 s. Each set "passes with only what it declares". As at step 5, the `cli loaded` cut/whole comparison of `M3-T3c` and `M4-T2a` waits
for a gate's stored trace ("no stored trace"), which is R5's.

### The deep sets of step 5, read again

Step 5 read the deep judges on one scratch `bin/achates mutate --check-patches --with-waiting --keep --only <38 entries>`. That is the
union of `review/M3-T18`'s four, `review/M4-F4`'s 13 and `review/M5-F3a`'s 21, launched as the sets launch it, with a new empty store and
the scratch outside the checkout. Then `tools/dumps.py`, `dumps4.py`, `dumps5.py` and `sawplants5.py` ran on the kept dumps through the
`jp/` view. I ran the same again on this tree (`build/rv-g4r/deep.sh`), and added `review/M3-T18`'s `checkpatches.py --only` over the 38
lines. 08:36:42 to 08:46:09 UTC, alone; 1-minute load 10.2 at the start and 8.4 at the end. The scratch (9.7 GB) was removed afterwards.
- `mutate`: exit 0, one snapshot line on standard error. All 38 entries print `applies, compiles, changed <n>` with n > 0, among them
  the lift entries at 677 and 491.
- `checkpatches.py --only`: 38 of 38 printed, 0 fail the check, 0 failures.
- `dumps.py` (`M3-T18`): 0 failures.
  - The lift judges: 677 changed = 677 parts with a `check.index`, each a V-IDX-1 error. 491 changed = 491 with an element store
    (470 V-IDX-1, 21 valid with fewer `check.index`). The 8 document parts are left as they were by both.
  - The own judge: 9,941 control methods. The flips are 14 and 12 methods, as at step 5. 64 methods have a field's `ALIAS_STORE`
    alone, and 8 have the `ALIAS_STORE` of a value rooted at S(F), kept by both mutants.
- `dumps4.py` (`M4-F4`): 0 failures, 13 entries ok, the same 2 `caught_by` notes.
- `dumps5.py` (`M5-F3a`): 0 failures, with `own-off-ambiguous-path-merge`'s and `-maybe-null-use`'s controls checked and 9 `caught_by`
  notes.
- `sawplants5.py`: K1, K2, K3 and its 9 plants, 0 failures. W8 and W9 are caught on `DocStaticJoin`'s gained `STATIC_ARRAY_WRITE`.

So step 5's deep readings hold on `main` with the replay. No set's whole `--deep` was run: the plan leaves that to the affected deep
(R5).

### Observations (no finding)

- **O1 (for the architect, and for R6).** Decision "M6-G4-merge", item 2, says that round 2 reads TB as DF8 on the document fixtures,
  "which DF5's item 4 and `review/M6-G4`'s P4 rest on". On `main`, the catalog's self-move patch does not reach TB on P4's document:
  TJ2 ends the loop first, by its own typing of the moved path. TB is reached once TJ2 is taken out of the plant (P4 now). So on the
  documents TB is the second guard behind TJ2, and the set now shows both: P4a, TJ2's end with the entry's bug, and P4 and P5, TB's
  end and the loop without it. Whether DF5 item 4's sentence should name TJ2 is the architect's to read. Nothing in the texts is wrong
  for it: section 1's "Limits" state TB as a bound, not as the only end.
- **O2 (for triage and the operator).** R3 (b)'s line says "Item (m): `main` is an ancestor of HEAD (`4b4124dba`)". `main`'s reflog has
  it at `a025322ed` from 04:17:24 UTC and at `068797b70` from 05:29:02 UTC, both before R3 (b)'s run (07:36 to 08:01). So R3 (b) ran
  without M6-T3a-f2 and M6-S1-f5-defer. I merged them here by item (m), and of what R3's lines read they move nothing: no patch, no
  file of `frontend/own` or `frontend/ir`, no fixture or golden. The only code moved is the fixture module's 6.1 row, which no header
  names. So the transcribed pins hold on this tree, and R5's affected deep reads the goldens again. The operator's hold should have run
  before those two merges: `git merge-tree --write-tree --name-only --no-messages M6-G4-r <task>` names no file for either of them.
- **O3.** The port leaves seven unmerged files, not the six that the plan measured on `a7e4893f5`. The seventh is `M3-T6`'s
  `tools/results.py`, from M6-T3a-f2. Its resolution is above, and `M3-T6` passes alone and under `--prove-reads`.

**Not changed:** any product file, fixture, golden, catalog, budget or limit; `docs/reviews/M6-G4.md`; any set that the port does not
touch.

**Record and probes.** The scripts and logs (not committed) are in `build/rv-g4r/`: `sweep.sh` and `s1/` (the 114 logs and
`table-wall.tsv`), `prove-reads.txt`, `deep.sh` and `deep1/`, and the plant probes `p/{cat,tj2,tj2-notb}`.

**Next.** R5: the affected deep on lane T at 12 GB, which is also the gate (`DEEP_GENERATOR=later AFFECTED=1 make deep`). If it is green,
this file's first line becomes `status: requested (round 2)` with what R6 reads. Then R6, round 2 on the code, on `main...M6-G4-r`.

## R5: the affected deep (triage, 2026-10-21)

Status line set to `requested (round 2)`. R5 is green: `DEEP_GENERATOR=later AFFECTED=1 make deep`, once, on `f7fbc49f3` with `main` `068797b70` an ancestor, exit 0, `total ok` (wall 1502.5 s, judged CPU 4412.5, factor 1.06), no red row, the generator row not run. The record is `docs/runs/M6.md`, "M6-G4-r — R5", with `docs/runs/M6-G4-r.log` and `docs/runs/M6-G4-r-load.txt`.

**What R6 reads** (plan/M6-tasks.md, R6), on `main...M6-G4-r`:
- F1's repair (`4c3a35f1c`, carried by R1) against round 1's F1 and `review/M6-G4`;
- the replay's adaptations: R1's resolutions against DF1 to DF7 and the shared kind, DF6's table at the new base, R2's headers derived again, R3's moved goldens (8 `.ir.json` and 8 `.manifest.json` of the document fixtures) and R4's resolutions and pins;
- TB as DF8 on the document fixtures;
- each commit holds one role's paths, and each clean port equals `merge-tree`'s blob;
- from R5: golden IR 1964 equal, determinism identical in two runs, evidence 12,499 methods pass, differential 14,340 pass with 0 mismatches, `deepTest` 88 passing tests, the affected differential 4221 pass; the extraction rows' extra CPU is the memo miss the note's section 4 names.

It writes "Round 2 on the code" here, with the first line `status: approved` or `status: rejected (round 2)`.

## Round 2 on the code (reviewer, 2026-10-21): rejected

**Under review.** `main...M6-G4-r` at `2f59c0b02` (R5's request), as `plan/M6-tasks.md`, "M6-G4 · merged by replay", R6 asks: F1's repair
against round 1's F1 and `review/M6-G4`; the replay's adaptations (R1's resolutions against DF1 to DF7 and the shared kind, DF6's table at
this base, R2's headers, R3's goldens, R4's resolutions and pins); TB as DF8 on the document fixtures (DF5, item 4); one role's paths per
commit, and each clean port equal to `merge-tree`'s blob. Read with the M6-G4 note (DF1 to DF8, section 11, "At the merge"), decision
"M6-G4-merge", `docs/fixture-format.md` sections 3, 8, 14 and 15, `docs/ownership.md` section 1 ("Limits"), and round 1 on the code
(`docs/reviews/M6-G4.md`). First checks: `main` `068797b70` is an ancestor of the head and is the merge base; R5's record is green and
the first line was `status: requested (round 2)`. The container was on cores 16 to 19 (`cpuset.cpus.effective`; nproc 4, `memory.max`
7516192768), not lane L2 as the brief says; the 1-minute load from other lanes was 16.9 to 23.2. The warm-up
(`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) ran first in the foreground: exit 0, 5 s, up to date. No gate, store or
`mutate`: R5's affected deep is this tree's gate, and the new set is red on it by design.

**The property.** A document fixture's document is read by DF2's reader, `DocumentInput.read`, only in the build and inside the
extraction unit. Under any planted component, every refusal of that reader inside the unit is a decided failure of the unit:
`manifest-failed` for DF2 (a) to (d) and (f), `document-mismatch` for (e), never an internal error (round 1's F1; DF5 item 2, "whatever
reader refuses: the build's, or a planted one"; fixture-format 15, "A document refusal or checker limit is `manifest-failed`"). At the
build each refusal is a build error. On a document of DF2, TB is DF8: a planted checker whose array paths grow past L = D ends with no
manifest. The replay carries each role's files of M6-G4 onto `main` with both sides' rules kept, and the format's text points at the
document kind's own section.

### Findings

**F1 (the builder's; round 1's F1, not closed in full). DF2 (c) in `DocumentInput.read` is not total over the reader's document: a
method id or a constant holder with no class crashes the check instead of refusing, inside the unit an `internal-error` at
`achates.cli.DocumentInput`, which evidence reads as `error` (a harness error, F4).**
- *Where.* After `IrReader.read`, (c) runs `inPackage(m.id().substring(0, m.id().indexOf('#')))` for each method and
  `inPackage(c.key().className())` for each constant. On a method id that has no `#`, `substring(0, -1)` throws
  `StringIndexOutOfBoundsException`; on a null id or a null holder, a `NullPointerException`. None is a `Refusal`, so `GoldenIr.unit`'s
  `RuntimeException` arm gives `internal-error` with the innermost Achates frame `achates.cli.DocumentInput.read` (or `.inPackage`).
  `PartFailures.status` reads a frame of no trusted component as `error`, and `RunCatalog.dumpFailures` as F4.
- *By construction* (`review/M6-G4-r`, check 1). The control builds `DocStaticAlias.ir`, and its dump is the two goldens. Four planted
  IR readers, each a copy of `IrReader` first on the install's class path (round 1's P1 and P2 kind), dump that build:
  ```
  P6  (each id read without its class, document.S#f()V as f()V)
      internal-error: document: java.lang.StringIndexOutOfBoundsException at achates.cli.DocumentInput.read: Range [0, -1) out of bounds for length 12
      mutation-close	evidence	error	1	1	0	0	1
  P6b (the id's # read as .)        internal-error: ... StringIndexOutOfBoundsException at achates.cli.DocumentInput.read: Range [0, -1) ...
  P6c (each id null)                internal-error: ... NullPointerException at achates.cli.DocumentInput.read: ... "achates.ir.Ir$Method.id()" is null
  P6d (each field key's class null) internal-error: ... NullPointerException at achates.cli.DocumentInput.inPackage: ... "cls" is null
  ```
  The compiler stays `javac`, so (c) is the first check that meets each id. Fixture-format 15's (c), "Every method id's class and every
  constant holder is in package `document`", refuses each of them: an id or a holder with no class has none in that package. Beside
  them, the repair holds wherever the input has a class: round 1's P1 and P2 and the catalog's nn1 (`review/M6-G4`), a constant and
  static holder read as `other.T` (P7) or with no package (P6e), and two methods read as one name (P8, DF2 (f)) all give
  `manifest-failed`.
- *Reach.* As at round 1: no catalog entry reaches it (the six `ir` patches touch `IrReader`'s long constants, switch keys and
  `final`, the validator's nn1 and div1, and the writer's switch keys; none changes an id or a holder). It is DF5's named class all the
  same, and the one place left where which outcome a planted reader's refusal gets depends on what the reader gave: every other consumer
  of the reader's document in the unit (`IrWriter`, `FunctionNames`, `OwnChecker`) is a trusted component, whose runtime exception
  `PartFailures` reads as `fail`.
- *Repair (the builder's).* DF2's checks in `DocumentInput.read` read the reader's document by total functions, so that (c) refuses a
  null id, an id with no `#` and a null holder with its `Refusal`, as it refuses `document.sub.X`. A plant of this class beside the
  builder's regression. In review, a copy of `DocumentInput` whose (c) refuses those three makes P6 to P6d `manifest-failed: document:
  document fixture: every class belongs to package document`, evidence closes `fail` on P6, and the control's two files are still its
  goldens. No text changes for it.

**F2 (the builder's; R1's resolution of `docs/fixture-format.md`). Two citations of the document kind still name section 14, which on
`main` is M6-G3's stop fixtures.**
- Line 42 (section 3, before the table): "`covers` is not required and is forbidden, as are `evidence`, `witness` and `bound`
  (section 14)". Line 364 (section 8): "It has no driver or witness (section 14)". On branch M6-G4 six lines cited section 14 for
  documents; R1 moved four (the root table, sections 10, 12 and 12.1) and these two stayed, though R1's note says "every document
  reference moves with the heading". A reader of section 3 or 8 (the test writer, writing headers) is sent to section 14, whose rule is
  "stop forbids verdict, reason, evidence, witness, covers, bound": a document part has `verdict` and `reason`.
- *By construction* (`review/M6-G4-r`, check 2): each line before section 14's heading that names a document fixture or part, or the
  checker documents, and cites section 14 or 15 must cite 15. Red at lines 42 and 364; green on a copy with the two read as 15.

### Filed

`tests/fixtures/review/M6-G4-r/` (no file carries the fixture marker): `run.sh [<root>]`, `reads`, `README.md`, `tools/plants.py`
(P6 to P6d, exact-text plants of `IrReader`; a text that does not occur once fails the set), `tools/probes.py` (check 3's scratch root and
normalizer), `expected/lint.txt`.
1. F1: **red on the branch** (P6 to P6d, the dump's part; P6, evidence's close: 5 FAIL lines); the control's build and dump pass.
2. F2: **red on the branch** (2 FAIL lines).
3. M6-G3's `stop` and `entry` on a `.ir` file: `stop-extension` at the `stop` line (with method parts also `stop-method`),
   `entry-without-stop` at the `entry` line, and the control lints. Passes: the two kinds share no header field, and `Fixture.kind()`
   never reads a `.ir` file as a stop (a header with errors makes no fixture).

About 25 CPU s alone (21 s wall at load 17.6); no wall-clock limit, so no `TIMED_REVIEW_SETS` line. `scripts/gate.sh --prove-reads
M6-G4-r` runs it in the declared copy with the same lines as in the checkout (it reports FAILED there because F1 and F2 are red).

### The brief's items, one by one

- **F1's repair against round 1's F1 and `review/M6-G4`.** `4c3a35f1c`, carried by R1: `DocumentInput.Refusal` (an
  `IllegalArgumentException`) for (b), (c) and a JSON tree that does not parse; `GoldenIr.unit` takes it beside `IrException` and
  `OwnException` as `manifest-failed`; `Mismatch` is `document-mismatch` in the `RuntimeException` arm, after `PipelineFailures.root`
  (a machine failure still stops the command; `JsonTree.SyntaxException` is no `IOException`); at the build both stay `document` build
  errors (`FixtureBuild` catches `IllegalArgumentException`). (f)'s refusals are `FunctionNames.of`'s `OwnException`. `review/M6-G4/run.sh
  --deep`, alone: exit 0, 31 s wall; P1 and P2 `manifest-failed` with evidence closing `fail`, P3 the same, the lint's 18 and the build's
  17 lines, and checks 4 and 5 as R4 pinned them. `--prove-reads M6-G4` passes with only what it declares. F1 above is what is left.
- **R1's resolutions against DF1 to DF7 and the shared kind.** Each of the ten conflicts is `main`'s rule beside M6-G4's: M6-G4's own
  hunks (`afb69cb3e..M6-G4`) against `main..HEAD` for `RunCatalog`, `FixtureList`, `Coverage`, `HeaderParser` and `FixtureBuild` differ
  only by `main`'s stop words (`stop-mismatch` in `PART_ERROR`, `f.stop()` in `Coverage`) and the renamed entry point. One
  classification, `Fixture.kind()` (STOP, then DOCUMENT by the `.ir` extension, else EXECUTABLE), answers `stop()`, `document()` and
  `executable()`. `lean` and `diff` extract `withoutDocuments` (stops kept, as `main`'s `extract(set, …)` kept them), and their unit loop and
  `Coverage` skip `!executable()`. The Resolver's class-file entry points refuse both kinds. `GoldenIr.extract` resolves no stop and reads
  a document's index; `unit` keeps M6-G3's `decided` with the document rules beside it. `HeaderParser` takes M6-G3's closed stop path
  first. `FixtureBuild.buildDocuments` is a name, not an overload (R1's note: `-Werror` refuses the ambiguity), and every older signature
  stays. `Compilers`' refusal (`require` at `memoized`, `classPath`, `compileClassPath` and `compile`) admits exactly `known`'s four
  compilers. Every caller in main sources passes one of them (a stop unit passes `assembler`), and `EvidenceCommand` gives a document
  `List.of()` without calling it.
- **DF6's table at this base.** My sweep of the rule's sites at `2f59c0b02` (`new Resolver(`, `GoldenIr.extract(`,
  `FixtureBuild.build`/`buildDocuments(`, `PackagePlan.plan(`, `DiffUnits.fixtures(`, every `Compilers` entry, over `frontend/*/src/main`
  and `mutation/*.java`) finds no site outside DF6's rows; `DiffUnits.generatedRanges` (line 520) reads generated sources only. The memo
  holds `DocumentInput` in `OWN_CLASSES` and `DocumentFixture` among its code anchors; `Affected.GENERATION` lists `DocumentInput.java`;
  `mutation/nests.txt` names it.
- **R2's headers.** The eight `.ir` files equal M6-G4's (merge-tree's blobs); the catalog's comment and `CATALOG.md` changed only to cite
  section 15. R2's paragraph in `CATALOG.md` records the re-derivation against `main`'s sections. No document part waits, and R5's
  evidence passes all 71 parts. I read no part again: round 1 read the 71 against sections 2 and 4 to 6. What `main` changed since the
  base (TB, TJ2, the typed junctions, the copy groups) bears on class paths, field steps and held slots. Every path of these documents is
  an array path, and `main`'s checker gives the goldens unchanged.
- **R3's goldens.** The 16 files equal M6-G4's. R3 (a) wrote none with `--update`, and R5 compares 1,964 IR goldens equal.
- **R4's resolutions and pins** (my own step). Each of the reviewer's files equals merge-tree's blob once "section 14" for documents
  reads 15, but for what R4 records: `M3-T18`'s R4 paragraph and pins, `review/M6-G4`'s P4a, P4 and P5, and the seven conflicts.
- **TB as DF8.** `checkPathLimit(st)` runs in `stmt` right after `budget.take`. It reads `State.paths()`, every group's binding paths
  and held slots, and the method's own summary shapes. `computeL` takes the levels of the parameters and locals, of each `new` class
  type and of each call's result. A DF2 document has no class `new` and no call, so L is D. The message keeps "array path" for a path
  of index steps. `review/M6-G4`'s P4 (exit 2, TB's message) and P5 (`--deep`, ended at 6 CPU s) pass. R4's O1 stands: on `main`, TJ2
  ends the catalog's self-move before TB.
- **One role's paths per commit.** `main`'s `scripts/check-role-paths.sh main`, with `main`'s `agents/paths.toml`, as `ops/merge` runs it:
  exit 0 over the eight commits that are not merges. The merge `39109e35a` is git's own: its tree is
  `git merge-tree --write-tree 168a11121 068797b70` (`e92ab4256`), so it carries no resolution.
- **Each clean port equals `merge-tree`'s blob.** `git diff --name-only afb69cb3e M6-G4` names 99 files. `git merge-tree --write-tree main
  M6-G4` (`b1ed1b88e`) conflicts in 20 of them. Of the other 79, 53 equal the blob at the head. The 26 that differ each have a stated
  reason:
  - the union files and `STATUS.md` (4): the block port, and each role's own lines;
  - builder-trusted's files that were not carried (2). `git diff main HEAD -- frontend/own docs/ownership.md` is empty, so the two
    conflicted ones are `main`'s;
  - the builder's adaptations to the shared kind (7): `withoutDocuments` and `!executable()` in `DiffUnits` and `FixturesCommand`,
    `buildDocuments` there and in two tests, the Resolver's guard naming both kinds, `CoverageTest`, and its note's R1 section;
  - the renumbering to section 15 (2): `docs/mutation.md`, and `mutation/catalog.toml` (the test writer's);
  - the reviewer's set files (11): each equal once renumbered, but for R4's additions.

### What I tried that did not break it

- Under the repair, planted readers that keep a class: the constant and static holder read as `other.T` (P7) or with no package
  (P6e), and two methods read as one name (P8, `store()V` twice). Each is `manifest-failed`, from (c) or from (f)'s `OwnException`.
- M6-G3's kind meeting a document: a `.ir` with `stop` and `entry`, with and without method parts, and with `entry` alone (check 3).
  `Fixture.kind()` checks `stop` first, but no `.ir` header with `stop` parses.
- The index: `DocumentFixture.entries` takes `Selector.DESC`, which matches every descriptor that a DF2 document can declare (scalars
  and arrays of them; no class type without a class record). An empty `methods` array is V-DOC-2 at the build (`review/M6-G4`'s
  `B11Empty`), so no empty index reaches the Resolver's `getFirst()`. `DocumentFixture.body` and `HeaderParser` end the header at the same
  line, and the header's CR rule reads header lines only.
- The memo: the document unit's key holds the copy and the index by bytes, the entries and the code identity with `DocumentInput`, and
  a mutant's planted jar changes that identity. `evidence --all` reports a document's evidence result as stale by the ordinary comparison
  (documents put no file in `files`); a selected document reports it by its own line.
- The catalog's `ir-reader-long-const-wraps-32` and `ir-writer-switch-keys-text-order` on a document reach DF2 (e) (`document-mismatch`,
  `fail`) or a changed manifest. R3 (b)'s three `internal-error` notes are emitter guards on lifted units, not on document units.

### Observations (no finding)

- **O1 (for the builder, with F1).** The crash class is `DocumentInput`'s alone: inside the unit it is the one component of no trusted
  module that reads the reader's document. A repair that makes its checks total is enough, and `GoldenIr.unit`'s arms need no change.

**Next.** Decision "M6-G4-merge", item 4: not `ops/finish`'s fix loop. The builder fixes F1 (`frontend/cli`, `DocumentInput`) and F2
(`docs/fixture-format.md`, lines 42 and 364) with its own brief, and adds a plant of F1's class beside its regression. The steps after it
run again for what the fix moves. No header, golden, pin or set should move: the fix changes no outcome on a valid document. Since
`DocumentInput` is in the memo's code identity and in `Affected.GENERATION`, the affected deep extracts the documents again. Then R5, then
round 3, the last (PLAN §11.8). `review/M6-G4-r` must go green with the repair, and nobody edits it to pass.

**Record and probes.** The scripts and logs (not committed) are in `build/rv-g4r6/`: `logs/` (the warm-up, `review/M6-G4 --deep`, the
set's runs, `--prove-reads`), `cmp.txt` (the 99 files against merge-tree's blob), the plant roots `p6a`, `p6b`, `p7-const-holder`,
`p8-name-collide`, `p6c-id-null`, `p6d-holder-null`, `p6e-holder-nopkg`, and the simulated repairs `fix` and `fix2`.

## Request for round 3 (builder, 2026-10-21)

Round 2 above is retained. Its F1 and F2 are repaired together by `ac2f315e3` (`M6: cli: repair document reader refusals`). Round 3 is
the last round under PLAN §11.8.

- **F1.** `DocumentInput.methodInPackage` now extracts a method's class without dereferencing a null id or taking a substring at a
  missing `#`, and `inPackage` refuses a null class before using it. All three cases therefore take DF2 (c)'s existing `Refusal` with
  `document fixture: every class belongs to package document`. `DocumentFixtureTest` adds a fresh-JVM copy of the real `IrReader` that
  strips the class from every method id beside the two earlier reader plants; the unchanged `DocumentInput` above it must report
  `manifest-failed` through extraction, dump and evidence.
- **F2.** The document-kind citations at `docs/fixture-format.md` lines 42 and 364 now name section 15, the document-fixture section on
  this branch, rather than section 14's stop fixtures.

The unchanged `review/M6-G4-r` set passes alone: P6, P6b, P6c and P6d each produce `manifest-failed`; P6 evidence closes `fail`; both
format citations pass; and the stop/entry-on-`.ir` control stays green. The focused `DocumentFixtureTest`, and
`:frontend:fixture:test :frontend:cli:test :frontend:coverage:test :frontend:affected:test`, pass. The required root Gradle command and
`make t0` pass. No fixture header, golden, catalog pin, review-set file, budget or limit moved.

Next is R5 again, because `DocumentInput` is in the document memo identity and `Affected.GENERATION`; then round 3, the last.

## Round 3 on the code (reviewer, 2026-10-21): rejected (three rounds)

**Under review.** The builder's request `1c9814a3f` (repair `ac2f315e3`) on `main...M6-G4-r`. Round 3 is the last (PLAN §11.8), and
it is limited to the repair of round 2's F1 and F2 and what the repair moves. Since round 2's verdict (`bed47e9dd`) the branch has
changed `DocumentInput.java`, `DocumentFixtureTest.java`, `docs/fixture-format.md` (two lines), this file, `STATUS.md`, and
`docs/runs/M6-G4-r.log`. No fixture, golden, header, pin, catalog entry, review set, `frontend/own` or `frontend/ir` file moved. So R1's
to R4's adaptations, DF6's table, R2's headers, R3's goldens and TB as DF8 are as round 2 read them, and are not read again.

**R5 again did not run, and why.** `docs/runs/M6-G4-r.log` (`493d957fe`) holds the operator's line's first checks only: after the
cgroup lines it prints `git rev-parse HEAD main` (`1c9814a3f`, `32b473402`) and nothing more. The next check in the line is
`git merge-base --is-ancestor main HEAD`, and it failed: `main` had moved to `32b473402` (M6-T2h and M6-G7 merged, 36 commits), so
`checks ok` never printed and `make deep` never started. So by item (m), this step's first check: `git merge-tree --write-tree
--name-only --no-messages HEAD main` named no file (exit 0, tree `6b261ceac`). I merged `main` first: `a39960ce9`, a clean merge whose
tree is merge-tree's. Of what the branch changed, `main`'s 36 commits touch only `STATUS.md` and `docs/runs/M6.md`, the union files,
which merged with both sides whole. Of code they move `frontend/cli`'s `Scanner.java`, scan tests, and `mutation/NativeTraceProbe.java`,
and of review sets `C1-S5-f1`, `M6-G7` and `M6-T2h`; none is a set or a file that the replay changed. The verdict below does not depend
on R5: a filed fixture is red on the branch, and no deep result changes that. If the person allows a fourth round, the operator's line
now passes its ancestor check unless `main` moves again.

**Lane and load.** Cores 16 to 19 (`cpuset.cpus.effective`; nproc 4, `memory.max` 7516192768), not lane L2. The 1-minute load from
other lanes was 1.6 to 8.6. The warm-up (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) ran on the request: exit 0,
4 s. It ran again after the merge, which moved `frontend/cli`: exit 0, 288 s. Every run below is on the merged head's install.

**The property** (round 2's, unchanged). A document fixture's document is read by DF2's reader, `DocumentInput.read`, only in the build
and inside the extraction unit. Under any planted component, every refusal of that reader is decided. Inside the unit it is
`manifest-failed` for DF2 (a) to (d) and (f), and `document-mismatch` for (e), never an internal error (round 1's F1; DF5 item 2,
"whatever reader refuses"; fixture-format 15). At the build it is a `document` build error.

### Findings

**F3 (the builder's; round 2's F1, not closed in full). DF2 in `DocumentInput.read` still dereferences the reader's document unguarded
in two places: a constant with no key, and no document at all. Each crashes instead of refusing: inside the unit as an
`internal-error` at `achates.cli.DocumentInput.read`, which evidence reads as `error` (F4), and at the build as an uncaught
`NullPointerException`.**
- *Where.* The repair guards a null id, an id with no `#` and a null FieldKey class (`methodInPackage`, `inPackage`'s `cls == null`).
  Line 50, `for (Ir.Constant c : doc.constants()) inPackage(c.key().className());`, still calls `className()` on `c.key()`.
  `Ir.ScalarConstant` and `Ir.ArrayConstant` admit a null key (their records do not check it). Line 46, `for (Ir.Method m :
  doc.methods())`, still dereferences `doc`, the value `IrReader.read` returned. Both run before (e) and (f), whose consumers
  (`FunctionNames`, `IrWriter`) are trusted components. So these are the two places left where the class of failure depends on what
  the reader gave.
- *By construction* (`review/M6-G4-r`, check 4). Three planted readers, each a copy of `IrReader` first on the install's class path, as
  P6 to P6d:
  ```
  P9   (each array constant's key null; DocStaticAlias)
       internal-error: document: java.lang.NullPointerException at achates.cli.DocumentInput.read: Cannot invoke
       "achates.ir.Ir$FieldKey.className()" because the return value of "achates.ir.Ir$Constant.key()" is null
  P9s  (each scalar constant's key null; DocStaticTypes, the documents' only two scalar constants)   the same
  P10  (IrReader.read returns null; DocStaticAlias)
       internal-error: document: java.lang.NullPointerException at achates.cli.DocumentInput.read: ... because "doc" is null
       mutation-close	evidence	error	1	1	0	0	1
       fixtures build: java.lang.NullPointerException ... at achates.cli.DocumentInput.read(DocumentInput.java:46); exit 1, no build error line
  ```
  A constant with no key has no holder, so DF2 (c), "every constant holder is in package `document`", refuses it, as it refused P6d's
  holder with no class. With no document, no check of DF2 has anything to accept.
- *Reach.* As at rounds 1 and 2, no catalog entry reaches it: no `ir` patch nulls a key or the document. P10 is the usual
  `return null` mutant, though, and the asymmetry is concrete. On `tests/fixtures/java/spec/Arith.java` the same P10 reader ends inside
  `achates.own.OwnChecker.run` ("`doc` is null"), a trusted frame, and evidence closes `fail`. On a document unit it ends in
  `achates.cli`. `RunCatalog.dumpFailures` (line 2361) and `suiteProblem` read an `internal-error` whose frame is in no trusted component
  as F4 and return at once. So by that code an entry carrying this mutant would be a harness error, though every lifted fixture catches
  it. At the build, `RunCatalog.buildFixtures` builds once with the checkout's CLI and the mutants read `--built`, so a catalog run does
  not meet the build-side crash. It is the property's second half all the same.
- *Repair (the builder's).* Guard the two dereferences, so that DF2's checks are total over what the reader returns: refuse a null
  document, and read a null key as no holder. A scratch copy of `DocumentInput` with `if (doc == null) refuse(...)` after the read, and
  `inPackage(c.key() == null ? null : c.key().className())`, put first on the class path, gives these results:
  - P9, P9s and P10 each give `manifest-failed: document: document fixture: every class belongs to package document`, and evidence
    closes `fail` on each;
  - the build with P10 reports `DocStaticAlias.ir:1: document: ...` with `1 error(s)`;
  - the controls' dumps of `DocStaticAlias` and `DocStaticTypes` are still their goldens.

  Round 2's text asked for "total functions" over the reader's document. Its list (a null id, an id with no `#`, a null holder) gave
  examples and did not bound the repair. The regression that `ac2f315e3` adds plants P6's kind only.

### Filed

`tests/fixtures/review/M6-G4-r/`, check 4, new: `tools/plants.py` P9, P9s and P10 (exact texts; a text that does not occur once fails
the set), `run.sh` check 4, `reads` (`DocStaticTypes.ir`), and `README.md`. No file carries the fixture marker. **Red on the branch:**
5 FAIL lines (P9, P9s and P10 dump parts; P10 evidence; P10 build). Checks 1 to 3 pass. The set takes about 42 CPU s alone (37 s wall
at load 5.6 to 6.3). It has no wall-clock limit, so it needs no `TIMED_REVIEW_SETS` line. `scripts/gate.sh --prove-reads M6-G4-r`
gives the same lines in the declared copy as in the checkout: FAILED only at check 4.

### The brief's items, one by one

- **Round 2's F1 against its repair.** P6, P6b, P6c and P6d each give `manifest-failed` (check 1, green), and evidence closes `fail` on
  P6. F3 above is what is left of the class.
- **Round 2's F2.** Closed. Lines 42 and 364 cite section 15 (check 2, green). Every other "section 14" in `docs/fixture-format.md`,
  `docs/mutation.md`, `docs/testing.md` and `tests/fixtures/CATALOG.md` is about stop fixtures.
- **Round 1's F1 and `review/M6-G4`.** `review/M6-G4/run.sh --deep` alone on the merged head: exit 0, 27 s wall, 32 CPU s. P1, P2 and P3
  give `manifest-failed` with evidence closing `fail`, the lint's 18 and the build's 17 lines, and P4a, P4 (TB's message, exit 2) and P5
  (still running at 6 CPU s). `--prove-reads M6-G4` passes with only what it declares.
- **The replay's adaptations and TB as DF8.** Not moved since round 2 (above). Round 2's reading stands, and check 3 and P4/P5 still pass.
- **One role's paths per commit.** `scripts/check-role-paths.sh main`: exit 0 over the 12 commits that are not merges (`ac2f315e3` and
  `1c9814a3f` are the builder's, `493d957fe` triage's). The two merges, `39109e35a` and `a39960ce9`, are git's own, each with
  merge-tree's tree.
- **Each clean port equals `merge-tree`'s blob.** No port file moved since round 2's comparison (`build/rv-g4r6/cmp.txt`), except
  `docs/fixture-format.md`'s two citations. Those are F2's repair, inside the stated reason "the renumbering to section 15".

### What I tried that did not break it

- A method id whose class is `document.` (empty simple name; P11): (c) passes it, and (f) refuses it (`FunctionNames.of`, "an empty
  name"), `manifest-failed`. A constant holder `document.` (P11b): (c) passes it, and (e) ends it as `document-mismatch`. Both are
  decided, and evidence closes `fail`.
- Every other dereference before (e): a method's compiler (null compares unequal to `javac`, a refusal), the lists' elements
  (`Ir.Document` copies the lists with `List.copyOf`: a reader that adds a null method, P12, ends at `achates.ir.Ir$Document.<init>`,
  a trusted frame, and evidence closes `fail`), and `FunctionNames.of` and `IrWriter.write`, both trusted. After (e) the document's JSON value is the source's, so `GoldenIr.documentWork` and `Outcome.made`
  read nothing that the reader alone decided.

### Observations (no finding)

- **O1 (for triage).** `493d957fe` overwrote `docs/runs/M6-G4-r.log`, which R5's green record in `docs/runs/M6.md` cites, with the
  stopped line's 7-line header. The first run's full log is in `2f59c0b02`. The stop's cause is the ancestor check (above), not a deep
  that left only a header.

**Next.** PLAN §11.8: three rounds without agreement, so the change is rejected and the current version (`main`) stays. `STATUS.md`
records the disagreement. A fourth round is the person's to allow, as at M6-T2d and C1-N1. If it is allowed, the builder guards the two
dereferences (F3) and plants P10's kind beside its regression, R5 runs again (the head now has `main`), and round 4 reruns
`review/M6-G4-r` (it must go green, unedited) and `review/M6-G4 --deep`.

**Record and probes.** The scripts and logs (not committed) are in `build/rv-g4r7/`: `logs/` (both warm-ups, the set before and after
check 4, `review/M6-G4 --deep`, both `--prove-reads`, the role check), `p9.sh` with `tools/plant9.py` (P9, P9s, P10, P11, P11b, P12), the
scratch repair `fix3`, and the lifted contrast `p10lift1`.

## Request for round 4 (builder, 2026-10-21)

The person allowed this round under PLAN §11.8, to the operator on 2026-10-21 about 09:25 -0700: **"4th round for both"** (this task
and M6-S1-f2). Round 4 is limited to round 3's F3 and what its repair moves. Rounds 1 to 3 above stay as the record.

F3 is repaired by `33346bccf` (`M6: cli: refuse incomplete document reader results`). `DocumentInput.read` now refuses a null document
immediately after the reader returns, and treats a null constant key as a missing holder before DF2 (c)'s package check. Both take the
existing `Refusal`, `document fixture: every class belongs to package document`; neither reaches an internal error. The module regression
adds P10's usual `return null` reader beside the earlier fresh-JVM plants. The repair moves only `DocumentInput.java` and its
`DocumentFixtureTest.java`; it moves no fixture header, golden, catalog pin, review-set file, budget, limit or build file.

The unchanged `review/M6-G4-r` set passes alone. P9 and P9s (array and scalar constants with null keys) and P10 (a null document) each
produce `manifest-failed`; P10 evidence closes `fail`, and its build reports the fixture's `document` build error. The controls'
`DocStaticAlias` and `DocStaticTypes` dumps still equal their goldens. The focused `DocumentFixtureTest` and
`:frontend:fixture:test :frontend:cli:test :frontend:coverage:test :frontend:affected:test` pass. The required root Gradle command and
both the explicit and hook T0 pass. No gate runs on this lane.

Next: merge `main` first if it has moved, then R5 again, then round 4 limited to F3 and these two moved CLI files.

## Round 4 on the code (reviewer, 2026-10-21, lane S2, cores 16-19, on `4d2d5d90d`): waits for R5 for round 4; no verdict

The brief's first check fails, so this round stops here. The first line stays `status: requested`, and rounds 1 to 3 and the
round-4 request above are kept. Nothing was attacked: F3's repair `33346bccf` was not read against its statement, `review/M6-G4-r`
was not run, and no fixture was filed. `tests/fixtures/review/M6-G4-r/` has not changed since round 3 (`git diff b4f133d1a..HEAD` on it
is empty). This is not a round. The round that reads F3's repair is still round 4, the one the person allowed.

- **The request is committed.** `2b7552c30` comes after the repair `33346bccf`, with first line `status: requested`.
- **R5 for round 4 is not recorded green.** Triage's last line (`4d2d5d90d`, under "Needs a human") says R5 stopped at its checks.
  `docs/runs/M6-G4-r.log` is still the 7-line header from `493d957fe`. It has no `checks ok`, no step, no `total` and no `line exit=`.
  `docs/runs/M6.md` has no round-4 row after "M6-G4-r — R5", which is the first run's, on `f7fbc49f3`.
- **Item (m) still holds R5.** `git merge-base --is-ancestor main HEAD` gives 1 (`main` is `de463bcd1`, M6-T3b's merge; the merge
  base is `32b473402`; 189 commits and 797 files). `git merge-tree --write-tree --name-only --no-messages HEAD main` exits 1 and names
  one file, `tests/fixtures/review/M4-T2a/README.md`. Since that base, `main` adds 43 lines to it (M6-T3b's `82206239e`, `e3629bb04`,
  `af3051353`, `43f9dfb8a`) and the branch adds 13 (R4's port, `94a57b4c7`). The file is the reviewer's, part of R4's port. Item (m)
  therefore gives the merge of `main` to a reviewer step, with that README made "main's text plus the branch's". This session's brief
  says to stop, so the merge is not made here.

**Next**, in order:
1. A reviewer step merges `main` into M6-G4-r, with that README resolved from both sides.
2. The roles redo what the merge moves (item (m)).
3. The operator runs `DEEP_GENERATOR=later AFFECTED=1 make deep` on lane T.
4. Triage records R5 for round 4.
5. Round 4 runs on the code, limited to F3 and the two CLI files its repair moves (`DocumentInput.java`, `DocumentFixtureTest.java`).
   It reruns `review/M6-G4-r` unedited (check 4: P9, P9s, P10 and both controls), `review/M6-G4 --deep`, and both `--prove-reads`.

### The second check (reviewer, 2026-10-22, lane S2, cores 16-19, on `1626104ce`): R5 for round 4 is red; waits again, no verdict

The brief's first check fails again, so this round stops here too. The first line stays `status: requested`. F3's repair was not read
against its statement, no set was run, and no fixture was filed: `tests/fixtures/review/M6-G4-r/` is unchanged since round 3. The round
that reads F3 is still round 4.

- **The request is committed.** `2b7552c30`, first line `status: requested`, after the repair `33346bccf`.
- **Item (m) holds.** `main` (`2d94b40c1`, M6-flake8's merge) is an ancestor of HEAD (triage's merge `5b54ba5b3`). R5 ran on
  `1f989c223` with that `main` and printed `checks ok`.
- **R5 for round 4 is recorded red, not green.** Triage's line (`1626104ce`) and `docs/runs/M6.md`, "M6-G4-r — R5 for round 4", give
  `total FAILED`, `line exit=2`. The red row is `review fixtures: M6-G4`, check 3 (the DF2 build): `expected/build.txt` line 14 pins
  `B14Kind.ir:1: document: V-SYN-2`, and the build prints `V-MARK-1`. The affected deep part did not run. `M4-T16d`, `M5-T1c` and
  `M6-T1b` were cancelled.
- **The cause, read only (nothing run):** the change comes from `main`, not from F3's repair.
  - `tools/probes.py` line 106 writes B14Kind with a parameter `"kind": "marker"`. When M6-G4 wrote it, `kind` was not a member of
    the grammar, so the reader refused it as V-SYN-2.
  - `main`'s M6-T3b `c2963f941` ("model companions and callable default markers") added `"kind": {"const": "marker"}` to the schema
    (`achates-ir-0.1.schema.json` line 106). The kind is now well formed. `IrValidator.java` line 1104 gives V-MARK-1 for a marker
    parameter that is not the last descriptor parameter of a `$default` method or a Kotlin `<init>`. B14Kind's `f(I)I` is neither.
    A kind other than `marker` is still V-SYN-2 (line 1094).
  - `c2963f941` is not in the last green R5's head `f7fbc49f3`. It came into this branch with my merge step `409094428`, which reran
    `review/M4-T2a` and `review/M6-G4-r` alone but not `review/M6-G4`. That is how the miss got past it.
  - F3's repair `33346bccf` moves only `DocumentInput.java` (the null-document and null-key guards) and `DocumentFixtureTest.java`. It
    does not touch the reader, the schema or the validator.
  - So the owner is the reviewer: `review/M6-G4` is my set, and its probe has to be brought to `main`'s grammar. The probe keeps its
    point (a parameter kind outside the grammar) with a kind other than `marker`. Pinning V-MARK-1 under its own name would be a
    second option. The builder owes nothing for this row.
- This session's brief says to stop, so `review/M6-G4` is not edited here.

**Next**, in order:
1. A reviewer step brings `review/M6-G4`'s B14Kind probe and `expected/build.txt` to M6-T3b's grammar, with the reason stated. It
   runs `review/M6-G4` and `review/M6-G4 --deep` alone. A search of `tests/fixtures/review/` for a `marker` kind finds one other
   set, `review/M3-R2` (`tools/Probes.java`), which `main` already brought to the grammar (M6-T3b's `85053ee80`). So
   `review/M6-G4` is the only set left to bring.
2. The operator runs `DEEP_GENERATOR=later AFFECTED=1 make deep` on lane T. Triage records R5 for round 4.
3. Round 4 runs as in the first check's step 5: F3 and its two CLI files, `review/M6-G4-r` unedited, `review/M6-G4 --deep`, and both
   `--prove-reads`.

### R5 for round 4, second run (triage, 2026-10-22, lane T): green

The deep (`DEEP_GENERATOR=later AFFECTED=1 make deep`) on `99a2eec72` with `main` `f6977ba1e` printed `checks ok` and ended `line exit=0`:
`total ok`, wall 1720.0 s, no limit end, judged 5212.6 CPU s, f 1.00. No red row: `review fixtures: M6-G4` (brought to M6-T3b's
grammar by `65fb001f8`) and `M6-G4-r` (unedited) are ok; `gradle deepTest (affected)`, `diff --profile deep --affected` and the 50-program
near-miss suite are ok; the generator row did not run (LATER). Record: `docs/runs/M6.md`, "M6-G4-r — R5 for round 4, second run".

Round 4 reads, as in the builder's request: F3 and its two moved CLI files (`DocumentInput.java`, `DocumentFixtureTest.java`),
`review/M6-G4-r` unedited, `review/M6-G4 --deep`, and both `--prove-reads`.

### The round (reviewer, 2026-10-22, lane S2, cores 16-19, on `90f01a4a7`): approved, no finding

**Under review.** The builder's request `2b7552c30` (repair `33346bccf`) on `main...M6-G4-r`. The round is limited to F3 and what
its repair moves (PLAN §11.8; the person's "4th round for both"). R1 to R4's adaptations, DF6's table, R2's headers, R3's goldens and
TB were read by rounds 1 to 3, and are not reopened.

**The first check holds.** The request is committed (`2b7552c30`, first line `status: requested`, after the repair). R5 for round 4
is recorded green after it: triage's `90f01a4a7`, on `99a2eec72` with `main` `f6977ba1e` an ancestor, `checks ok`, `total ok`,
`line exit=0` (the subsection above, and `docs/runs/M6.md`). Since then `main` has moved by one merge, `b527281c6` (C1-S4-f1, 35
commits), so it is not an ancestor of HEAD now. `git merge-tree --write-tree --name-only --no-messages HEAD main` names no file
(exit 0). The merge touches no document fixture, no `DocumentInput`, `IrReader`, `IrWriter` or `FixtureBuild`, and neither
`review/M6-G4` nor `review/M6-G4-r`. It touches `frontend/evidence`'s `Weave.java`, the catalog, the `OwnArraycopyRowsMayOverlap`
fixtures, `review/C1-S4-f1`, `review/M4-T6`, and one bullet of `docs/fixture-format.md` (the `monitor` text, no heading, so check 2's
section numbers are unchanged). So it moves nothing that F3 reads. It is not merged here: R5 for round 4 is green on the head
this round read, a merge now would move the head past R5, and R7's `ops/finish` runs its merge gate on the merge.

**Lane and load.** cpuset 16-19, nproc 4; 1-minute load 0.3 to 3.3 from other lanes. Warm-up (decision "M4-S3", item 11) before
the first commit: exit 0, 4 s (up to date).

**The property** (round 3's, unchanged). A document fixture's document is read by DF2's reader, `DocumentInput.read`, only in the
build and inside the extraction unit. Under any planted component, every refusal of that reader is decided. Inside the unit it is
`manifest-failed` for DF2 (a) to (d) and (f), and `document-mismatch` for (e), never an internal error. At the build it is a
`document` build error.

**F3's repair against its statement.**
- *No document.* Line 38, `if (doc == null) refuse("every class belongs to package document");`, comes right after
  `IrReader.read`, before the JSON parse and before the first use of `doc` (line 47).
- *A constant with no key.* Line 51, `inPackage(c.key() == null ? null : c.key().className())`, sends a null key to `inPackage`'s
  `cls == null` clause, DF2 (c)'s refusal, as round 2's repair sends a null holder class. `Ir.Constant` is sealed (records
  `ScalarConstant` and `ArrayConstant`), so `key()` is a record accessor, and the two calls read the same value.
- *How each is caught.* Both throw `DocumentInput.Refusal`. Inside the unit, `GoldenIr.extractUnit` (line 252) reads it as
  `manifest-failed`. At the build, `FixtureBuild.build` (line 117) reads it as a `document` build error.
- *Nothing else unguarded.* Every dereference in `DocumentInput.read` of what the reader returned is now guarded: `doc` (38); the
  list elements (`Ir.Document`'s `List.copyOf` refuses nulls in a trusted frame); `m.compiler()` (an equality test); `m.id()`
  (`methodInPackage`); `c.key()` (51); and a key's class (`inPackage`). After line 51 the document goes to `FunctionNames.of` and
  `IrWriter.write`, trusted components (round 3's bound).

**Runs** (all alone, in the foreground, on HEAD's install; logs in `build/rv-g4r9/logs/`, not committed):
- `review/M6-G4-r`, unedited (no change since `b4f133d1a`): exit 0, 17 ok, 34.0 s wall, 40.8 CPU s.
  - Check 4: P9, P9s and P10 each give `manifest-failed: document: document fixture: every class belongs to package document`. On P10,
    evidence closes `fail`, and the build reports `DocStaticAlias.ir:1: document: ...`, `1 error(s)`.
  - Both controls: the control dump of `DocStaticAlias` is its two goldens (check 1), and `DocStaticTypes` builds (check 4). The
    control dump of `DocStaticTypes`, run by hand, is also its two goldens byte for byte (`cmp`).
  - Checks 1 to 3 (round 2's F1, its F2, stop/entry on a `.ir`) are green.
- `review/M6-G4 --deep`: exit 0, 19 ok, 29.3 s wall, 37.8 CPU s. P1 to P3 give `manifest-failed`, evidence closes `fail`, and so do
  the lint's 18 and the build's 19 lines; P4a, P4 (TB, exit 2), P5 (still running at 6 CPU s), and check 6's P6, P7 and P6+P7 also
  pass.
- `scripts/gate.sh --prove-reads M6-G4-r M6-G4`: exit 0; each "passes with only what it declares".
- `scripts/check-role-paths.sh main`: exit 0. Since round 3 the only product commit is `33346bccf` (`DocumentInput.java`,
  `DocumentFixtureTest.java`). The rest are records (`STATUS.md`, this file, `docs/runs/`), the reviewer's set step `65fb001f8`
  (`review/M6-G4`), and three merges of `main` (`409094428`, `5b54ba5b3`, `bf5628d31`). No golden, header, pin, catalog entry,
  budget, limit or `docs/promise/**` file moved, and no `assumes` word is new.

**What the repair moves.**
- *`DocumentFixtureTest`.* It adds a plant `document-null` (`return document((Obj) root);` → `return null;`, P10's text) beside the
  three earlier plants of `realDocumentReaderOverPlantedIrReaderRefusesOnlyInsideTheUnit`. The fresh-JVM probe expects
  `manifest-failed` with (c)'s message, and evidence closing `fail`. The test asserts that the text occurs once in `IrReader.java`.
  Its last run (`frontend/cli/build/test-results/test`, 2026-10-22T02:31, the `@Tag("fast")` class) gives 8 tests and 0 failures,
  this test 2.3 s. I did not run it again: the warm-up was up to date.
- *Memo identity and `Affected`.* `ExtractionMemo.OWN_CLASSES` hashes `DocumentInput`'s class nest, and `Affected.GENERATION` names
  `DocumentInput.java` by path, so both move with the file without an edit. R5 for round 4 ran with the repair in.

#### Filed

No new fixture: there was no find. `tests/fixtures/review/M6-G4-r/` is unchanged. Its check 4 keeps F3 caught: it was red on
round 3's head and is green here.

#### What I tried that did not break it

Scratch plants (`build/rv-g4r9/p.sh` with `tools/plant9.py`, round 3's plants plus P13): each pair builds the fixture with the control
CLI, then dumps it, runs `evidence --mutation-rows` and builds it with the planted reader.
- P9 and P9s past the dump: evidence closes `fail` on each (`mutation-close evidence fail 1 1 0 1 0`). The build with each reports
  the fixture's `document` build error, `1 error(s)`. Check 4 runs evidence and the build on P10 only.
- P10 on `DocStaticTypes`, the scalar document: `manifest-failed`, evidence `fail`, and a `document` build error.
- P11 (a method class `document.`) again: (f)'s `an empty name`, `manifest-failed`, evidence `fail`, and at the build a `document`
  build error.
- Order: the null-document guard comes before the JSON parse. So a planted reader that returns null for a text that (a) or (b) would
  also refuse gets (c)'s message. That is the same class, a refusal.

#### Observations (no finding)

- **O1 (outside F3; for the person if wanted).** Under a planted reader, a crash in a trusted component ends the build uncaught.
  - P12 (a null method element; ends in `achates.ir.Ir$Document.<init>`) and P13 (a constant key with a null field name; ends in
    `achates.ir.IrWriter.string`, DF2 (e)'s writer) are decided inside the unit. Each is an `internal-error` at a trusted frame, and
    evidence closes `fail`, round 3's standard for P12.
  - At the build each ends on an uncaught `NullPointerException`, exit 1, with no build error line. `FixtureBuild.build` catches
    `IllegalArgumentException` alone (line 117).
  - Neither is one of F3's two guards, neither is in `DocumentInput`'s own code, and the repair does not move them. The build runs
    once with the checkout's CLI (`RunCatalog.buildFixtures`), so no catalog run meets them.
  - Not reopened here (the brief; PLAN §11.8's limit). A later task could decide whether the build should report any exception of
    the document reader as a `document` build error.
- **O2.** `main` moved after R5 for round 4 (`b527281c6`, clean by merge-tree; above). It moves nothing that this round read.

**Next.** R7: `ops/finish M6-G4-r` (the operator), its merge gate and then the merge. Round 4 has approved.
