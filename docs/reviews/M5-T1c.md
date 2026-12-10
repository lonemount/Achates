status: approved
diff range: main...M5-T1c

# Review: M5-T1c, reviewer step and round 1 (approved)

**Branch** `M5-T1c` at `28d26761` (the merge of M5-T1b's `375c8dbc`, its reviewer step and round 1, into `32801e0d`); the task's
implementation `d8f050ad..5b5407f4` and its request `32801e0d`. The trusted part of the task is `frontend/emit`: `ConstantEmitter`
(new, 94 lines), `Flow` (11), `Heap` (10), `LeanEmitter` (9: the guard of M5-T1b gone, `Consts.lean` from the record) and `Translator`
(4), with the tests `ConstantDocs`, `ConstantsTest`, `ConstantsRunTest` (the guard test of M5-T1b removed). No fixture, golden,
`lean/`, `docs/naming.md`, `docs/ownership.md` or `docs/promise/**` line changed in the task, and no `assumes` word is new. The rest of
`main...M5-T1c` is M5-T1b's, reviewed there (approved in its round 2, `bc3b0894`, after the repair `48e602db`, which this branch does
not hold yet: it comes with `main` once M5-T1b is merged; nothing here depends on it, every document of this review is valid under both).

**The property.** For every valid document with constants, the five modules the emitter writes are what `docs/naming.md`, "Extracted
constants (`Consts`, M5-T1a)" gives for the record (`docs/ir-spec.md` 2.7) and for the facts the checker hands the emitter
(`docs/ownership.md` 9): `Consts.lean` from the record alone (the names of the triple's UTF-8 in lower-case hex, the literals at the
boundary type and width, every array node once in postorder with its length bound by `decide`, the field `Option.some` of its root, rooted
references), a read at the JVM access width, a frozen path read from the rooted global and never made a parameter, a root variable or a
write-back component; a document without constants keeps its bytes; and the package computes what the JVM computes for every method the
checker accepts.

## The reviewer step: the second readings learn the constants

The builder's gate stopped at `review/M2-T2b` on `M2-T1d/tools/Blocks.java`'s switch over `Ir.Place`: M5-T1b's reviewer step had already
added that arm (and five others) on branch M5-T1b, `2f6b673d`, so I merged M5-T1b (`375c8dbc`) into this branch first (`28d26761`, a clean
merge of reviewer files only). Then the readings of the emitted form, which had the M1 text of an empty `Consts` hard-coded and no static
place, were taught the text; nothing is judged more loosely, and each change holds only for a document with constants, which no golden has
before M5-T1d's activation:

| Set | Change | Alone |
|---|---|---|
| `M1-S1` (`tools/Reemit.java`, base of Reemit2, 3 and 4; `tools/Goldens.java`) | `Reemit.consts`: `Consts.lean` from the record, read from naming.md's section alone (the M1 text without one); `constRead` (the read, under `Java.ofBool`, `ofByte`, `ofShort`, `ofChar` for a narrow scalar); `m5Record`: a record with a static place is outside the M1 to M3 readers, as a body of M3 or M4 is, and Reemit4 judges it; `Goldens` hands the golden's `constants` with the records it writes | ok, 29 CPU s |
| `M2-T6a` (`tools/Reemit2.java`) | `Consts` through `Reemit.consts` | ok, 26 |
| `M3-T4a` (`tools/Reemit3.java`, `tools/CheckerFacts.java`) | `Consts` through `Reemit.consts`; `CheckerFacts.root` writes S(F) as Reemit4's `#S<class>#<name>:<descriptor>` (which no local and no `P<k>`/`A<n>` can be) instead of throwing | ok, 50 at load 13 |
| `M4-T4a` (`tools/Reemit4.java`) | `assign x (load static F)` is `let x := <the read>`; a path from S(F) is read from `_root_.«#constants».f_…`; S(F) is no kept root, no variable of the control flow, no component; a write through it or a write-back to it throws (the checker accepts none); four other readings for the power probes of round 1 | ok, 38; no pin moved |
| `M3-D2spike` (`tools/ObjNames.java`, `run.sh`) | `Consts` is part of the model and its declarations the package's own; check 7 (new): on generated documents with constants every `Java.<name>` written is sealed (32, the four conversions and every load among them), every other global a runtime name or the package's own (14); power: without `Consts` 57 constant names are undeclared | ok, 39 |
| `M1-S2`, `M2-S1`, `M3-S1`, `M4-T4b` (compile the tools above) | none | ok, 13, 18, 20, 38 |

Before the step, the readers fail on a document with constants: `Flow objects` throws in `CheckerFacts.root` on S(F) (both documents),
and `ObjectsBlocks` with Reemit or Reemit3 refuses the document (a `NullPointerException` on the static place). The documents are those
of round 1's set (below). Where the text is silent the readings take the product's layout of `Consts` (a blank line before each `def`,
the dotted `def «#constants».f_…` rather than a `namespace` block: as `Funs` writes `def p.A.f`), recorded as notes, not findings.

## Round 1: fixtures filed

`tests/fixtures/review/M5-T1c/` (`run.sh [--deep]`, 26 CPU s alone, `--deep` 307; README.md; `reads`, proven by `scripts/gate.sh
--prove-reads M5-T1c`). All checks pass on the branch.

1. **Documents** (`tools/gen5c.py`): seeds 1 to 3 (`--deep` 1 to 20), each a document of 54 methods with the Java program it stands for
   (holders of every scalar type and of arrays of every leaf type up to three dimensions, ragged rows and rows of length 0, a nested
   holder, the reader's own class as a holder), and `edges` (every leaf type at both ends of its range, names `é<k>` with a combining
   mark, `𝔸Z` with a supplementary letter, holders `Hπ`, `H𝔸`, a nested one, N = 1024 in one class, a `boolean[][][]`). The shapes:
   scalar reads and narrow returns; chains of rows to an element; lengths; sums over every row in nested loops; rows and tables handed to
   read-only helpers (row, table, `[J`, `[B`, `[C`); a parameter written from a table and through a callee that writes it beside a
   borrowed row; a fresh array of copied scalars returned; P(0), A(0) and two frozen roots in one method with a row kept across the
   rebinding of its table's local to `null` and back (the independent fixture the request says is missing); joins of one path; a switch
   over a table's value; recursion over a table; a join point in a recursive method; `continue`; an outlined block. Eight shapes the
   checker must refuse; their verdicts are pinned (`expected/verdicts.txt`: `ALIAS_RETURN`, `STATIC_ARRAY_WRITE`,
   `ALIAS_ARGS,STATIC_ARRAY_WRITE`, `ALIAS_ARGS`, `AMBIGUOUS_PATH` three times, `NULL_ELEMENTS`).
2. **Text:** the product's five modules equal Reemit4's over the checker's facts on every document, byte for byte; Reemit, Reemit2 and
   Reemit3 block by block (`Consts` whole); `-Dalt=constsNamespace`, `constsInlineEmpty`, `constsUpperHex` change `Consts` and
   `constsNoWiden` changes `Funs`.
3. **Semantics:** every accepted method on six inputs (402 lines in the gate: g1 276, edges 126), the JVM's outcome against the product's
   package built against `lean/` and asked through its entry: all equal in fixpoint mode; `--deep`: 21 documents in fixpoint and fuel
   modes, all equal.
4. **Reverse reading** (`tools/consts5c.py`): each built package's `Consts` and `Funs` parsed back against the record (g1: 39 records,
   113 definitions, 74 nodes; edges: 21, 39, 18), and a document without constants keeps the M1 text byte for byte; seven planted errors
   (two definitions swapped, a child moved, upper-case hex, `native_decide`, a byte read without `ofByte`, a node read from `Funs`, a
   leaf changed) are each named.
5. **Power of check 3:** a char read widened as a short changes 6 of 126 answers (`--deep`: the byte minimum, the boolean true and the
   int maximum planted in `Consts` too, each changes answers).

## Findings

None. Every filed check passes on the branch.

## What I tried that did not break it

- The product against the second reading on 4 documents (gate) and 21 (`--deep`), 54 methods each, and the JVM on every accepted
  method: no difference. The text's sentences each hold in the product's output: records in key order; `f_<hex>_<hex>_<hex>` and `_a<id>`
  (injective: a hex component holds no `_`); every reference rooted; `Bool.true`/`false`, `v#w`, `(-v#w)` (the minima of every type
  included); `JArray α` with α nested as in "Arrays (M3)"; each node once, empty ones too, children before parents; `by decide` on the
  nodes only, not `native_decide`, none in `Funs`; `maxRecDepth 16384` once; the reads at the access width; a row read by `aaload` along
  the path from the global; no `«#P»`/`«#A»` variable, parameter or result component for a static (the mixed shape's result is
  `(JInt × JArrayRef JInt)`, the written parameter alone).
- Loops, outlines, join points in a recursive method and `continue` with frozen paths: the global is never a parameter of the loop,
  outline or join function, and the index locals of a frozen path are carried where it is used.
- One field name with four descriptors (`N:I`, `N:J`, `N:[I`, `N:[[I` in one holder): four distinct names, the package builds and
  answers 5 = 7 − 7 + 2 + 3.
- A holder name of 30,000 characters and a field name of 20,000 (hex of 60,000 and 40,000): the package builds and runs.
- Rebinding a local between two tables, a table and `null`, a table and a parameter, or in a later loop turn: the checker refuses each
  (pinned), so no model reads the wrong table; the JVM would tell.

## Notes (no fixture, no verdict)

- **N1** (pre-M5, not this task's): a leaf read through 40 dimensions does not build (`(deterministic) timeout at «LCNF compiler»`,
  913 lines of `Funs`), for a parameter and for a constant alike: each step of a path is read again from the root where it is used
  ("A path is read where it is used"), so a chain of d rows is about d²/2 reads. 20 dimensions build (263 lines). A loud failure of the
  build, never a wrong model (naming.md: "a method beyond the limit is an elaboration error"); the builder's 255-dimension test reads
  only the outer length for this reason.
- **N2:** the text does not fix the layout of a `Consts` with constants (blank lines; a dotted `def` or a `namespace` block) or whether
  it keeps a header comment; the product writes it as `Funs` is written and the second reading takes that. `-Dalt=constsNamespace` (the
  M5-T1a review's own reading in `Text1.java`) is the other reading, and the pins would tell a change.
- **N3:** review/M4-T4a's stand-in checker `Facts4` does not read a static place; Reemit4 gets S(F) from the product checker's facts
  (`CheckerFacts`). The M4-T4a set's documents hold no constant.
- **N4** (reader limitation, pre-existing): Reemit4 spells the roots `P<k>`/`A<n>` in the same map as the locals, so a local literally
  named `P0` would be misread as the root (a false difference, never seen); S(F)'s `#S…` cannot meet a local.

## review/M5-T1b's consumer check (`cbfbc4a2`)

Run alone on this branch, review/M5-T1b failed four lines besides its findings: its check 4 pinned the emitter's stop until M5-T1c
(`NodeNotHandled` naming M5-T1c; `achates lean` exit 2, one line, no package), which this task replaces as plan/M5-tasks.md says. The
check now asks M5-T1c's form of the same document: `Consts.lean` equal to naming.md's text for its one record, written by hand in the set
(`Review5.CONSTS`), `Funs` reading the table through the rooted global with its checks and no root variable, and `achates lean` exit 0
with the same `Consts.lean`; both lines ok. Its F1 and F2 lines stay red here: they are M5-T1b's findings, repaired by `48e602db` on
M5-T1b (approved at its round 2), which this branch gets with `main`. `git merge-tree` of this branch and M5-T1b's head is clean (the
set's round-2 changes touch `Probes5`, `Plants5`, `run.sh` and README lines that this commit does not).

## Runs (round 1)

**Every set alone** on the branch (`run.sh .`, one after the other, CPU from bash `times`), load 8 to 26 from other sessions: the nine
that compile a changed tool, M4-T4a 38 CPU s, M3-T4a 50, M4-T4b 38, M3-D2spike 39, M1-S1 29, M1-S2 13, M2-S1 18, M2-T6a 26, M3-S1 20;
review/M5-T1c 26 (`--deep` 306, 57 checks ok, after its last change); and the 58 others, all ok but three, none of them this task's:
`M3-T18` and `M4-F4` fail on the three `java-patch` mutants that M5-T1b's `MethodAnalysis` made stale (M5-T1b's review, "The mutation
patches": a builder copies `review/M5-T1b/mutation-rebase/` into `mutation/patches/`; STATUS.md, "Needs a human"), and `M5-T1b` on its
F1 and F2 (above). The builder's gate had stopped at `review/M2-T2b`; it passes alone (32 CPU s), as do `M3-T3b` (37) and `M2-T1d`
(32), the other two that switch over `Ir.Place`. `scripts/gate.sh --prove-reads M5-T1c` passes (48 s).

**Gate** on `7ae3fc6e` (the reviewer step and round 1 committed): one `make gate`, **FAILED only over budget, 615.5/600 s, exit 2**, load
14 to 26 from other sessions. Every step that finished passed; cut at the budget: determinism, `review/M3-T4a`, build of generated code,
`review/M3-R2`, `review/M3-T12` (each passes alone, above; determinism and the build of generated code are the builder's affected deep's
to run); no row for the gradle build, goldens, check-roles, conformance, evidence, near-miss and the other review sets. Not rerun.

| step | result | seconds | cpu |
|---|---|---|---|
| content hash of the checkout | ok | 3.9 | - |
| install the achates command | ok | 0.8 | 0.4 |
| achates fixtures lint | ok | 1.2 | 0.9 |
| achates fixtures build | ok | 7.4 | 3.7 |
| achates fixtures list | ok | 1.3 | 1.2 |
| no forbidden keyword in AchatesExec | ok | 0.1 | 0.0 |
| mutation runner self-test | ok | 11.7 | 4.1 |
| make check-promise | ok | 0.2 | 0.0 |
| lake build AchatesExec AchatesProof conformance | ok | 0.3 | 0.0 |
| determinism check (extract, lean twice, cmp) | OVER BUDGET | 254.9 | 37.0 |
| review fixtures: M3-T4a | OVER BUDGET | 147.2 | 19.4 |
| build of generated code | OVER BUDGET | 255.3 | 66.6 |
| review fixtures: M1-S1 | ok | 106.7 | 31.7 (judged 31.5) |
| review fixtures: M3-R2 | OVER BUDGET | 0.0 | 0.0 |
| review fixtures: M3-T12 | OVER BUDGET | 255.6 | 5.2 |
| coverage rule (achates coverage) | ok | 8.8 | 1.6 |
| licenses of the public fixtures | ok | 20.2 | 4.4 |
| total | FAILED, over budget | 615.5 | |

## The request (round 1, builder-trusted, kept as written)

M5-T1c implements constant emission and frozen reads in `frontend/emit`.
Implementation: `5b5407f4`; task-specific implementation range:
`d8f050ad..5b5407f4`. The branch started from main `b9d9eabb` and imported
M5-T1b head `57eb323a` at `d8f050ad` (records `1ca70fc6`, JSON/checker
`a36f06e1`). M5-T1b must merge first, then main must merge into this branch.
Acceptance is incomplete; M5-T1c remains in Tasks in progress.

Spec implemented: PLAN sections 6.3, 7 and 8 (D4/D10); docs/naming.md
"Extracted constants" and "Arrays (M3)"; docs/ir-spec.md 2.7, 3.1 and 9a;
docs/ownership.md 2, 6 and 9. Consts defines scalar boundary values and each
postorder array node once, with kernel-checked `by decide` length bounds.
Names encode the exact triple's UTF-8 bytes and references are rooted.
Narrow reads use the existing boundary conversions. Frozen S(F) paths read
globals through the checker resolution, without static parameters or
write-back components. Empty Consts and all previous packages retain their
bytes. No runtime, promise, expected golden or verdict fixture changed in
the task implementation.

Validation: full emitter acceptance passes 114 tests in 267.300 s, zero
failures/errors/skips, including two package-build and actual `achates run`
tests. Hand-written documents cover all six primitive types, dimensions
1/2/3 and maximum dimension 255, N=1024 leaves and empty rows, names with
supplementary/combining characters, bounds exceptions, frozen aliases through
loops/outlines/joins/calls, snapshot rebinding, two static fields with P(0)
and A(0), fresh scalar copies and parameter post-states. Path tests run in
fixpoint and fuel modes. All 1,690 IR documents, 1,690 manifests and 8,450
Lean modules equal (57.150 s). Implementation T0 passes 35.6/60 s; commit
hook passes 37.5/60 s. Full tables and API/spec reading:
`docs/notes/m5-t1c-constants.md`; triage should copy tier timings to
docs/runs/M5.md, outside this role's allowlist.

The request starts with the planned **reviewer step before round 1**
(plan/M5-tasks.md, M5-T1c). Teach `review/M3-D2spike`, `review/M4-T4a`'s
Reemit4 and other tools that read Consts or Funs the new emitted form.
ObjNames.java:41 currently collects only Types/Funs declarations;
Reemit4.java:1741 hardcodes empty Consts. Independently verify literals,
postorder nodes, exact naming and frozen reads, including absence of static
root parameters/write-backs, without weakening existing comparisons.

Inherited prerequisite repair is also necessary: the one foreground gate
FAILED (1) at M2-T2b's compilation of
`tests/fixtures/review/M2-T1d/tools/Blocks.java:271`, whose exhaustive
Ir.Place switch lacks StaticPlace. Inspection confirms the same incomplete
switch in `tests/fixtures/review/M3-T3b/tools/Judge.java:479`; that set was
not reached. These reviewer-owned files were not changed. Validate repaired
sets individually. The gate ended 409.9/600 s, make exit 2; full Lean
(66 jobs), Gradle and every other completed step passed. Cancelled and
unreported checks are recorded in the note. No standalone gate rerun.

Affected deep has not started because its gate prerequisite repeats this
compile failure. After the reviewer step, resume it once with
`AFFECTED_SINCE=b9d9eabb`, the existing 2 CPUs/7 GiB, no merge gate alongside,
and the plan's scale exclusion recorded as NOT RUN via the documented
ACHATES_CLI override. Overall completion and round-1 approval are not claimed.
Fixture activation and extraction remain M5-T1d's work. Missing independent
fixture: mixed P/A/two-S roots with snapshot rebinding (covered by the module
test, listed in STATUS).

## The affected deep after M5-T8 (2026-10-09): `review/M3-T12`'s missing key

**Status: round 1's approval stands.** The red step was the reviewer's set, stale, not the product; nothing of the
diff under review is at fault, and no cache key of the product misbehaved. The builder's record is
`docs/notes/m5-t1c-deep-after-t8.md` (`afdb622f`): in step 4 of `tests/fixtures/review/M3-T12/run.sh`, after a newline
was appended to the copy's `docs/ir-spec.md` and then to `lean/AchatesExec/Bridge/Json.lean`, `keys.py compare` reported
`:frontend:emit:test: key missing`, while the baseline and the copy had printed all five keys.

**The property the set keeps** (`plan/M3-tasks.md`, M3-T12): what the test tasks of `frontend/{emit,lift,structure}`
read under the checkout is in their key by content and relative path, nothing of the checkout's absolute path is, and
the probe that shows it runs no test and stores nothing.

**Diagnosis.** It is (c) with (a) as the trigger; (b) is not involved.

- *The chain.* `emit:test` printed no key because Gradle never executed it: with `--continue` a task is skipped when a
  task it depends on failed. The one dependency that distinguishes `emit:test` from `emit:deepTest` (whose key was
  printed, changed) is `emit:gateTest`: since M5-t0warm (`4c9ce3c3`, in round 1's tree) `test` depends on `gateTest`
  unless `-Pachates.t0=true`. The probe did not pass that property and did not name `gateTest`, so the `--tests` filter
  did not bind to it and it ran emit's real gate tests, in the copy.
- *(c) M5-T1c's own change.* The task added emit's first test tagged `gate`, `ConstantsRunTest` (`5b5407f4`; `main` has
  none under the three modules: `git grep 'Tag("gate")' main -- frontend/{emit,lift,structure}/src/test` is empty).
  It builds a scratch Lake package against the copy's `lean/` through `LeanScratch.build(emitted, 300)`, and the set's
  `tar` leaves `lean/.lake` out of the copy, so every changed emit root made `gateTest` rebuild the Lean runtime cold in
  the copy.
- *(a) the load.* The Gradle daemon's log of the builder's run (`.gradle-user/daemon/8.10/daemon-886.out.log`, the copy
  `/tmp/tmp.qz3Puc7Fhj`) holds both failures, the same each time:
  ```
  Task ':frontend:emit:gateTest' is not up-to-date because:
    Input property '$1' file /tmp/tmp.qz3Puc7Fhj/copy/docs/ir-spec.md has changed.
  ConstantsRunTest > everyWidthDimensionsAndTheExtractionBoundBuildAndRun(Path) FAILED
      java.lang.AssertionError: timeout after 300 s: [lake, build]
          at achates.emit.LeanScratch.run(LeanScratch.java:176)
  2 tests completed, 1 failed
  ```
  On a quiet host the same probe passes: a reproduction by hand in a scratch copy under `build/m3t12-diag/` (the set's
  commands, logs kept), load 4.7, `docs/ir-spec.md` changed: `emit:gateTest` executed, stored an entry under its new key
  `4c0ad43a…`, took the probe from 9 s to 91 s, and `emit:test` printed its key `5381ddae…`. That is what round 1's
  "every set alone" run saw (load 8 to 26). At the builder's load of up to 92 on four cores the cold build passed 300 s.
- *(b) M5-T8.* `04b77243` changes the JVM flags of `deepTest` alone (`JavaModulePlugin`: `-XX:TieredStopAtLevel=1` kept
  for every other `Test` task); `gateTest` and `test` are as before, and the set compares keys within one run, so a flag
  change could move a key but never remove one. The daemon log shows why the key was missing, and it is not a flag.
- *The product's keys.* In the builder's run and in the reproduction, every task that printed a key changed it exactly
  when a declared root changed (the compare lines name `emit:test` only). The set's `check` of the checkout and of the
  copy passed. No finding against `frontend/*/build.gradle.kts` or the plugin.

**The set, brought up** (`tests/fixtures/review/M3-T12`, no comparison loosened; the set judges more than before):

- every probe passes `-Pachates.t0=true`, so `test` does not depend on `gateTest` and the probe is the filtered one the
  set describes. The property changes no key: a probe of the checkout with it, the seven tasks named with the filter,
  printed `emit:test bb4d7bfa…`, `emit:deepTest 9549c4cd…`, `lift:test 29ecf228…`, `structure:test d31b3cca…`,
  `structure:deepTest f8b58776…`, the same five as the probe without it (`build/m3t12-diag/copy.log` and the builder's
  record; `structure:deepTest` differs from the record because `STATUS.md`, its input, changed since);
- `emit:gateTest` and `structure:gateTest` are judged like the others (`expected/roots.tsv`, `expected/properties.tsv`:
  the same roots and path properties as `test`, through `tasks.withType<Test>`); lift's `gateTest` declares none
  (`tasks.test` only) and is not judged, as its `deepTest` was not;
- `keys.py keys --filter` judges the end of every perturbation probe and of the restored probe as `check` does: one
  "No tests found" per task, nothing stored for a task of `roots.tsv`. A probe that ran a real test is a failure whether
  the test passed or not. Power: the kept log of the old probe shape (gateTest run for real on the quiet host) judged with
  it: `5 'No tests found' lines … expected 7` and `:frontend:emit:gateTest: a cache entry was stored by the probe`;
- a missing key prints the probe's task lines (`diagnose`: the `> Task` lines of the test tasks, "tests completed",
  assertion errors, stored entries); `M3T12_KEEP=<dir>` keeps the Gradle log. The builder's run had neither;
- check 5 (`--deep`) adds the two `gateTest` tasks to the real ones, without the property, as `make deep` runs them.

**Runs.** The set alone on this tree (load about 20 from other sessions): all checks pass, 7 tasks, 12 roots, 15 Gradle
runs, 103 s wall, 25.0 user + 4.0 sys CPU s of its own processes (cap 60). `--deep`: all checks pass, 17 Gradle runs,
41 s wall, 27.3 + 4.0 CPU s; check 5's five real keys equal in the checkout and the copy, every one `FROM-CACHE` in the
copy. `make deep`'s own scratch copy (`scratch_make`) hard-links the ignored `lean/.lake`, so `gradle_scratch` has no
cold Lean build and is not exposed the same way.

**What the affected deep must run again.** The whole of it, once, from the start: `AFFECTED=1 AFFECTED_SINCE=b9d9eabb
make deep` (with the same documented scale exclusion). Its gate portion did not finish (M3-T12 FAILED 143; M2-T3b,
M3-D2spike and determinism cancelled; the goldens, roles, JDK closure, conformance, evidence, near-miss and the other
review sets unreported), and nothing after it started: none of the 20 module `deepTest` suites, affected deep conformance,
affected deep differential, the scale generator, the 50-program near-miss. The completed rows of the stopped run (quick
differential 11,509 methods, 0 mismatches; coverage; licenses; M2-T2b, M3-R2, M3-T4a, M4-T4b) are evidence but not a
substitute for the tier's own rows. This is not a retry of a failed check: the failing set is changed.

**Note N2** (no action asked): `ConstantsRunTest` is a gate test whose Lean build has a 300 s wall limit; in any copy
without `lean/.lake` under heavy load it is the first emit test to fail. The gate's own Gradle build runs it with the
checkout's `lean/.lake` warm (it passed there, two emitter gate tests in the fresh XML).
