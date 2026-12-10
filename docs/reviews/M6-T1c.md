status: approved

diff range: `main...M6-T1c`

## Round 3: approved (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed)

**Precondition met.** I started on `ebe8138e5` (clean). The request is committed: the first line was `status: requested`, range
`main...M6-T1c`. The branch's last lane-T gate is recorded green after it: builder-trusted's "Lane-T gate before round 3" above and
the STATUS line "M6-T1c · gate green on lane T before round 3; round 3 next". On `005329c44` one `make gate` ended `total ok`: 153
check rows and 130 review sets ok, wall 679.9 s over the 600 s budget, judged CPU within its share (2,116.9 of 2,400 CPU s). That is
green under CLAUDE.md. `ebe8138e5` adds records only (STATUS.md, `docs/notes/m6-t1c-round3-gate*`, this file). Main `248b7a665` is
the merge base and did not move.

**The property** (round 3). Round 2's property still holds: the lifter writes exactly the reader's flags, and L29's two-argument
rows are refused, not stopped. Since then, the branch's text change is `docs/naming.md`'s three M6 entries: `maybe<n>` with "A
maybe-null path at a boundary (M6, E2)", "A maybe-null argument's write-back (M6, E2)", and "Allocation-root placeholders (M6, E3)".
They must give the emitter's bytes, so that a reader written from them alone writes the product's Lean. They must agree with
`docs/ownership.md` 9 (E2 and E3) and C3. The forms they spell must also be what the JVM does. The merges and triage's goldens must
move nothing the texts do not say.

### What moved since round 2 (`f2b9a2041..ebe8138e5`)

- **Trusted code: nothing.** `git diff f2b9a2041 HEAD` touches no file under `frontend/{ir,lift,structure,own,emit,kotlin}` or
  `lean/AchatesExec*`. The branch's trusted diff against main is round 2's. The merges brought `frontend/cli`, `fixture`,
  `affected`, `coverage` and `conformance` (main's M6-G4-r and M6-F7), which are untrusted.
- **Texts.** `docs/naming.md` changed in builder-trusted's `bfbb76bfa` (F2) and `ecfa918a5` (F5): one sentence on `maybe<n>` and
  three entries, read below. Main brought `docs/fixture-format.md` and `plan/M6-tasks.md`. `docs/ir-spec.md` and
  `docs/ownership.md` are unchanged since round 2. The diff touches no `docs/promise/**`. The manifests use the same nine `assumes`
  words; none is new.
- **Merges.** Each was compared with `git merge-tree --write-tree` of its parents.
  - `6f99ead0a` (main after M6-G4-r and M6-F7) differs only in the builder's `ExtractionMemoTest.java`. It keeps both sides: the
    branch's anchors (the Kotlin reader) and main's document classes in the anchors and in the run list.
  - `ca926a0c9` (main after M6-F5) differs only in review/M4-T2a's README, with both sides.
- **Goldens.** The branch's own change is triage's `42052ceb3` alone. It adds `UnsupNelDetail`'s two builds (IR, manifest,
  evidence result and five Lean modules each) and moves no golden. The stated reason: group N's activation, for files that arrived
  with M6-F5. I read them against the texts again:
  - Both are REJECTED. `g<U+0085>` is `ALIAS_RETURN` (line 20), and `viaRejected` is `UNKNOWN_EXTERNAL` with U+FFFD in its detail
    (line 18; V-RSN-1, `docs/ownership.md` 7).
  - `Funs.lean` spells the two names `\u{85}` and `\u{fffd}` in its comments (rule 3).
  - review/M6-F5 judges them in every step (`005329c44`).
  Every other golden change is main's, exactly as merge-tree gives it.
- **Reviewer steps.** `5f7b8e966` (F2 and O1), the merge steps after M6-G4-r and M6-F7 (`17c323624`, `6151a8686`), `49f495703`
  (F5), `ca926a0c9` (the merge after M6-F5) and `005329c44` (review/M6-F5). All are on reviewer paths.

### The earlier findings, against their statements

- **F1** (L29's two-argument rows with a null message: a refusal, never an extraction stop). The code is unchanged since round 1.
  Check 5 of this set passes, and review/M6-T5 was green in the lane-T gate.
- **F2** (`maybe<n>` and E2's boundary line not in `docs/naming.md`): **repaired** by `bfbb76bfa`. The sentence and the entry spell
  what the emitter writes (`Translator.array`, `conditional`). Here are three readers of the text:
  - review/M4-T4a's Reemit4, written from the text: on HEAD, review/M3-T4a `--deep` check 7 gives "goldens in full same 2023,
    different 0" (W195 s, 307 CPU s), and check 10's `M6Read` is the same.
  - Check 7 below, on new shapes.
  - The numbering rule ("the smallest free number"): per method, across its loop and outline functions (`loopWb`: `maybe1` in
    `loop0`, `maybe2` in the body). A program local `maybe1` moves the temporary on (`M6Read#clash`).
- **F3** (the D4 java-patch re-base) and **F4** (`docs/ownership.md` 6.1's cell). Their pins and text are unchanged since round 1.
  review/M5-F3b, M3-T18 and M4-T3b were green in the lane-T gate.
- **F5** (E2's conditional write-back and E3's placeholders not in the text): **repaired** by `ecfa918a5`. Reemit4's
  `maybeWriteBack` and placeholder lines are written from the two entries, and they give the product's bytes:
  - `M6WriteBack`'s 19 methods (review/M3-T4a check 10);
  - every golden (check 7 above);
  - the 27 accepted methods of `probes/Act1c3.kt` (below).
- **O1** (main's review/M3-T4a `--deep` red on `KRejects`): repaired on the branch. Check 1 gives `KRejects` the same on HEAD.

### The attack: the three entries on new shapes, and the staleness E2 relies on (filed: check 7 of `tests/fixtures/review/M6-T1c/`)

E2's present arm reads the *current* path, while the JVM reads the local's reference. The two agree only if C3 holds: an `M(p)`
local is null or the object at `p` "on every execution reaching this point". The checker must make every snapshot whose slot changed
stale. So I attacked the text's forms and that premise together, end to end.

`probes/Act1c3.kt` (package `review1c3`, no marker) has 40 concrete methods. It holds shapes that `documents/m6` does not:
- `reassign`: a call's result assigned to its own `M(p)` argument (`x = fillNew(x)`). The conditional must test the call's snapshot,
  before `let x := res`.
- `HoldC#<init>`: E3 in a constructor, after `let «#P0» := «this»`, and an `M(A(0))` moved into a nullable field.
- `Wrap#<init>`: the constructor's own nullable parameter written back. The text's bare-root form is on `«#P1»`.
- `twoRoots`: two kept roots, one made only in a loop (two placeholders in number order).
- `passPair`: two conditional write-backs into one root by two field steps. The second reads the root the first made.
- `deepCopy` and `deepMove`: a copy and a move whose base has a field step (the base's path first, then the maybe line). After the
  move, the moved local's path is the slot's.
- `retW`: a maybe-null result beside a written parameter.
- `twice`: one `M(p)` passed twice (`maybe1`, `maybe2`).
- `vMaybe` and `vStore`: value-class results and copies.

And seven shapes that would break C3 if the checker missed one:
- A snapshot whose slot is replaced by a callee (`staleCallee`), replaced by a store (`staleStore`), cleared (`staleClear`, and
  `staleClearCallee` with its test), or replaced in a loop (`staleLoop`).
- The previous iteration's object across a new run of its site (event 3: `prevIter`, `prevIterPass`).

Two controls are not stale: the object written through the slot by a callee (`sameObj`), and the argument's own write-back before the
slot is read again (`wbThenSlot`).

- **Verdicts** (`expected/act1c3.txt`, 40 lines), each read against the texts:
  - The seven stale shapes are `AMBIGUOUS_PATH`. `staleClearCallee` and `prevIter` also report `NULL_ELEMENTS`, because their stale
    maybe is then dereferenced (5.0, "both may be reported").
  - The 27 others are accepted under the words the texts give.
  - The constructors that store a parameter are `ALIAS_STORE`, and their no-argument twins are `UNKNOWN_EXTERNAL` through them.
- **The text's reading** (gate form): review/M4-T4a's Reemit4 over the product checker's facts, driven by review/M3-T4a's `Flow` (mode
  `m6`), gives the product's Lean of every accepted method ("reemit4 same 1, differ 0"; Reemit3 block by block too). Three other
  readings each differ on the document: the write-back's test on the root, no conditional, and placeholders only for a root live at
  the entry.
- **`--deep`: model = JVM.** `achates lean`, `lake build`, then `achates run` against `achates jvm-run --heap-check` with the
  manifest's writes (a constructor's indices are its declared parameters). Over `tools/act1c3.tsv` (68 inputs, 28 with a null) all 27
  accepted methods agree, exceptions included (`reassign`'s ArrayIndexOutOfBoundsException on an empty array), and the monitor is quiet. Plant:
  `passPair`'s second conditional tested on the first argument's snapshot differs from the JVM.
- **`--deep`: Java's `M(p)`** (`probes/Act1c3J.java`). javac writes no flag (KN1), but the null test admits `Null ⊔ Ref(p)` (KN4
  (b)), so E3 applies to javac documents. A `multianewarray` root's placeholder is `(_root_.Option.none : _root_.JArrayRef
  (_root_.JArrayRef _root_.JInt))`, the root's reference type (a row type), and it unifies with the allocation's `JArrayRefN` form.
  The set also has an object root made in a loop and a `long[]` root dereferenced after the join. The text's reading is the same, and
  the model equals the JVM on 5 methods and 9 inputs (`nn`'s NullPointerException included).

The set alone on HEAD: **61 checks pass** (gate form, W20.5 s, 38.1 CPU s; as the gate gives it W21.2 s, 27.9 user + 1.9 sys).
`--deep` gives **101 pass** (W237.9 s, 463.8 CPU s). Its walk over every review set's probe-only `.kt` gives "deep M6-T1c/all: 193
lifted, 41 fields, 146 true flags, 0 difference(s)", so Act1c3's flags are the reader's. `scripts/gate.sh --prove-reads M6-T1c`
passes with only what it declares (`reads` now names the tools check 7 compiles). README updated.

### O2, observation (main's, not this diff's; repaired on the branch in this commit)

review/M3-T4a `--deep` on HEAD ended with check 1 red: "goldens same 2021, different 2". Both differences are M6-F5's
`UnsupClassNameGrammar` (`kotlinc/kotlin/spec`, `assembler/java/spec`), where the golden's `Bridge.lean` "lacks a block this reader
gives" for `spec.Café`, `spec.Hy-phen`, `spec.Holder` and `spec.Module-info`. **The product is right.** `docs/ownership.md` 3's
class-name guard makes those classes open (`Holder` through its field), so they get no structure and no format. The reader was wrong:
review/M1-S1's `Reemit.typeClasses` predates the guard.

The goldens and that code are the same on `main`, so `make deep` has been red there since M6-F5's merge (`248b7a665`). The gate's pick
of 500 goldens (smallest SHA-256s) leaves the two packages out, and the affected deep skips `--deep`.

**The repair, an owner update (reviewer paths):** `typeClasses` applies the guard before the fixed point (two lines). After it, check
1 gives "goldens same 2023, different 0", check 7 "goldens in full same 2023, different 0", and review/M3-T4a `--deep` is all ok
(W195 s). Without the repair, the same reader on a three-package root reproduces the two differences. It is recorded in the READMEs of
review/M1-S1 and M3-T4a, and under "Failures under triage". Main stays red until this branch merges.

### Sets run alone after this round's changes (as the gate gives them, `build/rv1c-fo/sweep.sh`)

| Group | Sets | Result |
|---|---|---|
| the nine that compile `Reemit.java` | M1-S1, M2-T6a, M3-D2spike, M3-S1, M3-T4a, M4-T4a, M4-T4b, M5-T1c, M6-T1c | all rc 0 |
| the others that declare all of `tests/fixtures/review`, and M5-T10a | M2-S1, M3-T3c, M3-T6, M3-T18, M4-F4, M5-F3a, M5-T1d-d3, M5-T10a | all rc 0 |

The largest raw CPU was M3-T3c's 56.7 + 14.0 s in its loaded form (two runs). Its judged trace run was 26.5 CPU s, under its cap.
review/M4-T4a's `--deep` is ok (W40.6 s).

### Tried, and nothing broke

- Every shape above, by the text's reading and against the JVM.
- The seven stale shapes: the checker refuses each.
- E3's placeholder type on an object, a value-class, a `long[]` and a `multianewarray` root.
- The numbering of `maybe<n>` across a method's functions, with a local `maybe1`.
- Both merges' resolutions against merge-tree.
- triage's goldens against the texts.
- The texts' new sentences against `Translator.java` (`array`, `conditional`, `writeBack`, the prologue's `heap.maybeUses`: any
  `Bound.Maybe` in the final pass, null tests and `check.nonnull` included, over the body and the outlines).

Not tried: a closed-tree variant under `M(p)`. The probe's sealed classes are not activated as a closed tree, so `instanceof` is
`UNSUPPORTED_INSN` there, and a node cannot be a parameter or a result (3.1).

**Verdict: approved.** The round-3 diff changes no trusted code. Its text entries give the product's bytes on every golden and on
the new shapes, and the forms they spell agree with the JVM. No earlier finding's repair has moved, and F2 and F5 are closed. No
filed fixture fails. No golden moved without its stated reason. The diff does not touch `docs/promise/**`, and no `assumes` word is
new. O2 is main's, repaired here. **Next:** builder-trusted's affected deep on lane T, then `ops/finish`.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit: rc 0, W4.1 s, no output, no
M6-flake3 stop.

## Lane-T gate before round 3 (builder-trusted, 2026-10-22)

The requested post-round-2 gate is **PASS, exit 0**, on
`005329c44b6af41fad2e94f9cf57b00f76b4d603`. The reviewer's handoff,
"review/M6-F5 brought to group N's activation; the gate on lane T next",
is committed at that HEAD. Main `248b7a665` is an ancestor before and
after the gate and did not move. Lane T: nproc 4, cpuset `0,2,4,6`,
Q4/1, 7 GiB. One `make gate`, in the foreground, with no other timed
command beside it; no merge, repair or rerun.

| Gate result | Checks / review sets | Memoized / fresh rows | Wall / limit s | C / f / judged / share CPU s |
|---|---|---|---|---|
| `total ok`, exit 0 | 153 / 130, all ok | 23 / 130 | 679.9 / 1800 | 2116.9 / 1.00 / 2116.9 / 2400 |

Wall exceeds the 600 s budget; judged CPU is within its share
(CLAUDE.md; PLAN 10.3 item 8). No set over cap, cancellation or limit
end. The repaired `review fixtures: M6-F5`, `M4-T2a`, `M3-T4a` and
`M6-T1c` rows are green. Differential: 14,517 methods, 2,859,663 rows,
zero mismatches/timeouts/crashes. Evidence: 12,792/12,792 pass,
2,023 stored results equal, zero stale/missing. Near-miss: 33 exact-code
rejections, 1,143 accepted controls/support methods, zero failures.

Full gate table and probe readings:
[`gate-table.txt`](../notes/m6-t1c-round3-gate-data/gate-table.txt).
Command metadata, compressed log, preconditions and commit checks:
[`m6-t1c-round3-gate.md`](../notes/m6-t1c-round3-gate.md).

**Round 3 next.** The first line stays `status: requested`; range
`main...M6-T1c`. Round 2's approval at `f2b9a2041` and all earlier
records remain. Round 3 reads what followed that approval: F2's naming
text (`bfbb76bfa`), F5's text and reviewer step (`ecfa918a5`,
`49f495703`), the merge after M6-F5 (`ca926a0c9`), triage's
UnsupNelDetail goldens (`42052ceb3`) and the reviewer's activation
update (`005329c44`). Implemented sections remain PLAN 3.3, D12, 6.1
and 7; `docs/ir-spec.md` 6a (KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and
section 11; `docs/ownership.md` 5.0, 6.2 and 9 (E1–E3);
`docs/naming.md` E1–E3, including the conditional boundary read,
conditional call write-back and allocation-root placeholders; and
`plan/M6.md`, "Carried from M5-S3". This continuation adds validation
records only. The earlier affected-deep red and owner follow-ups stay
on record; no new affected-deep result is claimed.

## review/M6-F5 after the deep's red (reviewer, 2026-10-22, lane T (cores 0,2,4,6); a step, no gate, no verdict, nothing timed)

**Why.** The affected deep on `50ee4c582` was red at one row, `review fixtures: M6-F5` (triage's record `c729c3be4`). That row is the
set's catalog check, "the catalog rows, the waiting lines and the goldens" (`run.sh` step 5, `tools/catalog9.py`; triage calls it check
1). Triage then wrote `UnsupNelDetail`'s goldens and evidence results (`42052ceb3`). I started on `42052ceb3`, clean. The first line of
this file was committed (`status: requested`) and is unchanged.

**The property.** `plan/M6-tasks.md` ("Each group's last activation commit writes its Done line and removes its lines") and
`docs/fixture-format.md` 3.1 say this: once M6-T1c's activation (`bed3dc3de`) has removed group N's lines, `java/spec/UnsupNelDetail.asm`
and `kotlin/spec/UnsupNelDetail.kt` are active M6 fixtures, like group N's other files. No waiting line may hold them: neither their own
nor a directory line over them. Under every compiler of their headers they have every golden (IR, manifest, evidence, the five Lean
modules). Those goldens say what the header says: REJECT, `UNKNOWN_EXTERNAL` with U+FFFD in the checker's detail (V-RSN-1;
`docs/ownership.md` 7: "The checker sanitizes every control character in a generated `detail` to U+FFFD ... (including U+0085)"). The
set must turn red for a waiting line that should not be there, a golden taken away, and a golden that gives another verdict.

**Reproduced first.** HEAD's set alone on `42052ceb3`: exit 1 in step 5 only. The judge printed 4 FAIL lines: both files "wait for
None" against group N's tasks, and both have "a golden for a file of group N". The same lines appeared under both `--routes`. Two
plants changed nothing: "UnsupNelDetail.kt's waiting line removed" (no line since the activation) and "a golden for the waiting file"
(triage's golden is there). Steps 1 to 4, 4a and 6 were ok. W12.8 s, 19.5 CPU s.

### What I changed (reviewer paths only)

- **review/M6-F5, step 5 (`catalog9.py`), brought to the activation.** `ACTIVE = ('none', 'N')`, as review/M6-F2's `catalog8.py` has
  pinned since the dry-run step.
  - Check 3 wants no waiting line for either group. A directory line over a file now counts too (3.1: "a file, or a directory when it
    ends in `/`").
  - Check 4 wants every golden of every file: IR, manifest, evidence and the five Lean modules (it was `Funs.lean` alone).
  - `--routes`: route (b), `group N`, is now the activated state (no line, every golden). Round 2's (b), the lines with no golden, is
    one of its two plants.
  - Plants, 15 to 18. The two stale plants are replaced by "UnsupNelDetail.kt's waiting line back, as M6-S1 wrote it" and
    "UnsupNelDetail.asm's manifest golden missing". New: "a directory line over kotlin/spec/", "UnsupNelDetail.kt's Types.lean
    missing", and "the state before M6-T1c's activation: UnsupNelDetail's two lines back and none of its goldens". All 18 are caught.
- **review/M6-F5, the two files judged in every step,** like the group-none files (`run.sh`'s `judged` and `scanned`):
  - `headers9.py`: 26 to 28 builds, 151 to 153 methods, 40 to 43 plants. The three new plants: `viaRejected` ACCEPTED in the manifest
    golden, the verdict ACCEPT in the Kotlin evidence result, and N8's raw U+0085 in the checker's detail.
  - `scan9.py`: 24 to 26 builds, 143 to 147 records, 253 to 264 plants. Two hand pins in `expected/checker.tsv` give the callee
    `g<U+0085>`'s `ALIAS_RETURN` (ownership.md 5, `return load x` of an owned parameter): no line in the listing, line 20 in the
    Kotlin file. The caller's closure `UNKNOWN_EXTERNAL` with U+FFFD is then derived from javap.
  - `ir9.py`: 28 documents (102 plants). `lean9.py`: 28 packages, 134 to 144 modules, 230 to 238 plants.
  - `--deep`: 28 documents, 28 manifests and 144 modules with no cache; 153 methods and 28 results.
  - `reads` declares the two builds' goldens. README: a section and the table's counts.
- **review/M4-T2a, `want`.** The set's rule (`run.sh`'s comment: "`want` is the number of `ok` lines"; README: "`want` is the `ok`
  count") makes it the count of the set run alone. That was 98 at the merge (`50ee4c582`). It is **99** now, not 98, because the
  activated tree moved it. With triage's goldens the set was red alone: 2 FAIL lines, 96 `ok`. Its M4-T3a prototype wrote the
  checker's `UNKNOWN_EXTERNAL` detail for `g<U+0085>` raw, where both manifests have U+FFFD, which is the text's (above). The fault was
  in the set's reading, not a finding. `goldens4.py` now reads the prototype's lines with V-RSN-1's replacement (`v_rsn_1` in
  `proto_lines`, the marker path included). Only four IR goldens hold a control character (UnsupNelDetail's and UnsupNelDetailLifter's
  two each), and only UnsupNelDetail's two lines moved: they were the only FAIL lines and are now the same. That gives back the 98.
  One plant is added, the checker's detail with N8's raw U+0085 in UnsupNelDetail's manifest, and it is reported ("the prototype
  says"). So the count is 99 and `want=99`, recorded in the run.sh comment and the README. Before this change, a raw U+0085 in a
  manifest would have agreed with the prototype.

### Plants on real files (scratch root `build/rv1c-nel/root`)

The scratch root is a symlink tree of the worktree, with real copies of `STATUS.md` and `tests/fixtures/expected/`, since `os.walk`
follows no symlinked directory. `build/rv1c-nel/plant.sh` makes one plant, runs review/M6-F5's `run.sh` whole, then restores the
plant, and `diff -r` / `cmp` check each restore against the worktree.

| Plant | rc | FAIL lines | Caught by |
|---|---|---:|---|
| none (the control) | 0 | 0 | — |
| `UnsupNelDetail.kt`'s waiting line, as M6-S1 wrote it | 1 | 5 | step 5 (check 3, both routes) |
| a directory line `tests/fixtures/java/spec/` | 1 | 16 | step 5 (the five `java/spec` files of the set, both routes) |
| `manifest/assembler/.../UnsupNelDetail.manifest.json` taken away | 1 | 9 | steps 1, 2, 4 and 5 |
| `lean/kotlinc/.../UnsupNelDetail/` taken away | 1 | 9 | steps 1, 4 and 5 |
| the assembler manifest: `viaRejected` ACCEPTED, no reason | 1 | 9 | steps 1 ("manifest status ACCEPTED, header REJECT"), 2 and 4 |
| the Kotlin evidence result: verdict ACCEPT | 1 | 2 | step 1 ("evidence verdict ACCEPT, header REJECT") |
| the Kotlin manifest: the detail's U+FFFD written as U+0085 (N8) | 1 | 8 | steps 1, 2 and 4 |
| the state before the activation: both lines, none of the goldens | 1 | 23 | steps 1 to 5 |

### Results (each alone, lane T, nothing beside it)

| Run | Result | W s | CPU s |
|---|---|---:|---:|
| review/M6-F5 `run.sh` | exit 0, all ok | 13.1 | 19.9 |
| review/M6-F5 `run.sh --deep` | exit 0, all ok (steps 7 to 9 included) | 35.7 | 46.0 |
| review/M6-F5 `scripts/gate.sh --prove-reads M6-F5` | passes with only what it declares | 17.3 | 24.9 |
| review/M4-T2a `run.sh` | exit 0, all ok (99 checks) | 8.4 | 9.7 |
| review/M4-T2a `scripts/gate.sh --prove-reads M4-T2a` | passes with only what it declares (99) | 15.3 | 18.0 |
| review/M4-T2a `run.sh --deep` | exit 1: 147 FAIL lines, 0 FAIL FINDING, 99 ok: the same eight methods as at the merge (the value model has no null) | 16.1 | 17.5 |
| review/M6-T1c `run.sh` | exit 0, all 46 checks pass | 8.0 | 15.1 |

**Every review set alone.** Triage's goldens step ran three sets after the new goldens. The tree reads them in more than three, so
I ran every set of the gate's list alone, as the gate gives it (`build/rv1c-fo/sweep.sh`, four chunks; the logs and tables are in
`build/rv1c-nel/sw0` to `sw3`). The four timed sets were left out, since nothing timed runs in this session: M1-T4b, M3-T2, M5-T10b
and M5-cpubudget. **126 sets, all rc 0**, wall 1,487.3 s, 1,967.3 CPU s, 1-minute load 0.4 to 1.7. Without this step, review/M4-T2a
would have been the next gate's second red row. The largest raw CPU is review/M4-T2b's 64.3 s in the gate's loaded form (two runs).
Its judged trace run is 31.4 (`reads run: ... judged=31.4`), so no set is over its cap.

**Tried, and nothing broke (no finding).**
- Triage's UnsupNelDetail goldens, against the texts by the set's own readers:
  - Both manifests are REJECTED. The callee has `ALIAS_RETURN` (with line 20 in the Kotlin file), and the caller has `UNKNOWN_EXTERNAL`
    with U+FFFD (with line 18 in the Kotlin file), derived from javap.
  - `Funs.lean`'s comments spell the name `\u{85}` (naming.md rule 3).
  - The evidence results are `none`, pass.
  - The goldens regenerate equal with no cache, and the evidence passes with an empty cache and the deep profile.
- A directory line over the files: it was not caught before. Now step 5 checks it, with one plant in memory and one on a real file.

**Commands.** The item 11 command (decision "M4-S3") ran in the foreground after the last edit under `tests/fixtures/` and before this
step's commit: exit 0, W28.6 s, no output, no MutationNativeTraceTest stop. The hook's `make t0` decides the commit. Load (1-minute)
0.4 to 1.7 throughout.

## Main merged after M6-F5: review/M4-T2a's README, both sides (reviewer, 2026-10-22, lane T (cores 0,2,4,6); a merge step, no gate, no verdict)

**Why.** Triage's stop `6e571ec48`: `git merge-tree --write-tree --name-only HEAD main` (main `248b7a665`, Merge M6-F5; merge base
`62ba4d0b7`) exits 1 and names one file, `tests/fixtures/review/M4-T2a/README.md`, mine (decision "M6-G4-merge", item (m)). Checked
again first, on `6e571ec48` (clean): the same one file; `STATUS.md`, `docs/runs/M6.md`, `docs/testing.md`, `tests/fixtures/CATALOG.md` and
`review/M4-T2a/tools/goldens4.py` auto-merge. The first line of this file is unchanged.

**The merge** (`git merge main`, merge commit `ca926a0c9`). Both sides appended at the end of the README after the base's last paragraph
(M6-G4's step 6): `main` its three M6-F5 sections ("M6-F5's second gate", "Main merged into M6-F5", "... again") and the `names6.py` table
row; the branch its "M6-T1c owner update (2026-10-21)" (5 lines). The README is `main`'s file, then the branch's section byte for byte,
then a section on this merge. Every non-blank `+` line of `git diff 62ba4d0b7 main` (34) and of `git diff 62ba4d0b7 HEAD` (3) is in it;
`main`'s one `-` line is its old `goldens4.py` row, which the branch never touched. Every other file is as git merged it: the staged tree
differs from merge-tree's (`b0ce9dde9`) in the README alone. After the commit, merge-tree against `main` exits 0.

**The `want`, counted.** The merged set run alone prints 98 `ok` lines. The same tree with `main`'s `goldens4.py` (scratch copy of the
set) prints 97; the one difference is the branch's plant "a nullable return read without its flag" (`OwnNullReturnKt#maybe(I)[I`,
`NULL_ELEMENTS@21`). `run.sh` is `main`'s (`want=97`, the branch never changed it), kept as git merged it; the README's new section
records 98 as counted.

| Run (alone, lane T) | Result | W s | CPU s |
|---|---|---|---|
| review/M4-T2a `run.sh` | exit 0, all ok (98 checks) | 8.5 | 9.9 |
| review/M4-T2a `scripts/gate.sh --prove-reads M4-T2a` | passes with only what it declares (98) | 15.3 | 18.1 |
| review/M4-T2a `run.sh --deep` | **exit 1: 147 FAIL lines, 0 FAIL FINDING**, 98 ok | 16.0 | 17.4 |
| review/M6-T1c `run.sh` | exit 0, all 46 checks pass | 8.0 | 15.1 |
| review/M6-F5 `run.sh` (not asked; `main`'s set, new on this branch) | **exit 1: check 3 and one plant** | 13.4 | 20.2 |

**`--deep` of review/M4-T2a is red, as before the merge.** The branch's `goldens4.py` (`git archive HEAD`, before the merge) gives the
same 147 lines on the merged tree, beside the 18 class-name lines `main`'s `names6.py` answers. Section 3, the heap against review/M4-T16d's
value model, has no null. Eight methods that the activation accepts by 5.0's flags fail in it, 20 inputs each but `maybe` (7):
`OwnNullReturnKt#nothing` and `#maybe` ("NOT IN MODEL (null returned)"), `FieldDefaultsKt#nullObjectRead` and `#nullArrayRead` ("read
of an unassigned reference field"), and the constructors `OwnKtNullableField#<init>`, `NullObject#<init>`, `NullArray#<init>`,
`KRHold#<init>` (heap `None`, model `UNSET`). The fault is in the set's model, not a finding. Neither the gate nor the affected deep runs
it: `scripts/gate.sh` skips "review fixtures, left-out paths and --deep" under AFFECTED. The whole deep does, so the set's model must be
brought to 5.0 (null as a value of a flagged slot) in a reviewer step before one.

**review/M6-F5 is red on the merged branch** (`tools/catalog9.py`, its check 3 and the plant "UnsupNelDetail.kt's waiting line
removed", which then changes nothing). The set wants `java/spec/UnsupNelDetail.asm` and `kotlin/spec/UnsupNelDetail.kt` (group N in their
row) to wait for "M6-T1b, M6-T1e, M6-T1c, M6-T1d". This branch's activation removed group N's 21 waiting lines, these two among them,
though the files were only on `main`. `main` left the lines unchanged, so git's merge keeps none: a clean merge, not a conflict. The set
pins the state before the activation, so check 4 (no golden for a group-N file) holds only because no golden is written yet. The two
files are active on the merged tree: `bin/achates fixtures golden` on them lists 6 missing goldens (IR, manifest, Lean; "listed, not
failing: a fixture of M6"), exit 0. The gate tier of the affected deep runs every set, so it is red at review/M6-F5 until (1) triage's goldens
and evidence for the two files and (2) my step on review/M6-F5: checks 3 and 4 and their plants, once group N's activation is in. Not
changed here: the brief keeps every file but the README as git merged it.

**Commands.** The item 11 command (decision "M4-S3") ran in the foreground after the last fixture edit and before the merge commit:
exit 0, W165 s, no output, no MutationNativeTraceTest stop. The hook's `make t0` on the merge commit: `total ok` W17.7, C=42.2, f=1.00,
Q=4/1. Load (1-minute) 0.2 to 3.0 throughout.

## F5 after round 2 (reviewer, 2026-10-22, lane S1 (cores 12–15); nothing timed)

**Precondition met.** Builder-trusted's text is committed: `ecfa918a5`, "M6: naming: document conditional write-back and root
placeholders" (`Role: builder-trusted`). It adds two entries to `docs/naming.md`: "A maybe-null argument's write-back (M6, E2)" under
Calls, and "Allocation-root placeholders (M6, E3)" under Roots and snapshots. Its other files are its note and data
(`docs/notes/m6-t1c-f5*`), its STATUS line and its section below. No code, test, golden or other text changed. I started on `ecfa918a5`
(clean) and kept the first line (`status: requested`).

**The property.** `docs/naming.md` is enough to write E2's write-back to an `M(p)` argument and E3's entry placeholders. A reader
written from the two entries alone gives the product's bytes wherever those forms occur. A reader that writes another spelling, or
that reads either entry another way, turns the set red.

### What I changed (reviewer paths only)

- **review/M4-T4a's Reemit4, brought to the two entries.** `maybeWriteBack` writes the text's line for an `M(p)` argument `x` with root
  `R`: `let R ← if _root_.Java.isnull x then .ok R else (do S₁; …; Sₘ; .ok R)`. The lines `S₁ … Sₘ` are the ordinary write-back of
  case 3 (`writeBack`, factored out of the call writer unchanged), numbered by the statement's namer and written without trailers. The
  whole line carries the call's trailer. `writeBackTo` no longer throws (until now: F5, "no Lean form"), and the statement writes `R`
  for the control flow as for any argument, since both arms bind it. E3's placeholder is the form Reemit4 has written since M6-T1e,
  and its comment now quotes the text. Six other readings exist for the power checks, and the text excludes each one:
  `-Dalt=wbRootTest` (the test on `R`, not on the argument's snapshot), `wbOutside` (the reads down the path before the conditional),
  `wbUnconditional` (case 3 with no conditional, the reading before E2), `e3Live` (a placeholder only for a root live at the entry),
  `e3Always` (placeholders in every method) and `e3BodyOnly` (an `M(p)` that is only in an outline not counted).
- **review/M3-T4a check 10.** `documents/m6/M6WriteBack` grew from 5 methods to 19, with 0 refused (15 accepted). It is lifted from
  `src/M6WriteBack.kt` with `--deep`'s own commands (kotlinc, then `achates extract --compiler kotlinc --closure` with `M6WriteBack.entries`),
  is valid IR and re-lifts byte for byte. The new shapes:
  - `fillDeep`: two field steps; the read down to the last parent is inside the `do`.
  - `passTwo`: two `M(p)` arguments of one call, then an ordinary argument before an `M(p)` one.
  - `passCount`: a result line after the conditional; `passMake`: the same with a kept root.
  - `passLocal`: an `M(A(0))` argument, with E3's placeholder.
  - `passNew`: a constructor's write-back after the receiver's.
  - `passLoop`: the conditional inside a loop.
  - `passOutlined`: the method's only `M(p)` is a call nested 34 levels deep, so the structurer outlines it (ir-spec 3.5).
  - `jdkFill`: kotlinc checks a nullable with check.nonnull before a platform-typed JDK parameter, so this one is `P(0)`, no `M(p)`.

  Check 10 (c) gets six power lines, one per reading. (d) pins the five sentences of the two entries in `docs/naming.md`.
- READMEs of both sets: one paragraph each.

### Results

- **Check 10:** `M6WriteBack: reemit4 same; reemit3 same (block by block)`, which was `EXC` (F5) before. `M6Read` and `M6Marker` are
  the same as before. The three focus goldens are equal by both readers.
- **review/M3-T4a alone (gate form):** all checks pass (46 ok). W32.6 s, 40.3 CPU s, 1-minute load 0.61 to 1.07. HEAD's copy of the set
  took 39.8 CPU s on the same host, so this step adds nothing measurable. The F2 step's 24.1 CPU s was measured on lane L1.
- **review/M3-T4a `--deep` alone:** rc 0, all checks pass (49 ok). Check 1 gives `goldens same 1995, different 0, skipped 0, partial 1189`.
  Check 7 gives `goldens in full same 1995, different 0`, so **checks 1 and 7 are green and check 7 is all same**. The three m6
  documents re-lift byte for byte (M6WriteBack: 19 entries). W195.9 s, 308.3 CPU s, load 0.91 to 1.81.
- **Power, in the set.** Each reading is seen:
  - `wbRootTest`, `wbOutside` (on `fillDeep`) and `wbUnconditional` each differ on M6WriteBack.
  - `e3Live` differs on M6Read and M6WriteBack.
  - `e3Always` differs on M6Marker and on `KRejects` by check 7's reader. On the gate's 500 picked goldens it differs too.
  - `e3BodyOnly` differs on M6WriteBack alone, at `passOutlined`'s placeholder line.
- **Whole-set plants, run and recorded** (`build/rv1c-f5/plant2/`). Each is a copy of review/M3-T4a and M4-T4a with every other set
  symlinked, in which Reemit4's default writes another spelling. Each copy ran M3-T4a's `run.sh` in full (W32.5–32.7 s each).
  - The no-op control: 2 FAIL, both artefacts of the copy's path (`objdocs.py` and check 8, as at the F2 step).
  - Plants of one more FAIL each (3 FAIL; the extra one is M6WriteBack): `wbRootTest`, `wbUnconditional`, `wbOutside`, `e3BodyOnly`,
    and `absentNone`, which writes the read entry's absent arm `.ok _root_.Option.none` in place of `.ok R`.
  - `e3Live`: 7 FAIL (M6Read, M6WriteBack and three power lines).
  - `e3Always`: 5 FAIL (check 7's 500 goldens, M6Marker, and the focus goldens by check 7's reader).

  So every re-emitter that writes another spelling turns the set red.
- **Model = JVM, one-off, no fixture** (`build/rv1c-f5/wbrun*`). The product's package (lake build), `achates run` against
  `achates jvm-run --heap-check --writes`, gives the same on 15 methods and 52 inputs (19 with a null), `passOutlined` included
  (k from 0 to 40). `fillDeep` was run on the JVM by a Java driver instead: jvm-run builds an object only through a no-arg
  constructor or a static `gen(int)`, and `Outer` has neither. The model's posts (null, [], [7, 2]) are the JVM's.
- **review/M4-T4a alone:** ok (87), W18.5 s, 30.1 CPU s. Its `--deep` is ok too (102), W40.6 s, 68.8 CPU s.
- **Every other set that reads `docs/naming.md`, each alone** (`build/rv1c-fo/sweep.sh`, as the gate gives it):

  | Set | rc | W (s) | CPU (s) | Last line |
  |---|---|---:|---:|---|
  | M3-D2spike | 0 | 30.9 | 42.5 | all ok |
  | M5-T1a | 0 | 11.7 | 14.3 | ok (165 checks) |
  | M5-T2a | 0 | 56.4 | 68.1 | ok (82 checks); loaded: whole and trace runs, judged 32.6 and 32.2 |
  | M5-T2b | 0 | 9.4 | 9.9 | all ok |
  | M6-T2b | 0 | 18.2 | 19.1 | all ok |
  | M6-T3a | 0 | 14.9 | 22.2 | ok (no reads file; `tools/text10e.py` opens the text) |
  | M6-T4a | 0 | 17.6 | 24.1 | ok (checks 473) |

  The reads declarations name `docs/naming.md` for seven sets, M3-T4a and M4-T4a among them; M6-T3a reads it through its tool.
  The two sets that compile Reemit4 were run alone as well: M4-T4b (rc 0, W36.1 s) and M5-T1c (rc 0, W16.5 s). The 1-minute load was
  1.17 to 1.72 throughout.
- **review/M6-T1c `--deep`:** all 79 checks pass. Its walk over the review sets' probe-only `.kt` files gives
  `deep M3-T4a/all: 53 lifted, 7 fields, 29 true flags, 0 difference(s)`. W173.7 s, 320.5 CPU s.
- **`scripts/gate.sh --prove-reads M3-T4a M4-T4a`:** both pass with only what they declare (W65.4 s).

### Findings

- **F5: closed.** The text's two entries give the product's bytes on every write-back shape above and on every golden. Every reading
  that the text excludes is seen by the set.
- **M6-T1e's O1 (E3's placeholder not in the text): closed** by the same text.
- No new finding.

**What I tried that did not break it:** two conditionals in one call in parameter order; an ordinary write-back before an `M(p)` one; a
result line, and a kept root, after the conditional; a constructor's receiver before its `M(p)` parameter; the conditional inside a loop
and inside an outline (`«#P1»` handed into `outline0`); an object root's placeholder (`passNew`: `(_root_.Option.none : _root_.Option
_root_.review3t4a6w.Filler.«#T»)`); the `M(p)` of a method that is only in an outline; a JDK model, where kotlinc's check removes the
`M(p)`. Not tried: an index step in an `M(p)` path. A nullable row is refused (D12, NULL_ELEMENTS: round 2's answer to the plan's
question), so no accepted method reaches one.

**Scratch:** `build/rv1c-f5/` (`src/`, `plant2/`, `sw3/`, `wbrun*`). **Next:** the affected deep on lane T, then the merge.

## F5 text for the reviewer's Reemit4 step (builder-trusted, 2026-10-22, lane S1)

`docs/naming.md` now gives E2's conditional call write-back under "Calls" and E3's allocation-root entry placeholder under "Roots and snapshots", in the spelling of this branch's `frontend/emit`. These implement the existing rules of `docs/ownership.md` section 9, E2 and E3, and PLAN sections 6.3 and 7. No code, test or golden changes. Scoped commands and results: `docs/notes/m6-t1c-f5.md`. The previous rounds and findings below stand; F5 awaits the reviewer's Reemit4 step, then the affected deep on lane T.

## Merge step (3) after M6-G4-r and M6-F7: the five reviewer files back, both sides' lines (reviewer, 2026-10-22, lane L1 (cores 8,10); no gate, no verdict)

**Checks before the step.** Step (1) is committed: `17c323624` (the five files at main's bytes, alone) and its record `c2cd6d028`.
Step (2) is committed: the builder's merge of main `62ba4d0b7` at `6f99ead0a` (first parent `c2cd6d028`, second `62ba4d0b7`) and its
record `b7598fc14`. I started on `b7598fc14` (clean). Each of the five was main's blob at `HEAD`, as step (1) left it.

**The step.** Each file is `git merge-file --diff3` of this branch's version from before step (1) (`5f7b8e966`), the merge base
(`df64c54c3`) and main's (`62ba4d0b7`, = `HEAD`'s). Scratch: `build/rv1c-g4f7-s3/` (`.branch`, `.base`, `.main`, `.diff3`, `.res`,
`resolve.py`). Each gave one hunk, with an empty base side, so no line of either side was edited by the other. Resolution, both sides
kept as they stand:

| File | The hunk | Order |
|---|---|---|
| `review/M3-T3c/README.md` | branch: the "M6-T1c owner update (2026-10-21)" paragraph; main: "## Since M6-G4's reviewer step on the review sets (2026-10-20)" | branch, then main |
| `review/M3-T4a/README.md` | branch: the "M6-T1c owner update (2026-10-21)" and "M6-T1c reviewer step, F2 and O1 after round 2 (2026-10-22)" paragraphs; main: the same M6-G4 section | branch, then main |
| `review/M3-T4a/run.sh` | before `java … Flow multi`: branch's check-10 focus root (`$fo`, `$m6d`); main's planted document package (`$pd`) | branch, then main |
| `review/M4-T2a/README.md` | main: its M6-G4 section; branch: "## M6-T1c owner update (2026-10-21)" | main, then branch |
| `review/M6-flake8/README.md` | branch: the "M6-T1c owner update (2026-10-22)" paragraph; main: "## M6-flake8-f1 (2026-10-22, lane S1)" | branch, then main |

The order follows one rule. A paragraph without a heading stays after the paragraph it followed on the branch, before main's headed
section, so it is not read as part of that section. A headed section goes in date order. Everything else in the files Git merged by
itself: `run.sh`'s header item 10, its `Flow multi` command (main's `plantdoc.txt` group and the branch's nine groups), and check 10's
block, and main's two edited lines in review/M6-flake8's README. Line multisets: every line of main's version is in the result. So is
every line of the branch's, except base lines the other side edited: one in `run.sh` (the end of `Flow multi`, which the branch
extended) and two in review/M6-flake8's README (main's edits). No line is in the result that is in neither side. Against `5f7b8e966`,
the four sets now differ by exactly main's `df64c54c3..62ba4d0b7` change (13 files, +300 −42). Against `62ba4d0b7`, they differ by
exactly the branch's `df64c54c3..5f7b8e966` change (20 files, +1224 −8). Both comparisons give the same changed lines, sorted. Nothing is loosened: no check, wanted line, count or plant changed on either side.

**The commit, of its own: `6151a8686`** (the five files). The hook's `make t0`: total ok, W6.9 s, judged 7.8 CPU s, f 1.04, Q 2/1, load
0.74. Nothing was affected, and Gradle was memoized. No M6-flake3 stop.

**The sets alone** (gate form, foreground, each alone on the lane; W and the children's CPU from `build/rv1c-fo/timed.py`):

| Set | Result | W s | CPU s | Note |
|---|---|---|---|---|
| review/M3-T4a | 1 FAILED: F5 alone | 20.3 | 24.4 | Checks 1 to 9 ok, including main's `document goldens 8, with a Lean package 0` and its plant at `DocStaticRead`'s path. Check 10: `M6Read` and `M6Marker` ok. The focus root's wanted lines hold under main's `Flow goldens` (`goldens same 3, different 0, skipped 0, partial 3`; `goldens in full same 3, different 0`). All six power lines ok. `M6WriteBack: reemit4 EXC … docs/naming.md gives it no Lean form (F5)`: the same one FAIL as on `5f7b8e966` (W20.0, 24.1 CPU s). |
| review/M3-T3c | all ok | 10.4 | 14.6 | |
| review/M4-T2a | all ok (92 checks) | 8.4 | 9.5 | main's `DocStaticJoin` plants reported |
| review/M6-flake8 | all ok | 15.0 | 18.0 | the merged `run.sh`: the branch's `kotlin` jar and `kotlin-metadata-jvm` beside main's `-Xbatch -XX:-UseCounterDecay`. C1 and C2 26,404 checks each, 0 failed; the five charge plants caught (5, 27, 30, 74, 160 failed checks) |
| review/M6-T1c | all 46 checks pass | 9.2 | 13.9 | |

Nothing else reads these five files. `review/M5-T10a/tools/keys.sh` plants run.sh files in a tree of its own. `review/M6-T1c/tools/reads.py`
reads the sets' `reads` files, and none of those changed.

**Observations.** (1) F5 is still open. With check 10 back, review/M3-T4a is red on `M6WriteBack` in the gate and in the affected deep,
as on `5f7b8e966`, until builder-trusted's text for E2's conditional write-back and my Reemit4 step. (2) Main has moved to `d499b97df`
(`Merge M6-flake6`). `git merge-tree --write-tree --name-only HEAD main` exits 0 and names no file (tree `8d7a53095`). Not merged here.

Root Gradle command (decision "M4-S3", item 11), once in the foreground before the first commit: rc 0, W2.7 s, quiet, up to date, no
M6-flake3 stop. **Next:** the affected deep.

## Merge step (1) after M6-G4-r and M6-F7: five reviewer files to main's bytes (reviewer, 2026-10-22, lane L1 (cores 8,10); no gate, no verdict)

**Checks before the step.** No step comes before it. Clean at `5f7b8e966`. `git log --first-parent main` has both merges: `Merge M6-G4-r`
`fa06aeb5c` and `Merge M6-F7` `62ba4d0b7` (main's head; `Merge M6-S1-f2` and `Merge M6-flake8-f1` came in between). Merge base
`df64c54c3`. `git merge-tree --write-tree --name-only HEAD main` exited 1 (tree `80a53e852`) and named six files:

| File | Owner (`agents/paths.toml`) |
|---|---|
| `frontend/cli/src/test/java/achates/cli/ExtractionMemoTest.java` | builder (step (2)) |
| `tests/fixtures/review/M3-T3c/README.md` | reviewer |
| `tests/fixtures/review/M3-T4a/README.md` | reviewer |
| `tests/fixtures/review/M3-T4a/run.sh` | reviewer |
| `tests/fixtures/review/M4-T2a/README.md` | reviewer |
| `tests/fixtures/review/M6-flake8/README.md` | reviewer |

No file of another role, so the step went on.

**The commit, of its own: `17c323624`** (the five files, nothing else). Each is main's bytes (`git show main:<path>`; the index blob
equal to main's). The hook's `make t0`: total ok, W8.5 s, judged 9.3 CPU s, f 1.04, Q 2/1, load 2.45. Nothing affected, and
Gradle's step was memoized. No M6-flake3 stop. Main's bytes need nothing the merge brings for `make t0`: the hook's tier reads no review
set, and none of the five is a fixture source.

**merge-tree after it.** Exit 1, tree `e2a50c454`, naming only the builder's `ExtractionMemoTest.java`. Each of the five in that
tree is main's blob.

**This branch's versions, for step (3)** (`git show 5f7b8e966:<path>`; scratch copies in `build/rv1c-g4f7-s1/branch/`, base and main
beside them):

| File | Branch (`5f7b8e966`) | Main (`62ba4d0b7`, now here) | Base (`df64c54c3`) | What the branch adds |
|---|---|---|---|---|
| `review/M3-T3c/README.md` | `b95e462a6` | `5d6de6ae1` | `119b2617f` | "M6-T1c owner update (2026-10-21)" (`Manifests3c.m6Ids`), at the end |
| `review/M3-T4a/README.md` | `6423b9b57` | `d1d7cbf86` | `dc8c67ac6` | "M6-T1c owner update (2026-10-21)" and "M6-T1c reviewer step, F2 and O1 after round 2 (2026-10-22)", at the end |
| `review/M3-T4a/run.sh` | `ef8562e52` | `b3facf259` | `f2d886c34` | check 10: its header item, the focus root `$fo` of three goldens, nine `Flow multi` groups (`m6`, `goldens`, `goldens4`, the alts) and check 10's block with its `--deep` re-lift |
| `review/M4-T2a/README.md` | `634797b91` | `f2f4073b5` | `ebe49b715` | "## M6-T1c owner update (2026-10-21)" (`goldens4.py` and review/M4-T2b's flags; the merge-step-(5) note), at the end |
| `review/M6-flake8/README.md` | `25fb74d16` | `6b4390df2` | `ee7c9cd8c` | "M6-T1c owner update (2026-10-22)" (the three class-path lines from review/M3-T1c), at the end |

A trial `git merge-file` of branch/base/main in scratch (`build/rv1c-g4f7-s1/trial/`) gives one conflict hunk in each file. In the four
READMEs, both sides appended at the end: main's M6-G4 step 6 section (M3-T3c, M3-T4a, M4-T2a) or its M6-flake8-f1 section and two
edited lines (M6-flake8), and the branch's paragraphs. In `run.sh` the one hunk is the two blocks inserted before `== 7-8.`: the
branch's focus root and main's planted document package (`$pd`). The `Flow multi` command merges by itself, with main's
`plantdoc.txt` group and the branch's nine groups. So step (3) keeps both blocks. It then checks that check 10's wanted lines
(`goldens same 3, …`, `goldens in full same 3, …`) still hold under main's `Flow goldens`, which now also prints a `document goldens`
line. review/M6-flake8's `run.sh` and review/M3-T4a's `tools/Flow.java` merge by themselves. Their merged forms (the branch's three
class-path lines beside main's `-Xbatch`; check 10's `m6` mode beside main's document count) are for step (3) to run alone.

**Between this step and step (3).** On this branch, review/M3-T4a runs main's `run.sh` against the branch's `Flow.java`, which has
no `document goldens` line (0 against main's 3), so the set is red until the merge (2) (inferred from the two files, not run). It has no check 10 until step (3). The READMEs lack this branch's
paragraphs until step (3).

**Observation: F5 is still open.** The brief says F2 and O1 are closed. O1 is repaired and F2's read line is closed (the section
below), but `docs/naming.md` still has no form for E2's conditional write-back to an `M(p)` argument, and main changed neither
`docs/naming.md` nor `frontend/emit`. So once step (3) puts check 10 back, review/M3-T4a fails it on `M6WriteBack` (F5) in the gate and
the affected deep, as on `5f7b8e966`, until builder-trusted's text and my Reemit4 step.

Root Gradle command (decision "M4-S3", item 11) before the record's commit: see the STATUS line. **Next:** the builder's merge of main
(2) (only `ExtractionMemoTest.java` to resolve), then step (3).

## F2 and O1 after round 2 (reviewer, 2026-10-22, lane L1 (cores 8,10); nothing timed)

**Precondition met.** Builder-trusted's text is committed (`bfbb76bfa`, "M6: naming: document E2's conditional boundary spelling"). It
adds two entries to `docs/naming.md`: `maybe<n>` under Names, and the line "A maybe-null path at a boundary (M6, E2)" under Roots and
snapshots. Nothing else in the texts, code or goldens changed. I started on `bfbb76bfa` (clean). I kept the first line
(`status: requested`), as the brief says.

**The property.** `docs/naming.md` is enough to write the emitter's M6 forms. A reader written from the text alone gives the product's
bytes in two places. The first is where E2's `M(p)` reaches a boundary use: a returned, stored or passed reference (`docs/ownership.md`
5.0 and 9). The second is where a marker method in S\* has a function despite its rejected entry (M6-T3b; naming's "Default-argument
markers (M6)" and "Which methods"; ownership 8).

### What I changed (reviewer paths only)

- **F2: review/M4-T4a's Reemit4, brought to the new line.** At a boundary use, an `M(p)` binding is now written as the text's line:
  `let maybeK ← if _root_.Java.isnull x then .ok _root_.Option.none else (do S₁; …; Sₘ; .ok Vₙ)`. The path's lines go inside the `do`
  without trailers, and the temporary is `maybe<n>` with the smallest free number. This covers a returned reference, a copy into a
  value-class field, a move of `M((A(s)))` (its operand `«#A<n>»` is `⟦t⟧` at the bare root) and a call argument. Any other use of the
  path still throws. Before this step, every boundary use threw.
- **O1: the readers of checks 1 and 7, brought to M6-T3b's rule.** review/M1-S1's `Reemit` (which Reemit3 and Reemit4 use for the head)
  puts a lifted marker method in S\* exactly when its rejected entry carries only the entry-only marker reason: `UNSUPPORTED_TYPE` with
  the marker's descriptor, and no `at` or `line` (ownership 8: "A marker method outside S\* has its own reasons, if any, that
  `UNKNOWN_EXTERNAL` at each such call, and the entry-only marker reason"). Such a helper is in no `No model` list and has no registry
  or Bridge entry. Its function has no marker parameter or variable. The marker's `Ljava/lang/Object;` no longer makes the record one
  of M4's, so Reemit3 writes a helper with a body of M2 itself. Reemit4 takes a helper's `writes` and `lean` from the checker's
  callable information (`CheckerFacts.callable`, ownership 9). It also holds the text's S\* to the set of methods the checker gives
  callable information for: they must be equal, or it throws.
- **Check 10 of review/M3-T4a** (new). Three documents in `documents/m6/`, lifted from `src/*.kt`; `--deep` lifts them again and wants
  the same bytes. `Flow m6` compares the product's five modules (in-process) with Reemit4 over the checker's facts, in full, and with
  Reemit3 given the checker's manifest. Check 10 also reads, in every gate, the three goldens that hold these forms, by check 1's and
  check 7's readers, plus six planted readings. `M6Read` is E2's read forms: arguments, returns, a copy and a move, with no step, one
  field step and two field steps, two maybe lines in one call, a program local `maybe1` (the temporary is `maybe2`), and a maybe-null
  result after a loop (E3). `M6Marker` holds a helper with a body of M2, two overloaded helpers (the suffix carries the marker's
  descriptor), a helper outside S\* and a constructor marker in S\*. `M6WriteBack` is F5.

### Results

- **review/M3-T4a `--deep`, alone:** check 1 gives `goldens same 1992, different 0, skipped 0, partial 1187`. Check 7 gives
  `goldens in full same 1992, different 0`, so **check 7 is all same (no different)**. Before this step it was 1990 same with 2 EXC.
  Checks 2 to 9 are ok, the three documents re-lift byte for byte, and the one FAIL is F5 (below). W129.4 s, 188.5 CPU s, 1-minute load
  8.0 to 10.0. Gate form alone: W20.0 s, 24.1 CPU s, the same one FAIL.
- **Check 10:** both readers equal the product on `M6Read` (Reemit4 in full, Reemit3 block by block) and on `M6Marker`. The three
  goldens are equal by both readers (`goldens same 3`, `goldens in full same 3`).
- **Power, in the set.** Every planted reading is seen. Testing the root instead of the local's snapshot differs on `M6Read` and on both
  goldens with a maybe line. Putting the path lines outside the `do` differs on `M6Read`. The reading before M6-T3b differs on
  `M6Marker` in both readers, and on `KRejects` in both checks' readers.
- **Whole-set plants, run and recorded.** I copied the review tree to `build/rv1c-fo/plant/review`, with every other set symlinked. In
  that copy, the no-op control fails 3 checks: two are copy-path artefacts (`objdocs.py` finds the repository root from its own path),
  and the third is F5. Three plants were then run in the copy:
  - Reemit4 spelling the temporary `mb<n>`: 6 FAIL, which is 3 more than the control (`M6Read`, check 7's reader on the goldens, a
    power line).
  - Reemit with no helper ever: 6 FAIL (`M6Marker`, and the goldens by both readers).
  - A registry entry for a helper, in both readers: 5 FAIL (`M6Marker`: Main, and `KRejects` by check 7's reader).
  A re-emitter that writes another spelling turns the set red.
- **review/M4-T4a alone:** ok, W14.9 s, 20.4 CPU s (sweep, 1-minute load 11.6). Its `--deep` is ok too: W31.4 s, 44.0 CPU s.
- **The other sets that compile the changed readers, each alone:** M1-S1 (W11.0 s), M2-T6a (W10.9 s; `--deep` ok, W53.1 s, 80.0 CPU s),
  M3-S1 (W7.4 s), M5-T1c (W10.7 s), M3-D2spike (W17.9 s) and M4-T4b (W20.1 s). All rc 0, at 1-minute loads 10.8 to 12.5.
- **`scripts/gate.sh --prove-reads M3-T4a`:** in the copy with only what the set declares, the result is the same as in the tree: one
  FAIL (F5), every other check ok. So the declaration covers check 10. Its line still reads "FAILED", because of F5.

### Findings

- **F2: the read form is closed.** The text's line gives the product's bytes on both goldens and on every read shape of `M6Read`.
- **O1: closed on this branch.** Checks 1 and 7 are green on `KRejects` (`copy$default`) and on `OwnKtDataCopyArray` (a helper outside
  S\*). Main's own `--deep` stays red there until this branch merges.
- **F5 (new; the rest of F2; the text is builder-trusted's): docs/naming.md gives no form for E2's conditional write-back.** Ownership 9,
  E2, says: "Write-back to an M(p) call argument … happens only in the present case". The text gives the write-back only as
  `let R := wb<n>` or as the replacement along the path ("Calls", case 3). Its new E2 line covers a read only. On an accepted method the
  emitter (main's, M6-T1e: `Translator.writeBack`, lines 742 to 751) writes this for `passFill`:

  ```
  let «#P0» ← if _root_.Java.isnull a then .ok «#P0» else (do let «#P0» := wb1; .ok «#P0»)  -- line 14
  ```

  Through a field step (`fillField`) it writes `(do let obj1 ← … putfield «#P0» … wb1; let «#P0» := _root_.Option.some obj1; .ok «#P0»)`.
  A reader cannot write either line from the text. The meaning is right: the model equals the JVM under the heap-shape monitor on
  `passFill`, `fillField` and `fillN` (8 inputs, null among them; one-off in `build/rv1c-fo/wbrun`). No golden holds the form yet, so the
  gate's goldens do not show it. The branch's flags make it reachable for any Kotlin caller that passes a nullable argument to a callee
  that writes it. **Fixture:** review/M3-T4a check 10, `documents/m6/M6WriteBack.ir.json` (from `src/M6WriteBack.kt`). Reemit4 throws
  there (`writeBackTo`: "docs/naming.md gives it no Lean form (F5)"), so check 10 fails until the text has the line. **Repair:**
  builder-trusted writes the conditional write-back into `docs/naming.md`, as the emitter writes it, so that no golden moves. That is the
  same owner and the same order as F2 under the operator's answer (a). Then my Reemit4 step reads it, and `M6WriteBack` must come out
  `reemit4 same`. F2 is not closed until then.
- **Observation (M6-T1e's O1, still open in the text).** E3's placeholder line, `let «#A<n>» := (_root_.Option.none : T)` at the
  method's entry for each kept allocation root when the method has an `M(p)` at a use, is still not in `docs/naming.md`. Reemit4 copies
  it in the product's form, as M6-T1e's review recorded. `OwnNullReturn`'s golden is now the first golden that holds it. F5's text step
  could pin it too. There is no fixture, since nothing differs.

**What I tried that did not break the read form:** two maybe lines in one call (`fld` numbered across both arms); a local named
`maybe1`; one and two field steps in the present arm; a copy from a nullable field into another; a move of a fresh array into a
nullable field; a returned nullable call result; a maybe-null result after a loop (E3); and, for the markers, the overload suffix with
the marker's descriptor, a constructor marker, and a helper outside S\* (`bad$default`: `UNKNOWN_EXTERNAL` beside the marker reason).
The checker's callable methods equal the text's S\* on all five documents (three probes and two goldens with markers).

**Scratch:** `build/rv1c-fo/` (`lift.sh`, `timed.py`, `sweep.sh`, `plant/`). **Next:** builder-trusted's F5 text in `docs/naming.md`,
then my Reemit4 step on it (check 10 green), then the merge of main.

## F2 naming repair: requested (builder-trusted, 2026-10-22, lane L1)

Diff range: `main...M6-T1c`. This request adds only F2's two entries in
`docs/naming.md`: Names' `maybe<n>` temporary and Roots and snapshots' E2
boundary line for `M(p)`. Implemented sections: PLAN 6.3; `docs/ownership.md`
5.0 and 9 (E2); `docs/naming.md`, Names and Arrays, narrow types and the
checker (M3), Roots and snapshots. The line follows the existing emitter,
including `_root_.Java.isnull`, `_root_.Option.none`, and `(do .ok V₀)`
when the path has no step. No source, test, fixture or golden changes.

The operator's option (a) is recorded as answered in STATUS, preserving the
question and round-2 record. The reviewer brings review/M4-T4a's Reemit4 to
these entries next, with O1 as already routed below. F2 is not claimed closed.
Round 2's approval of the earlier diff is retained below.

Foreground checks: `bin/achates fixtures golden
 tests/fixtures/kotlin/ownership/OwnNullReturn.kt
 tests/fixtures/review/M4/KRejects.kt` PASS, 2 IR / 2 manifests / 10 Lean
modules equal, zero missing/failures (W0.689 s); `./gradlew -q
:frontend:emit:test` PASS (W1.847 s, up to date); required item-11 root
command PASS (W2.843 s, up to date), no native-trace stop. The existing
post-activation lane-T gate remains green (147 rows / 124 sets on
`86fe3a2c2`, recorded below); this scoped L1 text repair runs no new
gate or affected deep. Standalone foreground T0 PASS, total ok (W6.8/180 s,
C8.0/f1.01 = judged8.0/S120 CPU s, Q2/1). Full command/timing records:
`docs/notes/m6-t1c-f2.md` and `docs/notes/m6-t1c-f2-data/`.

## Round 2: approved (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed)

**Precondition met.** I started on `51269b7f2` (clean). Round 1's approval stands ("Round 1: approved" below); the first line was
`status: requested`, range `main...M6-T1c`, as the merge continuations left it. Triage's activation is committed (`bed3dc3de`), and
so are steps (1) to (3) after it. The branch's last lane-T gate is recorded green after it: the STATUS line "M6-T1c · gate green on
lane T after the activation; round 2 next" ("Post-activation step (4) resumed" below). On `86fe3a2c2`, R12 passed (exit 0) and one
`make gate` ended `total ok`: 147 check rows and 124 review sets ok (21 memoized), with no cap failure, cancelled step or limit end.
Its wall time was over the budget (682.5 s of 600) and its judged CPU within its share (2,176.9 of 2,400 CPU s): green under
CLAUDE.md, not rerun. `51269b7f2` changes records only (STATUS.md, `docs/notes/m6-t1c-post-activation-step4-resume*`, this file).
Main (`df64c54c3`) is the merge base.

**The property** (round 1's, with the activation). The lifter writes into each kotlinc document exactly the flags that main's reader
(`frontend/kotlin`'s `MetadataFacts`) gives the analysed classes' members, after the IR's `this`, on lifted methods and on the class
records' instance fields, and no flag in a document of another compiler (6a, KN1 to KN3 and KN5). A call of L29's two-argument
signatures whose message is not a text entry is a refusal, never an end of the extraction (section 7). The activation adds: group N's
goldens are the texts' reading of its files, no other golden moves, and a method that a flag lets through is modeled as the JVM runs
it, with null at the flagged slot (`docs/ownership.md` 4, 5.0 and 9, KN4 and E1 to E3).

### What moved since round 1 (`53f6df2c5..51269b7f2`)

- **Trusted code: one merge resolution.** Since round 1 the branch has no commit of its own on `frontend/`, `lean/`, `scripts/`,
  `mutation/`, `generator/`, `conformance/` or the texts, only main's merges (`af530f0b3` after M6-T3b, `2ce93dcd1`, `34330bfb7`,
  `808e03a4d`). Its diff against main on those paths is round 1's byte for byte (index lines aside), except in `Lifter.java` and
  `Structurer.java`. Main's M6-T3b brought two of the three leftovers of "Carried from M5-S3" itself: `culprit` with each method's
  constants, and the structurer's constants API. So the branch's diff there shrank to a comment in `Structurer` and, in `Lifter.lift`
  (the M1 straight-line API), to the branch's form. The document takes the caller's constants (`List.of()` from the three-argument
  overload), where main computes `world.constants.records(methods)`. Both fail closed, as "Carried from M5-S3" asks ("take the
  document's constants or go"). The M1 API refuses every static read (main's `ConstantApiTest`,
  `historicalM1ApiStillRefusesStaticReadsRatherThanLosingConstants`), so its constants are empty either way. A record given to it is
  unused and fails V-CST-1 (the branch's `ConstantsDocumentTest`, `historicalLiftTakesAndValidatesConstantsInsteadOfDiscardingThem`).
  The gate's Gradle build ran both.
- **Texts.** The branch's lines of `docs/ir-spec.md` and `docs/ownership.md` are round 1's (F4's move in 6.1). Main brought two lines
  each of `docs/ownership.md` (decision "M6-T3b-F2", section 8) and `docs/fixture-format.md`. `docs/naming.md` did not change, so F2
  stands as stated. The diff touches no `docs/promise/**`. The branch's manifests use nine words (`clinit_ok`, `closed_world`,
  `disjoint`, `extracted_constants`, `in_range`, `no_oom`, `no_stack_overflow`, `nonnull`, `unshared`), and none is new.
- **The fixtures' class files.** `achates fixtures build --with-waiting` on HEAD gives 2,079 parts and 822 class files (819 at round
  1). The reader over them (`tools/Dump1c.java`) is `expected/flags-fx.tsv` byte for byte: the same 76 lines.

### The dry run's fix and the activation

- **Mismatch 1**, the dry run's only one (this reviewer's `ec7b3a286`): review/M6-F1, M6-F2 and M6-F4 pin the activated state. The
  post-activation gate ran them on the activated branch: ok, 12.5, 17.5 and 18.0 CPU s.
- **The activation** (`bed3dc3de`). In STATUS it writes a Done line for group N and removes 21 waiting lines. They are exactly the
  lines naming `M6-T1b, M6-T1e, M6-T1c, M6-T1d`: 16 file lines and the five review sets `review/M6-T1a/` to `M6-T1e/`. None is left,
  and no file of those five sets carries the marker, so their lines held nothing back. Under `tests/fixtures/expected` it adds 162
  files and changes none (`--name-status` gives only `A`). They are 20 builds (8 under kotlinc, the 6 Java twins under javac and ECJ),
  each with its IR, manifest, evidence result and five Lean modules, and two `JdkExternal_Template.lean` (the lateinit getters'
  `Intrinsics` callee). **No existing golden or stored result moved.** Every golden change has its stated reason: the activation of
  group N (`plan/M6-tasks.md`, M6-T1c, step 4).
- *Observation, no finding:* two of the 16 file lines name M6-F5's `java/spec/UnsupNelDetail.asm` and `kotlin/spec/UnsupNelDetail.kt`.
  They are on neither `main` nor this branch, since M6-F5 is not merged. The plan has the activation remove every group-N line, so
  M6-F5's own triage step will judge them with the flags. The dry run's (a) named them among its 16 files; it judged the 74 methods of
  the 14 that exist.

### The activated goldens, read against the texts

Each of the 20 manifests was read entry by entry, with its IR's flags. They agree with the texts.
- *kotlinc `KtBangBang`*: the eight functions are accepted. Each `T?` parameter is flagged (`bangTwoParams` both), and `!!` is L29's
  `check.nonnull`, a `Java.checkNonnull` before the use (`bangLen`: the parameter check, then the `!!`, then `arraylength`).
  `nonnull(a)` is listed for a flagged parameter: its first part is waived, its second stands ("Carried from M3-T9c").
- *kotlinc `OwnKtSafeCallField`*: `Holder.w` and `lenParam`'s `a` are flagged; both functions are accepted (a safe call refines
  the maybe-null, KN4 (c)).
- *kotlinc `OwnKtLateinitIs`, `OwnKtLateinitRead`*: a `lateinit` field's type is non-null, so it has no flag. `ready`
  (`isInitialized`) is accepted: it reads `w` and tests it, and the Lean keeps the test. The getters and `first` are refused by L29's
  `ldc` and `throwUninitializedPropertyAccessException`. The Java twins, which have no such check, are accepted.
- *kotlinc `OwnKtNonNullTypes`, `OwnKtPlatformJdk`, `OwnKtValFields`, `OwnKtInteropField`*: no flag (non-null types, and a platform
  type is its lower bound, KN1). All are accepted, with the Java twins' verdicts and words.
- The gate's `evidence --all` passed 12,563 of 12,563. Check 4 of the set now reads 1,992 IR goldens (496 kotlinc), 58 true flags, 0
  differences.

### The earlier findings, against their statements

- **F1, F3 and F4 stand.** Their code and pins have not changed since round 1. The post-activation gate ran review/M6-T5, M5-F3b,
  M3-T18 and M4-T3b: all ok. Check 5 of this set passes.
- **F2 is not repaired. It is still open, and still outside this diff.** `docs/naming.md` has no `maybe<n>` and no boundary line.
  `review/M3-T4a/run.sh --deep` on HEAD (W192 s, the other checks all ok) gives check 7 "goldens in full same 1990, different 2". Both
  are E2's boundary: `IllegalStateException` on `kotlinc/kotlin/ownership/OwnNullReturn` and `kotlinc/review/M4/KRejects`. The
  activation added no Lean golden with the form: only those two packages hold a `maybe<n>`. Its meaning holds against the JVM. Check
  6 below runs four `maybe1` lines of E2 (an argument, a return, a stored value, and a `$default`'s argument) against `jvm-run`, all
  equal, and a plant on one of them is seen. **The repair and its timing are as round 1 stated them:** builder-trusted writes the
  spelling into `docs/naming.md`, the reviewer brings Reemit4 to it, and it closes before the merge. STATUS "Needs a human", "M6-T1c
  F2", is unanswered.
- **O1, observation (main's, not this diff's; found while reading F2).** The same `--deep` run's check 1 gives "goldens same 1991,
  different 1": `kotlinc/review/M4/KRejects` "Funs.lean does not start with the head this reader gives". The reader lists
  `KRPair#copy$default` under "No model, rejected by the checker". The golden writes a function for it, because it is a marker method
  in S\*, as `docs/naming.md` "Which methods" says since M6-T3b. On **main's** own KRejects goldens, checks 1 and 7 are red alone. Check
  7 there raises `IllegalStateException: call of review.KRPair#copy$default(...) which has no function` (scratch run of review/M3-T4a's
  tools, `build/rv1c-r2/m3t4a`). So `make deep` has been red at review/M3-T4a on `main` since M6-T3b's merge (`de463bcd1`); the gate
  and the affected deep skip `--deep`. The repair is a reviewer's owner update to M6-T3b's section 8: review/M1-S1's `Reemit` head
  list and review/M4-T4a's `Reemit4` callable set take S\*'s marker methods. It belongs with F2's Reemit4 step. It is routed under
  "Failures under triage".

### The attack: group N's constructs with the lifter's own flags (filed: check 6 of `tests/fixtures/review/M6-T1c/`)

Round 1 held the flags to the reader. M6-T1e's set held the checker and emitter to the texts on hand-patched flags. Neither ran the
whole pipeline on flags the lifter writes, with null at the flagged slot, against the JVM. Nor was the plan's adversarial question
for this task answered by name (`plan/M6.md`: "a Kotlin declaration whose metadata says non-null while the bytecode can deliver null
(platform types, `lateinit`, Java interop) ... rejects or assumes correctly"). `probes/Act1c.kt` (package `review1c2`, no marker) has
53 concrete methods. They include: `!!` on nullable array, class and `Array<IntArray>` parameters; safe calls, `let`, an elvis and a
test; a nullable result and its callers (`?:`, `!!`); E2's three boundary uses of an `M(p)` binding; null and a fresh array stored in a
nullable field; a non-null field written; a `$default` of `null` beside M6-T3b's markers; and a boxed `UInt?`. The adversarial shapes
are a static `@JvmField` holding null, `Array<IntArray?>` rows, a nullable-bounded type parameter, a value class over a nullable
reference, a platform type, `lateinit` and a public parameter.
- The reader gives 18 flags (`expected/facts-act1c.tsv`). `achates extract --compiler kotlinc --closure` lifts 42 methods; their
  records and 5 fields carry exactly those flags (0 differences).
- Every verdict is pinned (`expected/act1c.txt`, 53 lines, `tools/act1c.py`), each read against the texts:
  - Accepted because of a flag: `passOn` (an `M(p)` argument to a flagged parameter), `passNull`, `maybeArr` (a null return, flagged)
    and its callers `useMaybe` and `useMaybeBang`, `storeN` and `clearV` (null into a flagged field), and `callsDfltArg`. The last
    calls `dflt$default`, a marker method in S\* whose `null` store reaches `dflt`'s flagged parameter.
  - Refused by the texts: `callsDflt` is `NULL_ELEMENTS`, because the `$default` has no fact (KN2), so the caller's `null` for its
    reference parameter is unflagged. `idN` is `ALIAS_RETURN`; the constructors storing a parameter are `ALIAS_STORE`; `uBox` is
    `UNSUPPORTED_TYPE:Lkotlin/UInt;` (a boxed `UInt?` is a platform class); `NV#constructor-impl` and `unbox-impl` are
    `NULL_ELEMENTS` (no return fact, as round 1 read for `Kn12`).
  - **The adversarial question: every shape is refused, or accepted under a word that excludes the null.** `readNil` keeps L38's
    `CLINIT_SIDE_EFFECT`, since a static field has no slot (KN3). `rowLen` is accepted under `nonnull(m)` (rows are non-null, D12), and
    `storeRowNull` and `callsRowNull` are `NULL_ELEMENTS`. `bounded` is accepted under `nonnull(x)` (a nullable-bounded type parameter
    gets no flag) and `callsBoundedNull` is `NULL_ELEMENTS`. `nvLen` is accepted under `nonnull(v)`, and `callsNvNull` is refused
    through `constructor-impl`. `plat` (`IntArray!`) is accepted, a fresh array. `Late1c#<init>` is `NULLABLE_FIELD` (field-nonnull),
    and `isSet` is accepted under `nonnull(this)`, whose second part excludes the unset field. `pub` is accepted, with its
    `checkNotNullParameter` modeled.
- Power: the same document with every flag cleared (main's lifter) moves 14 verdict lines; e.g. `passNull` becomes `NULL_ELEMENTS`, and
  `storeN` and `clearV` become `NULLABLE_FIELD`.
- `--deep`: every accepted method but the object's private constructor (24) goes through `achates lean`, `lake build` and `achates
  run`, against `achates jvm-run --heap-check` with the manifest's writes. Over `tools/act1c.tsv` (61 inputs, `null` at each flagged
  slot) the model equals the JVM, NullPointerExceptions included, and the monitor is quiet. Plant: `passOn`'s E2 line with its arms
  swapped (a non-null argument passed on as `none`) is seen.

The set alone on HEAD: **46 checks pass** (the gate form, W14.6 s, 27.6 CPU s at load 9). `--deep` **78 pass**, W177 s, and
`scripts/gate.sh --prove-reads M6-T1c` passes with only what it declares. Check 4's floors are raised to the activated state (496
kotlinc goldens, 58 flags). README updated.

### Tried, and nothing broke

- Main's three merges since round 1 for a lifter conflict that merge-tree does not show. None changes `frontend/kotlin`,
  `KotlinFlags`, `ClassSet` or `TypeRows`, and the fixtures main added have flags equal to the reader's (above).
- `Act1c`'s whole pipeline: the flags, the verdicts and the model against the JVM (above). The four E2 lines of its package are the
  form that F2 asks the text to spell.
- The activated Lean read by hand at `KtBangBang#bangLen` and `OwnKtLateinitIs#ready`: the checks and the null test as the texts say.

**Verdict: approved.** The activation is the plan's step 4, and the dry run's fix landed before it. No earlier finding's repair has
moved, and no filed fixture of this set fails. No golden moved without its stated reason (the activation's 162 added files; nothing
existing). The diff does not touch `docs/promise/**`, and no `assumes` word is new. F2 stays open, outside this diff; it must close
before the merge, as round 1 said. O1 is main's. **Next:** builder-trusted's affected deep on lane T (12 GB), then F2's text and the
reviewer's Reemit4 step (O1 with it), then `ops/finish`.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit: rc 0, W4.4 s (up to date), no
output, no M6-flake3 stop.

## Round 2: waits again; R12 red in the key-proof reader, no lane-T gate after the activation (reviewer, 2026-10-22, lane S2 (cores 16–19); no verdict)

**The precondition does not hold.** I checked on `a36772c7f` (clean).
- Round 1's approval stands ("Round 1: approved" below). The first line is `status: requested`, range `main...M6-T1c`.
- Triage's activation is committed (`bed3dc3de`, `evidence --all` green), and so are steps (1) to (3) after it (`629eda8c9`,
  `2ce93dcd1`/`22fd8b537`, `3f90831a0`).
- Builder-trusted merged main `b527281c6` (Merge C1-S4-f1) at `34330bfb7`; main is an ancestor of HEAD. Rule 5's STATUS reading is
  its own commit, `d61c41db6`.
- R12 (`scripts/gate.sh --prove-keys`) on `d61c41db6` exits 1 ("Post-activation step (4)" below). The baseline report is refused at
  `scripts/gate.sh:1402` ("unexpected conformance row") on the CLI's `no case file yet (14)` notice. `make gate` did not run, and
  there is no line "M6-T1c · gate green on lane T after the activation; round 2 next".

So round 2 waits. There is no verdict and no fixture filed, and the first line stays as it is.

**Whose the red is (read, not repaired).** `git diff main...HEAD` touches neither `scripts/gate.sh` nor `conformance/` nor
`ConformanceCommand.java`; in `frontend/cli` it changes only `ExtractionMemo.java` and its test. The fourteen operations are main's
(M6-T2e: `frontend/conformance/.../Ops.java`, `JdkInstruction.java`), and main's `conformance/cases` has no file for any of them.
I infer, without running it, that main's own R12 meets the same refusal. It belongs to the untrusted builder's report reader (or to
M6-F3's cases). It is not this branch's lifter and not a reviewer set, so it is no finding against M6-T1c.

**What main's C1-S4-f1 brought, checked for a merge conflict merge-tree does not show** (the lesson of the first wait, above):
- Since `f6977ba1e`, both sides changed only `STATUS.md`, `docs/runs/M6.md` and `tests/fixtures/CATALOG.md`.
- Main added review/C1-S4-f1, changed review/M4-T6 (`tools/probes/Calls5.java`, `Jdk5.java`), and added one Kotlin fixture,
  `kotlin/ownership/OwnArraycopyRowsMayOverlap.kt`. Its source has no nullable or unsigned type (`Array<IntArray>`, `IntArray`,
  `Int`, `Unit`), and its IR golden has every flag false. I did not run the reader on its class file.
- No set this branch changes reads review/M4-T6; only review/M3-T6 and review/M4-T6 itself name it.
- Alone on HEAD: review/M6-T1c 32 of 32 ok (W9.5 s, 17.2 CPU s); review/M4-T6 all ok, the gate part (W12.6 s, 16.9 CPU s).

F2 is still open. Since `f6977ba1e`, main has changed none of `docs/naming.md`, `frontend/emit`, `docs/ir-spec.md` and
`docs/ownership.md`.

The root Gradle command ran first, in the foreground: rc 0, W4.0 s, no output, no M6-flake3 stop. Nothing timed ran.

**Next:** the untrusted builder's `keys_rows` handoff (or the person's call on it), then builder-trusted's R12 and lane-T gate;
then round 2.

## Step (3) after the activation: review/M6-flake8's class path; builder-trusted's gate next (reviewer, 2026-10-22, lane S1 (cores 12–15); no gate, no verdict)

**Precondition met.** I started on `22fd8b537` (clean). Builder-trusted's step (2) is committed: merge `2ce93dcd1` (main `f6977ba1e`,
an ancestor), record `22fd8b537`. No merge is in progress. The root Gradle command (`./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`) ran first, in the foreground: rc 0, no output, no M6-flake3 stop.

**The property.** review/M6-flake8 compiles this branch's review/M3-T1c `Judge.java` (`withFacts` plus `jvmFirst`, blob `b425d60a5`)
over the class path the text gives it. The product reads a kotlinc class's metadata through `frontend/kotlin` with the pinned
`kotlin-metadata-jvm` (docs/ir-spec.md 6a, KN1). Every check, count and plant of the set stays as approved in M6-flake8's round 1, so a
wrong model or a wrong charge still turns it red.

**Reproduced first.** On the merged branch, before the change: rc 1 in W2.1 s, "the kit and the tools do not compile", 5 errors
(`package achates.kotlin does not exist`, `Judge.java` 437, 441, 448, 460, 470). This is the failure recorded in "Round 2: waits" below.

**The change.** In `tests/fixtures/review/M6-flake8/run.sh` I added review/M3-T1c's three lines (its `run.sh` 76 to 78, with the set's
own name in the message). The install's `kotlin-[0-9]*.jar` is required: the set exits 1 with "FAIL no kotlin jar" without it.
`kotlin-metadata-jvm` joins the jar loop, as in review/M3-T1c. The file is `build/rv1c-r2wait/flake8-run.fixed.sh` byte for byte. I
also added one README paragraph ("M6-T1c owner update (2026-10-22)"). No other line changed. No set reads this one, and neither set has
a `reads` declaration.

**Alone, on the branch** (load 2.0 to 2.9; CPU is user + sys of the children):

| Set | rc | W s | CPU s | What it gave |
|---|---|---|---|---|
| review/M6-flake8 | 0 | 21.2 | 29.5 | Charge8 model 57,145 checks, 0 failed; C1/C2 14,875 each and interp 1,245, 0 failed; Power8 15 + 3 plants, 0 missed; the 5 Judge plants caught (5 to 160 failed checks) |
| review/M3-T1c (the gate's form) | 0 | 10.0 | 23.5 | all ok; kotlinc skipped as in the gate (no `KOTLIN_LIB`) |
| review/M3-T1c with `KOTLIN_LIB` | 0 | 10.9 | 32.8 | `Kt` lifted 15, 407 runs, 1 model skip, 0 mismatches; `Kt.ir.json` byte for byte |

M6-flake8's numbers are the ones its README gives (21 s, 29 CPU s), and it is not timed.

**Whole-set plants** (`build/rv1c-s3/plants.sh`; a scratch root with every worktree entry symlinked, copies of the two sets, and the install's `lib`
as a directory of symlinks to its jars; rebuilt for each plant):

| Plant | rc | What turned it red |
|---|---|---|
| control (nothing planted) | 0 | all ok, W21.6 s |
| review/M3-T1c's `Judge.java` with plantj8's `rows-at-zero` charge | 1 | `Charge8 model` fails, e.g. `Mk8#m3I [0, 1, -1]`: the charged run allocates 1, HotSpot 0 |
| `x` and `z` swapped in `Depth#cubeMiddle`'s allocation in review/M3-T1c's `expected/javac/Depth.ir.json` (a wrong model of a count) | 1 | `Power8 Depth` reports 2 of 15: the control `none` is caught (5 mismatches), and `0:swap2` is missed because it swaps them back (checked with run.sh's filter of "new caught" lines removed in the copy) |
| no `kotlin-0.1.0.jar` in `lib` | 1 | "FAIL no kotlin jar (frontend/kotlin, the metadata reader)" |
| neither kotlin jar | 1 | the same line |
| no `kotlin-metadata-jvm` (for the record) | 0 | as in review/M3-T1c's loop, it is optional. This set lifts only javac and assembler classes, and KN1 reads metadata only for an all-kotlinc document |

The scratch root has been removed. No fixture was filed and there is no verdict: round 1's approval stands, F2 is still open, and the
first line stays `status: requested`.

**Next:** (4) builder-trusted: rule 5's STATUS commit, R12 and the lane-T gate. Then round 2.

## Step (2) after the activation: main merged (builder-trusted, 2026-10-22, lane S1; no gate)

Reviewer step (1) is committed at `629eda8c9` / `cb5dd5cf2`. The
clean merge preview names no file. `git merge --no-edit main` creates
`2ce93dcd1`, merging `f6977ba1e`; its tree is exactly Git's automatic
tree, with no change of this session's own. Lift, structure and Kotlin
module checks pass, exit 0 (up to date; retained reports have no failures).
Rule 5's STATUS reading finds no obsolete union-restored line: main
removed zero lines since the preceding merged main. The audit and the
step-(2) handoff are committed separately from the merge.

The root Gradle/T0 results and complete merge/audit records are in
`docs/notes/m6-t1c-post-activation-step2.md`. This is the scoped merge
step, with the existing requested range and implemented spec sections
retained. Reviewer step (3), then step (4)'s lane-T R12/gate, then round 2
remain next; no new verdict or gate-green claim is made here.

## Step (1) after the activation: review/M3-T1c's README done; builder-trusted's merge of main next (reviewer, 2026-10-22, lane S1 (cores 12–15); no gate, no verdict)

This is step (1) of the order in "Round 2: waits" below. I started on `4a629136e` (clean). Main was still `f6977ba1e`, as in that
record. Before the change, `git merge-tree --write-tree --name-only HEAD main` exited 1 and named one file,
`tests/fixtures/review/M3-T1c/README.md` (mine; content conflict). It auto-merged `STATUS.md`, `docs/runs/M6.md` and
`review/M3-T1c/tools/Judge.java`.

**The README (`629eda8c9`, committed alone).** It is the recorded candidate, blob `3a0d19bfe`: main's bytes (`d2f26f1d2`), with the
branch's "M6-T1c owner update (2026-10-21)" paragraph and one blank line put in before the merge base's last paragraph ("M6-T1e
reviewer step (2026-10-20)"). Main's M6-flake8 paragraphs are the tail, word for word.
- Every `+` line of `git diff de463bcd1 HEAD` (2) and of `git diff de463bcd1 main` (64) is in it, and the base's lines are kept in
  order.
- The form in date order (main's bytes, then the paragraph last) still conflicts: `git merge-file` rc 1. Both sides append after
  the base's last line.
- A probe commit on a temporary index (`5023ee704`, HEAD unmoved) merged with rc 0 before the commit.
- The hook's t0 was ok: W13.9 s, C16.6, f 1.77 (load 11.5).

**The merge preview after the commit** (HEAD `629eda8c9`, main `f6977ba1e`):

```
$ git merge-tree --write-tree --name-only HEAD main
d3c1b4d0642291361adbe97ce4ed7952fcb18542
rc=0
```

No file is named. In tree `d3c1b4d06` the README is `3a0d19bfe`, the same bytes as this branch's, and `Judge.java` is `b425d60a5`
(the branch's `withFacts` plus main's `jvmFirst`), as recorded below.

**Still open, for step (3).** On the merged tree, main's `review/M6-flake8` does not compile that `Judge.java`: its class path has no
`kotlin` jar and no `kotlin-metadata-jvm`. Merge-tree cannot show this. The repair is tested (`build/rv1c-r2wait/flake8-run.fixed.sh`,
3 lines), and I make it after builder-trusted's merge.

**Next:** (2) builder-trusted merges main, without a gate. (3) I add M6-flake8's class-path lines and a README line, then run
M6-flake8 and M3-T1c alone. (4) Builder-trusted does rule 5's STATUS commit, R12 and the lane-T gate. Then round 2.

The item-11 command (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) ran once in the foreground before this record:
rc 0, no output, no M6-flake3 stop. Nothing timed ran. The first line stays `status: requested`.

## Round 2: waits for the post-activation lane-T gate (reviewer, 2026-10-22, lane S2 (cores 16–19); no verdict)

**The precondition does not hold.** I checked on `033d9cd3d` (clean).
- Round 1's approval stands ("Round 1: approved" below). The first line has been `status: requested` since the merge continuation.
- Triage's activation is committed (`bed3dc3de`, `docs/runs/M6.md` "M6-T1c — activation"), with `evidence --all` green.
- No lane-T gate ran after it. Builder-trusted's continuation (`033d9cd3d`, "Post-activation lane-T checks" below) stopped at
  main's merge preview: main is now `f6977ba1e` (Merge M6-T2e, after `2d94b40c1` Merge M6-flake8). The one conflict is in my
  `review/M3-T1c/README.md`. So no R12 or `make gate` ran, and no line "M6-T1c · gate green on lane T after the activation; round 2
  next" exists.

So round 2 waits. There is no verdict and no fixture filed, and the first line stays as it is.

F2 is still open. Since `de463bcd1`, main has changed neither `docs/naming.md` nor `frontend/emit`. It added only conformance cases,
review/M3-T1c and review/M6-flake8.

The root Gradle command ran first, in the foreground: rc 0, W6.9 s, no M6-flake3 stop.

**Tested, not committed: the README.** The candidate takes main's bytes (`d2f26f1d2`) and inserts, before the merge base's last
paragraph ("M6-T1e reviewer step (2026-10-20)"), the branch's "M6-T1c owner update (2026-10-21)" paragraph and one blank line. Main's
M6-flake8 paragraphs stay as the tail. Both sides append after the base's last line, so git needs one unchanged base line between the
two insertions.
- The candidate's blob is `3a0d19bfe`; its probe commit was built on a temporary index, with HEAD unmoved.
- `git merge-tree --write-tree --name-only <probe> main` exits 0 (tree `b4e2f5814`).
- The merged README is the candidate byte for byte, and every `+` line of both sides from `de463bcd1` is in it.
- Its one cost is order: the 2026-10-21 paragraph sits before the 2026-10-20 one. The other form is the one used after C1-N1:
  main's bytes before the merge, then the paragraph appended in date order after it.

**Found while testing (a merge conflict merge-tree does not show; the reviewer's, not this diff's):**
- `review/M3-T1c/tools/Judge.java` merges without a conflict: the branch's `withFacts` (`0cdf50491`) and main's `jvmFirst`
  (`903c2a018`) become `b425d60a5`.
- But main's new set `review/M6-flake8` compiles that file with the kit. Its class path (`run.sh` line 65: `jackson-core ecj
  kotlin-stdlib`) has neither the install's `kotlin` jar nor `kotlin-metadata-jvm`.
- I tested on a scratch root, `build/rv1c-r2wait/root`: this worktree symlinked, with review/M3-T1c and review/M6-flake8 taken
  from the merged tree. There M6-flake8 fails, rc 1 in W3.1 s: "the kit and the tools do not compile", 5 errors `package
  achates.kotlin does not exist` (`Judge.java` 437, 441, 448, 460, 470). The gate after main's merge would be red there.
- The repair, tested: M6-flake8's `run.sh` gets the class-path lines that review/M3-T1c's `run.sh` got in the owner update
  (lines 76 to 78): the install's `kotlin-[0-9]*.jar`, required, and `kotlin-metadata-jvm` in the jar loop
  (`build/rv1c-r2wait/flake8-run.fixed.sh`, 3 lines).
- With that repair the set is all ok: Charge8 0 failed on the model and on the C1, C2 and interpreter JVMs; Power8's 15 + 3
  plants, 0 missed; all 5 Judge plants caught. W29.3 s, C32.7 raw CPU s at load 8.8.
- review/M3-T1c on the merged tree is all ok in the gate's form (W15.9 s, C25.2 s), and with `KOTLIN_LIB` set too. Then `Kt`
  goes through `withFacts` and `jvmFirst` together: lifted 15, 407 runs, 0 mismatches, `Kt.ir.json` byte for byte (W17.6 s,
  C33.9 s).
- No other set compiles this `Judge.java`.
- `review/M6-flake8` exists only on main, so its `run.sh` can change here only after the merge. An added file on the branch
  would be an add/add conflict, and a merge commit cannot carry a reviewer path that differs from git's merge.

**The order this gives.**
1. Reviewer: the README, as above (one commit); merge-tree clean.
2. Builder-trusted: merge main, without a gate.
3. Reviewer: M6-flake8's class path and a README line; then M6-flake8 and M3-T1c alone.
4. Builder-trusted: rule 5's STATUS commit, R12 and the lane-T gate.

Then round 2. Nothing timed ran in this session.

## Step after the dry run (reviewer, 2026-10-22, lane S1 (cores 12–15)): the three mismatches done; the activation next

**Precondition met.** Triage's dry run is committed (`5c077555b`; `docs/runs/M6.md`, "M6-T1c — dry run"; raw output in
`docs/runs/M6-T1c-dry/`). Its one mismatch is the reviewer's: `review/M6-F1`, `review/M6-F2` and `review/M6-F4` fail only in their
waiting-line and golden sections about group N, which the activation changes by design. The dry run's scratch activation,
`build/m6t1c-dry`, is still under `build/`, so the sets ran against it. It is a one-commit repository of `4c98c86e4`'s tree with
the candidate STATUS (M6-T1c's Done line in, the 21 lines naming M6-T1b, M6-T1e, M6-T1c, M6-T1d out) and the activation's 80 new
golden files. I only read it; nothing in it was written (its `git status` is empty after every run). This branch's head was
`5c077555b`, clean. The first line of this file stays `status: requested` (round 1's approval stands; F2 is still open). This step
changes no product code, fixture, golden or stored result: only the three sets' files, this record and STATUS.

**The property.** Each of the three sets pins what the texts give for the tree after group N's activation, as the clone shows it.
Nothing it checked before is loosened: a waiting line over a file of the set, a missing golden of any kind, and the state before
the activation each turn the set red. Each of those was planted, run and is recorded below. The rule: `plan/M6-tasks.md`, "Waiting
fixtures" ("Each group's last activation commit writes its Done line and removes its lines"). The M6-S1 comment in `STATUS.md`'s
section says the same for this group: "Group N's lines name M6-T1b, M6-T1e, M6-T1c, M6-T1d, and M6-T1c's activation commit
removes them". M6-T1d's line is under "Done this milestone".

**Reproduced first.** The three sets with their committed tools on the clone gave rc 1 each, with the dry run's FAIL lines exactly.
M6-F1: 2 lines. M6-F2: 30 lines, plus five plants that no longer apply and one not caught. M6-F4: 2 lines, plus two plants that no
longer apply.

### review/M6-F1, check 4 (`tools/catalog6.py`)

- **Group N moves to group none's rule.** `KtBangBang` has no waiting line, and under every compiler of its header it has an IR,
  manifest, evidence and Lean golden.
- **Stronger than before, in two ways.** The tool now looks for all four goldens of every build of the seven, where it looked only
  for the manifest. It also counts a directory line over a file as that file's waiting line (`docs/fixture-format.md` 3.1: "A
  fixture part under the path is judged only once …"). Before, a line was read only under the file's own path.
- **Plants.** The tool had none; it has 13 now (`--plant`, which `run.sh` greps by count):
  - KtBangBang's line back, as M6-S1 wrote it;
  - a line naming M6-T1c alone;
  - a line for a group-none file;
  - a directory line over `kotlin/tricky/`;
  - the catalog row marked group none;
  - each of KtBangBang's four goldens gone, then all four;
  - the whole state before the activation (the line back and no golden);
  - two group-none goldens gone (ecj `UnsupSwitchPattern`'s evidence result, kotlinc `KtNamedArgs`'s Lean package).
- **`reads`** declares KtBangBang's IR, manifest, Lean and evidence result, since check 4 reads which exist.
- **Unchanged:** checks 1 to 3 and 5. Checks 1 and 2 still judge the six group-none files only.

### review/M6-F2, check 5 (`tools/catalog8.py`)

- **Group N joins groups none and D** (`ACTIVE`). None of the 29 files waits, a directory line counts as above, and each has its
  four goldens under every compiler of its header: 18 new builds for group N.
- **Plants moved.** The four plants that were anchored on group N's lines (a line for a group-none file, a group D line back, all
  ten back, a group N file waiting for M6-T3b) now put their line first in the section, whichever lines are left in it. "A group-N
  waiting line dropped" is now "back". "A golden for a waiting file" is now "a group-N golden missing".
- **Six plants are new:**
  - all twelve group N lines back;
  - a group N evidence result gone (ecj `OwnKtInteropField`);
  - a group N Lean package gone (javac `OwnKtPlatformJdk`);
  - every group N golden gone;
  - the whole state before the activation (the twelve lines back and no golden);
  - a directory line over `java/ownership/`.
- That makes 23 plants, up from 17; `run.sh` greps the new summary and count.
- **`reads`** declares the 18 builds' goldens.
- **Unchanged:** checks 1 to 4, 6 and 7 still judge the seven group-none files only.

### review/M6-F4, check 3 (`tools/catalog7.py`)

- **`OwnKtLateinitIs` moves to the eleven's rule:** no waiting line (a directory line counts), and its four goldens. The check
  takes the golden list as an argument now, so golden plants run in memory.
- **Plants moved.** "The waiting line of OwnKtLateinitIs dropped" is now "back". The line for a judged file (`OwnKtRequire`) now
  goes first in the section.
- **Nine plants are new:**
  - a line naming M6-T1c alone;
  - a directory line over `kotlin/ownership/`;
  - each of its four goldens gone, then all four;
  - the whole state before the activation;
  - a judged file's Lean package gone (`OwnKtPair`).
- That makes 15 plants, up from 6.
- **`reads`** declares its goldens.
- **Unchanged:** checks 1, 2 and 4.

### Runs, each set alone

Each set ran from the root it judges as the working directory, as the dry run ran its sets: `bash
<worktree>/tests/fixtures/review/<set>/run.sh .` with the worktree's tools. Timed with python's `getrusage`
(`build/rv1c-dry/timed.py`); raw CPU seconds, no probe factor. The 1-minute load was 1.0 to 11.1 over the session (other lanes).

| set | clone, committed tools (reproduction) | clone, new tools | the branch (before the activation) |
|---|---|---|---|
| M6-F1 | red, as the dry run: W10.9, C21.4 | **ok**, 13 plants: W10.7, C20.3 | red, as pinned: check 4 only (the line, the four missing goldens); W10.9, C21.5 |
| M6-F2 | red, as the dry run: W18.0, C27.6 | **ok**, 23 plants: W19.2, C28.9 | red, as pinned: check 5 only (30 lines: twelve lines, 18 builds without goldens); W18.5, C28.1 |
| M6-F4 | red, as the dry run: W19.3, C29.4 | **ok**, 15 plants: W20.3, C30.6 | red, as pinned: check 3 only (the line, the four missing goldens); W19.6, C29.8 |

- **CPU.** On this lane the committed tools cost about 1.8 times triage's lane-T figures for the same output (11.9, 16.0 and 17.0
  CPU s in `b-sets-alone.tsv`). The new tools cost the same as the committed ones here, within the run-to-run spread, so the plants
  add nothing measurable. Every figure is under the 60 s cap. None of the three has a wall-clock check, so none is a timed set.
- **`--prove-reads`.** I made a copy of the clone (`build/rv1c-dry/act`, by tar, not hardlinks) with the three new set
  directories. There, `scripts/gate.sh --prove-reads M6-F1 M6-F2 M6-F4` reports "passes with only what it declares" for each set
  (W83.8, C90.2).
- **No other set reads these files.** A grep of `tests/fixtures/review` and `scripts` finds no other reader of the three tools or
  directories. None of the three sets' files carries the fixture marker, so no fixture listing moves.
- **On the branch** a declared output that has no golden yet is an error of the set's step (`scripts/review-reads.sh`: "a golden
  that does not exist … the step of the set fails"). So before the activation the three sets fail in a gate at their reads as well
  as in their checks. That is M6-T3b's precedent (its mismatch 4), and the activation is the next step. The hook's `make t0` runs
  no review set.

### Plants on real files (the activated copy `build/rv1c-dry/act`, each set run whole, then the file restored)

| set | plant | result |
|---|---|---|
| M6-F1 | KtBangBang's waiting line back in STATUS.md, as M6-S1 wrote it | rc 1; check 4: "group N but a waiting line names [M6-T1b, M6-T1e, M6-T1c, M6-T1d]" |
| M6-F1 | `lean/kotlinc/kotlin/tricky/KtBangBang` moved aside | rc 1; check 4: "group N without its kotlinc goldens ['lean/…/KtBangBang']" |
| M6-F2 | kotlin `OwnKtInteropField`'s waiting line back | rc 1; check 5: "(group N) waits for 'M6-T1b, M6-T1e, M6-T1c, M6-T1d', wanted None" |
| M6-F2 | kotlinc `OwnKtValFields.evidence.json` moved aside | rc 1; check 5: "(group N) lacks goldens: ['evidence/…/OwnKtValFields.evidence.json']" |
| M6-F4 | OwnKtLateinitIs's waiting line back | rc 1; check 3: "a file of group N, has a waiting line (M6-T1b, M6-T1e, M6-T1c, M6-T1d)" |
| M6-F4 | kotlinc `OwnKtLateinitIs.manifest.json` moved aside | rc 1; check 3: "OwnKtLateinitIs lacks goldens: […manifest.json]" |
| all three | the state before the activation: the branch itself | red, as in the table above |
| all three | the in-memory plants of the three tools (13, 23, 15) | 51 of 51 caught on the clone |

After each plant, a byte comparison of the restored file against the clone's printed "restored". The copy's `git status` then
shows only the nine changed set files.

### Tried, and nothing broke

- The clone's eight remaining waiting lines are all review-set directories (groups U, S, B). None of them covers a file of the
  three sets, so the new directory check passes on the clone. Each tool's directory plant shows that it would catch one.
- `--deep` was not run. Its checks regenerate and re-judge the group-none files' goldens, and the dry run moved none of those
  ("no existing golden or stored result moved").
- This step does not judge the content of group N's new goldens. They are the activation's, and the dry run's (a) and (b) judged
  them (74 group-N methods, 74 pass; `evidence --all --update` 12,551 pass).

**Observation for the activation (not this step's verdict).** `main` moved after the dry run checked it, to `2d94b40c1` (Merge
M6-flake8, 2026-10-21 18:17 -0700). It changes only review/M3-T1c (`Judge.java`'s `jvmFirst`, `plant8.sh`, `DocPlant8.java`,
README), the new set review/M6-flake8, records and STATUS. It does not touch STATUS's waiting section or anything the three sets
read. `git merge-tree --write-tree HEAD main` exits 1 on one file, `tests/fixtures/review/M3-T1c/README.md` (a reviewer file):
both sides append a paragraph after the base's last line. This branch's is "M6-T1c owner update (2026-10-21)", main's the M6-flake8
reviewer step. `Judge.java` and STATUS merge without a conflict. Whether the activation waits for main's merge is the activation
owner's call. The README resolution is main's bytes plus this branch's paragraph, the form of the earlier merge steps
("Merge step (5) after M6-T3b" below).

**Done.** The three sets are brought to the activated state and to the texts, with no finding against builder-trusted. **Next:**
the activation (triage), run once. On its tree the three sets should be green, as they are on the clone.

### Post-activation step (4) resumed: lane-T gate green; round 2 next (builder-trusted, 2026-10-22)

Committed activation `bed3dc3de` has green `evidence --all`, and steps
(1)–(3) are ancestors. Main `df64c54c3` (M6-F3's fourteen cases) merges
cleanly at `808e03a4d`, exactly the preview tree; no file named. Separate
rule-5 STATUS audit `86fe3a2c2`: 78 additions / 22 deletions versus main,
zero main removals or obsolete union-restored lines; all 157 main additions
retained, no cleanup needed. Required item-11 commands, standalone T0s and
normal merge/audit hooks pass. Module acceptance PASS, W0.353 s, up to date.

R12 **PASS, exit 0**, once in the foreground on `86fe3a2c2`, W420.670 s
(04:08:43.699 to 04:15:44.370 UTC), nothing else timed beside it. Baseline:
80 methods, 139 operations, 4 packages; the prior missing-case notice is gone.
All nine plants complete with zero kept results differing from fresh runs.
The deliberately wrong arithmetic and renamed-operation build errors in the log
are the expected plants; the proof's final line confirms every retained result
matches a fresh run. Load start/end 1.05/5.62 (1-minute); lane T unchanged.

One foreground **`make gate` PASS, exit 0 (`total ok`)** on `86fe3a2c2`,
04:15:53.115 to 04:27:16.158 UTC. All **147 check rows / 124 review sets**
ok, **21 memoized** (126 fresh); no failed row, set over cap, cancellation,
reader refusal or wall-limit end. Tier **W682.5/1800 s**, budget 600 s;
**C2176.9 CPU s, f1.00, judged2176.9/S2400 CPU s, Q4/1**. Wall exceeds
600 s, judged CPU is within its share: green under CLAUDE.md / PLAN 10.3(8),
no rerun. Command W683.041 s. Probe factors 1.00–1.19 across 25 readings;
load start/end 5.57/4.46 (1-minute), 7 GiB, CPUs `0,2,4,6`, nothing else
timed beside the gate.

Conformance: 139 operations, zero failed. Differential: 14,453 methods in
1,403 units, 2,844,277 rows, zero mismatches/timeouts/crashes/errors, 14,273
memoized methods. Evidence: 12,563/12,563 pass; 1,992 saved results equal,
zero stale/missing. All three activated catalog sets and this task's review
set pass. No MutationNativeTraceTest / known native-trace stop occurred.

The scoped gate step is **Done** in STATUS, with the required line
"M6-T1c · gate green on lane T after the activation; round 2 next".
First line `status: requested`, diff range `main...M6-T1c`; round 1's
approval, F2 and earlier records are retained. This is a builder's gate
handoff, no new review verdict. Round 2 is next. No affected deep is run
in this scoped continuation and no finding is repaired.

Implemented sections remain PLAN 3.3, D12, 6.1, 7; `docs/ir-spec.md` 6a
(KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11; `docs/ownership.md`
5.0, 6.1, 6.2; `docs/naming.md` E1–E3; `plan/M6.md`, "Carried from M5-S3".
Full exact logs/timings/load/lane metadata and commit checks:
`docs/notes/m6-t1c-post-activation-step4-resume.md`. Appendable T1 entry
for triage: `docs/notes/m6-t1c-post-activation-step4-resume-run-entry.md`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.8      0.5
achates fixtures build                       ok                  1.0   1795.4      1.9
achates fixtures list                        ok                  0.5   1794.3      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.8      0.0
mutation runner self-test                    ok                 33.2   1793.8     51.8
deep verdict judge self-test                 ok                  0.6   1760.5      1.1
make check-promise                           ok                  0.0   1759.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                302.3   1795.8      3.7
golden IR and Lean of the fixtures           ok                  1.9   1261.4      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.3   1251.5      1.2
make check-roles                             ok                  3.3   1314.9      2.2
review fixtures: C1-codecache-f1             ok                 25.9   1401.2     24.3     1.13     21.4         6/6ms
review fixtures: C1-N1                       ok                 29.9   1572.8     26.2     1.08     24.1        10/6ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  9.6   1267.7      8.3     1.09      7.5         4/1ms
review fixtures: C1-S4                       ok                  9.1   1270.7      7.5     1.09      6.8         4/2ms
review fixtures: C1-S5-f1                    ok                 17.5   1513.1     18.9     1.09     17.2        11/6ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 20.3   1622.1     13.4     1.11     12.0       69/46ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 15.9   1638.2     16.0
review fixtures: M1-T2                       ok                  8.9   1467.3     10.3     1.13      9.1         6/4ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.8   1482.4     19.1     1.08     17.5       22/13ms
review fixtures: M2-S1                       ok                 15.1   1321.9     18.3
review fixtures: M2-T1a                      ok                 20.5   1487.6     20.3
review fixtures: M2-T1c                      ok                  9.8   1458.3      7.0     none      7.0         2/0ms
review fixtures: M2-T1d                      ok                 15.5   1653.9     20.3
review fixtures: M2-T1e                      ok                 15.2   1672.0     19.3
review fixtures: M2-T2a                      ok                 10.5   1468.9     11.8     1.13     10.4         8/5ms
review fixtures: M2-T2b                      ok                 24.1   1493.3     23.1     1.08     21.2       26/16ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.9   1672.0     21.5     1.05     20.3         8/8ms
review fixtures: M2-T6a                      ok                 20.1   1349.5     15.5     1.08     14.3       51/36ms
review fixtures: M3-D2spike                  ok                 22.4   1409.0     23.4     1.13     20.7         3/3ms
review fixtures: M3-R2                       ok                 15.7   1315.2     11.3     1.07     10.5        12/6ms
review fixtures: M3-S1                       ok                  9.3   1270.9     10.8     1.09      9.8         4/2ms
review fixtures: M3-T11                      ok                 12.0   1299.2     10.2     1.08      9.5         3/3ms
review fixtures: M3-T12                      ok                 34.2   1460.4     12.4     1.11     11.2        10/6ms
review fixtures: M3-T13a                     ok                 47.7   1652.8     29.0     1.11     26.0       86/58ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1186.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.2   1184.3     19.7
review fixtures: M3-T1c                      ok                  9.3   1280.1     13.9     none     13.9        10/5ms
review fixtures: M3-T3a                      ok                 11.8   1185.8     12.4
review fixtures: M3-T3b                      ok                 36.3   1466.8     34.0     1.11     30.6        12/7ms
review fixtures: M3-T3c                      ok                 24.3   1250.8     22.8
review fixtures: M3-T4a                      ok                 27.9   1495.4     24.1     1.08     22.2       30/17ms
review fixtures: M3-T6                       ok                 17.8   1590.7     22.3     1.08     20.5         0/0ms
review fixtures: M4-F2                       ok                  5.9   1192.9      5.8
review fixtures: M4-F4                       ok                 10.7   1192.9      9.9
review fixtures: M4                          ok                 15.5   1193.4     13.9
review fixtures: M4-T15a                     ok                  3.5   1196.5      3.5
review fixtures: M4-T15b                     ok                  5.3   1198.8      5.1
review fixtures: M4-T16b                     ok                  4.2   1200.9      4.2
review fixtures: M4-T16c                     ok                  9.9   1280.9      7.7     none      7.7        10/5ms
review fixtures: M4-T16d                     ok                 25.6   1358.6     14.8     1.10     13.3       91/65ms
review fixtures: M4-T1a                      ok                  3.7   1204.9      3.3
review fixtures: M4-T1c                      ok                  4.5   1209.5      4.3
review fixtures: M4-T1d                      ok                 12.8   1211.8     12.5
review fixtures: M4-T1e                      ok                  4.9   1259.3      4.5     none      4.5         0/0ms
review fixtures: M4-T2a                      ok                 22.9   1216.0     21.1
review fixtures: M4-T2b                      ok                 35.9   1221.8     33.1
review fixtures: M4-T3a                      ok                 16.0   1438.2     13.6     1.11     12.2         2/1ms
review fixtures: M4-T3b                      ok                  3.4   1254.4      3.2     none      3.2         0/0ms
review fixtures: M4-T4a                      ok                 20.7   1379.5     18.1     1.12     16.1       26/15ms
review fixtures: M4-T4b                      ok                 26.2   1422.1     23.5     1.08     21.7         4/1ms
review fixtures: M4-T6                       ok                 10.2   1222.2     10.5
review fixtures: M4-T8e                      ok                 16.4   1226.0     14.8
review fixtures: M5-deeprow-f1               ok                 10.2   1287.1      9.5     none      9.5         4/2ms
review fixtures: M5-diffmemo                 ok                 14.5   1306.7     12.4     none     12.4         2/0ms
review fixtures: M5-F3a                      ok                 14.0   1329.3     13.2     none     13.2         1/0ms
review fixtures: M5-F3b-f1                   ok                  3.2   1254.9      3.1     none      3.1         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.0   1311.4     17.7     1.07     16.5        12/6ms
review fixtures: M5-F3b-f3                   ok                 18.7   1426.0     23.6     1.08     21.8         5/2ms
review fixtures: M5-F3b                      ok                 22.0   1592.3     24.5     1.08     22.5         0/0ms
review fixtures: M5-F4                       ok                 25.2   1251.5     23.1
review fixtures: M5-t0warm                   ok                  3.3   1258.0      1.3     none      1.3         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.0   1330.2     14.6     none     14.6         1/0ms
review fixtures: M5-T1a                      ok                  9.2   1287.1      8.4     none      8.4         1/0ms
review fixtures: M5-T1b                      ok                  2.8   1257.2      3.1     none      3.1         0/0ms
review fixtures: M5-T1c                      ok                 14.8   1332.9     13.3     1.08     12.3         3/1ms
review fixtures: M5-T1d-d3                   ok                  8.9   1289.2      8.9     1.08      8.2         1/2ms
review fixtures: M5-T1d                      ok                 12.3   1301.7     11.0     none     11.0         2/0ms
review fixtures: M5-T1-f1                    ok                 27.5   1428.8     24.8     1.08     23.0         5/2ms
review fixtures: M5-T1-f2                    ok                 10.1   1226.2      8.9
review fixtures: M5-T2a                      ok                 21.5   1243.5     19.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 27.5   1510.3     26.5     1.09     24.2       21/11ms
review fixtures: M5-T2d                      ok                  4.6   1248.2      4.0
review fixtures: M5-T2-f1                    ok                 19.2   1448.3     18.3     1.11     16.4         4/2ms
review fixtures: M5-T7b                      ok                  0.0   1248.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.8   1251.5      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 12.0   1334.1     12.5     1.08     11.5         3/1ms
review fixtures: M6-F2                       ok                 18.8   1506.6     17.5     1.09     16.0        16/9ms
review fixtures: M6-F4                       ok                 16.1   1529.4     18.0     1.10     16.4         7/3ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 21.2   1430.3     19.3     1.08     17.8         5/2ms
review fixtures: M6-flake8                   ok                 25.3   1375.0     17.5     1.10     15.8       68/45ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 32.2   1542.7     29.1     1.10     26.4        15/9ms
review fixtures: M6-G5                       ok                  6.3   1261.4      5.6     none      5.6         1/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5   1249.1      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.8   1407.1     17.3     1.13     15.2         3/3ms
review fixtures: M6-P1-f1                    ok                 24.8   1385.1     20.4     1.12     18.1       27/18ms
review fixtures: M6-r12-f1                   ok                  0.2   1249.5      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 27.5   1250.0     29.0
review fixtures: M6-T1b                      ok                 17.2   1386.4     15.5     1.12     13.8         3/3ms
review fixtures: M6-T1c                      ok                 10.8   1601.7      8.8     none      8.8        15/7ms
review fixtures: M6-T1d                      ok                 23.6   1530.4     24.3     1.10     22.1         7/3ms
review fixtures: M6-T1e                      ok                 10.0   1276.7      8.7     1.09      7.9         9/4ms
review fixtures: M6-T2a                      ok                 28.7   1605.0     26.1     1.08     24.0       22/13ms
review fixtures: M6-T2b                      ok                 15.9   1317.8     11.9     1.07     11.1        12/6ms
review fixtures: M6-T2d                      ok                 29.7   1360.1     18.5     1.08     17.1       95/66ms
review fixtures: M6-T2g                      ok                 11.0   1292.0     10.4     1.08      9.7         1/2ms
review fixtures: M6-T2h                      ok                  2.5   1254.2      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                  9.0   1266.4      8.3     none      8.3         2/1ms
review fixtures: M6-T3b                      ok                  9.8   1277.8      8.2     1.09      7.5        10/5ms
review fixtures: M6-T4a                      ok                 15.9   1395.6     14.7     1.13     13.0         6/6ms
review fixtures: M6-T4b-f1                   ok                 19.6   1458.1     17.4     1.11     15.6         5/2ms
review fixtures: M6-T4b                      ok                 39.6   1570.1     35.1     1.08     32.2       18/12ms
review fixtures: M6-T5                       ok                  2.7   1254.2      2.5     none      2.5         0/0ms
build of generated code                      ok                 44.4   1672.0     69.7
keys: the proof's reading of the reports     ok                 10.9   1298.2     11.0
conformance --profile quick                  ok                  2.7   1656.7      4.0
determinism check (extract, lean twice, cmp) ok                 46.4   1576.1     89.3
near-miss quick (11 programs, all compilers) ok                  2.1   1186.6      2.1
diff --profile quick, fixtures + generated   ok                 35.1   1627.6     86.0
evidence --all                               ok                 34.8   1369.1     71.3
coverage rule (achates coverage)             ok                  1.8   1793.8      0.9
licenses of the public fixtures (achates licenses check) ok                  4.2   1793.8      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7   1169.9     21.8     none     21.8         0/0ms
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    281.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    127.9  took   0.7  cpu   0.8  factor 1.05
  at    148.7  took   1.1  cpu   0.9  factor 1.11
  at    169.8  took   1.3  cpu   0.9  factor 1.13
  at    191.2  took   1.2  cpu   0.9  factor 1.11
  at    212.4  took   1.0  cpu   0.9  factor 1.08
  at    233.5  took   0.8  cpu   0.9  factor 1.08
  at    254.4  took   1.8  cpu   1.0  factor 1.19
  at    276.2  took   1.1  cpu   0.9  factor 1.10
  at    297.3  took   1.2  cpu   0.9  factor 1.09
  at    318.6  took   1.4  cpu   0.9  factor 1.08
  at    340.0  took   1.4  cpu   0.9  factor 1.13
  at    361.5  took   1.2  cpu   0.9  factor 1.11
  at    382.7  took   1.0  cpu   0.9  factor 1.08
  at    403.8  took   1.5  cpu   0.9  factor 1.13
  at    425.3  took   1.1  cpu   0.9  factor 1.12
  at    446.4  took   1.7  cpu   0.9  factor 1.10
  at    468.2  took   1.0  cpu   0.9  factor 1.08
  at    489.2  took   1.4  cpu   0.9  factor 1.07
  at    510.7  took   1.0  cpu   0.9  factor 1.08
  at    531.8  took   1.1  cpu   0.9  factor 1.09
  at    552.9  took   1.2  cpu   0.9  factor 1.06
  at    574.2  took   1.2  cpu   0.9  factor 1.09
  at    595.4  took   1.0  cpu   0.9  factor 1.10
  at    616.4  took   1.0  cpu   0.9  factor 1.09
total ok wall=682.5 budget=600 limit=1800.0 C=2176.9 f=1.00 judged=2176.9 Q=4/1 S=2400.0 (wall over the budget)
```

### Post-activation step (4): R12 RED in the key-proof reader; stopped before the gate (builder-trusted, 2026-10-22, lane T)

Activation `bed3dc3de` and steps (1)–(3) are committed, including triage's green
`evidence --all` (12,551/12,551 pass, 1,989 saved results equal, zero stale/missing).
Main `b527281c6` merged automatically at `34330bfb7`, matching merge-tree's tree
byte for byte, no named conflict. Rule 5 is its own commit `d61c41db6`: read
`git diff main -- STATUS.md`, 75 additions / 22 deletions; main removed four lines,
none union-restored; all 229 main additions retained, no cleanup needed. Root
item-11 commands and the ordinary hooks passed; no M6-flake3 stop. The preparatory
standalone T0's seven-second overlap with its root command is recorded in the note;
R12 ran alone on nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB.

| Command on `d61c41db6` | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:kotlin:test` | PASS, exit 0, up to date | 1.460 |
| `scripts/gate.sh --prove-keys`, once, foreground | **RED, exit 1; baseline conformance report refused** | 91.065 |
| `make gate` | **NOT RUN: stop on R12's red; no gate table** | — |
| Affected deep | NOT RUN in this scoped continuation | — |

Exact failure:

```text
keys reading: /home/wenye/projects/codetrans/achates/wt/M6-T1c/.achates-cache/review-scratch.jw6jMh/keys/base.conf.txt: unexpected conformance row: [no case file yet (14): jdk_integer_compare_unsigned jdk_integer_divide_unsigned jdk_integer_remainder_unsigned jdk_integer_to_unsigned_long jdk_long_compare_unsigned jdk_long_divide_unsigned jdk_long_remainder_unsigned kotlin_intrinsics_compare_i kotlin_ubyte_constructor kotlin_uint_compare kotlin_uint_constructor kotlin_ulong_compare kotlin_ulong_constructor kotlin_ushort_constructor]
```

**Owner: untrusted builder, `scripts/gate.sh`'s `keys_rows`, line 1402**
(blame `f776d741fa`, agent-builder). It accepts only operation rows at this point.
M6-T2e's committed Done handoff already records this fourteen-operation missing-case
notice pending M6-F3's files; `ConformanceCommand.java:109` prints it. R12 stopped
in baseline parsing before any of its nine plants, so no key proof completes. The
normal failure path removed the scratch copy. This is not a review-set failure, and
no stale-result claim follows from it.

Per the person's stop instruction, no repair or rerun occurs in this session.
The task stays under Tasks in progress; there is no new Done or gate-green line.
Round 2 waits for the untrusted builder's handoff, R12 and a green post-activation
lane-T gate. First line `status: requested` and range `main...M6-T1c` stay unchanged.
Round 1's approval, F2 and all earlier reviews/activation records remain. Implemented
sections: PLAN 3.3, D12, 6.1, 7; `docs/ir-spec.md` 6a (KN1–KN3, KN5), L29/N7,
2.7/V-CST-1, section 11; `docs/ownership.md` 5.0, 6.1, 6.2; `docs/naming.md` E1–E3;
`plan/M6.md`, "Carried from M5-S3". Full logs, command/head/timing/load records and
commit checks: `docs/notes/m6-t1c-post-activation-step4.md` and its data directory.

### Post-activation lane-T checks: stopped at the main merge preview (builder-trusted, 2026-10-22)

The activation is committed at `bed3dc3de`, including triage's required handoff line and green `evidence --all`:
12,551/12,551 methods pass, 1,989 saved results equal, zero stale or missing. Lane T matches the brief: nproc 4,
cpuset `0,2,4,6`, quota 4 CPUs, 7 GiB; no other timed command in the container.

Main has advanced from merged `de463bcd1` to `f6977ba1e` (Merge M6-T2e). The prescribed
`git merge-tree --write-tree --name-only HEAD main` exits 1 with exactly one conflict:
`tests/fixtures/review/M3-T1c/README.md`, owned by the reviewer. This is the README conflict already observed above;
the person's brief requires a stop on any preview conflict. No actual merge or conflict repair was attempted.
Rule 5's separate post-merge STATUS audit, R12 `scripts/gate.sh --prove-keys`, the once-only `make gate` and affected
deep were not run. There is no new gate table or round-2 verdict.

The continuation stays under Tasks in progress. The reviewer must reconcile the README before the builder-trusted
continuation merges main, records rule 5 in its own commit, runs R12 and then one foreground gate. The first line,
range `main...M6-T1c`, implemented spec sections and earlier review records are retained. Complete preview and
commit checks: `docs/notes/m6-t1c-post-activation-lane-t.md`. Required foreground item-11 command passed
(exit 0, W2.518 s); standalone foreground T0 passed (total ok, W8.0 s, judged9.3/S240 CPU s, f1.01).
No M6-flake3 stop; the normal pre-commit hook still decides this record commit.

## Merge step (5) after M6-T3b: done; the nine files carried onto the merged branch (reviewer, 2026-10-22, lane S1 (cores 12–15); no gate, no verdict)

**Checks before the step.** Builder-trusted's step (3) is committed: merge `af530f0b3` (parents `56a5271ef` and main `de463bcd1`)
and its record `35cce539f`. No merge is in progress (no `MERGE_HEAD`) and the tree is clean. `git merge-base --is-ancestor main HEAD`
exits 0, `git merge-tree --write-tree HEAD main` exits 0, and main is still `de463bcd1`. The operator moved triage's regeneration
after this step.

**The nine.** For each file: `git merge-file` of the base `56ca80397`, this branch's `9a9bc88d1` blob and main's blob. Each file had
one conflict, and each conflict is resolved with both sides' lines (scratch `build/rv1c-t3b-s5/`).
- `review/M4-T2a/tools/goldens4.py`: main's file (M6-T3b's `demarked`, `proto_lines` and three marker plants), with this branch's
  `flagless` plant after them.
- `review/M4-T2a/README.md`, `review/M5-F3b-f3/README.md`, `review/M5-F3b/README.md`: main's bytes, a blank line, this branch's
  paragraph or section, and one "Carried onto `main`'s README at merge step (5)" line with the merged branch's numbers.
- `review/M5-F3b/expected/changed-lines.sha256`: main's pins and comments, this branch's comment block after main's, and one
  comment line for this step. The merged `lift-const-d4-all-fields-not-fixed` is main's patch plus the one `KotlinFlags` context
  line. Its 23 changed lines hash as main's pin `e79fa29d…` (12/1 and 7/3), so no pin byte moves.
- `review/M5-F3b/expected/plant.tsv`: main's rows (the `BMulti#at(II)I` row is the same on both sides), with this branch's comment
  after main's.
- `review/M5-F3b-f3/tools/plants.txt`: main's bytes, as at HEAD. The merged `Lifter.culprit` is M6-T3b's (`new
  Ir.Document(List.of(m), doc.classes(), constantsFor(doc, m))`), so L8b's anchor is main's. This branch's anchor (`List.of(),
  constants`) is no longer in the code.
- `review/M4/README.md`: the KRejects row gives 8 REJECT parts and two M6 ACCEPT parts (`KRHold#<init>`, `copyDefault`). The ACCEPT
  parts number 83 (32 × 2 + 17 + 2), where the branch had 82 and main kept 81. A paragraph on this step is added.
- `review/M4/KRejects.kt`: main's file (the `copyDefault` part, `KRPair`'s `gen`) with this branch's `KRHold#<init>()V` part. The
  comment keeps M6-T3b's sentences and this branch's sentence on `KRHold`. It no longer lists "a nullable property starting at
  `null`" among the rejects, so the comment and the header agree.
Both sides' added lines were checked against the result. The only ones missing are: the re-wrapped comment lines (their sentences
are kept), the two rows and counts that the merge combines, and the branch's L8b anchor.

**KRejects' line numbers do not move, against the brief's expectation.** The merged comment is six lines, one more than either
side's. With the blank line after `package review` kept, every source line would move down one more line. In that case the hook's
`make t0` fails at `golden IR and Lean of the fixtures (--affected)`, on KRejects' IR, manifest and `Funs.lean` goldens (tried, W17.1
s, nothing committed). Those goldens are triage's and builder-trusted's files, and no single role's commit can hold both the source
and its goldens. So that blank line is left out. Every source line stays where builder-trusted's merge put it: two below the base's
and main's, because the two headers add four lines and the comment with the blank line before it
takes two lines fewer than the base's (seven and a blank). On this state the hook's golden step gives 1
IR, 1 manifest and 5 Lean modules equal. **Triage's regeneration has no line number to move**: the goldens that step (3) regenerated
already match this source.

**One pin of mine moved, by line numbers alone.** `review/M4/expected/KRejects.kotlinc.txt` was already red on `af530f0b3` (the
merge's +2): the judge differed at 12 entries, each `@n` → `@n+2`. I derived the new pin first (every one of its 14 line numbers +2),
and it is the judge's output byte for byte. No verdict, reason or other field moved. Triage cannot edit `tests/fixtures/review/**`,
so this pin is not left to triage.

**Sets alone** (`build/rv1c-t3b-s5/sweep.sh`, run as the gate runs each set; lane S1, 1-minute load 5 to 15; CPU = user + sys):

| set | why | rc | wall s | CPU s | result |
|---|---|---:|---:|---:|---|
| review/M4 | touched | 0 | 26.7 | 31.8 | judge 210 header parts, 0 failures; evidence 127 pass (72 witness parts) |
| review/M4-T2a | touched | 0 | 33.7 | 37.4 | the prototype on 1,699 documents, 10,566 lines the same; the three marker plants and the flagless plant (`OwnNullReturn#maybe`, `NULL_ELEMENTS@21`) reported; 0 failures |
| review/M5-F3b | touched | 0 | 33.3 | 43.2 | `probes6`: 423 lines, 0 differences (final bytes) |
| review/M5-F3b-f3 | touched | 0 | 20.4 | 40.0 | 93 plants in 17 files; `caught.txt` 90 lines; `g0` 3 |
| review/M6-T1c | this task | 0 | 10.4 | 13.9 | all 32 checks pass |
| review/M6-T1a | reads `KRejects.kt` | 0 | 55.3 | 90.1 | 96 ok, 0 failed |
| review/M6-T4a | reads the M4 pin | 0 | 18.3 | 24.7 | 30 ok |
| review/M2-T6a | reads `KRejects.kt` | 0 | 22.7 | 31.8 | all ok |
| review/M3-T18 | reads M5-F3b's pins | 0 | 0.3 | 0.3 | 103 patches, 0 failures (final bytes) |

A standalone `make t0` on the written state: total ok, W22.2 s, judged 19.3 CPU s, f 1.00. The affected diff (`KRejects`) passed. The
root Gradle command ran first, in the foreground: rc 0, W4.4 s (up to date), no M6-flake3 stop. Round 1's approval stands, and the
first line stays as the builder's continuation left it. No fixture was filed and no verdict was given. F2 stays open.

**Next:** triage's regeneration (it has no line to move on this state), then the lane-T checks, the affected deep, the dry run and
the activation.

## Merge step (3) after M6-T3b: committed; continuation requested (builder-trusted, 2026-10-21, S1)

Merge `af530f0b3` brings main `de463bcd1` onto `56a5271ef`.
The operator authorized every necessary tool-generated golden; the initial
merge-tree named only Lifter.java, Structurer.java and KRejects.manifest.json.
The two source resolutions match the previously saved candidate. Regeneration
changed three KRejects goldens, each checked against its merged fixture header:
83 IR line values +2, only Lean line comments +2, and the manifest's digest,
locations and the header-required accepted KRHold. All ten header parts agree.
Every other file is exactly Git's automatic merge. No fixture or set was edited.

Spec sections implemented by this branch: PLAN 3, 4 (D12), 6, 7 and 8;
`docs/ir-spec.md` 2.7/V-CST-1, 6a (KN1–KN3/KN5), L29 and 7/7.1;
`docs/ownership.md` 4–5.1 and 6.2 (KN4 consumers and F4's table link).
Compatibility retained in this merge: IR L38.3/L38.4 and L40,
ownership KD1–KD4 and marker callable closure. Full source/golden audit and
results: `docs/notes/m6-t1c-merge-t3b-step3.md`.

Required foreground root Gradle command passed (W293.727 s); final generated-tree
warm-up also passed (W298.584 s), every module test task passed, 3,571 fast-report
tests with zero failures/errors/skips, no native-trace stop. The five requested
module suites passed (1,767 fast/gate-report tests, zero failures/errors/skips).
After a progressing T0 hit its wall limit on a busy host, the warmed retry
passed: W68.8/180 s, judged173.2/240 CPU s, 4,321 smoke methods / 195,273 rows,
zero mismatches/timeouts/crashes. Merge hook T0 passed, W25.3 s,
judged28.0/240 CPU s. Rule-5 STATUS audit: 63 task-owned additions, no deletion
or obsolete union-restored line; recorded separately after the merge.

This request records the trusted merge continuation, not a new reviewer verdict.
The previous round-1 approval below is preserved as history. Next are triage (4)
and reviewer (5); the latter brings the nine owner files onto the merged tree,
then triage regenerates its source-line shifts. The task's gate, R12, affected
deep, dry run and activation remain on lane T, as the plan requires; no new
record on S1 and no N-group waiting line removed. The whole task stays in progress.

## Merge step (5) after M6-T3b: not started again; step (3) stopped before its merge commit (reviewer, 2026-10-21, lane L2 (cores 9,11); no gate, no verdict)

The brief's first check fails. Step (1) is done (section below), but the two commits after it are stop records: builder-trusted's step (3) `a0c5e0b7b` aborted its merge (the golden regeneration also changes `expected/ir/kotlinc/review/M4/KRejects.ir.json` and `expected/lean/kotlinc/review/M4/KRejects/Funs.lean`, two files outside its authorized scope; `docs/notes/m6-t1c-merge-t3b-step3-scope-stop.md`), and triage's step (4) `aebd1a9f0` did not start. On `aebd1a9f0`, `git merge-base --is-ancestor main HEAD` exits 1 (main `de463bcd1`), and `git merge-tree --write-tree --name-only HEAD main` exits 1 with the same three files as after step (1). With no merged branch there is nothing to carry the nine onto, and running the sets or review/M6-T1c would say nothing about the merge. Nothing was set, run or re-pinned, and no fixture was filed. Round 1's approval stands. The branch versions for this step are the `9a9bc88d1` blobs tabled in "Merge step (1) after M6-T3b" below. **Next:** the answer to builder-trusted's scope question, its merge (3), triage's step (4), then this step.

## Merge step (1) after M6-T3b, by option (a): done (reviewer, 2026-10-21, lane L2 (cores 9,11); no gate, no verdict)

**The answer.** The operator took option (a) of the section below, under the person's standing instruction to go with the
recommendation when it is not critical (2026-10-20 about 22:25 -0700), and changed the order: triage's step (2) is not needed,
because `agents/paths.toml` gives builder-trusted `tests/fixtures/expected/**`, so builder-trusted resolves the manifest golden in
its own merge commit. The order is now (1) this step, (3) builder-trusted's merge, (4) triage, (5) this branch's nine back.

**Checks before the step.** Clean at `0c218aeb0`. Main is still `de463bcd1`, the merge base `56ca80397`, and merge-tree named the
same 12 files as in the section below; each of my nine had the branch and main blobs tabled there.

**The commit, of its own: `b7ed1e9c8`** (the nine files, nothing else).
- Eight files at main's bytes (`git checkout main --`; each `git hash-object` equal to main's blob): `review/M4-T2a/README.md`,
  `review/M4-T2a/tools/goldens4.py`, `review/M4/README.md`, `review/M5-F3b-f3/README.md`, `review/M5-F3b-f3/tools/plants.txt`,
  `review/M5-F3b/README.md`, `review/M5-F3b/expected/changed-lines.sha256`, `review/M5-F3b/expected/plant.tsv`.
- `review/M4/KRejects.kt` as tested: this branch's file with only its comment block replaced by main's, blob `c543faefd` to
  `d49995e9f` (the tested candidate `build/rv1c-t3b-s1/candA/KRejects.kt`, byte for byte). Against the branch only lines 33 to 36
  change. Against main only the `KRHold#<init>` header (line 11) and `copyDefault`'s header (lines 23 to 25) and `KRPair`'s
  companion (line 43) differ.
- The hook's `make t0`: total ok, W8.8 s, judged 10.1 CPU s, f 1.00, load 2.57. The affected diff ran `review.KRHold#<init>()V`
  (pass, memoized); no M6-flake3 stop. The root Gradle command ran first, in the foreground: rc 0, W2.9 s.

**merge-tree after it.** `git merge-tree --write-tree --name-only HEAD main` exits 1 (tree `be8a7b8a9`) and names exactly the three
files expected: builder-trusted's `frontend/lift/src/main/java/achates/lift/Lifter.java` and
`frontend/structure/src/main/java/achates/structure/Structurer.java`, and
`tests/fixtures/expected/manifest/kotlinc/review/M4/KRejects.manifest.json` (builder-trusted resolves it, per the answer). No other
file is named. Its merged `KRejects.kt` (blob `f6c40ed28`) is main's file plus this branch's `KRHold#<init>()V` header
(`milestone: M6` / `verdict: ACCEPT` / `evidence: diff+monitor`), as tested.

**The cost, until step (5).** The fixture's prose says that `copy(y = 5)` is accepted while its header still rejects `copyDefault`
(`UNKNOWN_EXTERNAL`) and `KRPair` has no `gen`; the branch's sentence on `KRHold`'s nullable field is gone until step (5).

**For step (5): this branch's versions of the nine** are the `9a9bc88d1` blobs, the same as `0c218aeb0`'s (`git show
9a9bc88d1:<path>`): `review/M4-T2a/README.md` `da9b70e94`, `review/M4-T2a/tools/goldens4.py` `7073c2b1f`, `review/M4/KRejects.kt`
`c543faefd`, `review/M4/README.md` `6bd9799e9`, `review/M5-F3b-f3/README.md` `02adbbb87`, `review/M5-F3b-f3/tools/plants.txt`
`5c67e7bdc`, `review/M5-F3b/README.md` `ad7a34ba8`, `review/M5-F3b/expected/changed-lines.sha256` `1c7be142b`,
`review/M5-F3b/expected/plant.tsv` `ce9d0d258`. Step (5) brings each one's branch content onto the merged files.

**Next:** builder-trusted's merge (3), then triage's step (4), then step (5).

## Merge step (5) after M6-T3b: not started; steps (1) to (4) are stop records (reviewer, 2026-10-21, lane L2 (cores 9,11); no gate, no verdict)

The brief's first check fails. The four commits after round 1 are stop records only: my step (1) `d00852b0c` (nothing set to main's bytes), triage's step (2) `ddfefe63f`, builder-trusted's step (3) `5bd4b2f35` and triage's step (4) `733c7ed25`. On `733c7ed25`, `git merge-base --is-ancestor main HEAD` exits 1 (main `de463bcd1`), and `git merge-tree --write-tree --name-only HEAD main` exits 1 with the same 12 files as at step (1). With no merged branch and no file of mine at main's bytes, there is nothing to carry back, and running the sets or review/M6-T1c would say nothing about the merge. Nothing was set, run or re-pinned, and no fixture was filed. Round 1's approval stands. The branch versions for this step are the HEAD blobs tabled in the section below. **Next:** the person's answer under STATUS "Needs a human" ("M6-T1c merge step (1) after M6-T3b"), then steps (1) to (4), then this step.

## Merge step (1) after M6-T3b: stopped; the hook refuses main's `review/M4/KRejects.kt` on this branch (reviewer, 2026-10-21, lane L2 (cores 9,11); no gate, no verdict)

The step, from the brief: the reviewer sets every file that `git merge-tree --write-tree --name-only HEAD main` names and
`agents/paths.toml` gives the reviewer to main's bytes, in one commit of its own, before triage's step (2) and builder-trusted's
merge (3). **Nothing of it is committed:** the commit of the nine files failed the hook's `make t0`, and the brief stops the
session there. This section and the STATUS line are the only commit. Round 1's verdict and the first line stand.

**Checks before the step.** No step comes before it. The branch is clean at `9a9bc88d1` (round 1). `git log --first-parent main`
has `de463bcd1 Merge M6-T3b` on top of `84b6139d4 Merge M6-T2g`. The merge base is `56ca80397`.

**The files merge-tree names** (exit 1; 12 files) and their owners under `agents/paths.toml`:

| file | owner | branch blob (HEAD) | main's blob |
|---|---|---|---|
| `frontend/lift/src/main/java/achates/lift/Lifter.java` | builder-trusted | `65ea134c5` | `3691fe04d` |
| `frontend/structure/src/main/java/achates/structure/Structurer.java` | builder-trusted | `ac08109fd` | `1165e44be` |
| `tests/fixtures/expected/manifest/kotlinc/review/M4/KRejects.manifest.json` | triage (a golden; builder-trusted's glob too) | `d22b895d7` | `7cfaa977a` |
| `tests/fixtures/review/M4-T2a/README.md` | reviewer | `da9b70e94` | `ebe49b715` |
| `tests/fixtures/review/M4-T2a/tools/goldens4.py` | reviewer | `7073c2b1f` | `eacb3ceac` |
| `tests/fixtures/review/M4/KRejects.kt` | reviewer | `c543faefd` | `c311af9ae` |
| `tests/fixtures/review/M4/README.md` | reviewer | `6bd9799e9` | `8b7f09ff8` |
| `tests/fixtures/review/M5-F3b-f3/README.md` | reviewer | `02adbbb87` | `3fee1b535` |
| `tests/fixtures/review/M5-F3b-f3/tools/plants.txt` | reviewer | `5c67e7bdc` | `9f37f0e13` |
| `tests/fixtures/review/M5-F3b/README.md` | reviewer | `ad7a34ba8` | `7ce3c4623` |
| `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256` | reviewer | `1c7be142b` | `e05035664` |
| `tests/fixtures/review/M5-F3b/expected/plant.tsv` | reviewer | `ce9d0d258` | `bed6bc87e` |

No file is another role's. The branch's version of each of my nine files is the HEAD blob above (`9a9bc88d1`); step (5) brings
them back from there.

**Why the hook refuses.** I wrote main's bytes over the nine files (each `git hash-object` equal to main's blob). `make t0` then
failed at exactly one step, both when run by hand and in the hook on the commit attempt (load 1.71, W7.0 s, `total FAILED`).
That step is `achates diff --affected --profile smoke`, on one method, `review.KRejectsKt#copyDefault(Lreview/KRPair;)I`:
`error: not a method of the value format: unsupported-type: class review.KRPair is not read in achates-value/0.1: the class is
not in the table`. Main's header for that method is M6-T3b's `milestone: M6` / `verdict: ACCEPT` / `evidence: diff+monitor`,
and main's `KRPair` has the companion `gen` that builds its inputs. The product code that reads those inputs is M6-T3b's, and it
reaches this branch only at step (3). The other steps were ok: lint, the affected build (1 of 1397 fixtures), and the IR,
manifest and Lean goldens (each 1 equal against this branch's goldens). This is not M6-flake3's stop. I did not use
`--no-verify`, and the nine files are back at HEAD.

**A form that passes, tested but not committed** (for the person to choose; scratch `build/rv1c-t3b-s1/candA/`). Keep this
branch's `KRejects.kt`, and replace only its comment block, from `// Reviewer fixtures (M4-R2` up to `class KRPt(`, with main's
five lines (blob `d49995e9f`; 53 lines like both sides, so no line number moves). The other eight files are at main's bytes.
- `git merge-tree` of a probe commit (`98709cc88`, parent HEAD, never on a ref) with main names only `Lifter.java`,
  `Structurer.java` and `KRejects.manifest.json` (tree `1ce063ffc`).
- Its merged `KRejects.kt` is main's file plus this branch's `KRHold#<init>()V` header (`milestone: M6` / `ACCEPT` /
  `diff+monitor`).
- `make t0` on that state: total ok, W10.5 s; the affected diff method was ok.
- Its cost: until step (3), the fixture's prose says that `copy(y = 5)` is accepted, while its header still rejects `copyDefault`
  (`UNKNOWN_EXTERNAL`) and `KRPair` has no `gen`. The branch's sentence on `KRHold`'s nullable field comes back at step (5).

**Triage's step (2) meets the same wall, inferred and not run** (triage's file, not touched). Main's manifest golden has
`KRHold#<init>` REJECTED (`NULLABLE_FIELD`) and `copyDefault` ACCEPTED. Its `ir_sha256` differs from both base and branch. This
branch's lifter writes the branch's golden (the step above: 1 manifest equal). So at main's bytes the hook's `golden manifests`
should fail before step (3). The `ir_sha256` line differs on all three sides, so no value on the branch both merges cleanly and
matches this branch's output.

**Next:** the person's answer under "Needs a human", "M6-T1c merge step (1) after M6-T3b". The root Gradle command ran first, in
the foreground: rc 0, W3 s, up to date, with no M6-flake3 stop.

## Round 1: approved (reviewer, 2026-10-21, lane S2 (cores 16–19); nothing timed)

On branch HEAD `53f6df2c5` (main `56ca80397`, merged at `878e2dfda`; main has not moved since). **The precondition holds.** The
request is committed (first line `status: requested`, range `main...M6-T1c`). The branch's last lane-T gate is recorded green after
it: builder-trusted's acceptance below, on `db47a29e8`. R12 passed, and `make gate` ended `total ok`: 141 check rows and 118 review
sets ok, no cap failure, nothing ended by the limit. Its wall time was over the budget (709.4 s of 600); that counts as green under
CLAUDE.md, and the gate was not rerun. `53f6df2c5` changes records only (STATUS.md, `docs/notes/m6-t1c-*`, this file).

**The property** (6a: KN1 to KN3 and KN5; L29 with its M6 row; sections 7 and 7.1). The lifter writes into each kotlinc document
exactly the flags that main's reader (`frontend/kotlin`'s `MetadataFacts`, unchanged by this diff) gives the analysed classes'
members. It places them after the IR's leading `this`, on lifted methods and on the class records' instance fields. A document of
any other compiler gets no flag. Nothing else in the document changes except N7's row. A call of L29's two-argument signatures
whose message is not a text entry is a refusal with its reason, never an end of the extraction.

**The earlier findings, each read against its statement.**
- **F1: repaired** (`45a19b77f`). L29: the call pops "the text entry first, when it has one"; a text entry is an `ldc` of a String
  whose next instruction in the same block is the call. A call of one of these signatures with any other message has no row, so it
  is an ordinary call of a platform method, `UNKNOWN_EXTERNAL` at the call (7.1). Section 7: a refusal, not a stop. `TypeRows` now
  asks exactly `Refusal.textEntry`, the predicate the translator uses to push the text entry, before translation and only for a method
  that steps 1 and 2 let through. The statement's probe `TwoArgNoText.asm` lifts with exit 0: `cnn2Null` and `paramNull` are
  `UNKNOWN_EXTERNAL:<the Intrinsics id>@2`, `callsCnn2Null` is refused through its callee with `--closure`, and `cnn2Ldc` and
  `plain` are lifted. Round 1 adds `TwoArgForms.asm`, which covers four more forms (below). `review/M6-T5` alone: all ok.
- **F2: not repaired; still open; not a defect of this diff** (below).
- **F3: repaired** (`e8afd2a6a`; the patch was resolved again at the C1-N1 merge, `2c015f04b`). `git apply --check` of
  `lift-const-d4-all-fields-not-fixed.patch` passes on HEAD. Its bug is the entry's, and its pins were read in section 10 and in
  merge step (3) after C1-N1. The gate's `review/M5-F3b` and `review/M3-T18` rows are ok.
- **F4: repaired** (`da5f0e096`), as the statement's form 1 has it: in 6.1, `kotlin/ownership/OwnNullFieldSetter.kt` moved from the
  `field-nonnull | REJECT` Kotlin cell to the `params-borrowed | REJECT` cell (`monitor`, and `ALIAS_STORE` is one of that row's
  codes). The Java twin stays. The gate's `review/M4-T3b` row is ok.

**F2, judged.** I reproduced it on HEAD: `review/M3-T4a/run.sh --deep`, check 7, gives "goldens in full same 1954, different 2".
Reemit4 raises `IllegalStateException` ("E2's boundary") on `kotlinc/kotlin/ownership/OwnNullReturn` and `kotlinc/review/M4/KRejects`,
and on nothing else. Every other check of the set passes (3 min 14 s, 300 CPU s). The defect is real by the texts. `docs/naming.md`
lists every temporary the emitter writes ("q<n> … M3 adds three … M4 adds four"), but it does not list `maybe<n>`. It also gives no
line for an `M(p)` at a boundary. E2 (`docs/ownership.md` section 9) gives the meaning only, and the emitter's form carries that
meaning on both packages (section 8). **This diff does not contain the defect.** Section 9 hands E1 to E3 to M6-T1e's emitter, with
"`docs/naming.md`'s existing Option conventions stay unchanged". `maybe<n>` is that emitter's (main, `frontend/emit/.../Translator.java`
line 513), and this diff changes neither the emitter nor `docs/naming.md`. The branch only gives the first goldens on record that reach
the form. The check is red on the branch only because no golden on main reaches the form yet. The gate does not read it (its pick of
500 holds neither package), and neither does the affected deep (which skips the review sets' `--deep`). Only `make deep` reads it.
**Repair (builder-trusted, the text):** `docs/naming.md` writes M6's spelling of E2's boundary: the temporary `maybe<n>` beside the
others, and the line for an `M(p)` at a boundary use (argument, return, stored value). The line is `let maybe<n> ← if Java.isnull <the
snapshot> then .ok none else (do <the path's reads>; .ok <the reference at p>)`, as M6-T1e's emitter writes it. A text that changes
the emitter's bytes would move the two Lean goldens instead. Then the reviewer brings review/M4-T4a's Reemit4 to that text, and
review/M3-T4a's `--deep` check 7 must be 1956 same. **It must be closed before M6-T1c merges** (round 2, after the activation, reads
it). Otherwise the merge puts this red into main's `make deep`. It is routed under STATUS "Needs a human": whether the text goes on
this branch before round 2 (recommended) or on main as a task of its own.

**Fixtures filed** (`tests/fixtures/review/M6-T1c/`, now with `run.sh` and `reads`; README updated). `bash run.sh .`: **all 32
checks pass**, 8.5 s wall, about 16 CPU s. `--deep`: **all 60 pass**, 2 min 1 s, about 200 CPU s. `scripts/gate.sh --prove-reads
M6-T1c`: "passes with only what it declares".
1. `probes/Shapes1c.kt` and `Parts1c.kt` (no marker), compiled with the install's kotlinc. The install's reader, run through
   `tools/Dump1c.java` against the install's `kotlin-0.1.0.jar`, is pinned in `expected/facts1c.tsv` (96 members). All 141
   concrete methods are lifted with `--compiler kotlinc --closure`. `tools/judge1c.py` holds every lifted method and class record
   to the reader, placed after `this`. The receiver is found from the descriptor's arity, not from the name. Result: 100 lifted,
   26 fields, 103 true flags, 0 differences. Nine named shapes are read in the document as well.
2. The same classes lifted as javac's document carry no flag (KN1). Judged against the reader, that document shows 78 differences:
   a lifter that writes no flag is caught.
3. Five plants on the kotlinc document are each caught: one flag cleared, a flag moved onto the receiver, a flag moved one slot, a
   field flag cleared, and a flag added.
4. `tools/goldens1c.py` holds all 1,956 IR goldens to `expected/flags-fx.tsv`. Of these goldens, 480 are kotlinc's, with 11,444
   lifted methods, 1,009 fields and 47 true flags; there are 0 differences, and no flag outside kotlinc's goldens. Two plants on the
   pin are caught. Before pinning, I read `flags-fx.tsv` again on HEAD's fixture classes: a new `achates fixtures build
   --with-waiting` gave 495 parts and 819 class files, and Dump1c's output was byte for byte the pin. The gate compares each golden
   with the lifter, so this check is the lifter on the kotlinc fixtures. Read by hand beside it: the 47 IR golden lines that changed
   against main are flag flips from false to true, one for one. No other byte of an IR golden moved, and N7 moves no golden on record.
5. F1: `probes/TwoArgNoText.asm` and `TwoArgForms.asm`, assembled by review/M6-T5's `Asm5` and lifted with `--compiler assembler
   --closure`. Both extractions exit 0; the 14 outcomes are pinned in `expected/twoarg.txt` and six are named. In `TwoArgForms`: a
   message that is a local holding only null, `checkNotNullExpressionValue(·, null)`, and a null message across a join (the call is a
   leader) are each `UNKNOWN_EXTERNAL` at the call. An `ldc` that falls into the call at a leader is refused by step 1 alone
   (`UNSUPPORTED_INSN:ldc@9`; earlier refusals keep their reasons). A null first argument with a text entry is lifted (a temporary,
   then `check.nonnull`), and so are the controls. A caller of the refused methods is refused with three `UNKNOWN_EXTERNAL` of its callees.
- `--deep`: check 1 on every review set's probe-only `.kt` files (17 sets, 28 class directories): every one has 0 differences.
  In all, 904 lifted methods, 209 class records' fields and 471 true flags are held to the reader. Among them are M6-T1a's
  `Kn12`, `Kn2r3`, `Ctx` and `Mf1`/`Mf2`, M6-T1b's `Kn1b`, and M6-T2a's `Unsigned2a` (57 unsigned flags, 1 nullable).
- **The power of checks 1 and 5 against the product.** I ran these by hand, each on a scratch root whose install's `lift-0.1.0.jar` was
  rebuilt from other sources, with the goldens symlinked (`build/rv1c-r1/plant.sh`, `plant-src.sh`):
  - main's lifter (no flags, and F1's stop) fails 24 checks;
  - the lifter just before F1's repair (`45a19b77f^`) fails check 5's 9;
  - HEAD with `ClassSet` writing `world.record` unflagged fails check 1 (17 differences);
  - HEAD with `KotlinFlags` reading the descriptor's list without skipping `this` fails check 1 (the validator refuses the
    receiver's flag, and extract exits 2).

**What I tried that did not break it.**
- The shapes of check 1 and the 28 deep directories. For example: a wide `J` before a flagged array; extension and member-extension
  receivers; `@JvmStatic` in an object (a static method, flag on IR parameter 0) and in a companion (the outer class's copy gets no
  fact, as 6a's coverage list says); constructors: the inner class's (hidden outer parameter), the all-defaults `<init>()V` and the
  marker copies of the sealed, default-argument and unsigned ones get no fact (KN2), while the class's own fields keep theirs, and
  the secondary, sealed and value-class (`constructor-impl`) ones keep their own facts; an override that narrows `IntArray?` to `IntArray` (each class
  reads its own fact); a multi-file facade (none) and part (facts); `internal`, value-class and unsigned mangled names; `@get:JvmName`;
  a private property with no accessors; lateinit and delegated fields (none).
- `achates extract` twice on the probes, and the second run gives the same bytes as the first.
- An explicit platform entry: through the CLI I cannot make a class read from the pinned stdlib, so I read the builder's
  `KotlinFlagsTest.anExplicitPlatformEntryNeverSuppliesMetadataFacts` and `KotlinFlags.enabled` (origin `ANALYSED`). For a JDK-named
  class, `World.known` gives the JDK's file, so there is no flag.
- The three constants-taking APIs (`Lifter.lift`, `Structurer.structure`, `culprit`), read against "Carried from M5-S3". Each
  validates its document whole, with its constants, so a missing or unused record fails V-CST-1. `culprit` checks each method with the
  constants it reads (review/M5-F3b-f3's L8b and review/M5-F3b's re-pinned `BMulti` row hold this).
- The translator's other stop in `intrinsic` (`asReferenceLocal`). Every reference entry that verifies is a local's load or a null
  entry: `getstatic` and `aaload` give temporaries, and an uninitialized or `String` operand is refused before translation.

**Verdict: approved.** F1, F3 and F4 are repaired as their statements ask. No filed fixture of this set fails, and no golden moved
without its stated reason (the 47 flips; the manifests and Lean read in the builder's `docs/notes/m6-t1c-goldens.md`). The diff
does not touch `docs/promise/**`, and no `assumes` word is new. F2 stays open, outside this diff, and it must be closed before
the merge. Next: the affected deep on lane T, then the triage dry run, the activation and round 2.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit: rc 0, 4.3 s wall (up to date),
no M6-flake3 stop.

## Lane-T acceptance before round 1 (builder-trusted, 2026-10-21)

Tested commit: **`db47a29e8bd5b53596fd47f9b9d906133d67714f`**;
request range: `main...M6-T1c`. Main `56ca80397` is merged at `878e2dfda`;
rule-5 STATUS audit is its own commit `db47a29e8` (40 task-owned additions,
zero deletions, zero obsolete union-restored lines). Required foreground
item-11 root commands and both ordinary T0 hooks passed, with no
MutationNativeTraceTest / M6-flake3 stop.

Every required owner step is committed: F1 `45a19b77f`, F3 `e8afd2a6a`,
triage `99ca50bde`, reviewer re-pins `3a8caeff9`, F4 `da5f0e096`, merge
step (3) after C1-N1 `6c99c427a`, and the two Kotlin near-miss recipe
repairs `a7fe2ce44` / hook record `bbf3a50e3`. Only **F2 remains open,
non-blocking**, for round 1; F1/F3/F4 retain their statements and repairs
for the reviewer to judge. No finding, fixture, comparison or source is
repaired in this lane-T session.

Each command ran alone in the foreground on lane T: nproc 4, cpuset
`0,2,4,6`, Q4/1, memory.max 7516192768.

| Command | Result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` (R12) | **PASS, exit 0**; all nine plants, every retained result equals fresh; baseline 80 methods / 125 operations / 4 packages | 395.458 |
| `make gate`, once | **PASS, exit 0, total ok**; all **141 check rows / 118 review sets** ok, 22 memoized rows; no cap failure, cancellation or wall-limit end | command 709.958; tier 709.4 |

```text
total ok wall=709.4 budget=600 limit=1800.0 C=2196.4 f=1.03 judged=2120.1 Q=4/1 S=2400.0 (wall over the budget)
```

Wall exceeds the 600 s budget; CPU/f is within the 2,400 CPU-s share.
This is green under CLAUDE.md / PLAN 10.3 item 8; the gate is not rerun.
Differential: 14,348 methods, 2,829,706 rows, zero mismatches/timeouts/crashes;
conformance: 125 operations, zero failed. Evidence: 12,428/12,428 pass,
1,956 saved results equal, zero stale/different/missing. Near-miss seed 1,
count 11, all three compilers: 33 exact-code rejections, 1,143 accepted
controls/support methods, zero failures. In particular, review/M6-T5,
review/M5-F3b, review/M3-T18 and review/M4-T3b all pass.

**The lane-T acceptance step is done; round 1 is next.** The request stays
`status: requested`, `main...M6-T1c`; no review verdict is claimed. The
person's requested Done entry records this scoped result. Affected deep
is not run: it follows approval. The planned triage dry run and group-N
activation still follow round 1; no waiting line or activation changed.

Implemented sections for the review: PLAN 3.3, D12, 6.1 and 7;
`docs/ir-spec.md` 6a (KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11;
`docs/ownership.md` 5.0, 6.1 (F4's index link) and 6.2;
`docs/naming.md` E1–E3; `plan/M6.md`, "Carried from M5-S3" (the three
constant-carrying APIs).

Full output/table/timings: `docs/notes/m6-t1c-lane-t5.md` and
`docs/notes/m6-t1c-data/lane-t5-*`; logs are byte-preserving gzip.
Appendable T1 run entry for triage (docs/runs is outside this role's paths):
`docs/notes/m6-t1c-lane-t5-run-entry.md`. Earlier requests, waits and owner
records are retained below.

Final-record root Gradle warm-up PASS (exit 0, W0.538 s); standalone
foreground T0 PASS (exit 0, total ok, W6.8/180 s, judged8.3/S240 CPU s,
f1.01, Q4/1). No M6-flake3 stop. The final commit uses the normal hook.

## Round 1: waits a fourth time for a green lane-T gate (reviewer, 2026-10-21, lane S2 (cores 16–19); no verdict)

On branch HEAD `4059c3b2a` (main `56ca80397`, not merged here). The brief's first check stops this round again. The request is
committed (first line `status: requested`, range `main...M6-T1c`). No lane-T gate is recorded after it. Builder-trusted's newest
lane-T session (`4059c3b2a`, the section below) stopped before R12 and `make gate` and ran neither. The last lane-T gate that ran is
continuation 3's (`4c29b73ee`), and it is **RED**. So there is no verdict, and the first line stays `status: requested`. I attacked no
finding again and filed no fixture. `tests/fixtures/review/M6-T1c/` is unchanged and still has no `run.sh`. F2 stays open and does not
block. F1, F3 and F4 have repairs on record; round 1 reads each one against its statement.

**What the stop waits on, checked by reading only:** the untrusted builder's two Kotlin recipes in
`generator/src/main/java/achates/gen/NearMissPrograms.java`. `null-elements` (lines 38–40) has `fun probe(): IntArray? = null` as its bad
form and expects `NULL_ELEMENTS`. `field-nonnull` (lines 41–43, helper lines 115–117) stores `null` into `@JvmField var r: IntArray?`
and expects `NULLABLE_FIELD`. Since this branch's lifter fills the flags, KN5 (ir-spec 6a) and ownership 5.0 and 6.2 accept both
nullable boundaries, so the recipes no longer show the violation they name. `NearMissCommandTest.allRecipesRejectWithOnlyIntendedCodeAndControlsAcceptUnderAllCompilers`
is `@Tag("gate")` (line 22), so any gate on this tree is red at it. Main's copies of both files are the branch's bytes (`git diff HEAD
main` on them is empty): the recipe change is this branch's, not a main merge's. This is the builder's repair (`generator/**`), not a
reviewer finding: the recipes are not trusted code, and the test's exact comparison must stay as it is.

**Next:** the builder repairs the two recipes from the text and commits a passing result. Then lane T rechecks the prerequisites and
main, and runs R12 and the once-only gate. Round 1 follows on a gate recorded green after that, with F1, F3 and F4 read against their
statements, F2 open, and `review/M6-T1c/run.sh` added.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit: rc 0, 4.2 s wall (up to date),
no M6-flake3 stop.

## Lane-T prerequisite stop before R12 and the gate (builder-trusted, 2026-10-21)

Starting commit: **`6c99c427a368356f85e0ea2382a421b8c0b7423c`**.
The requested range remains `main...M6-T1c`; no verdict is claimed.

The required owner commits and post-C1-N1 merge steps are present (F1
`45a19b77f`, F3 `e8afd2a6a`, triage `99ca50bde`, reviewer re-pins
`3a8caeff9`, F4 `da5f0e096`, merge-step-(3) handoff `6c99c427a`).
However, the brief also requires that no finding except non-blocking F2
remain open. F1's handoff below and `docs/notes/m6-t1c-f1.md` still record
the independent **untrusted builder's generator-recipe finding**:
`NearMissCommandTest.allRecipesRejectWithOnlyIntendedCodeAndControlsAcceptUnderAllCompilers`
is red for Kotlin `gen.G0003#probe()[I` (NULL_ELEMENTS versus ACCEPTED) and
`gen.G0004#probe(Lgen/G0004Box;)V` (NULLABLE_FIELD versus ACCEPTED).
Both recipe source and the exact CLI comparison are unchanged since F1;
no committed repair or closure is present. KN5 and ownership 5.0/6.2 allow
the nullable boundaries these recipes use. This is a separate owner
finding, so the prerequisite fails even though F2 itself does not block.

- **R12 `scripts/gate.sh --prove-keys`: not run**, prerequisite stop.
- **`make gate`: not run**, prerequisite stop; no new green/red gate claimed.
- **Affected deep: not run**, remains after approval.

Lane T is confirmed (nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB); no other
timed work shared the foreground root command in this container. Main is
`0b85f44a9`, advanced from the last merged `17ba31bc2`. Merge-tree was clean
(tree `22534c8909486f602e4995f109ccdb9edd5b9490`). An automatic merge was
started before the additional finding was noticed, then aborted after its
required root command finished (exit 0, W175.062 s, no native-trace stop).
HEAD and all tracked files returned to `6c99c427a`; no merge or rule-5 audit
commit is claimed. No source, fixture, pin, golden or comparison is edited.

The checks wait for the builder to repair the recipes from the text,
retain the exact comparison, and commit the passing result/closure. Then
lane T rechecks prerequisites/main and runs R12 and the once-only gate
before round 1. The overall task stays in progress. All previous reviewer
records are retained, including F2 and the F1/F3 repairs for round 1 to read.
Implemented sections remain PLAN 3.3, D12, 6.1 and 7; `docs/ir-spec.md` 6a,
L29, 2.7/V-CST-1 and section 7; `docs/ownership.md` 5.0 and 6.2;
`docs/naming.md` E1–E3; `plan/M6.md`, "Carried from M5-S3".
Full evidence and final item-11/T0 record: `docs/notes/m6-t1c-lane-t4.md`.

## Merge step (3) after C1-N1: the README and the pins on the merged branch, and the sets alone (reviewer, 2026-10-21, lane S1 (cores 12–15); no gate, no verdict)

**The precondition holds.** Step (1) is committed (`73d14e371`, record `bd3e09bc1`) and so is the builder's step (2): merge
`2c015f04b` (parents `bd3e09bc1` and main's `17ba31bc2`, only `mutation/patches/lift-const-d4-all-fields-not-fixed.patch` resolved),
record `5fcc7c8ab` (`docs/notes/m6-t1c-merge-c1-n1-step2.md`). This step starts on `5fcc7c8ab`, the tree clean. Main has moved since
(`0b85f44a9`); this step merges nothing.

**The README.** `tests/fixtures/review/M5-F3b-f3/README.md` is main's bytes (blob `70b100130`, the prefix of the file byte for
byte), one blank line, the "M6-T1c owner update" paragraph of `23a0252b3` unchanged (quoted in "Merge step (1) after C1-N1" below; the
same bytes), then one line: "Carried onto `main`'s README at merge step (3) of the merge of main after C1-N1 (`2c015f04b`)". The
paragraph is read again on the merged branch and holds: L8b's old text, `if (!check.errors(new Ir.Document(List.of(m), List.of(),
constants)).isEmpty()) {`, is once in the merged `Lifter.java` (`culprit`), and every one of `tools/plants.txt`'s blocks has its old
text once in its file (main's re-anchored `L5a` and `V2b` beside the branch's `L8b`, auto-merged).

**The patch, read against its entry** (`mutation/catalog.toml`, `lift-const-d4-all-fields-not-fixed`: "The extraction reads only the
fields that the lifted methods ask for, not every static final field that D declares of a type of 2.7"). On the merged `Lifter.java`:
step 1's scan is `List.of()` (the control's `Refusal.scan`), so step 1 asks no constant (of step 1's calls only `Refusal` asks
`world.constants`, at a `GETSTATIC`; `classReason` and `Calls.sites` do not); then
`world.constants.requested(...)` over the run's methods; then in the stage loop the deferred `Refusal.scan`, `Refusal.classReason`,
`Refusal.instructionClasses` and `Refusal.unreachable` (C1-N1's step 2, the hunk's context) in the control's order. Between the two
loops the control reads no step-1 reason (the closure follows `sites()` alone), so the deferral changes no row. In
`ExtractedConstants.java` the batch's keys are filtered by the requested `GETSTATIC` names. That is the entry's bug, and nothing
else. The changed lines are main's byte for byte: the patch differs from main's only by the context line `KotlinFlags flags = new
KotlinFlags(compiler);` (and the hunk header). Their SHA-256 is `e79fa29d…`, the pin that C1-N1's merge put in
`review/M5-F3b/expected/changed-lines.sha256` and that auto-merged here; the counts are `expected/patches.tsv`'s 12/1
(`ExtractedConstants.java`) and 7/3 (`Lifter.java`). **No pin byte moves**, in review/M5-F3b or in review/M3-T18 (which pins no
hash for this patch: its `tools/patches.py` reads review/M5-F3b's pins through `PIN_SETS`, and `expected/check-patches.tsv` has no
line for it). Brought up to date: this branch's M6-T1c comment in review/M5-F3b's `expected/changed-lines.sha256` and its README
bullet, which said the re-based patch hashed "as pinned" when the pin was M5-T2-f1's port's `680d710c…`; both now also say that the
merged patch hashes as C1-N1's pin.

**Runs** (each set alone as a gate gives it, `build/rv1c-n1s3/sweep.sh`, a copy of `build/rv1c-o/sweep.sh`: `bash run.sh .`, no
set of these is `cli loaded`). First the root Gradle command, in the foreground: rc 0, W4.2 s (up to date), no M6-flake3 stop.

| Set | rc | W s | U s | S s | load (1 min) | What it says |
|---|---|---|---|---|---|---|
| review/M5-F3b | 0 | 30.5 | 37.6 | 2.4 | 5.61 | `plant6: 66 variants, 0 failure(s)`; `probes6: 420 lines, 0 difference(s)` |
| review/M5-F3b-f3 | 0 | 21.0 | 37.0 | 1.9 | 5.73 | `M5-F3b-f3 review: all ok` |
| review/M3-T18 | 0 | 0.3 | 0.2 | 0.2 | 5.73 | `patches: 103 java-patch entries, 103 patches parsed, 0 failure(s)`; self-test 23 of 23 plants caught |

**review/M6-T1c has no `run.sh`** (round 1 adds it), so the gate runs nothing there. Read by hand on the merged branch instead. The
merge changes no file under `frontend/kotlin`, `tests/fixtures/kotlin`, the promoted review `.kt` files or the set. `tools/Dump1c.java`
compiled with main's reader (the install's jars, `kotlin-metadata-jvm-2.4.20.jar` from the install's lib) over a new `achates
fixtures build --with-waiting` of `tests/fixtures/kotlin` and the 16 marked review `.kt` files (495 parts, all from the memo store;
819 class files, where the README says 818) gives 76 lines, byte for byte `expected/flags-fx.tsv`. F1's probe
`probes/TwoArgNoText.asm`, assembled by review/M6-T5's `tools/Asm5.java` and lifted by `achates extract --compiler assembler` on the
install's kotlin-stdlib, one entry at a time and the caller with `--closure`: every run exits 0. `cnn2Null` and `paramNull` are
refused `UNKNOWN_EXTERNAL` (the Intrinsics call), `callsCnn2Null` `UNKNOWN_EXTERNAL` on its callee, and `cnn2Ldc` and `plain` are
lifted. That is an observation for round 1, which judges F1. It is not a verdict.

No fixture filed, no verdict, `status: requested` kept; F2 stays open for round 1. **Next:** the lane-T checks (R12, `make gate`),
then round 1.

## Merge step (1) after C1-N1: review/M5-F3b-f3's README to main's bytes (reviewer, 2026-10-21, lane S1 (cores 12–15); no verdict)

The merge of main after C1-N1's merge (`17ba31bc2`) goes in steps by role, before the lane-T checks: (1) the reviewer sets
`tests/fixtures/review/M5-F3b-f3/README.md` to main's bytes, in a commit of its own; (2) the builder merges main, resolving only
`mutation/patches/lift-const-d4-all-fields-not-fixed.patch`; (3) the reviewer brings the README and its sets to the merged branch.
Step (1) has no step before it; the branch was clean and committed at `da5f0e096` (builder-trusted's F4 repair). Merge base
`32b473402`. On `da5f0e096`, `git merge-tree --write-tree --name-only HEAD main` exited 1 and named exactly the two files above (tree
`ac526cb6f`); no other file, so no stop. Commit `73d14e371` is `git show main:tests/fixtures/review/M5-F3b-f3/README.md` written
over the file (blob `ca2d4abce` to main's `70b100130`: main's "C1-N1's reviewer step (2026-10-20), and its merge of `main` (step
(e))" paragraph in place of this branch's owner-update paragraph), that file alone; its hook's `make t0`: total ok, W22.7 s,
judged9.6/240 CPU s, f1.77. After it the same command exits 1 and names one file, the builder's:

```
f5412108f88b1692b6d2eea350dc3b183e59fd35
mutation/patches/lift-const-d4-all-fields-not-fixed.patch
```

**Kept for step (3): this branch's paragraph** (from `23a0252b3`, blob `ca2d4abce`, after main's "W1 to W11." and a blank line):

```
**M6-T1c owner update (2026-10-21).** Plant L8b is re-planted on the text M6-T1c's code gives `Lifter.culprit` (each method is checked with the constants it reads: `new Ir.Document(List.of(m), List.of(), constants)`); its break is the same, and `expected/caught.txt` is unchanged.
```

Step (3) puts it after main's C1-N1 paragraph and reads it again on the merged branch. **Also for step (3), auto-merged in reviewer
paths:** `review/M5-F3b-f3/tools/plants.txt` (main's L5a and V2b re-anchors beside this branch's L8b), and
`review/M5-F3b/expected/changed-lines.sha256`: main's C1-N1 pin `e79fa29d…` for `lift-const-d4-all-fields-not-fixed` (and
`4c660aa5…` for `lift-jdk-narrow-arg-range-unchecked`) comes in, beside this branch's M6-T1c comment that says the re-based patch hashes
as pinned `680d710c…`. That comment is true of the branch, not of the merge: the builder's resolved patch is read against its entry
and its changed lines against main's pin in step (3), and the comment is brought up to date there. No set was run, no gate, no fixture
filed, no verdict; F2 stays open for round 1.

## F1 repaired before round 1 (builder-trusted, 2026-10-21, lane S1; no gate)

The operator takes option (a) from the third wait below, under the person's
standing instruction of 2026-10-20 about 22:25 -0700: F1 and F3 repaired by
their owners before round 1; F2 does not block. This step repairs **F1**.
`TypeRows` checks L29’s complete text-entry form before translation,
using the existing text-entry rule. A method that steps 1 and 2 permit
receives UNKNOWN_EXTERNAL at an intrinsic whose message has no adopted
form; the existing closure propagation then refuses its callers. Earlier
refusals keep their exact reason lists. Call scanning, closure expansion
and translation are unchanged, preserving the historical M3 library API.
All three two-argument signatures have module regressions in M3 and M4;
no existing test comparison, fixture, reviewer set, pin or budget changes.

Implements **PLAN §6.1; docs/ir-spec.md L29, section 7 and 7.1**, alongside
the request's existing implemented sections below. `Translator.intrinsic`'s
invariant check is retained. No text or promise meaning changes.

Scoped results on the final code:

- Plan lift/Kotlin acceptance PASS (exit 0); lift 627 + 25 tests, Kotlin
  10 + 5 and structure 314 + 1 pass. CLI's 550 fast tests pass. The full module command is **RED
  only at NearMissCommandTest**, two pre-M6 Kotlin generator expectations:
  `gen.G0003#probe()[I` NULL_ELEMENTS versus ACCEPTED, and
  `gen.G0004#probe(Lgen/G0004Box;)V` NULLABLE_FIELD versus ACCEPTED. KN5 and
  ownership 5.0/6.2 permit those nullable boundaries. The generator recipes
  are the untrusted builder's, before a green full-module/gate claim.
  The other 42 CLI gate-tagged tests pass; no comparison is changed here.
- Fixtures build PASS, 2,043 units, zero errors; golden PASS, 1,956 IR,
  1,956 manifests, 10,108 Lean modules equal. All 15,976 tracked paths are
  inventoried against main: 15,920 byte-identical, 56 prior text-derived
  differences unchanged, each named with its hashes and authority.
- **review/M6-T5 alone PASS**, unchanged set/pins. The reviewer's
  TwoArgNoText probe produces five direct records and two closure records,
  both commands exit 0: null messages refused, literal/plain controls
  lifted, the closure caller refused with UNKNOWN_EXTERNAL of its callee.
- **evidence --all PASS**, 12,428/12,428 methods pass, all 1,956 saved
  results equal, zero stale/different/missing. No new triage re-save.

Required foreground root Gradle command PASS, exit 0, W325.171 s; no
M6-flake3 stop. Standalone foreground T0 PASS, total ok, W40.8/180 s,
C53.9, f1.73, judged31.1/S240 CPU s, Q4/1. The ordinary hook decides the
commit. No source or test is edited after these passing commands.

Full logs, timings, exact module failure and named golden inventory:
`docs/notes/m6-t1c-f1.md`, `docs/notes/m6-t1c-f1-data/`.
**No gate in this step by the person's brief.** Overall task stays in
progress; this is no reviewer verdict or round-1 completion. Next is the
builder's F3 patch rebase, then the reviewer's M5-F3b/M3-T18 pins, then the
lane-T checks and round 1. F2 remains nonblocking. Earlier requests,
reviewer waits and findings are retained below.

## Round 1: waits a third time; the review and the gate wait for each other (reviewer, 2026-10-21, lane S2 (cores 16–19); no verdict)

On branch HEAD `617036b75` (main `32b473402`, merged at `e0f49227f`). The brief's first check stops this round again. The request
is committed (first line `status: requested`, range `main...M6-T1c`). The branch's last lane-T gate is continuation 3's, below. It ran
on `4c29b73ee` and is **RED** (exit 2) at `review fixtures: M5-F3b FAILED (1)`, with `gradle build`, `review/M6-G3` and
`review/M6-T4b` cancelled. No green lane-T gate is recorded after the request, so there is no verdict and the first line stays
`status: requested`. No finding was attacked again, no fixture was filed, and `tests/fixtures/review/M6-T1c/` is unchanged (still no
`run.sh`). F1 to F3 of section 8 stay open.

**Checked on the branch** (reading, and one set alone; nothing timed):
- The red row is F3 of section 8, as the builder recorded it. `git apply --check mutation/patches/lift-const-d4-all-fields-not-fixed.patch`
  exits 1: "patch failed: frontend/lift/src/main/java/achates/lift/Lifter.java:345". The patch's last commit is M5's `7b28ff20e`. The
  branch changes no file under `mutation/patches/`. That path is the builder's (`agents/paths.toml`, `[builder]`), not the reviewer's.
- **review/M6-T5 alone: 1 FAIL**, on the install from the root Gradle command below (3.2 s wall). Check 2 prints
  `review.Calls5#checkNotNull2Null([I)V: at offset 2 (invokestatic): the call needs the text entry of its message on the stack`. That
  is F1, unchanged. The gate stopped before it reached this set (and before review/M3-T18, F3's other set). Its row would be red in
  any gate on this tree. The FAIL line says "(exit 0)" because `run.sh` line 89 reads `$?` after the `sed` pipe, not extract's exit.
  That slip is in my message only, and the set's verdict does not depend on it. I did not change it in this wait round.

**Why the wait does not end by itself.** F3 is an owner step that can come before round 1. Decision "M6-T1e-B1M" gives the order: a
builder writes the patch on the tree the gate reads, then the reviewer re-pins (here M5-F3b's `patches.tsv` and `changed-lines.sha256`,
`plant.tsv` if it moves, and M3-T18's `check-patches.tsv`). F1 is not an owner step. It is a defect of the trusted code
(`Translator.intrinsic` ends the extraction instead of a refusal with its reason, section 7 of `docs/ir-spec.md`; L29). Its repair is
builder-trusted's, and in the order of rounds a verdict asks for it. So even with F3 re-based and re-pinned, review/M6-T5 keeps every
lane-T gate on this tree red. By this brief, round 1 needs a green gate first. F2 does not block: neither package is in the gate's
pick of 500, so only `--deep` and the every-package run see it.

**Routed under STATUS "Needs a human"** (the person, through the operator), with two forms:
- **(a) The owners answer before round 1.** The builder re-bases F3's patch. The reviewer re-pins M5-F3b and M3-T18 on that tree.
  Builder-trusted repairs F1, and F2 if it chooses, on the branch, and adds them to the request. Then the lane-T R12 and gate run, and
  round 1 runs on them.
- **(b) Round 1 runs with no gate before it**, as decision "M6-F6-order" (2) chose for M6-F6's round 2, on the recorded red gate. It
  would reject with F1 to F3 and their repairs, and round 2 would wait for a green lane-T gate.

**My recommendation is (a).** The three findings have been on record since section 8, before round 1, so the owners can answer them
there. F3's route is "M6-T1e-B1M"'s either way. Form (b) spends one of the three rounds on findings that are already written down.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit: rc 0, 4.1 s wall (up to date),
no M6-flake3 stop.

## Lane-T checks before round 1, continuation 3: R12 PASS, reviewer set RED (builder-trusted, 2026-10-21)

Triage's required handoff is committed at `72f8b3411`: `evidence --all`
green, 12,428/12,428 pass, 1,956 results equal, zero stale. Main's advance
merges cleanly at `e0f49227f`, bringing `32b473402`. Rule 5's separate
audit commit is `4c29b73ee`: 22 task-owned STATUS additions, zero deletions,
zero restored obsolete lines. Required root Gradle commands and both hooks
pass; no native-trace stop.

Both checks run alone in the foreground on
**`4c29b73eebe90bc2afb2c17b229d13152db72852`**, lane T:
nproc 4, cpuset `0,2,4,6`, Q4/1, memory.max 7516192768.

| Command | Result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` (R12) | PASS, exit 0; all nine plants, every retained result equals fresh; baseline 80 methods / 125 operations / 4 packages | 398.224 |
| `make gate`, once | RED, exit 2; reviewer set `review/M5-F3b` | command 223.308; tier 222.8 |

Exact failed set row and tier total:

```text
review fixtures: M5-F3b                      FAILED (1)         21.0   1602.5     22.4
total FAILED wall=222.8 budget=600 limit=1800.0 C=615.5 f=1.00 judged=615.5 Q=4/1 S=2400.0
```

**Owner of the red set: reviewer of `review/M5-F3b`**, by this session's
routing rule. Its exact diagnostic (full gate log, line 2803):

```text
FAIL lift-const-d4-all-fields-not-fixed: the patch does not apply: error: patch failed: frontend/lift/src/main/java/achates/lift/Lifter.java:345
FAIL tools/Plant6.java
M5-F3b review set: 1 FAIL
```

This matches the previously recorded F3 in the step-before-round-1 section 8;
that section assigns rebasing the mutation patch to the untrusted builder,
then its pins to the reviewer. This session changes neither. No repair,
standalone set rerun, gate rerun or affected deep is attempted.

The gate stops early: 26 check rows, 22 ok, one failed and three cancelled
(`gradle build`, `review/M6-G3`, `review/M6-T4b`). Nine review-set rows:
six ok, one failed, two cancelled. No cap failure or wall-limit end; CPU
stays within its share. `evidence --all` was not reached in this gate;
its latest green is triage's committed handoff, not a new gate result.
Completed differential: 14,348 methods / 2,829,706 rows, zero mismatches,
timeouts or crashes (all memoized); conformance 125 operations passes.
Determinism, generated-code build, coverage and licenses pass.

**M6-T1c stays in progress; round 1 still waits for a green lane-T gate.**
The first line remains `status: requested`, range `main...M6-T1c`; the prior
reviewer records and F1–F3 remain. No waiting line or activation changes.
Affected deep remains after approval.

Implemented sections remain PLAN 3.3, D12, 6.1 and 7; `docs/ir-spec.md` 6a
(KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11; `docs/ownership.md` 5.0
and 6.2; `docs/naming.md` E1–E3; `plan/M6.md`, “Carried from M5-S3”.
Detailed record: `docs/notes/m6-t1c-lane-t3.md`; full outputs, table and
JSON timings/load: `docs/notes/m6-t1c-data/lane-t3-*`. Appendable run entry
for triage: `docs/notes/m6-t1c-lane-t3-run-entry.md` (`docs/runs/` is outside
this role's allowlist).



## Round 1: waits again for a green lane-T gate (reviewer, 2026-10-21, lane T (cores 0,2,4,6); no verdict)

On branch HEAD `150103999` (main `068797b70`, already merged at `7ddcf6f8f`). The brief's first check stops this round again. The
request is committed (first line `status: requested`, range `main...M6-T1c`). The branch's last lane-T gate is the one recorded in the
section below. It ran on `17ca96824` and is **RED** (exit 2, `evidence --all FAILED (1)`; `gradle build`, `review/M3-T4a` and
`review/M5-F3b` were cancelled). No green lane-T gate is recorded after the request. So there is no verdict and the first line stays
`status: requested`. No earlier finding's repair was read, nothing was attacked, no fixture was filed, and
`tests/fixtures/review/M6-T1c/` is unchanged (still no `run.sh`). F1 to F3 of section 8 stay open for round 1.

The red row was checked against the files and is as the builder recorded it. `tests/fixtures/review/M4/KRejects.kt` lines 10–13 put
`KRHold#<init>()V` in a `milestone: M6`, `verdict: ACCEPT`, `evidence: diff+monitor` part (this reviewer's owner update
`23a0252b3`, as section 8 lists it). The saved result `tests/fixtures/expected/evidence/kotlinc/review/M4/KRejects.evidence.json:7`
still says `REJECT`/`REJECTED`/`NULLABLE_FIELD`, and its last commit is M4's `3939a9b27`. The saved result is under
`tests/fixtures/expected/**`, which is triage's path and not the reviewer's (`agents/paths.toml`). Sections 8 and 9 already left
it to triage ("KRejects deep = `achates fixtures build --with-waiting` + `achates evidence --with-waiting`"). Triage's four-header
update `b17b018af` re-saved only the four test-writer files. Nothing in the reviewer's set or header has to change.

**Next:** (1) triage re-saves that one result (`achates evidence --update` on `review/M4/KRejects.kt`, with `--with-waiting` if the
`milestone: M6` part needs it) and commits. (2) The lane-T continuation runs the once-only `make gate` (and R12 if its rules call for
it after a fixture-results commit) and records it green, or its counted form. (3) Then round 1 runs on that record.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit: rc 0, 5.7 s wall (up to date),
no M6-flake3 stop.

## Lane-T checks before round 1: R12 PASS, gate RED (builder-trusted, 2026-10-21)

Required handoffs are committed: reviewer owner updates `23a0252b3`, merge
step (3) `fbf7fe629`, test-writer headers `1351b42c4`, triage evidence
`b17b018af`. Clean automatic merge `7ddcf6f8f` brings main `068797b70`;
rule 5's separate audit commit is `17ca96824` (19 task-owned STATUS additions,
zero deletions/restored obsolete lines). Both hooks pass T0.

Both checks ran alone in the foreground on **`17ca968249325662d1f5831fcc6c90a865f37470`**,
lane T, nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB:

| Command | Result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` (R12) | PASS, exit 0; all nine plants, every retained result equals fresh; baseline 80 methods / 125 operations / 4 packages | 487.392 |
| `make gate`, once | RED, exit 2; `evidence --all FAILED (1)` | command 272.495; tier 271.7 |

Exact failed row and tier total:

```text
evidence --all                               FAILED (1)         28.4   1561.5     71.6
total FAILED wall=271.7 budget=600 limit=1800.0 C=843.9 f=1.04 judged=805.2 Q=4/1 S=2400.0
```

**Owner: triage's stored evidence result**, as this request's step-before-round-1
sections 8–9 already assign. The affected reviewer fixture/set is
`review/M4/KRejects.kt` / `review/M4`. Its header and the product agree on
`review.KRHold#<init>()V`: ACCEPT / diff+monitor. The saved file
`tests/fixtures/expected/evidence/kotlinc/review/M4/KRejects.evidence.json:7`
still says REJECT / REJECTED / NULLABLE_FIELD. Evidence judges **12,428 of
12,428 methods pass**, zero fail; **1,955 saved results equal, one stale**.
There is no failed `review fixtures:` row. The gate has 27 check rows:
23 ok, one failed, three cancelled (`gradle build`, `review/M3-T4a`,
`review/M5-F3b`); seven review sets finished ok and two were cancelled.
No cap failure or wall-limit end; the CPU is within its share.

Completed differential: 14,348 methods / 2,829,706 rows pass, zero
mismatches/timeouts/crashes; conformance 125 operations pass. Determinism,
coverage and licenses pass. The gate stopped early, so no whole-gate pass
is claimed. Per the person's brief, **no repair or rerun**; no affected deep.
Task stays in progress and round 1 waits for a green lane-T gate. The first
line stays `status: requested`; prior reviewer records and F1–F3 remain.

Implemented sections remain PLAN 3.3, D12, 6.1 and 7; `docs/ir-spec.md` 6a
(KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11; `docs/ownership.md` 5.0
and 6.2; `docs/naming.md` E1–E3; `plan/M6.md`, “Carried from M5-S3”.
Full outputs, table, load/timing records and the owner handoff:
`docs/notes/m6-t1c-lane-t2.md`, `docs/notes/m6-t1c-data/lane-t2-*`.
Appendable triage entry for `docs/runs/M6.md`:
`docs/notes/m6-t1c-lane-t2-run-entry.md` (outside this role's run-log allowlist).

## Merge step (2): main merged and scoped checks pass (builder-trusted, 2026-10-21, lane S1; no gate)

Reviewer step (1) is committed at `2d2e3710a` (completion `2f7479229`). Merge
`cf0594a2c` brings main `a7e4893f5` automatically, without a conflict or hand
resolution. The M4-T2b README stays main’s bytes. Rule 5’s separate commit
`0dd2fbbab` records 13 task-owned STATUS additions, zero deletions and zero
restored removed lines; no cleanup was needed.

After that commit, the explicit lift/kotlin acceptance command passes (exit 0,
2.470 s; existing reports: 624 + 10 tests, zero failures/errors/skips).
Fixtures build passes (2,043 units, zero errors; 89 waiting parts unchanged).
Golden comparison passes: 1,956 IR, 1,956 manifests, 10,108 Lean modules equal.
All 15,976 tracked golden paths were inventoried: 15,925 match main, and the
51 differences are exactly the previously documented branch changes, unchanged
by this merge. Each is named and hashed in
`docs/notes/m6-t1c-data/merge2-golden-deltas.tsv` and read against the text in
`docs/notes/m6-t1c-goldens.md`.

Implemented sections remain PLAN 3.3, D12, 6.1 and 7; `docs/ir-spec.md` 6a
(KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11; `docs/ownership.md` 5.0
and 6.2; `docs/naming.md` E1–E3; and `plan/M6.md`, “Carried from M5-S3”.
No source, fixture or golden was hand-edited in this step.

This is the person’s merge step (2), **no gate here**. The request’s first
line, range, reviewer records and F1–F3 remain; the task stays in progress.
Next is reviewer step (3), then R12, the gate and round 1 on lane T.
Merge, rule-5, foreground Gradle/T0 and scoped-check records:
`docs/notes/m6-t1c.md`, data directory beside it.

## Merge step (1): review/M4-T2b's README to main's bytes (reviewer, 2026-10-21, lane S1 (cores 12–15); no verdict)

The merge of main before the lane-T checks goes in steps by role: (1) the reviewer sets `tests/fixtures/review/M4-T2b/README.md`
to main's bytes; (2) builder-trusted merges main (no gate); (3) the reviewer brings the README's "M6-T1c owner update" paragraph
to the merged branch; then R12, the gate and round 1 on lane T. On branch HEAD `36739f883`, main `a7e4893f5` (`Merge M6-T4b-f1`),
merge base `65ea3a18b`, `git merge-tree --write-tree --name-only HEAD main` exited 1 and named that README only. Commit `2d2e3710a`
is `git checkout main -- tests/fixtures/review/M4-T2b/README.md` (blob `4eba58a1` to main's `d63b8428`), an ordinary commit; the
owner-update version stays in `23a0252b3` for step (3). After it the same command exits 0 and prints one line:

```
c63d4310ab4fbbd8452df533837a2d7cb9ee7441
```

No file is named. The merged tree's README is main's blob. Only STATUS.md and that README changed on both sides since the merge
base. No set was run, no gate, no fixture filed; F1 to F3 of section 8 stay open for round 1. Step (3) runs review/M4-T2b alone on
the merged branch, which brings main's `expected/probes.txt` beside this branch's `tools/own6.py`.

## Round 1: waits for the lane-T gate (reviewer, 2026-10-21, lane T (cores 0,2,4,6); no verdict)

On branch HEAD `9829f129a` (nproc 4, cpuset `0,2,4,6`, `cpu.max` 400000/100000). The brief's first check stops this round. The request
is committed (first line `status: requested`, range `main...M6-T1c`). **No lane-T gate is recorded green after it:** the builder-trusted
continuation above stopped at main's merge preview, before R12 `scripts/gate.sh --prove-keys` and before `make gate`
(`docs/notes/m6-t1c-lane-t.md`). `docs/runs/M6.md` has no M6-T1c gate row. So there is no verdict and the first line stays
`status: requested`. No finding was read or attacked, no fixture was filed, and `tests/fixtures/review/M6-T1c/` is unchanged. F1 to F3
of section 8 stay open for round 1.

The merge waits on the reviewer's port of `tests/fixtures/review/M4-T2b/README.md`, which this round's brief does not include.
Both sides appended a paragraph after the merge base's (`65ea3a18b`) last paragraph, "**M6-T1e reviewer step (2026-10-20).**":
main appended "Since M6-T4b-f1" plus its merge-step (e) line, and this branch appended "M6-T1c owner update". Both paragraphs are
kept word for word, so the port loses nothing. A candidate was checked in a scratch index and not committed (`build/rv1c-r1wait/`,
HEAD not moved). It is main's file with this branch's paragraph and one blank line inserted just before the M6-T1e paragraph, which
leaves main's block as the file's tail. `git merge-tree --write-tree --name-only <candidate> main` names no file. The merged tree's
README is byte for byte the candidate. Every `+` line of `git diff 65ea3a18b main` and of `git diff 65ea3a18b HEAD` on the file is in
it. The paragraphs are then out of date order; that is the price of a clean merge. Once that port is committed, the lane-T
continuation (merge of main, rule 5's STATUS reading, R12, the once-only gate) comes next. Then round 1 runs on its recorded green gate.

The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before this commit; its result is in STATUS.md's line.

## Lane-T continuation stopped before R12 (2026-10-21)

Checked branch HEAD `23a0252b3f9ebb50f36cac94cb2c4f0c96d47a42`: the
reviewer's owner updates and required STATUS handoff are committed there.
The key companion is committed at `47f6e9e9c`. Lane T satisfies nproc 4,
effective cpuset `0,2,4,6`, and quota 4 cores; no other timed work ran in this
container.

Main has advanced from the last merged `65ea3a18b` to
`a7e4893f58f68de8ac84e108c142855e03b475ae`. The prescribed
`git merge-tree --write-tree --name-only HEAD main` reports a content conflict
in `tests/fixtures/review/M4-T2b/README.md`, a reviewer-owned file. The person's
instruction requires recording the conflicting files and stopping. No merge
or repair was attempted. **R12 `scripts/gate.sh --prove-keys`: not run;
`make gate`: not run.** These are not passing acceptance results; round 1
remains pending, the task stays in progress, and affected deep remains after
approval. The implemented PLAN/docs sections remain those in the request
below. The reviewer must reconcile this file before the next lane-T checks.

Required foreground root Gradle command: PASS, exit 0, 2.475 s wall.
Standalone foreground T0: PASS, exit 0, tier W7.8 s, C/f8.9 of S240 CPU s,
f1.03, Q4/1; no M6-flake3 stop. Preconditions, merge-preview output and full
logs are recorded in `docs/notes/m6-t1c-lane-t.md`. The earlier request and
reviewer's list/owner-update record are retained below.

## Builder-trusted step 2 request (2026-10-20, lane L1, cores 8,10)

The trusted code and its existing-product goldens are implemented. This is the
person's light-lane handoff: **no gate, R12 proof, affected deep, dry run or
activation has run on this lane**. Before round 1, lane T owns the planned
checks; the companion key update below and the list's owner updates are still
required. The reviewer's committed step before round 1 is retained verbatim
below (commit `f23c31b6f`). Main initially was `da7f45ae4`; while the final checks ran it advanced to
`65ea3a18b` through two changes of `agents/models.toml` only. The merge-tree
check was clean and that main was merged automatically in the code commit.
The separate rule-5 STATUS reading after `fbc5b7ee6` found only this task's
own five added lines; no stale union-driver line needed removal.

Implemented sections: PLAN 3.3, D12, 6.1 and 7; `docs/ir-spec.md` 6a (KN1–KN3,
KN5), L29/N7, 2.7/V-CST-1 and section 11's `m3-kotlin`; `docs/ownership.md` 5.0
and 6.2; `docs/naming.md` E1–E3; `plan/M6.md`, "Carried from M5-S3", and the
three constants-document leftovers in this task's step 2.

- Both `nullable` and `unsigned` are written from the existing strict reader.
  Only analysed origins reach it, including when an entry explicitly names a
  platform class. Receiver/descriptor offsets, closure members and each class
  record's own fields use the reader's facts. Flags only widen; types, code,
  refusals and the current `dup; ifnull` copy form are preserved.
- The adopted exact `(Object,String)V` `checkNotNull` row becomes
  `check.nonnull`; owner/origin/descriptor/interface-reference guards remain.
- The structurer list API and historical `Lifter.lift` have constants-taking
  overloads. Missing/unused records fail closed. Culprit selection includes
  exactly each method's read constants, through nested regions and outlines.
- Unit expectations carry the specific approved KN5/N7 amendments without
  changing reviewer-owned fixtures or dropping a byte comparison. The emitter
  example test now uses homogeneous-compiler documents, retaining every input,
  method, comparison and aggregate threshold.

Scoped module acceptance passes: **948 tests** (624 lift, 10 kotlin, 314
structure), zero failures/errors/skips, 74.213 s. Fixture build: **2,043 units,
zero errors**, 89 waiting parts unchanged. Golden comparison: **1,956 IR,
1,956 manifests, 10,108 Lean modules equal**. All **51 changed golden paths**,
the **47 nullable bits**, **9 semantic manifest entries** and **13 Lean files**
are named and read against KN5/KN4/E2 in `docs/notes/m6-t1c-goldens.md` and
`docs/notes/m6-t1c-golden-paths.txt`. Notes, final root/T0 results and command
records: `docs/notes/m6-t1c-lifter.md`, `docs/notes/m6-t1c-data/`. Final-code
root warm-up passes (268.679 s); after the clean merge it passes up to date
(0.647 s). Final standalone T0 passes: W23.2/180 s, judged33.3/120 CPU s,
4,230 smoke methods / 190,637 rows, zero mismatches/timeouts/crashes.

**Corrections to the prerequisite list's predictions (no rule or pin weakened):**
`review/M3-T1c/Refusals#checkNotNullTwoArgs` still names the fixture's own
analysed Intrinsics shadow; `review/M6-G5#nn2Itf` uses an InterfaceMethodref to
a class. Both stay refused under the existing origin/reference guards, and
neither header/pin needs N7's proposed change. The kit-only platform
`M3-T1a/programs/Intrinsics#ktTwoArg` does change. `KRHold#setP` keeps its
accepted verdict but gains E2's snapshot conditional at its nullable store;
its body is not byte-identical. The other list items remain the owners' steps.

**Companion prerequisite, outside the trusted-builder allowlist:**
`ExtractionMemo.CODE_ANCHORS` omits the reader, metadata library and Kotlin
runtime jars; `Affected.GENERATION` omits `frontend/kotlin/`. An authorized
untrusted builder/human must apply and test the concrete unapplied patch
`docs/notes/m6-t1c-key-anchors.patch` before R12. The gap and exact paths are
under STATUS's "Needs a human" and in the implementation note. The patch
applies cleanly; it has not been applied or represented as a passing key proof.

Group N's waiting lines and evidence/header ownership remain intact. The
remaining order is the companion/owner updates, the lane-T checks and round 1,
the triage dry run, activation, round 2 and operator finish. This task is not
Done and has not been pushed.

---

# M6-T1c — the lifter fills the flags

## Step before round 1 (reviewer, 2026-10-20, lane L1 (cores 8, 10); no gate)

The list the task's step 1 asks for (`plan/M6-tasks.md`, M6-T1c, "Steps", item 1), written before the code exists: no set is brought,
nothing a set checks is changed. The builder-trusted's request comes after the code, and this file gets its status line then.

**What it read.** `main` at `da7f45ae4` (M6-T1b's `frontend/kotlin` reader, M6-T1e's checker and emitter, M6-T1d's harness); the
text: `docs/ir-spec.md` 6a (KN1 to KN3, KN5) and V-FLAG-1, `docs/ownership.md` 5.0 and 6.2, `docs/naming.md` E1 to E3; `plan/M6-tasks.md`,
"Task 1: the design" (KN4 (d) and (f), the notes N7 to N9, R2-N2 to R2-N9), M6-T1c and M6-T2c; `tests/fixtures/CATALOG.md`'s notes on
the M6-T1e files; the 115 review sets' sources, `reads`, pins and tools.

**The property the sets are held to.** The lifter writes into each kotlinc document exactly the flags that main's reader gives the
analysed classes' members (6a: one function places each flag by the descriptor after the three guards; only `true` is ever placed), and
nothing else of the document changes but the one row N7 adds to L29 (`checkNotNull(Object, String)` as a `check.nonnull`). Every reader
of a slot then reads that flag (5.0; E1 to E3). A pin that holds today's flagless reading of a flagged slot moves; a pin of the
reader's facts, of bytecode or of a refused member does not.

**How the list was made** (the tools and the evidence are filed under `tests/fixtures/review/M6-T1c/`; its README says how).
1. Every Kotlin class file the sets hold or read was built: the 483 Kotlin fixtures, the waiting ones included, and the 12 promoted
   review `.kt` files through `achates fixtures build --with-waiting` (818 class files); the 36 probe-only `.kt` files of 11 sets through
   the install's kotlinc (382 class files; `kprobes.sh`).
2. Main's reader (`achates.kotlin.MetadataFacts`, KN1 to KN3, compiled from `frontend/kotlin/src/main`) was run over all of them
   (`Dump1c.java`): a member is listed when any of its slots gets a true flag. Fixtures: 76 members in 34 files, none `unsigned`
   (`expected/flags-fx.tsv`). Probes: 688 members, 318 of them `unsigned` (`expected/flags-k.tsv`).
3. A dry run of the activation, with main's checker and emitter, which read the flags since M6-T1e: the reader's flags flipped on a copy
   of each IR golden (the canonical layout kept, so the line numbers below are the golden's), then `validate-ir`, `check` and `lean`,
   diffed against the manifest and Lean goldens (`dry.py`, `expected/dry.txt`); and the same on each set's own extraction of its Kotlin
   parts, every concrete method an entry (`dry2.py`, `expected/dry2.txt`). What the dry run cannot show: the lifter's own changes
   (N7's row, the three documents built without their constants) and the harness's inputs (M6-T1d feeds `null` and the unsigned edge
   values where a flag is: the evidence results).
4. Each set's pins, tools and `reads` were read against the flagged members (`pins.py`, `reads.py`, then by hand).

The hand-derived list of `docs/ownership.md` 6.2 agrees with the reader on every product file and every promoted part it names; the
mechanical list adds what 6.2 says it does not inventory ("not the whole inventory of affected tools"): the sets whose tools re-derive
the goldens (section 3 below).

### 1. The flagged members (the reader on main; `expected/flags-fx.tsv`)

| File (kotlinc) | Members the reader flags | In today's IR golden |
|---|---|---|
| `kotlin/ownership/OwnCalleeAfterNpe` | `dead([II)I` a | golden line 60 flips |
| `kotlin/ownership/OwnIdentityNullTest` | `isNull`, `isSet`, `guard` ([I) a; `boxNull`, `boxSet` (Box) b | lines 8, 33, 58, 80, 101 |
| `kotlin/ownership/OwnNullCheckThenUse` | `nt`, `ntElse`, `guardedWrite` a | lines 8, 32, 58 |
| `kotlin/ownership/OwnNullGuardAssign` | `guardAssign` a | line 8 |
| `kotlin/ownership/OwnNullReturn` | `nothing()[I`, `maybe(I)[I` ret | lines 10, 35 |
| `kotlin/pitfall/PitObjEqualsLike` | `sameValueOrNull(Pt,Pt)` b | line 128 |
| `kotlin/spec/KtIntrinsicsCheckNotNull` | the eight `bang*` methods' array parameter | lines 8, 27, 46, 74, 93, 117, 131, 149 |
| `kotlin/ownership/OwnKtNullableField` | field `w:[I` | line 23 (the class record) |
| `kotlin/ownership/OwnNullFieldSetter` | field `w:[I` | line 45 |
| `kotlin/ownership/OwnTypeBoxed` | field `Slot.boxed:Integer`; `param(Integer)I` p0 | line 36; `param` is refused by the lifter (no slot) |
| `kotlin/ownership/OwnTypeFinalFieldMutableObj` | field `Holder.sb:StringBuilder` | line 29 |
| `kotlin/spec/FieldDefaults` | fields `NullArray.w:[I`, `NullObject.d:Defaults` | lines 324, 332 |
| `review/M3-T1a/Intrinsics` | `size`, `maybe`, `firstOrNull`, `whenNull`, `letSize` a | lines 166, 319, 395, 601, 707 |
| `review/M3-T1c/Kt` | `firstOrNeg`, `lenOrZero`, `bang`, `whenNull` a; `elvisChain` a, b | lines 8, 121, 122, 213, 263, 440 |
| `review/M3-T4b/Arrs` | `sizeOrNeg` a | line 225 |
| `review/M4-T3a/ValueInitLeak`, `ValueInitOrder` | field `Wrap.pt:Pt`; and `Wrap.late:Late` | line 37; lines 77, 78 |
| `review/M4/KAccepts` | `safeCall`, `bang` (KABox) b | lines 275, 422 |
| `review/M4/KRejects` | `KRHold#setP` value, `KRHold#getP` ret, field `KRHold.p`, `elvis` b | lines 87, 270, 406; `getP` is not in the golden (it is in the set's own extraction) |
| no slot in any document | `equals(Object)` of every data class (`OwnKtDataClass*`, `OwnRecord*`, `KAPt`, `KRPair`, `Seg`, `Tag`): refused `UNSUPPORTED_TYPE`; the nullable `String` constructors of `OwnExnAppClass`, `ThrowAppExn`, `ThrowNameGrammar`: not in the documents (L35 consumes them); `UnsupBoxing`, `UnsupCollection`, `UnsupStringParam`: refused | nothing |
| waiting (group N, no golden yet) | `KtBangBang`: the array or `Cell` parameter of its eight `bang*` methods; `OwnKtSafeCallField`: field `Holder.w:[I`, `lenParam([I)I` a. The other group-N files (`OwnKtInteropField`, `OwnKtLateinitRead`, `OwnKtNonNullTypes`, `OwnKtPlatformJdk`, `OwnKtValFields`, `OwnKtLateinitIs`, `UnsupNelDetail`) have no flagged member: their first goldens are flagless | their first goldens |

47 IR golden lines flip in 19 goldens; every such golden's manifest changes its `ir_sha256`. **Verdicts that move in the product
goldens** (`expected/dry.txt`; the text each follows): `OwnNullReturn#maybe`, `#nothing`: `NULL_ELEMENTS` → ACCEPTED (5.0, a return where
`ret` is `nullable`; the Lean gains both functions, `Option.none` for the null return: E2); `OwnKtNullableField#<init>`: `NULLABLE_FIELD`
→ ACCEPTED (5.0, a `nullable` field is outside DA); `FieldDefaults`: `NullArray#<init>`, `NullObject#<init>` `NULLABLE_FIELD` → ACCEPTED
and their callers `nullArrayRead`, `nullObjectRead` `UNKNOWN_EXTERNAL` → ACCEPTED (5.0 and 5.1); `OwnNullFieldSetter#set`: `NULLABLE_FIELD`
→ `ALIAS_STORE` (5.0: a store of `M((P(0)))`, not a bare fresh root, into the flagged field); `review/M4/KRejects`: `KRHold#<init>`
`NULLABLE_FIELD@38` → ACCEPTED (5.0). Every other flagged method keeps its verdict, its manifest entry and **its Lean byte for byte**
(a flagged parameter that is only tested or checked: E1's root is the `Option` every reference already is, E2 reads the snapshot as
today): `OwnIdentityNullTest`, `OwnNullCheckThenUse`, `OwnNullGuardAssign`, `OwnCalleeAfterNpe#dead`, `PitObjEqualsLike`,
`KtIntrinsicsCheckNotNull`, `M3-T1a`'s five, `M3-T1c`'s five, `Arrs#sizeOrNeg`, `KAccepts#safeCall`, `#bang`, `KRejects#setP`,
`#elvis` (its `AMBIGUOUS_PATH` stays: 6.2).

### 2. The sets whose own pins read a kotlinc part's flags as the lifter gives them today

| Set | The lines that move | The text each move follows |
|---|---|---|
| `review/M4` | `expected/KRejects.kotlinc.txt`: `REJECT review.KRHold#<init>()V NULLABLE_FIELD@38` → an ACCEPT line (`reads=[] writes=[] ret=fresh`); `KRejects.kt`'s header, lines 10–11 (`KRHold#<init>()V`, `NULLABLE_FIELD`) → ACCEPT, `diff+monitor` (the reviewer's fixture; its evidence golden is triage's). The other flagged members keep their lines (`safeCall`, `bang`, `getP`, `setP` ACCEPT; `elvis` `AMBIGUOUS_PATH@51`; `KRPt#<init>` `NULLABLE_FIELD@37`): `dry2.txt`, 1 move in 44 methods. `tools/Judge.java` reads no flag. | 5.0: a `nullable` field is outside DA; a store of `const null` into it reports nothing; `KRPt#<init>`'s receiver leaves before `y` is written (rule 5, independent); 6.2's `review/M4` rows |
| `review/M6-T1a` | `expected/verdicts.txt`: line 11 (`nullRet`: `NULL_ELEMENTS` → ACCEPTED), 17 and 25 (`inner`: → ACCEPTED), 18 (`probe2-out` `outer`: `UNKNOWN_EXTERNAL` → ACCEPTED), 26 (`probe2-out5s` `outer`, the check stripped: → `NULL_ELEMENTS`, the call result's `M` returned unflagged), 20 and 28 (`outerCast`: `UNSUPPORTED_INSN:ldc`, `UNKNOWN_EXTERNAL` → lifted, N7; its verdict is then the checker's), 31 (`clearThenReread` → ACCEPTED), 34 (`clearV`), 36 (`condMove`), 38 (`condMoveThenRead`), 41 (`nullStoreJoin`), 43 (`nullStoreReread`) (`NULLABLE_FIELD` → ACCEPTED), 39 (`nullStore`: `AMBIGUOUS_PATH,NULLABLE_FIELD` → `AMBIGUOUS_PATH`); `run.sh` lines 174–176, the named checks that quote today's readings of `nullStore`, `clearV`, `condMove`, `condMoveThenRead`. The `jgroups` lines (javac, ECJ) stay. `expected/facts.txt`, `facts-forged.txt` (the reader's facts) and `shapes.txt` (bytecode) stay. `dry2.txt`: 3, 2, 7 moves in `Probe1`, `Probe2`, `Groups`. | 5.0 (the boundary of a `nullable` parameter, return and field), KN4 (a′) (`nullStore`), 6.2's `review/M6-T1a` rows 78–86, N7 |
| `review/M3-T1c` | The kotlinc pin `expected/kotlinc/Kt.ir.json` is the author's kit lifter's output and equals the product golden byte for byte today; after the activation the product golden's lines 8, 121, 122, 213, 263, 440 read `"nullable":true` and the kit's do not. The set compares the kit's output with its pin (only under `--deep` or `KOTLIN_LIB`: the gate never reads this pin), so no line moves by itself; round 1 decides whether the kit's documents get the reader's flags. N7: `Refusals.asm`'s header, lines 37–38 (`checkNotNullTwoArgs([I)I`: `UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL`) → the lifted form (the reviewer's fixture; the product goldens `expected/{ir,manifest,evidence}/assembler/review/M3-T1c/Refusals` are triage's); `expected/assembler/Refusals.ir.json` (the kit's; it already differs from the product golden at line 294) keeps the kit's refusal. | 6a's placement (KN2); 6.2 row 60; L29's M6 row (N7, KI3) |
| `review/M3-T1a` | As M3-T1c: `expected/kotlinc/Intrinsics.ir.json` is the kit's (it differs from the product golden already, 13 lines: the kit refuses `callPriv`), compared only under `--deep`; the product golden's lines 166, 319, 395, 601, 707 flip (`size`, `maybe`, `firstOrNull`, `whenNull`, `letSize`). N7: `programs/Intrinsics.asm`'s `ktTwoArg` is a helper program (no marker), lifted by the kit alone: no pin moves. | 6a; 6.2 row 59 |
| `review/M6-T5` | `expected/calls5.tsv` line 15 (`checkNotNull2Ldc`): the lifter's outcome moves from the refusal to `lifted check.nonnull,return`, which the pin's third column already allows "once M6-T1c lifts the adopted row" (`tools/calls5.py`); `--update` after. | N7, KI3 |
| `review/M6-G5` | `expected/manifest.txt`, `plants.txt`, `records.txt` line 17 and `run.sh` line 68: the control `spec.ItfCalls#nn2Itf([I)I` `REFUSED UNSUPPORTED_INSN:ldc@1; UNKNOWN_EXTERNAL:…checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V@3` → lifted. | N7 |
| `review/M3-T6` | `--deep` only: `KtAlias#deep([[II)[I` loses `NULL_ELEMENTS@18` beside `ALIAS_STORE@18` (`dry2.txt`); its header says `ALIAS_STORE` alone, so `tools/attribution.txt` line 80 holds and the result gets nearer the header. `tools/results.py` compares each evidence result with its header and manifest golden (no reading of its own): it moves when the test writer's headers and triage's results move (section 3). | 5.0, a return where `ret` is `nullable`; 6.2 row 62 |
| `review/M4-T3a` | No pin moves: `Wrap#<init>()V` (`NULLABLE_FIELD` → ACCEPTED in the set's own extraction, `dry2.txt`) is a support member the set does not judge, and the `.own.txt` pins are the prototype's, which ignores a field flag (`own6.py` stops on a parameter or return flag only, line 430); the product goldens' class records flip (above). | 6.2 rows 67–68 |
| `review/M3-T4b` | A fixture-pipeline set without pins of its own; the product golden's line 225 flips, no verdict moves. | 6.2 row 61 |

**Sets with hand-set flags equal to the reader's: no move** (the activation's first witnesses). `review/M6-T1d` (`tools/flags.txt`: 9 slots,
`flags1d.py` sets them without reading the old value) and `review/M6-T1e` (`tools/flags.txt`: 13 slots, `docs1e.py`): slot for slot the
reader's flags on `Kt1d.kt`, `Kn4k.kt`, `Kn4m.kt` (`flags-k.tsv`; `dry2.txt` shows the same verdict moves their pins already hold). M6-T1e's
set ran alone on main: 24 ok, 38 verdict lines equal, 7 s.

**Sets with flagged members whose pins hold no lifter reading of a flag: no move.** `review/M6-T1b` (the 88 flagged members are
`Kn1b.kt`'s, read by the reader alone: `expected/reader.txt`; `Names1b.kt` and `Trees2b.kt`, whose records and manifest entries are
pinned, have none); `review/M6-T2a` (274 flagged members, 272 `unsigned`: its pins are bytecode shapes, the metadata's own lists and
the lifter's `LIFTED`/refusal lines, which no flag changes; `dry2.txt`: 0 verdict moves in 307 methods); `review/M6-T3a` (nine data-class
`equals(Object)`: refused), `review/M6-T4a` (`D5#equals`, `SDA#equals`: refused; `nul`, `nulAs`: bytecode and JVM lines, 0 moves in 192
methods), `review/M4-T16c` (`KData#equals`: refused), `review/M6-F2` (`rethrowOrZero(RuntimeException,I)`: refused `UNSUPPORTED_TYPE`),
`review/M6-T2d` (`Cast6d.kt` through `javap` only). Sets with a `.kt` part and no flagged member: `M2-T2b`, `M3-T3a`, `M3-T3b`, `M4-T6`,
`M5-deeprow-f1`, `M5-T1d-d3`, `M6-F1`, `M6-F4`.

### 3. The sets whose tools re-derive the product goldens and meet a true flag (what 6.2 does not inventory)

| Set | What it reads | The lines or checks that move | The text |
|---|---|---|---|
| `review/M4-T2a` | `tools/goldens4.py` over every IR and manifest golden, in the gate (not only `--deep`), through `judge16d` and `review/M4-T2b/tools/own6.py` | `own6.py` line 430 raises `NotImplementedError` on a `nullable` parameter or return: the 12 goldens with a flagged parameter or return (section 1) stop it; the 7 with a field flag only are read with the flag ignored, so the prototype says `NULLABLE_FIELD` where the product now accepts (`OwnKtNullableField#<init>`, `FieldDefaults`'s four, `KRHold#<init>`) and `NULLABLE_FIELD` where it says `ALIAS_STORE` (`OwnNullFieldSetter#set`) | 5.0, read by the prototype or skipped by name: never a guess |
| `review/M3-T3c` | `tools/Manifests3c.java`, the v1 prototype over the manifest goldens (the gate's pick of 500; `--deep` all) | `m6Ids` hands KN4's entries to the M6 readers; the nine flag-moved entries above need the same hand-off (the prototype has no flag) | 5.0; the set's own `m6Ids` rule |
| `review/M2-T6a` | `tools/M2Goldens.java` over every fixture's goldens (`--m2-only` is not passed by `run.sh`; the gate's picks, `--deep` all), validated by `review/M2-T1a`'s `Spec2` | `Spec2.java` lines 522 and 530: V-FLAG-1 as the M2 text has it, "flags not false": every one of the 19 flipped goldens that the pick takes fails it | V-FLAG-1 as 6a's KN5 amends it |
| `review/M3-T4a` (checks 1 and 7), `review/M4-T4a`, `M4-T4b`, `M5-T1c` | `review/M4-T4a/tools/Reemit4.java` over the Lean goldens (M3-T4a: the gate's picks, `--deep` all) | `Reemit4.java` lines 101–108: an `M(p)` at a use other than a null test throws (`IllegalStateException`, "E2's boundary, M6-T1c's flags"): the newly accepted methods with an `M` at a boundary (`OwnNullReturn#maybe`, `#nothing`; the default-null constructors of `OwnKtNullableField`, `FieldDefaults`, `KRHold`); the tested-only flagged methods emit the same bytes (section 1), so E2's three forms are all the reader lacks | E1 to E3 (`docs/naming.md`), 5.0 |
| `review/M3-T6` | `tools/results.py`: every evidence result against its header (`review/M3-T3c/tools/headers.py`) and manifest golden | Moves with the test writer's headers and triage's results: `OwnNullReturn.kt` lines 6–7 (`REJECT`, `NULL_ELEMENTS` → ACCEPT), `OwnKtNullableField.kt` 6–7, `FieldDefaults.kt` 17–27 (four parts), `OwnNullFieldSetter.kt` 7 (`NULLABLE_FIELD` → `ALIAS_STORE`), `KRejects.kt` 10–11 (the reviewer's), `Refusals.asm` 37–38 (the reviewer's) | 5.0; `docs/fixture-format.md` 6 |
| `review/M5-F4`, `M5-T2c`, `M5-F3b-f1`, `M3-R2`, `M3-S1`, `M3-D2spike`, `M2-S1`, `M1-S1`, `M5-T1d-d3` | goldens, with no reading of a flag (`Refusals5.java` line 1699 writes false flags into its own stubs) | Nothing expected: the files they name are javac, ECJ or unflagged (`M5-F4`'s `ThrowNameGrammar`: `_Under#<init>(String)` is in no document; `M5-T2c`'s gate package of `KtIntrinsicsCheckNotNull`: its Lean is byte for byte the same). The gate after the activation is the check | — |
| `review/M3-T18`, `M4-F4`, `M5-F3a`, `M5-F3b` (the java-patch pin sets), `M5-mutdeep-f2` | `achates mutate`'s counts of changed goldens per patch; `probes9r.sh` copies `KtIntrinsicsCheckNotNull.kt` as a source | No pin names a flagged file; a patch on null stores or returns can change one golden more or fewer once `OwnNullReturn` and the four constructors are accepted: triage's dry run (step 3) says, the reviewer re-pins | — |

### 4. The activation's own moves (step 4), not a flag's

The N group's waiting lines leave `STATUS.md` and the 22 waiting files of groups N and D get their first goldens. The sets that pin
the waiting state: `review/M6-F1` (check 4, "7 catalog rows, waiting lines and covers tokens"), `review/M6-F2` (check 5, "the 22
waiting lines of groups N and D, the goldens of the 7 group-none files only"; its `tools/ir8.py` writes false flags and counts
`@NotNull` on every reference parameter, which `OwnKtSafeCallField`'s `Holder.w` and `lenParam` would fail if the set were extended to
group N), `review/M6-F4` ("the waiting line and the goldens agree with the plan"). `tests/fixtures/CATALOG.md` lines 1826 and 1843
name the re-derivation. The group-N files' first goldens carry flags only in `KtBangBang` and `OwnKtSafeCallField` (section 1).

### 5. `unsigned`

The reader places `unsigned` on 318 probe members (`M6-T1a`'s `Kn2r3`, `Kn12`, `Ctx`, `Probe1`; `M6-T1b`'s `Kn1b`; `M6-T2a`'s three;
`M6-T1d`'s `ub`, `ul`) and on no fixture on record. No pin of the lifter's reading moves either way (the dry runs: 0 verdict moves; no
pin holds a flag's text but `M6-T1d`'s hand flags, which already carry `unsigned` on `ub` and `ul`). KN5 names both flags and the reader
already sets both; M6-T2c's text says "the flag is set by KU4". **The request should say whether this task writes `unsigned`**; the list
is the same either way.

### 6. Observations for round 1 (no finding on `main`; readings the dry run shows)

- **O1, accepted today and refused after the flags** (in `M6-T1a`'s probes only; nothing on record, no pin): `Kn12`'s
  `RBox#constructor-impl(Rec)Rec` and `unbox-impl()Rec` (a value class over `Rec?`: the parameter or field is flagged, the return is
  the value class itself, unflagged, so an `M` returned is `NULL_ELEMENTS`: KN2's placement, R2-N2, R2-N9, N8); `Kn12Kt#outerF([I)I`
  (`ACCEPTED` → `NULL_ELEMENTS@34`: the local function `loc(a: IntArray?)` is a synthetic `outerF$loc` with no recorded signature, so no
  fact, so the flagged `k` passed to it is a null to an unflagged parameter: KN2 guard 1, 5.0). `Box#constructor-impl([I)[I` and
  `unbox-impl` gain `NULL_ELEMENTS` beside `ALIAS_RETURN`. Each is the text's reading; they are for M6-F2's count and M6-T7's report
  (a local function is a shape N8 does not name).
- **O2, a reason that moves to another refusal**: `Kn12`'s `WithSecondary#<init>()V` `NULL_ELEMENTS@54` → `UNKNOWN_EXTERNAL` of the
  secondary constructor (the callee's own refusal comes first); `Mf2`'s facade member `MF#mfTwo` `UNKNOWN_EXTERNAL` → `NULL_ELEMENTS@1`
  (the kind-4 facade gets no fact, R2-N4, while the part's member is flagged, so the delegated `M` is returned unflagged);
  `Props#<init>` loses `NULLABLE_FIELD` beside `ALIAS_STORE`; `Acc#<init>`, `Clash#<init>`, `M6-T1b`'s `Del`, `Priv`, `Sp` constructors
  `NULLABLE_FIELD` → ACCEPTED; `DfltImpl#getDp` gains `NULL_ELEMENTS` beside its `UNSUPPORTED_TYPE`.
- **O3, R11 holds where 6.2 says it may not**: 6.2 row 66 says `KAccepts`'s `safeCall` and `bang` have an `M` at a use, so section 9's
  byte-preservation condition no longer holds; the dry run shows their Lean byte for byte the same (and every tested-only flagged
  method's). R11 is a sufficient condition; the row is cautious, not wrong.
- **O4, the gate never reads the two kit pins**: `M3-T1a`'s and `M3-T1c`'s kotlinc pins are compared only under `--deep` or
  `KOTLIN_LIB`, so those sets stay green in the gate whatever the lifter writes; `make deep` sees them. `M3-T1a`'s already differs from
  the product golden (13 lines).
- **O5, the hand flags**: `M6-T1d`'s and `M6-T1e`'s `flags.txt` equal the reader's flags slot for slot; neither tool checks the old
  value, so both stay idempotent on the lifter's documents.

### 7. What the next steps owe

- builder-trusted, with the code: its `git grep` list against sections 2 and 3 (any set it adds is read at round 1); whether `unsigned`
  is written (section 5); N7's row.
- triage (step 3, the dry run): the 47 IR lines, 19 `ir_sha256`, 9 manifest entries, 5 Lean packages and the evidence results of
  section 1; the first goldens of the 22 waiting files; `achates mutate`'s counts for section 3's last row.
- the test writer (at the activation, CATALOG's notes): the headers of section 3's `review/M3-T6` row that are not the reviewer's.
- the reviewer, at round 1: `review/M4` (`KRejects.kt`'s header and pin), `M6-T1a` (`verdicts.txt`'s 14 lines, `run.sh`'s three checks),
  `M3-T1c` (`Refusals.asm`'s header; the kit pins' divergence stated or the reader's flags given to the kit's documents, with `M3-T1a`),
  `M6-G5` (`nn2Itf`), `M6-T5` (`calls5.tsv`), `M4-T2a` (`goldens4.py`: 5.0 read or the flagged goldens skipped by name), `M3-T3c`
  (`m6Ids` for the flag-moved entries), `M2-T6a` (`Spec2`'s V-FLAG-1 brought to KN5), `M3-T4a` and `M4-T4a` (Reemit4's E2 forms),
  `M3-T6` (with triage's results), `M6-F1`, `M6-F2`, `M6-F4` (at the activation); the set `review/M6-T1c` gets its `run.sh`: the
  lifter's flags against `expected/flags-fx.tsv` and `flags-k.tsv`, and the dry runs against the real goldens.

### 8. The owner updates, after the code (reviewer, 2026-10-21, lane S1 (cores 12–15); no gate)

**The precondition holds.** The builder's key-anchor commit is on the branch: `47f6e9e9c` ("M6: cache: anchor Kotlin extraction
inputs"), recorded by STATUS's line "M6-T1c · builder, the key anchors applied; the reviewer's owner updates next" (`a301beabc`). Read at
`a301beabc`: the code (`fbc5b7ee6`, `140d6279c`), the request above, and the text as `main` (`65ea3a18b`) has it: `docs/ir-spec.md` 6a
(KN1 to KN3, KN5) and L29 with its M6 row; `docs/ownership.md` 4, 5.0, 5.1 and section 9's E1 to E3; `docs/naming.md`;
`docs/fixture-format.md` 3.1, 4 and 6.

**The property** (section 0's): the lifter writes into each kotlinc document exactly the reader's flags, and nothing else changes but
N7's row; every reader of a slot reads that flag. A pin that holds a flagless reading of a flagged slot moves to the text's reading; a
pin of the reader's facts, of bytecode or of a refused member does not; no check is dropped or widened.

**The sets brought to the text.**

| Set | What moved | The text |
|---|---|---|
| `review/M4` | `KRejects.kt`: the part `KRHold#<init>()V` is `milestone: M6`, `ACCEPT`, `diff+monitor` (the prose after the header is 5 lines for 7, so no code line moves and the product goldens are the same files); `expected/KRejects.kotlinc.txt` line 6 is `ACCEPT  review.KRHold#<init>()V  reads=[] writes=[] ret=fresh - callees=0`, the only line `PIN=1` rewrote. `run.sh` step 2 takes the files with a REJECT part (KRejects stays in it: 128 methods judged, the part of M6 deferred in the scratch root of M4), step 3 (`--deep`) the files with an ACCEPT part (82 parts). `KAccepts`: no line moves. The new part's differential in the real root: KRejects' 10 methods judged, 10 pass, 1 differential result read (its evidence result differs from triage's saved one until triage records it). | 5.0 (a `nullable` field is outside DA; a store of `const null` into it reports nothing) |
| `review/M6-T1a` | `expected/verdicts.txt`: the 14 lines section 2 names (11, 17, 18, 20, 25, 26, 28, 31, 34, 36, 38, 39, 41, 43), and two new lines, `outerCast`'s lifted body (`tools/verdicts.py` prints it with the others: the call, `check.nonnull t1`, the return). The named checks that quoted the flagless readings say the flagged ones, each with the flag it reads (`topNullable`, `inner`/`outer`, `outerCast`, `nullStore`, `clearV` with `clearThenUse` and `clearThenReread`, `condMove`, `condMoveThenRead`, `nullStoreJoin`, `nullStoreReread`). New: `tools/slots.py` and `expected/slots.txt` (every true flag of the probes' documents; each is the reader's, `expected/flags-k.tsv`; none in the Java documents) with a check. 96 ok (88 ok and 6 FAIL before). | 5.0, KN4 (a′) and (d), N7, KN2's placement |
| `review/M3-T1c` | The judge's class path gains the install's `kotlin` and `kotlin-metadata-jvm` jars (with `KOTLIN_LIB` or `--deep` the lift of `Kt` threw `NoClassDefFoundError: achates/kotlin/MetadataFacts`: no document). `expected/kotlinc/Kt.ir.json` lines 8, 121, 122, 213, 263, 440 are `nullable` and the pin is the product golden byte for byte. `tools/Judge.java`'s `withFacts` gives the kit's two lifters' documents main's reader's facts (`MetadataFacts`, placed by the judge after a leading `this`; only true flags), and both still write the product's bytes. With `KOTLIN_LIB`: all ok. | 6a (KN1, KN2's placement, KN5) |
| `review/M2-T2b` | `run.sh` builds `:frontend:kotlin:jar` and puts it and `kotlin-metadata-jvm` on the class path (the same `NoClassDefFoundError` on `Nops.kt`, in the gate part). `Nops.kt` has no flagged member: no pin moves. | 6a (KN1) |
| `review/M4-T2b`, `review/M4-T2a` | M4-T2b's `tools/own6.py` reads 5.0's flags: the table's rows and nothing else (a flagged receiver stops it). M4-T2a's `goldens4.py` loses its 6 FAIL lines (`OwnKtNullableField#<init>`, `OwnNullFieldSetter#set`, `FieldDefaults`' four); 15 of the 19 flagged goldens are read (before, the 12 with a parameter or return flag were counted unread; the other 4 are unread for a block or a JDK callee, as before) and their 103 entries are the manifests' line for line; a new plant, `OwnNullReturn#maybe` planted with the prototype's reading of the document with every flag cleared (`NULL_ELEMENTS@21`), is reported. Every set that installs own6 is green alone: M4-T2a, M4-T2b, M4-T16d, M4-T1d, M4-T3a. | 5.0 |
| `review/M3-T3c` | `Manifests3c.m6Ids` also hands over a flagged method outside `m4Ids` whose v1 reading has NULL_ELEMENTS, the code 5.0's boundary removes: `OwnNullReturn`'s `maybe` and `nothing` (145 entries taken as they stand, 143 before). With every manifest judged (check 2 as `--deep` runs it): 0 failures on 1,956 (1 before, `OwnNullReturn`). | 5.0 |
| `review/M2-T6a`, `review/M3-T4a` | `Reemit2.resultType` and `Reemit3.resultType` write `JResult`'s argument in parentheses when it is an application: `OwnNullReturn#nothing` is the first accepted method with an array result and no body of M3, and both readers wrote `_root_.JResult _root_.JArrayRef _root_.JInt`. With every pair or package: M2-T6a 0 failures on 1,748 goldens, M3-T4a's check 1 every package of 1,956. | `docs/naming.md`, the signature ("The result is `JResult T`") |
| `review/M5-F3b-f3` | Plant L8b re-planted on the text the code gives `Lifter.culprit` (each method is checked with the constants it reads); `expected/caught.txt` unchanged. | the code's leftovers (`plan/M6.md`, "Carried from M5-S3") |

Each README says what changed. `review/M6-T1c` gains `probes/TwoArgNoText.asm` (F1's evidence) and its README line; no `run.sh` yet
(round 1).

**Corrections to the list (no finding).**
- N7: `review/M3-T1c/Refusals#checkNotNullTwoArgs` and `review/M6-G5#nn2Itf` stay refused, as the request says (L29, *The library*: an
  analysed class with the owner's name is an ordinary call; `nn2Itf`'s `InterfaceMethodref`); both sets are green, and no header or pin moves.
- `KRHold#setP`: my dry run's flagged document is the branch's IR golden byte for byte, and the product's emitter on it gives the branch's
  `Funs.lean`, with E2's `maybe1` at the store; section 1's sentence that its Lean stays byte for byte misread the dry run.
- `review/M2-T6a`: Spec2's V-FLAG-1 is never asked of a flagged document (every flagged record is M3's or later); what met the flags is
  Reemit2's result type (above). `review/M3-T1c`'s kotlinc pin is the product's lift, which the kit's lifters are compared with (not the
  kit's alone). `review/M3-T1a`'s pins are the kit's reading (no move; its README names the M6 reading: the product golden and
  `frontend/structure`'s `ReviewedM3DocumentsTest`, which amends those pins explicitly). `review/M3-T3c`: the field-flag entries are M4
  entries, taken as they stand; only `OwnNullReturn`'s two needed the hand-off. Reemit4 meets E2 on `OwnNullReturn` and `KRejects` only.

**Findings for round 1** (the sets stay as they are).
- **F1. L29's two-argument rows with a message that is not a text entry end the extraction.** `review/M6-T5`'s probe
  `Calls5#checkNotNull2Null` (`aload 0; aconst_null; invokestatic kotlin/jvm/internal/Intrinsics.checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V`;
  the class verifies, and on the JVM the call is `check.nonnull`: `NullPointerException` on `null`, nothing otherwise) is refused on `main`
  (`UNKNOWN_EXTERNAL`, an ordinary call), and the pin's third column allows the lifted `check.nonnull` once the row is lifted. On the branch
  `achates extract` exits 2 with no document ("the call needs the text entry of its message on the stack", `Translator.intrinsic`), and so
  does every extraction whose closure holds such a method (a caller with `--closure`). L29 lifts the call with its text entry and has no
  row for one of the four signatures whose `String` argument is a null entry; neither outcome the text allows is a stop of the run
  (section 7: a refusal with its reason). The same stop holds since M3 for `checkNotNullParameter` and `checkNotNullExpressionValue` with
  a message that is not an `ldc` (`paramNull`); the adopted row widens it to `checkNotNull(Object, String)`. Evidence: `review/M6-T5`
  (1 FAIL, "achates extract failed on probes/Calls5.asm"), `tests/fixtures/review/M6-T1c/probes/TwoArgNoText.asm` (`cnn2Null`,
  `paramNull` and `callsCnn2Null` with `--closure` exit 2; `cnn2Ldc` and `plain` lifted).
- **F2. E2's boundary has no Lean form in the text.** The goldens of `kotlin/ownership/OwnNullReturn` (`maybe`'s return) and
  `review/M4/KRejects` (`KRHold#setP`'s store) hold `let maybe<N> ← if _root_.Java.isnull ⟦x⟧ then .ok _root_.Option.none else (do .ok ⟦t⟧)`.
  `docs/ownership.md` 9's E2 gives the meaning (none when the snapshot is none, otherwise the tree at `p`); `docs/naming.md` gives no
  spelling and no `maybe<N>` temporary (its list: `q`, `r`, `len`, `row`, `arr`, `sel`, `ret`, `tag`, `b`, and M4's `obj`, `fld`, `res`,
  `wb`). review/M4-T4a's Reemit4, written from the text alone, stops on both packages (`IllegalStateException`, "E2's boundary"), and
  review/M3-T4a's check 7 with every package fails on them; the gate's pick of 500 holds neither (green there, `--deep` red). The forms
  are M6-T1e's emitter's; M6-T1c's flags are the first to reach them on record. The meaning emitted is E2's on both (the snapshot `r` or
  `_set___`, the root `«#A0»` or `«#P1»`; on `maybe`'s path that allocates nothing, `«#A0»` is E3's placeholder and `r` is none).
- **F3. A java-patch that the code's edit of `Lifter.java` leaves stale.** `mutation/patches/lift-const-d4-all-fields-not-fixed.patch`'s
  hunk at `// The run is fixed.` no longer applies (the branch adds `KotlinFlags flags = new KotlinFlags(compiler);` beside it and moves the
  BLOCKS scan into the loop below): `review/M3-T18` ("stale, the patch does not apply to the tree") and `review/M5-F3b` (`Plant6`: "the patch
  does not apply") are red in the gate part. The patch is the builder's (`mutation/patches/**`) to re-base; after it this reviewer re-pins
  M5-F3b's `patches.tsv` and `changed-lines.sha256` (`plant.tsv` if it moves) and M3-T18's `check-patches.tsv`.

**What waits for its owners** (no reading of this reviewer's; those sets stay red until then):
- the test writer: the headers of `OwnNullReturn.kt`, `OwnKtNullableField.kt`, `FieldDefaults.kt` (four parts) and `OwnNullFieldSetter.kt`
  still say the flagless verdicts; review/M3-T3c's check 3 (4 failures) and review/M3-T6 fail on them (the manifests moved in `fbc5b7ee6`);
- triage: those files' evidence results and `review/M4/KRejects`' (the ACCEPT part of `KRHold#<init>` with its differential), which
  review/M3-T6 reads;
- the builder: F3's re-base.

**No move, read on the branch** (each green alone): `review/M3-T1a` (with `KOTLIN_LIB` too: the kotlinc pin is the kit's output byte for
byte), `KAccepts`, `M6-G5`, `M6-T1d`, `M6-T1e`, `M6-T1b`, `M6-T2a`, `M4-T3a`, `M4-T4a`, `M4-T4b` and `M5-T1c` (their own documents),
`M3-T3a` and `M3-T3b` (with `KOTLIN_LIB`: their kotlinc pins byte for byte); `M6-F1`, `M6-F2` and `M6-F4` move at the activation (section 4).

**Runs** (each set alone as a gate gives it: `bash run.sh .`, a `cli loaded` set through `reads_loaded_gate` on its picked tree with a
scratch memo store; lane S1, cores 12–15, 1-minute load 1.8 to 15.2):
- every gate set's `run.sh` (112) once, before the last two changes: 105 ok; red: M6-T5 (F1), M5-F3b and M3-T18 (F3), M3-T6 and M3-T3c
  (the owners' headers and results), M2-T2b and M5-F3b-f3 (brought after the sweep, then ok alone). 2,267 s of wall, 3,024 CPU s. Above
  60 CPU s in one run at f = 1.00 (this sweep reads no probe): M4-T2b's two loaded runs, 63.3 and 62.4 (the same before own6's change,
  124.6 + 2.4 against 125.0 + 2.4 user + sys; M4-T2b's cost on these cores is known since M6-T1e's round 2), and M3-T16b, 74.3, at load 6.1
  (untouched here).
- each set touched, alone after its last change: M4 (and its `--deep` part for KRejects in the real root), M6-T1a, M3-T1c (and with
  `KOTLIN_LIB`), M2-T2b, M4-T2a, M4-T2b, M4-T16d, M4-T1d, M4-T3a, M3-T3c (gate part red on the test writer's headers only; check 2 with every
  manifest ok), M2-T6a (and every pair), M3-T4a (gate part ok; every package: check 1 ok, check 7 F2), M5-F3b-f3.
- The root Gradle command (decision "M4-S3", item 11) ran once in the foreground before the first commit: exit 0, 4.5 s (up to date).

### 9. Merge step (3): the owner-update paragraph on the merged branch, and the sets alone (reviewer, 2026-10-21, lane S1 (cores 12–15); no gate)

**The precondition holds.** Builder-trusted's step (2) is committed: merge `cf0594a2c` (main `a7e4893f5`, no conflict, no hand
resolution), rule 5 `0dd2fbbab`, checks `cf28ca005`, recorded by STATUS's line "M6-T1c builder-trusted, merge step (2)" ("merge step
complete; reviewer step (3) next"). Main is still `a7e4893f5`, and it is the merge base now.

**The README.** `tests/fixtures/review/M4-T2b/README.md` is main's bytes (blob `d63b8428`, the prefix of the file, byte for byte), then
one blank line and the "M6-T1c owner update (2026-10-21)" paragraph of `23a0252b3` unchanged, after main's last paragraph ("Since
M6-T4b-f1", with its merge-step (e) line), in the order of the dates. Every `+` line of `23a0252b3`'s README change is in the file. One
line follows it, as main's paragraph has one: what the paragraph says, read again on the merged branch (below). Nothing else in the set
changed: no tool, pin, expectation or plant, so nothing it checks is loosened. The paragraph's text is the same as before, and it is
still true. Main's merge brings `docs/ownership.md`'s typed junctions (section 4 and 5.1, rule 4) and the checker's `MethodAnalysis`
and `State`, but not the prototype (`docs/notes/ownership-m4` is the same) and not `own6.py`. What changed: main's
`expected/probes.txt` (`b19_class_flow_of_an_argument`'s `W=[]`) and this branch's `own6.py` are in the same set now.

**Runs** (each set alone as a gate gives it, `build/rv1c-o/sweep.sh`: `bash run.sh .`, or a `cli loaded` set through
`reads_loaded_gate` on its picked tree with a scratch memo store; lane S1, 1-minute load 1.6 to 7.9; this sweep reads no probe, so
f = 1.00):
- **review/M4-T2b alone: all ok**, both loaded runs (whole and trace). Judge: 121 probe documents, 200 expectations, 0 differ; the
  product's 1,104 lines are main's `expected/probes.txt` byte for byte; the prototype (with `own6.py`) agrees on every probe it reads but
  the 1 of `expected/notes.txt` and cannot read the same 6; the JVM agrees with the model on 183 of 183 accepted probes; the M4-T3a set's
  106 pinned lines; 60 random documents, 1,951 methods, the prototype agrees on every one, the JVM on 1,515 of 1,515 accepted. The four
  plants of the gate are seen (`rule3aOff`, `callNoKill`, `oneRound`, `callLeaveOff`). CPU: 82.9 and 82.5 s per run (W 77.3 and 76.9 s).
  This is above the cap's 60 with every check ok. On these E-cores the set read 63.3 and 62.4 at the owner updates (section 8), so it
  costs about 30 % more now. I did not measure the cause (main's checker or the host). That is recorded here, not judged: the lane-T
  gate judges it with its probe.
- **The paragraph's counts, read again** (`build/rv1c-o/g4/flagged.py` over the 19 flagged goldens with review/M4-T2a's `own5` and
  review/M4-T16d's prototype, as `goldens4` installs them): 15 read, 103 entries, 103 the same as the manifests; the 4 unread are a
  block (`PitObjEqualsLike`, review/M3-T1a's `Intrinsics`, review/M3-T4b's `Arrs`) or a JDK callee (`KtIntrinsicsCheckNotNull`'s
  `java.util.Arrays#copyOf([II)[I`), as before.
- **The sets that install `own6.py`: all ok.** review/M4-T2a (85 checks; the plant "a nullable return read without its flag
  (NULL_ELEMENTS@21)" in `OwnNullReturn#maybe` reported; 15.0 and 12.4 CPU s), review/M4-T16d (16.5 s wall, 23.5 CPU s), review/M4-T1d
  (18.7 and 18.5), review/M4-T3a (20.8).
- **The other sets my owner updates touched: ok, except M3-T3c, which is red only on the test writer's headers.** review/M4 (7.3 and 7.0
  CPU s), review/M6-T1a (96 ok, 0 failed; 37.5 and 36.6), review/M3-T1c (23.7), review/M2-T2b (39.2), review/M3-T1a (README only at the
  owner updates; 29.1 and 29.2), review/M2-T6a (30.7), review/M3-T4a (all checks pass; 39.7), review/M5-F3b-f3 (38.5).
  **review/M3-T3c: red, the test writer's:** check 3, "headers against the manifests", has 4 failures out of 12,428 entries. They are
  the four headers section 8 names, which are unchanged since it: `OwnKtNullableField#<init>`, `OwnNullFieldSetter#set` (codes
  `NULLABLE_FIELD` in the header, `ALIAS_STORE` in the manifest), `OwnNullReturnKt#maybe` and `FieldDefaults`' `NullArray#<init>`. After
  those headers, the evidence results are triage's. No other check fails (26.2 CPU s; a loaded set stops at its first red run).
- **The wider runs of section 8, read again:** review/M3-T1c with `KOTLIN_LIB`: all ok (`Kt` lifted 15, mismatches 0;
  `Kt.ir.json` is the pin byte for byte). review/M3-T3c with every manifest (`GATE_DOCS` raised in a scratch copy): check 2 gives the
  1,956 manifest goldens byte for byte (145 that KN4 moves taken), and only check 3's 4 headers fail. review/M2-T6a with every pair:
  1,748 goldens judged, 0 failures. Its FAIL lines are those of section 8's scratch-copy run, line for line: the live part reads the
  copy's own path. review/M3-T4a with every package: check 1 matches all 1,956 packages; check 7 is F2, unchanged (Reemit4's
  `IllegalStateException` at E2's boundary on `OwnNullReturn` and `review/M4/KRejects` only, 1,954 same). review/M4's ACCEPT part of
  `KRejects` in the real root (`achates evidence --with-waiting`): 10 methods judged, 10 pass, 1 differential result read; the saved
  evidence result differs (`KRHold#<init>` REJECT to ACCEPT) until triage records it, as before.

**Reds and their owners:** review/M3-T3c (the test writer's four headers, then triage's evidence results); review/M3-T4a's every-package
check 7 (F2 of section 8, a finding for round 1 that builder-trusted's request answers; not in the gate's pick of 500). F1 to F3 of section 8 stay open for round 1; their sets (M6-T5, M3-T18, M5-F3b) are not
touched by the owner updates and were not run here. No fixture filed, no verdict; the first line stays `status: requested`. Next: R12,
the gate and round 1 on lane T. The root Gradle command (decision "M4-S3", item 11) ran once in the foreground before the first commit:
exit 0, 4.2 s.

### 10. The re-pins before round 1 (option (a)), and every set alone (reviewer, 2026-10-21, lane S1 (cores 12–15); no gate)

**The precondition holds.** All three owner steps of option (a) (STATUS "Needs a human", answered by the operator) are committed on
the branch. Builder-trusted's F1 repair is `45a19b77f`. The builder's F3 re-base is `e8afd2a6a`. Triage's `evidence --all` is
`99ca50bde`: green, 12,428/12,428 pass, 1,956 results equal, nothing updated, "no finding for builder-trusted". Head `99ca50bde`, clean.
I do not judge F1's repair here; round 1 reads it. The builder's line says it stopped before this re-pin, because both of its focused
`achates mutate` commands stopped at the harness (below). The person's brief orders the re-pin now.

**F3's patch, read again against its entry** (`mutation/catalog.toml`, `lift-const-d4-all-fields-not-fixed`: "reads only the fields
that the lifted methods ask for, not every static final field that D declares"; 2.7, L38.5). Against `e8afd2a6a^`, the patch changes
in two places. Its hunk header is `@@ -357,14 +357,18 @@` (was 345/13/17). It has one new context line,
`KotlinFlags flags = new KotlinFlags(compiler);`, between `List<Stage> out` and the loop, where the branch's `Lifter.java` has it. No
`+` or `-` line moves. The 23 changed lines hash to `680d710c…`, the pin in `review/M5-F3b/expected/changed-lines.sha256`. The counts
are the pinned 12/1 (`ExtractedConstants.java`) and 7/3 (`Lifter.java`) of `expected/patches.tsv`. The planted bug is unchanged: the
empty scan at step 1, `world.constants.requested(…)` before the loop, the BLOCKS scan and class row deferred into it, and the batch
filtered to the requested fields. The flags line it now carries is applied after the reasons. The in-process plant (`tools/Plant6.java`)
gives the entry's two rows of `expected/plant.tsv` unchanged: `BAliasOne#aAt(I)I` `LIFT CLINIT_SIDE_EFFECT -> ACCEPT`, and
`BAliasOne.A` absent -> extracted.
- **review/M5-F3b: no pin byte of the patch moves.** One comment line in `changed-lines.sha256` and a README paragraph say that it was
  read again.
- **review/M3-T18: nothing moves.** The gate part is all ok: 103 entries and 103 patches; strict apply; the changed lines through
  `PIN_SETS`. `expected/check-patches.tsv` (the `--deep` judge) has no line for this entry, so `--deep` still asks it for
  `applies, compiles, changed <n>` with n > 0. A line there would loosen that, so none is added.

**One more row of review/M5-F3b re-pinned: the message only.** Once the patch applied, `tools/probes6.py` had 2 differences from
`expected/plant.tsv`, both in one row: `lift-const-d3-multianew-sum-of-counts`'s error (group d3). The variant's whole-document lift
failure, V-CST-4 on `/constants/1` ("more than 1024 constant array elements for review.BMulti"), now names `review.BMulti#at(II)I`.
It used to name `review.BExact#at(I)I`. The cause is the branch's code (`fbc5b7ee6`): `Lifter.culprit` now checks each method with the
constants it reads. `plan/M6.md`, "Carried from M5-S3", asks for exactly this: before, `culprit` "can name a static reader in place of
the true culprit of an invalid document". `BMulti#at` is the one reader of `BMulti.G` (`new int[25][40]`, 1,025 elements; the mutant
counts 65). `BExact.T`'s 1,024 elements are valid. The new name is the true culprit; the error and the variant are the same. The row
has been red since that code, out of sight: Plant6 stops on a patch that does not apply, so `probes6.py` never ran (section 8's sweep
and the gate of `4c29b73ee`). Re-pinned with a header comment and a README paragraph. After it: 420 lines, 0 differences; all ok, 39.4 CPU s.

**The slip, fixed (my set; optional by the brief).** The brief names "review/M6-T1c's run.sh line 89". review/M6-T1c has no `run.sh`
yet (round 1 adds it). The line is `review/M6-T5/run.sh` line 89, as the third wait recorded: the FAIL line gave the exit of the
`sed` pipe. It now reads extract's own exit (`xrc=$?`, first in the `else` branch). I checked it with a plant: a scratch root whose
`bin/achates` exits 3 on `extract`. The new line prints `(exit 3)`, and the old line, on the same plant, `(exit 0)`. The set's checks,
pins and verdict are unchanged, and its README says so.

**F4 (new): `docs/ownership.md` 6.1 cites a part that the flags moved.** For builder-trusted, before the lane-T checks.
- **The defect.** review/M4-T3b is red alone. 6.1's row `field-nonnull | REJECT` cites `kotlin/ownership/OwnNullFieldSetter.kt`.
  That file's one part, `set([IZ)V`, is `REJECT ALIAS_STORE`, `monitor`, `covers: rule:params-borrowed` since the test writer's
  re-derived header (`1351b42c4`). 6.2 itself says so: "the recorded NULLABLE_FIELD becomes ALIAS_STORE (a borrowed owned path)".
  `tools/index3b.py` reports three FAIL lines: check 6 (evidence `monitor` against the row's `none`; covers lacks `rule:field-nonnull`)
  and check 7 (`ALIAS_STORE` is not among field-nonnull's codes).
- **Why it was not seen.** The set was green in section 8's sweep, which ran before those headers. No gate has reached it since:
  `17ca96824` stopped at `evidence --all`, and `4c29b73ee` stopped at M5-F3b.
- **Whose it is.** The table is the text, and the text is builder-trusted's path (`agents/paths.toml`). The Java twin stays as it is
  (NULLABLE_FIELD).
- **Two forms, each tried on a scratch copy of the text** (`index3b.py --table=`; then the whole set on a scratch root):
  1. The path moved to the `params-borrowed | REJECT` row's Kotlin cell (that row's evidence is `monitor`, and ALIAS_STORE is one of
     its codes). The set is all ok unchanged: 0 FAIL, 138 paths, 344 parts, 579 results.
  2. The path dropped. That gives 0 FAIL but 137, 343 and 578, under `run.sh`'s floors, so I would re-read the floors by name first.
- **Fixture.** None is filed again: review/M4-T3b holds F4 as it stands.

**Every set alone on this branch, as a gate gives it.** The runs used `build/rv1c-o/sweep.sh`: `bash run.sh .`, or for a
`cli loaded` set `reads_loaded_gate` on its picked tree with a scratch memo store. They ran in the gate's order, the timed sets last.
The tree was the one above, with every change of this section but the records. Lane S1, 1-minute load 0.8 to 10.7.
- **Result: 115 sets, 114 ok, 1 red: review/M4-T3b (F4).** 2,341 s of wall, 3,129 CPU s. review/M5-F3b, review/M3-T18 and
  review/M6-T5 are among the ok sets.
- **CPU over the cap.** Above 60 CPU s in one run: review/M4-T2b's two loaded runs, 81.2 s each (W75.5; section 9 had 82.9 and 82.5),
  every check ok. Highest plain set: review/M3-T3b, 59.1 at load 5.9.
- **Not run.** Four directories have no `run.sh`, and a gate runs none of them as a set:
  - `C1-S4-f1`: step 0's probes.
  - `M3-T4b`: its files are fixtures; `evidence --all` and the goldens read them, and triage's `99ca50bde` is green.
  - `M5-mutdeep-f2`: probe scripts.
  - `M6-T1c`: gets its `run.sh` at round 1.

**The harness stop, as it touches the sets** (observation; the builder's to repair, recorded in `docs/notes/m6-t1c-f3.md`).
`mutation/RunCatalog.java` line 1836 drops every install jar named `kotlin-*`. That includes Achates' own `kotlin-0.1.0.jar`, so the
unpatched control of the lift module does not build. No set the gate runs plants through `achates mutate`. The gate's mutation step is
`--self-test`, which builds nothing (RunCatalog's doc). review/M5-F3b plants in process against every install jar. Two `--deep` runs
do plant through it, and both will stop on every lift entry until that repair: review/M3-T18's deep step 1 and the deep tier's
mutation analysis. Neither is judged here, and no pin changed for them.

**Reds and their owners:** review/M4-T3b (F4: builder-trusted's 6.1 cell; under form 2, then my floors). F1 is for round 1 to read,
and F2 stays open and non-blocking. F3 is answered by the re-base and these pins; round 1 reads it with the rest. No verdict; the
first line stays `status: requested`. Next: builder-trusted's F4, then the lane-T checks (R12, the gate) and round 1. The root Gradle
command (decision "M4-S3", item 11) ran once in the foreground before the first commit: exit 0, 4.1 s (up to date), no M6-flake3 stop.
