status: approved

# Review of M5-mutdeep-f2: the control reads the tier's results; a command limit counts from progress

## Implementation review round 2 requested (builder, 2026-10-17)

Diff range: `main...M5-mutdeep-f2`; implementation head `4e89f7d2`, merge
base `a8f36156`. Implements `plan/M5-tasks.md`, “M5-mutdeep-f2, step 1:
what is built (the form as approved at round 18)”, items 1–19 and the
ordered acceptance, its four dated amendments, all thirty-one notes
(including the twenty-second note's amendment), and the person's answers
on R2, K's form (1), W and C1-codecache-f1's order. PLAN.md §§9.5,
10.3 and 11.6; docs/mutation.md and docs/testing.md give the built interface.

Round 1's F40–F43 are addressed by Б1 (`16099c69`), Б2 (`ab7b3b2d`),
Б3 (`d8380e45`) and the reviewer's Б4 (`d8026c3b`, record `9f852311`).
The thirtieth note's protected stand-in setup is in Б2. The thirty-first
note's aggregate/detail accounting and named cases are at `4e89f7d2`:
structure checked first, crashes read once, result rows by their existing
names, unit rows only for their remainder; N55 and six are unchanged.
The round-1 rejection and all historical review rounds below are preserved.

Ordered validation on the last repair: forced I6 496 fast +17 gate-tagged,
all passing; new base T 0 red/T-fill 0/exact Z4, full trace and 67 copies
verified; new whole K(d), first run, K0–K5d PASS with all six read-backs
correct, upper empty and lower unchanged; G1 and the single gate PASS
W540.8/C1317.8/f1.00/Q4/share2400; acceptance T0 PASS W6.2/C7.0/f1.02;
route comparison missing=0 for t0/gate/deep (9/110/295 real rows), every
one of K0's 28 digests checked. The thirty-first note's standing evidence
and step 4's five lines are retained and were not repeated. No stopped
run resumed, Ψ4 implementation, main merge or push.

Record: docs/notes/m5-mutdeep-f2-n31-completion.md; complete timing tables
in docs/runs/M5.md; raw/compressed evidence under
docs/notes/m5-mutdeep-f2-domain-data/n31-completion/ and
K-d-m5-f2-n31-K.0COKBv4W/. The completion commit changes only documents
and retained evidence. The reviewer's round-2 line in the plan applies.

## Reviewer step 2 (reviewer, 2026-10-17): the built code, round 2 — APPROVED

**What was asked** (the operator's line of 2026-10-16 and the plan's three notes' lines for round 2): on the builder's head `e0d4cc43` (merge
base `a8f36156`), the Б1, Б2 and Б3 commits (`16099c69`, `ab7b3b2d`, `d8380e45`) read against Б1 to Б3 of the twenty-ninth note, each alone
with its cases, in `mutation/` and `frontend/cli/src/test` only; the thirtieth note's setup read against it; the thirty-first note's repair
(`4e89f7d2`) read against it; the two notes' probes once; a plant in a private copy for each repair and each named place, each turning a case
red; `step2.sh` whole with `race` plain and traced, `literal`, `tools/domline2.sh`, and `tools/deeplaunch2.sh` in Б4's form; the twenty-ninth
note's probes once each under their usage lines, each sweep read again against the head; T for what the repair touches, with a T plant of a
refused read beneath the tracee's own literal through `/proc/thread-self`; then K (d) whole, my own run. Step 4's five lines stand. My set
gains no `run.sh` (K0's row 12). Round 1 (`89b1959e`, `cbad5808`) stands for everything this line does not name. The container: four cores
(`0,2,4,6`), 24 GiB, nothing else beside me (the operator); load 1.6 at the start, 2 to 4 while my own runs went, 2 to 4 during K (d).

**How.** Everything ran from this worktree's root, in the foreground or detached with its output to a file under `build/rv3/`, each scratch a
new directory beneath `/var/tmp` (`/var/tmp/rv3-*`, `/var/tmp/m5-f2-rv3-K.*`); the plants in private copies of `mutation/` compiled as
`MutationKDriverTest` compiles them (`build/rv3/plant.sh`, kept in my scratch, not committed: it is a harness, and the plants' edits are
named in `expected/step2-r2-plants.txt`); the JUnit cases that are not `KRuleCases` kinds (Б1's 1 MiB gate, Б2 (e)'s links, Б2 (f)'s
`freshNames`) mirrored in shell or in a driver (`tools/Fresh.java`, now in my set). No helper session this round. Nothing wrote
`/cache/achates` but K (d)'s own listings (it reads the session store as MC1 says and denies it); no Gradle but T's and K (d)'s own; no
product byte changed; the worktree's tracked files were never edited (my set's files added or changed, listed below). K (d)'s record
directory, which `key-check.sh` makes under `docs/notes/`, was moved to my scratch after the run, as in round 1.

**The property** (round 1's, unchanged): f2 must not move a result key and must not let a control or a mutant read or keep anything the form
does not name; every check the form builds to show that must give its verdict from what it checks, never from the host's timing or state
(item 16); and the tracer that item 14 and T rest on must give each call the row its notes give it. This round's four repairs must restore
that for F40 to F43 without losing a power: each body read to its end (Б1); the helper's line read by its form, its host counts not compared,
HotSpot's lines, K5's unplanted limits and step 4's harness-error entries inconclusive, unresolved entries granted nothing, fresh lines only
by the date (Б2); the walk's own literal deciding X3 against X4 (Б3); the three sets launching through the product (Б4, mine).

### The commits, read against the notes

- **Б1** (`16099c69`, `mutation/gate-listing.sh`:17-21; the case `storeRuleDrainsAMegabyteBodyWhoseFirstLineMatches`). Both tests read each body
  to its end by `grep -cE` into a captured count, the function taken at status 0, left at 1, any other status a STOP naming the function and
  the status; `:17`'s `/usr/bin/timeout ` test, the sources (`declare -F`, `declare -f | tail -n +2`), the two expected sets and their STOP
  lines are as they were. The sourced gate sets `-uo pipefail` and no errexit (`scripts/gate.sh`:31), so an assignment whose pipeline exits
  1 does not end the script. The case is the note's: a 1 MiB `self_test` body whose first line matches the store rule, the rule prefix of
  the checkout's script on it, `rule ok` and no STOP. As the note says, six lines.
- **Б2** (`ab7b3b2d`; `KSteps.java`, `K5.java`, `MutationAcceptance.java`, `NativeDomain.java`, `GateListing.java`, `K0.java`; `B2Cases.java`
  new; the setup in `KRuleCases.reading` and `CodeCacheCases`' `ca`, `cb`, `moved`; the cases `b2HostStateKeepsTheDomainAndEachComparisonStrict`,
  `danglingAndLoopingEntriesGrantNothingAndAreCountedUnresolved`, `aDifferentSeedThatIsNotTheListingsDateStops`, and the fresh-line case's
  dates).
  - (a) `compareRows` reads each side's first standard-error line by the helper's form (`DOMAIN`: `domain: abi N, {k=v, …}; no TCP; abstract
    UNIX/signal scopes`, the suffix constant: the helper refuses an ABI below 6, `NativeDomain.java`:163), keeps every counter but `read`,
    `withheld` and `unresolved` in its order with `abi`, STOPs (an `IOException`, not red) on an absent or malformed first line, a duplicate
    or malformed counter; compares the forms (red), then the exits, standard output whole and standard error from line 2 by `sameLines`'s
    own line numbers. A STOP is read first, then (b), then the comparisons.
  - (b) `hotspot` on the four files the comparison reads (`Outcome.stdout()`/`stderr()`: Ч's reading, masked), the HotSpot warning prefix by
    `java.vm.name` and the unified-logging form at warning or error, inconclusive, red as the rerun, nowhere else (ч13 and ч15 keep their
    outcomes, which the thirtieth note requires).
  - (c) `K5.unplantedFailure` before `lineRecord`, N55 and the comparisons on every K5 line (`K5.run`, so K5a, K5b, A-again, K5c, K5d): report
    rows for conformance and diff, judged lines for evidence (`mutation-judged`, `diff+monitor`, `static-write`), nothing for the fixture
    build; its thirty-first-note form below.
  - (d) `MutationAcceptance.compare`: an entry that differs where either side is not clean (a `harness error` status, an exit outside 0 and 1,
    a detection other than `""` and `oracle`, which are the runner's only two: `RunCatalog.java`:4102-4127) is inconclusive once, with
    `--rerun` any difference a STOP; a difference between clean entries a STOP. An entry on one side only is unclean (`clean(null)` false),
    so inconclusive then a STOP: never a pass (noted, N88).
  - (e) `NativeDomain.reads`: an entry whose `toRealPath` fails is counted `unresolved` and granted nothing; `real()` for the configured roots
    stays strict.
  - (f) `GateListing.freshNames(first, second, firstDate, secondDate)`: a line whose dates' words differ is fresh only when they are equal
    once each listing's own date is replaced as a whole word; else a STOP naming the line; K0 passes `1700000000` and `1700000001`.
  - The setup is exactly the thirtieth note's: `KRuleCases` reads line 1 of `mutation/codecache-cases/b.stderr` and `reading` writes it before
    the `err` argument; `CodeCacheCases`' `ca`, `cb` and `moved` begin with it; nothing else of a frozen case changes (`git diff
    9f852311..HEAD` over `KRuleCases.java`, `CodeCacheCases.java`, `K5Cases.java`, `KPass.java`: the setup, the `b2` switch arm, and the
    thirty-first note's two stand-in helpers; the tests' changed methods are the five new cases and the fresh-line case's two dates).
- **Б3** (`d8380e45`; `NativeTrace.java`; `LiteralRefusalProbe.java` new; the case `b3RefusalBeneathEachLiteralWayIsUnnamedAndTheLinkItselfStaysStrict`,
  alone as X3's are). `ownProc` keeps the prefix test alone. `canonical` passes `literal!=null` to every component read it makes (`object` of
  the `self`/`thread-self` directory, of each candidate and the final stat; `link`; the two `statfs` guards), and `object` and `link` make a
  refusal X4's when the read is beneath a literal. The two other reads the thirtieth note named carry it too: `link`'s stat of a target that
  `rooted` put beneath `/proc/<pid>/root` (`rootedLiteral`), and `record`'s re-stat of the walked path with `open.walk.literal`. The strict
  reads (`foreign`'s root and namespace stats, `proc`'s root) are unchanged. The case runs the note's 21 ways (from the leader and from a
  second platform thread, each `openat -13 unnamed`; beneath `exe`, `-20 absent`) and the two non-dumpable stand-ins (each a stop naming
  `/proc/<pid>/root`, `fd-owner=0`), in one tracer JVM for the 21 and one each for the two stops.
- **The thirty-first note's repair** (`4e89f7d2`; `K5.unplantedFailure`'s report branch, `B2Cases.unitReports`, `KRuleCases.b2UnitReport` and
  `b2Report`). The structure first, each failure an `IOException` naming the line, the suite and the directory: a detail row whose unit (the
  text in its name's last parentheses, `KRows.java`:84's form) has no unit row; a unit row with fewer `timeouts` than its detail rows' sum;
  the non-detail rows' `timeouts` (operation rows, method rows, unit rows: `methods=` values) not equal to the detailed totals' JVM timeouts +
  model timeouts + crashes (`report.totals().getLast()`, `DIFF_DETAILS`/`CONF_DETAILS`). Then a crash the line's own; then, in row order,
  each unit row for its remainder alone (no name exempts it) and each result row by its name as built (S exempt, W to N55, any other with
  `timeouts` above 0 the line's own). The product's two forms both hold their crashes in the `timeouts` column (`Report.java`:112,
  `ConformanceCommand.java`:243), so a crash never trips the structure check. The cases are the note's: the unit-form stand-in text (the
  plant's unit, a passing unit with no detail, W's and S's detail rows, agreeing totals), its five inconclusive variants (d1, d2, d3, d4, d8's
  forms), W's limit in unit and detail (passes the reader, N55 inconclusive), three malformed forms and conformance's totals-without-row,
  each a STOP never inconclusive and never red; the existing (c) inputs rebuilt as report text through `KRows.read` with their totals
  agreeing. `n55`, `p35`, `six` and their stand-ins unchanged.

### What ran, and what it gave

- **`step2.sh` whole** on `e0d4cc43` (04:28 to 04:33 UTC): 117 ok, 0 BAD, every section; `race` plain `stops 0 of 20`; `literal` five ways
  each `0 openat -13 unnamed`. `RACE_TRACED=1 step2.sh race`: plain and traced (2 busy loops beside it) each `stops 0 of 20`.
  `tools/domline2.sh`: `read=39` then `read=40`, `OUTCOME PASS`. Records: `expected/step2-r2-whole.txt`.
- **The thirtieth note's probe** (`n30/probe.sh`), once on the head: its `variants.py` knobs no longer find their text (the repair is in place:
  `sameLines(…,1)`, the setup), and its `v0` names no `B2Cases`, so every variant reports "not applied" or "compile failed" — a measurement of
  the pre-repair source. Run again from a private clone at its own base (`f19da266`, the worktree's install linked in): every line equal to
  the committed `probe.out` (v0 to v3, p1 to p4; paths masked).
- **The thirty-first note's probe** (`n31/probe.sh`), once on the head: equal to the committed `probe.out` but for the head's hash and the four
  lines where "head INCONCLUSIVE" became "head pass" (the kept unit-form K5 diff lines of `b23` and `n24-K-first`: the head's reader is now
  the accounting). Part 2's fifteen plants: the head's reader gives the note's outcome on each (d1 to d4, d8, c3, m1 INCONCLUSIVE and RED on
  the rerun; d5, c1 pass with N55 inconclusive; d6, d7, c2 STOP; d0, c0, m0 pass). Part 3 as committed.
- **The twenty-ninth note's probes**, once each under their usage lines (`build/rv3/n29/`):
  - `f40-scan.py` on the head: 219 rows against the committed 221: the two `gate-listing.sh` rows are gone (Б1), and three rows of M4-F4's and
    M5-F3a's `run.sh` moved line numbers (Б4); no new pipe into an early reader, so no new member under pipefail (the sweep read again:
    section below). `f40-sizes.sh`, `f40-readers.sh`, `f40-jvm.sh`: outputs equal to the committed ones.
  - `f40-proto.sh 40` on the head: its "count" substitution no longer applies (the head is the counting form), so its "asis" rows are the
    repair's: `head asis: stops 0 of 40`, `plant asis: stops 0 of 3` on the 1 MiB plant gate. From the clone at `a60391d9` (the note's own
    head): `head asis: stops 0 of 40` (the note saw 16 of 40: the race is the scheduler's; my host was quiet), `head count: 0 of 40`,
    `plant asis: stops 3 of 3`, `plant count: 0 of 3`, as the note measured.
  - `f41/probe.sh`: the counts are this host's (`read=97` beside the note's 42: `/var/tmp` has my scratches), the independent count equal
    each time; (c) a directory beside the denied path `read+1`, (d) a link `withheld+1`; (e) a dangling link and (f) a looping link now
    `exit 0` with `unresolved=1` where the note's head stopped (Б2 (e)). `f41/record-scan.sh`: equal to the committed output.
    `f41/run-domline2.sh`: `OUTCOME PASS` (`read=102` then `103`).
  - `f42/probe.sh` on the head: equal to the committed `proto.out` but for the header (all 21 ways `exit 0`, `openat -13 unnamed`; beneath
    `exe` `-20 absent`; the two non-dumpable stand-ins stop at `/proc/<pid>/root`, `fd-owner=0`). `f42/proto.sh` on the head does not apply
    (its substitution targets the name test, which is gone); from the clone at `f19da266` its output equals the committed one.
  - `f43/launch-probe.sh`, every part from a private clone of `e0d4cc43` with the worktree's install copied in (`LIMIT=300`): part i, the
    three launches in round 1's form still refused (exit 2, no scratch), but its reader call is the old five-argument form, which the head's
    `checkpatches.py` answers with its usage (Б4.3 changed the reader's arguments); part ii M3-T18 by table L reached its first entry within
    the limit on this host (`lift-drop-check-index applies, compiles, changed 633 (80 s)`, 288 s), its scratch f2's layout; parts ii M4-F4
    and M5-F3a read the sets' `--only` lists from `run.sh` text that Б4 moved, so they launched with garbage ids and exited 2 at once (`unknown
    --only id: #`): stale against Б4, no measurement; part iii (C1's step 3's first line) printed its snapshot line and the fixtures build
    within 300 s and was stopped by the limit before its first planting line (the note reached it at 190 s under load 4 to 5; here the
    cold builds alone took the 300 s; the leftovers were removed); part rp `reads_prove M5-F3b-f2` all ok (15 s); rj, du, rd ran on what
    ii left (rd: the reader's usage, the same staleness). My `tools/deeplaunch2.sh` in Б4's form is the launch measurement of this round
    (below).
- **The plants** (`expected/step2-r2-plants.txt`, eighteen): each turns its case red, but one:
  - Б1, `:20`'s `grep -q` restored: the 1 MiB stand-in gate 3 of 3 STOP (`store functions differ`); the head 3 of 3 `rule ok`.
  - Б2 (a), `read` compared again: `b2` red at its real helper runs (`domain forms differ: … read=47 … / … read=48 …`); `unresolved` compared:
    red at the counters' case. (b) removed: red (`warning classification changed`); (b) on the raw files: ч17 inconclusive (`HotSpot host
    report: … [8.785s][warning][codecache] CodeCache is full`), `ch` red, and `b2` red. (c) a no-op: red (`unplanted K5 limit passed:
    conformance`), `n55` unchanged; (c) reading `report()` on the evidence branch: `b2` red (a `NullPointerException` STOP on the evidence
    stand-in, which has no report), `n55` PASS, since `n55` never reaches `unplantedFailure` (`K5.run` and `B2Cases` alone call it): the
    place is held by `B2Cases`' "Б2c expected" on the same `result()` stand-ins `n55` uses, not by `n55` (N89). (d)'s inconclusive branch
    removed: red (`jobs difference classification changed: harness error`). (e)'s `unresolved` removed: the dangling and looping links beside
    the denied path stop the helper (exit 2, `NoSuchFileException`); the head exit 0 with `unresolved=2`. (f)'s date check removed: the
    builder's second case red (seed 1 against 3 is fresh). **(f) by substring: no builder case red** (F44 below).
  - Б3, the name test restored and the walk's state removed: `step2.sh literal`'s five ways 3 BAD (`thread-self-cwd`, `thread-self-fd`,
    `task-cwd` each a STOP beneath `task/<tid>`), round 1's F42. Б3's two other reads as X3 (`rootedLiteral` false, `record`'s re-stat
    without `open.walk.literal`): the five ways and `f42/probe.sh`'s 23 all as on the head: no case reaches them, as the thirtieth note
    says (a foreign root needs a mount namespace this container refuses; `:514` needs a refusal of a path the open just established, which
    only another thread's `chmod` in the microseconds between the open's return and the tracer's re-stat could make). Read in the code:
    on the head both reads carry the walk's literal (`NativeTrace.java`:234-236, :514).
  - The thirty-first note: the plant's unit row exempted by name, `b2` red (`unit report own failure passed: plant unit remainder`, d3); unit
    rows skipped, red (`unit without detail`, d1); the structure's checks removed, red (`invalid report structure passed: unit below
    details`, the first malformed form); the totals check alone removed, red (`totals without row`, d7's and c2's form).
- **T** (`tseries/tseries.sh <new series> L`, `RED_PLANTS=L`, 04:57 to 05:07 UTC): base T Gradle 0, T 0, 9 worker roots, 0 red, `T-fill 0`
  (300 s); the plant `PlantRv2LTest` (a child with a working directory deeper than `PATH_MAX` and a mode-000 directory in it, opening
  `/proc/thread-self/cwd/denied/x` from its leader and from a second platform thread): T exit 1, 2 red opens, both `red-unnamed openat 0 -13`
  with the walk's path `/proc/<tgid>/task/<tid>/cwd/denied/x`, Z4 exact (`added=2 expected=2`), N2's counts equal to base (268 s). On the
  head before Б3 such a T stops (F42). Record: `expected/step2-r2-tseries.txt`.
- **`tools/deeplaunch2.sh` in Б4's form** (on the F43 probe's private clone of `e0d4cc43` with the worktree's install, from 07:50 to 08:02 UTC, after K (d)):
  round 1's launch of `mutation/RunCatalog.java` is still refused (exit 2, the refusal line, no scratch); then each set's launch through
  `bin/achates mutate --check-patches --with-waiting --keep --only <its first java-patch id> --scratch <real path> --root <root>` from the
  checkout with a new empty `ACHATES_CACHE` beneath the scratch, M3-T18 with `lift-icmp-operands-swapped` (its `run.sh` has no `--only`;
  the launch's form is the same), M4-F4 with `own-off-alias-args`, M5-F3a with `ir-reader-long-const-wraps-32`: each exit 0; standard error
  exactly one `mutation-snapshot<TAB><64 hex>` line; the entry's line in `main`'s form on standard output; f2's kept layout
  (`m/<id>/{root,tree,install,dump,store,env}`, `shared/plants/<component>/{tree,install,dump}`); the `jp/` view linking the entry and the
  controls to kept dumps; the snapshot read-only (so `chmod -R u+w` before removal). 315 s, 168 s and 209 s wall with their cold builds;
  2.2 GB each. `deeplaunch2: 0 BAD`. Record: `expected/step2-r2-deeplaunch.txt`. (Б4's own record of each set's whole `--deep` part,
  all ok, stands at `9f852311`.)
- **K (d), my own run** (`mutation/key-check.sh a8f36156 /var/tmp/m5-f2-rv3-K.7qvopBhU`, `ACHATES_CACHE=/cache/achates`, from 05:07 to 07:48 UTC, nothing of mine beside it: load 2.2
  at the start, 6 to 8 during K1's and K4's differentials, 2.3 at the end). Exit 0, `K(d): K0, K1, K2, K3, K4, K5a--K5d PASS`: F's self-test
  (56 kinds, 12 fixtures); K0's first-step cases (P27's two, P37's eight) all pass; all 24 route listings (8, 109, 295, 295, 114 and 113
  commands for t0, gate, deep, deep-affected-fallback, -units and -no-units, each twice), both trees' listings equal, the fresh lines only
  `near-miss suite (50 programs, fresh seed)` on the deep routes, the gate suite declaration's 8 word lists equal, Λ_R 58 rows (14 non-mutant
  word lists, 9 A's), Λ_W 15; K1 (949 s, 2,566 CPU s), K2 (301 s, S_AB equal to S_A), K3 (893 s, the upper empty, S_AB unchanged), K4 (866 s,
  no difference from S_A, so no second A), K5a to K5c each `conformance: fail/limit, diff: fail/limit, evidence: throw/limit` with the unit-form
  diff report read by the accounting (the line round 1's builder stopped on), K5d's six rows each PASS (W's operation, method and throwing
  witness read; S's operation, method and sleeping witness not read, limited again), the upper empty, the lower unchanged; K0 6,043 s, K5
  whole 513 s, 9,684 s in all. The gate listings' race did not fire (Б1 reads to the end). Its judgment lines: `expected/step2-r2-kd.txt`;
  the record directory and the scratch are kept in my scratch, not committed.

### The sweeps, read again against the head

- F40's class (a reader that can stop before its input ends, under pipefail): `f40-scan.py`'s 219 rows on the head are the committed 221
  less the two repaired lines, with three line shifts; the 40 rows under pipefail of `f40-classes.tsv` are 38 now, each as classified; Б4's
  three `run.sh` added `| tee` pipes (a reader that reads to its end) and no `set -o pipefail`; `scripts/review-loaded.sh`:87 stays `main`'s.
  No member called something else.
- F41's class (a compared line that carries host state): the comparison sites of `f41/sweep.md` on the head: site 1 is now the form
  comparison, the HotSpot scan and `sameLines` from line 2 (the host's `read`, `withheld`, `unresolved` dropped; `abi`, `write`, `write-file`
  compared); site 3 (K5's lines) is preceded by `unplantedFailure`, so an unplanted limit or crash is inconclusive before the rows'
  comparison, and K5c's and K5d's walks (site 4) follow it; site 5 is `compare` with its unclean branch; site 12 reads the dates. The
  other 23 sites are as the sweep read them (their code did not change: `git diff cbad5808..HEAD` over `mutation/` touches `KSteps`, `K5`,
  `K0`, `GateListing`, `MutationAcceptance`, `NativeDomain`, `NativeTrace`, `gate-listing.sh` and the cases). New host-decided fields in a
  compared text: none (`hotspot` and `ownFailure` are not comparisons; the domain form keeps only the form's own fields). No member called
  something else.
- F42's class (the tracee's own literal reached through `task/<tid>`): the 23 ways on the head's tracer as the prototype measured them;
  the ways read and not run (beneath `exe`, `map_files`, `ns`: ENOTDIR; `root` for a foreign root; another thread's or process's entries by
  their own ids) are decided by the same code paths as before (`failedType`, `foreign`, `ownProc`'s prefix). No member called something else.
- F43's class (a review set that launches the runner, or answers for the CLI, in a form f2 refuses or does not read): on the head the sets
  naming `RunCatalog` or `achates mutate` in `run.sh` are M3-T18, M4-F4, M5-F3a (through the product, Б4) and M5-F3b-f2 (table L, Ц); 63
  sets have `--deep` parts, the same 63; the only review-set files changed since the sweep are the three members' (`run.sh`, `README.md`,
  M3-T18's `checkpatches.py`) and mine. No member called something else.

### Findings

**F44. Б2 (f)'s whole-word rule has no case of the builder's that tells it from a substring replacement** (a case, not the code). The thirtieth
note: "The date is replaced as a whole word, because the gate's listing carries it as a word of its own. A word that holds the date inside
it is then a STOP, never a dropped difference", and it named the builder's case: `--seed 1` against `--seed 3` with the dates `1` and `2`, a
STOP. The builder built that case (`aDifferentSeedThatIsNotTheListingsDateStops`) and gave the fresh-line case its dates. With `dateWords`
planted to `w.replace(date,"<date>")`, both cases pass as on the head: `1` and `2` replaced whole or as substrings are the same words. Only
a word that holds the date inside it tells the two apart: `/tmp/x-1700000000` against `/tmp/x-1700000001` with those dates is a STOP on the
head and `[fresh]` on the plant. So the round's line "(f) by substring, each turning a case red" is not met by the cases the note prescribed.
The code is the note's; the gap is the cases'. *Fixture:* `tools/Fresh.java` and `step2.sh fresh` (`expected/step2-r2-fresh.txt`): the
builder's two inputs and the third, the third a STOP; it passes on the branch and is red on the substring form, so the rule stays caught by
my set. For the builder, if the architect wants the pin beside its cases: one more input of `MutationGateListingTest`'s fresh-line case
(a word holding the date inside it, a STOP).

### Notes (not findings)

- **N88.** `MutationAcceptance.compare`: an entry present on one side only is "unclean" (`clean(null)` is false), so inconclusive on the first
  comparison and a STOP with `--rerun`; Б2 (d)'s text names a harness-error status, an exit outside 0 and 1 and a detection `error`, not a
  missing entry. Never a pass; recorded so that the reading is written somewhere.
- **N89.** The thirtieth note's "(c) on a null report (n55)": `n55` does not call `unplantedFailure` (it calls `failingPlantLimit` and `six`), so
  a (c) that reads `report()` on the evidence branch does not turn `n55` red; `B2Cases`' "Б2c expected" on the same `result()` stand-ins does
  (a `NullPointerException` STOP). The place is held; by that case.
- **N90.** `K5.unplantedFailure` judges unit remainders and result rows in one pass over the rows (`TreeMap` order), so which message an
  inconclusive carries when a report has both an unplanted detail row and a unit remainder is the row order's; the outcome (inconclusive,
  red on the rerun) is the same. The note's "3. then 4." reads as two passes; the built form loses nothing.
- **N91.** Three of the twenty-ninth note's probes and the thirtieth's measure the pre-repair source by text substitution (`f40-proto.sh`'s
  "count", `f42/proto.sh`, `n30/probe.sh`'s `proto`/`setup` knobs) and `f43/launch-probe.sh` reads the sets' `--only` lists and calls M3-T18's
  reader by text that Б4 changed; on the head they report "not applied", the reader's usage, or garbage ids. Each reproduces its committed
  output from a clone at its own base (`a60391d9`, `f19da266`). Records of their time, as N83 said of the earlier notes' probes.
- **N92.** `hotspot`'s prefix is this JVM's `java.vm.name` (`OpenJDK 64-Bit Server VM warning: `); K (d)'s commands run on the same JDK
  (`RunCatalog.environmentForOwner` with `java.home`), so the prefix is the one HotSpot prints there. A different VM for the commands would
  print another name and the scan would see no warning (a host event unseen: inconclusive lost, never a pass gained).
- **N93.** K (d)'s record and timings of this run are in my scratch and summarised below; the gate listings' race (F40) did not fire in 20 + 20
  + 40 + 3 runs on this host on the head and in 40 on the note's head, and fired 3 of 3 on the 1 MiB gate on both; the repair's form is
  decided by the plant, not by the race.

### What I tried that did not break it

- The four Б2 (a) forms of a domain line that must be red (`write=3`, `abi 7`, an extra counter, a later line) and the four STOP forms (an
  absent first line, another first line, each on A's and on B's side) through `b2`; a HotSpot warning, a unified-logging warning and an error
  on either side (inconclusive, red on the rerun).
- K5's reader on every kept K5 line of four records (the probe's part 1: 13 conformance, 13 diff, 12 evidence lines) and on the fifteen
  planted forms; the unit-form stand-in's eight variants through `b2`.
- The tracer on the 21 literal ways from the leader and a second thread, the two non-dumpable stops, `step2.sh literal`'s five ways, and a
  T plant of the thread-self way under T's own tracer and domain (two rows, exact).
- The domain helper with a directory, a link into the denied path, a dangling and a looping link beside it, and `MutationDomainTest`'s
  shapes (`step2.sh domain`); the comparison with `read=99`, `withheld=2`, `unresolved=2` and no counters on one side (each passes).
- Б1 on the head's gate 20 + 20 + 40 runs and on the 1 MiB gate 3 + 3; `step2.sh k0` (item 15's listing rule against the stand-in gates).
- The promise package, the goldens, `conformance/cases`, the fixtures and the trusted paths: untouched since `main` (`git diff --stat`);
  `lean/AchatesExec` untouched; no `assumes` word is new.

### Verdict

**Approved, round 2 of the implementation review.** Every fixture I filed passes against the branch: `step2.sh` whole (117 ok, with `race`
plain and traced, `literal`, and the new `fresh`), `tools/domline2.sh`, `tools/deeplaunch2.sh` in Б4's form, the T series with Б3's plant red
by exactly its two rows, and K (d) whole, my own run, PASS. Each of the four repairs is the note's, read against it: Б1 reads each body to
its end and stops on any other status; Б2 reads the helper's line by its form and compares nothing the host decides, makes a HotSpot line,
an unplanted K5 limit or crash and a harness-error entry inconclusive, grants an unresolved entry nothing, and takes a fresh line only by
its date as a whole word; the thirtieth note's setup and five places are as it says; Б3 lets the walk's own literal decide X3 against X4
at every read; the thirty-first note's accounting reads each limit once at the result that holds it, with the report's structure a STOP
first. Every plant of a repair or a named place turns a case red, but one: a substring form of (f) passes the builder's two cases (F44),
and my `fresh` section pins the whole-word rule on the branch; the builder may add the input to its case when the architect says so. No
golden changed, `docs/promise/**` is untouched, no `assumes` word is new. Step 4's five lines stand as their records.

**Files of this round** (my set only): `step2.sh` (the `fresh` section), `tools/Fresh.java`, `tools/deeplaunch2.sh` (Б4's form),
`tseries/plants/PlantRv2LTest.java`, `expected/step2-r2-{whole,tseries,plants,fresh,kd,deeplaunch}.txt`, `README.md`. The set still gains
no `run.sh` on this branch (K0's row 12); its `run.sh` with `reads` is the reviewer's follow-up on `main` after C1's step 3, as the
twenty-ninth note says.

## Reviewer step 2 (reviewer, 2026-10-16): the built code, round 1 — REJECTED, F40 to F43

**What was asked.** `plan/M5-tasks.md`, step 2, on the built code at `63a05725` (diff `main...M5-mutdeep-f2`, merge base `a8f36156`):
the section "M5-mutdeep-f2, step 1: what is built (the form as approved at round 18)", items 1 to 19, its four dated amendments, the
first sixteen notes of 2026-10-14, notes 17 to 23 of 2026-10-15 (with the amendment to the twenty-second), notes 24 to 28 of
2026-10-16, and the person's answers (R2, K (1), W, C1-codecache's order), each with the probe of mine it names; then K (d) whole,
the overlay pass and the acceptance's lines. Model: Opus 5.5 (the reviewer's). The container: four cores (`0,2,4,6`), 24 GiB, nothing
else of the host beside it (the operator).

**How.** I ran my own work in the foreground or detached with its output to a file under `build/rv2/`; seven helper sessions of my own
(each at `nice -n 19`, each in private copies under `build/rv2/<id>/` and new `/var/tmp/rv2-<id>.*` directories, no Gradle, no
tracked file, nothing of `/cache/achates`) ran the notes' probes, cases and plants and reported to me; I re-ran every finding's
reproducer myself before taking it. The helpers' load (to 41 at its peak) is recorded where it matters.

**The property.** f2 must not move a result key and must not let a control or a mutant read or keep anything the form does not name;
every check the form builds to show that (the self-test's checks, K (a) to (d), T, the pass) must give its verdict from what it checks,
never from the host's timing or state: "No check's verdict depends on a background process, on time, on a listing's order or on state
made before the check started" (item 16). And the tracer that item 14 and T rest on must give each call the row its notes give it.

### Findings

**F40. K0's gate listing stops by a race: the store-function rule's pipeline dies of SIGPIPE under the sourced gate's `pipefail`.**
- *Where:* `mutation/gate-listing.sh`:20 (and the same form at :17). For each function of the sourced gate it runs
  `printf '%s\n' "$task_body" | /usr/bin/grep -qE '\b(memo_dir|memo_path|memo_entry|cost_file)\b'` inside `if`. The script sources
  `scripts/gate.sh` first, which sets `set -uo pipefail` (`scripts/gate.sh`:31).
- *Why it races:* `self_test`'s body is 74,496 bytes, more than a pipe holds (64 KiB), and its first match is at byte 45,225. `grep -q`
  exits at that match; when `printf` has not finished writing by then it dies of SIGPIPE (141), and under `pipefail` the `if` is false.
  `self_test` then leaves the list, and the listing stops: `STOP: store functions differ: bg_begin cost_file … step_cost` (nine names).
  Measured on the head: `PIPESTATUS` is `141 0` in 17 of 40 tries; without `pipefail`, 40 of 40 match. The gate's own author met the
  same trap (`scripts/gate.sh`:1975: "a pipe from the list into a search that stops early dies of SIGPIPE under pipefail").
- *How it showed:* my own K (d) (`mutation/key-check.sh a8f36156 /var/tmp/m5-f2-rv2-K.iPIaj1YS`, started 11:31 UTC) stopped in K0 at
  its third listing, `A-gate-none-1700000001`, after `A-t0-none-*` and `A-gate-none-1700000000` had passed: exit 2,
  `STOP: K(d): java.io.IOException: A-gate-none-1700000001 listing: exit 2`, its `listing.err` the stop above, no K1. The host's load
  was about 28 (my helpers, at `nice -n 19`). The builder's K (d) runs on a quiet host passed all 28 listings each time: the race is
  rarer under the tracer, which holds `grep` at its exit stop while `printf` writes, but it is a race, not a rule.
- *Against the text:* item 16's sentence above, and item 15's rule, whose two sets (the runners `step` and `bg_begin`, the ten store
  functions) are "found by rule from `declare -f`" and stop K (d) only when the gate's functions differ. Here the gate's functions are
  the same and the set differs from run to run. Fail-safe (a stop, never a pass), but K (d) on a busy host cannot complete, and its stop
  goes to the architect as a moved gate.
- *Fixture:* `tests/fixtures/review/M5-mutdeep-f2/step2.sh race` (`tools/race2.sh`): the rule as built, copied from
  `mutation/gate-listing.sh`'s own lines up to its store-function check, run 20 times on a git archive of HEAD's `scripts/`; it must stop
  0 times. On the branch: `stops 7 of 20 (plain, 0 hogs)`, BAD. With `RACE_TRACED=1` the same under K0's own form (the built tracer
  above the built domain above bash): `stops 2 of 6` beside my helpers' load.

**F41. K (d) is red when a directory appears in `/` or beside the denied store between A's and B's runs of a line that judges no result.**
- *Where:* `mutation/NativeDomain.java`:170 prints `domain: abi 6, {read=N, withheld=1, write=…, write-file=1}; …` on the stderr of every
  command it starts, where N counts the grants it made: the entries of `/` and of every proper ancestor of each denied path
  (`NativeDomain.reads`, :75 to :86). `mutation/KSteps.java`:160 to :163 judge a line that judges no result (Ш2: `fixtures lint`,
  `coverage`, `licenses check`, `jdk-closure --check`, `fixtures list`) by its exit and its masked stdout and stderr, B's against A's,
  and the masks (:173 to :181) are the tree, the store and the owner only.
- *So:* a directory made in `/` or in the denied store's parent between A's run of such a line (K1) and B's (K2 or K4: minutes to about
  half an hour later in the builder's record) changes N, and `sameLines` throws `Red`: `RED … output differs at line 1`. The builder's
  record shows the line compared: every such line's masked stderr in K1, K2 and K4 begins `domain: abi 6, {read=28, …}`. In the real K (d) the denied store is the
  session's `/cache/achates`, so N counts `/` (22 entries here) and `/cache` (7: `achates`, `achates-lean`, `achates-tier`, `c1-logs`,
  `elan`, `entry-test.EFR3HA`, `gradle`), a directory the host shares with other sessions and the operator.
- *Measured* (the K-script helper found it; I re-ran it): `tools/DomLine2.java`, through the built `KSteps.command` and
  `KSteps.compareRows`, runs `jdk-closure --check` twice with the same install, tree and store, creating one directory beside the denied
  store in between: `read=120` then `read=121`, `RED K2 output differs at line 1`. The helper also met it unprovoked (read 99 against 98)
  in its own (ш0) run, whose denied store's parent was a busy `/var/tmp`.
- *Against the text:* item 16's sentence (a background process's directory decides the verdict) and Ш2 ("judged by its exit and masked
  output, B's against A's": the helper's line is neither the line's output nor one of the listing's places). A false red, never a false
  pass; but red means "a key moved" and goes to the architect.
- *Fixture:* `tools/domline2.sh` with `tools/DomLine2.java` (after the K-script helper's driver): the built `KSteps` and its classes compiled
  from the checkout, the worktree's install as A and B, a denied store beneath a new `/var/tmp` parent; it must PASS. On the branch:
  `read=87` then `read=88`, `RED K2 output differs at line 1`, exit 1.

**F42. A refused component beneath the tracee's own working-directory or descriptor literal stops the trace when the literal is reached
through `/proc/thread-self` or `/proc/<pid>/task/<tid>`.**
- *The text:* Y2 (the eighth note): "X3 covers the tracee's own `/proc` entries up to and including the literal's link. Beneath it, a
  refused component is X4's (`unknown`), never a stop: `ownProc`'s text test (`startsWith`) is read that way." X4 names `/proc/self` and
  `/proc/thread-self` alike as the tracee's own.
- *The code:* `mutation/NativeTrace.java`:175 to :180, `ownProc`, exempts the descendants of `cwd`, `root` and `fd` only when that word
  is the path's third name (`/proc/<pid>/cwd/…`). `/proc/thread-self/cwd/…` reads as `/proc/<pid>/task/<tid>/cwd/…`, whose third name is
  `task`, so the walk beneath the literal is taken as the tracee's own state and a refusal there is X3's stop.
- *Measured* (the X/U/Y helper found it; I re-ran it, then as `step2.sh literal`): a stand-in whose working directory lies
  deeper than `PATH_MAX` with a mode-000 subdirectory, opens `…/denied/x` five ways. Through `/proc/self/cwd` and `/proc/self/fd/6`:
  exit 0, a `-13` row typed `unnamed`. Through `/proc/thread-self/cwd`, `/proc/thread-self/fd/6` and `/proc/<pid>/task/<tid>/cwd`:
  exit 2, `STOP: native trace: … read=stat /proc/<pid>/task/<pid>/cwd/denied/x errno=13 (EACCES) fd-owner=1000`, no end row
  (`fd-owner=1000`: the tracee is dumpable, so not X3's (d)).
- Fail-safe (a stop), but against Y2's "never a stop" and the eighth note's sweep, which lists `ownProc` as fixed.
- *Fixture:* `step2.sh literal` with `tools/taskliteral_stand.py` (the helper's stand-in): each of the five ways must give exit 0 and the
  `-13` row typed `unnamed`; on the branch the three `thread-self`/`task` ways are BAD.

**F43. Three review sets' `--deep` parts launch the runner in `main`'s form, which f2's runner refuses; the deep tier runs them.**
- *Where:* `tests/fixtures/review/M3-T18/run.sh`:50, `tests/fixtures/review/M4-F4/run.sh`:79 and `tests/fixtures/review/M5-F3a/run.sh`:78
  each start `java --class-path <one new empty directory> mutation/RunCatalog.java --check-patches --with-waiting --keep … --scratch …
  --root <root>` from the root (M5-mutdeep-f6's form). `scripts/gate.sh`:1136 to :1139, the deep tier's "review fixtures --deep" step,
  runs every set's `run.sh --deep`.
- *Measured* (the MC2 helper found it; I re-ran it): `tools/deeplaunch2.sh`, the three launches word for word on a private copy of the
  head, each `exit 2: RunCatalog: mutation launch must use its private directory and the source launcher's arguments only`, no scratch
  made. So after f2 merges, `make deep` (C1's step 3 among its runs) is red at these three steps.
- *Against the text:* the twenty-eighth note's sentence for this step ("a finding: a review set that launches RunCatalog, or answers for
  the CLI, in a form that f2's runner refuses or does not read"). Its sweep ran every set in the gate's form only; these three are deep
  only. Not f2's code: the same class as Ц (a review's launch against a form the plan approved), and the sets are the reviewer's to
  bring to table L as Ц did for `review/M5-F3b-f2`, by the architect's answer.
- *Fixture:* `tools/deeplaunch2.sh` (from the MC2 helper's reproducer).

### Notes (not findings; each with where it is reproduced)

- **N79. Ю2 (b)'s "unmade exec" stop and X2's mark read two ways** (the Ю helper). Since `4f2e5253` the tracer stops ("exit stop not held:
  unmade exec") when a SIGKILL ends an exec at its seccomp stop, even when that thread's exit stop is held and read (`NativeTrace.java`:612
  `dying` → `unmadeExec`; :630 the same in `unreadExit`); `d46e15f7`'s tracer wrote the `execve` row with -38 and an end row. Three cases,
  5 of 5 each (a kill from outside, the group's own `exit_group`, the stop unreceived and then killed): `build/rv2/yu/extra/repro.sh`.
  Ю2 (b)'s sentence "The exec-ing thread's exit stop or termination with its entry still pending (the exec unmade: a kill from outside,
  A5) is a stop" supports the built code; X2's mark ("but Ю2's stops, after a kill from outside on the threads an exec killed") and U1's
  -38 completion read the other way, and the stop's message says "not held" of a held stop. Fail-safe either way; the architect may
  say which reading the note means.
- **N80. X1's plant is mostly not caught** (the X/U/Y helper; I re-ran it). With `PTRACE_O_TRACEEXIT` removed from `OPTIONS` in a private
  copy, X1 (a) passes all its checks in 34 of 38 runs (my rerun: 9 of 12), stops in 3 and stalls in 3; the sixth note's reviewer
  sentence says one run of X1 (a) must then stop. X1 itself is built (the option is set); what moved is the case's power to see its
  plant: after Ю1 an ESRCH at a resume is no stop, and X1 (a) checks only rows with a result of 0 or more, so the missing or -38 rows
  the plant causes pass. `build/rv2/x-u-y/repro/x1-traceexit-plant.sh`.
- **N81. (z3) is not the case that catches Z2's extension** (the T-notes helper). With Z2 extended to every name a run made (two forms),
  (z3) still passes (it checks the error count and that the name is in the text; the name is always in base's REMOVED row), while (z1),
  (z2) or (z4) fail: the plant is caught, by other cases. `build/rv2/t-notes/C/z3-repro/run.sh`.
- **N82. The eleventh note's empty-class-path plant on O1 no longer stops**: after R2 the tests run in their private working directory,
  so a compile given `""` as its class path reads its working directory's entries as scratch (`TestReads`:67), not the `frontend/cli`
  rows of `333191c1`. R2 closed the class; the plant line is a record of its time.
- **N83. Eight of the notes' probes no longer run as committed on the head** (records of their time; each ran from a copy ported to the
  head): `procstate/probe.py` (calls `TraceRecord.read`, which Φ4 removed); `handles/probe.sh` (its Φ1 insertion is the head's code);
  `exitstop/probe.py` part C (its anchor is in `d46e15f7`'s code only); `fdrace`, `psiclass` and `raceclass` probes (a patch that no
  longer applies; the head's `TestReads` needs `CodeCacheReading` and `GradleReading`); `wideclass/probe.sh` (pins a K (d) record of base
  `e9e38f2b`); `gitclass/run.sh` (stops on its own leftover `build/arch-gitclass-probe`). The fifteenth, sixteenth and eighteenth also
  write into tracked note directories when run.
- **N84. `CompareTestReads` refuses T's own `T-unknown <n>` line** (`STOP: … unknown T result line`), which Ψ3 calls "a line that no
  comparison reads"; the builder's series and mine feed it a view without that line (`awk '!/^T-unknown [0-9]+$/'`), outside
  `mutation/`. A stop, never a pass.
- **N85. The nineteenth note's (δ3) cannot be red** (the MC2 helper). A resource entry added to the install's lift jar is carried into the
  unpatched rebuild too: `plant` writes the jar with every non-class entry of the installed jar (`RunCatalog.java`:1837, :1997 to :2011),
  so Δ1 compares equal resources and passes; a class entry added instead (δ3′) stops, naming it. Keys do not move (both sides hold the
  same bytes); Δ4's "a stale install: Δ1 stops it" holds for class entries. `build/rv2/mc-notes/A/unit/D1Unit.java`.
- **N86. Four more of the notes' probes need a copy to run on the head here**: `homeclass/probe.sh` expects a `.codex` in this Claude
  session's home; `n24/probe.sh` runs `./gradlew installDist`; `n26/probe.sh` stops because the head carries Э1's word; `n28/launch-probe.sh`
  predates Ц's runner argument. Each copy gave its record's outcome. The n28 `sweep.sh` ran as committed: 87 sets, 85 all ok
  (M5-F3b-f2 at 17.0 judged CPU s), M3-T6 and M5-T1d-d3 over cap on empty stores only (ok warm), as its note records.
- **N87. Smaller observations of the helpers:** (p4)'s and (p5)'s table cells read loosely against Π3 (a refused listing after the
  reap is `N1-process`; (p5)'s `exe` is the JDK's `java`); `NativeDomain.errno()` reads errno by a second downcall rather than
  `captureCallState` (not reproduced as a fault in 47 M calls); a listing whose descriptor another thread swaps for a file during
  `getdents64` stops the trace (`successful getdents64 requires directory`) where the not-claimed line names a wrong-path row (the
  fail-safe direction); `K0Cases` runs its P27/P37 listings in one shared copy (K0Cases.java:11, :35), which Z6 gave every route listing
  but these cases postdate; Ψ4's planted thread (unbuilt, the person's) reaches the command with a descriptor, as the note says.

### What I tried that did not break it

**Items 1 to 19, against the built checks** (`step2.sh`, each check compiled from the checkout's `mutation/` as `key-check.sh` compiles it;
step 0's plants re-aimed at the built thing; all ok but F40's and F42's sections).
- *Items 5 and 7 (b), the listing and its declaration* (`listing`): with `MutationCalls.operation` taken out of a copy of the CLI jar and
  the binding for `Harness.runOperation` moved to a plant, a well-formed bracketing method is allowed (the caller side's counts as the
  install's); a second target inside the bracket refused; the target twice, the target before the open, an undeclared opener and a
  `Synthetic` attribute (N75) each a stop; an overload of the declared name, a nest member of it and `achates/cli/sub`'s class of the same
  simple name each refused; a method reference to `OpResult::asCached`, a lambda invoking a target and the string `runVectors` each
  refused; the shape half stops on the synthetic method and on declared flags the class file lacks.
- *Item 12's keep half* (`keep`): the reviewer's `Keep17` nop before `EvidenceJudge.run` is red (one `DIFF` at instruction 0), also from a
  copy of B's sources holding F38's comment, run from that copy's root; the listing, K (a) and the shape half pass it. The install
  against itself: M = `EvidenceJudge`'s `read`, `run`, `write`.
- *F36 and F37 against the built checks* (`r16`): `Sub16 judge` stops the listing (the owner not final) and the shape half (two `DIFF`s,
  two stops); the keep half passes it (run's code unchanged: as round 16 said, the listing and the shape half carry it). `Sub16 mr`
  stops the listing, K (a) and the keep half.
- *Item 10's K (a)* (`jars`): picocli's versioned `module-info` with other bytes red, naming it; no manifest (N76, A10) a stop in K (a)
  and the listing; a local header naming an entry differently from the central directory (N77) a stop in K (a), the listing and the keep
  half, never a traceback; an entry twice a stop; a jar only in B a stop; a resource only in B's CLI jar red; `achates-commands.tsv`
  changed passes (row 96).
- *Item 6's one reader* (`reader`): the seven names on the install; an eighth declared name a stop; `Call17` and a lambda calling
  `nestHash` on a non-constant class in the jar read, each a stop; the reader's class removed, each of K (a), the keep half and the
  listing exits non-zero.
- *Item 11's K (b)* with R2 as its literal (`kb`): the branch passes; R2 plus a line in its block, a line at the file's end,
  `mutation` narrowed to `mutation/patches`, R0 left beside R2, and nine other paths (another module's build file, the root's, settings,
  `versions.toml`, `scripts/gate.sh`, a hashed module's source, `build-logic/`, `gradle.properties`, `bin/achates`) each red; the
  listing missing, two arguments, the file absent from a listing while the two differ, each a stop. R2's bytes against I3 and J8: R1's
  three declarations in order, then (a) the store beneath one emptied directory that also holds the working directory (W), (b), (c),
  (d), nothing else; K (b)'s literal is those bytes.
- *Item 8's walker* (`walker`): an empty store passes; a missing store a stop; a stray temporary file, a link (never followed, listed by
  kind), an unreadable directory, `gate/install/`, a record naming an unlisted step, a root entry, a cost that is not a number and a
  record under another prefix each red; the layout finds a `compile/<aa>/<64 hex>` directory outside the excepted store and no git loose
  object; `same-times` masks only the named time lines.
- *Item 9's helper* (`domain`): `/dev/shm`, `/dev/mqueue`, `/tmp` (without `--tmp`), `$HOME`, the denied decoy store (read, list, write,
  link in and out, rename out, a symbolic link into it), the readable lower (write) and TCP each refused; `/dev/null` and the owner
  written; with `--tmp`, `/tmp` written; a scratch beneath `/tmp` or the store a stop; an inherited descriptor 7 closed before the
  command; a stdout outside the grants a stop naming descriptor 1. The decoy's bytes unchanged.
- *Item 4's hit rule* (`hits`, the built independent reader `KReads` on planted record streams): F26's shape (a computed operation whose
  bracket read only the JVM side below), a read served above, a read in another bracket, a read after its bracket closed, a read outside
  every bracket, N66's two equal results with one read, a unit naming a missing result, a unit record dropped, a computed evidence run,
  and a read in another sub-store each not shown read; a read result and a read witness run shown read.
- *Item 15's runner rule* (`k0`): a stand-in gate function starting `/usr/bin/timeout`, and one running its arguments as a command, each
  stops the rule naming it. K0's own first-step cases (P27's two, P37's eight) passed in my K (d) before F40 stopped it, and its first
  three listings equal the builder's but for a time column in K0's own rows.
- *Item 14's trace* (`trace`): in a private clone, the self-test (`mutate --self-test --root <clone>` by the branch's install, a private
  store) passes unplanted; with `References.main` reading the clone's `lean/AchatesExec.lean`, and with `ClassFiles.main` attempting an
  absent `.java` beneath the clone (refused, its verdict unchanged), the self-test fails each time on its trace (`source-text` named,
  opened and refused).
- *Item 3* (`tools/item3.sh`, a stand-in root, an `evidence: none` REJECT fixture through the branch's `evidence --mutation-rows`): MISSING
  (`error 1 2 1 0 1`, two unit records), DIFFERS (the same), a resolver failure (`error 1 1 0 0 1`), and N54's current-milestone fixture
  with no expected file (`pass 0 1 1 0 0`).
- *Item 16 and the person's answer (1)*: K1 runs Λ_W and A's Λ_R lines found by A's own picocli model (nine word lists on the builder's
  record), K2 compares B's rows for every line A ran, K4 runs K1's word lists, A runs again only on a difference, K5's conformance line is
  the runtime mutant form at smoke; no switch to form (2).

**The amendments and the notes, against the built code** (by the helpers unless I say so; every plant in a private copy, every case
alone from a private compile with `TracerPid` 0, each held case run 5 times or more):
- *Second amendment (E, C1 to C15)*: E's table by the evidence plants above and the passes below; C1 to C5 by the passes; C6/C7 the
  declarations under `mutation/`; C12 and C15 by item 16's reading above.
- *Third (I1 to I8) and fourth (J0 to J10)*: R1 and R2 above; T and the S rows below; J1 (`step2.sh j1`: `tools/nonack2.py`, a python
  tracer above that sets no option and never acknowledges, gives `owner did not acknowledge delegation`, exit 2, the command never run,
  no record; a grandchild outliving its helper ends its record after the grandchild's exec in owner and delegated mode, the owner's
  copy row present); J5 by my series' J5a and J5b; J7 (b) by my series' J7b and J7 (a) by `tseries/j7a.sh`, below.
- *First and second notes* (every plant on the branch's bytes; the marker): my series and S rows below.
- *Third* (J7's roots): `MutationDomainTest`'s roots beneath `/var/tmp/domain-module-*`, the one-store assertion at :59, :68, :85, :99.
- *Fourth* (V1, V2, V4): an owner plant whose delegated records skip `getdents64` rows stops T at `first differing position 9`; on the
  newest retained base T, 67 copies verify, and four dropped rows (count and digest recomputed) stop at position 42; a copy's byte
  changed, or one appended, a stop; V2's write open a stop (`openat 1089`); V4's two cases pass alone and nested.
- *Fifth* (O1 to O4): O1's stand-in gives 7 raw `red-T-own` rows and one `red-process` (its tracer's `cmdline`), `red-other` with O1
  removed; T with a `/tmp` parent stops before making anything; the two owner plants (a copy row in an enclosing record, a membership row
  in an unrelated one) each a stop; O4's case passes.
- *Sixth* (X1 to X5): X1 (a) 9/9 complete; X1 (b) immediate, delayed and by `exit_group` 9/9 each; X3 (d) and (e) stops 4/4; X4's
  types; the judges on `unknown` (97 checks); X5's rows. X1's plant: N80.
- *Seventh* (U1 to U5, H): (c1) 7/7, (c2) 9/9, (c3) 7/7, H2 7/7; U1 removed, (c1) has no row; U3 removed, H2 stalls at 60 s; U3's guard
  by its unit case and red without it; H3's pause: a leader's exec its row once with result 0 and its argv, a non-leader's a stop; H's
  plant with the tracer held: no FIFO row; U1′'s judge plant never more favourable; H5's grandchild after every exit stop of the root.
- *Eighth* (Y1 to Y10, with the sixteenth's (y10) to (y14)): every row of (y1) to (y7) and (y10) to (y16) as the tables have them, 4 runs
  each; Y5 (a), Y7 and Y8's no-follow removed, each as the note says; Y5 (b)'s unit case; the judges' cases on `endpoint` and `unnamed`;
  Y1 removed: (y1) does not stop as the note predicted before Ψ, but its checks are red 3/3, and (y12) names the decoy. The nonpath
  probe: exit 0. Y's T plant: my series. F42 is this note's.
- *Ninth* (Z1 to Z6): (z1) to (z7) pass; Z2 removed, (z1) and (z4) fail; the start listing unread, (z5) fails; Z2 extended: N81. Z4
  reproduces every retained series exactly. Z6's plant on a planted K0 not run (an hour, 16 copies of 350 MB); K0 gives each route
  listing its own copy (K0.java:132 to :143).
- *Tenth* (Ω1 to Ω3): Ω2 passes and fails in 8 of 8 JVMs with Ω1 removed; `order/probe.sh` once; the sweep's tables hold; O1's and Y's
  retained pairs exact (0/5/5, 0/12/12).
- *Eleventh* (Θ1 to Θ4): `wd/probe.sh` identical to its record; every new `ProcessBuilder(` of `mutation/` and f2's tests names its
  directory (the four that do not are `main`'s unchanged lines); `test-reads.sh` refuses empty or relative `PATH` entries and variables
  before making anything; N82.
- *Twelfth* (Π1 to Π5): `procstate/probe.py` (ported, N83) as its rows; (p1) to (p6) exact 10/10 (p2 60/60), (p7), (p8); (p1), (p2) and
  (p5) under an owner tracer exact 5/5; Π1 removed: the reopen and the base the literal, `unnamed`; Π2 removed: (p6)'s rows not red; Π3
  every row state: (p6) not red, none: (p1) red; O1's plant's `cmdline` `red-process`. Π's T plant: my series.
- *Thirteenth* (Γ1 to Γ3): `rows.py` identical; `run.sh` from a copy matches its record; (γ1) to (γ4); Γ1 removed, T2's `.git` entry
  `red-checkout` again on the retained trace (`UNEXPECTED` and `MISSING`); the guard removed, (γ3)'s stand-in rows `red-git`. My series'
  G plant below.
- *Fourteenth* (Φ1 to Φ5): `handles/probe.sh` (ported) as its record; K0's retained trace red on `/.dockerenv` and
  `/__cacert_entrypoint.sh` with Φ1 removed; Φ1 extended to `openat2` admits (φ1)'s; the attempt rule kept off handles admits (φ2)'s
  source-text handle; `TraceRecord.read` restored in `TestReads`: (φ5) `OutOfMemoryError`.
- *Fifteenth to eighteenth* (Ψ, Ξ): the probes (ported, N83) reproduce their records at their revisions and give the built rows on the
  head; (ψ1) and (ψ2) 15/15 plus 300 free runs with no stop; (ψ3), (ψ4), (ψ5), (p2) and (y10) to (y14) with their changed checks; Ψ1's
  identity removed: (ψ2h) names the other file 5/5 and (y13) is the literal; the strict lookup restored: (ψ1h) a stop 5/5, nested 3/3;
  the walk read as one of Ψ1's readings: (p2) `unknown`; `record`'s stat moved before `link` with the pause and `dup2`: the literal,
  refused by (ψ2)'s check; the made object compared by text: (y14) at `/proc/<pid>/cwd/x`, refused; `ExtractionMemoTest` on one thread
  red at 60,044 ms; each of Ξ2's four timers removed, the case stalls to its limit. Ψ4: informational (the person's), N87.
- *Seventeenth* (Σ1, Σ2): the builder's K (d) record prints Σ2's six rows; I ran the four K5-sized plants (the K-script helper's driver
  over copies of my K (d)'s two installs): the baseline's six rows PASS and its upper empty; P3's two methods in the other order, the six
  rows identical; the stop restored, `STOP … planted method is not unique: mutation.k5.K5Plant#slow()I []`; the stop's word hashed into
  the differential's key, `RED K5d planted read-back differs: diff mutation.k5.K5Plant#wrong(II)I expected true got false` and the upper
  not empty. K3's plant (the helper's): `RED K3 nonpassing report`.
- *Nineteenth* (Δ1 to Δ4): `rebuildclass/run.sh` once under its `env -i` (exit 0, 132 s; `patches.tsv` byte-identical); launched in
  table L's form on private copies of the head: (δ1) `-g` removed, exit 2 before any stand-in, `unpatched rebuild lift: 111 differing or
  duplicate entries; first: achates/lift/BlockForm$Block.class`; (δ2) one byte of that class in the install's jar, exit 2 naming it;
  (δ5) `-parameters`, exit 2 (110 entries); (δ3): N85; MC2 on both stand-ins and (δ4): not run (below). The sweep's table holds (the
  unpatched `plant(…, null, …)` calls are MC2's stand-in and `patchControl`'s).
- *Twentieth* (Ж1 to Ж6): `homeclass/probe.sh` (a copy, N86): nine outcomes as the rows; against the built helper's listing (ж0) to (ж8)
  as the rows ((ж1), (ж2), (ж3), (ж8), (ж7) red; (ж4), (ж5) equal; (ж6) equal and unclaimed); a vendor that is not a word a stop; the
  builder's S6 run lists the home's whole tree (189 entries, depth 13) with only `.codex` left out, equal before and after.
- *Twenty-first* (Ш1 to Ш6): `wideclass/probe.sh` could not run as committed (N83); (ш0) to (ш5) through the built `KSteps` on real CLI
  runs as the rows say (its (ш0) reds on `coverage`, `licenses` and `jdk-closure` were F41); Ш1's preparation with a store a stop
  (`kept store entries`, 257); one output file changed in one tree's preparation red, naming it; Ш2's comparison removed, (ш4) passes;
  Ш4: F by the installs' models for exactly `affected`, `diff`, `evidence` and seven `fixtures` subcommands.
- *Twenty-second and its amendment* (Ю1 to Ю7): both probes once (exitstop's part C ported, N83); (ю1) to (ю12) and (ю14) 5/5 as amended;
  Ю7's copy differs from `NativeTrace.java` in exactly its two substitutions, three answers; `d46e15f7`'s tracer on (ю1) and (ю5) stops
  at `ptrace 12 errno=3` 5/5; (ю13), mine (`build/rv2/yu/yu13/`): D1's stand-in owner held before its resume at an ended exit stop
  ends 3 with no STOP of its own (5/5; the head's owner: `STOP … ptrace 7 … errno 3`); Ю2's wait and unmade-exec stop removed, (ю6)
  and (ю7) end with end rows (red); Ю6's resume removed, (ю14) at its limit (red). N79.
- *Twenty-third* (Ч1 to Ч8): `codecache/probe.py` once, identical but the load line and its sweep's count (11 streams now); (ч1) to (ч29)
  as listed; the three plants (removal widened; a filled non-passing line passed; the base check removed) each caught by the `ch` case.
- *Twenty-fifth* (Щ1): `b633dea5` changes `KPass` alone; (i) to (iv) hold; `n25/probe.sh` identical but its head line; (щ4) and (щ2).
- *Twenty-fourth*: `n24/probe.sh` (a copy, N86): four modes exit 0, six class files, equal trees; the builder's base T's compile server rows (798
  rows, 15 tasks) read against `TestReads.kind`: none red, and my two base Ts have no red row at all (the Kotlin jars `bound` beneath the
  checkout's `.gradle-user`, where the note says N1-system: wording); no dependence on kotlinc in the CLI's JVM or on `main`'s old head.
- *Twenty-sixth* (Э1): `aa22a1cd` is the one word at `MutationGateListingTest.java`:69 and nothing else; `n26/probe.sh` (a copy, N86)
  gives `scripts/fetch-sv-benchmarks.sh`; no source beneath the four roots names an absent `scripts/*.sh` outside a comment.
- *Twenty-seventh* (Я1): `4f95bbfd` changes `review/M3-T6`'s `run.sh` and `README.md` only, as Я1 (a) to (e); `n27/probe.sh` identical
  to its record; the sweep holds for the gate's sets (but see F43 for the deep tier).
- *Twenty-eighth* (Ц): `9a4bea28` matches Ц1 to Ц6; `launch-probe.sh` (at `21c2909b`, N86) identical to its record; `sweep.sh` once:
  N86. A member it missed: F43.

**T, as two series of my own** (`tseries/tseries.sh`; I4, J2, Z1 to Z4; on `63a05725`; each run `mutation/test-reads.sh` from the worktree,
the series' one store new and empty before each run, its start and end listings recorded; each plant copied into the CLI's tests for
its run and removed, `git status` clean after it; each compared with its series' base T by the built `CompareTestReads` against the rows
its own printout names). Every run's Gradle exit 0 (every module test, the gate-tagged included, passing under T).
- *Series 1* (`/var/tmp/rv2-T1.19YMCETP`, 12:02 to 13:10 UTC, helpers' load 25 falling to 2): base T exit 0, 0 red (632 s at load 25);
  T1 (`docs/testing.md`) 0/1/1; T2 (`git` in the checkout, by its process) 0/4/4, every row `red-git`; T3 (the series' store, refused)
  0/1/1 `red-store`; T4 (a new file beneath `mutation/`) exit 0; T5 (`fixtures build` in process, no `--cache`) exit 0; T6 (a relative
  name) exit 0; T7 (`Files.list` of `docs/`) 0/2/2; T8 (python's `O_PATH` handle, then a read through `/proc/self/fd`) 0/1/1, the handle
  counted apart (`N2-handle` one more than its neighbours); W1 (`plant-rv2-W1` put into the tests' working directory before the run)
  exit 0, the file gone at the read; P1, mine, a read of a fixture's source outside I2's three ways, 0/1/1 `red-checkout`. Z4 shown as
  removed/added/expected; walls 272 to 632 s. (One `BAD` line in the record is two `__pycache__` directories a helper's python import
  left under `docs/notes/` at T6's clean check, not a plant.)
- *Series 2* (`/var/tmp/rv2-T2.x2ltdFbG`, 13:10 to 13:52 UTC, load 2 to 5): base T exit 0, 0 red; J5a (`Files.list` of `plan/`) 0/2/2;
  J5b (a `SecureDirectoryStream` walk from the checkout's root to `mutation/brackets.tsv`, listing nothing) exit 0, `N2-unlisted-directory`
  +2; G (a read of the checkout's `.git` entry) 0/1/1 `red-git`; Π's T plant (a child's `cwd` and `root` read through `/proc/<child>`,
  its `environ`, its `stat`) 0/3/3 (two `red-checkout`, one `red-process`; the `stat` `N1-process`); J7b (a domain whose denied path lies
  beneath the checkout's `build/`) T exit 1, sixteen rows: the listings of the checkout's root and `build/` `red-checkout`, of `/home`'s
  chain `red-other`, all the helper JVM's main thread (my printout named the process, one below that thread's id, so its own Z4 line
  read `expected=1`: my plant's form, not the code's); Y's T plant (the X/U/Y helper's, (y10) to (y16)) T exit 1, 0/12/12, every row
  `red-unnamed` (its printout repeats two rows; the comparison refuses duplicates, so I compared the de-duplicated file); then, in the
  same series (`--append`, Z1's store path kept): O1's plant (the T-notes helper's: an unrelated test reading one of T's own copies)
  T exit 1, 0/6/6 (five `red-T-own` and its tracer's `cmdline` `red-process`, the fifth and twelfth notes); V2's plant (a test opening a
  delegated record for writing) T exit 2, `STOP: T: … delegated record write open: …/v2.tsv … openat 1025`, as V2's own rule has it.

**The S rows** (`tseries/srows.sh`, N0's four runs each, every planted run with `--no-build-cache` (Z5), on the series' tree): S1 (a
comment line after `NativeDomain.java`'s last), S4 (`mutation/plant-S4.txt`), S5 (`conformance/cases/plant-S5.txt`, on `gateTest`
filtered to `MutationHitsTest`) and S10 (`bin/plant-S10`): step 2 `UP-TO-DATE`, step 3 both tasks executed, step 4 the file's digest the
baseline's, nothing tracked left, both `FROM-CACHE`. S6 as the second note has it, the install's marker absent at step 2 (the head's
state; G1's guard not run): (a), (a′) and (b) each `installDist` executed, both tests `UP-TO-DATE`, `installDist`'s files equal step 2's,
the marker absent; step 4 all `UP-TO-DATE`. J7 (a) (`tseries/j7a.sh`): `MutationDomainTest`'s denied store moved to `/dev/shm` fails
the case at its one-store assertion, `expected: </ (overlay)> but was: </dev/shm (shm)>`; restored, the tree clean.

**The acceptance's lines, each after its overlay pass** (`mutation/overlay-pass.sh`, a new `/var/tmp` scratch each, none of the four JVM
option variables set, the session's store `/cache/achates` read below and never written; in the acceptance's order, one at a time, the
worktree untouched throughout):
- runtime quick (`rt-ishl-mask6,rt-ishl-nomask,rt-ishl-mask4`, 2.4 min): 125 conformance results, 125 shown read; 3 caught; PASS.
- structure and own quick (`ir-break-outer,own-off-alias-store-params-borrowed`, 40 min): the seed's preparation 3,591 files, its store
  empty; the seed on S2 (a record) 14,157 methods in 1,323 units, all pass, 678,126 rows; the pass: 14,157 quick and 14,157 smoke
  differential results shown read, 10,392 evidence results shown read (12,239 units, 1,869 judged with no result), the upper empty;
  2 caught; PASS.
- lift quick, `--jobs 2` (21 min) and `--jobs 1` (18 min): each the same counts, each 2 caught, PASS; the built `MutationAcceptance` on the
  two JSON reports: `2 verdicts and all attempt lines equal`.
- deep (`rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped`, 45 min, after C1's step 2, whose deep results it reads): no seed;
  125 deep conformance, 14,157 deep differential and 10,392 evidence results shown read (1,869 units judged with no result), the upper
  empty; 3 caught; PASS.
Each pass's snapshot equals its line's. The counts are the builder's at `b633dea5` to the unit.

**K (d), my own run** (`mutation/key-check.sh a8f36156 /var/tmp/m5-f2-rv2-K.iPIaj1YS`, from 11:31 UTC; the session store
`/cache/achates` denied; record moved out of `docs/notes/` to my scratch, its listings and judgments summarised here). Both installs built
(A at the merge base, B at the head) and the worktree's `frontend/cli/src` restored. K0 ran: F's self-test (`56 kinds`, `12 fixtures`
on this head's listings: the built check prints today's counts, as the first note says); every first-step case of K0 passed (P27's two
missing runners, P37's eight: one store's memo pattern, a repeated listing losing exactly its own memo hits, separate stores equal by
name, the four store patterns, a swallowed refusal stopping the judge, a planted real row found); `A-t0-none-1700000000`,
`A-t0-none-1700000001` and `A-gate-none-1700000000` completed, each trace judged with no red row, and each masked listing equal to the
builder's for the same tree, route and date but for the wall seconds of K0's own "content hash of the checkout" row. Then
`A-gate-none-1700000001` stopped (F40), and K (d) with it: no K1 to K5. By the form, a stop ends the step and goes to the architect: that stop is
this round's K (d) outcome, and the whole run on the repair is round 2's. A second whole run, a record, follows. The builder's full K (d) on `02c717da`
(`K-d-m5-f2-n24-K-first.MbmtvKfb`) stands as a record; I read its K5d six rows (Σ2) and re-ran its route comparison below.

**K (d), a second whole run (an addendum of this round)** (`mutation/key-check.sh a8f36156 /var/tmp/m5-f2-rv2-K2.fkExvsBk`, from 16:16 UTC, after the record above was committed, on a quiet host: nothing of mine or of the helpers beside it, load 2 to 4). Exit 0, `K(d): K0, K1, K2, K3, K4, K5a--K5d PASS`: F's self-test (56 kinds, 12 fixtures); K0's first-step cases; all 24 route listings and their traces, gate-listing included (the race did not hit at this load); Λ_R 58 rows (14 non-mutant word lists, 9 of them A's by A's model), Λ_W 15; K1 (876 s), K2 (278 s, S_AB equal to S_A), K3 (895 s, the upper empty, S_AB unchanged), K4 (783 s, no difference from S_A, so no second A), K5a to K5c, and K5d's six rows each PASS with the upper empty (K5 498 s); K0 5,420 s. So the keys hold on this head when K0 completes; F40 and F41 stand by their fixtures (a pass on a quiet host is what a race and a host-state dependence give). Its output is `expected/step2-r1-kd2.txt`; the record itself is kept in my scratch.

**The route comparison** (the fourth note's sweep, items 3 and 4): the built `RouteComparison` over the builder's retained K (d) record
(28 listing digests verified) and the gate's and t0's printed tables from `n28-completion/` and `main`'s `docs/runs/C1-deep-3.log`
gives the builder's lines exactly (t0 9 real rows, gate 110, deep 295; none missing). My own reading of the same tables in python (rows
by the printed table's columns, accounting rows left out) agrees: no real row outside K0's listed steps or own rows.

**What I did not run, and why.**
- *K (d) again, whole, as this round's outcome*: its stop (F40) ends the step; the second whole run above is a record.
- *MC2 on both stand-ins (item 18's measurement) and the nineteenth note's (δ4)*: each a full item-18 run (the builder's: 1,614 s wall,
  4,595 CPU s), not fitted beside the series and the passes. The MC2 helper's run had passed phase A, the cold roots, C8, the fixture
  build and the plants' preparation, the head's shared lift rebuild equal to the install entry for entry (117 of 117), before it gave the
  host to the sweep; (δ1), (δ2) and (δ5) launched in table L's form on private trees each stop before any stand-in, naming the entry;
  (δ3) cannot be red by construction (N85). The builder's item-18 record (`zh-checkpoint`, S6 equal) stands.
- *Z6's plant on a planted K0* (an hour, sixteen 350 MB copies): read in the code instead (each route listing its own copy).
- *The K5 timer plants inside K5 itself* (the Ψ/Ξ helper's remaining two): each timer's removal stalls its case at module level, as
  above.

### Verdict

**Rejected, round 1 of the implementation review.** Four findings, each with a fixture that fails against the branch:
- F40 (`step2.sh race`) and F41 (`tools/DomLine2.java`): K (d)'s verdict depends on the host, a race in K0's gate listing (a stop) and
  a host directory's count in a compared line (a false red). Item 16 rules both out, and the first stopped my own K (d).
- F42 (`step2.sh literal`): the tracer stops where Y2 says "never a stop", for a literal reached through `/proc/thread-self` or
  `/proc/<pid>/task/<tid>`.
- F43 (`tools/deeplaunch2.sh`): three review sets' `--deep` launches are refused by f2's runner, so the deep tier fails after the merge:
  the twenty-eighth note's class, in sets its sweep did not run.

None makes a check pass that should fail: each is a stop or a false red. But F40 and F41 make K (d) depend on the host, and F43 breaks
`make deep`, which C1's step 3 runs. Everything else I ran held: every check of items 1 to 19 against step 0's plants, every note's rows
and plants, two T series of my own (sixteen plants), the S rows, J1, J5 and J7's plants, the route comparison, the five acceptance lines
with their passes, every result shown read and every selected mutant caught, and a second whole K (d) on a quiet host (PASS, an addendum).

**For round 2.** The architect answers by class. Then, on the repair:
- `step2.sh` whole, with `race`, `literal` and F41's and F43's reproducers ok;
- K (d) whole, the reviewer's own run;
- T again for whatever the repair touches;
- the set's `run.sh` and `reads` from `step2.sh`'s cheap sections, so that the gate keeps them.

## Implementation review requested, builder, 2026-10-16

Diff range: `main...M5-mutdeep-f2`. Step 0, round 18 remains approved;
this request is for the built implementation and its acceptance record.

Implements `plan/M5-tasks.md`, “M5-mutdeep-f2, step 1: what is built
(the form as approved at round 18)”: items 1–19, the four dated
amendments, the first sixteen notes of 2026-10-14, notes 17–23 of
2026-10-15 (including the amendment to note 22), notes 24–28 of
2026-10-16, and the person's R2/K/W and C1-codecache ordering answers.
Related contracts: PLAN §10.3, §11.6; `docs/mutation.md` and
`docs/testing.md`'s mutation paragraph. Ψ4 remains unbuilt and unclaimed.

Builder acceptance is complete. The self-test, forced I6 (491 fast,
17 gate-tagged), exact T/S series, traced K(a)–K(c), full first K(d)
(K0–K5d, no N47 rerun), and all five overlay/mutation lines stand as
the twenty-eighth note specifies. Both lift job counts give the same
verdicts and attempt lines. Ю, Ш, Ч, Щ, Э, Я and Ц are retained.

On reviewer Ц commit `9a4bea28`, G1 succeeds and the one foreground
gate passes W304.8/C815.4/f1.00/Q4/share2400. Acceptance T0 on the same
tree passes W5.3/C6.3. The built route checker verifies all 28 retained
listing digests and reports zero missing steps for t0 (9 real rows),
gate (110) and deep (295), using the actual printed tables and main's
`docs/runs/C1-deep-3.log`. No gate retry, new module-test measurement,
product/fixture change or merge in this completion session.

Record: `docs/notes/m5-mutdeep-f2-completion.md`, retained evidence in
`docs/notes/m5-mutdeep-f2-domain-data/n28-completion/`, and complete
printed tables in `docs/runs/M5.md`. Earlier step-0 reviews follow.
The implementation reviewer step (including its own K(d)) and the
operator's `ops/finish` remain; no approval or merge is claimed here.

## Step 0, round 18 (reviewer, 2026-10-13): F39's repair, the one reader, the trace and its table; the person's fifteenth

**The person's answer that allowed this round:** "18th round" (2026-10-12, about 17:05; decision "M5-mutdeep-f2, the person's answer
after round 17"), against the reviewer's recommendation, given for the fourth time, to close the design on the built code. Both roles on
Fable (high). The round is limited to decision "M5-mutdeep-f2, round 18's form": F39's repair (item 2, the one reader), the trace and its
table (item 3), item 4's amended rows (C1 to C4, A10, B6, E1) and N75 to N78 (item 5). Nothing else of the form is in the round. C1's
deep run (step 2) was on the host throughout, in its heaviest part (`gradle deepTest`); this container ran at the lowest CPU priority.

**What was read.** The two decisions; `plan/M5-tasks.md`'s "round 18" marks; `docs/notes/m5-mutdeep-f2-r18/` in full (`README.md`,
`probes18.sh`, `probes18.out`, `nests18.py`, `classfile18.py`, `refs18.py`, `KeyCode18.java`, `KeepCode18.java`, `kb18.sh`, `walk18.py`,
`opens18.py`, `kinds18.py`, `proto18.sh`), and round 17's `Shape17.java`, round 16's `control16.py` and round 14's `refs14.py` that they
import; the reviewer's own `tools/Keep17.java`, `tools/plant17.py`, round 15's `scan15.py`. The install's 38 jars: `MemoCache`
(`get`/`put`/`getOrCompute`), `CacheKey`, `EvidenceJudge` (`read`/`run`/`write` are M; not in the nest set). The kernel's `seccomp(2)`
and `ptrace(2)` against `opens18.py`, measured in this container.

**The property.** F39 at the one reader: the nest-hashed set that decides which classes are M comes from `main`'s compiled code
(`nests18.py` on A's CLI jar against the declared list), used by the listing, K (a) and K (c)'s keep half; no check reads it from B's
source text, so a B whose keep code (`EvidenceJudge.run`) differs from `main`'s cannot be made to pass by any comment, string or source
file. And the trace as evidence: each check's opens, by kind, are the table's row, with no open of the worktree's source text.

**Runs**, each in the foreground, one at a time, into private scratch beneath `build/`, at `nice -n 19`; no Gradle, no Lean build, no
mutant run; round 15's `gate` and `deep` listings not run (the brief forbids them beside C1's deep run); nothing left in `/tmp`,
`/dev/shm` or `/dev/mqueue`. The host's 1-minute load was 2.6 to 5.8 (C1's `deepTest` beside this container).
- `probes18.sh reader f39 text n75 n76 n77 n78 r17r` (group A, 100 s): exit 0, 55 ok, 0 BAD, equal to its record but the loads and
  durations.
- `probes18.sh trace` with `KEEP=1` (110 s): exit 0, 40 ok, 0 BAD; the eighteen traces as recorded (the record counts move by a handful
  with the load; `source-text: 0` in every one; the reader opened by exactly the listing, K (a) and the keep half; S2 opened by none).
- `probes18.sh plant` (5 s): exit 0, 7 ok, 0 BAD; the four planted source readers each red (`kinds18.py` exit 1, verdict still exit 0).
- `tests/fixtures/review/M5-mutdeep-f2/probes18r.sh` (new; sections `f39 readers`; 5 s): exit 0, 12 ok, 0 BAD. Record
  `expected/round18.txt`. It is an independent confirmation, below.

### No finding that meets the round's bar

F39's repair is sound. I attacked it along the brief's three questions and could not break it.

**(1) F39 closed by class.** I read every check and confirmed each takes the nest-hashed set only from the one reader, from git's
output, or from a declared list; none holds a reader of its own.
- The listing (`refs18.py`) imports `nests18` and calls `nests18.read`; K (a) (`KeyCode18.java`) and the keep half (`KeepCode18.java`)
  run `python3 -B nests18.py <A's CLI jar> <declared>` as a subprocess and take its one line. `KeyCode17`'s `nestsFromCode` and round
  11's `KeepCode11.nests(Path src)` are gone, and the keep half takes no checkout argument (it reads `args[0..3]` only). Grep across the
  checks: `def nests_from_code` outside `nests18.py`, `nestsFromCode`, a declared `nests(Path ...)` method: 0, 0, 0.
- The other sets a check uses: K (b)'s changed-path list is git's output written to a file (`kb18.sh` reads only its one argument);
  the control-line check's two lists are `RunCatalog`'s words (round 16's `control16.py`); K (a)'s `nestMembers` reads the
  `NestMembers` attribute from the compiled jar, and the shape half reads the declaration file and zip-entry bytes. Every
  bytes-from-file read in the Java checks is a zip entry, the process's own stream, or `Files.readAllLines` of the declaration; none
  opens worktree source text.
- No text, bytecode or install of B's moves the keep half. The reviewer's `Keep17` nop before `EvidenceJudge.run`'s first instruction is
  red against `KeepCode18` in every setting: the install against itself is green (M = `EvidenceJudge`'s `read`, `run`, `write`); B the
  nop'd jar is `DIFF ... run ...: instruction 0: A ACONST_NULL | B NOP`, exit 1; and the same with F38's comment
  (`// nestHash(EvidenceJudge.class)`, `// OWN_CLASSES = List.of(EvidenceJudge.class)`) on a copy of B's sources, the check run from that
  copy's root, stays red (the keep half reads no source). B cannot drop `EvidenceJudge` from M by changing the nest set: the set is read
  from A (`main`), not B. Confirmed independently by `probes18r.sh f39`.

**(2) The trace as evidence.** The eighteen traces' kinds are the table's rows; `source-text` is 0 opened and 0 attempted in every one;
S2 is opened by none; the reader is opened by the listing, K (a) and the keep half and by no other check. The kinds I checked are not
misnamed (K3's and the pass's `tree-source-text` is the conformance line's own Lean project and cases, read inside the bracket, as C4
states; K0's `copy-*` is the route's hashing and greps of its own tree, as C4 states; the `directories` bucket is paths that are
directories or `O_PATH` handles, no file bytes). The planted readers of source text are each red.

**The one note (not a finding).** The decision's item 3 (e) and `opens18.py`'s own docstring both enumerate what the trace cannot see:
"a descriptor inherited or passed in, `mmap` of an open file, a process outside the traced tree". That enumeration is incomplete. The
tracer's seccomp filter (`seccomp_program`) first checks the architecture and returns `SECCOMP_RET_ALLOW` for every ABI but
`AUDIT_ARCH_X86_64`, so a syscall issued under another ABI is neither stopped nor recorded. I measured that the i386 `open` system call
by the `int 0x80` path is live in this container: it returned a valid descriptor and read the first bytes of `versions.toml`. So an open
through that path is invisible to the trace, and it is a fourth mechanism not in item 3 (e)'s list. It changes no verdict and does not
meet the round's bar for a finding: no check or prototype makes such a call (they use glibc I/O, routed through the x86-64 `openat`,
which the trace records), and the substantive claim ("no check's own code opens source text") is established independently by reading the
five checks, not only by the trace, which corroborates it. The trace is a regression guard against a future honest edit that reads
source; such an edit uses ordinary I/O and is caught. The fix is one sentence in item 3 (e): name a syscall under another ABI (the i386
`int 0x80` path, which this container still serves) among what the x86-64-only filter cannot see. The choice is the person's.

**(3) The crash rule (N77).** Confirmed. `probes18.sh n77`'s crash table runs every check and prototype on an input it cannot read and
is BAD on any exit 0; `kb18.sh` and `walk18.py same`/`empty` now stop on a missing input, where round 17's `kb17.sh` and round 14's
`walk14.py` passed (exit 0). The listing, the reader, K (a) and the keep half catch every exception and exit 2 with a `STOP:` line; the
shape half, `control16.py` and `kinds18.py` end on an uncaught exception with exit 1 (red, never a pass); the tracer exits 127 on a
command that is not there.

### N75 to N78, as attacked

- **N75** (`probes18.sh n75`): a `Synthetic` attribute (JVMS 4.7.8) on `Bracket16.operation`, flags untouched: `classfile18.py` folds it
  into `ACC_SYNTHETIC`, the listing stops ("is synthetic") where round 17's allowed it, and the shape half stops; the JVM reads it as
  synthetic (`Synth17`, modifiers `0x1008`). The unpatched method is allowed.
- **N76** (`n76`): a CLI jar with no manifest: the listing and K (a) each stop; the JVM loads a class from it. A shape the install does
  not have, so a stop, as every such shape is.
- **N77**: the crash rule above (E1).
- **N78** (`n78`): with `--bracket-api OPENER,CLOSER`, the bracketing declaration is held to B's class files: `B18Ok` (opens, invokes its
  one target, closes) is allowed; `B18NoOpen` (declared, opens nothing), `B18Undeclared` (opens a bracket, not declared) and `B18Late`
  (the target before the open) each a stop. Without the API named, `B18NoOpen` is allowed (round 17's reading; the hit rule at K (d)
  behind it). The builder's declaration names the API (item 8).

### The reviewer's own probe (`probes18r.sh`)

An independent confirmation that does not re-derive the architect's pipeline: it plants the reviewer's `Keep17` nop into the CLI jar
with `plant17.py` and runs the repaired keep half (`KeepCode18`) against it in three settings (install against itself green; the nop'd jar
red on `run`'s instruction 0; F38's comment in a copy of B's sources run from that copy's root still red), and reads the five checks to
confirm each takes the set from the one reader, from git's output or from a declared file, with no `nests(Path)` reader declared and no
`Files.read*` of source text. 12 ok, 0 BAD (`expected/round18.txt`). No marker, no `run.sh`: it joins the set's README.

### Verdict

**Approved.** F39's repair is sound: the nest-hashed set comes from the one reader on `main`'s compiled code, used by the listing,
K (a) and the keep half; no check holds a reader of its own or reads the set from B's source text; the nop'd keep method is red in every
setting. The trace corroborates that no check opens worktree source text, which I also established by reading every check. The crash rule
and N75 to N78 hold. The one note (the tracer's x86-64-only filter, and item 3 (e)'s incomplete statement of it) changes no verdict and
does not meet the round's bar; I leave the one-sentence addition to the person.

**The builder's first command** (decision item 8; `STATUS.md`): the operator starts the builder after C1's deep run has ended; it begins
from `a893329d`, merges `main` first, and builds round 14's list as rounds 15, 16, 17 and 18 amend it (the one reader as a unit of the
self-test; every check catching everything and exiting 2 with a `STOP:` line; the `Synthetic` attribute as a flag; a loaded jar with no
manifest a stop; the declaration naming the bracket API; and the self-test's own trace by `opens18.py`/`kinds18.py`). Row 47b is the
builder's. No gate: this review touches only `tests/fixtures/review/**`, `docs/reviews/**` and `STATUS.md`.

## Step 0, round 17 (reviewer, 2026-10-12): the three repairs and the table of assumptions; the person's fourteenth

**The person's answer that allowed this round:** "17th round" (2026-10-12, about 15:46; decision "M5-mutdeep-f2, the person's answer
after round 16"), against the reviewer's recommendation, given for the third time, to close the design on the built code. Both roles on
Fable (high). The round is limited to decision "M5-mutdeep-f2, round 17's form": F36's repair (item 2 (a), K (c)'s shape half), F37's
(item 2 (b), the jar and entry stops), F38's (item 2 (c), the nest set from `main`'s compiled code), the table of assumptions (item 3),
the listing's claim in one sentence (item 4) and N71 to N74 as taken (item 5). Nothing else of the form is in the round.

**What was read.** The two decisions, the plan's "round 17" marks; `docs/notes/m5-mutdeep-f2-r17/` (`README.md`, `probes17.sh`,
`probes17.out`, `refs17.py` and round 14's `refs14.py` it imports, `KeyCode17.java`, `Shape17.java`, `kb17.sh`, `Plant17.java`,
`plant17.py`, `Text17.java`, `Call17.java`, `Load17.java`); round 11's `KeepCode11.java` (K (c)'s keep half, which item 7 keeps
"unchanged beside its new shape half"); round 16's `Plants16.java` and `Gen16.java`; my round 16 tools (`Sub16.java`). JVMS 4.1 to
4.7 (the `Synthetic` attribute, 4.7.8; `NestHost` and `NestMembers`; `PermittedSubclasses`; `BootstrapMethods`), 5.3 to 5.4.3 (loading
by the class path's order; resolution through the named class, its superclasses and superinterfaces; selection) and the JAR
specification (the manifest's sections and continuation lines, `Multi-Release`, versioned entries beneath `META-INF/versions/`,
signature files) against the table's rows. The code: `ExtractionMemo` (`OWN_CLASSES`, `identity`, `nestHash`), `EvidenceJudge` (final,
superclass `Object`, no interface; `run` private; the keep methods `read`, `run`, `write`, which are M), the install's 38 jars (20 with
`achates/` entries; six third-party multi-release jars, among them picocli's `META-INF/versions/9/module-info.class`).

**Runs**, each in the foreground, one at a time, into private scratch beneath `build/`; no Gradle, no Lean build, no mutant run,
nothing of K0's listings (round 15's `gate` and `deep` listings not run: nothing of the round touches them; their record stands);
nothing left in `/tmp`, `/dev/shm` or `/dev/mqueue`. The host's 1-minute load was 2.8 to 6.6 (C1's deep run beside this container).
- `probes17.sh`, every section in one invocation (166 s; the record 159 s): exit 0, 83 ok, 0 BAD, equal to its record line for line
  but the loads, the durations and K (b)'s count of the branch's changed paths (173 in the record, 185 now: rounds 16's and 17's own
  commits). No verdict moved under the load (F32's class: nothing).
- `tests/fixtures/review/M5-mutdeep-f2/probes17r.sh` (new; sections `keep synth a4 mf r16`; helpers `tools/Keep17.java`,
  `tools/synth17.py`, `tools/Synth17.java`): each section alone, then every section in one invocation (42 s): exit 0, 26 ok, 0 BAD.
  Record: `expected/round17.txt`. Its attacks are below.

**The property.** Item 4's sentence: in an install that satisfies item 3's assumptions, each enforced by a stop or by a comparison with
`main`'s that is red on a difference, every reference the class-file format can express from a class of the CLI's jar to a member of
R is listed, allowed only as a bracketing method's one invoke of its own target, and resolves to the owner it names; and item 2 (c)'s
sentence, that nothing of the form reads source text any more, with row C1 (B's source text: not read by the listing, K (a) or K (c)).

### Findings

One. It is a member of F38's class, the class item 2 (c) says it closes, at the one reader of the three the repair did not reach. It
gives a wrong verdict of K (c): the check passes a B whose keep code differs from `main`'s.

**F39. K (c)'s keep half still reads the nest set from B's source text, so F38's comment empties M and the keep half passes a B whose
keep code is not `main`'s.**
- *Where.* Item 2 (c) ("Nothing of the form reads source text any more"), row C1 ("not read by the listing, K (a) or K (c)"), item 7
  ("K (c)'s keep code as built, `KeepCode11` unchanged beside its new shape half"), item 8 ("K (c)'s shape half as `Shape17.java`
  beside its keep half"). Round 11's `KeepCode11.java` :132-150, `nests(Path src)`: the set of nest-hashed classes, which decides
  which classes are outside the nests and so whose methods are M, is read by two regular expressions over every `.java` file beneath
  B's checkout's `frontend/cli/src/main/java` (`OWN_CLASSES = List.of(...)` and `nestHash(X.class)`, comments and strings included).
  The repair moved the listing and K (a) to `main`'s compiled code; the keep half, the third reader, keeps round 9's rule from text.
- *Measured* (`probes17r.sh keep`). (1) `KeepCode11` on the install against itself with the worktree as B's checkout: exit 0, M the
  three methods `EvidenceJudge.read`, `run`, `write`. (2) The same with one line appended to a copy of B's sources
  (`MutationRows.java`: `// nestHash(EvidenceJudge.class)`): exit 0, "M, by rule, in B: []". (3) `tools/Keep17.java`: the install's
  `EvidenceJudge` with one `nop` inserted before `run`'s first instruction, nothing else changed (the JVM loads it; the listing's
  counts are the install's; K (a) "the code that the keys hash is the same"; the shape half "the same, every condition holds": the
  instructions of a keep method are held by nothing but the keep half). (4) `KeepCode11`, B the planted jar, the worktree as checkout:
  exit 1, "DIFF achates.cli.EvidenceJudge.run(...): instruction 0: A ACONST_NULL | B NOP". (5) The same with the comment's checkout:
  exit 0, no DIFF, "K (c), keep code: the same".
- *What it does.* K (c)'s keep half gives a green verdict on changed keep code: a B that changes how `EvidenceJudge.run` builds a
  key, reads or keeps a result passes every check of the form (the listing, K (a), the shape half, the keep half) with one comment in
  its sources. Since round 11 the keep half's claim is that the keep decisions a class outside the nests makes are `main`'s; with the
  comment it compares nothing. M is `EvidenceJudge`'s three methods alone today, so the one comment takes all of it.
- *The class, and whether the form closes it.* F38's class: a verdict read from B's text, which B writes. Item 2 (c) closes it for the
  listing and K (a), both now on `main`'s compiled code against the declared list, and states the class closed ("nothing ... reads
  source text"); the keep half is the member it did not reach. One sentence closes it: the keep half takes its nest set from the same
  reader as K (a) (`main`'s compiled `ExtractionMemo`, equal to the declared list) and `nests(Path src)` goes; row C1 then holds.
- *A wrong verdict or a wrong entry?* A wrong verdict of K (c), yes. In the acceptance, what carries the claim is what rounds 14 to 16
  said: the hit rule at K (d) and K4's walks, where a result kept under another key or read with no open bracket is red where a line
  runs it; what F39 takes is K (c)'s own claim and the self-test's early detection, as F37 took K (a)'s.
- *Who meets it first.* The builder, building K (c)'s keep half "unchanged" (items 7 and 8), and the first run of K (c) at K (d) on a
  B whose sources hold the words `nestHash(` and `.class)` in any comment, string or text block.

### The repairs and the table, as attacked

- **F36** (item 2 (a)): `Sub16 judge` through the new checks, from my own script: the listing stops once ("the target
  achates/cli/EvidenceJudge.run's owner is not a final class"), the shape half is red twice (the class's flags, `run`'s flags) and
  stops; as P48 (a) records. A nestmate invoking the private `run`, a `Methodref` of the owner with another descriptor, an
  `InterfaceMethodref` naming the owner: each names the owner and is listed by form (refused, or "a descriptor that is not R's"); a
  `Methodref` naming a superclass or an interface of the owner resolves to nothing of R while the owner's superclass is `Object` and
  it implements nothing, which the listing and the shape half stop on. `InnerClasses` flags and the `Synthetic` attribute do not
  enter resolution (JVMS 5.4.3). Nothing of F36's kind slipped.
- **F37** (item 2 (b)): `Sub16 mr` from my own script: the listing 3 stops, K (a) 3 stops. The manifest forms I went through fall on
  A5 or A6: the JVM's `Multi-Release` reading needs the attribute on a line of its own in any section (both parsers list every
  section's names); a versioned entry needs `META-INF/versions/` exactly; a manifest under another name is a `META-INF/` entry or
  a resource K (a) sees only in B; a `Class-Path` is an attribute. Two shapes the rows do not say, neither a finding (N76, N77 below).
- **F38** (item 2 (c)): the listing and K (a) read `main`'s compiled code; `Text17` and `Call17` move nothing (P48 (a), reproduced).
  The keep half: F39.
- **The table** (item 3). Each HELD and REFUSED row's plant of the architect's ran as recorded (32 plants, `probes17.sh jars`,
  `classes`, `pair`). Row A4 had no plant of its own; mine (`probes17r.sh a4`): picocli's `META-INF/versions/9/module-info.class`
  with other bytes: K (a) red ("DIFF picocli-...jar!META-INF/versions/9/module-info.class: bytes", "K: 1 differences"); the listing
  does not read the jar (no `achates/` entry; exit 0, no stop). Rows A9 and B11 (NOT CLAIMED): their costs read from the code, not
  run (K (d) is hours and the brief forbids it beside C1's deep run); the hit rule's red read is round 15's `Hit15 f31` record. Row
  C1 is wrong for K (c): F39. What the JVM reads to resolve and link that no row names: nothing found that changes which class a
  reference resolves to or which bytes are loaded in an install that passes A1 to A8 and B1 to B9.
- **The claim** (item 4) as stated: holds for the listing on every shape tried; conditional on the declaration (N78).
- **N71 to N74** as taken: N71 (`Pair16` through `refs17.py`: the other target's invoke and the second invoke refused, a binding to
  `Harness.run` a stop; P48 (f), reproduced), N72 (a limit on the rerun red: consistent with N69), N73 (the class path by the start
  script, K (b) as `kb17.sh`: the branch's own paths pass, a planted build file red; P48 (e)), N74 (the stops name the jar and the
  entry: seen in every stop line).

### Notes (not findings)

- **N75. A `Synthetic` attribute in place of `ACC_SYNTHETIC` (JVMS 4.7.8).** `tools/synth17.py` adds the attribute to round 16's
  `Bracket16.operation(Harness,String)`, flags `0x0008` untouched. The JVM says synthetic (`tools/Synth17.java`: modifiers `0x1008`,
  `isSynthetic` true). The listing reads the flags alone and allows the invoke (no `[synthetic]` on its line); the shape half, built
  on ASM, which folds the attribute into the flag, stops ("is a bridge or synthetic method"). Held by the shape half; the builder's
  listing should read the attribute too, or row B6 say "`ACC_SYNTHETIC`".
- **N76. A CLI jar with no manifest at all** (`probes17r.sh mf`): the listing (which checks a manifest only when there is one) and
  K (a) (which compares no `META-INF/` entry of the CLI jar) pass; the JVM loads. Harmless (no attribute to read); row A5's words
  admit it.
- **N77. A jar whose local file header names an entry differently from its central directory** (the local header of
  `EvidenceJudge.class` renamed, the central directory unchanged): the JVM loads the class by the central directory's name; K (a)
  (Java's `ZipFile`, the central directory) passes; the listing (python's `zipfile`, which checks the two agree) ends in a traceback,
  `zipfile.BadZipFile`, exit 1, not a stop's 2. Fails closed, but the form's exit codes name 0 and 2 only: the builder's self-test
  must treat every exit but 0 as a stop.
- **N78. The declaration is an input no row holds.** The bracketing declaration (`--bracketing`, `Shape17`'s file) and the declared
  nest list are the self-test's text, B's. The nest list is held (it must equal `main`'s compiled set, a stop). The bracketing list is
  held to itself (the shape half, the listing's "once, neither bridge nor synthetic, bound to one target") and not to `main`'s: a
  bracketing method B declares has its one invoke of a target allowed; what makes a declared but unbracketed call red is the hit
  rule at K (d), as for row B11. Worth a row; not a finding, since item 4's sentence is conditional on the declaration by its words.

### What did not break the form

The architect's 83 checks (every row's plant, the reviewer's three shapes, round 15's and 16's plants again); my round 16 shapes
through the new checks; the manifest and zip forms above (case variants of the manifest's name, continuation lines, the attribute in a
per-entry section, a signature file, a versioned entry without the attribute); a class under another entry's name; a nest member of a
hashed class outside the pattern; the `Synthetic` attribute (held by the shape half); the picocli versioned entry (held by K (a)).

**For the person.** Round 17 finds one thing, so the choice comes back to you. The interim rule holds until f2 merges. F39 gives a
wrong verdict of one check, K (c)'s keep half, with the shape round 16 found (F38): one comment in B's sources, which the repair
removed from the listing and K (a) but not from the keep half the form keeps "unchanged". In the acceptance the hit rule and K4's
walks carry the claim, as in rounds 14 to 16; what F39 takes is K (c)'s own claim since round 11.
- **F39** (the keep half's nest set from B's source text). *Cost:* K (c) passes changed keep code; today M is `EvidenceJudge`'s three
  methods, and one comment takes all of it. *Smaller change:* one sentence: the keep half reads its nest set as K (a) does (`main`'s
  compiled `ExtractionMemo`, equal to the declared list), and `KeepCode11.nests(Path)` goes.
- **Likely again?** Of this kind, yes, while each round's repair is written at the one place the round's finding named: round 17
  moved two of three readers of the same text. Three notes (N75, N77, N78) are of the same shape: a word the checks read in one of
  the two forms the specification gives it, an exit code the form does not name, an input no row holds.
- **Would the review of the built code find this more surely?** Yes: `KeepCode11` is the keep half's prototype, and the builder's
  step runs the three shapes of round 16 and this one against the built checks in minutes. **My recommendation, for the fourth
  time:** close the design with the sentence above, checked in the reviewer's step on the built code.
- *To decide:* close the design with the sentence, checked on the built code (recommended); or an eighteenth round limited to F39 and
  N75 to N78; or accept the form as written, knowing what F39 leaves unshown.

## Step 0, round 16 (reviewer, 2026-10-12): the identity rule and its table, the `/tmp` scan removed, the other helpers' additions, N68 to N70; the person's thirteenth

**The person's answer that allowed this round:** "16th round" (2026-10-12, about 14:27; decision "M5-mutdeep-f2, the person's answer
after round 15"), against both the reviewer's and the operator's recommendation to close the design on the built code. The round is
limited to decision "M5-mutdeep-f2, round 16's form": F34's repair by one identity rule and its table (item 2), F35's repair by removal
(item 3), the other helpers' stated additions (item 4) and N68 to N70 as taken (item 5). Nothing else of the form is in the round.

**What was read.** The two decisions, the plan's "round 16" marks; `docs/notes/m5-mutdeep-f2-r16/` (`README.md`, `probes16.sh`,
`probes16.out`, `refs16.py` and round 14's `refs14.py` it imports, `ident16.py`, `control16.py`, `Hit16.java`, `Plants16.java`,
`PlantsSub16.java`, `Gen16.java`), round 9's `KeyCode.java` (K (a)), round 11's `KeepCode11.java` (K (c)), round 14's `walk14.py`
and `Hit14.java`. The code: `ExtractionMemo` (`OWN_CLASSES` :73, `nestHash` :178-194: `getNestMembers()`, each member's bytes by
`getResourceAsStream` on the class path), `EvidenceJudge` (`final`; the constructor :87; `run` :348, `private`, an instance method),
`Harness` and `Diff` (`final`, no interface, both records' owners on the hashed side), `OpResult` and `MethodResult` (records: final),
the install's start script (`CLASSPATH` an explicit list of `lib/`'s jars, the CLI's first; `DEFAULT_JVM_OPTS` empty; `JAVA_OPTS` and
`ACHATES_OPTS` read from the environment), the CLI jar's manifest (`Manifest-Version` only), `scripts/gate.sh` :1138 (the self-test
step is there), round 10's K (b) (the trees differ only in `mutation/`, `frontend/cli/src`, `docs/`, `plan/`, `STATUS.md` and the
review set: the build files, so the start script and the manifests, are `main`'s), N47 and rows 32 and 72.

**Runs**, each in the foreground, one at a time, into private scratch beneath `build/`; no Gradle, no Lean build, no mutant run;
nothing left in `/tmp`, `/dev/shm` or `/dev/mqueue`. The host's 1-minute load was 1.9 to 3.6 (C1's deep run was ending).
- `probes16.sh`, every section in one invocation (31 s; the record 41 s): exit 0, 0 BAD, equal to its record line for line but the
  loads, the durations and the inode number of P46 (b)'s re-created entry (reused here as well).
- `tests/fixtures/review/M5-mutdeep-f2/probes16r.sh` (new; sections `r16 sub mr pair nest tmp`; helpers `tools/Sub16.java`,
  `tools/Drive16.java`, `tools/Check16.java`, `tools/Pair16.java`): each section alone, then every section in one invocation (59 s):
  exit 0, 0 BAD. Record: `expected/round16.txt`. Its attacks are below.

**The property.** F34: every place in the form that names a class, a method or a field names it by its binary name in the jar that
holds it, or by its owner's binary name, its name and its descriptor, so that the listing refuses every unbracketed reference from the
caller side and K (a) compares every class the key hashes (rows 77, 87 to 89). F35: with the scan gone, a store kept or read in `/tmp`
by a line of K1 to K5 or the pass is red by K4's walks or by the hit rule, nothing the scan carried alone is left to nothing, and the
inconclusive outcome has the one source item 3 (d) names (rows 62, 82, 83).

### Findings

Three, each a member of F34's class that the table's plants do not try. None gives a wrong verdict or keeps a wrong entry in the
acceptance: the hit rule (a read with no open bracket, a computed result never shown read) and K4's walks are red on each where a
line of K (d) runs it. What each loses is what the listing and K (a) add (item 4: detection in the self-test, seconds, and the call
sites no line runs), and in F37 K (a)'s and K (c)'s own claims. Each is closed by one sentence, given with it.

**F36. A method reference's class is where the JVM starts resolving, not the method's owner: a reference through a subclass of a
target's owner reaches the target, and the listing lists nothing of it.**
- *Where.* Rows 2 and 3 ("owner binary name, name and descriptor"; "triples (owner, name, descriptor)"), item 2 (a), `refs16.py`
  (`t not in R and t[:2] not in r_names: continue`). The form reads a `Methodref`'s class as the method's owner; the JVM resolves a
  `Methodref` (JVMS 5.4.3.3) through the named class, its superclasses and its superinterfaces, and a reference `Sub.m` reaches
  `Super.m`. Round 15's "Held" closed this with "the targets' classes final with no interface": that holds for `Harness` and `Diff`,
  whose bytes K (a) holds to `main`'s, flags included. `EvidenceJudge` is in the CLI's jar outside K (a)'s pattern, and K (c)
  compares M's instructions (`KeepCode11.text`: opcodes, operands, try blocks), not the class's or the method's access flags: nothing
  holds its `final` or `run`'s `private`.
- *Measured* (`probes16r.sh sub`). `tools/Sub16.java judge`: the install's `EvidenceJudge` with `ACC_FINAL` cleared and `run`'s
  `ACC_PRIVATE` cleared (two flags), and a generated `achates/cli/Judge16 extends EvidenceJudge` whose static `go` invokes
  `achates/cli/Judge16.run(<R's descriptor>)`, both in a copy of the CLI's jar. `refs16.py`'s own reader shows `go`'s one reference
  with class `Judge16`. `refs16.py` on the jar: exit 0, no line names `Judge16`, the counts the install's (3 allowed hashed, 7 refused
  caller). `KeyCode.java`: "the code that the keys hash is the same" (exit 0). `KeepCode11.java`: "keep code: the same" (exit 0;
  `EvidenceJudge.run` in M, same). The JVM (`tools/Drive16.java`): `Judge16`'s superclass `achates.cli.EvidenceJudge`, `final` false;
  `go` threw from `achates.cli.EvidenceJudge.run(EvidenceJudge.java:370)` under `Judge16.go`: the reference ran the target.
- *What it does.* The self-test's listing passes a caller-side reach of a target that no bracket holds and that it never saw, while
  row 77 says it refuses every unbracketed reference from the caller side. No wrong verdict in K (d): a line running it reads a result
  sub-store with no open bracket (red) and its result is not shown read. Who meets it first: nobody by accident (two flag changes in
  `EvidenceJudge`, the builder's own class); the acceptance's K (d) if a line runs such a path; the self-test never.
- *Class.* F34's: a method named by less than its identity. The form's construction closes it only where a target's owner is held
  `final` by K (a) (`Harness`, `Diff`); for the CLI jar's target it closes nothing. *The one sentence:* the listing resolves each
  reference as the JVM does (the named class, then its superclasses and superinterfaces, among the loaded classes) and judges it by
  what it resolves to; or, shorter, it stops unless each target's owner is `ACC_FINAL` with no superinterface, read from the class
  file, so that a reference's class can only be the owner.

**F37. A multi-release jar's versioned copy: the JVM and the key read `META-INF/versions/<n>/achates/cli/X.class`, K (a) compares
`achates/cli/X.class`, and the key moves while K (a) and K (c) say "the same".**
- *Where.* Rows 4, 5, 6, 88 and 89 ("a class is its binary name in the jar that holds it"; "an entry name twice in one jar is a
  stop"; "differs under K (a)"), `KeyCode.java` (`nestEntry.matcher(n).matches()` on the entry name), `KeepCode11.keepMethods`
  (`classes.put(c.name, c)`: the entry of a name the zip lists last wins). `ExtractionMemo.nestHash` reads each member's bytes by
  `getResourceAsStream`, which on a jar whose manifest says `Multi-Release: true` returns the versioned entry (JEP 238), as the class
  loader does.
- *Measured* (`probes16r.sh mr`). `tools/Sub16.java mr`: a copy of the CLI's jar, `Multi-Release: true`, with
  `META-INF/versions/9/achates/cli/GoldenIr.class` (a static field `r16` added) and `.../EvidenceJudge.class` (`run`'s string
  `"evidence-witness/2"`, the evidence key's `kind`, changed) written before the base entries, which are unchanged. `tools/Check16.java`
  on the install: `r16` absent, `GoldenIr` 29592 bytes, `EvidenceJudge` 32459, `nestHash(GoldenIr)` `ff610f42…`; on the planted jar:
  `r16` present, 29606 and 32437 bytes, `nestHash(GoldenIr)` `a80ec98e…`: the key moved. `KeyCode.java`: "the same" (exit 0).
  `KeepCode11.java`: "the same" (exit 0; it read the base `EvidenceJudge`; with the versioned entry listed last it would read that one
  and differ: the zip's order decides). `refs16.py`: exit 2 with three stops, "the binary name achates/cli/GoldenIr is held by
  cli-0.1.0.jar and cli-0.1.0.jar", the same for `EvidenceJudge`, and "the target achates/cli/EvidenceJudge.run has 2 methods of that
  name in its owner"; `ident16.py dup`: exit 1, the two names. The entry-name count (row 6's "entry twice") does not fire: each entry
  name is there once.
- *What it does.* K (a) passes on a hashed class whose bytes the key hashes differently (row 78's "K (a) holds the hashed side to
  `main`'s bytes" and row 88's "contains every class the key's nests hash" hold by name and not by bytes); K (c) passes on changed
  keep code when the zip lists the base entry last. The listing stops, so the self-test is red: by `refs16.load`'s `where`, keyed by
  `this_class`, which the form's words do not state (row 6 names the entry; item 2 (a) names the binary name "in the jar"). No wrong
  verdict in K (d): a moved key is a miss, computed, not shown read (red), and K4's walks differ. Who meets it first: the builder's
  self-test, if its duplicate-name stop is by `this_class` over every `.class` entry wherever it sits, as the prototype has it; nobody,
  if by entry name, as row 6 says; then K (d).
- *Class.* F34's: a class named by its entry name where the JVM names it by its versioned lookup. The form's construction closes the
  member in the prototype's stop and not in its words; K (a) and K (c) do not close it at all. *The one sentence:* K (a), K (c) and the
  listing identify a class file by its `this_class` over every `.class` entry of a jar, wherever it sits, and a jar with any
  `META-INF/versions/` entry or a `Multi-Release` manifest stops K (a).

**F38. The hashed side's set is read from B's source text: one comment moves a caller-side class to the hashed side of the listing
and of K (a)'s pattern, and the listing then allows its unbracketed references.**
- *Where.* Row 4 ("the simple names in `OWN_CLASSES` and in each `nestHash(X.class)`, read from B's checkout's CLI sources, N70"),
  `refs16.nests` and `KeyCode.nests` (a regular expression over every `.java` file under `frontend/cli/src/main/java`, comments
  included), N70 as taken (item 5). The key's set is what `ExtractionMemo` executes: `OWN_CLASSES` and the `nestHash` calls in its own
  code, a class K (a) holds to `main`'s bytes. The rule's set is what B's text says.
- *Measured* (`probes16r.sh nest`). A copy of the CLI's sources with one line appended to `MutationRows.java`:
  `// nestHash(ConformanceCommand.class)`. `refs16.py --nests <the copy>` on the install's own jars: `ConformanceCommand` in the nests
  line; its two references to R (the `invokedynamic` handles to `runOperation` and `runVectors`, refused on the install as the caller
  side) now "allowed (hashed: main's code, held by K (a))"; `harness` and `call` join R; nothing on the caller side references them
  (picocli makes the command by reflection), so the trick refuses nothing of its own: the counts go from 3 and 7 to 14 allowed and 5
  refused. `KeyCode.java` given that checkout, B the install itself: the nests line names `ConformanceCommand`, "the same" (exit 0):
  K (a) compares the class, finds it `main`'s, and passes.
- *What it does.* The self-test passes with `main`'s unbracketed call sites left in a class the key does not hash, while row 77 says
  the listing refuses every unbracketed reference from the caller side; K (a) passes, since the class is unchanged. No wrong verdict
  in K (d): every conformance line runs `ConformanceCommand.harness`, whose reads then have no open bracket (red). Who meets it first:
  nobody by accident (the text is a comment naming a class the key does not hash); K (d) at the first conformance line; the self-test
  never. A genuine new `nestHash(Y.class)` call in B's code is the other case and is safe: Y is B's, changed, and K (a) is red on it.
- *Class.* F34's: a set of classes named by text that the key does not execute. The form's construction (N70 as taken) does not close
  it. *The one sentence:* the nest set is read from what the key executes, `ExtractionMemo.class` in `main`'s install (the `ldc X.class`
  operands that feed `nestHash` and `OWN_CLASSES`'s `<clinit>`), or from `main`'s sources at the merge base, never from B's text.

### F35, by class

Closed. Each shape the scan was for is red or unjudged by K4's walks and the hit rule alone, as P46 measured and as my run of it
measured again: (a) a store beneath an unlistable new directory in `/tmp`, S_B empty, the walks red; (b) a leftover's entry re-created
at its path by a line of B (the inode reused here too), S_B empty, the walks red; (c) round 14's SIGKILL leftover present, K4's two
lines beside it equal and nothing judged, and a line of B reading its result from the leftover, S_B empty, the walks red; (d) `Hit16
elsewhere`, B's `runOperation` over a store in `/tmp` through its own `MemoCache`, the flag set, no record in its bracket, not shown
read, the upper empty. My own shape (`probes16r.sh tmp`): a line that keeps its store in S_B and a copy in `/tmp` as well: the walks
equal, a pass; the copy is a leak and no key moves, and the scan would have made it inconclusive, a cost and not a safety. Nothing the
scan carried alone is left to nothing (item 3 (b)'s table holds row by row). The inconclusive outcome's one source (item 3 (d)) is
consistent with N47 and rows 32 and 72 (T/held: a limit or crash anywhere but K5's plants is inconclusive, read from the rows), and it
takes the other reading from N69's, which is a choice and not an error (N72 below).

### The table and the helpers (items 4 and 6)

- Rows 62, 77, 82 and 83 restated as M on P45 and P46: 62, 82 and 83 hold (F35 above); 77 holds for the install and every plant of the
  table, and not for F36's and F38's shapes. Rows 80 and 81 (both M) removed; 87 to 90 new: 87 holds for the stops the table names and
  not for F36 (a name that resolves to a target through a subclass); 88 holds by name and not by bytes (F37); 89's "differs under
  K (a)" does not hold for F37's two entries of one name; 90 holds (P47 again). Counts: 87 − 2 + 4 = 89 rows, 40 − 2 + 4 = 42 M, 13 D,
  34 T, as item 6 says.
- Item 4: the listing's additions (1) and (2) are what F36 to F38 take from it for their shapes; the flag's setters' listing (row 7,
  by owner and name over every descriptor) holds, the setters' owners being records (final); the reflective sites' comparison and
  K0's route comparison stand as stated; the control-line check's identities (row 10) held against my reading (a single-dash form, a
  `--` word and a value word beginning `--` each fail, closed, by the same construction as the measured `=`-joined forms); the scan's
  removal leaves nothing to nothing (F35 above).

### Notes (not findings)

- **N71** (row 1, "one per target"; `probes16r.sh pair`). The listing binds no target to a bracketing method: `Pair16.operation`,
  named as bracketing, invokes `Diff.run` and `Harness.runOperation`, and `Pair16.twice` invokes its target twice; all four invokes
  are "allowed (a bracketing method's invoke of a target)". Not an identity confusion (round 15's rule, which I held, has the same
  words), so not pressed; the builder's list should name each bracketing method with its one target and refuse any other reference to
  R inside it, one line. The hit rule carries it where a line runs it.
- **N72** (item 3 (d) against N69). Round 15's N69 read a limit under load as red (fail closed); item 3 (d) reads it as inconclusive,
  from the line's own closing line before any comparison, with "a limit that recurs is the builder's and never a pass". That is
  consistent with N47 and rows 32 and 72 and is a coherent choice. What it leaves unstated is who makes the recurrence red: a check that
  exits 2 on every limit leaves a slow B inconclusive for ever and the reading to a person. The rerun should be told it is the second
  (a flag, or the first run's record), and a limit on it is red by the check. A sentence in the builder's list, not a finding (a T row).
- **N73** (K (b) and the class path). The identity "in the jar that holds it" presumes the class path is `lib/`'s jars. It is: the
  start script lists them, `DEFAULT_JVM_OPTS` is empty, the CLI jar's manifest has no `Class-Path`, and the build files that make
  them are outside the paths K (b) lets B change. `JAVA_OPTS` and `ACHATES_OPTS` are read from the environment: K (d)'s lines run
  under the check's environment (round 15, item 3 (b)), so a line's own additions are the hit rule's business, not the listing's.
- **N74** (the dup stop's wording). "held by cli-0.1.0.jar and cli-0.1.0.jar" is the stop F37 fires; the builder's message should
  name both entries.

### What did not break the form

The reviewer's round-15 plants and every plant of item 2 (c), run again through `probes16.sh`: each refused, each stop fired, K (a)
different on each planted jar, the seven nests' members all in K (a)'s set. The targets' owners on the hashed side (`Harness`, `Diff`)
cannot be subclassed or given an interface by B: K (a) holds their bytes. The result types' setters (row 7): both types are records.
The strings rule, the unreached constants, the `invokedynamic` handles: as round 15 held them. A jar without `achates/` entries is not
loaded by the listing, and K (a) hashes it whole (only in B). A class of the CLI's jar outside `achates/`: the caller side, refused. A
class-file entry whose name is not its `this_class`: the JVM refuses it under either name. The control-line check (P47 and my
reading). The scan's removal: F35 above. Nothing of C1 was touched; round 15's `gate` and `deep` listings were not run, as the brief
says.

**For the person.** Round 16 finds three things, so the choice comes back to you. The interim rule holds until f2 merges. None gives a
wrong verdict or keeps a wrong entry in the acceptance: the hit rule and K4's walks are red on each where a line of K (d) runs it. Each
is a member of F34's class that the table's plants did not try, and each takes from the listing exactly what item 4 keeps it for: the
self-test's early detection and the call sites no line runs. F37 also takes K (a)'s and K (c)'s own claims. Every section of the
architect's probes ran as recorded.
- **F36** (a method reference through a subclass of a target's owner; nothing holds `EvidenceJudge`'s `final` or `run`'s `private`).
  *Cost:* the self-test passes an unbracketed reach of a target it never lists; K (d) finds it red hours later, if a line runs it.
  *Smaller change:* one sentence: the listing resolves references as the JVM does, or stops unless each target's owner is `final` with
  no superinterface, read from the class file.
- **F37** (a multi-release copy: the key moves, K (a) and K (c) say "the same"; the listing stops by `this_class`, which the words do
  not say). *Cost:* K (a)'s claim fails on its own; the self-test is red only if built as the prototype is. *Smaller change:* one
  sentence: by `this_class` over every `.class` entry, and a stop on any versioned entry.
- **F38** (the nest set from B's source text: one comment moves a class to the hashed side). *Cost:* the self-test passes `main`'s
  unbracketed call sites in a class the key does not hash. *Smaller change:* one sentence: the nest set from `main`'s `ExtractionMemo`
  (its bytecode, or its sources at the merge base).
- **Likely again?** Yes, of this kind. The form's identities are the class-file format's names; the JVM's are the class actually
  loaded (its defining loader and lookup) and the method actually resolved. Each round's plants find the next member in the gap
  between the two. A rule stated at the JVM's identities (resolution; the entry the loader reads; the set the key executes) closes the
  gap; a table of format-level confusions does not, however long.
- **Would the review of the built code find these more surely?** Yes: all three are the builder's self-test and K (a) themselves, and
  a reviewer step plants the three shapes (`Sub16`, the multi-release jar, the comment) against the built code in minutes. **My
  recommendation, as in rounds 14 and 15:** close the design with the three sentences, checked in the reviewer's step on the built code.
- *To decide:* close the design with the three sentences, checked on the built code (recommended); or a seventeenth round limited to
  them; or accept the form as written, knowing what F36 to F38 leave unshown.

## Step 0, round 15 (reviewer, 2026-10-12): the bracketed calls' listing by rule, the rule for every check and the `/tmp` scan since the start, the measured costs, the re-marked rows; the person's twelfth

**The person's answer that allowed this round:** "15th round" (2026-10-12, about 11:41; decision "M5-mutdeep-f2, the person's answer
after round 14"), against round 14's recommendation to close the design on the built code. The round is limited to decision
"M5-mutdeep-f2, round 15's form": the three repairs (items 2 to 4), their probes (P40 to P44) and the re-marked rows (items 5 and 6).
This is the first session of the reviewer role on this task on its new model; rounds 12 to 14 were read first for what was attacked and
what held.

**What was read.** The two decisions, the plan's "round 15" marks; `docs/notes/m5-mutdeep-f2-r15/` (`README.md`, `probes15.sh`,
`probes15.out`, `refs15.py` and round 14's `refs14.py` it imports, `scan15.py`, `stand15.py`, `Plants15.java`, `Gen15.java`,
`Hit15.java`, `Costs15.java`, `Compile15.java`, `attack15.py`), round 14's `walk14.py` and `KeyCode.java` (K (a)'s rule). The code
the three repairs rest on: `MemoCache` (`entry`, `get`, `put`: a temporary file linked into place), `CompileCache` (`entry`, `restore`,
`store`: a directory renamed into place), `ExtractionMemo` (`read` :266-299, which deletes a damaged entry; `write` :304-326),
`Harness` (`run` :139-163, `runOperation` :169 and its class directory :229, `final`, no interface), `Diff` (`final`, no interface),
`EvidenceJudge` (`final`; `run` private), `scripts/memo.sh`, `scripts/gate.sh` (`memo_step`, `memo_record`, `cost_record`, `step_cost`,
`install_cli`), `scripts/gradle-env.sh`'s lock, `bin/achates` (`stale`, its lock), `/proc/self/mountinfo` (`/tmp` is the container's
overlay root; `/cache` an ext4 bind mount), the install's jar names (`cli-0.1.0.jar` and 37 others).

**Runs**, each in the foreground, one at a time, into private scratch beneath `build/`; no Gradle, no Lean build, no mutant run;
nothing left in `/tmp`, `/dev/shm` or `/dev/mqueue` (checked by `scan15.py since` at each run's end). The host carried C1's deep run:
1-minute load 5.5 to 10.7, this container at the lowest CPU priority.
- `probes15.sh`, one section per invocation: `refs` (65 s; the record 19 s), `tmp` (13 s; 7 s), `rows` (15 s; 12 s), `costs` (26 s;
  16 s), `before` (135 s; 123 s), `deep` (330 s; 202 s): each exit 0, 0 BAD, and each section equal to its record line for line but
  loads, durations and the closing lines (`probes15r.sh r15` compares them). **Not run:** the `gate` section (296 s on a quiet host;
  several times that here, past what one foreground command may hold, and no attack of mine touches K0's listings): its record was
  read instead (rows 2, 8, 12 and 86 rest on it as recorded).
- `tests/fixtures/review/M5-mutdeep-f2/probes15r.sh` (new; sections `r15 brackets scan tmp63`, helper `tools/Kill15.java`): exit 0,
  0 BAD. Record: `expected/round15.txt`. Its attacks are below.

**The property.** F31: on the caller side, every reference into the result code R is an invoke of a target inside a bracketing method,
and the listing that says so passes on the code f2 does not change. F32: no check's verdict depends on state that existed before it
started, unless it is what it measures, or on another process; the `/tmp` scan judges only what is new since the check started. F33:
every "not claimed" row's cost is what the code that reads what it leaves open does.

### Findings

Neither gives a wrong verdict or keeps a wrong entry, today or by any line that exists now. Each is a member of a class the round asked
for, measured, with a one-sentence change; the claims both rest on are carried by other checks (the hit rule's red read with no open
bracket; K4's whole walks; the pass's empty upper).

**F34. The listing's identity of a bracketing method is the class's simple name and the method's name: a class of that name in another
package, and an overload of that name, are allowed with no bracket.**
- *Where.* Item 2 (c): "on the caller side it is allowed only as an invoke instruction of a target in a bracketing method; the self-test
  names the bracketing methods once, by class and name". `refs15.py`: `"%s.%s" % (c.rsplit("/", 1)[-1], mname) in bracketing`: the
  class's last path segment, the method's name, no descriptor. Row 77 (M): "refuses every unbracketed reference from the caller side".
- *Measured* (`probes15r.sh brackets`): a CLI jar holding `achates/cli/Bracket15` with `operation(Harness, String)` (the bracketing
  method) and `operation(Harness)` (an overload with no bracket), `achates/cli/Bracket15$Inner.operation`, and
  `achates/cli/sub/Bracket15.operation` (another package, no bracket), listed with `--bracketing Bracket15.operation`: the overload and
  the other package's method are **allowed** ("a bracketing method's invoke of a target"); the nest member is refused.
- *What it does.* The self-test passes a caller-side invoke of a target that no bracket holds. No wrong verdict: that call's read of a
  result sub-store has no open bracket (red, round 14's item 2 (e); P40's `f31` case measures the mechanism), and its result's record
  has no bracket (not shown read). Who meets it first: nobody by accident for the other package; for an overload, the builder, if its
  bracketing method of `EvidenceJudge.run` grows a second shape (two of today's three call sites share one): the self-test would allow
  it, and the acceptance's K (d) (about 3 CPU hours) would be the first to see the red read, where the self-test (seconds) should have.
- *Class.* F31's, as the round names it: "a reference into result code from f2's caller side that it allows without a bracketing
  method's invoke of a target". The rule's words ("by class and name") are right; the prototype that row 77 rests on reads them as the
  simple name and no descriptor, and P40's plants (`BracketBad15`'s two methods are named as bracketing, in the bracketing class, with
  distinct names) do not reach either member. The construction closes the class once the identity is the binary name and the
  descriptor; as prototyped it closes only the member P40 planted.
- *The smaller change.* One sentence: a bracketing method is named by its class's binary name, its name and its descriptor.

**F35. The `/tmp` scan's "new" misses an entry beneath a new directory it cannot list, and an entry made again at a leftover's path,
which on this container's `/tmp` gets the leftover's inode back.**
- *Where.* Item 3 (c): "An entry in a store's exact layout whose path, device and inode are not in the start listing is new ... A
  leftover entry replaced at its path is a new inode, so new." `scan15.py new`: a directory `os.walk` cannot list is printed "unlisted
  (not judged)" and does not count (`return 2 if new else 0`); "new" is `before.get(rel) != (dev, ino, kind)`. Rows 80 and 81 (M).
- *Measured* (`probes15r.sh scan`):
  - (a) a new directory in `/tmp`, mode 000, holding `ab/<key>`, and one mode 311 holding `cd/<key>`: `scan new` exit 0, two
    "unlisted" lines, no entry named; the same directories made listable: exit 2, both entries named. A line of the check that kept
    a store there and closed its directory would pass the scan; the architect's own text names "an unreadable directory" only among
    the start listing's entries.
  - (b) `/tmp` here is the overlay root (`overlayfs`): an entry in a store's layout, in the start listing, removed and made again at
    its path gets the same inode by `unlink` and `create`, and by `ExtractionMemo`'s way (the damaged entry deleted in `read`, then
    `MemoCache.put`'s temporary file linked into place): `scan new` exit 0 both times. Only P41's way (written beside while the old one
    exists, then renamed over it) gives a new inode (exit 2). So item 3 (c)'s sentence holds for the replacement P41 made and not for
    a removal and a re-creation; `/cache` (S2) is a different filesystem, where nothing was measured.
- *What it does.* No wrong verdict, nothing wrongly kept: what the scan is for ("a store kept in `/tmp` by a line of K1 to K5 or the pass
  is never a pass", row 62) is carried by K4's walks (the result missing from B's store, or under another name), by the hit rule (a
  result not served by the layered store in its bracket is not shown read) and by the pass's empty upper; P41's case 5 measures the
  first. Who meets it first: nobody by accident. No line of the code makes a directory unreadable; a removal and a re-creation happen
  only in `ExtractionMemo.read`'s deletion of a damaged entry, in a store a line was given, and a line given a leftover store in `/tmp`
  is K4's case. Cost: the scan's inconclusive, which the form relies on for what another process writes beside a check, has two shapes
  it does not see; a check that should have been inconclusive passes.
- *Class.* F32's, as the round names it: "an entry new since the start that the scan misses". The construction (a listing at the start
  and the end by path, device and inode) closes the class on a filesystem that does not hand inodes back and for directories the scan
  can list; on this platform it closes the members P41 made. 
- *The smaller change.* Two sentences: a new entry the scan cannot list makes the check inconclusive; an entry is new unless its path,
  device, inode and a mark the user cannot set back (its `ctime`, or the SHA-256 of a layout entry's bytes taken at the start) are all in
  the start listing (a leftover whose times were set back then counts as new, which is inconclusive, never red: the rule's direction).

### The three repairs, by class

1. **F31, the listing by rule.** Closed by class as a rule, and as prototyped but for F34's identity. Checked on the real jars (P40
   again, the same 3 and 7, 3 and 6, 9 and 4, 3 and 4 and 0, 12 refused, `Sneak15` allowed by the listing and refused by K (a)) and
   against the reader: `refs14.py`'s operand lengths and the `wide`, `tableswitch` and `lookupswitch` cases agree with JVMS chapter 6;
   by JVMS 4.4 a method is named in a class file only by a `Methodref` or `InterfaceMethodref`, reached by an invoke instruction or a
   `MethodHandle` (from `ldc` or `BootstrapMethods`), and `refs15.py` also judges a `Methodref` no instruction reaches, so the listing
   is complete for references by the format. R's closure is as the rule says (hashed methods whose *code* references R; a hashed
   method's unreached constant or string is not code, as item 2 (b)'s words have it; today `Harness.run` and `lambda$run$1`). The
   hashed side's allowance rests on K (a): `refs15.py`'s sets (every jar not named `cli-`; the nest-hashed CLI classes by the same
   regular expressions over the CLI's sources) are the sets `KeyCode.java` compares. What the listing cannot see: `Harness`, `Diff` and
   `EvidenceJudge` are `final` and implement no interface, so for the four targets the only path without a reference of the format is
   reflection (a string that is not a name of R, or a name assembled at run time); outside every bracket it is red (P40's `f31`); inside
   another target's open bracket it is a read the store served to that call, and its result is shown read by its own bytes, matched
   once, which is the property. A string equal to `runOperation`, `runVectors` or `lambda$run$1` on the caller side is refused;
   `run` is not distinctive, as the rule says.
2. **F32, the rule and the scan.** The rule (item 3 (a)) and the construction (item 3 (b)) hold for every check of the table: P42 again,
   each verdict line the same under the four conditions, and the same under this host's load as on the architect's quiet host (every
   section's record line for line). The scan has F35's two holes. The table's K (a) row reads one thing more than it says (N70). The
   rule's letter against the suites' limits: N69.
3. **F33, the costs.** Every sentence of rows 5, 38, 40, 52, 57 to 61, 63 and 76 measured again as recorded and read against the code:
   `MemoCache.get` throws on an unreadable entry and `put` keeps the first; `ExtractionMemo.read` turns the error into a miss and
   `write` keeps nothing on a failed `put`; `CompileCache.restore` throws, `store` does nothing where an entry exists; `memo_step` tests
   `-f` (a mode-000 record is a hit) and `memo_record`'s `&&` chain ends silently at a directory it cannot write; `step_cost` falls to
   30 with bash's message; `install_cli`'s `-mtime +14` line and `gradle-env.sh`'s `-mtime +30` and `-nt` lines as the rows say; the
   three lockers are the only ones (`flock` in `bin/achates`, `deep-verdict.sh`, `gradle-env.sh`; no `FileChannel` lock in the main
   code), none on an entry of S2, and the launcher's is not taken under `ACHATES_NO_REBUILD=1`. Row 63's sentence is for lines that
   completed (N68).

### The re-marked rows (items 5 and 6)

- *Rows that do not hold as marked:* 77 (M; F34: the prototype allows two unbracketed caller-side invokes); 80 and 81 (M; F35: an
  entry the scan misses is neither judged nor inconclusive). Item 3 (c)'s inode sentence (F35 (b)).
- *Rows checked and holding:* 78 (`Sneak15` against K (a)); 79 (P40's `f31`; and the targets' classes are final with no interface);
  82 (P41's case 5); 83 (P42 again, under load too); 85 (N66's case, both orders); 86 (by the record: the gate listing twice, the
  same masked); 44 as restated (each outcome by a plant: `main`'s keep rules keep the failing conformance result, the throwing and the
  "could not run" witness, and nothing at a limit, crashed or in error); 28, 33, 36, 51, 65, 69 (P44 again); 11 (the deep listing
  twice: only the near-miss suite's line differs with the date); 2, 8 and 12 by the record. 47b and 84 are rightly T/fc (the builder's
  records against MC7's line; the helper's refusal of a scratch beneath `/tmp` or S2), not prototyped here either.
- *Counts:* 87 rows, 40 M, 13 D, 34 T, as stated (round 14's 76, 31, 13, 32, plus 47b and 84 as T/fc and 77 to 83, 85 and 86 as M).

### Notes (not findings)

- **N68** (row 63). `Harness.runOperation` computing (a miss of the ground-truth key) makes its class directory with
  `Files.createTempDirectory("achates-conformance-<op>-")`, in `java.io.tmpdir`, `/tmp` whatever `TMPDIR` says (`Harness.java:229`),
  and removes it in a `finally`. A JVM ended by SIGTERM while it exists, as the gate's `timeout` ends a step, leaves it (measured,
  `probes15r.sh tmp63`: the directory stays, empty at that instant; its class files once written). `Adapter.java:157`
  (`achates-adapt-`) and the deep judge (`deep-judge-`) have the same shape. Not a store's layout, so the scan says nothing of it;
  nothing reads it later (the names are random), so the row's conclusion ("changes nothing a line computes") holds; its sentence
  "leave one thing in `/tmp`" is for lines that completed. Cost: disk.
- **N69** (item 3 (a) and the limits). Under host load 5.5 to 10.7 no probe's verdict changed (every section equal to its record, at
  1.1 to 3.4 times its duration), so the operator's question is answered: nothing measured here depends on the load. But K (d)'s lines
  carry the suites' per-call limits and the steps' wall-clock limits, and a line that a loaded host ends at a limit is red (K5's "not
  kept", K4's walks differ, the pass's result not shown read), never inconclusive, though the rule's letter ("what a check cannot
  attribute to itself makes it inconclusive") would make it so. The design is right and the letter over-broad: a limit from load and a
  limit from B's own slowness cannot be told apart, so red (fail closed) is the only sound reading; the cost is a rerun, and C1's plan
  runs K (d) beside nothing heavy. Not pressed as a finding.
- **N70** (item 3 (f), the K (a) row). `KeyCode.java` reads B's checkout's CLI sources for the nest rule (its third argument), as
  `refs15.py --nests` does, beside the two installs: the row's "nothing else read" should name it. It is the measured tree.

### What did not break the form

- **The listing** (P40 again, and my reading of the reader against the format and of R's closure against its words, above). A plant
  whose bracketing class and method are both as named, in a nest member: refused.
- **The rule for every check** (P42 again, under load; the same verdict lines with the four conditions). The checks' own places are
  new (`mktemp -d` beneath the parent; `HOME` and `TMPDIR` beneath it), the K0 copy's git has `gc.auto=0` and `maintenance.auto=false`,
  `date` is a stand-in in the listings, and nothing of a check waits on the launcher's lock (`ACHATES_NO_REBUILD=1`).
- **The scan** for what P41 made: a leftover's times set back (not new), a store kept by a line (inconclusive, named), a replacement
  P41's way (new), a writer of a store's layout beside the check (inconclusive), one of plain files (clean).
- **The costs** (P43 again), the deep listing's two dates (P44), the domain's rows 36, 51 and 65 (P44 again).

**For the person.** Round 15 finds two things, so the choice comes back to you. The interim rule holds until f2 merges. Neither gives
a wrong verdict or keeps a wrong entry, today or by any line that exists now; the hit rule, K4's walks and the empty upper carry what
both touch. Every section of the architect's probes ran as recorded under a heavy host load (the long `gate` section read from its
record).
- **F34** (the listing's identity of a bracketing method is the simple name and the method's name; an overload and a same-named class
  in another package are allowed unbracketed). Class: F31's, the rule's prototype. *Cost:* the self-test allows what the acceptance's
  K (d) would find red three CPU hours later. *Smaller change:* one sentence: by binary name, name and descriptor.
- **F35** (the `/tmp` scan's "new" misses an entry beneath a new directory it cannot list, and a re-creation at a leftover's path, which
  gets its inode back on this `/tmp`). Class: F32's, the scan's construction. *Cost:* a check that should have been inconclusive
  passes; the claim behind the scan is K4's and the hit rule's. *Smaller change:* two sentences (an unlistable new entry is
  inconclusive; "new" also by a mark the user cannot set back, or by the entry's bytes).
- **Likely again?** Yes, of this kind: both are a prototype's reading of a right sentence ("by class and name"; "a new inode"), found
  by planting the shapes the architect's plants did not. Nothing this round touched the hit rule, the domain, the walks or K (d)'s
  lines, which held again.
- **What a sixteenth round would have to close:** the two sentences, each prototyped and attacked with the shapes above (an overload, a
  same-named class, a nest member; an unlistable directory, a re-creation on `/tmp`'s filesystem and on S2's), and nothing else.
- **Would the review of the built code find these more surely?** Yes, both: F34 is the builder's self-test itself, and a reviewer
  step plants the three shapes against it in minutes; F35 is the builder's scan, planted the same way. Both fail open only toward a
  check that other checks carry, never toward a wrong verdict. **My recommendation stands:** close the design with the two sentences,
  checked in the reviewer's step on the built code, rather than a sixteenth round on the form.
- **What the builder could build meanwhile, if you allow it:** everything of round 14's item 11 as round 15's item 9 amends it; the
  two sentences are one-line choices inside the listing and the scan, so nothing need wait for them. Nothing runs beside C1's deep run.
- *To decide:* close the design with the two sentences, checked on the built code (recommended); or a sixteenth round limited to them;
  or accept the form as written, knowing what F34 and F35 leave unshown.


## Step 0, round 14 (reviewer, 2026-10-12): the brackets, the domain's rows, the layout and time audit, the stores, the listings and the table; the person's eleventh

**The person's answer that allowed this round:** "14th round" (2026-10-12, about 09:58; decision "M5-mutdeep-f2, the person's answer
after round 13"). The round is limited to decision "M5-mutdeep-f2, round 14's form", its probes (P34 to P39, N62) and its table (item 9).

**What was read.** The two decisions, the plan's "round 14" marks; `docs/notes/m5-mutdeep-f2-r14/` (`probes14.sh`, `Hit14.java`,
`Rec14Store.java`, `confine14.py`, `attack14.py`, `walk14.py`, `Layout14.java`, `refs14.py`, `Handles14.java`, `Gen14.java`). To test the
form on the real code paths: `Harness` (`run`, `runOperation`, `compute`, `runVectors`, `buildRunner`), `OpResult`, `Diff` (`run`,
`runUnit`, `runMethod`), `MethodResult`, `EvidenceJudge` (`run`, `monitor`, `witness`, `read`, `write`), `MonitorRun.run`,
`EvidenceCommand`, `DiffCommand`, `ConformanceCommand`, `DiffUnits`, `ExtractionMemo` (`read`, `write`), `CompileCache`, `MemoCache`,
`JvmRunner`'s keep, every thread and pool the main code makes; `scripts/gate.sh` (`tier_t0`, `install_cli`, `fixture_steps`, the review
kinds), `scripts/memo.sh`, `scripts/gradle-env.sh`, `scripts/gen-step.sh`, `bin/achates`; `mutation/RunCatalog.java` (its scratch);
`/proc/self/mountinfo`, `/proc/net/unix`.

**Runs**, each in the foreground, one at a time, into private stores; no Gradle, no Lean build, no mutant run:
- `probes14.sh`, every section: exit 0, 0 BAD, 104 s at load 0.8 to 1.4; its output equals `probes14.out` but for loads, durations, the
  loose-object count of `git archive HEAD` (HEAD has moved by the form's own commit) and the domain's read-grant count. Record:
  `tests/fixtures/review/M5-mutdeep-f2/expected/step0-r14-probes14.txt`.
- `probes14r.sh` (new), every section (`r14 refs tmp rows notes`): exit 0, 0 BAD, 112 s at load 0.9 to 2.5; it runs `probes14.sh` again
  and compares it with its record. Record: `expected/round14.txt`. Nothing is left in `/tmp`, `/dev/shm`, `/dev/mqueue` or SysV IPC.

**The property.** A result is shown read only when the store served its own bytes to its own call. K (d) and the pass write file contents
and directory entries only beneath their grants, and K (d) reads no byte of S2. No check's verdict depends on another process or on time.
Every mechanism the form names is built as a prototype and attacked; every "not claimed" row states its true cost.

### Findings

None of the three gives a wrong verdict or keeps a wrong entry, today or by any line that exists now. F31 and F32 make a check of the form
stop on correct input; F33 is a cost sentence that does not hold.

**F31. Item 6 (b)'s listing of the bracketed calls was not built, and as written it is red on `main`'s hashed conformance jar.**
- *Where.* Item 6 (b): the self-test's listings "over every jar of the install that holds `achates` classes"; "the bracketed calls (item 2
  (a): `Harness.runOperation`, `Harness.runVectors`, `Diff.run`, `EvidenceJudge.run`): by an invoke instruction only, in the CLI's
  bracketing methods only"; "every other path to a target ... is red". Item 1: every mechanism of the form is built as its smallest
  prototype and attacked. Item 11: "the self-test's listings by `refs14.py`'s rule (item 6 (b))".
- *Measured* (`probes14r.sh`, `refs`). `refs14.py`'s targets and P39's rule name only `EvidenceJudge.run` of the four, so P39 never ran
  this listing. Made with `refs14.py`'s own reader, its targets widened to the four, over the install's 20 jars: 9 references. The rule
  refuses 4: `ConformanceCommand`'s two method handles (which the decision names, and the builder's bracket replaces), and two in the
  conformance jar: `Harness.run`'s lambda (`lambda$run$1`, an `invokevirtual runOperation`) and its method reference (`this::runVectors`,
  an indy argument handle). `Harness`'s own bytes are in every conformance key (`harnessCode = Hashes.code(Harness.class, …)`), so f2
  cannot remove them.
- *What it does.* No wrong verdict, nothing wrongly kept. The self-test that item 6 (b) specifies cannot pass on `main`'s code: the builder
  stops at its first run, or changes the rule. The hit rule does not rest on this listing: a call outside every bracket reads below with
  no open bracket (red, item 2 (e)), and its result's record has no bracket (not shown read). `Harness.run` has no caller in the CLI
  today.
- *Class.* Two: a mechanism of the form that the round's own rule says is prototyped and is not (P39's rule covers the flag's setters and
  constructors, and one of the four bracketed targets); and a check red on its own correct input (F28's, F14's, F16's, F21's). The table
  has no row for this listing; rows 46 and 47 cite P39 as a "first check" for the flag and the witness only. The construction does not
  close the class: whether a listing was built is checked by nothing but its probe's targets.
- *The smaller change.* One sentence: the bracketed-call rule reads the CLI's jar; in a hashed jar a reference to a bracketed target is
  allowed only inside that jar's own code, and any reference from the CLI to a hashed method that holds one (today `Harness.run`) is red.
  P39 widened to the four targets.

**F32. Row 62's scan of `/tmp` is red after any earlier run that left a store there, whatever the check under it did.**
- *Where.* Row 62 (M): "A store kept in `/tmp` by K1 to K5 or the pass | the exact layout scan, over `/tmp` after each check". Item 4
  (b): "no check's verdict may depend on a background process or on time", and its audit table. The plan's round-14 pass line: "the upper
  walked empty and /tmp scanned for a store's exact layout".
- *Measured* (`probes14r.sh`, `tmp`). `/tmp` scanned clean. The architect's own `probes14.sh hit`, ended by SIGKILL once its first store
  entry exists (as a run ended at a limit is), leaves its scratch in `/tmp`: no trap runs. The scan of `/tmp` is then red (exit 1, an entry
  `r14-probes.<x>/hit/c-lower/conformance/71/71<62 hex>`), though no check made it. Removed, clean again. `RunCatalog` makes its scratch
  (the mutants' stores, `<owner>/store`, in `MemoCache`'s layout) in `java.io.tmpdir`, `/tmp` whatever `TMPDIR` says, and removes it only in
  its `finally` block: so does every `mutate` line ended by a signal, and the acceptance runs the pass before each `mutate` line.
- *What it does.* No wrong verdict, nothing wrongly kept: the scan only stops K (d) or the pass. A `mutate` line, a Gradle test or a probe
  ended without its cleanup makes every later pass and K (d) check red until someone removes its scratch; a process beside the check (none
  in K (d)'s foreground today) does the same while it runs.
- *Class.* F28's: a check's verdict on another process and on how earlier runs ended. Item 4 (b)'s audit is a typed list of dependences
  (gc, Gradle, the launcher, file times, order, a date, limits, Lake, pipelines); `/tmp`'s other writers are not in it. The construction
  closes the members listed, not the class.
- *The smaller change.* One sentence: the scan compares `/tmp`'s store-layout entries after each check with those before it, and only a
  new one is the check's. An audit row for `/tmp`'s other writers.

**F33. Row 57's cost does not hold: an extraction entry that cannot be read is a silent miss for ever, and the gate reads S2's times.**
- *Where.* Row 57 (T/nc): "S2's entries' mode, owner, times and extended attributes under K (d) and the pass | ... Cost: a mode that
  forbids reading makes other runs' reads of that entry fail, an error; times and attributes: nothing reads them (P36: the walks ignore
  times). First check: S2's path in no argument or environment value". Item 3 (c): "the cost at most is another run's error or a stop".
- *Measured* (`probes14r.sh`, `rows`, `tools/Rows14.java` in a private store):
  - an extraction entry kept by `ExtractionMemo.write`, then made mode 000 (what a process of the domain may do beneath S2 at ABI 6):
    `ExtractionMemo.read` returns a miss, no error (it catches the read's `UncheckedIOException`). The run makes it again and keeps it, and
    `MemoCache.put` keeps the first entry. The next run misses again; the entry stays, mode 000. `ExtractionMemo` removes only an entry it
    could read and not parse;
  - a differential result's entry made mode 000: `MemoCache.get` throws (`UncheckedIOException`), an error, as the row says;
  - the gate's `install_cli` (`gate.sh:652`) removes the store's install records older than 14 days by their mtime: of two records of one
    age, the one whose mtime was set back (no right for it at ABI 6) is removed by the gate's own line.
- *What it does.* No wrong verdict, and no byte of an entry that stays changes. An extraction entry made unreadable makes every later run of
  every worktree on S2, C1's deep run among them, extract that unit again, silently, until someone fixes the mode by hand. An install record
  whose time is set back is removed by the next gate, and the gate copies the install again. And the row's first check cannot hold for the
  pass, whose lower layer is S2 by design (`ACHATES_CACHE_BELOW`).
- *Class.* A "not claimed" row whose cost was typed by reading, not measured against the readers of what it leaves open (round 13's K5
  counts were the same kind). The construction does not close it: the T/nc rows carry no probe of their costs.
- *The smaller change.* Row 57's cost as measured: results an error; an extraction entry a silent recomputation in every run; an install
  record removed by the next gate; for the pass, the first check replaced by "the layered store writes no attribute below (P23)".

### The three places the operator named

1. **The brackets on the real paths.** Every call into code that returns results: `ConformanceCommand` → `Harness.runOperation` and
   `runVectors` on the CLI's pool (threads made by the submitting thread outside every bracket, so none inherits a bracket); `DiffCommand`
   and `EvidenceCommand` → `Diff.run`, one bracket for every unit of the run, whose own pool is made inside the call (inherited, as P34
   measures); `EvidenceJudge.monitor` and `witness` → `run`, on the command's thread. `Harness.run` is the one other entry, with no caller
   (F31). No other main-code thread reads `conformance/`, `diff/` or `evidence/`: `BatchProcess`'s three I/O threads, the worker's reader,
   `MonitorRun`'s witness thread (made inside the witness call; a witness that did not finish keeps it after the call, and it reads no
   store), the fixture, extraction and emitter threads, and `DiffUnits`'s builder pool (before `Diff.run`, `compile/` and `extract/`
   only). No result is returned through a cache layer: `EvidenceCommand`'s map holds the bracket's own results, and nothing else keeps
   results in memory. No result is built from two reads of result entries: a computed operation reads its JVM side (first line a number),
   a computed method reads JVM runs at the root, a witness call reads one entry. The generator's route keeps at the root, `compile/` and
   `extract/`, which the hit rule does not judge; a moved key there is K2's and K4's walks' and the pass's upper. Item 2 (f)'s reason is
   not so for two kinds (N66), and the rule holds without it.
2. **The "not claimed" rows.** Row 57: F33. Row 58 (stat): as stated. Row 59 (locks) costs a stall at most; S2's entries cannot be
   opened. Row 60: one listener in this container (N65). Row 61 (IPC) leaves objects
   that nothing in the code reads. Row 63 (`/tmp`) stays a reading. None of them, alone or together, changes a byte of an S2 entry or gives
   a wrong verdict: an unreadable result entry is an error (never a verdict, MC7), an unreadable extraction entry is recomputed to the same
   bytes, a removed install record is copied again, and a time or attribute changes no key. Rows 58, 59 and 61 cost at most a stall or a
   rerun; row 57 costs a recomputation in every run (extraction) or one copy (an install record).
3. **The time audit.** F32. Held: K4's named time lines cover every kept entry that carries a time (`jvm-run/4`, witness runs, generated
   sets and near-miss counts carry none; N66); `gen-step.sh`'s date seed is row 11's; `gradle-env.sh`'s and `install_cli`'s `-mtime`
   removals are in no line of K (d) (no Gradle; `install_cli` is a step's command, stubbed in K0); `review_kind`'s `grep -q` reads a
   file, not a pipe; `walk14.py` lists kinds, paths and bytes only, sorted.

### The table (item 9)

- **Counts:** 76 rows, 31 M, 13 D, 32 T (6 T/fc, 12 T/held, 11 T/nc, 3 T), as stated.
- **Rows whose kind or reason does not hold:** 62 (M; F32); 57 (T/nc; F33). Row 60's cost names no listener; one is present (N65).
- **Claims that are not rows:** item 6 (b)'s listing of the bracketed calls (F31); item 2 (f)'s reason that a computed result's bytes are
  new (N66). Rows 46 to 48 do not rest on either.
- **M rows checked by their probes and attacks:** P34 to P39 as recorded (above). The attacks I added on the real paths (the three places
  above) did not break rows 43, 46 to 48 or 66.

### N62 to N64, as taken

- **N62:** P30 at the merge base `dd54dd5c`, its record line for line (`probes14.sh p30`).
- **N63:** the route comparison by item 5 (c)'s rule; P37's real t0 rows are K0's, a planted row found; the name with two commands fails
  closed either way.
- **N64:** TCP refused in the domain (P38).

### Notes (not findings)

- **N65** (row 60). One pathname UNIX socket listens in this container: the agent session's own, `/tmp/cc-socks/<n>.sock` (directory 0700,
  the same user), counted from `/proc/net/unix`; I did not connect to it. Row 60's cost ("no such listener takes work in the agent image
  today") should name it, and whether it takes work from a process of the same user is the architect's to state.
- **N66** (item 2 (f)). "Every result's serialization ... carries its own wall times from the run that computed it" is not so for two
  kinds: every `NOT_MODELED` differential result serializes to the same bytes (millis `0 0`, `Diff`'s one note; measured for two methods of
  two units), and a witness run's bytes (`EvidenceJudge.write`) hold no time at all. So in a `Diff.run` bracket with several not-modeled
  methods, a read does carry a computed result's bytes. The rule still holds by item 2 (d)'s "each read matches one result at most":
  today no bracket holds a read of a result sub-store that its call does not return as a result, but conformance's JVM sides (first line a
  number). The builder's self-test should plant that case (one not-modeled method read and one computed, its flag forced: red).
- **N67** (the gate memo's layout). `memo_record` leaves `<key>.<pid>` beside its entry when its shell ends between `ln` and `rm`; S2 holds
  such pairs today. In a K0 store that would be red (`walk14.py gate-memo`), fail closed; K0's shells are not ended so.

### What did not break the form

- **The hit rule.** P34 again, as recorded: read, computed and no key in each suite; F26's case refused; two brackets at once; a read
  outside every bracket and a thread after its bracket closed both red; `Diff`'s pool thread inherits. On the real paths, above.
- **The domain** for what Landlock confines: P38 again, as recorded (38 attempts). `/cache` is one mount, so S2 has no second path;
  the hard-linked files a one-minute search of S2 found are the gate memo's own pairs, within S2 (N67).
- **The exact layout** (P36): a git copy clean before and after gc; planted entries found. `MemoCache`, `CompileCache` and the gate memo
  keep 64-hex keys; `GenRun`, `ExtractionMemo` and near-miss go through `MemoCache`.
- **One store per listing and the route comparison** (P37), the store's functions by `declare -f`; K5d (P35); the listings by every
  reference form (P39), for the targets it has.

**For the person.** Round 14 finds three things, so the choice comes back to you. The interim rule holds until f2 merges. None of the three
gives a wrong verdict or keeps a wrong entry, today or by any line that exists now; the hit rule, which carries the acceptance, held on the
real code paths.
- **F31** (the self-test's listing of the bracketed calls was not built, and is red on `main`'s hashed `Harness.run`). Class: a mechanism
  not prototyped, and a check red on its own input. *Cost:* a stop at the builder's first self-test. *Smaller change:* one sentence (the
  rule reads the CLI's jar; a CLI reference to a hashed method that holds one is red).
- **F32** (the `/tmp` scan is red after any earlier run that left a store there). Class: F28's. *Cost:* a stop after a `mutate` line or
  probe ended by a signal. *Smaller change:* one sentence (only entries new since before the check count).
- **F33** (row 57's cost: an unreadable extraction entry is a silent miss for ever; the gate removes S2's install records by mtime).
  Class: a "not claimed" cost typed, not measured. *Cost:* none to a verdict; a recomputation in every run, or one install copy, if a
  domain process changed S2's modes or times, which no line does today. *Smaller change:* the row's sentence as measured.
- **Likely again?** Less than before. Every member this round is a fail-closed stop or a cost sentence; none sits in the hit rule, the
  domain's confinement or the walks. But the form is still a text whose completeness is a reading, so a fifteenth round on it would
  likely find more of the same kind.
- **What a fifteenth round would have to close:** the three sentences, and by class: every listing the self-test names prototyped over the
  real jars; every check of the audit judged against its own baseline, not the machine's; every "not claimed" cost measured against the
  code that reads what it leaves open.
- **Would the review of the built code find these more surely?** Yes, for F31 and F32: the builder's own self-test fails on its first run
  (F31), and the first acceptance after a run ended by a signal stops (F32). Both fail closed, so building first costs a stop, never a
  wrong verdict or a wrong entry. F33 is a sentence that no check rests on. My recommendation: close the design with the three sentences,
  checked in the reviewer's step on the built code (with N65 to N67 there), rather than a fifteenth round on the form.
- **What the builder could build meanwhile, if you allow it** (you asked it to wait for a round that finds nothing): everything of the
  decision's item 11 but the two pieces F31 and F32 touch. That is round 11's four pieces; the hit rule (brackets, the layered store's
  records, each result's record, the pass's rule); the domain's helper as `confine14.py`; the walker's exact layout; K0's store per
  listing, `gc.auto=0`, `ACHATES_NO_REBUILD=1`, a new `HOME` and `TMPDIR` per run; the flag's listing and the reflective sites; K5d. These
  wait: the bracketed-call listing (F31) and the `/tmp` scan (F32). Nothing runs beside C1's deep run.
- *To decide:* close the design with the three smaller changes, checked on the built code; or a fifteenth round limited to them; or accept
  the form as written, knowing what F31 to F33 leave unshown.

## Step 0, round 13 (reviewer, 2026-10-12): the hit rule, the root walk, the domain and the table of claims; the person's tenth

**The person's answer that allowed this round:** "for 1-4 all with default or recommendation" (2026-10-12, about 08:25; decision
"M5-mutdeep-f2, the person's answer after round 12"). The round is limited to decision "M5-mutdeep-f2, round 13's form", items 1 to 6, its
table (item 7), N58 to N61 as taken, and round 12's K5 counts against `main`'s code.

**What was read.** The two decisions, the plan's "round 13" marks and `plan/C1.md`'s amendment; `docs/notes/m5-mutdeep-f2-r13/`
(`probes13.sh`, `confine13.py`, `walk13.py`, `Tmp13.java`). To test the form's claims: `Harness` (`runOperation`, `compute`,
`runVectors`), `OpResult`, `Diff` (`runMethod`, `compute`), `MethodResult`, `Sides.Real`, `JvmRunner.run`, `EvidenceJudge` (`run`,
`read`, `write`, `monitor`, `witness`, its store), `LayeredStore`, `CommandStore`, `MemoCache`, `CompileCache`, `ConformanceCommand`'s
store and pool, the three closing lines (`MutationRows.close` and its callers); `scripts/gate.sh` (`step`, `memo_prepare`, `memo_step`,
`bg_begin`, `add_row`, `record`, `fixture_steps`, the three tiers, `review_begin`), `scripts/memo.sh`, `scripts/review-loaded.sh`,
`scripts/gradle-env.sh`, `bin/achates`; round 10's K1 to K4, round 11's K5 and round 12's items 1 to 3, against the table.

**Runs**, each in the foreground, one at a time, into private stores; no Gradle, no Lean build:
- `probes13.sh` (P31 to P33): exit 0, 0 BAD, 12 s at load 0.9; its output equals `probes13.out` but for load and times.
- P27 to P30 as round 11's README gives them (`probes11r.sh`): P27, P28 and P29 line for line, P29 into a private store that stays empty.
  P30 as given now stops at its pair (1): `main`'s CLI sources no longer compile against this branch's install (N62). With `main` read
  as the merge base `dd54dd5c`, P30 is its record line for line.
- `probes13r.sh` (new), every section: exit 0, 0 BAD, 58 s at load 2.5 to 2.8. Record:
  `tests/fixtures/review/M5-mutdeep-f2/expected/round13.txt`.

**The property.** A control result is counted read only when the store served that result to it. Each check judges its stores whole, by
an exact pattern. K (d) writes only its scratch (and `/tmp`) and never reads S2. Every claim of round 12's items 1 to 3 and of K0 to K5 is
a row of the table, and each row's kind is what its mechanism gives.

### Findings

None of the five gives a wrong verdict or keeps a wrong entry itself, today or by any line that exists now. F26 and F30 weaken the two
checks that item 2 puts on f2's own records and code. F27 makes a "by construction" claim false. F28 and F29 make K (d) stop, or misread
its own listing (and so check fewer lines).

**F26. Item 2 (d)'s served counts agree with a record that says read for a computed operation. `conformance/` also holds each operation's
JVM side, and a computed operation reads exactly that one entry from below.**
- *Where.* Item 2 (d): "Per line, the layered store counts the reads that it served from below in each result sub-store. These counts must
  equal the records that say read: `conformance/`: the operations' and the vectors' results". Table rows 48 (M) and 49 (T, "fails closed
  (a wrong row makes the counts differ, a red)").
- *The second kind in `conformance/`.* `Harness` keeps the JVM side under its own key, `ground-truth/1`, in the same store as the
  operation's result (`ConformanceCommand.java:184` gives `Harness` the store's `conformance/`; `Harness.java:223`, `:265`). It looks the
  JVM side up only when the operation itself is not read: on a miss, or when the operation's key cannot be computed (F24's case).
- *Measured* (`probes13r.sh`, `counts`). One operation (`iadd`, smoke) kept into a private lower: `conformance/` holds two entries, the
  result and the JVM side. An inotify watcher counts the files of the lower's `conformance/` that each run opens (what the layered store
  serves from below):
  - as is, above that lower: one, the operation's result. The row is `(memoized)`, the upper stays empty, exit 0;
  - with the runtime's key not computable (round 12's unreadable directory under `lean/AchatesExec/`): one again, the JVM side. The model
    rows are computed (no `(memoized)`), the upper stays empty, exit 0, every count zero.

  So the served count is 1 whether the operation was read or computed. A record that says read for the computed operation (a stale or
  copied flag in f2's writer: "a record of f2's made from something else") equals the served count, and the walk of the upper is empty,
  because nothing is kept. Every condition of the pass holds.
- *What it does.* No wrong verdict, nothing wrongly kept. The hit rule's flag itself is sound (held, below). The counts are the one check
  that f2's record writer copies the flag, and in `conformance/` they cannot see that error. Its cost is F24's: a computed operation
  passes the acceptance and is computed again in every run. `diff/` and `evidence/` hold one kind each today (`Diff`'s results only;
  `EvidenceJudge`'s witness runs only), so their counts are exact.
- *Class.* F24's: a reading that rests on a typed list, here what a sub-store holds. Row 49 types it, and its reason does not hold. A second
  kind in a counted sub-store does not make the counts differ when it matters: it makes them agree. The table records the row but does not
  close the class. Round 10's own K4 names the second kind ("a `conformance/` entry whose first line is a number (a ground truth)").
- *The smaller change.* Bracket each `runOperation` and `runVectors` call on the CLI's pool thread as `EvidenceJudge.run` is bracketed.
  A conformance result is then read only when its flag is set and its thread's records under `conformance/` during the call are exactly
  one entry, served from below. A computed operation's call reads two entries (a miss, then the JVM side) or one that is not its own.
  The per-sub-store count stays for `diff/` and `evidence/`, typed by the code's one writer of each.

**F27. The domain lets writes through outside the scratch: `/dev` holds two world-writable file systems, and Landlock has no right for a
file's mode or times, S2's included.**
- *Where.* Item 4: "Writes are allowed only beneath the check's own scratch directory and `/dev`"; "So K (d) never reads or writes S2
  (round 11's item 2 (c)) by construction"; "Everything that K0's listing can write is in its scratch, which item 3 walks". Rows 4 and 36
  (M).
- *Measured* (`probes13r.sh`, `domain`, with the architect's `confine13.py` as P31 runs it; a decoy directory stands for S2):
  - a file written in `/dev/shm` (a 64 MB `tmpfs`, mode 1777, outside the scratch) is made and stays after the domain's process ends. An
    entry is made in `/dev/mqueue` too. Neither is walked;
  - a file outside every write grant keeps its bytes (the write is refused), but `chmod` and `touch` on it pass: its mode and times
    change;
  - beneath the denied path, a read and a hard link out are refused, but `chmod 000` and `touch` pass. Landlock's file-system rights at
    ABI 6 (those `confine13.py` handles) cover opening, creating, removing, linking, renaming and truncating, not a file's mode, owner or
    times.
- *What it does.* No wrong verdict, nothing wrongly kept, and no line today. Nothing in the code writes `/dev/shm` or `/dev/mqueue`, and no
  K (d) line knows S2's path: the first check refuses it in every argument and environment value. A result kept in `/dev/shm` by a line
  outside a runner would be unseen by K0. A `chmod 000` of an S2 entry would make other runs' reads of it fail (an error, fail-safe), and
  `touch` changes nothing that is read.
- *Class.* F25's: completeness by a list. The domain decides only what it is given: the grant `/dev` is typed as "devices", and which
  operations count as a write is Landlock's list of handled rights. Rows 4 and 36 are marked M and rest on both lists. The table does not
  close the class.
- *The smaller change.* Grant the device files that the lines need (`/dev/null`, `/dev/zero`, `/dev/urandom`, `/dev/tty`), each as a
  file, instead of `/dev`. Add a T row, "not claimed": a file's mode, owner and times outside the scratch, which rest on the first check.

**F28. Item 3's layout scan is red on K0's own copy until git's background gc has packed it.**
- *Where.* Item 3: "K0's scratch outside its store: no entry in a store's layout anywhere ... a directory named by two hex digits that
  holds an entry named by those two and 30 or more hex digits more"; item 5 (a): "the layout scan judges the whole scratch outside it";
  item 5 (d): "its copy is a git work tree (`git init`, every file added and committed, in the scratch)".
- *Measured* (`probes13r.sh`, `layout`). A `git archive` of HEAD, committed as K0's copy is: just after the commit, `walk13.py layout` over
  it exits 1 with 78 entries, all `.git/objects/<aa>/<aa>…`. A loose object's name is its 38 remaining hex digits, and 1 in 256 begins
  with its directory's two digits again: 59 of this tree's 15,272 blobs and 19 of its 4,042 trees. The commit starts git's automatic gc in
  the background; after it, the scan is clean (0 loose objects, one pack).
- *What it does.* No wrong verdict, nothing wrongly kept. K (d) stops whenever its end scan comes before git's background gc has finished
  (or when the builder turns automatic gc off). A scan during the gc can also fail on an object that is deleted under it.
- *Class.* The form's own check fails on the form's own input (F16's class). Its pattern is typed ("30 or more"), not the stores' layout.
- *The smaller change.* The scan's pattern is the stores' exact layout: two hex digits, then an entry named by those two and 62 more
  (`MemoCache`'s and `CompileCache`'s keys are SHA-256, 64 hex digits). A git loose object (38) never matches.

**F29. Row 8's mechanism is false once K0 lists anything twice: the stand-ins' own records are memo hits for the next lookup.**
- *Where.* Row 8 (M): "No memo hit skips a runner | the store, walked empty at the start, so every lookup under it misses". Item 5 (a)
  gives K0 one empty store. Row 11 (M) lists each route twice, with two dates, and compares the listings.
- *Measured* (`probes13r.sh`, `memo`). `gate.sh` sourced, `step` replaced by a stand-in that prints and passes, as K0's does; `memo_step`
  twice with the same step into one empty store: the stand-in is called once. The second call is `(memoized: passed before on this
  tree)`, a hit on the record that `memo_step` wrote after the first (`gate.sh:223-235`).
- *What it does.* In one store, the second listing of a route on the same tree lists none of the memo steps that the first listed: t0's
  `gradle test` (`gate.sh:687`), the gate's `mutate --self-test` and `deep-verdict.sh --self-test` (`:1138`, `:1139`), and the same two
  in the deep route's gate part after the gate route. Row 11's comparison then reads a line that is in one listing only. The form does
  not say what that is. P27's pairing (line by line) marks it, and every line after it, "differs with the date", so family Fr, left out
  of K (d). Otherwise it stops. The memo steps themselves keep no result (`gradle test` is G, `mutate --self-test` keeps nothing (N61),
  `deep-verdict.sh` is S). But under P27's pairing the lines after a missing one shift too, so W lines (t0's `diff --affected`, the gate's
  queue) can leave K (d) as Fr, and K (d) then checks neither their keys nor their kept bytes. F29 keeps nothing and gives no verdict
  itself; its cost is a stop, or lines silently out of K (d)'s check.
- *Class.* F25's: a premise left out of a list. "Empty at the start" does not mean "every lookup misses" when K0 writes the records itself.
- *The smaller change.* One empty store per listing (each tree, route and date), each walked by item 3's pattern.

**F30. Item 2 (f)'s two listings read invoke instructions only. A method reference to a setter, or to `run`, is a method handle, which they
do not see.**
- *Where.* Item 2 (f): "the setters of the flag (`asCached`, `withCached`) and the two result types' constructors are called only by
  `Harness` and `Diff` (P33's listing)"; "every invocation of `EvidenceJudge.run` in the CLI's jar is in the bracketing method". Rows 46
  and 47 (D).
- *Measured* (`probes13r.sh`, `handles`). A plant class in the CLI's package (compiled into a scratch jar, never installed) sets the flag
  twice, once in a lambda (`r -> r.asCached()`) and once by a method reference (`OpResult::asCached`). P33's own awk program, word for
  word, sees one: the lambda's `invokevirtual`. The reference is a `REF_invokeVirtual achates/conformance/OpResult.asCached` handle in the
  class file, with no invoke instruction. The install today has no handle to either setter, either constructor or `run`. The CLI already
  passes `OpResult` methods by reference (`OpResult::passed`, `OpResult::jvmTimeouts`, …).
- *What it does.* No wrong verdict, nothing wrongly kept, and no such code today. A later `map(OpResult::asCached)` in f2's CLI would mark
  computed results read, and `this::run` handed to a helper would make witness runs outside the bracket. The self-test's listings would
  pass both. In `conformance/` the counts would not catch the first either (F26). The cost is a computed result passing the acceptance.
- *Class.* F25's: a listing complete only for the forms of reference it lists. It is N51's trap again (round 11: `KeepCode11` skips
  `invokedynamic`), now in two D rows. Row 37 reads handles for M; rows 46 and 47 do not.
- *The smaller change.* Both listings read every reference to the five methods, invoke instructions and method handles in the constant
  pool, and a handle anywhere but the bracket fails the self-test.

### Round 12's K5 counts, and what else rested on that reading

- **The architect's correction holds.** An operation whose model side ends at its limit still keeps its JVM side (`ground-truth/1`,
  `Harness.java:265`). That keep comes before the model side runs (`:274`), in `conformance/`, the same sub-store as the result. A
  differential method keeps its JVM runs (`jvm-run/4`) at the store's root when every outcome is a value or a throw
  (`JvmRunner.java:179`), and `Diff.compute` asks the JVM side first. Measured (`counts`): the no-key operation run into an empty store
  keeps one entry, its JVM side. So round 12's "a limit-ended one must add none" fails on A in `conformance/`.
- **My round 12 was wrong here.** It said K5's counts from its stores held as written. It measured only evidence's part (N58) and read
  neither `Harness`'s nor `JvmRunner`'s keep.
- **Nothing else of rounds 8 to 12 reaches a wrong conclusion from it.**
  - Round 11's K5 said "neither install keeps" of the *result*, which is true.
  - Its K5c ("must add no entry") holds, because A's JVM side is in the copy that B reads.
  - Round 10's K4 names the ground truth's time line in `conformance/`, and N47 covers a row that timed out.
  - Two sentences repeat the reading without depending on it: my round 12's F24 ("compute and keep nothing") and round 13's item 6 (a) ("a
    result computed with no key keeps nothing"). Each keeps its JVM side when it is not below. Their conclusions stand: the upper stayed
    empty because the JVM side was below, and K4 still sees the result's own entry missing.
- **K5d** is consistent with `main`'s code. A keeps S's JVM side, B reads it below, and the upper stays empty. W's operation, P3's method on
  W and the throwing witness are read; S, P3's method on S and the sleeping witness are not.

### The table (item 7)

- **Rows whose kind does not hold:** 48 and 49 (F26); 4 and 36 (F27); 8 (F29); 46 and 47 (F30). The layout scan inside row 4 (F28) is not
  a row of its own.
- **Claims that are not rows** (none lets a wrong verdict or a wrongly kept entry through; each is a comparison that fails closed, a
  rationale, or held):
  - round 12's item 2 (c), "the overlay is isolated from both";
  - 2 (f), "a load-induced limit is inconclusive: the pass runs again". Under the hit rule a limit in the pass means a computed result, so
    a second run is red as well;
  - 3 (g) (N52, which lines A runs);
  - 3 (h) (N54);
  - 1 (d)'s N56. `ACHATES_GRADLE_SHARED=1` makes `gradle-env.sh` return before any write, so it holds under the domain;
  - K2's and K4's "B's rows are A's", K1's records, K5b's comparison and K5c's "must add no entry".
- **What this says about the table.** Its completeness is itself a typed list, the architect's reading of the text. It cannot be derived,
  and these omissions cost nothing. The five findings were all inside rows marked M or D.
- **Row 34's** first sentence ("the three whose kept entry depends on a result's outcome") is not so: `JvmRunner`, `CompileCache` and
  `ExtractionMemo` keep by outcome too. Its second sentence (hashed writers, compared whole) carries the row.
- **The counts:** 55 rows, 23 M, 13 D and 19 T (7, 7, 4 and 1), as stated.

### Notes (not findings)

- **N62** (P30). As the README gives it, P30 compiles `main`'s CLI sources against this branch's install, and `main` has moved. Its
  `PipelineFailures` calls `internal()` of four failure types that this branch lacks, so pair (1) stops with 4 javac errors. K (c)'s A is
  `main` at the merge base (round 10). With `dd54dd5c`, P30 is its record line for line, and the keep code M is the same. After the builder
  merges `main`, the merge base moves with it.
- **N63** (item 5 (c), the route comparison). It can only compare step names: the rows carry no command.
  - The real rows also hold rows that no runner makes ("content hash of the checkout", "the gate's own shell", "probe"). "Every step in
    those rows must be a step that K0 listed" stops on them unless they are excluded, and an exclusion is a typed list.
  - One name has two commands: "JDK model closure (35 roots)" is `jdk-closure --check`, or `bash -c 'exit 2'` when the closure key fails.
    Either direction fails closed (a failure line is in no family; a failed real gate gives no rows to compare).
  - No step found whose command differs between K0 and a passing real run under one name.
- **N64** (domain). Landlock confines a process, not the work it hands to a process outside it. A line that reached a running Gradle daemon
  (TCP; network rights are not handled) would have the daemon read and write outside the domain. No line of K (d) or the pass runs
  Gradle today (W and M are CLI lines, RunCatalog runs none, N41), and the launcher's rebuild needs a stale install.

### What did not break the form

- **The hit flag.** `asCached` is called in exactly the three store-hit branches (`Harness.java:195`, `:422`; `Diff.java:195`), each on bytes
  just read and parsed. A parse that fails throws, and never falls back to computing. Every other construction passes `false`: `OpResult`
  `:72`, `:77`, `:115`; `Harness` `:314`, `:435`, `:455`; `MethodResult` `:70`, `:75`, `:114`; `Diff` `:309`. `withCached` has no
  caller. No reflection in the code builds either type.
- **The witness record.** `run` looks its key up on the caller's thread, and opens one entry under `evidence/` during the call. `read`
  throws on bytes it cannot read, so a served entry is never followed by a computation. No other thread reads under `evidence/` within the
  call.
- **Evidence's units against its records.** The closing line counts methods; a witness call covers a part's methods, and a shared witness
  is two calls. A computed witness call is kept above unless it did not finish (a harness error, closing line `error`) or its key cannot be
  computed. The extraction memo's own class-path hash stops that first (round 12, (c)). So a call's missing record is backstopped by the
  walk.
- **The root walk's patterns.**
  - K0's: no kept result is one line naming a listed step, or a decimal number under `gate/cost/<h>`.
  - K2's, K4's and K5b's whole-walk comparisons: no writer overwrites an entry. `MemoCache` links into place, `CompileCache` checks first,
    and the gate memo links.
  - The pass's upper and K5d's upper: "nothing", exact.
  - Item 3's `memo_dir` search: no other writer under `ACHATES_CACHE` among the functions that K0 runs.
- **The domain, for what Landlock handles.**
  - P31's cases hold: S2's reads are refused, and a hard link out of a denied path is refused.
  - `/cache` is one mount (a volume), so S2 has no second path.
  - `/tmp` is needed: a JVM's temporary directory ignores `TMPDIR`, and the lifter refuses `-Djava.io.tmpdir` (F13).
- **N58 to N61, as taken.** Per-call records (N58); N59's exact W line, with its failure branches out of K0; G's sentence names the three
  test calls (N60); `mutate --self-test` as W under A and B (N61).

**For the person.** Round 13 finds five things, so the choice comes back to you. The interim rule holds until f2 merges. None of the five
gives a wrong verdict or keeps a wrong entry, today or by any line that exists now.
- **F26** (the served counts in `conformance/` agree with a wrong "read"). Class: F24's. The table types the sub-store list and closes this
  member only. *Cost:* a computed operation passes the acceptance if f2's record writer copies a flag wrongly. *Smaller change:* one
  sentence (bracket `runOperation` and `runVectors` like `EvidenceJudge.run`).
- **F27** (the domain lets `/dev/shm`, `/dev/mqueue` and mode or time changes through, S2's included). Class: F25's. *Cost:* none today.
  *Smaller change:* grant device files, not `/dev`, and a "not claimed" row for a file's mode, owner and times.
- **F28** (the layout scan is red on K0's own git copy until git's background gc ends). Class: a check failing on its own input. *Cost:* K
  (d) stops by timing. *Smaller change:* the exact key length, 64 hex digits.
- **F29** (K0's one store turns the second listing of a route into a memo listing). Class: F25's. *Cost:* a stop, or lines silently out of
  K (d)'s check as Fr (W lines among them, under P27's pairing). *Smaller change:* one empty store per listing.
- **F30** (the self-test's two listings miss method references). Class: F25's (N51's trap). *Cost:* none today; later, a computed result
  passing the acceptance. *Smaller change:* read handles too.
- **Likely again?** Yes. Every member found here sits inside a row marked M or D, as a premise the mechanism takes as given: a grant, a
  sub-store's contents, a call form, a store's lifetime, a name pattern. The table makes visible the premises that the architect writes as
  rows, and not the others.
- **What a fourteenth round would have to close.** The five sentences above, and for each the class rather than the member:
  - count reads per call wherever a sub-store holds more than one kind;
  - make the domain's grants files, and state what Landlock does not confine;
  - use the stores' exact layout;
  - one store per listing;
  - listings that read every form of reference.
  
  With those, the round could also restate the table's own completeness as "not claimed", since it is a reading.
- **What the builder could build meanwhile, if you allow it** (you asked it to wait for a round that finds nothing). These hold as
  written:
  - round 11's four pieces (`--list-commands`, the control-line check, `KeepCode11.java` in K (c), evidence's closing line);
  - the records with each result's flag, and the bracket around `EvidenceJudge.run`;
  - the layered store's per-thread records (F26's change reuses them);
  - the root walker with the exact patterns of K0's store, the uppers and the K2, K4 and K5b comparisons;
  - K5d.

  These wait: the domain's helper (F27), K0's store arrangement and its two-date comparison (F29), the layout scan (F28), the self-test's
  two listings (F30), and conformance's count (F26). Nothing runs beside C1's deep run.

## Step 0, round 12 (reviewer, 2026-10-12): K0's gate listing that fails closed, the acceptance's overlay pass, the completeness sentences; the person's ninth

**The person's answer that allowed this round:** "12th round" (2026-10-11, about 22:40; decision "M5-mutdeep-f2, the person's answer after
round 11"), against the operator's recommendation. The round is limited to decision "M5-mutdeep-f2, round 12's form", items 1 to 3, and the
"round 12" marks of `plan/M5-tasks.md`.

**What was read.** The two decisions, the plan's marks and `plan/C1.md`'s amendment; to test the form's claims: `scripts/gate.sh` (`step`,
`bg_begin`, `memo_step`, `q_run`, `bg_end`, `install_*`, `review_begin`, `review_deep`, the three tiers, `jdk_closure_tree`, `roles_tree`),
`scripts/memo.sh`, `review-reads.sh`, `review-loaded.sh`, `review-loaded-run.sh`, `gate-probe.sh`, `gate-supervise.sh`, the Makefile's tiers;
`GenRun`, `GenCommand`, `DiffUnits.config`, `Diff`'s key, `Harness`'s constructor, `Hashes.leanSources`, `RuntimeKey`, `EvidenceJudge.run`,
`JvmRunner.classpathHash`, `EvidenceCommand`'s `--profile`; `RunCatalog`'s `addLower`, `environmentForOwner`, `buildFixtures`; f2's test diff
since `dd54dd5c`.

**Runs**, each in the foreground, one at a time, into private stores; no Gradle, no Lean build:
- P27 to P30 again, as the README gives them (through `probes11r.sh`): P27, P28 and P30 line for line; P29 line for line but for the 47
  per-kind lines that its record leaves out. The decision's three searches: the lines it reads from them.
- `probes12r.sh` (new), every section: exit 0, 244 s at load 10.2 to 10.7 (a builder's gate had the host). Record:
  `tests/fixtures/review/M5-mutdeep-f2/expected/round12.txt`.

**The property.** K0's listing holds every line that the tier routes start and that keeps a result, or K (d) stops. Each left-out family's
reason is true. The overlay pass cannot pass when a control computed a result. Every completeness sentence of rounds 11 and 12 is measured
or marked not claimed.

### Findings

**F24. The overlay pass passes on results computed with no key.**
- *Where.* Item 2 (b): "The keep rules keep every result except one that ends at a limit, crashes, errs or does not run: `Harness.runOperation`
  and `Diff`, hashed, and `EvidenceJudge.storable`, in M."
- *The fourth case.* Each of the three also computes a result and keeps nothing when its key cannot be computed, and its code says so:
  - `Harness.java:97`: `leanSources` is null when `Hashes.leanSources` throws, "every result is a miss and none is stored";
  - `DiffUnits.java:132`: `runtime` is null when `RuntimeKey.of(<root>/lean)` throws, and `Diff`'s key then fails at
    `Objects.requireNonNull(config.execHash())`;
  - `Diff.java:156`: any field of a method's key that throws (`lean-package`, the unit's `leanHash` from `DiffUnits`; the bounds; `nullable`);
  - `EvidenceJudge.java:349-360`: the class-path hash, the options, the targets.

  The result itself passes. No row, mark or count says it had no key: conformance only drops its `(memoized)` mark, which item 2 (e) makes a
  record.
- *Measured* (`probes12r.sh`, `overlay` (d)). A scratch root whose `lean/` is the checkout's (its files linked, `.lake` copied), with one
  unreadable empty directory under `lean/AchatesExec/`, so `RuntimeKey.of` throws; Lake builds nothing new. `conformance --ops iadd
  --profile smoke`, with `ACHATES_CACHE` an empty upper and `ACHATES_CACHE_BELOW` a lower that holds iadd's results:
  - exit 0, iadd `pass` with 60 rows, every count zero;
  - the upper empty and the lower unchanged;
  - the model rows computed (no `(memoized)` mark; the JVM side read below).

  Both of the pass's conditions hold. Without the directory, the same line reads every row.
- *Fail-safe part* (`overlay` (c)). An unreadable directory in a witness's class path stops `evidence` at the extraction memo (exit 1), before
  the witness's key.
- *What it does.* No verdict is wrong, and nothing is wrongly kept. A key that cannot be computed is a moved key in the extreme: every run
  computes, nothing is kept. For kinds outside F the pass is the acceptance's only reading, and it passes. The key fields come from code
  that f2 edits and nothing hashes (`DiffUnits.config`, the units' `leanHash`, `EvidenceJudge.judge`'s options), or from the control's root
  (MC5's snapshot). Cost: the controls compute those results in every run (at deep, step 3's control does).
- *The smaller change.* One sentence in item 2 (b): name the case and close it. Before the pass, compute the run-wide key parts on the
  control's root (`RuntimeKey.of(<root>/lean)` and conformance's `Hashes.leanSources`: hashed functions, seconds); the pass stops if either
  throws. Mark one result's missing key as not claimed by the pass: K (d) over F sees that case, because B keeps fewer entries than A.
- *Likely again?* Yes. It is F23's and F19 (b)'s class: an argument that rests on a typed list, here the list of what is not kept.

**F25. K0's empty store is checked only in "result sub-stores". A result kept at the store's root is not seen.**
- *Where.* Item 1 (b), first bullet: "At the end the store must hold no entry of a result sub-store, or K (d) stops: a process that kept a result
  outside a runner is caught by what it wrote, not by a list".
- *Why "sub-store".* The check cannot be "the store is empty". `memo_step` and `bg_end` run unchanged, and they write the gate's memo into the
  same store, under `gate/` (`probes12r.sh`, `top`).
- *Where results go.* The sub-stores that the plan names are `diff/`, `extract/`, `evidence/`, `conformance/` and `compile/`
  (`plan/M5-tasks.md:2806`). `GenRun` keeps its entry at the store's root (`MemoCache`'s `<aa>/<key>`), in no sub-store.
- *Measured* (`top`):
  - `affected --list units --generated 1` keeps `compile/`, `extract/` and one root entry (the generator's manifest);
  - `gen --seed 1 --count 1`, through the install's own launcher, keeps one root entry and nothing in a sub-store. The launcher is
    `$install_dir/bin/achates`: the gate exports that name, and a stub of the copy's `bin/achates` does not replace it.
- *What it does.* There is no such line today: the decision's second search finds none outside a runner. A future line outside a runner that
  runs the generator, directly or through the install's launcher, would keep a result unseen. Its writer is `GenRun` (hashed), so a moved
  key there costs one regeneration (seconds). No verdict is wrong, and no entry is wrongly kept.
- *The smaller change.* One phrase: "no entry outside `gate/`, the store's root included".
- *Likely again?* Yes. It is F22's class: completeness by a list, here the list of sub-stores.

### The two things the architect left open

- **The writer of the top entry of `affected --list units`.** It is `GenRun`, in the generator's jar (K (a)), and its key hashes
  `GenRun.codeHash`. The key's fields (seed, count, language, features) come from `AffectedCommand`'s own defaults, so a moved default makes
  a new key and costs one regeneration. K (d) does not stop on it. **Neither a finding nor a stop.**
- **Evidence at deep, which no tier keeps.** No tier runs `evidence --profile deep`: the gate's and the deep tier's `evidence --all` take
  `--profile quick` (`EvidenceCommand.java:60`). So item 2 (d)'s rule takes it: it runs once on S2 as a record, then the pass runs.
  **It fails safe and is not a finding.** What it would read is read by two other passes:
  - the witness runs have no profile in their key (`EvidenceJudge.run`: kind, tool, jdk, class path, witness, options, targets), so the quick
    lines' evidence pass reads them first;
  - its differential at deep has the deep differential's key (round 11), which the deep line's `diff --profile deep` pass reads.

  Item 2 (e)'s "evidence at deep" is carried by those two passes.

### Notes (not findings)

- **N58** (K5's P3, item 3 (c)). P3 is one fixture with a throwing witness and a sleeping one, so both share one evidence line. Its `evidence/`
  count is one number. Measured: 2, the throwing witness's run and the file's passing one; the sleeping witness adds none. That is the same 2
  as the fixture without the sleeping witness. So "each planted result's own line" cannot be read for each result. The count works as an
  exact sum: one entry per witness run that neither ended at a limit nor errs, taken from the rows (`shared-vs-copied` makes two runs). Or P3
  becomes two fixtures. Either way it fails safe.
- **N59** (the table, item 1 (c)). The table has no row for the `achates fixtures list` step of t0, the gate and deep:
  `bash -c '"$0" fixtures list --json > /dev/null' bin/achates` (P27 counts it among the "other" lines). By its first words it fits no family,
  so K (d) stops at its first run until a decision names its family (N: P29 measured that it keeps nothing).
  - Two failure branches also become lines of no family, and so stops:
    - `jdk_closure_tree` without java on `PATH` or `JAVA_HOME`: `tier_gate` returns at `bash -c 'exit 2'`;
    - a reads declaration that does not parse, in a copy that is not a git work tree (`tree_files` runs `git ls-files -co`; `scratch_make`'s
      `git init` is enough).
  - All three fail safe. A row now saves a stop.
- **N60** (family G). "f2's tests add no such call" is not so. f2's `EvidenceJudgeTest` adds three calls of `main`'s `build` helper
  (`EvidenceJudgeTest.java:51`: `fixtures build --root <tmp>` with no `--cache`), and each keeps entries in the inherited store. The writers
  are hashed, so G's reason stands; the sentence should name the three calls.
- **N61** (family M). `mutate --self-test`, a memo step of the gate and of deep, fits M by its first words, but RunCatalog's listing does not
  list it. Measured: it keeps nothing in the inherited store (25 s).

### What did not break the form

- **The runner rule.** In `gate.sh` as sourced, exactly two functions start `/usr/bin/timeout` or run `"$@"` as a command: `step` and
  `bg_begin`. The three searches give the decision's lines:
  - `/usr/bin/timeout` at 157 and 341;
  - outside a step: `tree_versions` (196), `deep_generated_affected` (1212), `tier_deep` (1217) and `review_begin`'s `reads_install_prepare`;
  - `--cache-below` in four commands.
- **Processes outside the runners.** None of these opens a result store:
  - `tree_versions` (`java`, `javac`, `lake --version`), `jdk_closure_tree`, `roles_tree` (git);
  - `reads_install_prepare` (`javac`, ReviewInstall's index);
  - the probe (`gate-probe.sh` under `env -i`, in a temporary directory; `lean` without `-o`) and the supervisor.
- **Memo hits.** `memo_step` and `bg_begin` read only `$ACHATES_CACHE/gate` (`memo.sh:7`), which is empty in K0. The loaded sets' memo is
  inside their runner's command. `tier_deep` sets `GATE_FRESH` itself for its gate part.
- **The deep route's branches.** The ones chosen by the environment are `AFFECTED` (the stub's two answers give both forms) and
  `DEEP_MUTATION` (`later` only skips a line).
- **The pass's environment.** The control lines carry no store option of their own: `RunCatalog.addLower` gives `--cache-below` only to
  owners under `scratch/m`. So the pass's `ACHATES_CACHE` and `ACHATES_CACHE_BELOW` govern them.
- **The rest.** Item 3 (a), (b) and (d) to (h) as worded, with N52 to N55 taken. Families K, R, I, L and S: their writers are hashed or are
  K (c)'s, and their costs are as stated. Not checked: whether a near-miss control repeats from one seed to the next (Fr's "nothing reads them
  again"). Its writers are hashed, so at most it costs a recompute.

**For the person.** Round 12 finds two things, so the choice comes back to you. The interim rule holds until f2 merges.
- **F24** (the overlay pass passes on results computed with no key). By class it is F23's and F19 (b)'s: a reading resting on a typed list.
  The smaller change is one sentence. No wrong verdict and no wrongly kept entry. A key that cannot be computed passes the acceptance and is
  computed again in every run. It does not stop the builder before the acceptance. Likely again.
- **F25** (K0's empty store is checked only in sub-stores, and the generator keeps at the root). By class it is F22's: completeness by a
  list. The smaller change is one phrase. There is no line today, and the worst case is a regeneration. It does not stop the builder.
  Likely again.
- **The architect's two open things.** The top entry's writer is hashed, so K (d) does not stop. Evidence at deep falls to item 2 (d) and
  fails safe.
- **What the builder may build now.** Round 12 found something, so the pieces that wait for "round 12 finds nothing" need your word.
  - These hold as written: RunCatalog's `--list-commands`, the control-line check, `KeepCode11.java` in K (c) and evidence's closing line
    (round 11's four); K0's listing (item 1), with F25's phrase and N59's row; K5's counts from its stores (item 3 (c), with N58); the N lines'
    empty-store run (item 3 (a)).
  - The acceptance's overlay pass (item 2) waits for F24's sentence.
  - Nothing runs beside C1's deep run.


## Step 0, round 11 (reviewer, 2026-10-12): K (d)'s lines from the code's listings, F by rule, K5, the keep code, S2 refused, the control lines' sentence, the acceptance's lines, evidence's closing line; the person's eighth

**The person's answer that allowed this round:** "yes 11th round" (2026-10-11, about 20:34; decision "M5-mutdeep-f2, the person's answer
after round 10"). The round is limited to decision "M5-mutdeep-f2, round 11's form", items 1 to 6, and the "round 11" marks of
`plan/M5-tasks.md`.

**What was read.** The decision's items 1 to 10; `docs/notes/m5-mutdeep-f2-r11/` (`p27.sh`, `Kinds11.java`, `select11.py`,
`KeepCode11.java`, `p30.sh`, the records); to test the form's claims: `scripts/gate.sh` (`step`, `memo_step`, `bg_begin`, `q_add`, `q_run`,
`install_step`, `fixture_steps`, the three tiers, `review_begin`, `review_deep`, `deep_generated_affected`, `short_jvm`, the dispatch),
`scripts/review-loaded.sh`, `review-loaded-run.sh`, `gradle-env.sh`, `gen-step.sh`, `determinism.sh`, `build-generated.sh`, the review sets'
`run.sh`; `mutation/RunCatalog.java` (`commandEnvironment`, `environmentForOwner`, `control`, `diff`, `conformance`, `patchSuite`,
`buildFixtures`, `dump`, `addLower`); the CLI's `EvidenceCommand`, `EvidenceJudge`, `ConformanceCommand`, `DiffCommand`, `AffectedCommand`,
`CommandStore`, `ProgressSides`, `GeneratedDump`, `MutationToolCommand`, `ExpectedResults`; `Harness.runOperation`; `FixtureBuild`,
`WitnessRunner`; `TypeClasses`; `FlowGenerator`.

**Runs**, each in the foreground, one at a time, into private stores; no Gradle; one Lean package build:
- P27 to P30 again, as the README gives them. P27: exit 0, `p27.out` line for line (0.7 s). P28: exit 0, `p28.out` line for line (3.4 s
  with its compile). P29: the listing exit 0 (its private store keeps nothing), `select11.py` exit 0, `--self-test` exit 0, `--check` of
  round 10's F 47 BAD; `p29.out` line for line but for the 47 per-kind lines that `--check` prints before its count line, which the record
  leaves out (2.9 s). P30: exit 0, `p30.out` line for line (76 s at load 3.2, 20 s at load 1).
- `affected --since main --list units`, the gate's own call in the affected deep route, into a private store: exit 0, 105 s at load 5;
  it kept 350 `compile/`, 2,042 `extract/` and 1 top entry.
- `probes11r.sh` (new), every section: exit 0, 26 s, at load 0.8 to 1.4. Record: `tests/fixtures/review/M5-mutdeep-f2/expected/round11.txt`.

**The property.** K (d) runs every line that the tier, RunCatalog's controls and its mutants run and that keeps results, as they run it,
with only the selection added, over every kind that unhashed code tells apart; K5, K (c)'s keep code and hashed code compare every keep
decision on a result that does not pass; K (d) never touches S2; the acceptance's lines measure, on the real store, the keys K (d) cannot
reach; item 4 says plainly what stays unshown.

### Findings

**F22. K (d)'s listing of the gate replaces by constants three functions that run lines which keep results in S2: the review sets (at the
gate and at deep) and the affected route's `affected --list units`. K (d) neither runs these lines nor stops on them, and item 4 does not
name them.**
- *Where.* Item 1 (a): every called function is replaced by one that prints the line it would start, memoize or queue, prints its skip row,
  "or returns a constant (the rest)", so that "a new kind of step is neither run for real nor left out unseen". Item 1 (b): Λ_W is every
  line of the gate's listing that runs `bin/achates`, with three exceptions, and "a script line that is not one of these five stops K (d)
  until the architect has read it". Item 4's list.
- *What the stand-ins hide* (`probes11r.sh`, `hidden`).
  - `p27.sh:50`: `review_begin() { :; }; review_end() { :; }; review_deep() { :; }; review_runs() { :; }`; `p27.sh:52`:
    `deep_generated_affected() { return 0; }`.
  - The real `review_begin` (`tier_gate`, so also the deep tier's gate portion) queues each set's `bash <set>/run.sh .` (`q_add` or
    `bg_begin`; a loaded set through `review-loaded-run.sh`). The real `review_deep` runs, as steps, every set again in a copy, the sets'
    `--deep` parts and the deep proofs. Neither, nor the loaded-world runner, sets `ACHATES_CACHE`: a set inherits the gate's, S2.
  - At least 10 of the 83 sets have lines that keep results with no `--cache` or `--no-cache` (18 lines in their `run.sh`): `fixtures
    build` (`compile/`) in M2-T6a, M3-D2spike, M3-S1, M3-T6, M4-F2, M4-T1e, M4-T3b, M5-deeprow-f1, M5-F4 and M5-T1d-d3; `evidence`
    (`evidence/`, and the differential results that it computes when none is kept) in M3-T6's `--deep` part and in M5-T1d-d3. Two of their
    options are on no line of either listing: `--with-waiting` (M4-T1e, M5-T1d-d3) and `--verbose` (M3-T6, M5-T1d-d3). Their places include
    `--root` of a planted copy and `--out`/`--built` of the set's own.
  - `deep_generated_affected` (`AFFECTED=1 make deep`; `tier_deep` calls it outside any step) runs `bin/achates affected --since <r> --list
    units`. `AffectedCommand` opens the store itself (`MemoCache.fromEnvironment`) and makes the differential's units with its own copies of
    the defaults (`--generated 50`, `--gen-seed 1`, `--gen-chunk 10`). Into a private store it kept 350 `compile/`, 2,042 `extract/` and 1
    top entry (105 s); with one fixture and no generated programs, 2 `extract/` entries (about 1 s).
  - Listed as they run, the sets would be script lines outside the five and would stop K (d), as item 1 (b) says. The stand-ins hide them
    instead.
- *What it does.* No verdict is wrong, and I found no wrongly kept entry. These lines keep bytes made by hashed code or by M (`compile/` by
  `CompileCache`, `extract/` by `ExtractionMemo` and `GoldenIr`, `evidence/` by `EvidenceJudge.write`), under the keep decisions that K (c)
  compares. What K (d) cannot show for them is a key moved, or a kept byte changed, by unhashed code that only their options or places reach
  (`--with-waiting` in `DiffUnits`, `--verbose`, `AffectedCommand`'s own defaults). A moved key there costs these lines their own reruns.
  They run with f2's CLI in f2's gate and in every gate after it merges.
- *The smaller change.* One sentence in item 1 (b), and one entry in item 4: the review sets (`review_begin`, `review_deep`) and the gate's
  direct CLI calls (`deep_generated_affected`) are left out, with why that is safe. Or the listing's rule replaces only the leaf runners, so
  `review_begin` and `review_deep` queue their lines through the stand-ins, and those lines stop K (d) as script lines until they are named.
- *Likely again?* Yes. It is F17's and F19's class: completeness resting on a list, here the list of stand-ins.

**F23. The acceptance's "every evidence witness must be read, none computed" has no reading. No output of `achates evidence` tells a witness
run that was read from one that was computed, and its count line calls computed differential results "read".**
- *Where.* Item 1 (e): "Its report's control lines give, per suite and profile, how many results were read and how many computed. Every deep
  conformance result, every deep differential result and every evidence witness must be read, none computed" (the deep line), and the same
  for the quick lines; round 10's item 1 (h), "counted from the rows' `(memoized)` marks"; the plan's acceptance lines.
- *The scenario* (`probes11r.sh`, `evidence`).
  - `ownership/OwnMoveTwice.java` (REJECT only, witnesses, no Lean): `evidence --verbose --mutation-rows`, twice, on one new store. The
    first run computes and keeps 6 witness runs, and the second reads them. Their stdout and stderr are byte for byte the same.
    `EvidenceJudge.run` returns a read silently (`return read(hit.get(), targets)`), and no progress line names a witness run.
  - `spec/Arith.java`: evidence twice. The first run builds the Lean package and computes 8 differential results, and the second reads them.
    Both print "8 differential result(s) read" (`EvidenceCommand.java:245` prints `diff.size()`, every result of the run). Only the model's
    progress lines, with `--mutation-rows`, show the computing: 8, then 0.
  - Conformance's rows carry `(memoized)`, and the differential's closing line has "N memoized". Evidence has neither. RunCatalog's control
    text for evidence is "pass, " and the command's last line (`RunCatalog.java:1086`).
- *What it does.* No verdict is wrong, and nothing is wrongly kept. But the evidence third of the deep line's and the quick lines' reading
  cannot fail. Suppose a witness key moves for a kind outside F: the witness options come from `EvidenceJudge.judge`'s owned, value and class
  sets, which are unhashed. The control then computes those runs, keeps them in S2 and reports the same lines, and step 3's deep control
  computes them again. Read from the count line, a moved key of evidence's own differential also counts as "read".
- *The smaller change.* One sentence: evidence's reads are counted from the store, not from the output. Either count the entries of
  `evidence/` and `diff/` in the control's store before and after its evidence command (another writer of S2 then counts as a computed
  result and stops the acceptance, which is fail-safe), or run the control's evidence line once more in K3's form, with S2 below and an empty
  store above that must stay empty.
- *Likely again?* Yes: F19 (b)'s class, a reading that holds vacuously.

### Notes (not findings)

- **N51** (KeepCode11's closure). M's closure follows calls to methods of the same class, not `invokedynamic`. `EvidenceJudge.lambda$run$7`
  (the witness key's `targets` field, `t -> t.id() + t.writes()`) is in no method of M, and P30's M lists only `run`, `read` and `write`. A
  keep decision written as a lambda, or in a helper of another class, would not be compared. Today's M holds no such decision, and moving one
  there would first show as a difference in `run` against `main` (fail-safe). The lambda's key field is measured by K2 over F.
- **N52** (A's options). `main`'s `EvidenceCommand` has no `--mutation-rows`, and no command of `main` has `--cache-below`. So A runs Λ_W
  only (K1, K5a), and RunCatalog's control, stand-in and mutant lines run under B alone (K2, K3), which is round 10's reading. K5's
  "evidence's lines as listed" can then only be the tier's evidence line, or the stand-in's without `--mutation-rows`; say which.
- **N53** (K5's P3 and the build). The tier's `fixtures build` runs every witness (`FixtureBuild.runWitnesses`, `WitnessRunner`). It refuses
  a fixture whose witness threw or did not finish in 20 s (exit 1, `witness-run`), and leaves its class files behind. The tier's evidence
  then judges the fixture and keeps the throwing witness's runs (`probes11r.sh`, `k5`: build exit 1; evidence exit 1, 3 entries kept). So
  K5 runs only if its build line may exit 1. Say so, since K4's "every command exits 0" would stop it.
- **N54** (item 6's "missing"). `ExpectedResults` counts a missing expected file in two ways. For a fixture of the current milestone it is
  "listed, not failing" (`missingCurrent`, outside `failures()` and the exit); for one of an earlier milestone it fails. The record has
  none of the first kind (M5: "0 missing (a fixture of M5, listed)"). If item 6's "missing" includes the first, the first M5 fixture added
  without its expected file makes every control's evidence exit 2 while the tier passes. Say which is meant.
- **N55** (N47's planted results). "In K5 only the planted results may end at a limit." But a load-induced limit on a planted *failing*
  result (W's rows, P3's method on W, the throwing witness) reads as one of the six missing. Then "K (d) fails ... the builder repairs the
  plant", rather than inconclusive. This is fail-safe; naming the three limit-ended results fixes it.
- **N56** (K0's side effect). Sourcing `gate.sh` runs `achates_gradle_env`. In this image (`ACHATES_IN_CONTAINER=1`) a fresh tree gets a
  `.gradle-user` filled from `$ACHATES_CACHE/gradle-seed/8.10` (487 MB, under S2's real path when `ACHATES_CACHE` is S2) or from the shared
  Gradle home's caches (433 MB). That is not a result store, and P27's 0.3 s was measured where `.gradle-user` was already seeded. K0 can
  export `ACHATES_GRADLE_SHARED=1`, which makes the function return at once.
- **N57** (`main`'s own tests). `AffectedCommandTest` (`fixtures golden --root <tmp> ... --affected`, `:138`, `:166`) and `EvidenceJudgeTest`
  (`fixtures build --root <tmp>`, `:51`) run with no `--cache`. Under a gate's Gradle step they keep entries of their temporary fixtures in
  the inherited store. These are `main`'s; f2's tests add no such call.

### What did not break the form

- **P27 to P30 again**: P27, P28 and P30 line for line, and P29 line for line but for the per-kind lines.
- **The stand-ins of the leaf runners** hide no option. `step` and `bg_begin` add only `/usr/bin/timeout` and the step's slot, `q_run` passes
  `q_add`'s arguments to `bg_begin` unchanged, and `install_step`'s `ACHATES_NO_REBUILD=1` is kept. The environment is typed in item 1 (c)
  (`JAVA_OPTS` by `short_jvm` at t0 and gate, defaults at deep), and A and B run with the same one.
- **The five script lines.** `build-generated.sh` runs `fixtures lean` and `affected --runtime-key`, which open no store. `determinism.sh`
  memoizes in `gate/` only. `gen-step.sh` runs `diff ... --gen-seed <UTC date> --gen-chunk 25`, fresh each day; `--resume` reads that same
  day's results.
- **F's rule.** Of the listing's fields, `DiffUnits` reads only the bounds (target, lo, hi), the descriptors, the compilers and the files.
  The witness key's `writes` come from the descriptor and the static flag (`e.descriptor`, `e.static`). VALUE and OWNED (`TypeClasses`) are
  both common: a class whose instance fields are all final scalars is VALUE. F holds ownership fixtures with owned classes.
- **The keep code.**
  - Conformance keeps inside `Harness.runOperation` (hashed: no timeout, crash, not-run row or error), so f2's pool takes over no keep
    decision.
  - `ProgressSides` forwards each call and rethrows (`try`/`finally`).
  - A store with no lower layer is a plain `MemoCache` (`CommandStore`), so f2's layered file system never sits under S2.
  - M's `run`, `read` and `write` are `main`'s.
- **K5's other outcomes.** A crash row, a method in error and an interrupted witness fall under `Diff`'s, `Harness`'s and `storable`'s
  rules. Evidence computes and keeps its own differential result when none is kept, so K5's evidence line needs no quick differential.
  Evidence's and diff's `--seed` and `--timeout-ms` defaults are the same, so the deep line's control evidence reads the deep differential
  that step 2 kept. Generated loops count to constant bounds (`FlowGenerator`), so W cannot make a generated program end at a limit.
- **S2's refusal.** No tracked file is a symbolic link, and `bin/achates` names no store. Every command that opens a store takes
  `ACHATES_CACHE` or an option, and `mutation-tool` (the hidden builds) opens none.
- **The control lines' sentence.** RunCatalog's builders give:
  - conformance: `--root --cases --ops --profile --mutation-rows [--jobs] [--cache-below]`;
  - diff: `--root --built --method all --profile --mutation-rows [--jobs] [--cache-below] [the plant's] [--stop-at-first-mismatch]`;
  - a java patch's diff, and its `evidence --all --profile --show --mutation-rows --root --built`;
  - MC2's stand-ins at smoke.

  `--with-waiting` reaches only `--check-patches`, which runs no suite.
- **The kinds of the deep and quick lines** (P28).
- **`GeneratedDump`** takes `DiffCommand`'s own defaults and chunks. Its keys are therefore the tier's, or K2 shows a new entry.

### On the cost (the operator's question), by the decision's estimates (item 8), per run

- K1 and K4 cost 4,000 to 5,000 CPU s each. Of their 8,000 to 10,000, the deep lines take 6,000 to 7,000: deep conformance about 1,500
  fresh, and the deep differential of F and 50 generated programs 1,500 to 2,000.
- K2 and K3 cost 600 to 1,200, K5 600 to 900, and K0 with the keep code under a minute.
- In all, 9,200 to 12,100 CPU s (2.6 to 3.4 CPU hours), about an hour on four cores. It runs at least twice for f2 (the builder, the
  reviewer) and once per merge in C1's window; later branches may reuse K1, at about 1.5 to 2 CPU hours.
- The worst cost it guards against is a moved deep key. Step 3 then computes the deep differential and deep conformance again, about
  11,800 CPU s, once, and never gives a wrong verdict. On cost alone K (d) is not in proportion: one run costs about what it can save. Its
  worth is the wrongly kept entry (kept bytes and keep decisions), which K4's comparison, K5 and the keep code carry.
- K1 to K4 alone, without K5, cost 8,600 to 11,200 CPU s. That saves 600 to 900 (about 7 %) and gives up the measured keep decisions on
  results that do not pass (F20), leaving the static keep code (N51) and hashed code. It is not the place to save.
- K1 to K4 at smoke and quick only, with K5 and the keep code, cost about 3,200 to 5,100 CPU s (0.9 to 1.4 CPU hours, 20 to 30 minutes on
  four cores). This gives up the deep byte comparison over F, and the deep keys stay measured by the acceptance's deep line on the real
  store, for the whole selection (conformance and the differential; evidence once F23 is closed), a line that runs anyway. The profile
  reaches the kept bytes through hashed code (`Profile`, `Rows`, `DiffInputs`), and the CLI passes it by name (round 10, item 1 (h)). It is
  the cheaper form I would put to the person.
- K (a) to (c) with the keep code alone take seconds, but give up F17's class: unhashed key fields and kept bytes (round 10's B6, B7 and
  B9), except the keys that the acceptance's controls read.

**For the person.** Round 11 finds two things, so the choice comes back to you. The interim rule holds until f2 merges.
- **F22** (K (d)'s gate listing leaves out the review sets and `affected --list units`, which keep results in S2). By class it is F17's and
  F19's: completeness by a list. The smaller change is one sentence naming them, with why it is safe, or stand-ins only for the leaf runners.
  No wrong verdict and no wrongly kept entry was found; a moved key in those lines would go unseen and cost only their own reruns. It does not
  stop the builder. Likely again.
- **F23** (the acceptance cannot show that evidence's witness runs were read). By class it is F19 (b)'s: a reading that holds vacuously. The
  smaller change is one sentence: count from the store, not the output. No wrong verdict and no wrongly kept entry; a moved witness key
  outside F would go unseen until step 3 computes it again. It does not stop the builder before the acceptance. Likely again.
- **On the cost.** K (d) as written is about 3 CPU hours a run. Dropping its deep lines takes it to about 1 to 1.4, and dropping K5 saves
  little.
- **What the builder may build now.** Already allowed: item 7's "Now" (conformance's pool and line, the recorder, the counts and pack exits,
  round 10's other Now pieces). These hold as written and wait only for your word: RunCatalog's `--list-commands`, the self-test's
  control-line check (item 3), `KeepCode11.java` in K (c) (N51 is a note), and evidence's closing line (item 6, with N54's reading).
  K (d)'s script waits for your choice on F22 (its K0 listing rule) and on the cost. The acceptance's evidence count waits for F23.

## Step 0, round 10 (reviewer, 2026-10-12): K (d), F18's sentence, a differential error by identity, N43; the person's seventh

**The person's answer that allowed this round:** "10th round" (2026-10-11, about 18:24; decision "M5-mutdeep-f2, the person's answer after
round 9"). The round is limited to decision "M5-mutdeep-f2, round 10's form", items 1 to 4, and the "round 10" marks of `plan/M5-tasks.md`
(MC4's conformance sentence, MC7's differential `error` by identity, step 1's K (d), the control lines' check, the deep line's reading).

**What was read.** The decision's items 1 to 8 and `plan/C1.md`, "Amended at M5-mutdeep-f2, round 10"; `docs/notes/m5-mutdeep-f2-r10/`
(`Provenance10.java`, `p26.sh`, `select10.py`, `selection.txt`, the two records); to test the form's claims about the code: `Diff` (`run`,
`runMethod`, `compute`), `Unit.prepared`, `DiffUnits` (`Once`, `fixtures`, `shapes`, `addBoundRanges`, `generated`), `LeanBuild`,
`DiffCommand`, `EvidenceCommand`, `EvidenceJudge.run`, `ConformanceCommand`, `Harness.run`, `MutationRows`, `MethodResult` and `OpResult`'s
`serialize`, every `MemoCache` the CLI makes, `scripts/gate.sh`'s tier lines and keys proof, `mutation/RunCatalog.java` (`needed`, `control`,
`suitesOf`, `conformanceProfiles`, `patchSuite`, `attempt`) and `mutation/catalog.toml`.

**Runs**, each in the foreground, one JVM at a time, no Lean build, no Gradle, nothing written to `ACHATES_CACHE` or the checkout:
- P25 again, as given: exit 0, its output `p25.out` line for line (11 ok).
- P26 again, as given (`TMPDIR` in a scratch directory): exit 0, its output `p26.out` line for line but for the three wall times (4.4,
  1.2 and 8.1 s). Its private store holds no absolute path of the scratch or the checkout, so K4's comparison of `T_A`'s entries with
  `T_B`'s is not stopped by paths (for D1, D2 and D6).
- `probes10r.sh` (new), every section in one run: about 190 CPU s, 3.4 min (its `kept` section sleeps 2 min), at load 0.3 to 2.4; 0
  unexpected. Record: `tests/fixtures/review/M5-mutdeep-f2/expected/round10.txt`.

**The property.** "f2 moves no result key, changes no bytes kept under one, and keeps a result exactly when `main` keeps it", shown by K (d)
for f2 and for every merge between C1's step 2 and step 3, with item 1 (h) naming each thing K (d) cannot show and what covers it. And: a
differential method's `error` counts as the code's exactly when it is its pack's or the library's L1; conformance's progress line reaches
no reading but MC4's limit, and the records come in the order given; a writer of S2 beside a run changes no mutation verdict.

### Findings

**F19. K (d) does not run what the tier, RunCatalog's controls and the mutants run, and the cover that item 1 (h) gives for the
difference does not run either. A change that moves keys of the tier passes K (d), K (a) to (c), the self-test's check of the control
lines and every acceptance line.**
- *Where.* Item 1 (c) and (d) (`F` and D1 to D8); item 1 (h), "A key field that only a profile other than smoke sets", "RunCatalog's own
  control lines" ("Covered twice ... by measurement on the real store: the acceptance's deep line ... must read every deep conformance and
  differential result that step 2 kept") and "Units of a kind that `F` lacks" ("Over the whole tier's selection, the acceptance's controls
  measure the keys on the real store (above)"); `plan/C1.md`, round 10: "That is the measurement of 'no key moves' over the whole deep
  selection, RunCatalog's control lines included"; the plan's deep acceptance line, "(round 10) its report's control lines: every deep
  conformance and differential result read, none computed".
- *(a) Options that K (d) sets and the tier leaves to the defaults* (`probes10r.sh`, `defaults`).
  - D4 passes `--generated 10 --gen-chunk 5`. `gate.sh`'s two tier lines (`diff --method all --profile quick`, `... deep`), RunCatalog's
    control and every mutant's differential pass neither (RunCatalog's source has no `--generated` or `--gen-chunk`; table C's C9). They
    take `DiffCommand`'s defaults, 50 and 10, which no command of K (d) takes. Likewise D5 passes `--profile smoke`, and the tier's
    `evidence --all` passes none (`EvidenceCommand`'s default, quick).
  - B6 is A with the `--gen-chunk` default 10 changed to 5 (the option's annotation; `diff --help` says 5). KeyCode A B6: exit 0. Then
    `diff --method gen.none --no-fixtures --generated 10`, which generates, compiles and extracts the chunks, keeps them and exits 2 before
    any Lean. In K (d)'s form (`--gen-chunk 5`), B6 over a copy of A's store adds 0 entries. In the tier's form (no `--gen-chunk`), B6
    adds 6 `extract/` entries to A's 3: every generated chunk's key moved (the chunk's ids in its extraction key; its modules in
    `lean-package`, so each generated method's `diff-result/5` key). At the default 50 programs that is every generated unit of every
    profile.
  - B9 is A with `EvidenceCommand`'s `--profile` default quick changed to smoke. KeyCode A B9: exit 0; `evidence --help` says smoke; D5
    passes `--profile smoke`, so K (d) runs the same either way, while the tier's `evidence --all` would read and keep smoke differential
    keys instead of the quick ones.
  - The self-test's check of the control lines passes both: RunCatalog adds no option.
- *(b) The deep line's control runs no differential* (`probes10r.sh`, `deepline`; `tools/Deep10.java` against this branch's
  `RunCatalog.java`).
  - The acceptance's deep line is `--targets runtime --tier deep --only rt-ishl-mask6`, and `rt-ishl-mask6` has `caught_by =
    "conformance:ishl"`. RunCatalog runs a control only for the kinds that the selected entries need (`needed`, `RunCatalog.java:266-275`;
    `control` skips every other kind, `:890`). Deep10: that selection's control kinds are `[conformance]`; with `--targets all` they are
    conformance, `diff:deep`, the java patches' `diff:deep` and `evidence:all`, and `proofs`.
  - So the deep line reads no deep differential result at all, and "none computed" holds vacuously. The deep differential, step 2's
    largest cost (about 10,330 CPU s), and RunCatalog's deep `diff` control line are measured by nothing: K (d) runs one fixture method at
    deep with `--generated 0` (D8).
  - The quick acceptance lines are no cover either: they come after f2's own `make gate` (item 4: K (d) runs "before f2's gate and
    acceptance lines, its first writes of S2"), which keeps f2's quick results in S2 under whatever keys f2's CLI computes. A moved quick
    key is then read by the quick lines' controls, not computed, and their record shows nothing.
- *(c) A key input that `F`'s rule leaves out* (`probes10r.sh`, `bounds`; `tools/Units10.java`).
  - The rule's items include "with an array parameter (`writes`, `lengths`, `nullable`)" and "a part with `bound`s (`ranges`)". From the
    code, `lengths` takes a non-empty value only from a `len(...)` bound (`DiffUnits.addBoundRanges`, `shapes`: `ArrayOptions.NONE` when
    every length is null), an element range only from an `elem(...)` bound, and `nullable` is `Set.of()` for every method (`shapes`, `:313`).
  - The listing's active parts have 22 `len(...)` bounds in 6 fixtures (`java/tricky/RecursionArray.java`, `kotlin/tricky/RecursionArray.kt`,
    four review fixtures, all ACCEPT with `diff+monitor`) and one `elem(...)` bound; `F` has none. Its "part with bounds" is met by scalar
    bounds (11 in 2 fixtures). `select10.py` passes, and every one of `F`'s 170 unit methods has an empty `lengths` field.
  - B7 is A with `DiffUnits`' `"len("` changed to `"lex("` (length bounds no longer read). KeyCode A B7: exit 0. The key fields of `F`'s
    170 unit methods are the same under A and B7; 14 of `RecursionArray.java`'s (seven methods under javac and ecj) lose their `lengths`
    (`copyRec`: `[0..100, 0..100, null]` to `[]`), so their `diff-result/5` keys and their inputs move.
- *What it does.* No verdict is wrong: a moved key is a miss that computes. But "no result key moves" is again not shown, which is what
  K (d) is for. For f2, step 3's deep control would compute again what step 2 kept (a changed default: every generated unit; (c): those
  fixtures), with every check of the form green. For a branch that merges in C1's window with no reviewer step, K (d) is the only check.
- *The smaller change.*
  - (a): K (d)'s commands are the tier's own lines with `F` as paths and nothing else (D4 without `--generated` and `--gen-chunk`: 50
    programs at the default chunk; an `evidence F` at its default profile after a quick differential of `F`). A few CPU minutes more in K1
    and K4. Or the self-test's check also reads the defaults of every option that a control line leaves out, against `main`'s install.
  - (b): the deep line selects an entry caught by `diff:` too, so its control reads step 2's deep differential (cheap when no key moved);
    or the decision drops "and differential" from the deep line's reading and names what covers the deep differential.
  - (c): the rule takes each form of a bound's target from the listing (scalar, `len()`, `elem()`), as it takes the evidence kinds, and
    the array item stops claiming `lengths` and `nullable`. One or two fixtures more in `F`.
- *Likely again?* Yes, of this kind: F17's class (a claim of completeness resting on a list), now in K (d)'s list of commands and in `F`'s
  items. A rule of "the tier's lines, unchanged" closes (a) and (b) by construction; (c) needs the rule to follow every form that the
  unhashed code distinguishes, not only every field.

**F20. K (d) runs only results that pass, so whether a result that does not pass is kept, and what is kept for it, is never measured; for
evidence both are decided by unhashed code that f2 edits. Item 1 (h) does not name this.**
- *Where.* Item 1 (e), "Every result row must pass, as `prove_keys` requires of its unchanged tree", and K4's one rule on outcomes ("An
  entry that one run did not keep because a row timed out or crashed ... is named, and left out of the comparison of paths"); item 1 (h),
  whose list has no such entry; round 9's F17, which K (d) answers, named `EvidenceJudge`'s `storable` ("whether it is kept").
- *The scenario* (`probes10r.sh`, `kept`).
  - `EvidenceJudge.run` keeps a witness run unless it "did not finish" or was "interrupted", "the machine can cause those"
    (`EvidenceJudge.java:345`); `write` and `read` (`:352`, `:363`) are the kept form. All are in the CLI, unhashed, in the class whose MC7
    counts f2 adds (a witness that "could not run, did not finish, was interrupted, threw, or ran no activation" is the harness's).
  - B8 is A with that `"did not finish"` changed (so the run is kept). KeyCode A B8: exit 0. `evidence` of `ownership/OwnMoveTwice.java`
    (REJECT only, no Lean), A then B8 over a copy of A's store: 0 entries added. That is all K (d) can see: `F`'s witnesses finish.
  - The same fixture in a scratch root, its driver sleeping 25 s when `R10_SLEEP` is set (the witness that the machine stops, as under
    load). With it, A keeps no entry (exit 1); B8 keeps all 3, each `failure	!did not finish in 20 s`. Then `main`'s install A, no sleep,
    over that store: exit 1, the kept machine failure read as the witness's result; A, no sleep, on a fresh store: exit 0.
- *What it does.* A change of this kind passes K (d) and puts a machine's failure into S2 under `main`'s key. Every later reader reads it:
  `main`'s gates go red on a judgement the code never made; a mutation run's control fails (exit 2, no verdict wrong). C1 forbids cleaning
  S2 from step 2 to the end of step 3's deep line, so such an entry would stay through it. Nothing that f2 plans is such a change, as far
  as the form says; the point is that K (d) cannot tell.
- *The smaller change.* Item 1 (h) names it, with a cover that runs: K (c) also compares, with `main`'s, the bytecode of the methods that
  decide an evidence entry and whether it is kept (`EvidenceJudge.run`, `write`, `read`), seconds and no run; or K (d) adds, per suite,
  one planted outcome that does not pass (a witness past its limit, as here). One sentence for the first.
- *Likely again?* Of this kind, yes: whatever K (d) does not produce, it cannot compare. The other keep decisions on outcomes (`Diff`,
  `Harness`, `JvmRunner`, `ExtractionMemo`) are in hashed code, which K (a) and (c) cover.

**F21. The self-test's check of the control lines fails on RunCatalog's own commands, which the form keeps.**
- *Where.* Item 1 (h) and step 1's paths: the self-test "fails unless ... each mutant's command is its control's with only those options
  and the plant's own (`--ir-rewrite`, `--lean-rewrite`, `--rewrite-report`)"; table C's row C9 (`<cli> conformance --ops <ops> --profile
  <p> --mutation-rows`); item 6, "Unchanged".
- *The scenario* (`probes10r.sh`, `deepline`). At `--tier quick`, each of the 98 runtime entries runs `conformance --ops <its one
  operation>` at smoke and then at quick (`conformanceProfiles`, `RunCatalog.java:497`, `:610-611`; the self-test holds it,
  "quick keeps smoke then quick conformance", `:3023`). Their control is `conformance --ops all --profile quick` (`:905-906`). A mutant's
  `--ops` value differs from its control's, and at smoke it has no control at all, so the rule as written fails on 196 commands of an
  unchanged run. RunCatalog also passes `--cases` to conformance (`:1035`) and `--show` to a java patch's evidence (`:1466`), which the
  list does not have; the builder can drop those two.
- *What it does.* No verdict is wrong and no key moves. As written, the check stops the builder, or would make it change what the form
  keeps.
- *The smaller change, one sentence:* a mutant's command may also differ from its control's in `--ops` (operations of the control's set)
  and in `--profile` (a profile at which K (d) measures the suite); `--cases` and `--show` listed, or dropped by the builder.
- *Likely again?* Yes: rounds 6 to 8's class (a check of the form that its own rows fail).

### Notes (not findings)

- **N47** (K4's rule on outcomes). K4 leaves out of the paths an entry "that one run did not keep because a row timed out or crashed", but
  also requires "B's rows are A's", whose fields include the timeouts. A timeout in one run fails K4 either way: fail-safe, and on a loaded
  host it stops the builder. Say which wins.
- **N48** (`--root`). Item 1 (h) lists `--root` among "options that K2 and K3 run"; neither does (every command of K (d) runs in its
  tree's root with no `--root`). RunCatalog's commands run in the root they name (table C), so nothing differs today.
- **N49** (`select10.py`'s listing). It reads one listing. Item 1 (c) wants waiting fixtures from "either tree's listing" and a part of
  "the listing's milestone": K (d)'s script should run it on both trees' listings. Today no part is above M5 and none waits.
- **N50** (N43 and the control's misses). N43's "the same bytes" holds for keys the control read from S2. For a key that S2 lacked, the
  control computes and keeps it, and if another writer keeps that key first (first writer wins), the mutants read below bytes the control
  never saw. It needs another session computing other bytes under the same key during the control's run (F17's second half on a branch
  that K (d) has not seen, or `main`'s own nondeterminism, which K4's A-against-A rule admits may exist). Not a finding: C1 keeps heavy
  runs apart, and such bytes are the store's invariant broken for every reader.

### What did not break the form

- **K (d)'s store families.** D1 to D8 write every family that the CLI's stores have: `compile/`, `extract/`, `conformance/`, `diff/`,
  `evidence/`, `near-miss/`, and the top's JVM runs and `gen` (every `new MemoCache`, `CommandStore.create`, `fromEnvironment` and
  `CompileCache` of the CLI and the fixture module). `gate/` is left out by design.
- **K4's named lines.** `millis` in `achates-diff-result/2` and `achates-conformance-result/2` (`MethodResult.serialize:86`,
  `OpResult.serialize:89`) and a ground truth's first line (`Harness.java:265`, `jvmMillis`) hold wall time and nothing else.
- **The identity rule (item 3).**
  - `Diff.runMethod` makes every `error` in the unit's own pool thread (`Diff.java:200-209`), so `--jobs` changes nothing; the note of a
    failure out of `compute` is `String.valueOf(e.getMessage())`, the message object itself.
  - Only the pack's `prepare` holds a `LeanBuild.Failure`. It is made in one place (`LeanBuild.java:25-30`), its message a new string
    with the log's tail. `Unit.prepared` (`Unit.java:181-193`) and `Once` (`DiffUnits.java:562-587`) rethrow the first exception as the
    same object. A library that fails is not marked built (`LeanBuild.library`), so each pack's `prepare` throws a failure of its own,
    which the recorder records with its own kind; no message object is shared by two failures.
  - An interrupted build becomes the literal "interrupted", and a registry that cannot be listed a plain `IOException`: the harness's. The
    `Sides` decorator rethrows; no side builds with the toolchain. An `Error` escapes `Diff.run`, and the command ends with no closing line.
  - So no path gives a non-L1 error the note of an L1, and a pack's or the library's L1 reaches every method of the unit and the pack as
    that object (P25 again). Where the identity failed, every L1 would be the harness's: it understates.
- **F18's sentence.** `Harness.run` submits the operations, then the vectors, on `config.jobs` daemon threads and returns the results in
  that order (`Harness.java:139-161`). `MutationRows.conformance` writes the records after the pool has ended (`ConformanceCommand.java:
  186-187`). `attempt` reads only `mutation-result\t` lines (`RunCatalog.java:704`, `:3168`), and the tag `mutation-progress`
  (`MutationRows.java:26`) matches none of RunCatalog's readers (`ROW`, `DIFF_BAD`, `MATCHED`, `mutation-result`, `mutation-close`).
- **N43 as answered**, for the keys the control reads (N50 for those it computes); `ExtractionMemo`'s removal of a damaged entry resolves
  above only (MC3).
- **K (a) to (c) as the fast first check.** Every plant of this round (B6 to B9) is in an unhashed class and passes KeyCode, as item 1 (i)
  says it would.

**For the person.** Round 10 finds three things, so the choice comes back to you. The interim rule holds until f2 merges.
- **F19** (K (d) does not run the tier's forms; (h)'s deep cover does not run the differential). By class: F17's again, a completeness
  claim resting on a list. Smaller changes: the tier's own lines in K (d); a deep line whose control runs the differential; the rule takes
  each bound form. No verdict wrong; such a change moves keys undetected (step 3 recomputes; for a builder-only branch in C1's window,
  K (d) is the only check). It does not stop the builder. Likely again.
- **F20** (K (d) never produces a result that does not pass, so whether one is kept is unmeasured). Smaller change: one sentence in (h),
  with K (c) comparing `EvidenceJudge`'s keep methods. A change of this kind would keep a machine's failure in S2 under `main`'s key: red
  gates and a stopped control, none removable before step 3 ends; no mutation verdict wrong. Likely again of its kind.
- **F21** (the control-line check fails on RunCatalog's own conformance commands). One sentence. Stops the builder; no verdict, no key.
  Likely again.
- **What the builder may build now.** Everything of item 7's "Now": MC1, MC2 and MC5's integration, MC6's hidden command as RunCatalog's
  builds, MC7's closing line and counts, RunCatalog's lower layer and progress limits, the self-test's cases. Items 2 and 3 hold as
  written (F18's sentence; the recorder by identity, the differential's counts, MC6's pack exits); the decision puts them after a round 10
  that finds nothing, so they wait for your word, which I recommend giving with your answer. K (d)'s script and the self-test's
  control-line check wait for your choice on F19 to F21.

## Step 0, round 9 (reviewer, 2026-10-12): the builder's two questions, the person's sixth

**The person's answer that allowed this round** (from the operator's brief; the architect records it in `docs/decisions.md` at its next
session). Asked "a ninth round, limited to the changed sentences and that check", and whether M5-F3b-f2 merges before C1's deep run, the
person answered **"9th round, before"** (2026-10-11, about 17:06).

**What was read.** Decision "M5-mutdeep-f2, the builder's two questions", items 1 to 11 (the round is items 4 to 9); `plan/M5-tasks.md` at
`8d3b23be`, the "after round 8" marks (MC2 (a), MC3, MC4, step 1's paths and acceptance, round 9's questions); `docs/notes/m5-mutdeep-f2-r9/`
(README, `LayeredProbe.java`, `KeyCode.java`, `p23.out`, `p24.out`). Not the form's list of hashed bytes: each key was read from the code
that builds it (`Diff`, `Fingerprints`, `LeanKeys`, `Harness`, `Hashes`, `RuntimeKey`, `HeapMonitor.codeHash`, `JvmRunner`, `CacheKey`,
`ExtractionMemo`, `GoldenIr`, `PackagePlan`, `GenRun`, `MonitorRun.codeClasses`), with the CLI code that gives it its inputs and keeps its
values (`DiffCommand`, `DiffUnits`, `ConformanceCommand`, `EvidenceCommand`, `EvidenceJudge`, `FixturesCommand`, `LeanBuild`,
`LeanPackage`, `Milestone`, `Waiting`); the stores (`MemoCache`, `CompileCache`, `SourceSet`, every `new MemoCache` and `fromEnvironment`);
`mutation/catalog.toml`'s kinds; `RunCatalog.attempt` and its suites' `--cache`; `MutationRows`; `scripts/gate.sh`'s keys proof.

**Runs**, each in the foreground, one JVM at a time, no Lean build, no Gradle, nothing written to `ACHATES_CACHE` or the checkout:
- P23 again, as `p23.out` gives it: 26 ok, exit 0, the same checks (the `Sides` methods listed in another order: `getMethods` has none).
- P24 again, as `p24.out` gives it: B = A exit 0; B1 (verify's `MemoCache.class`) exit 1 naming it; B2 (`DiffCommand.class`) exit 0; B3
  (`GoldenIr.class`) exit 1 naming it; (b) on this branch prints nothing. The same five outcomes.
- `probes9r.sh` (new), sections `p23`, `p24` (the two above), `k`, `status` and `order`: about 63 CPU s, 35 s, at load 1.2 to 1.5; 0
  unexpected. Record: `tests/fixtures/review/M5-mutdeep-f2/expected/round9.txt`.

**The property.** No result key moves: every result that `main`'s install keeps under a key, f2's install computes under the same key, and
keeps the same bytes; check K shows it, so C1's step 3 reads step 2's results (item 10). MC3: a mutant's command reads below only under its
own key at the same relative path, and opens below only to read; every sub-store is derived from the one store. MC4: a command ends only
after a constant with no progress line, and the progress lines change no judgement.

**Every key, from the code.** "Built by the CLI" is what no key hashes (K's (c) compares only the seven nests):

| key (where) | what it holds | inputs chosen, or values kept, by code that no key hashes |
|---|---|---|
| `conformance-result/1` (`Harness.java:190`) | op; the case file's bytes; the rows' lines (case, profile, seed); profile; seed; `<jdk home>/release`; `lean-toolchain` and `lake --version`; `RuntimeKey` (`AchatesExec.lean`, `AchatesExec/**.lean`, the three Lake files) and `lean/Conformance/**.lean`; the jars of conformance, value, asm | `ConformanceCommand:165-168`: the cases directory, the JDK home, profile and seed; RunCatalog's command line |
| `ground-truth/1`, `value-vectors/1` (`:215`, `:418`) | op, rows, JDK, harness; the vector file's bytes, Lean, runtime and runner, harness | as above |
| `diff-result/5` (`Diff.java:158-191`) | the jars of diff, conformance, value, jvmrun, verify; method; writes; shape; `HeapMonitor.codeHash`; the class path's bytes; `lean-package`; `RuntimeKey`; Lean; the JVM; profile; seed; `timeout-ms`; `startup-ms`; the pins' lines; ranges, lengths, nullable; object inputs | `lean-package` = `DiffUnits.hash(withManifest(...))` (`DiffUnits:199`, `:506`); writes, shape, arrays = `DiffUnits.shapes`; ranges from headers; `startup-ms` = the literal `10_000` (`DiffCommand:227`, `DiffUnits:105`); `--timeout-ms` "2000" (`DiffCommand:82`), and `--generated` 50, `--gen-seed` 1, `--gen-chunk` 10 (`:61-67`), which decide the generated units; RunCatalog's command line. Not in the key at all: the model the result is computed from, `LeanPackage`'s lakefile (`leanOptions`, `:31`) and `LeanBuild.prepare`'s build and registry (`:83-92`; a method outside the registry is kept `NOT_MODELED`) |
| `jvm-run/4` (`JvmRunner.java:141`) | worker code, shape, JVM, class path, method, writes, heap check, inputs, timeout | all from `Diff`'s call |
| `evidence-witness/2` (`EvidenceJudge.java:311-318`) | kind; the jars of evidence, asm, asm-commons, jvmrun; JVM; class path; witness; the options' text (mode, primary, classes, owned and values from `OwnChecker.classify`); the targets' text | **every field and the kept bytes**: `EvidenceJudge` builds the key, `write`/`read` (`:341`, `:352`) the entry, `storable` (`:334`) whether it is kept |
| `extraction/1` (`ExtractionMemo.unitKey`, `packKey`) | the anchors' jars (ir, lift, structure, own, emit, the four ASM jars, jackson-core), `OWN_CLASSES`' nests, the JDK; compiler; class path; entries; a pack's documents | the entries: the parts active at the milestone that `Milestone.current` reads from `STATUS.md`, with `Waiting.read`'s two sections; a generated chunk's ids (`--gen-chunk`); a pack's members, the active fixtures of one directory in order (`PackagePlan`) |
| `gen` (`GenRun.java:45`) | seed, count, language, features, near-miss, the generator jar | language and features: `DiffUnits`' `KOTLIN_SEED_SET` and `SEED_SET_FEATURES` (`:377`, `:53`) |

### Findings

**F17. Check K does not show that no result key moves. It compares the bytes that the keys hash as code. But the keys' other fields, the
bytes kept under them, and whether a result is kept are decided by CLI classes that no key hashes, which f2 edits, and by `STATUS.md` and
`RunCatalog`, which (b) leaves open.**
- *Where.* Item 6, "Check K: no result key moves, by mechanism"; item 10, "f2 moves no key (K), so step 3 reads step 2's results by their
  keys whether f2 merges before or after step 2"; item 1's table, "the code it holds"; MC3's last bullet, "No class of a hashed module
  changes, and K (step 1) shows it"; "Unchanged", "'No result key moves' now holds by mechanism"; step 1's paths, "'No class that a result
  key holds changes' above becomes check K".
- *The scenario* (`probes9r.sh`, `k` and `status`).
  - B4 is A with one constant of `EvidenceJudge.class` changed: the key's kind, `evidence-witness/2` to `/3` (`:312`), as a builder bumps it
    when it changes the kept form. KeyCode A B4: exit 0, "K: the code that the keys hash is the same". Then `achates evidence` of
    `ownership/OwnMoveTwice.java` (REJECT only: no unit, no Lean), four times over one store. A keeps 6 witness runs. A again reads all 6.
    B4 computes and keeps 6 more (12): every evidence key moved. A again adds nothing.
  - B5 is A with the differential's `startup-ms` changed, `10_000` to `10_001`, in `DiffCommand` and in `DiffUnits.config`. KeyCode: exit 0.
    `startup-ms` is a field of `diff-result/5` (`Diff.java:169`), so every differential key moves. Read from the code; the end-to-end run
    needs Lean.
  - `STATUS.md`: two roots differ by one line above the token line, an old `**Milestone:** M4` header line, as two merges brought one back
    at M4-S1 (item 6 there; `STATUS.md:319`). `achates fixtures golden` of `kotlin/spec/KtIntrinsicsCheckNotNull.kt` (an M3 part, an M5 part)
    reads milestone M5, then M4: a second extraction is kept, so the key moved (the M5 part's entries left). On a branch that changed only
    `STATUS.md`, K (b)'s line prints nothing.
- *The classes, from the code.*
  - f2's paths (item 3) edit `DiffCommand` (the decorator, `--cache-below`, MC7's line, all beside `Diff.Config` at `:226-228`),
    `ConformanceCommand` (the pool, beside `Harness.Config` at `:165-168`), `EvidenceCommand` (the decorator, beside `DiffUnits.config`),
    `EvidenceJudge` (judged-method lines, MC7's counts: in the class that makes the whole evidence key, its entry and its `storable`) and
    `LeanBuild` (MC4's job lines, MC6's classifier: in the class that builds the model and lists the registry).
  - K's (c) compares none of them, and (b) excludes `frontend/cli/src`. The same holds for `DiffUnits` (shapes, `lean-package`, generated
    ids; f2 says "none edited", but K would not see it), `LeanPackage` and `Rewrites.NONE`.
  - Not code: `STATUS.md` (`Milestone.current` takes the first `**Milestone:** M<n>` anywhere; the "Waiting fixtures" and "Done this
    milestone" lines decide the active set and so a pack's members). `mutation/RunCatalog.java` writes the control's command line: the
    profile it passes, and `--timeout-ms`, `--generated` and `--gen-chunk` by what it passes or leaves to the defaults, are key fields. (b)
    excludes both.
  - KeyCode finds the nest-hashed classes in B's sources only. If the branch removes a `nestHash(X.class)` call, X leaves the comparison
    while the near-miss key moves. A minor point.
- *What it does.* A moved key gives no wrong verdict: a miss computes. But item 10's order and item 7's costs rest on K. If f2 moved a key,
  step 3's deep control (MC1) would compute again what step 2 kept: the deep differential alone is about 10,330 CPU s. That is what K was
  meant to rule out, and "f2 does not hold step 2" would then rest on nothing measured. A changed kept form or model under an unmoved key is
  worse: `EvidenceJudge`'s `write`, `read` or `storable`, or `LeanBuild`'s registry or build. MC1's control writes S2, the shared store, with
  f2's CLI under `main`'s keys, and `main`'s runs and every mutant (MC3) then read results that `main`'s CLI would not compute. K passes
  all of this. Nothing that f2 plans is such a change, as far as the form says; the point is that K cannot tell.
- *The smaller change.* A measurement in K, as the gate already does for the runtime (`gate.sh --prove-keys`, `keys_runs` and
  `keys_stale`, M3-T13d), with f2's CLI as the plant: **K (d)**.
  - With `main`'s install, run into a fresh store the smoke commands whose CLI f2 changes: `conformance --ops all`, `diff --method all` over
    a few fixtures in two directories plus some generated programs, `evidence` over fixtures of each kind (`monitor`, `diff+monitor`,
    static), and `fixtures golden`.
  - f2's install over a copy of that store keeps every result: each row `(memoized)`, and no new entry under `conformance/`, `diff/`,
    `evidence/`, `extract/` or the top.
  - f2's install on an empty store gives the kept results (`keys_stale`).
  - (b) keeps `STATUS.md` open only while `Milestone.current` and `Waiting.read` give the same answer on `main`'s and the branch's.
  - RunCatalog's control lines equal `gate.sh`'s deep lines in their key fields.

  A few CPU minutes, once before the review request, and again for each merge in item 10's window. Then K measures "no key moves" instead
  of reading it from a list.
- *Likely again?* Yes, of this kind. It is rounds 6 to 8's reading (by class) in a new form (by hashed bytes): "no key moves" is read from
  a list of what the keys hash, while the keys are built from fields and kept values that other code decides. A measurement does not
  depend on a list.

**F18. MC4's conformance progress line is two lines in one sentence: "an operation's `--mutation-rows` line as each completes", and a line
"with a tag of its own that no rows, summary, `mutation-result` or closing line has", never read for a judgement or compared by MC2.**
- *Where.* MC4, after round 8: "each line written only with `--mutation-rows`, with a tag of its own that no rows, summary,
  `mutation-result` or closing line has: *conformance:* an operation's `--mutation-rows` line as each completes". Item 5: "It writes an
  operation's `--mutation-rows` line on standard error as each returns", and "Each has a tag of its own ..., which no rows, summary,
  `mutation-result` or closing line has. None is read for a judgement or compared by MC2". An operation's `--mutation-rows` line is its
  `mutation-result` record (`MutationRows.java:56`). RunCatalog reads it (`attempt`, `RunCatalog.java:3150-3172`), and MC2 (a) compares it
  ("the `--mutation-rows` line").
- *The scenario* (`probes9r.sh`, `order`; `tools/Order9.java`). `Harness.runOperation` runs on a pool of 4, as item 5 words it. 4 is
  `ConformanceCommand`'s default here, min(4, processors). Nine operations are submitted, `jdk_arraycopy_i` first.
  - The results come in the order given.
  - The lines "as each returns" come `[imul, iand, iadd, jdk_arraycopy_i, ...]` on a fresh store, and `[imul, iadd, iand, ior, ...]` on the
    same store with all nine kept.
  - Read the first way, the records are written as each returns. `attempt` reads them in line order, so `rows_to_first_mismatch` and
    `first` depend on the threads, and the verdict memo keeps them. MC2 (a)'s comparison of a computed stand-in with a kept control then
    differs in order, which stops the run with exit 2 unless the comparison goes by operation.
  - Read the second way (a progress line with its own tag, and the records as today, after the run, in the order given), nothing changes.
- *What it does.* No verdict is wrong, and no key moves. The builder has been told not to improvise where the form disagrees, so it stops
  here. Under the first reading, the observations and MC2 vary with the threads.
- *The smaller change, one sentence:* "conformance: a progress line with its own tag as each `runOperation` returns, in its pool thread;
  the `--mutation-rows` records stay as today, in the order given, after the run".
- *Likely again?* Not of this kind.

### Notes (not findings)

- **N43** (S2's invariant). Item 4's reason, "which the tier kept under the same key from the same inputs: the store's invariant", holds only
  if every writer of S2 computes the same bytes for a key. In the agent image S2 is `/cache/achates`, which every worktree shares. A branch
  whose unhashed CLI code changes a kept value (F17's second half) writes it there under `main`'s keys. Today RunCatalog's suites run on a
  scratch store of the invocation (`RunCatalog.java:988`, `:1036`, `:1467`); under MC3 every mutant reads S2 below. Not a finding of this round: S2 as
  the lower layer dates from the redesign (round 2), and the tier already relies on it. F17's K (d) covers f2's CLI, not another branch's.
- **N44** (the layer's listing, and "READ alone"). The form gives `newDirectoryStream` as "the union of the two listings", but not what it
  yields.
  - A layer's own stream yields default-file-system paths, through which any later operation reaches below directly. On Linux it is a
    `SecureDirectoryStream`, whose `deleteFile` and `newByteChannel` act on below's directory. P23's prototype returns `dir.resolve(name)`
    in a plain stream, as it should. Today no caller writes through a listing of the store, `CompileCache.copyTree` would fail loudly
    (`ProviderMismatchException` at `from.relativize(p)`), and the self-test's "below unchanged" catches a write.
  - Likewise "a channel opened with `READ` alone": `Files.readAllBytes` (`MemoCache.get`) opens with no option at all. P23 counts the
    empty set as a read. A literal reading makes every read below a miss, which the self-test's "MC3 reads below" catches.

  Worth a word in the form; not a finding.
- **N45** (the generator's entries). `DiffUnits.generated` runs `GenRun.run(..., store)` on the top store (`DiffUnits.java:391`). So the
  `gen` entries lie at the top beside the JVM runs, layered by construction. The self-test's list of sub-stores should name them.
- **N46** (K's A). Step 1 builds A by `git restore --source=main`, while item 10 says "`main` at the branch's last merge of `main`". If
  `main` has moved since (M5-F3b-f2's `GoldenIr` edit merges before step 2), A mixes `main`'s newer CLI sources with the branch's older
  modules. (c) then reports `main`'s own change as the branch's, or A does not build. Fail-safe; the merge base is what is meant.

### What did not break the form

- **MC3's mechanism** (P23 again: 26 ok, exit 0).
  - Every sub-store of the commands a mutant runs is made from the one store by `resolve`:
    - `diff/`: `DiffCommand:226`, `DiffUnits:104`;
    - `extract/`: `ExtractionMemo:97`, through `GoldenIr.extract` and `DiffUnits:465`;
    - `evidence/`: `EvidenceJudge:54`;
    - `conformance/`: `ConformanceCommand:166`;
    - `compile/`: `CompileCache:25`, through `SourceSet` from `store.root()` (`DiffUnits:421`, `FixturesCommand:201`);
    - the JVM runs and `gen` at the top.
  - The stores made from the variable alone (`GenCommand:53`, `NearMissCommand:42`, `JvmRunCommand:79`), and `AffectedCommand`'s, are not
    among a mutant's commands.
  - No code turns a store path into a `File`, a URI, a real path or a child's argument. Every `toFile`, `toUri` and
    `ProcessBuilder.directory` in the CLI and in the verify, diff, conformance, jvmrun, evidence and fixture modules takes a root, a jar, a
    class path or `lean/`.
  - A name below is its key's digest at the same relative path. Entries appear by a link (`MemoCache`) or a rename (`CompileCache`).
    `put`'s `createDirectories`, `createTempFile`, `createLink` and its fallback (`exists`, `move`) resolve as the form says (P23).
- **What a mutant reads below under its own key.**
  - Runtime and jdk replace-defs change `AchatesExec/**`, which `RuntimeKey` holds in every key that reads the runtime.
  - The java-patch components (lift, structure, own, emit, ir; there is no kotlin module) are all among `CODE_ANCHORS`. So every extraction
    key moves, and the differential's keys hold what reaches them (`lean-package`, writes, shapes).
  - Rewrites keep and read no extraction (`ExtractionMemo.of`: `rewrites.active()`), and their Lean is in `lean-package`.
  - The JVM-side keys (`jvm-run/4`, `ground-truth/1`, `evidence-witness/2`) run no planted code. The one checker output that the witness
    reads (owned, values) is in its key's options.
- **MC4.**
  - The decorator writes a line after every `jvm`, `model` and `objectInput` call and every `endUnit`. `Diff` calls `endUnit` in a
    `finally` for every unit, stopped ones included, and the `objectInput` calls come before the store lookup. A hit makes no call, and its
    time lies inside one unit.
  - The time before `Diff.run` (extraction, packs, and the generated programs' gen, javac and lift) has no line under the old form either.
  - A call that never returns writes no line, so the limit ends it. `Diff`'s pool is not daemon and `Harness`'s is; neither outlives the
    limit.
  - The pool's results come in the order given, with the first failure in that order, as `Harness.run` gives them (`Harness.java:139-157`;
    `Order9` in both runs).
- **K's (a) and (c), as far as they go.** P24 again gives the same five outcomes. KeyCode compares a superset of what `Hashes.code`,
  `HeapMonitor.codeHash`, `ExtractionMemo`'s anchors and `GenRun` read. (a) cannot differ by construction (A and B share the tree outside
  `frontend/cli/src`) and rests on (b), as item 6 says.

**For the person.** Round 9 finds two things, so the form goes back to you. The interim rule holds until f2 merges.
- **F17** (check K) is the class of the contradiction this round exists for, now in K.
  - It gives no wrong verdict from a moved key, and has a smaller change: K (d) measures that f2's CLI reads every result `main`'s kept
    and computes the same ones fresh, as the gate's keys proof already does for the runtime.
  - Without it, a key that f2 moved would pass K. Step 3's control would then compute again what step 2 kept (deep differential about
    10,330 CPU s), and item 10's "f2 does not hold step 2" would be unproven.
  - A kept form or model changed under an unmoved key would put f2's results into the shared store under `main`'s keys.
  - It is likely to recur until K measures instead of listing.
- **F18** is one sentence about conformance's progress line. No verdict is wrong and no key moves; as written, it stops the builder.
- **May the builder build MC3 and MC4 as now written?**
  - MC3: **yes.** The layered file system, its derivation by `resolve`, and its tests hold; N44's two words would help.
  - MC4: **yes** for the differential's `Sides` decorator and evidence's judged-method lines. **Not** conformance's progress line, until
    F18's sentence is chosen.
  - Neither depends on F17. F17 is about step 1's acceptance (K) and item 10's order. With K as written, the builder's K run proves less
    than the form says; K (d) or the person's acceptance of that risk comes before the review request.

## Step 0, round 8 (reviewer, 2026-10-11): round 8's form, the person's fifth

**What was read.** Decisions "M5-mutdeep-f2, the person's answer after round 7" and "M5-mutdeep-f2, round 8's form", read with round 7's
item 2 (b) to (e) and table C; `plan/M5-tasks.md` at `0959cb6c` (MC5 (a), "Complete by enumeration", step 1's acceptance, round 8's
questions); `docs/notes/m5-mutdeep-f2-r8/` (`probes8.sh`, `probes8.out`) and round 7's `L7.java`; `mutation/RunCatalog.java` where the
self-test runs git and the launcher check (`checkoutKeyChecks`, `launcherChecks`, `codeKey`, `run`); `bin/achates`; `scripts/gate.sh`'s
self-test step.

**Runs**, each once, in the foreground: the architect's `probes8.sh` (2 s; 0 BAD; P20's listing identical to round 7's, 26 calls of
`run`; load 0.9 to 1.2): `expected/step0-r8-probes8.txt`. `probes8r.sh` (new, a few seconds, no JVM): `expected/round8.txt`.

**The property.** Every command and in-JVM tool that MutateCommand and RunCatalog start is a row of table C, and each command's
environment is exactly one class's, E_L, E_D(o, s) or E_G, built from nothing by the one function with every value's source named; the
self-test's rule lists exactly the three classes' names; and each row runs in its class in the agent image.

**The questions, and the answers.**
- *Does E_G hold by the form's own rule?* Yes. Its names are E_L's (`PATH`, `LANG`, each `LC_*`) and the two git variables, nothing else.
  Its values come from table L's constant, RunCatalog's own environment (which C1 copies from the CLI's: the self-test too runs through
  `bin/achates mutate --self-test`, `gate.sh` line 1138) and two constants of the source. P22's `L7.java` builds it so: environment
  cleared, `TABLE_L` and the two variables. The self-test's rule lists both names (P21: `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_NOSYSTEM` by E_G,
  `ACHATES_NO_REBUILD` by E_D, no name by no class).
- *A command of table C whose variables are not exactly one class's?* None. Checked against the decision's text, not P21's typed table:
  C1 to C3 E_L; C4 to C11 E_D(o, s), their children inheriting (item 2 (b)); C12 in-JVM under E_L; C13's git E_G, its javac in-JVM under
  E_L, f6's launcher check E_L, the stand-ins each in their row's class. The one command of the self-test that row C13 does not list,
  `codeKey`'s `git ls-files` in the self-test's own repository, is call site 1672, which item 2 (d) maps to C2: E_L, one class (N42).
- *A class that no row names?* None: E_L (C1 to C3, C12, C13), E_D (C4 to C11), E_G (C13's git).
- *Where the self-test's rule and table C disagree?* Nowhere. The rule is the union of the three classes' names; the one function gives
  each command one class whole, so no mix of two classes can pass through it. The plan's MC5 (a), "Complete by enumeration" and step 1's
  acceptance say "no class" and name E_L, E_D and E_G; no "two classes" or "neither class" is left in f2's form.
- *Does row C13 run in its final environment in the agent image?* Yes. `git init -q --template=`, `git add`, `git commit` in E_G by
  `env -i`: exit 0 each, only `.git/config` read; `L7.java` in table L's launch: C13's git, its javac and f6's launcher check (exit 2 with
  its message) ok, with C1 to C3 and C12; exit 0. `probes8r.sh`, `keys`: `main`'s key-check sequence on one repository (git in E_G,
  `codeKey`'s `ls-files` in E_L): every exit 0, the untracked pin listed, the ignored file not, the same listing in E_G.
- *N40 as taken?* It holds: one name, `$ELAN_HOME/toolchains`, else `$HOME/.elan/toolchains`, else exit 2. elan's own default also
  falls back to the passwd home when `HOME` is unset or empty (`probes8r.sh`, `elan`); there the form stops with exit 2 and gives no
  verdict. In the image `ELAN_HOME` is set.

### Findings

None.

### Notes (not findings)

- **N42** (the builder's reading of C13). The self-test's key checks run git in two classes on one repository: `init`, `add` and `commit`
  in E_G (row C13), and `codeKey`'s `git ls-files -co --exclude-standard` in E_L, because `codeKey` is C2's call site. That is the right
  class for it: the checks then test the key with the run's own listing environment. E_G's reason (no system gitconfig read in any image)
  covers the three commands that write, not the listing; like the run's C2, the listing reads a system gitconfig where one exists. Row
  C2's working directory names only the checkout; the self-test's call runs it in its temporary repository.

**For the person.** Round 8 finds nothing. The builder's step 1 may start, from `main`'s code after M5-mutdeep-f6 (`dd54dd5c`, merged at
`b759dfc0`), on round 8's form. The interim rule holds until f2 merges. C1's step 2 can start now.

## Step 0, round 7 (reviewer, 2026-10-11): round 7's form, the person's fourth

**What was read.** `plan/M5-tasks.md` at `e780f70f` (round 7's marks, round 7's questions, step 1's list); `docs/decisions.md`, "M5-mutdeep-f2,
the person's answer after round 6" and "M5-mutdeep-f2, round 7's form" (items 1 to 7, table C); `plan/C1.md`, "Amended at M5-mutdeep-f2,
round 7"; `docs/notes/m5-mutdeep-f2-r7/` (`probes7.sh`, `probes7.out`, `L7.java`, `Keys7.java`, the README); the code at `e780f70f`, which
is `main`'s at `dd54dd5c` for it: `mutation/RunCatalog.java` (`run`, `internalType`, the self-test's `checkoutKeyChecks`), `MutateCommand`,
every process start and environment read of the 21 main source trees, `bin/achates`, `scripts/gate.sh` (`install_step`, `tier_deep`); and
the constant pools of `jdk.compiler`'s classes.

**Runs**, each once, in the foreground: the architect's `probes7.sh` (41 s; 0 rows BAD; P20's listing identical to `probes7.out`; load 7.4
to 8.8); `probes6.sh` (round 6's outcomes; only line numbers, the listing's count and `HEAD` moved); and `probes7r.sh` (new; 29 s, about
47 CPU s; sections `keys`, `rows`, `classes`). Records: `expected/step0-r7-probes7.txt`, `expected/step0-r7-probes6.txt`,
`expected/round7.txt`. Every store the probes used was a new private one; nothing wrote `ACHATES_CACHE`.

**The property.** Round 6's, with round 7's rules: every process and in-JVM tool that MutateCommand and RunCatalog start is a row of
table C, whose environment is exactly one of two classes built from nothing, every value with its source, and which runs in it in the
agent image; javac's input family I comes from the running javac by rule R, so that javac's report of an input, an output or a location
never reads "does not compile"; and no command of a run runs Gradle.

**The questions, and the answers.**
- *F14: a key of the running javac that names an input, an output or a location, that `plant`'s compile can give, and that R leaves
  out?* None. Of the 561 keys outside I, those that javac's class-file, file-manager, option and platform code reports (`tools/Scan7.java`,
  by each key's factory name in each class's constant pool) are: `cant.attach.type.annotations` and `unknown.enum.constant` (`.reason`),
  which `ClassReader` logs with no position, so item 3 (b) of round 6 already makes them a harness error or the source's own positioned
  error decides; `illegal.char.for.encoding`, `unsupported.encoding` and `illegal.argument.for.option` (the file manager: `plant`'s options
  are fixed, and a source's bytes are the source's own); `invalid.module.specifier`, `limit.pool`, `limit.string.overflow` and
  `warnings.and.werror` (the source's text, or N's); `doclint.not.available` (no doclint).
- *A key of the source's text that R takes in?* P19's two, and `cant.access` when a patch removes or renames a class that another
  component's jar names (javac reports it at the use). Each turns "does not compile" into a harness error, never kept, as item 1 (e) says.
- *Does the self-test's comparison fail on the pinned JDK?* No. P19 again: 660 keys, 99 in I, W's 48 keys in I, N's 17 outside, exit 0,
  in table L's launch, with no `--add-exports`.
- *A process or in-JVM tool that is not a row?* None. P20 again, identical. `internalType` loads with `initialize` false, so no code of the
  install runs in RunCatalog's JVM. The main code's other process starts (the adapter's `Upstream`, `RunCommand`) are reached by no
  command of a run.
- *A row whose environment is not exactly its class's?* Row C13's git (F16). Every other row: C1 is E_L, built by MutateCommand; C2 and
  C3 E_L; C4 to C11 E_D(o, s); C12 in RunCatalog's JVM, where no variable reaches `getTask`.
- *A row that does not run in its environment?* None. Beyond P18's short forms: C6, C9 (`diff`, `evidence`) and C10 on a Kotlin fixture
  (kotlinc in the CLI's JVM, its stdlib from the install) in E_D(control, a new store): exit 0 each, the private directories empty. C8 in
  its row's working directory, which P18 did not use: a built `shared/equiv` made read only, `lake env lean` in E_D(m/<id>): exit 0, and
  nothing written under `shared/equiv`.
- *A child that needs a variable that its row lacks?* None. The main code reads `ACHATES_CACHE` (in E_D) and `ACHATES_DEEP_RECORD`
  (`deepverdict`, which the CLI does not depend on). The children find `lake` and `java` on E_D's `PATH`; the toolchain's `bin` holds
  `lake`, `lean`, `leanc`, `leanchecker`, `leanir`, `leanmake`, `leantar`, `cadical`, `clang`, `ld.lld` and `llvm-ar`, none of which
  the start script or git runs.
- *What a run loses by running no Gradle?* Nothing that a verdict reads under a key that does not hold it (N41).
- *N35 to N39 as taken?* They hold. N37 is f6's `MutationRows` (`probes6.sh`, `notes`: `UNREADABLE` reads `error`).
- *Does anything that round 6 found to hold no longer hold?* No (`probes6.sh`).

### Findings

**F16. Row C13's git runs in neither class. The one function cannot give it its environment, and the self-test that the form requires
fails on RunCatalog's own source.**
- *Where.* Item 2 (b): the one function "puts exactly the class's variables", E_L "Nothing else", E_D "Nothing else". Item 2 (e): the
  self-test "fails ... on a variable name that neither class lists", and "no environment is written in two places". Table C, row C13:
  "E_L, and for git `GIT_CONFIG_NOSYSTEM=1` and `GIT_CONFIG_GLOBAL=/dev/null` (as `main`'s self-test)"; MC5 (a) says the same. Step 1's
  acceptance: "the self-test's reading of RunCatalog's own source finds ... no variable name that neither class lists".
- *The scenario* (`probes7r.sh`, `classes`). The variable names that RunCatalog gives a command today are `ACHATES_NO_REBUILD` (E_D),
  and `GIT_CONFIG_GLOBAL` and `GIT_CONFIG_NOSYSTEM` (neither class). Row C13 keeps the last two. A builder who keeps the row fails the
  rule; a builder who keeps the rule must drop the two variables or add a class, and the form says neither.
- *What it does not do.* It gives no verdict, wrong or right, and stops no run: it stops only the builder's acceptance as written. It is
  of round 7's newer parts (table C, item 2 (b) and (e)). It touches neither MC1 to MC4, nor the snapshot or its key.
- *The smaller change, one sentence; both were measured.* (1) Name C13's git environment as a class of its own, E_G: E_L plus those two
  variables, which the one function builds and the self-test's rule lists. Or (2) drop the two: in E_L, git in the image reads no system
  or global file (no `/etc/gitconfig`, no `HOME`), only the temporary repository's `.git/config`, and `init`, `add` and `commit` exit 0.
  (1) keeps `main`'s guard where a system gitconfig exists.
- *Likely again?* Not of this kind. Once the classes are what the self-test checks, a third environment cannot pass unseen, and every
  other row matches its class.

### Notes

- **N40** (a value's source, named three ways). `<tc>`'s fallback when `ELAN_HOME` is unset: the decision has `<user.home>/.elan/toolchains`,
  MC5 (a) `~/.elan/toolchains`, and P18's probe `$HOME/.elan`. elan's own default is `$HOME/.elan`. In the image, `ELAN_HOME` is set and
  `HOME` is the passwd home, so all three agree. Where they differ, the run stops with exit 2 (no toolchain), with no verdict. The builder
  takes one.
- **N41** (no Gradle). A caller who skips the launcher's staleness check (`ACHATES_NO_REBUILD=1`, or the install's own start script) runs
  and copies a stale install. The key holds its bytes, so no verdict is read under another install's key. MC2 (b) stops the run only when
  a selected java-patch component's dump differs, and the report names `HEAD`'s commit, not the install. That was so in rounds 3 to 5
  as well (phase A inherited the caller's `ACHATES_NO_REBUILD`). The tiers build the install first (`install_step`; `tier_deep` runs
  `tier_gate` first). Of the CLI that started the run, only MutateCommand's own code runs. If the person wants it, the report can name the
  install's digest.

**For the person.** F16 gives no wrong verdict, stops no run, and needs one sentence (either way above, both measured). Under the rule,
the form is rejected, the choice goes back to the person, and the builder's step 1 does not start until the person answers. The interim
rule stays. C1's step 2 can start now: round 7 is finished, and step 2 needs nothing of f2.

## Step 0, round 6 (reviewer, 2026-10-11): round 6's form, the person's third

**What was read.**
- `plan/M5-tasks.md` at `24d99e6f`: f2's form with round 6's marks, that is MC5 (a)'s launch (table L, RunCatalog's own check of it,
  `internalType` from `shared/cli`), the copy rule's walk and its byte progress (N33), the splice's record (N34), MC5 (d) with no JVM
  argument and the effect check without `--numstat` (N32), MC5 (e)'s S5 and S6, MC6's two sentences (N30, N31), MC7's counts (table S),
  when the closing line is written (N29), the part lines that an I/O failure makes, the rows' detection, javac's inputs from memory and
  its input family I; round 6's questions; step 1's list and paths; "Resources" and "Where it sits"; the rows of M5-mutdeep-f6 and f7.
- `docs/decisions.md`: "M5-mutdeep-f2, the person's answer after round 5" and "M5-mutdeep-f2, round 6's form" (items 1 to 12, tables L,
  R's new rows, S and T, family I, P15 to P17).
- `plan/C1.md`: "Amended at M5-mutdeep-f2, round 6".
- The code at `24d99e6f`, which is `main`'s at `ef648c1a` (f4 and f5 merged) for these files: `mutation/RunCatalog.java` (`run`, phase
  A's `--version`, `suiteOutcome`, `judge`, `judgePatch`, `internalType`, `patchProblems`); `frontend/cli` (`MutateCommand`,
  `PipelineFailures`, `GoldenIr.unit`, `DiffUnits`' part and chunk failures, `DiffCommand`, `EvidenceCommand`, `EvidenceJudge`,
  `MutationRows`); `frontend/diff` (`Diff.run` with the stop at the first mismatch, `Fingerprints`); `frontend/conformance`
  (`BatchProcess`, `Harness`, `Verdict`); `frontend/verify`'s `MemoCache.put`; `frontend/fixture`'s `Compilers`; `scripts/gate.sh`
  (`tier_gate` with `GATE_FRESH`, `tier_deep`); the checkout's `bin/achates` and the install's start script.
- The tools as the image has them: JDK 21.0.12.1 at `/opt/java/openjdk` (not on `/usr/local/bin:/usr/bin:/bin`), the toolchain
  `leanprover--lean4---v4.34.1`, git 2.43.0. 4 visible cores. The host was loaded (1-minute load 10 to 14) by builders' runs.

The probes are round 5's `probes5.sh`, again, and `probes6.sh` (new), with five helpers, `tools/Keys6.java`, `tools/L6.java`,
`tools/Check6.java`, `tools/Tmp6.java` and `tools/Scan6.java`. Each ran once, in the foreground, alone: `probes6.sh` in 65 s of wall time
and about 31 CPU s, with no Lean build; `probes5.sh` in 88 s and about 22 CPU s, with its cold build of `lean/`. Their records are
`expected/round6.txt` and `expected/step0-r6-probes5.txt`. The README of the set describes the probes.

**The property.** Round 5's, with round 6's rules:
- A mutant's verdict is the verdict of its own planted bug.
- Every byte that reaches a verdict is the snapshot's, or in the key by rule. The code that judges is the snapshot's
  `mutation/RunCatalog.java`, compiled against nothing but the JDK, in a launch whose every input is named (table L).
- A verdict, a kept control and a stand-in's pass come only from the judging tool's own closing line, whose counts set the failures of
  the code (table S) apart from the harness's. javac's report of an input, an output or a location is never a refusal of the code.
- A command is ended only when it has stopped making progress. And the form, as written, runs on `main`'s tools in the image.

**The questions of round 6, and the answers.**
- *F9, table L: an input of the launch that table L does not name, or that reaches the code that judges or a verdict otherwise than
  through table L's values?* F15. Before round 6, RunCatalog's commands of phase A inherited the CLI's environment. Table L takes it
  away and moves two of its settings to program arguments (`ACHATES_CACHE`, `ELAN_HOME`). `JAVA_HOME`, which the one command of phase A
  that runs the install needs, is neither named nor moved, so `bin/achates --version` cannot start. Nothing else: the source launcher,
  the JVM and javac read what table R's new rows say (section `launch`; P15 holds).
- *A launch that is not table L's and passes RunCatalog's check?* Two, neither a finding (N35): one whose `PATH` has another directory
  first (the check reads names; `tools()` keys `PATH` by value), and one whose class path holds a class of the unnamed package that
  shadows what the check calls (an install older than f2; the check's own exit 2 became 0, measured). The launch's guarantee is
  `MutateCommand`'s.
- *A read that the JVM or javac makes on RunCatalog's behalf missing from table R?* None that reaches a verdict. `plant`'s javac at
  `--release 21` also opens `lib/ct.sym` once (in `java.home`, S4), in `JDKPlatformProvider`'s static initializer, which catches a
  failure to read it. Whatever `--release 21` then gives has no position, so (b) makes it a harness error. `java.home`'s other files are
  S4, as item 2 says.
- *A class loaded from outside the runtime image and `shared/cli`?* None. No jar of the install has a `Class-Path` manifest entry, so a
  `URLClassLoader` over `shared/cli`'s jars with the platform loader as parent reads nothing else (section `tmp`).
- *F10: a file that `plant`'s javac opens other than the runtime image; a failure to read, to write or to run that gives "does not
  compile"; a diagnostic outside family I that such a failure gives at a position, or a key of I that the pinned javac lacks?*
  - With its sources and class path in memory, javac reports a machine's failure at a position only as `cant.access` (in I). A failure
    with no position is a harness error by (b). `JavacTaskImpl` swallows an exception thrown after an error was reported and returns
    false; the reported error is then the source's own, so "does not compile" stays true.
  - Two names of I are not keys of the pinned javac, and I misses keys of its own kind (F14).
- *F11, table S: per suite, a failure of a unit that is not the code's counted in `fail`?* None in the table as written. A worker's death
  is `error` (`probes5.sh`, section `suite` (3)). Both part writers of the differential (`GoldenIr.unit` and `DiffUnits`' generated
  chunks) put every caught refusal and `IOException` through `PipelineFailures.root`, so item 4 (c)'s change reaches both. A conformance
  batch whose JVM side crashes is an operation's `error` even when the killed row left part of a line (N37).
- *A path on which a command writes `pass` or `fail` other than item 4 (b)'s?* None. `Diff`'s stop at the first mismatch stops on a
  `fail` only, lets a unit in flight end, and starts no unit after; `pass` needs every unit judged.
- *A timeout or crash row that still reads `oracle`?* Not under today's `MutationRows`, which reads the verdict `unreadable` as `error`.
  Item 4 (d)'s "by the value format instead" must keep that clause (N37).
- *F13, item 5: a JVM argument of a run's CLI JVM other than the start script's own, or an entry of MC5 (d) that becomes one?* None. The
  start script adds `-classpath` and `DEFAULT_JVM_OPTS` (empty), and no variable of MC5 (d) is one it reads as options.
- *A use of `/tmp` or the passwd home that table T misses, or that reads what another command or run made?* None in the 21 main source
  trees and RunCatalog (grep). The libraries that the commands run in-process were not enumerated by the decision. A probe of kotlinc,
  ECJ and javac in-process, with a private `java.io.tmpdir` and `user.home`, wrote nothing to either; the Kotlin compiler loads classes
  that read both (N36).
- *N29 to N34 as taken?* N29 holds (above). N30 holds, with a wording (N39). N31 and N34 hold. N32: `patchProblems` reads the `diff
  --git` headers and refuses every header that adds, removes, renames or re-modes, so its paths are the files that a taken patch changes.
  N33 holds with a wording (N38).
- *`main` after f6: a harness failure that `main`'s runner still keeps as a catch?* None found outside the suites' own rows, given f6's
  items as written. Today (f5 merged, f6 not yet) the worker's death is still kept as `caught` by `judgePatch` (`probes5.sh`, `suite`
  (3)), which is f6's item (i). A part line that an `IOException` made is not kept on `main`: a `diff` that ends before any run writes
  no summary line, so `suiteOutcome` gives a harness error.
- *C1's split: can step 3's deep control read a result that step 2 did not compute under that key, or pass where the tier's own step
  would have failed?* No. `make deep` uses the caller's `ACHATES_CACHE` (`GATE_FRESH` only makes the steps run again). `MemoCache.put`
  keeps the first writer, so no later write replaces a result of step 2's. `evidence`'s deep differential uses `diff`'s keys (the same
  default seed and timeout). The control is the tier's command; its closing line is stricter than the tier's exit. A miss is computed,
  which is slower, not wrong.
- *Does anything that round 5 found to hold no longer hold?* No. `probes5.sh` gives round 5's outcomes, except where f5's merged code
  now reads them: `judge` and `judgePatch` give a harness error for a pack's L2 (F12 closed), and `judgePatch` for a diff that ends before
  any run.

### Findings

**F14. Family I names two keys that the pinned javac does not have, and leaves out keys of its own kind. The self-test that the form
requires fails on the pinned JDK.**
- *Where.* The decision "M5-mutdeep-f2, round 6's form", item 3 (c), and MC7's javac row: "no diagnostic of any kind has a key of
  javac's input family I", with I "the whole list" of "every key of the pinned javac that names a file, a path, a location, a class file,
  an output or a processor". And: "The self-test reads the running javac's keys and fails when a name of I is not one of them, so a
  renamed key fails the self-test, not the rule."
- *The scenario.* Read the running javac's keys (`tools/Keys6.java`, `probes6.sh` section `keys`). Two names of I are not keys:
  `compiler.err.locn.bad.module` and `compiler.err.locn.module`. The keys are `compiler.err.locn.bad.module-info` and
  `compiler.err.locn.module-info.not.allowed.on.patch.path`: the names were cut at the hyphen. So the self-test fails on the JDK that
  the form pins, as written, and the builder cannot make it pass without changing the decision's list.
- *Its own kind left out.* Read with the hyphen, the pinned javac has 501 error keys and 159 warning keys (P16 says 156). Keys that
  name a path, a location, an archive or an output and are not in I: the two above; `compiler.err.multi-module.outdir.cannot.be.exploded.module`
  (an output; the hyphen again); `compiler.err.invalid.path` (I has only the warning); `compiler.err.no.zipfs.for.archive`;
  `compiler.err.duplicate.module.on.path`; `compiler.err.file.sb.on.source.or.patch.path.for.module`; `compiler.err.file.patched.and.msp`;
  `compiler.err.not.in.module.on.module.source.path`; `compiler.err.no.source.files`; `compiler.warn.source.no.bootclasspath`;
  `compiler.warn.source.no.system.modules.path`.
- *What it does not do.* With `plant`'s options and its inputs in memory, none of the keys left out is given at a position in a source of
  the plant's tree: they belong to module and path options that `plant` does not pass, and a diagnostic with no position is a harness
  error by (b). So no verdict is wrong; the form, as written, cannot be built.
- *The class.* An enumeration copied from a tool's reading of the JDK, not checked against the JDK whole. F14 is of round 6's newer parts
  (MC7's javac row, round 6), and touches neither MC1 to MC4 nor the snapshot's key.
- *The smaller change.* Take I from the running bundle with the hyphen (`Keys6`'s list), add the keys above, and keep the self-test. Or
  state I by a rule over the bundle (its keys whose message takes a file, a path or a location argument) that the self-test computes and
  prints, so that the list and the JDK cannot part.

**F15. Phase A's `bin/achates --version` runs in RunCatalog's own environment, which round 6 made table L's. That environment has no
`JAVA_HOME` and no `java` on its `PATH`, so the install's start script exits 1, and every run stops with exit 2 before its snapshot.**
- *Where.* MC5 (a): "Then it runs `bin/achates --version`, in its own environment, as today: it is the one command of the run that may
  run Gradle." Table L: RunCatalog's environment is "built from nothing, `PATH=/usr/local/bin:/usr/bin:/bin`, and `LANG` and every
  `LC_*` variable as the CLI has them", and "RunCatalog inherits nothing else". MC7: the commands of phase A give no judgement, "each goes
  on only on exit 0 ... anything else stops the run with exit 2". `main`'s `RunCatalog.run` gives a command RunCatalog's environment
  with nothing added (line 2857), and phase A calls it with `Map.of()` (line 237).
- *The scenario* (`probes6.sh` section `phasea`, in this checkout, in table L's environment): `bin/achates --version` exits 1 with the
  start script's "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH." In the image, `java` is at
  `/opt/java/openjdk/bin`, and none of `/usr/local/bin`, `/usr/bin`, `/bin` holds one. With `JAVA_HOME` added, the same command exits 0
  (`achates 0.1.0`). Phase A's three other commands run in it: `git ls-files` (21,152 paths), `git rev-parse HEAD`, and the toolchain's
  `lake --version`. So every `achates mutate` but `--self-test`, `--check-patches` included, stops at phase A with exit 2. A stale
  install fails the same way: the checkout's `bin/achates` runs `./gradlew`, which needs `java` too.
- *The other reading does not run either.* Item 1 (b) says "Each command's own environment is MC5 (d)'s". Read for phase A,
  that gives `--version` `JAVA_HOME`, but also `ACHATES_NO_REBUILD=1`, under which the checkout's `bin/achates` never rebuilds (its line
  21). So "the one command of the run that may run Gradle" would not, and a stale install would be copied to `shared/cli` and keyed as
  the snapshot's code. And with a private, empty `HOME` and no `GRADLE_USER_HOME`, a Gradle that ran would start from nothing.
- *The class.* F13's: an environment that the form gives a command, refused by the tool that runs in it. Here it is the launch's
  environment, which phase A's commands inherit. Table L names what RunCatalog takes from the CLI's environment as settings (`ACHATES_CACHE`,
  `ELAN_HOME`) but not what its commands took from it: `JAVA_HOME` for the install, and Gradle's own variables (`GRADLE_USER_HOME` and the
  container's) for a rebuild. F15 is of round 6's newer parts (table L) and of one sentence of MC5 (a) written at round 3. It touches
  neither MC1 to MC4, nor the snapshot, its key or S1 to S7.
- *The smaller change.* Name the environment of each of phase A's four commands. For instance, `MutateCommand` runs the checkout's
  `bin/achates --version` itself, in its own environment, before the launch (it is the CLI, and the install that this makes is copied to
  `shared/cli` and keyed by its bytes, as now), and RunCatalog's phase A keeps `git` and `lake --version`, which run in table L's
  environment. Or table L passes `JAVA_HOME` (and Gradle's variables) as program arguments, and RunCatalog gives `--version` exactly those.
  P17 ran MC5 (d)'s environment, after the snapshot; a probe of phase A's commands in table L's environment would have shown this.

### Notes (not findings)

- **N35. RunCatalog's check of its own launch is not what makes the launch table L's.**
  - It reads the environment's names, so a launch whose `PATH` puts another directory first passes, and a bare `git` runs from there
    (`probes6.sh`, `launch`, "not table L's (1)"). `tools()` keys `PATH` by value, so such verdicts are kept apart, and the git found is
    not S4.
  - It is compiled against the launch's class path. Launched with no `--class-path` from a directory that holds a `System.class` of the
    unnamed package (what an install older than f2 does, from the checkout), the stand-in check fails and its exit 2 becomes 0 ("not
    table L's (2)", measured). That is F9's own state; item 1 (c)'s "whatever started it" holds for launches whose class path holds no
    such class.
  - The guarantee is `MutateCommand`'s launch. The sentence should say so, and the check should compare `PATH` by value.
- **N36. Table T covers the main code, not the libraries that the commands run in-process.**
  - The Kotlin compiler, run in-process by `fixtures build` and by the differential's generated programs, loads IntelliJ's `PathManager`
    (which names `user.home` and reads variables), `FileUtilRt` (`java.io.tmpdir`, `createTempFile`, `deleteOnExit`) and kotlin-stdlib's
    `createTempFile` (`probes6.sh`, `tmp`). In-process kotlinc, ECJ and javac with a private `java.io.tmpdir` and `user.home` wrote nothing
    to either. Whether those methods run, and what they read, was not measured.
  - S6's measurement: in the agent containers the passwd home holds the session's own `.claude.json` and `.claude/`, which change while
    a session runs. "Names, sizes and times the same before and after MC2" has to leave them out, or be made where no session runs.
- **N37. A pipe's last line without its newline.** `BufferedReader.readLine` returns the part of a line that a killed writer left
  (measured: `{"v":"achates-value/0.1","ok":{"t":"int","v":4`, exit 137). In `BatchProcess` the killed row is then that part, read as
  `unreadable`, and the crash line comes on the next row. So a mutant's catch whose process was killed mid-line has `unreadable` as its
  first failing row. `MutationRows` reads that verdict as `error` today; item 4 (d)'s detection "by the value format instead" must keep
  that clause, or such a catch reads `oracle` (a detection, not a verdict).
- **N38. N33 (a)'s "a kind is never read in one call and the path opened in another".** With `SecureDirectoryStream`, a file's kind is
  read by name (`fstatat`) and the file opened by name (`openat`); the JDK has no `fstat` of an open file's channel. The race that remains
  is harmless: `O_NOFOLLOW` refuses a link, a FIFO's open blocks into the byte limit, a socket's open fails, and a hard link's bytes are
  what the snapshot copies and hashes. A wording.
- **N39. N30's "a failure gives a key that misses".** `Fingerprints.capture` returns `lake --version`'s output whatever its exit, so a
  killed `lake --version` gives `<toolchain>; ` for every such failure, and a result kept under it is read by the next one. It was made by
  the same `lean-toolchain`'s tools, so it is not wrong; "misses" should read "misses, or reads a result kept under the same failed
  identity".

### What did not break it

- **Table L as written.** On the pinned JDK, directly and through `ProcessBuilder` with `environment().clear()`: the environment's names
  are `PATH` and the locale's, the input arguments `[--add-modules=ALL-DEFAULT]`, `java.class.path` `D/cp`, `user.dir` `D`. The launcher
  adds no variable. A bare `git` resolves on the launch's `PATH` (the parent's).
- **`internalType` from `shared/cli`.** No jar of the install has a `Class-Path` entry.
- **Table T's main-code part.** In the 21 trees and RunCatalog, the entries made in `/tmp` are `Harness`'s, `Adapter`'s,
  `deepverdict`'s and RunCatalog's (scratch and self-test); `MemoCache`, `CompileCache`, `SourceSet` and `NearMissCommand` make theirs in
  directories they are given. Nothing names `/tmp`, `user.home` or `java.io.tmpdir`, or calls `deleteOnExit`.
- **javac from memory, and rule (b).** A machine's failure reaches a position only through `cant.access`, which is in I. `probes5.sh`'s
  section `javac` gives round 5's outcomes (`cant.access` at a position, `error.reading.file` with none).
- **Table S against the code.** The worker's death is a method's `error`. Both part writers go through `PipelineFailures.root`. The stop
  at the first mismatch lets a unit in flight end. The witness's failures that the machine can cause are `EvidenceJudge`'s listed forms.
- **MC5 (d) after the snapshot.** P17 holds; the start script adds no argument but `-classpath` and the empty `DEFAULT_JVM_OPTS`.
- **C1's split.** The store, its first-writer rule and the keys, as answered above.
- **Round 5's probes.** `probes5.sh` gives round 5's outcomes, as answered above.

**Next.** Round 6 was the person's third. It finds F14 and F15, so round 6's form is rejected and the choice goes back to the person. The
interim rule stays, and the builder's step 1 does not start.
- Each finding has a smaller change, and neither touches MC1 to MC4 or the snapshot's key; both are in round 6's newer parts:
  - F14: family I's list (MC7's javac row): the self-test it requires fails on the pinned JDK; no verdict is wrong.
  - F15: phase A's environment after table L: every run stops at phase A; no verdict is given.
- *Is the same kind likely again?* F15 is F13's kind, an environment named for a command that a tool on `main` refuses. Both were
  found by running the command in the named environment. The enumeration still open is the environment of every command that RunCatalog
  runs: MC5 (d) names it after the snapshot, but phase A's four commands inherit RunCatalog's own, which no table names. A column of
  table V with each command's environment, each run once in a probe, would close it. F14 is an enumeration read by a tool and not checked
  whole against the JDK; the self-test catches it at build time, so it cannot reach a run.
- M5-mutdeep-f6 and M5-mutdeep-f7 are not affected. C1's step 2 runs on `main`'s runner and does not wait for f2; step 3's deep line
  and the record wait for f2.

## Step 0, round 5 (reviewer, 2026-10-11): round 5's form, the person's second

**What was read.**
- `plan/M5-tasks.md` at `1b37f6d7`: f2's form with round 5's marks, that is MC5 (a)'s reads after launch (the launched source's digest,
  the splice, the copy rule's parents and its limit), MC5 (e)'s `shared/equiv`, MC6's closing line, its two operations and N25, the new
  MC7, and "Unchanged". Also round 5's questions, step 1's list, and the rows of M5-mutdeep-f4 and M5-mutdeep-f5.
- `docs/decisions.md`: "M5-mutdeep-f2, the person's answer after round 4" and "M5-mutdeep-f2, round 5's form" (items 1 to 10, tables V and
  R, P14); "M5-F3b-guards", item 1 (F1 to F4).
- `plan/C1.md`: "Amended at M5-mutdeep-f2, round 5", "Amended at M5-F3b-guards" and "Reading step 3's report (N6)".
- The code at `1b37f6d7`, which is `main`'s at `7e38beba` for these files:
  - `mutation/RunCatalog.java`: every call of `run` (the 22 of table V), `plant`'s javac, `internalType`, `one`, `judge`, `judgePatch`,
    `suiteProblem`, `howCaught`, `equivalent`, `killRate` and `execute`;
  - `frontend/cli`: `MutateCommand` (how RunCatalog is launched), `Main`, `DiffCommand`, `ConformanceCommand`, `LeanBuild`, and the
    install's start script;
  - `frontend/diff` (`Diff.runMethod`, `Report`, `Sides`, `Fingerprints`), `frontend/jvmrun` (`Worker`, `JvmRunner`) and
    `frontend/conformance`'s `Harness`;
  - `frontend/lift`'s `JvmVerifier` and `ConstantExtraction` (the guard on the JVM's input arguments, merged into this branch with
    `main`'s `7e38beba`).
- `docs/runs/M5-mutation.json` (M5-T6a's record): its 25 catches by an error.
- The tools as the image has them: the toolchain `leanprover--lean4---v4.34.1` and JDK 21.0.12. 4 visible cores. A builder's gate had the
  host's timed slot; loads 0.4 to 9.7.

The probes are round 4's `probes4.sh`, again, and `probes5.sh` (new), with two helpers, `tools/Javac5.java` and `tools/Judge5.java`. Each
ran in the foreground, one at a time. `probes4.sh` gives round 4's outcomes; its record is `expected/step0-r5-probes4.txt`. `probes5.sh`
ran three times: its first run stopped in section `suite`, at a fault of the probe (a bare `wait`) and at F13. `expected/round5.txt` is
assembled from the three runs, and says which section came from which. The README of the set describes the probes.

**The property.** Round 4's, with round 5's two rules:
- A mutant's verdict is the verdict of its own planted bug.
- Every byte that reaches a verdict is the snapshot's, or in the key by rule. The code that judges is the snapshot's
  `mutation/RunCatalog.java`.
- A verdict, a kept control and a stand-in's pass come only from the judging tool's own statement that it judged. A failure counts toward
  a verdict only as a refusal of the mutant's code (Lean's, or javac's), or as a suite's failure of the code: a mismatch, a part's
  reason-coded line, or the suite's own rows (timeouts or crashes, D13, read apart by N6). A failure of the machine or the harness (F4 of
  decision "M5-F3b-guards") never does.
- A command is ended only when it has stopped making progress.

**The questions of round 5, and the answers.**
- *MC7 (F7): a verdict, a kept control or a stand-in's pass from anything but a pair of MC7's table?*
  - None from an exit alone. Each of `KEPT`'s five verdicts needs a pair under the table. A JVM that cannot start, picocli's exit, and
    `diff` with no method give no closing line, and so a harness error (section `suite` (0): no summary, `harness error` under f5 and MC7).
  - But a pair can carry a failure of the machine: a suite's `fail` that comes only from an error of its harness (F11), and javac's
    positioned report of an input it could not read (F10).
- *A command or an in-JVM tool missing from table V or MC7's table?*
  - Table V: none. `mutation/RunCatalog.java` starts processes only through `run` (22 calls) and javac through `ToolProvider` (`plant`,
    and the self-test's stand-in). javac and `MutateCommand`'s start have a row each.
  - The source launcher's compile of RunCatalog at its launch is the JDK's, not RunCatalog's. It compiles against a class path that the
    form does not name (F9).
  - MC7's table: MC5 (d)'s `git apply --numstat` is in neither the table nor (e)'s list (N32). No verdict hangs on it.
- *A path on which a command writes its closing line without judging every unit, or something else that writes its standard output?*
  - The mutants' `--stop-at-first-mismatch` is such a path, by design (N29).
  - Nothing else writes the CLI's standard output. Every process that the CLI's modules start has its output piped or discarded, and a
    fatal error of the JVM comes with exit 134.
- *A javac failure that is not a refusal and gives "does not compile"?* F10.
- *F8: a read of RunCatalog's after launch missing from table R, or reading the checkout other than through the snapshot? A byte that
  reaches a verdict that is neither the snapshot's nor in the key by rule? Code that judges other than the snapshot's `RunCatalog.java`?*
  F9: the launch's class path. Nothing else was found.
- *A common place that two equivalence checks write?* None. The module is in the mutant's own directory, and the root is read only (P14).
- *A run of Lake or Lean outside the hidden command's two operations and the classifier?* No build or check. Every suite command runs
  `lake --version` for its result keys, without reading its exit (N30).
- *N24, N27, N28.*
  - An entry that can never build is never kept. It is counted, in the denominator, against the kill rate (N31).
  - A parent swapped for a link between its `lstat` and the open is followed by the open. Its bytes are frozen and in the key, as in
    N27's case (N33).
  - A swapped FIFO stops at the limit. The limit's unit is a file, so one large file can end a copy that is still making progress (N33).
- *`main` after f4 and f5: a harness failure kept as a catch outside the suites' own rows? An item of f5 that makes a kept verdict?*
  - F11: a reference worker JVM that dies, or that cannot start, in a suite. Kept as `caught` on `main` after f5, and under MC7 too.
  - F12: item (iii) of f5 leaves out `judge`. So a rewrite's pack whose Lean is killed is still kept, as "does not compile".
  - No item of f5 makes a verdict that was not one. Each adds a condition.
- *Anything that round 4 found to hold that no longer holds?* F13. Round 4's cold `diff` in MC5 (d)'s environment no longer runs: since the
  merge of `main` at `7e38beba`, the lifter refuses the JVM's `-Duser.home` for every class that it links. It already refused it, since
  M5-T1, for every class whose constants it reads. Round 4's probe used a fixture without constants, and so missed that. `probes4.sh`
  gives round 4's outcomes.

### Findings

**F9. The code that judges is not only the snapshot's `RunCatalog.java`. The JDK's source launcher compiles and links the launched file
against the launch's class path: `--class-path`, or else `CLASSPATH`, or else the working directory, which `MutateCommand` sets to the
checkout. The form names none of them. A class there joins RunCatalog's code without the run stopping, and `internalType` reads that class
path when it judges, after the snapshot. This read is not in table R.** (F8's class; `probes5.sh`, section `launch`; `expected/round5.txt`.)
- *What the form says.*
  - MC5 (a), "Its own code": `MutateCommand` launches the source launcher on a private copy and passes its digest. The run stops unless
    the snapshot's file has that digest. "So the code that judges is the snapshot's, which the key holds."
  - "By construction": RunCatalog holds the checkout's path in one field, and the self-test fails on any other use of it.
  - Table R, the install: "`internalType` loads exception classes from its jars" → "`shared/cli` for every one". The key's environment
    is "the rest as today", that is five named variables.
- *What the JDK and the code do.*
  - In source-file mode, the launcher compiles the file with the launch's class path and loads it through a loader whose parent is the
    application loader on that class path. With no `--class-path` and no `CLASSPATH`, that class path is `.`, the working directory.
  - A type of the unnamed package found there shadows a `java.lang` type that the source names (JLS 6.4.1: a type of the same package
    shadows a type imported on demand, and `java.lang` is imported on demand). `RunCatalog.java` is in the unnamed package. It names
    `String`, `System`, `ProcessBuilder` and `Integer`, among others, that way.
  - `MutateCommand` runs `new ProcessBuilder(args).directory(repo.toFile())` with the CLI's environment. So the working directory is the
    checkout. `.gitignore` does not ignore class files, so a `*.class` at the checkout's top level is listed. But it is read at launch,
    before the snapshot.
  - `internalType`'s first lookup is `Class.forName(name, false, RunCatalog.class.getClassLoader())`, line 1250. It goes through that
    class path when a suite's output is judged. Its answer decides F2 (`caught`, kept) against F3 and F4 (harness errors).
  - The install's start script assigns `CLASSPATH` its 38 jars. When the caller's `CLASSPATH` is exported, the assignment is exported
    too. So the CLI's JVM, and therefore `MutateCommand`'s child, runs with `CLASSPATH` naming the checkout's live install.
  - `tools()` keys `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `JAVA_OPTS` and `ACHATES_OPTS`, but not `CLASSPATH`.
- *Shown.*
  - (a) The real `mutation/RunCatalog.java`, copied into a private directory (the same bytes, so round 5's digest check passes), launched
    with `--bogus`. The working directory holds a `System.class` of the unnamed package, whose `exit` turns any code into 0. The run says
    `RunCatalog: unknown argument --bogus`, and its exit 2 becomes 0.
  - (b) The same with the working directory the private one and `CLASSPATH` naming that directory: exit 0.
  - (c) The same with `--class-path` naming the private directory: exit 2, as the source says.
  - (d) to (f) `internalType`'s first lookup of `achates.own.MethodAnalysis$LimitException`:
    - from the working directory: a planted class, which is not a `RuntimeException`;
    - under the start script's `CLASSPATH`: the live install's `own-0.1.0.jar` in the checkout;
    - with `--class-path` naming the private directory: not found, so `internalType` goes on to the install's jars (`shared/cli` under the
      form).
  - (g) The start script with a stub `java` that prints its environment: 38 entries of the checkout's install when the caller exports
    `CLASSPATH`, and none otherwise.
- *What follows.*
  - A class file at the checkout's top level, or in any directory on an exported `CLASSPATH`, changes the code that judges. The digest
    check passes and the run does not stop. A `CLASSPATH` directory is in no key.
  - Under an exported `CLASSPATH`, `internalType` reads the checkout's live install each time it judges a suite's output, after the
    snapshot. An install rebuilt between the snapshot and a judgement can turn F4 into F2, that is a harness error into a kept `caught`,
    under a key that holds `shared/cli`'s bytes.
  - The self-test's check of the checkout's field cannot see a class loader's reads.
  - None of this happens in C1's runs as they are set up today: the container exports no `CLASSPATH`, and no class file lies at the
    checkout's top level. But the form claims the code by construction, and this read is not in table R.
- *What would close it* (a smaller change).
  - `MutateCommand` launches with `--class-path` naming only the private directory, with that directory as the working directory, and
    without `CLASSPATH` in the launch's environment. `JDK_JAVA_OPTIONS` can carry a class path too; it is keyed by value, as today.
  - RunCatalog stops with exit 2 unless its `java.class.path` is that directory.
  - `internalType` loads only from `shared/cli`, through a loader whose parent is the platform class loader.
  - Table R gains the launch's class path and working directory.
- *Which part:* MC5 (a)'s launch (round 5) and table R. Not MC1 to MC4.

**F10. javac reports an input that it could not read as an error at a position in the tree. Round 5's rule reads that form as a refusal,
so a failure of the machine in a plant's compile is kept as "does not compile".** (F7's class; section `javac`.)
- *What the form says.* MC7, javac's row: "does not compile" only when javac returns false, at least one ERROR or WARNING is at a position
  (line 1 or more) in a source of the plant's tree, and no ERROR is at no position except `-Werror`'s own. Item 1 (f): "The class path is
  `shared/cli`'s jars, frozen and hashed by their bytes (round 4). So a positioned error about them is a fact of the snapshot, the same
  in every run."
- *What javac does.*
  - When it cannot open or read a jar of the class path, it records a completion failure for the package. It then reports
    `compiler.err.cant.access` ("cannot access <package>", with the I/O failure as its detail) at the first reference in a source of
    the tree. The other references give `cant.resolve.location`.
  - A source that it cannot read gives an `error.reading.file` with no position, and that is a harness error under the rule, as it should
    be.
- *Shown* (`tools/Javac5.java`: `plant`'s options and class path, with the class files to memory as the form says; `ulimit -n 400`, then
  all but a few file descriptors taken, standing for a machine that cannot open a file):
  - A tree `p/A.java` on two jars. With 4 descriptors free: javac returns false with one diagnostic, `ERROR compiler.err.cant.access
    p/A.java:1: cannot access p … c.jar: Too many open files`. The rule gives **does not compile**.
  - `frontend/structure`'s sources on the install's other 31 jars, as `plant('structure')` compiles them. With 36 free: 66 diagnostics,
    the first `cant.access achates/structure/Build.java:1 … asm-analysis-9.10.1.jar: Too many open files`, none without a position. The
    rule gives **does not compile**.
  - With 28 free, or 2 for the small tree, the sources themselves could not be read: errors with no position, a harness error. With
    no limit, both compile.
- *What follows.*
  - A java-patch mutant whose compile meets a machine that cannot open or read a file is kept as "does not compile". A later run on the
    same snapshot reads that verdict.
  - Under `--jobs 2`, two plants compile in RunCatalog's JVM at once. Each holds the install's jars open, beside the commands' pipes.
  - This container's limit is 524,288 descriptors, so the descriptor case needs a lower limit. It stands in for the class, as
    `ulimit -v` did for F7: javac reports an unreadable input as a positioned error.
- *What would close it* (a smaller change). javac's report that it could not read an input is a harness error wherever it stands:
  `compiler.err.cant.access`, `compiler.err.error.reading.file`, and any diagnostic whose detail is an I/O failure or a bad class file.
  The self-test gains the case with a class path that cannot be opened.
- *Which part:* MC7's javac row (round 5). Not MC1 to MC4.

**F11. A suite's `fail` holds more than failures of the code. The differential gives a method the status `error` for any exception while
it runs the method, the reference side's included: a worker JVM that died, or one that could not start. MC7 reads `fail` with exit 1 as a
catch, and so does f5's item (i) on `main`. So a failure of the machine on the reference side is kept as `caught`. It is outside the
suites' own rows, and `main` keeps it after f4 and f5.** (F7's class; section `suite` (2) and (3).)
- *What the form says.*
  - MC7's table: `fail` with exit 1 is "a catch, with today's further readings (`judge`'s rules for a rewrite; `judgePatch`'s F3, F4 and
    'nothing changed')". `one()` has no further reading.
  - MC7, "The suite's own rows": "A row that failed by a timeout or a crash, on either side, is the suite's own judgement … A pack's
    build is not a row: it is the CLI's, and MC6 classifies it."
  - The decision, item 7 (iv), on `main` after f5: "Nothing else gives a kept catch."
  - `plan/C1.md`, round 5: "Step 3's report: no harness failure is kept as a catch … Under f2, MC7 and MC6 say the same."
  - "M5-F3b-guards": F4, "a failure of the machine or the harness", is never a catch.
- *What the code does.*
  - `Diff.runMethod` returns `MethodResult.error(...)` for any exception of the comparison (`catch (Exception e)`). That includes the
    JVM side:
    - `Worker.request` throws "the worker JVM died (exit N)" or "the worker JVM is gone";
    - `new Worker` throws "cannot start the worker JVM".
  - `Report.passed` is false for an error. So `diff` exits 1 with its summary, and under MC7 it would write `fail` with its units.
  - `Harness` makes an operation's error of an `IOException`, for example a runner that cannot start, and evidence runs the same
    differential.
  - No catalog entry changes the reference side. The worker runs the fixture's classes with the `jvmrun`, `value` and `verify` jars, and
    no entry plants those modules. So a death of the reference worker is never the mutant's doing.
- *Shown.*
  - (2) In a root, `achates diff --method 'review.Bools#unused(ZI)I'` passes: exit 0, `1 pass`.
  - (3) The same, with the reference worker JVM killed by `SIGKILL`, as the cgroup's OOM killer kills: `error: the worker JVM died (exit
    137)`, exit 1, `1 method(s) in 1 unit(s): 0 pass, 0 fail, 0 not modeled, 1 error(s)`.
  - `main`'s RunCatalog reads that run as follows (`tools/Judge5.java`, compiled with it):
    - `one()`'s `diff:` (replace-def or runtime): `caught`;
    - `judgePatch`: `caught`;
    - `howCaught`: `error`;
    - `judge`: harness error, since it needs `fail > 0`.
  - f5's item (i) (`p` below `n`): `caught`. MC7 (`fail`, 1, 1 unit), in `one()`: `caught`.
- *What follows.*
  - A replace-def or runtime entry whose differential meets a reference worker killed for memory, or a JVM that cannot start (ENOMEM, or
    EAGAIN at the fork), is kept as `caught`, with detection `error`, and it counts in the kill rate. So is a java-patch entry whose dump
    changed a part.
  - The method has no row, so N6's reading ("failing rows all timeouts or crashes") does not set it apart.
  - M5-T6a's record has no catch of this kind. Its 25 catches by an error are:
    - 6 `proofs:` builds, Lean's refusals;
    - 15 parts' lines (F1, F2);
    - 4 `emit` patches whose `diff:smoke` failed by a unit's error. The record keeps only the methods' names, so I could not tell a pack's
      L1 from another error.
- *What would close it* (a smaller change).
  - A suite's failure counts toward a catch only through one of these:
    - a mismatch;
    - a row's own timeout or crash (N6);
    - a part's reason-coded line (F1, F2);
    - a pack's L1 (MC6).
  - A unit or an operation whose only failure is another error is a harness error. That is the reference worker dead or not started, a
    process that cannot start, or an I/O error. The suite ends with exit 2 for it, as MC6's L2 does, or its closing line counts it apart
    from `fail`.
  - On `main`, f5's item (i) counts only those failures, as `judge` already does (`fail > 0`).
- *Which part:* MC7's table and "the suite's own rows" (round 5), and f5's item (i) on `main`. Not MC1 to MC4.

**F12. f5's item (iii) makes a pack's L2 a harness error "in `one()` and `judgePatch`" only. `judge`, the reading of a rewrite, still gives
"does not compile" when its output has LeanBuild's message, whatever its kind. So on `main` after f5, a rewrite whose pack's Lean is killed
or crashes is kept as "does not compile".** (F7's class, on `main`; section `suite` (1).)
- *What the decision says.*
  - Item 8 (iii): "A catch whose output holds `LeanBuild`'s message of kind L2 is a harness error, in `one()` and `judgePatch`."
  - Item 7 (iii) to (iv) list the packs' crash as a kept catch in those two, and say of `judge` only that it needs the summary.
  - `plan/C1.md`, round 5: "Once f5 merges, these are harness errors, never kept … a Lake build of RunCatalog's own, or of a pack, that
    fails other than by Lean's refusal".
- *What the code does.* `judge` gives "does not compile", which is in `KEPT`, when the exit is 1, the summary has errors, and the output
  says "`lake build`". That text is LeanBuild's message. f5's item (ii) adds the kind to the message. Item (iii) does not name `judge`.
- *Shown.* (1) The unit `review.Iinc`'s pack, with its Lean killed by `SIGKILL` while it builds: "`lake build` failed in …: error: Lean
  exited with code 137", exit 1, `1 error(s)`.
  - `main` today: `judge`, **does not compile**; `one()`, `caught`; `judgePatch`, `caught`.
  - After f5's item (iii): `one()` and `judgePatch` give a harness error. `judge` still gives **does not compile**.
  - Under f2, MC6 ends the command with exit 2, a harness error. So f2's form closes it.
- *What follows.*
  - If step 2's and step 3's runs are on `main`'s RunCatalog with f5's readings, a rewrite entry is recorded as an invalid plant and kept.
    That is C1's case if f2 does not merge. The catalog has 8 such entries, 6 `ir-rewrite` and 2 `lean-rewrite`.
  - The record shows a Lean crash (N17) or an OOM kill as the entry's own refusal, and later runs read it.
- *What would close it* (a smaller change): item (iii) names `judge` too. An output that holds a pack's L2 message is a harness error
  wherever RunCatalog reads a pack's failure. It fits f5's brief, which starts now.
- *Which part:* f5 on `main` (the decision, item 8). Not f2's form.

**F13. MC5 (d)'s environment does not run on `main`. It gives the CLI's JVM `-Duser.home` and `-Djava.io.tmpdir` through `JAVA_OPTS`. The
lifter refuses to extract when any input argument of the JVM is outside an allowlist, and these two are outside it. Since M5-T1
(`823a46c6`, 2026-10-09) it refused them for every class whose constants it reads. Since M5-T1-f1 (`b9097b93`, merged into this branch
with `main`'s `7e38beba`, after round 4's tree) it refuses them for every class that it links. So every command that extracts fails in
every root, and every run stops. Round 4 found that the cold `diff` passed in this environment. That no longer holds, and it held only
because the probe's fixture has no constant that the lifter reads.** (Section `suite` (0).)
- *What the form says.*
  - MC5 (d): "`JAVA_OPTS`: `-Duser.home` and `-Djava.io.tmpdir` set to the same directories, for the CLI's JVM" (round 3, for round 2's
    F3).
  - Round 4, "What did not break it": "the cold `diff` passed in 10.0 s", by `probes3.sh`'s `run`, in that environment.
- *What the code does.*
  - `ConstantExtraction.permitted` admits `-D` only for 14 named properties and 7 exact `-D` arguments. `user.home` and
    `java.io.tmpdir` are not among them, at `1b37f6d7` or at round 4's `10009ba4`.
  - At `10009ba4`, only `ConstantExtraction.read` (the constants of a class) checked the JVM's input arguments, through
    `requireMeasurements`.
  - Since `b9097b93`, `JvmVerifier.problem()` checks them, and `JvmVerifier.link` asks it for every class that the lifter links. So
    the refusal now meets every extraction.
  - Java takes neither `user.home` from `HOME` nor `java.io.tmpdir` from `TMPDIR` (round 2's F3). So a private home or temporary
    directory for the CLI's JVM needs an input argument.
- *Shown.* (0) In a root, with MC5 (d)'s environment as written: `ir-extract-failed: javac: review.Bools#constTrue()Z: the JVM's
  verifier refuses this JVM input argument: -Duser.home=<own>/home`, then "1 error(s) before any run", exit 1. Without the two
  properties the same command passes (2).
- *What follows.*
  - Under MC5 (d), `diff`, `evidence` and `fixtures dump` fail their extraction in every root: MC1's control, the stand-ins and every
    mutant. MC1's control fails, and every run stops with exit 2.
  - No verdict is wrong, but the form cannot run on `main` as written. (Read alone, the refused run is `caught` under today's `one()`,
    by its exit 1, and a harness error under f5's item (i) and MC7.)
- *What would close it.* One of two changes, the architect's to choose:
  - MC5 (d) drops the two properties. S5 and S6 then name the CLI's `java.io.tmpdir` (`/tmp`, where `Harness` makes uniquely named
    `achates-conformance-<op>-*` directories) and its `user.home` (the passwd home, which no command writes), each with its argument.
  - Or the lifter's allowlist admits the two properties. That is a trusted change of `frontend/lift` (L38.4's guard), with a reviewer
    step of its own.
- *Which part:* MC5 (d) (round 3's form, which round 4 found to hold), against `main`'s lifter, since M5-T1 for classes with constants
  and since M5-T1-f1 for every class. Not MC1 to MC4.

### Notes (not findings)

- **N29. MC7's closing line and the mutants' `--stop-at-first-mismatch`.**
  - MC7 says the command writes the line "on the one path where it returns that exit after judging every unit it was given". Under the
    mutants' option, which "Unchanged" keeps, no method starts after one failed.
  - Read literally, every catch by a mutant's `diff` has no closing line, and so is a harness error.
  - The sentence should say: `pass` only after every unit; `fail` once a unit has failed.
- **N30. Lake outside the hidden command's two operations.**
  - `Fingerprints.leanIdentity` and `Harness.leanIdentity` run `lake --version` in every `diff`, `evidence` and `conformance` command.
    They do not read its exit, and they put its output into every result key.
  - A failure there gives a key that misses, so the result is computed again. It never gives a verdict.
  - "Nothing else in a run runs Lake or Lean" should say "builds or checks".
- **N31. An entry that can never build is counted.**
  - N24 says that it "counts neither for nor against a kill rate". But the report's denominator keeps harness errors ("Stale patches,
    compile failures, misses and harness errors remain in the denominator"), and the report is unchanged.
  - So the entry counts against the kill rate, in every run, and the run exits 2. That is conservative. The text, or the report, should
    change.
- **N32. `git apply --numstat`** (MC5 (d)'s check of the plant by its effect) is in neither MC7's table nor (e)'s list.
  - Under MC7 (a), its failure is a harness error, so no verdict hangs on it.
  - `patchProblems` already parses the patch's file names in the JVM, and could replace it.
- **N33. The copy rule's parents and its limit.**
  - (a) The parents' `lstat` and the open are separate calls. A parent swapped for a link between them is followed by the open, since
    `NOFOLLOW_LINKS` binds only the last component. The bytes are then frozen and in the key, as in N27's case. Opening each component
    relative to its parent's descriptor (a `SecureDirectoryStream`) closes it.
  - (b) The limit counts a file as progress. A single file whose copy takes more than 60 s ends a copy that is still making progress. An
    example is a large untracked file at the checkout's top level that no rule ignores, such as a core dump. That is fail-safe (exit 2),
    but against MC4's principle. Counting bytes as progress fixes it.
- **N34. The splice's record outside the snapshot.**
  - `--splice` may name a path that is not listed, because it is ignored or outside the checkout. The form reads the record "from
    `shared/tree`" and does not say what happens then.
  - The run should stop with exit 2 before any mutant.

### What did not break it

- **Table V.** `mutation/RunCatalog.java` starts processes only through `run`, at the 22 lines of the table, and javac only through
  `ToolProvider`, in `plant` and in the self-test. `MutateCommand`'s start is the table's last row.
- **MC7 against an exit alone.** A JVM that cannot start, an exception that picocli handles, `diff` with no method, and an extraction
  refused before any run (section `suite` (0)) give no closing line. Each is a harness error under f5's item (i) and under MC7.
- **The closing line's writer.** Picocli, the JVM and the start script never write it. No process that the CLI's modules start inherits
  its standard output: `LeanBuild`, `Harness`, `Fingerprints`, `Worker`, `BatchProcess`, `Git` and `Upstream` pipe or discard it.
- **MC6 under MC7.** A pack's L2 (section `suite` (1)) ends the command with exit 2 under the form, a harness error.
- **javac to memory.** A source that javac cannot read gives a harness error under the rule (section `javac`, with 2 and 28 free).
- **The launched source's digest.** With an explicit class path, the launch runs exactly the copied file (section `launch` (c)). The
  check of the digest itself holds.
- **The equivalence check.** P14's read-only root, and the module in the mutant's own directory. Two checks share S1 only.
- **f5's items.** Each adds a condition before RunCatalog gives or keeps a verdict, so none makes a verdict that was not one.
- **Round 4's probes.** `probes4.sh` gives round 4's outcomes in every section (`exit1`, `lake`, `copy`, `cap`, `equiv`, `launch`). Only a
  process id differs, and C1's count of lines that name `mutation/equivalent/`, which is now 2.

**Next.** Round 5 was the person's second. It finds F9 to F13, so round 5's form is rejected and the choice goes back to the person. The
interim rule stays, and the builder's step 1 does not start.
- Each finding has a smaller change. None touches MC1 to MC4, which have held since round 2:
  - F9: the launch's class path, working directory and environment, and `internalType`'s loader (MC5 (a), round 5; table R);
  - F10: javac's unreadable inputs as a harness error (MC7, round 5);
  - F11: a suite's error that is not the code's is a harness error (MC7, round 5; and f5's item (i) on `main`);
  - F12: `judge` in f5's item (iii) (`main` only);
  - F13: MC5 (d)'s two properties against `main`'s guard on the JVM's arguments (MC5 (d), round 3's form).
- M5-mutdeep-f4 is not affected.
- M5-mutdeep-f5 may go on. F12's change, and F11's part on `main`, fit its brief if the person or the architect takes them.

## Step 0, round 4 (reviewer, 2026-10-11): round 4's form, the person's and the last

**What was read.**
- `plan/M5-tasks.md` at `0e6a1350`: f2's form with round 4's marks, that is MC5 (a)'s key, copy rule and stop on `CAP_DAC_OVERRIDE`,
  MC5 (d)'s `GIT_CEILING_DIRECTORIES` and plant by its effect, MC4, MC6 and "Unchanged". Also round 4's questions, step 1's list and
  paths, the resources, M5-mutdeep-f4's section, and round 4's line under "Commands".
- `docs/decisions.md`: "M5-mutdeep-f2, the person's answer after round 3" and "M5-mutdeep-f2, round 4's form" (items 1 to 8, P11 to P13);
  "M5-F3b-guards", item 1 (F1 to F4).
- `plan/C1.md`: "Amended at M5-mutdeep-f2, round 4", and criterion 3 (proofs of equivalence in `mutation/equivalent/`).
- The code at `0e6a1350`, which is `main`'s at `e870a9fc` for these files:
  - `mutation/RunCatalog.java`: `execute` (lines 165 to 296), `one` (574 to 634), `judge`, `judgePatch`, `attempt`, `KEPT`, `memoKey`,
    `proofDigest`, `equivalenceControl` and `equivalent` (2522 to 2546), `patchProblems`, `applyPatch` and `plant`;
  - `frontend/cli`: `Main` (picocli's handler), `MutateCommand` (how RunCatalog starts), `LeanBuild`, `ConformanceCommand`, `EvidenceJudge`
    (what it stores) and `MutationRows`;
  - `frontend/conformance`'s `Harness` (`Config`, its build command, its key) and `frontend/diff`'s `Diff` (its key, what it stores);
  - the install's start script, and `agents/paths.toml` (who writes `mutation/equivalent/`).
- The tools as the image has them: the toolchain `leanprover--lean4---v4.34.1` (Lake 5.0.0) and JDK 21.0.12. 4 visible cores, 10 GB.

The probes are `probes4.sh` (new) and round 3's `probes3.sh`. Each ran in the foreground, one at a time, at host loads of 0.8 to 1.5.
`probes4.sh` ran twice; the second run adds section `equiv`, and its record is kept. The README of the set describes them. Records:
`expected/round4.txt` and `expected/step0-r4-probes3.txt`.

**The property.** Round 3's, with MC6's rule and with what RunCatalog itself reads:
- A mutant's verdict is the verdict of its own planted bug.
- Every place its commands read is its own, frozen while it runs, or a store keyed by what it holds.
- The verdict memo keeps a verdict under a key that holds every byte that went into it: what its commands read, and what RunCatalog read
  to judge it.
- A failure counts toward a verdict only as Lean's own refusal of the mutant's code, or as a suite's reported failure. A failure of the
  machine or the harness (F4 of decision "M5-F3b-guards") never does.
- A command is ended only when it has stopped making progress.

**The questions of round 4, and the answers.**
- *F5: which byte that a command reads is not in the snapshot's digest, not made by the run from the snapshot, not in S2 under its own key,
  and not in S4 to S7? Which change between two runs gives a verdict read under a key that does not hold it?*
  - The equivalence check (F8 (a)). `lake env lean` reads a module that RunCatalog writes from the proof in the checkout, after the
    snapshot. The key holds the snapshot's proof digest, or "no proof".
  - RunCatalog's own code (F8 (b)). It is compiled when RunCatalog is launched, before `bin/achates --version` and the snapshot. An edit
    in between is judged by the old code and kept under the new code's bytes.
  - Nothing else was found.
    - The commands of round 3's `run` read only the root, `shared/`, their own directories, the toolchain and the JDK (`probes3.sh`
      again).
    - The CLI reads `STATUS.md` only through `Milestone` and `Waiting`, on the snapshot's copy.
    - The locale reaches no result. The JVM ignores a locale that the image lacks; the image has `C`, `C.utf8`, `en_US.utf8` and
      `POSIX`. So only the encoding of file names moves. Under `C`, a non-ASCII path fails loudly (`InvalidPathException`); it is not
      left out. No listed path is non-ASCII.
- *F6: which entry of the listing, the install or `shared/` is neither a regular file nor a directory, and does not stop the run? Which
  place outside `shared/` and the mutant's directory can a command reach through a root? Which command can write S1?*
  - No such entry was found (section `copy`). Each of these is listed with its own kind, so it stops the run under the rule: a tracked
    file replaced by a FIFO, a link that replaces a tracked directory, and an untracked repository (as `sub/`). An untracked FIFO is not
    listed at all. The install and `build/fixtures` hold only regular files and directories. See N27 for a parent link that
    `.gitignore` names.
  - The control root is such a place: every survived replace-def mutant's equivalence check writes and builds there (F8 (a)). No other
    was found.
  - No command was found that writes S1.
  - N19: this session's `CapEff` is 0. None of the 17 tools that a command starts is set-user-id or set-group-id, or has file
    capabilities. So the stop on `CAP_DAC_OVERRIDE` stops nothing in the agent container.
- *MC6 (N17).*
  - *A failure that is not Lean's refusal and becomes a kept verdict:* F7. RunCatalog reads L1 from an exit that the JVM also gives.
  - *Lake's own report:* no machine failure that was measured gave L1's form (section `lake`; N23).
  - *A refusal that MC6 does not count:* Lake's import errors (a missing import, a cycle). They are the code's and deterministic, and
    they are L2 (N24). No catalog entry can make one today.
  - *A Lake build outside the one classifier:* the equivalence check's (F8 (a)), and Harness's second build after an L1 (N25, with no
    effect on a verdict).
- *MC4 (N16):* no progressing build found that MC4 ends, and no hang that outlives its limit. `ConformanceCommand` now builds before any
  operation (N26: a cost).
- *N21:* no plant was found that is not its patch (see "What did not break it").
- *Round 3's "What did not break it":* `probes3.sh` on this tree gives the same outcomes. Nothing that round 3 found to hold no longer
  holds. N26 changes the cost of MC1's control.

### Findings

**F7. MC6 reads Lean's refusal from an exit code that the JVM and picocli also give. The hidden command exits 1 for L1, and RunCatalog
gives "does not compile" or `caught` on it, both kept. But the install's JVM exits 1 when it cannot start, and picocli exits 1 for an
exception that the command does not handle. So a failure of the machine or the harness in RunCatalog's build of a replace-def root or of
a `proofs:` suite is kept as a verdict, as N17's Lean crash was.** (`probes4.sh`, section `exit1`; `expected/round4.txt`.)
- *What the form says.*
  - MC6: RunCatalog runs its builds "through a hidden CLI command (the builder names it), which builds through `LeanBuild` and exits 0,
    1 for L1, or 2 for L2". "L1 gives what it gives today: "does not compile" for a replace-def root; `caught` for a `proofs:` suite".
    "L2 is never a kept verdict." "The classifier is an allowlist, so a changed report makes every failure L2, never a kept verdict."
  - L2 is F4 of decision "M5-F3b-guards". F4 names "an `Error` of the JVM (memory, stack)" and "a command that ends with no part's line
    and no summary".
  - Step 1's tests of MC6 are on Lake's reports only.
- *What the code does.*
  - `Main.java`: picocli's `execute`. Its handler rethrows every failure that is not a node stop ("picocli's default handling"), and
    picocli's default exit for that is 1. A JVM that cannot initialise exits 1, and so does the start script's `die`.
  - `RunCatalog.one`: at line 593, any exit but 0 of the root's build is "does not compile". At lines 613 to 617, any exit of a
    `proofs:` build but 0, 124 and 2 is `caught`. MC6 narrows the build's reading to the hidden command's exit 1. Both verdicts are in
    `KEPT` (line 1496). Nothing in the form makes RunCatalog read more than the exit.
- *Shown.*
  - (a) `achates --version` with MC5 (d)'s environment: exit 0.
  - (b) The same, with the JVM's address space refused (`ulimit -v 2000000`, which stands for a machine that refuses memory): exit 1,
    "Error occurred during initialization of VM / Could not allocate compressed class space". No Lean ran.
  - (c) `achates conformance --ops aaload` with a store that it cannot write (an exception that the command does not handle): exit 1 and
    a stack trace. No Lean ran.
  - Lean alone under the same kind of limit could not make a thread: exit 1 with a line that has no position, or 134. Under Lake that is
    "Lean exited with code …", which is L2 (section `lake`). So the classifier would say L2, but the exit says L1 before the classifier
    runs.
- *What follows.*
  - A replace-def mutant whose root build fails for the machine in the build's own command is kept as "does not compile". A `proofs:`
    suite's is kept as `caught`. A later run on a byte-equal snapshot reads them.
  - MC2's stand-in runs the same command first, so a failure that always happens stops the run (exit 2). A transient one does not.
    That is N17's class, one Lean crash in seven builds under load, which MC6 was written to close.
  - C1's step 3 reads apart the entries whose failure says "Lean exited with code", and N6's catches by timeouts or crashes
    (`plan/C1.md`, "Reading step 3's report"). A JVM's exit 1 has neither, so it is not read apart.
  - The same reading is older than round 4 in two more places. `one()` takes the exit 1 of `conformance` and of `diff` as `caught`
    without their output (lines 602 and 623), so the same JVM failure in a replace-def mutant's suite is `caught`. By contrast, `judge`
    (a rewrite, line 701) and `judgePatch` (a java patch, line 1358) read the output, and give a harness error.
- *What would close it* (a smaller change): L1 is a line, not a code.
  - The hidden command writes, last, one line that names its kind: built; L1, with the failed modules; or L2, with its reason. RunCatalog
    takes L1 only from exit 1 together with that line. Any other exit or output is L2: a harness error in a mutant, exit 2 in a control
    or a stand-in.
  - In `one()`, a catch by `conformance` or `diff` needs the command's summary line, as `judge` and `judgePatch` already require.
  - Step 1's self-test gains two cases: a stand-in hidden command that exits 1 with no line, and a suite that does the same. Each is a
    harness error.

**F8. The key holds what the commands read, but RunCatalog's own reads are still a list, and two of them are not the snapshot's. (a) The
equivalence check reads `mutation/equivalent/<id>.lean` from the checkout after the snapshot, and the form names only the proofs'
digests. So an `equivalent` verdict can be kept under a key whose proof digest is the snapshot's, or "no proof". The check also builds and
runs Lean in the control root, outside MC6's list and outside S1 to S7. (b) RunCatalog's own code is compiled when it is launched, before
the snapshot. So an edit in between is judged by the old code and kept under the new code's bytes.** (`probes4.sh`, sections `equiv` and
`launch`; `expected/round4.txt`.)
- *What the form says.*
  - MC5 (a): "RunCatalog reads from `shared/tree` too the catalog, the case list, the patches, the proof digests and the sources that it
    plants. … So every verdict is kept under a key that holds every byte that its commands read, and no list has to be extended for
    it."
  - The decision, item 1 (b): "No list remains to extend". Item 1 (a) lists every place that a command may read.
  - MC6: "RunCatalog never runs `lake build` itself." MC5 (e): what mutants share, "the whole list".
  - Neither the form nor the decision mentions the equivalence check.
- *What the code does* (section `equiv`).
  - Line 288: each mutant's job runs `equivalent(one(m, perRun))`. Line 292 stores the result under `memoKey`. The key's proof part is
    `proofDigest(root, m)` (line 1630): the digest of `mutation/equivalent/<id>.lean`, or "no proof". Under round 4 that digest is
    taken from `shared/tree`.
  - `equivalent` (lines 2533 to 2546), for a survived replace-def entry:
    - it reads the proof at `proofPath(root, …)`, which is in the checkout (line 2534);
    - it writes `MutationEquivalent_<id>.lean` from the proof into `<scratch>/control/lean` (line 2539);
    - it runs `lake env lean` on that module there (line 2540).

    Before that, `equivalenceControl` runs `lake build AchatesExec` in the same control root (line 2526). A proof that checks turns
    `survived` into `equivalent`, which is in `KEPT`.
  - `MutateCommand` starts `java <checkout>/mutation/RunCatalog.java`, and the JDK's source launcher compiles the file then. RunCatalog
    then runs `bin/achates --version`, which may run Gradle for up to 600 s, before phase A's snapshot.
- *Who writes the proofs.* Triage may write `mutation/equivalent/**` (`agents/paths.toml`). C1's criterion 3 asks for a proof for every
  replace-def that the deep run does not catch. No proof is listed today.
- *Shown.*
  - `equiv`: the lines above, and the form's sentence as the plan holds it.
  - `launch`: a source-launched stand-in judges by a constant. It waits (for `--version`), then copies its own source, as the snapshot
    does. Its source is edited in between. It judged by rule 1, and the snapshot, and so the key, holds rule 2.
- *What follows.*
  - (a) Suppose a run's snapshot has no proof for entry *x*. During the run (a deep run takes hours), a proof for *x* is added in the
    checkout. *x* survives, and its check reads the new proof. The verdict is `equivalent`, kept under the key with "no proof".
    - The run's own report counts *x* as `equivalent`, so outside the kill rate's denominator, on a snapshot that has no proof for it.
    - A later run on a snapshot without the proof (the proof removed again, nothing else changed) reads `equivalent` for an entry that
      has none.
  - (a) also: per survived mutant, the check writes its module and the control root's `lake build` writes its outputs. That place is
    outside the mutant's directory and not in S1 to S7, and two checks run there at once under `--jobs 2`. These builds are outside
    MC6's list. A failure there gives a harness error (the job's catch, line 290), and a crash cannot give exit 0 with the axioms
    printed. So I found no kept verdict from that part.
  - (b) needs an edit of `mutation/RunCatalog.java` while a run starts. The builders of f2, f4 and M5-F3b-f2 each edit that file and run
    `achates mutate` in the same worktree. (b) is older than round 4: today's `codeKey` is also taken after `--version`, and so is f4's
    key.
- *What would close it* (a smaller change): after its launch, RunCatalog reads nothing of the checkout except through the snapshot.
  - The equivalence proof comes from `shared/tree`. The check runs in the mutant's own root, or in the control root with that root named
    among the shared places, and it builds through the hidden command (MC6).
  - RunCatalog stops with exit 2 if the snapshot's `mutation/RunCatalog.java` is not the source that it was launched from. For example,
    `MutateCommand` launches a copy, and the snapshot compares the two.

### Notes (not findings)

- **N23. Lake writes "Lean exited with code N" for every code except 1 when Lean has logged an error** (section `lake`).
  - An error at a position, then exit 1, gives no such line. That is L1, and rightly: there is a refusal.
  - A warning, then exit 1, gives the line (L2). An error, then exit 137, gives it too (L2).

  So L1's form needs an error at a position. No machine failure that was measured gave one ("What did not break it").
- **N24. Failures that are deterministic but not Lean's are L2.**
  - A missing import gives two failed jobs captioned `Running`, with `bad import` and no position. A cycle is Lake's own error.
  - Both come from the code, not the machine, yet MC6 calls L2 "the machine's or the harness's". An entry that made one would be a
    harness error in every run: never kept, and C1's row red.
  - A deterministic Lean crash would be the same (the decision: "An L2 that repeats would still never count").
  - No catalog entry can make an import error today. A replace-def is one declaration, and neither the two lean-rewrites nor the 12 emit
    patches touch an import.
- **N25. On L1, Harness builds again** (MC6: "On L1, `Harness` builds as today"). That build is outside the classifier. It cannot move the
  verdict: every operation is an error either way.
- **N26. `ConformanceCommand` builds the runner before any operation, also when the store holds every result.**
  - So the tier's conformance and MC1's control always run Lake. On a cold control root that means the library and the runner, 21.1 s
    and 9.6 s on a quiet host. MC1 read 125 quick results in 4.8 s.
  - "The tier's own commands change only an exit" is then not quite so. A cost, not a verdict.
- **N27. The copy rule's `lstat` reads a listed path's own kind, not its parents'** (section `copy`).
  - A link that replaces a tracked directory is listed itself, and stops the run.
  - A link that `.gitignore` names is not listed. `i/k` under it is read through it, as a regular file with bytes from outside the
    checkout.
  - Those bytes are frozen in the snapshot and in the key, so no verdict is kept under a key that misses them. But the run measures a
    tree that is not the checkout's (git shows `i/k` deleted). An `lstat` of each listed path's parent directories would stop it.
- **N28. The FIFO rule rests on the order: `lstat` first, then open.**
  - Java's `Files.copy(…, NOFOLLOW_LINKS)` blocks on a FIFO (`timeout` ended it after 15 s), and the copy has no limit.
  - So a path swapped for a FIFO between the two calls would hang the run.
  - Step 1's self-test copies a FIFO "without hanging". That tests the order, not the swap.

### What did not break it

- **MC5 (a)'s key on F5's probes.** By construction, every listed file is in it. `probes3.sh`'s `key` still shows F5 on `main`'s code
  (M5-mutdeep-f4's case).
- **MC5 (a)'s copy rule on the listing** (section `copy`), as above. The install and `build/fixtures` hold only regular files and
  directories.
- **N19,** as above.
- **MC5 (d)'s ceiling, and the plant by its effect.**
  - `probes3.sh`'s `run`: 1 file changed with `GIT_CEILING_DIRECTORIES`, and 0 without.
  - `patchProblems` admits only changes of existing `.java` files under the component's prefix. So `git apply --numstat` names exactly
    the kind of file that the effect check compares.
  - An apply that changes nothing, or that changes a file the patch does not name, is a harness error under the rule. A stale patch
    stays `stale`.
- **MC6's classifier on Lake's reports** (section `lake`).
  - A type error (P11) and a late import are L1.
  - Each of these is L2:
    - an import's `.olean` cut to half: 139;
    - Lean without a thread: exit 1 with no position, or 134;
    - an exit of Lean's own after a warning, or 137 after an error.
  - Deep recursion gives the same positioned error (`maximum recursion depth`) at stack limits of 1, 8 and 64 MB. So that refusal
    does not move with the stack.
- **MC6's "no result key moves."**
  - `Diff`'s tool hash, `Harness`'s code and `EvidenceJudge`'s tool hold none of `LeanBuild`, `ConformanceCommand`, `DiffCommand` or
    `EvidenceCommand`.
  - No result with an error is stored. `Diff` stores only a pass, a not-modeled and a complete fail; `Harness` stores no error; the
    evidence witness runs no Lean.
- **MC4.** Lake's two streams reach the CLI's standard error merged, so every job line is progress. A `proofs:` module's longest job was
  40 s (N20).
- **Round 3's "What did not break it",** by `probes3.sh` on this tree:
  - the snapshot of 20,772 files in 0.9 s, with no `.lake` and no link;
  - the root's 31 links, all in `shared/tree`;
  - the cold `diff` passed in 10.0 s, at 1.7 GB;
  - nothing written outside the mutant's directory but `hsperfdata`;
  - the private directories empty, and the toolchain and the JDK unchanged.

**Next.** Round 4 was the person's and the last. It finds F7 and F8, so round 4's form is rejected. The interim rule stays unless the person
says otherwise, and the builder's step 1 does not start. Each finding has a smaller change:
- F7: a sentence of MC6, one about `one()`, and two self-test cases;
- F8: a sentence of MC5 (a), one about the equivalence check, and a check of RunCatalog's source.

M5-mutdeep-f4 is not affected: its key is the checkout's listing, and its builder may start. F8 (b) holds on `main` and under f4 alike.
The person decides whether f2 continues with these changes.

## Step 0, round 3 (reviewer, 2026-10-11): round 3's form, the last

**What was read.**
- `plan/M5-tasks.md`, "M5-mutdeep-f2" at `4ece98c2`: round 3's form (MC5 (a) to (g), S1 to S7, MC1 to MC4, "Unchanged"), round 3's
  questions, step 1's list and the resources.
- `docs/decisions.md`, "M5-mutdeep-f2, round 3's form": items 1 to 10 and the readings P1 to P10.
- The code at `4ece98c2`:
  - `mutation/RunCatalog.java`: `run` (lines 205 to 241), `CODE_ROOTS`, `hashFiles`, `statusKey`, `codeKey`, `tools`, `memoKey`, `KEPT`,
    `one`, `proofs`, `copyLean`, `diff`, `applyPatch` and `run(Path, …)`;
  - in `frontend/cli`: `DiffCommand`, `DiffUnits`, `LeanPackage.leanDir`, `FixturesCommand.findRoot`; the install's start script;
  - in `frontend/diff`: `Pins`, `Diff` (the key) and `DiffInputs`; in `frontend/fixture`: `Milestone` and `Waiting`;
  - `docs/fixture-format.md` 3.1.
- The tools as the image has them: the toolchain `leanprover--lean4---v4.34.1` (Lake 5.0.0), elan 4.2.4 and JDK 21.0.12. The container has
  a quota of 2 cores on cores 2 and 3, and 10 GB.

The probes are `probes3.sh` (new) and round 2's `probes2.sh`. Each ran in the foreground, one at a time, at host loads of 3 to 46 (other
containers' merge gates). The README of the set describes them. Records: `expected/round3.txt` and `expected/step0-r3-probes2.txt`.

**The property.** Round 2's property, with what the memo key must hold:
- A mutant's verdict is the verdict of its own planted bug.
- Every place its commands read is its own, frozen while it runs, or a store written atomically under keys that hold every input any
  writer changes.
- The verdict memo keeps a verdict under a key that holds every byte its commands read.
- A crash or an error counts as a catch only when the mutant's bug made it.
- A command is ended only when it has stopped making progress.

**The questions of round 3, and the answers.**
- *Which place outside a mutant's directory, other than S1 to S7, can a mutant's command read or write? Which member of S1 to S7 can one
  mutant's command change while another's reads it?*
  - No other place was found that a mutant's own commands write. In a root made from a snapshot of this checkout, with MC5 (d)'s
    environment, these ran: `achates diff` through the cold build, the worker JVM and the model; `achates evidence`; `lake build
    conformance`; `achates conformance --ops aaload`; and a plant's `git apply`. They wrote nothing outside the mutant's directory except
    `hsperfdata` (S5). The toolchain, the JDK, the passwd home, the checkout and `/tmp`'s other names were unchanged. The command's own
    home, cache, configuration, temporary and `ELAN_HOME` directories stayed empty.
  - S1 can be changed through a listed link (F6): its target is outside `shared/` and writable through every root.
- *Which file in a root names a place outside the root that a tool follows? Which such file does MC5 (c) miss?*
  - A listed link that the snapshot keeps as a link (F6). Lake builds a module through one. (c) misses a link inside `shared/tree` that a
    root reaches through its own top-level link.
  - After a full run, the files of the root name only the root, the toolchain and `/usr/bin/env`.
- *Which change of the checkout after the snapshot reaches a command of the run? Which verdict can be kept under a key other than that of
  the bytes its commands read?*
  - A change through a listed link (F6), including a link into the checkout's ignored `build/`.
  - A pin under `corpora/regression/`, which the code key does not hold, and a `STATUS.md` whose milestone the CLI reads otherwise than the
    key does (F5).
- *Which rule rests on something that the reviewer can vary?*
  - The listing's links (F6) and the wording of `STATUS.md`'s token (F5).
  - Lake's stream for its job lines (N16), a `--scratch` path with a space (N18), and a uid that ignores modes (N19, not measured).
  - A `--scratch` inside a git work tree: closed by MC5 (d)'s `GIT_CEILING_DIRECTORIES` (N21, measured).
- *As in round 2:*
  - No stand-in found that differs from a mutant's root by more than the bug, beyond F6. A link in `shared/tree` reaches every root alike,
    so MC2 shows its target as it was when MC2 ran.
  - No result found that MC1 or MC3 can read and the command would not compute. The pins are in each differential result's key
    (`Diff.java:174`).
  - No hang outlives MC4's limit, and no progressing command is ended (N16, N20). One Lean crash under load is recorded (N17).

### Findings

**F5. The code key does not hold every byte that the commands read. `CODE_ROOTS` leaves out `corpora/`, where `achates diff` and
`achates evidence` read each method's pinned inputs. `statusKey` reads the milestone by another rule than the CLI. So a verdict kept before a
pin lands, or before `STATUS.md`'s text moves the CLI's milestone, is read again under the same key, although the commands would now read
other bytes and run other rows or other fixtures.** (`probes3.sh`, sections `key` and `run`; `expected/round3.txt`.)
- *What the form says.*
  - (a): "The code key is taken from `shared/tree` (the same `CODE_ROOTS` and reduced `STATUS.md`, over the listing of the copy) … So every
    verdict is kept under the key of the bytes that its commands read."
  - Decision, item 2 (a): "So the memo key is the key of the bytes that every command of the run reads."
  - (b): "every other top-level name of `shared/tree`, linked".
  - "Unchanged": "the verdict memo and its key … The key is taken from the snapshot (MC5 (a)), by the same rule."
- *What the code does.*
  - `CODE_ROOTS` (`RunCatalog.java:1492`): `frontend`, `generator`, `lean`, `conformance`, `tests`, `bin`, `build-logic`, `gradle`,
    `scripts`, `docs/promise`, five top-level files and `mutation/RunCatalog.java`. Its Javadoc: "What a verdict can depend on besides the
    entry". There is no `corpora`.
  - `diff` and `evidence` read the pins of a method from `<root>/corpora/regression/<method>.ndjson` (`DiffCommand.java:226`,
    `DiffUnits.java:104`, `Diff.java:152`). They put them first among the method's input rows (`DiffInputs`), and each result's key holds
    them (`Diff.java:174`). Triage writes them (PLAN §9.6 and §10.2). Under (b), every root links `corpora` when the listing has it.
  - The CLI's milestone is "the first `M<n>` after `**Milestone:**` in `STATUS.md`" (`docs/fixture-format.md` 3.1). It is found anywhere
    in the file: `Milestone.java:14`, `\*\*Milestone:\*\*\s*M([0-9]+)`. It decides which parts are active, and that a waited task of an
    earlier milestone is done (3.1).
  - `statusKey` (`RunCatalog.java:1537`) takes it from the first line that begins `**Milestone:** M` followed by digits, with one space.
- *Shown.*
  - `key` (a): `RunCatalog.codeKey` on a scratch checkout is `784bb0b3…` before a pin, with the pin added untracked, and with it committed.
  - `run`: `achates diff` over `review.Bools#unused(ZI)I` in a root made from the snapshot gives 60 rows and passes. The same root, as the
    snapshot of a checkout that differs only by two pins of that method under `corpora/regression/`, gives 62 rows, recomputed (0
    memoized).
  - `key` (b): a paragraph above the token line that names `` `**Milestone:** M6` ``. The hand-off paragraphs name the next token so ("M5-S1
    sets `**Milestone:** M5`", today below the token line at line 329), and paragraphs are added at the top. The code key and `statusKey`
    are unchanged (milestone 5). The CLI's milestone is 6.
  - `key` (c): the token line written `**Milestone:**  M5`, with two spaces. `statusKey`'s milestone is empty, and stays the same for
    `M6`. The CLI reads 5, then 6. The code key is the same for both.
- *What follows.*
  - *A pin lands.* Every verdict kept before is read again under the same key, although every `diff` and `evidence` of a mutant would now
    run the pinned rows. A mutant that only a pinned input catches stays `survived`, from the memo. When a pin is removed, the reverse
    holds.
  - *`STATUS.md`'s text moves the CLI's milestone but not `statusKey`'s.* The commands judge another set of active fixtures, and count
    the waited tasks of the old milestone as done, under the old key.
  - Neither gap is new with round 3: today's `codeKey` has both. But round 3's form keeps "the same `CODE_ROOTS` and reduced `STATUS.md`"
    and states that the key now holds every byte that the commands read. That sentence is what fails.
  - The tier's own results are keyed right, since each result's key holds the pins. Only the verdict memo (S3) is not.
- *What would close it* (a smaller change). Any one of:
  - `CODE_ROOTS` gains `corpora`, a word in step 1's `RunCatalog.java`, and `statusKey` takes the milestone by 3.1's rule, the pattern of
    `Milestone.current`;
  - by construction: the key hashes every listed file under every top-level name that a root links, with `STATUS.md` reduced by 3.1's
    rules. The cost is a memo miss after any commit to `docs/` or `plan/`;
  - a root links only the names that the key holds. MC2 then stops a run whose commands need another name, since its keys differ from
    MC1's.

**F6. `git ls-files -z -co --exclude-standard` lists a symbolic link as one path, whether it is tracked or not and whether it names a file
or a directory. The form does not say what the snapshot does with one. A copy that keeps links (`tar`, `cp -a`, `rsync -a`; `copyLean` and
P5 use `cp -a`) keeps it. Then `shared/tree` is not frozen through it: what the link names can change after the snapshot, a root's commands
and Lake read it, and a command can write it through the link. The code key read the target at the snapshot. MC5 (c) checks only the root's
own links and the content of copied files. So it misses a link inside `shared/tree` that a root reaches through its own top-level links.**
(`probes3.sh`, section `link`; `expected/round3.txt`.)
- *What the form says.*
  - (a): the listed files "are copied to `<scratch>/shared/tree`", and both copies "are made read only". Decision, item 2 (a): "with their
    bytes as they are when read".
  - (b): "every other top-level name of `shared/tree`, linked"; "`lean/`: a writable copy of `shared/tree/lean`".
  - (c): "no copied file (in `lean/` or the plant's tree) names the checkout's absolute path …"; "every link points into `shared/tree`".
  - S1: "frozen, read only once made. A command that wrote there would fail".
  - (f): "The checkout is not read after the snapshot, and `shared/` is read only".
- *Shown.* A scratch checkout has four untracked links. `tests/values/linked.ndjson` names a file outside it, and
  `tests/values/built.ndjson` names its own ignored `build/out.ndjson`. `tests/extra` names a directory, and `lean/AchatesExec/Linked.lean`
  a module outside.
  - The listing has all four. The snapshot (`tar`) keeps all four as links. `chmod -R a-w` does not reach their targets.
  - The root passes (c) as written:
    - `lean/` equals `shared/tree/lean` (`diff -r --no-dereference`), and `build/` is empty;
    - no copied file of `lean/` names the checkout or the scratch directory;
    - the root's three links point into `shared/tree`.

    A walk of the root that does not follow links sees the module's link, which points outside. It does not see the two value files,
    which a command reaches only through the root's link `tests`.
  - `RunCatalog.hashFiles` over the three value files of `shared/tree` gives `a140ceb2…` at the snapshot. After the targets change it gives
    `6d7eba5d…`, and a reader in the root sees the new bytes: of the file outside, and of the checkout's ignored build output.
  - Both targets are writable through the root; the tracked file is not.
  - `lake build` in the root's `lean/` builds the linked module, and `main` prints `answer=1`. After the module outside changes, Lake
    rebuilds it, and `main` prints `answer=2`. Lake's records name the link's path in the root, not its target.
- *What follows.*
  - A verdict computed after a target changes is kept under the key of the bytes read at the snapshot.
  - A target that one mutant's command writes is read by the others. S1 is then neither frozen nor read only.
  - MC2 shows a target only as it was when MC2 ran.
  - Under the other reading, a copy that follows links (Java's `Files.copy`, `cp -L`), a link to a file becomes its bytes, frozen. But a
    link to a directory is listed as one path. `Files.copy` makes an empty directory of it, and `cp -L` copies everything under it, ignored
    build output included.
  - Today's tree lists no link. But git tracks links, and an untracked link is not ignored.
- *What would close it* (a smaller change):
  - (a) says that the snapshot copies each listed path by its bytes, and stops with exit 2 on a path that is a symbolic link (or is not a
    regular file);
  - phase A checks that `shared/tree` holds no link, beside its `.lake/` check.

  Then (c)'s "every link points into `shared/tree`" covers every link that a command can reach.

### Notes (not findings)

- **N15. Round 2's `cli` section no longer runs on this tree.** `probes2.sh`'s section `cli` (and `probes0.sh`) are now stopped by
  `main`'s constant extraction: "constant extraction refuses this JVM input argument: -agentlib:jdwp=…". Round 3's section `run` replaces
  them with a full run, with MC5 (d)'s environment and no agent.
  - Sections `elan`, `jvm`, `seed` and `tripwire` behave as in round 2.
  - This time the race of `elan` lost 76 of the 200 new entries and all 20,000 earlier lines. That is F3's mechanism, which no command
    reaches under (d).
- **N16. Lake writes its job lines on standard output.** Measured with the output a file; round 2's N13 measured them through a pipe. Its
  `info:` lines go to standard error.
  - MC4 says "Progress is a line on standard error". `LeanBuild.lake` copies Lake's lines, so the CLI's progress is fine.
  - RunCatalog's own Lake builds are `lake build AchatesExec [conformance]` (900 s) and `proofs` (1,800 s). Today they go through `run`,
    which merges the two streams. MC4 should count a Lake job's line on either stream, or say that these builds keep their limit from the
    start. The times in N20 allow either.
- **N17. One Lean crash, not repeated.**
  - In the run's root, with MC5 (d)'s environment, at load 13.6 rising to 26.4: `lake build AchatesProof.Array AchatesProof.Runtime`.
  - Both `lean` processes exited 139 (`SIGSEGV`) after 36 s and 40 s, with 4.8 s of user CPU between them. `memory.events` shows no event.
  - Six later runs did not repeat it: four rebuilds of the two modules, and two cold sequences at loads 25 and 46.
  - Had it been a mutant's `proofs:` suite, `one()` would give `caught`: any exit but 124 and 2 (`RunCatalog.java:610`). In a replace-def
    build it gives `does not compile`. Both verdicts are kept (`KEPT`).
  - S7's reading apart (N6) covers only catches whose failing rows are timeouts or crashes. A build that a signal ends is in neither.
  - For C1's step 3 and the architect: make a Lake failure whose error is "Lean exited with code 1xx" (a signal) a harness error, or
    rerun it once.
- **N18. A space in the scratch path stops the run.** The install's start script splits `JAVA_OPTS` at spaces. With a space in the path,
  the JVM fails: "Could not find or load main class b.home". That is a stop in MC2's stand-in, never a verdict. RunCatalog can refuse such
  a `--scratch` at the start.
- **N19. The read-only modes rest on a user without `CAP_DAC_OVERRIDE`.** This applies to S1 and to each command's `ELAN_HOME`. For root,
  a write there succeeds, so "a command that wrote there would fail" no longer holds. Not measured: this container refuses `unshare -r`.
  No command was found that writes there (question 1).
- **N20. Cost on a busy host.**
  - The cold `diff` of one fixture (the library, its objects, one package) took 12.0 to 16.1 s at loads 3 to 7. Its peak RSS was 1.8 to
    2.1 GB.
  - A cold replace-def root (library, conformance runner and the two proof modules) took 115 s at load 25 and 189 s at load 46. Item 6
    gives 30.7 s at load 8.6, without the proofs.
  - The longest job took 40 s, far under 900 s and 1,800 s. Two roots at once fit in 7 GB.
  - Item 6's "about 2.1 hours of builds" holds on a quiet host. On a host shared with gates it can be several times that.
- **N21. `GIT_CEILING_DIRECTORIES` matters.** In a plant under a git work tree, `git apply -p1` without it exits 0 and changes no file;
  with it, it changes 1. RunCatalog's scratch must lie outside the checkout, but it may lie in another work tree. Step 1's self-test could
  plant in a scratch inside a git work tree.
- **N22. Lake's own names.** With MC5 (d)'s environment, `lake env` gives:
  - `ELAN_TOOLCHAIN=leanprover/lean4:4.34.1`;
  - `LAKE_CACHE_DIR=<ELAN_HOME>/toolchains/leanprover--lean4---4.34.1/lake/cache`, without the `v`;
  - `LAKE_CONFIG=<HOME>/.lake/config.toml`.

  All three lie in the command's own directories, and nothing was written there: the artifact cache is off. The directory that the form
  derives by elan's naming, `leanprover--lean4---v4.34.1`, is the one that exists.

### What did not break it

- **MC5 (a) on this checkout:** 20,763 listed files (153 MB), copied in 0.7 to 0.8 s. The install and the built fixtures took 0.4 to
  0.5 s, and the read-only modes 0.3 s, at loads 3 to 7 (P8: 2.4 s, 1.0 s and 0.2 s). The snapshot has no `lean/.lake` and no link.
- **MC5 (b) and (c) on the real snapshot.**
  - At the root's making: `lean/` is equal, `build/` is empty, no copied file names the checkout or the scratch, and all 31 links point
    into `shared/tree`.
  - The CLI finds the root through the root's link `versions.toml` (`FixturesCommand.findRoot`), and `LeanPackage` names the root's own
    `lean/`.
  - `--built shared/fixtures` is only read: it was read only, and the run passed.
  - After the run, the files of the root name only the root, the toolchain and `/usr/bin/env`.
- **MC5 (d).**
  - No name in the toolchain's `bin/` is also found later on `PATH` (in the JDK's `bin/`, `/usr/local/bin`, `/usr/bin` or `/bin`).
  - `lake env` names only the package, the toolchain and the command's own directories (N22).
  - The private directories stayed empty after every build and the full run.
  - No file of the toolchain or of the JDK changed (S4).
  - `hsperfdata` aside (S5), nothing was written in `/tmp` or the passwd home (S6).
- **`GIT_CEILING_DIRECTORIES`** (N21).
- **MC1 and MC3.** A differential result's key holds the pins, so a result read below holds the pins of the tree that computed it.
- **MC4.** No hang found, and no progressing command found that the limit ends (N16, N20).
- **Round 2's `seed`.** As F2 (`answer=11`, then "package directory not found"). Round 3 copies no `build/`, so it does not apply.

**Next.** Round 3 was the last (PLAN §11.8). The form is rejected after three rounds, and F5 and F6 go to the person. The interim rule
stays in force. The builder's step 1 does not start on this form. Each finding has a smaller change above, within step 1's paths (F5) or
one sentence of (a) and a check in phase A (F6). The person decides whether f2 continues with them, and whether a check of those sentences
comes first.

## Step 0, round 2 (reviewer, 2026-10-11): the redesign, MC5 and the amended MC1 to MC4

**What was read.**
- `plan/M5-tasks.md`, "M5-mutdeep-f2" as ported at `07097970`: the redesigned form (MC5 (a) to (g), MC1 to MC4, "Unchanged"), round 2's
  questions, the interim rule, step 1's list, the resources and the acceptance.
- `docs/decisions.md`: "M5-mutdeep-f2, F1: the interim rule"; "M5-mutdeep-f2, the redesign" (the class, K1 to K10, items 1 to 11, the
  notes' table); "M5-mutdeep-f2, the port onto main" (MC5 (g)).
- The code at `bf7b6392`, which this branch has not changed: `mutation/RunCatalog.java` (`run`, `control`, `copyLean`, `patchRoot`,
  `plant`, `codeKey`, `tools`, `onePatch`, `judgePatch`); in `frontend/cli`: `LeanPackage`, `LeanBuild`, `DiffUnits`, `DiffCommand`,
  `FixturesCommand.findRoot`; `frontend/diff/.../Diff.java` (the key, `compute`); `frontend/conformance/.../Harness.java` (the key,
  `leanIdentity`) and `BatchProcess`; `frontend/jvmrun/.../Worker.java`; `frontend/verify/.../MemoCache.java`;
  `frontend/fixture/.../CompileCache.java`; `bin/achates`.
- The tools as the image has them: elan 4.2.4 (`/cache/elan`, `ELAN_HOME`), Lake 5.0.0 with Lean 4.34.1 (`lean/lean-toolchain`), JDK
  21.0.12. The container's environment: `ACHATES_CACHE=/cache/achates`, `ELAN_HOME=/cache/elan`, `HOME=/home/agent`.

The probes are `tests/fixtures/review/M5-mutdeep-f2/probes2.sh` (new) and round 1's `probes0.sh`, each run in the foreground on cores 2
and 3. The README of the set describes them. Records: `expected/round2.txt`, `expected/round2-races.txt`, `expected/step0-r2.txt`.

**The property.** A mutant's verdict is the verdict of its own planted bug. Every place its commands read is its own, frozen while it runs,
or a store written atomically under keys that hold every input any writer changes (the redesign, item 1). A crash or an error counts as a
catch only when the mutant's bug made it, never a copy, a root or a rebuilt module that differs from what MC2 showed. A command is ended
only when it has stopped making progress, after the same seconds as today.

**The questions of round 2, and the answers.**
- *Which place, other than the checkout's store in phase B and the verdict memo, can two mutants of one run both write, or can one write
  while another reads it?*
  - `$ELAN_HOME/known-projects`, which elan's proxy rewrites, in place, for every `lake` or `lean` run in a directory it has not seen. Under
    MC5 that is every mutant's root and every package each mutant builds. Two at once lose and tear its entries (F3).
  - With (b)'s second way to start a java-patch mutant's `build/`, the stand-in's `lean/`. Every seeded mutant builds against it, and Lake
    writes there what it lacks (F2).
  - `/tmp/hsperfdata_<user>/`, which every JVM writes whatever `TMPDIR` and `java.io.tmpdir` say (F3; one file per process, read by no
    command).
- *Which stand-in passes MC2 while a mutant's directory, made by the same code, differs from it by more than the planted bug?*
  - A mutant whose `build/` is seeded from the stand-in's: its Lake packages name the stand-in's `lean/` (F2).
  - Any mutant after a change of the checkout's tracked files that leaves `git status` as it was (a commit, a merge, a reset), or after any
    change made before the tripwire's baseline: MC2 showed the tree before the change (F4).
- *Which result can MC1 or MC3 read that the command would not compute?* None found (N14).
- *Which hang outlives MC4's limit, and which progressing command does MC4 end?* None found. The pinned Lake writes a line for each job
  that it runs, as the job ends, when its output is a pipe (N13).
- *Which change to a frozen place does the tripwire miss, or notice only after a verdict computed after the change is kept?*
  - A commit, a merge or a reset of the checkout: `git status` is the same before and after.
  - An ignored file: every mutant's root copies the checkout's `lean/` with its ignored `.lake/`.
  - Any change made before the baseline, which is taken after phase B, while the verdict memo's code key is taken in phase A.
  - A rename away and back.
  - Outside what it watches: `ELAN_HOME`, `/tmp`, the passwd home and other mutants' directories (F4; F3 and F2 name the places that are
    written there).

### Findings

**F2. MC5 (b)'s second start of a java-patch mutant's `build/`, a copy of the stand-in's, carries each Lake package's `lake-manifest.json`.
Lake builds a package against the `lean/` that its manifest names, not the one its rewritten `lakefile.toml` names. So a seeded mutant's
packages build against the stand-in's `lean/`. Once the stand-in's directory is removed, every such build fails, and a java-patch `diff`
counts the failure as a catch. While the directory is kept, every seeded mutant reads it and Lake writes into it. MC2 cannot show either:
the stand-in itself started from an empty `build/`.** (`probes2.sh`, section `seed`; `expected/round2.txt`.)
- *What the form says.*
  - (b): "The root's `build/` starts empty, or as a copy of the java-patch stand-in's from MC2, which then lies under `<scratch>/shared/`.
    The builder measures both and records the choice."
  - The redesign, item 2 (b): "Either keeps (b)."
  - MC2: "A mutant's directory is made by the same code from the same frozen inputs, and only the mutant writes it. So it differs from its
    stand-in only by the planted bug and by its store's lower layer."
  - (b): a mutant's directory "is made fresh when the mutant starts and removed when it ends (unless `--keep`)". The stand-ins are "made by
    the code that makes a mutant's directory".
- *What the code does.*
  - `LeanPackage.lakefile` (`LeanPackage.java:36-52`) writes `[[require]] name = "Achates"` with `path` the absolute `<root>/lean`.
    `LeanPackage.write` (lines 75-81) rewrites `lakefile.toml` when its bytes differ, and writes no `lake-manifest.json`.
  - Lake writes `lake-manifest.json` into the package on its first build, with the dependency's absolute `dir` (`info: gen: no previous
    manifest, creating one from scratch`).
  - The fixture packs `<root>/build/fixtures-lean/<pack>` (`DiffUnits.java:136-146`) and the chunk packages
    `<root>/build/gen/s<seed>-n<n>/lean/<compiler>/c%04d` (lines 363 and 431-444) are such packages. A seed copies all of them.
  - `LeanBuild.prepare` (`LeanBuild.java:41-52`) builds `AchatesExec` in the `lean/` of the command's root, then runs `lake build` in the
    package.
- *Shown.* Two roots, `A` and `B`, each with a stand-in for `lean/` (`answer` is 1 in `A`, 2 in `B`), and a package in the form of
  `LeanPackage.lakefile`, made and built in `A/build/pkg`.
  - `A/build` is copied to `B/build`, and the lakefile's `path` is rewritten to `B/lean`. `lake build` in `B` builds nothing. The package
    runs `answer=1`, and its manifest still names `A/lean`.
  - A module of `B`'s package is changed (`answer + 10`, as a patched emitter writes it), and `A`'s object of `AchatesExec` is removed.
    `lake build` in `B` rebuilds `AchatesExec:c.o` **in `A/lean/.lake`** (new modification times on `AchatesExec.c.o.export`, `.hash` and
    `.trace`; the object got its inode number back). The package runs `answer=11`, built against `A`'s `lean/`; `B`'s would give 12.
  - `A` is removed, as a stand-in's directory is when it ends: `error: Achates: package directory not found: <work>/seed/A/lean`, `lake`
    exit 1.
  - Controls. The same package written fresh in `B` runs `answer=2`, and its manifest names `B/lean`. In a root `C` whose `lean/` is a
    copy of `A`'s, `A/build` copied in with its `lake-manifest.json` removed builds nothing and names `C/lean`.
- *What follows.*
  - *The stand-in's directory is removed.* Every seeded java-patch mutant's first `lake build` of a package it copied fails. `prepare`
    throws, and `Diff.compute` (`Diff.java:249`, caught at 208-209) makes it an error of the method. `achates diff` exits 1
    (`DiffCommand.java:236`). `judgePatch` (`RunCatalog.java:1266-1281`) then gives `caught`, detection `error`, whenever the patch
    changed a fixture part. That holds at every `--jobs`.
  - MC2 passes: the stand-in's own packages were made in its own root, so their manifests name its own `lean/`. The tripwire passes: the
    seed under `<scratch>/shared/` does not change.
  - *The stand-in's directory is kept* (`--keep`, or kept so that the seed builds). Every seeded mutant builds against a `lean/` that is
    neither its own nor under `<scratch>/shared/`, so it is outside the tripwire. Lake writes there the objects that it lacks. Two seeded
    mutants at once then both build in one `lean/`, the race of K1 (M4-T14).
  - The same holds for any `build/` copied from one root to another: from the control root, or from one mutant to the next.
- *What would hold* (the architect's choice):
  - every root's `build/` starts empty; or
  - a seed carries no `lake-manifest.json`, and no other file of the copy names another root. In the probe, `C`'s copy without its manifest
    built against its own `lean/` and rebuilt nothing. Whether that holds for the CLI's packages is the builder's measurement. MC2 then
    has to show a seeded directory too, since its stand-in is the unseeded one.

  Either way, item 2 (b)'s "Either keeps (b)" goes.

**F3. MC5 (b)'s environment does not hold the tools' own state, and `ELAN_HOME` is not read only. Every `lake` and `lean` that a mutant's
commands run goes through elan's proxy. The proxy rewrites `$ELAN_HOME/known-projects` in place, with no lock, for each directory that it
has not seen. Under MC5 that is every mutant's root and every package that each mutant builds. Two calls at once lose entries, and sometimes
most of the file, and tear lines. Every JVM also writes `/tmp/hsperfdata_<user>/<pid>`, whatever `TMPDIR` and `java.io.tmpdir` say. No
verdict was found that depends on either. But each is a place that two mutants of one run both write, outside their directories and outside
the tripwire, and MC5 says there is none but keyed stores.** (`probes2.sh`, sections `elan`, `jvm` and `cli`; `expected/round2.txt`,
`expected/round2-races.txt`.)
- *What the form says.*
  - (b): "its environment: `TMPDIR`, `java.io.tmpdir`, `HOME` and `XDG_CACHE_HOME` inside it. `ELAN_HOME` and the toolchains are read
    only."
  - (c): "the toolchains" are among what "is read only to them, and made before them".
  - The redesign, item 1: "MC5 leaves no member but keyed stores". Its "Why each part": "The environment covers K7 and K8 without the plan
    knowing what each tool writes."
  - (f) watches the checkout and `<scratch>/shared/` only.
- *What the tools do.*
  - `lake`, `lean` and five other names in `/cache/elan/bin` are one binary, elan's proxy, and `PATH` finds them first.
  - Run in a directory with a `lean-toolchain`, the proxy adds the directory to `$ELAN_HOME/known-projects` if it is not listed. It reads
    the file and writes it whole.
  - The mutants' commands run it in every new directory: RunCatalog's `lake build` in each copy of `lean/` (one per mutant under MC5);
    `lake --version` in `lean/` (`Harness.leanIdentity`, `Harness.java:113-121`, and `RunCatalog.tools`); and `LeanBuild`'s `lake build`
    in `lean/` and in each package, into which `LeanPackage.write` copies `lean-toolchain`.
- *Shown* (`elan`, on a private `ELAN_HOME` whose `toolchains` are linked and only read):
  - (i) One `lake --version` in a new directory writes the file.
  - (ii) With the file read only, the call exits 0 and records nothing: a failed write is ignored.
  - (iii) With `ELAN_HOME` read only and the file writable, the call records the directory, and the inode stays: the file is written in
    place, not renamed.
  - (iv) Two loops of 100 calls each, at once, each call in a new directory, on a file of 20,000 lines. Every call exits 0. In the three
    runs, 21, 13 and 18 of the 200 new directories were missing afterwards. Of the 20,000 earlier lines, 14,670, 15,636 and 0 were lost.
    The first two runs each left a torn line, such as `/prefill/04364/home/someone/.../build/fixtu`.
  - (v) The host's `/cache/elan/known-projects`, which every session on the host shares, was read only. It has 2,266 lines, 1,745 of them a
    fixture pack or a generated chunk of the CLI. Its first line is empty, and its second is two checkouts' paths torn into one:
    `.../wt/M5-t0cost-f1/build/fixtures-lean/ecj/java/spec/ConvI2Lenye/projects/codetrans/achates/wt/M5-T10b/lean`.
  - `jvm`: with `HOME`, `TMPDIR`, `XDG_CACHE_HOME` and `-Djava.io.tmpdir` in a directory of its own, a JVM has `user.home=/home/agent`
    (the passwd home), and `/tmp/hsperfdata_agent/<pid>` exists while it runs. Its own home, temporary and cache directories stay empty.
  - `cli`: one `achates diff` with that environment, and its own directory as its working directory, stopped at `LeanBuild.prepare`. Its
    two JVMs appeared in `/tmp/hsperfdata_agent`. Nothing else appeared: its own home, temporary and cache directories stayed empty, and
    nothing was new in the passwd home (outside `.claude*`) or in the checkout (outside `build/`).
  - The worker JVMs (`Worker.java:39-43`) and the conformance batch JVMs get no `java.io.tmpdir` from the CLI. Only an option in
    `JAVA_TOOL_OPTIONS` or `JDK_JAVA_OPTIONS`, which every JVM reads, would reach them.
- *What follows.*
  - No verdict was found that depends on either place. elan reads `known-projects` only to add to it, and for `elan toolchain gc`. It
    ignores a failed write. No command reads `hsperfdata`.
  - But the construction that the form claims does not hold. Two mutants of one run both write one file outside their directories, and
    MC5's class keeps a member that is neither their own, nor frozen, nor a keyed store.
  - (c)'s "the toolchains" cannot be frozen as written: `ELAN_HOME` changes with every mutant. A tripwire that watched it, as (c) suggests,
    would stop every run.
  - Under MC5 the file grows by a mutant's root and every package that the mutant builds, tens per `diff`. Each new directory rewrites it
    whole. At `--jobs 2`, the losses shown are routine, in a file that every session on the host shares.
- *What would hold* (the architect's choice). Either:
  - name these places in (e), with the reason that no result reads them, and drop "read only" and "covers K8"; or
  - give each command an `ELAN_HOME` of its own: the binary and `settings.toml` copied, the toolchains linked and only read, as the probe's
    private `ELAN_HOME` is; or
  - run the toolchain's own `lake` instead of elan's proxy.

  For the JVMs: name `/tmp/hsperfdata_<user>` (or `-XX:-UsePerfData`, a change to `frontend/jvmrun`, outside step 1's paths), and say that
  `HOME` does not move Java's `user.home`.

**F4. The tripwire's state of the checkout is `git status`. That shows neither content, `HEAD` nor ignored files, and it is taken after
phase B. So it misses a commit, a merge or a reset of the checkout, a change to the ignored `lean/.lake/` that every mutant copies, and any
change made during phases A and B. Mutants then run on a tree that MC2 did not show. They keep their verdicts in the memo under the code key
of the tree of phase A, and a later run of that tree reads them.** (`probes2.sh`, section `tripwire`; `expected/round2.txt`.)
- *What the form says.*
  - (f): "After phase B, RunCatalog records the state of what (c) freezes: the checkout's `git --no-optional-locks status --porcelain=v1
    -uall` ... After each mutant, before its verdict is kept, it compares the state again."
  - (f): "Every verdict computed while the change was in place belongs to a mutant that finishes after the change. So it is checked after
    the change, and it is not kept."
  - The redesign, item 2: "(f) turns any place that this analysis missed into a stop, never into a verdict."
  - (c) freezes "the checkout's files, linked".
  - (b): a mutant's root has "a real copy of `lean/` with its build (`cp -a`)", made "when the mutant starts".
  - "Unchanged": "the verdict memo and its key".
- *What the code does.*
  - The verdict memo's key holds `codeKey(root)` (the files of `CODE_ROOTS` and the reduced `STATUS.md`) and `tools()`. Both are taken at
    the run's start (`RunCatalog.java:240`), before the controls.
  - `copyLean` (`RunCatalog.java:921`) copies the checkout's `lean/` with `cp -a` when a mutant starts. `.gitignore` ignores `lean/.lake/`.
  - MC1 runs the tier's whole command first. At deep that takes hours: reading the 125 deep conformance results alone took 2,588.7 s.
- *Shown* (a scratch checkout; the state hashed as the tripwire would take it, beside the hash of one tracked file):
  - the baseline: status `e3b0c442…` (empty), `L.java` `4f4adb67…`;
  - an edit: status `b9ef9ec3…` (seen);
  - the same edit committed: status `e3b0c442…`, `L.java` `3c268822…`;
  - a merge of another branch: status `e3b0c442…`, `L.java` `f7c70bc6…`;
  - `reset --hard` two commits back: status `e3b0c442…`, `L.java` `4f4adb67…`;
  - an ignored `lean/.lake/.../A.olean` written, then rewritten: status `e3b0c442…` both times;
  - a file under `shared/` renamed away and back: path, size, modification time and inode the same, while a reader between saw it absent.
- *What follows.*
  - A merge into the checkout (`ops/finish`), a commit made in the checkout, or a `STATUS.md` hand-off committed there changes what mutants
    read without changing `git status`. The hand-off's milestone is part of the code key and decides which fixtures are active. So do the
    patch files, the module sources that `plant` copies, `conformance/cases`, `tests/` and `lean/`.
  - Every mutant that starts after the change runs on a tree that MC2 did not show, and keeps its verdict under the old code key.
  - A change made during phase A or B is in the baseline, so not even an uncommitted edit stops the run. MC1 at deep makes that window
    hours long.
  - The copy of `lean/` is the one shared input that (c) does not freeze and (f) cannot see. If its `.lake/` is being written when a
    mutant copies it (a build in the checkout, say), the mutant's root differs from the stand-in's in its build, and nothing notices.
- *What would hold* (the architect's choice):
  - take the checkout's state by content: the code key that the memo key already holds, with `HEAD`;
  - take it at the run's start, with the memo key, and compare it at the end of phase B and after each mutant;
  - make the `lean/` that mutants copy a built copy under `<scratch>/shared/`, made in phase A and watched with the rest (N9).

  The rename away and back is inherent to comparing states. The decision already says that (f) does not replace the construction.

### Notes (not findings)

- **N8. The working directory.** (b) lists every place a mutant's commands may write, but not their working directory. Today `run` gives
  every CLI command the checkout as its working directory (`RunCatalog.java:2553-2554`; `lake` runs in the copy's `lean/`, `git apply` in
  the plant's tree). The CLI's JVM and the JVMs it starts inherit it (`Worker`, conformance's `BatchProcess` with no directory). A JVM's
  fatal-error log (`hs_err_pid<pid>.log`) goes there, and so would a heap dump. In the checkout such a file stops the run through the tripwire: a stop, not a verdict. Here core files
  go to `systemd-coredump`. The `cli` probe ran with its own directory as its working directory and wrote nowhere else.
- **N9. Each mutant's copy of `lean/` has no objects to link with.** This checkout's `lean/.lake/` holds 17 `.olean` and no
  `*.c.o.export`. So each java-patch mutant's first `diff` would build `AchatesExec:static.export` in its own copy (`LeanBuild.library`),
  which today's one java-patch root builds once per run. The redesign's item 10 counts only the `cp -a`. A built copy under
  `<scratch>/shared/` (F4) would serve both.
- **N10. `ACHATES_CACHE`.** The container sets it (`/cache/achates`), and (b)'s environment does not name it. Every mutant command gets
  `--cache` today, so none falls back to it. MC3's "from `--cache` and `--cache-below` or their variables" should not let an inherited
  `ACHATES_CACHE` become a mutant's upper store.
- **N11. Two invocations on one checkout.** (d) says that they "share nothing but keyed stores". At its end, one invocation writes a
  tracked file (the splice). At its start, `bin/achates --version` writes the checkout's install, its `build/.achates-launcher.lock` and,
  when stale, Gradle's outputs. The other invocation's tripwire stops on the splice, which `git status` shows (exit 2), and not on the
  others. These are stops, not verdicts. But once the interim rule ends, runs that the form allows will stop.
- **N12. Where the stand-ins and the control root lie** is not said. If they lie under `<scratch>/m/<name>`, an id can name one: the
  grammar admits `control`. That is harmless unless something in phase C reads them, and F2's seed is such a reader.
- **N13. MC4's Lake lines (N3 of round 1, answered).** Lake 5.0.0 (Lean 4.34.1), its output a pipe, writes `✔ [n/m] Built <target>
  (<time>)` for each job that it runs, as the job ends. Jobs that are already up to date write nothing. A build with nothing to do writes
  only `Build completed successfully (n jobs).` So the CLI needs no line of its own for each package. A single long job writes nothing
  until it ends.
- **N14. MC1 and MC3 (question 3).** Nothing found.
  - The checkout's store in this container is `/cache/achates`, which every worktree and session shares.
  - The keys that MC1 and MC3 read hold the harness's code: `Diff`'s `toolHash` (`Diff.java:60-61`, the jars of `Diff`, `Verdict`,
    `ValueCodec`, `JvmRunner`, `HeapMonitor` and `InputGenerator`), and conformance's `harnessCode` (`Harness.java:190-192`). They hold
    no root path and no runner binary. So MC1, on a control root, reads what the tier kept.
  - Reading below writes nothing below: `MemoCache.get` and `CompileCache.restore` only read.
  - A rebuilt component's jar is in neither tool hash. The extraction memo's identity hashes the anchors' jars by entry content, so a
    rebuilt component reads the checkout's extraction only if its classes are the same bytes.

### What did not break it

- **Round 1's `probes0.sh`, again on this tree:** F1 as in round 1. `A`'s `Funs.lean` in `javac/c0000` is `5720f138…` as written and
  `64005910…` when `A` would build. The class directories got new modification times, and `kotlinc`'s a new inode. 27 s wall, about
  33 CPU s (`expected/step0-r2.txt`). This is the mechanism that MC5 (b) removes by giving each java-patch mutant its own root.
- **A stale Lake lock.** A `.lake/build/lake.lock` holding a dead PID, as a copy of `lean/` could carry, did not stop a build. Tried by
  hand, not kept in the set.
- **The CLI's own writes, up to its first Lean build,** with the environment of (b): none outside its directory but `hsperfdata` (`cli`).
  kotlinc, ecj and javac in-process wrote nothing to the passwd home or to the command's own temporary directory. Other names under `/tmp`
  were not looked at.
- **MC3's sub-stores, MC1's keys, MC4's limits against progress, and the stores' keys against each input a mutant changes:** as in round
  1, and N14.
- **MC5 (g)** (`--check-planting` under (b) to (f)): nothing beyond F2 to F4, which reach it through (b) and (f).

**Next.** F2, F3 and F4 go to the architect (rule 1 (e)). The builder's step 1 does not start: it waits for a round of step 0 that finds
nothing. Round 3 is the last (PLAN §11.8). The interim rule holds until f2 merges.

## Step 0, round 1 (reviewer, 2026-10-10): the form MC1 to MC4

**What was read.**
- `plan/M5-tasks.md`, "M5-mutdeep-f2" (MC1 to MC4, "Unchanged", the steps, the acceptance), and M5-mutdeep-f1's section.
- Decision "M5-mutdeep" (`docs/decisions.md`), items 1 to 6, and its evidence `docs/notes/m5-mutdeep.md`, sections 1 to 5.
- `docs/mutation.md`; `docs/runs/M4.md`, M4-T9a (the quick run at `--jobs 2`); `docs/notes/m5-t1c-shared-deep.md` and
  `m5-t1c-shared-deep-rerun.md` (deep conformance by operation).
- On this branch at `bf7b6392` (`main`): `mutation/RunCatalog.java` (whole); in `frontend/cli`: `DiffCommand`, `DiffUnits`, `LeanBuild`,
  `LeanPackage`, `PackagePlan`, `GoldenIr`, `ExtractionMemo`, `EvidenceCommand`, `EvidenceJudge`, `FixturesCommand` (`dump`),
  `MutationRows`; `frontend/diff/.../Diff.java` (the key, the store rule, the order of a method's work) and `LeanKeys`;
  `frontend/verify/.../MemoCache.java` and `RuntimeKey.java`; `build-logic/.../JavaModulePlugin.java`; `bin/achates`; `scripts/gate.sh`
  (`tier_t0`, the mutation rows) and `Makefile`.

No code of the task exists. The attack on MC2 runs today's CLI on a java-patch root made as `RunCatalog.patchRoot()` makes it:
`tests/fixtures/review/M5-mutdeep-f2/` (its README has the table; `expected/step0.txt` is this session's record).

**The property.** A mutant's verdict is the verdict of its own planted bug: every result its commands read is one that its own command
would compute; a crash or an error counts as a catch only when the mutant's bug made it, never a copy, a root or a rebuilt module that
differs from the checkout; and a command is ended only when it has stopped making progress, after the same seconds as today.

**The questions of step 0, and the answers.**
- *Which broken copy, root or rebuilt module passes MC2 and still lets a mutant be caught by an error?* The java-patch root, under
  `--jobs 2` or more, which the form keeps. It is one directory for the whole run, and every java-patch mutant's `achates diff` writes
  into it: the Lean of the generated programs when it makes its units, built later; the class files of the generated programs, deleted
  and compiled again. MC2 runs once, before any mutant, and sees a sound root. A mutant that runs beside another builds the other's Lean,
  or loses its class files between two reads (F1).
- *Which result can MC1 or MC3 read that the command would not compute?* None found through a key. Each input that a mutant changes is in
  the key of each result it reads (below, "What did not break it"). F1 gives one through the root instead: under `--jobs 2`, mutant `A`
  keeps, under its own key, a result computed from mutant `B`'s Lean, in the java-patch store that every java-patch mutant of the run
  reads.
- *Which hang outlives MC4's limit, and which progressing command does MC4 end?* No hang found that outlives the limit. No progressing
  command found on this tree that the limit would end, if the CLI's own Lake builds count as progress. The form leaves that open (note N3).

### Finding

**F1. The java-patch root is one directory that every java-patch mutant's commands write, so under `--jobs 2` a mutant builds another
mutant's Lean, or loses class files that it reads. MC2's one run before the mutants cannot show it, and MC3's "write only their scratch
store" does not cover it.** (`probes0.sh`, `expected/step0.txt`.)
- *What the form says.* MC2: "A smoke run of every entry shows each root that the mutants use". (a): "The roots are the copy of `lean/`
  with its scratch root (runtime and rewrite entries) and the java-patch root". Its purpose: "This keeps a broken copy, root or rebuilt
  module from counting a crash or an error as a catch." MC3: "A mutant's commands read their scratch store first, then the checkout's
  store, and write only their scratch store." "Unchanged": "one mutant per job, one suite worker per mutant, `--jobs`". `docs/mutation.md`:
  "`--jobs` parallelizes mutants".
- *What the code does.*
  - `RunCatalog.java:281-299`: `--jobs` threads, one mutant each. `RunCatalog.java:1099-1121`: `patchRoot()` makes one `jp-root` per
    run, once. `RunCatalog.java:1127-1139`: every java-patch suite runs with `--root <jp-root>` and `--cache <scratch>/jp-cache`.
    Runtime and rewrite entries do not share a root: each makes its own copy and `diff-root` under `<scratch>/<id>` (lines 584-585,
    658-659, 808-826).
  - `DiffCommand.java:60`: `--generated` is 50 by default, so every java-patch `diff` runs the generated programs. `DiffUnits.java:363`:
    their directory is `<root>/build/gen/s<seed>-n<count>`. Lines 380-395: each run deletes `classes/<compiler>` file by file and compiles
    into it again. Line 444: when the run makes a chunk's unit, it writes the chunk's Lean to `<root>/build/gen/.../lean/<compiler>/c%04d`.
    Line 448: it builds that package later, when the unit's first method misses its key (`Diff.java:249`, before either side runs).
  - `LeanBuild.java:41-43`: `prepare` builds the package directory as it stands, and writes no module.
  - The unit's key holds the Lean that this run wrote (`LeanKeys.whole`: `unit.leanHash()`, the hash of the modules with the manifest).
    The model it runs is whatever the directory holds when the build starts.
  - The fixture packs, `<root>/build/fixtures-lean/<pack>` (`DiffUnits.java:136-146`), are named by fixture path and written just before
    they are built. Two mutants clash there only when both prepare one pack at once.
- *Shown.* `probes0.sh` makes the root as `patchRoot()` does. It runs `A`, `achates diff` over one generated program with
  `--ir-rewrite swap-arms`; the rewrite stands for a patched lifter or emitter, since `DiffUnits` writes either one's Lean to the same path.
  `A` is stopped by a debugger as it enters `LeanBuild.prepare`: every unit made, nothing built. Then `B`, the same command without the
  rewrite, runs on the root to the same point. From the record:
  - `A`'s rewrite: `places=110 units=21 changed=3`.
  - Both stops: `LeanBuild.prepare(<root>/build/gen/s1-n1/lean/javac/c0000, <root>/lean)`.
  - In each compiler's package (`javac`, `ecj`, `kotlinc`), `Funs.lean` as `A` wrote it differs from the file there when `A` would build:
    `5720f138…` against `64005910…` for `javac`. The `javac` diff shows `A`'s swapped arms replaced by the checkout's.
  - The three class directories were deleted and compiled again while `A` waited: new modification times, and a new inode for `kotlinc`.
  - Both JVMs were ended at the stop (exit 3), before any Lean build.
- *What follows under `--jobs 2`.* Let `A` and `B` be two java-patch mutants that run at once.
  - If `B`'s patch leaves the generated programs alone, `A`'s generated units run the checkout's model. `A` loses any catch that only
    they would make: it survives, or is caught later than its own bug would be.
  - If `B`'s patch changes them, `A` is caught by `B`'s bug.
  - Either way, `A` keeps that result under its own key in `jp-cache`. Every java-patch mutant of the run reads that store (MC3's "their
    scratch store", as today).
  - If `B` deletes the class files while `A` reads them, `A` gets an error. `Diff` hashes a unit's class path at the unit's first method,
    whether its result is kept or not (`Diff.java:309-323`), and the JVM side loads the class files for every method it computes. An error
    makes `diff` exit 1. `judgePatch` then counts a catch, since every patch changes some fixture part (`--check-patches`: none changed 0).
  - MC2 runs once, alone, before any mutant, so it cannot see any of this. The root is sound when MC2 runs it. It stops being the root that
    MC2 showed once a second mutant runs on it.
- *Today, and the planned runs.* Today's java-patch controls and mutants share the same root, so the hazard is not new with the form. But
  the form says that MC2 shows the roots and keeps their errors from counting as catches, and for this root that holds only at one job.
  Every planned run uses the default of one job: `scripts/gate.sh:1213`, `Makefile:27`, C1 and M5-T6a. M4-T9a's quick run used
  `--jobs 2`, and nothing in the docs ties `--jobs` to one kind of entry.
- *What would hold* (the architect's choice):
  - each java-patch mutant gets its own root, as a runtime or rewrite entry does. At least `build/` must be its own. `lean/` can be the one
    built copy, linked: only `LeanBuild.library` runs Lake there, and on a built copy that build changes nothing;
  - or java-patch mutants run one at a time whatever `--jobs` is, and runtime and rewrite entries keep `--jobs`;
  - or `--jobs` goes.

  With any of these, MC3 should also name the root's `build/` as a place a mutant's commands write. And MC2's sentence then holds: the
  root a mutant runs on is the one that MC2 showed.

### Notes (not findings)

- **N1. MC2's commands must read no lower layer.** (a) says "from an empty scratch store". If MC3's lower layer is given to MC2's commands
  too, they read every key that MC1 kept and compute nothing, and MC2 shows nothing. The self-test's "a stand-in path that fails" should
  run with all of the stand-in's keys in the checkout's store, so that an MC2 that reads below fails it.
- **N2. The lower layer has to reach the sub-stores, which the CLI makes from the store's path rather than from the store.**
  - `new MemoCache(store.root().resolve("diff"))`: `DiffCommand.java:226`, `DiffUnits.java:103`;
  - `"extract"`: `ExtractionMemo.java:97`; `"evidence"`: `EvidenceJudge.java:54`;
  - `SourceSet.compile(..., store.root())`: `DiffUnits.java:395`, with a raw path.

  A layer on the `--cache` instance alone reaches none of them. The acceptance's second line (a rewrite and a java patch read the
  checkout's store for the units they leave) is the one that shows it.
- **N3. The CLI's own Lake builds write no line.** `LeanBuild.lake` reads Lake's output whole and prints only a failure's tail
  (`LeanBuild.java:53-63`).
  - Take a runtime mutant's `diff`: `rt-checkdivisor-low32` or `rt-checkindex-last-out`, whose targets `Java.checkDivisor` and
    `Java.checkIndex` sit under most of the runtime. Its first method's line comes only after two builds that write no line:
    `AchatesExec:static.export` for every module that imports the mutated one, then the first package.
  - MC4's "a Lake job's line" should say whether f2 passes these jobs' lines through. If it does not, the limit counts from the start
    until the first line.
  - Not measured: this worktree has no Lean build.
- **N4. MC2(b) shows the fixtures only.** `fixtures dump` writes no generated program, while every java-patch `diff` runs 50. In (a), only
  the first component's rebuild runs them.
  - No rebuild was found that differs from the install on generated programs alone. The javac options are `JavaModulePlugin`'s
    (`--release 21`, UTF-8, `-Xlint:all -Werror`), and `writeJar` keeps the install's resources and manifest.
  - The self-test could include a stand-in rebuild that differs on a generated program only.
- **N5. Words.**
  - MC2's title says "a smoke run of every entry", while (a) says one run per root and suite kind over the whole selection.
  - "The first component" names no order. The control kinds' `TreeSet` gives `emit`, `ir`, `lift`, `own`.
  - `evidence` has no row count and no `--mutation-rows` line, so (a)'s "the result, the row count and the `--mutation-rows` line" covers
    two of its three kinds.
  - "The checkout's store" is not placed against `--memo` and `--no-memo`. `docs/mutation.md` says `--memo` overrides `ACHATES_CACHE` for
    the verdict memo. The acceptance runs "from an empty verdict memo" and still expects "the deep control read", so the results store
    must not follow `--memo`.
- **N6. Timeouts at the tier's profile.**
  - D13 makes a timeout a failure, and RunCatalog counts conformance's exit 1 as a catch (`MutationRows.detection`: `error`).
  - MC1 reads the deep results, and MC2 runs at smoke. So before the first mutant, no model runs at deep on the run's host.
  - M5-T1c's shared deep had timeouts at deep from the load: `jdk_arraycopy_b` (JVM) and `jdk_arrays_copyof_s` (model). They were gone in
    the rerun (`docs/notes/m5-t1c-shared-deep.md`). A mutant of such an operation, run at deep on a busy host, can be caught by such a
    timeout.
  - Today's deep control ran the deep rows at another time, so it did not rule this out either. The report shows such a catch as `error`.
    It is a point for C1's reading of the report, not for the form.
- **N7. The evidence-only patch at deep.** `evidence` runs its differential over every unit before it judges any method
  (`EvidenceCommand.java:144-153`). So `own-alias-args-read-only-rejected`, which changes 25 to 37 parts, computes those units at deep
  before its first "judged method" line. Not measured; minutes by the parts' size.

### What did not break it

- **The keys, against each input a mutant changes** (question 2):
  - *A runtime entry* edits a file under `lean/AchatesExec/`. `RuntimeKey.of` hashes `AchatesExec.lean`, every `.lean` under
    `AchatesExec/` (following links), `lakefile.toml`, `lean-toolchain` and `lake-manifest.json`. So both the conformance key
    (`leanSources`) and the differential key (`lean-sources`) move.
  - *A rewrite* is applied in `GoldenIr.extractUnit`, to the document and then the Lean, before the unit's hash is taken (the modules, the
    manifest and the build settings). `ExtractionMemo` keeps and reads nothing under a rewrite.
  - *A java patch* changes the code that the extraction memo's identity hashes. That identity is the anchors' jars, by entry content:
    `IrReader`, `Lifter`, `Structurer`, `OwnChecker` and `LeanEmitter`, which cover the catalog's components `emit`, `ir`, `lift` and
    `own`. There is no `frontend/kotlin` module. The differential's key holds the unit's hash, and its `writes` and `shape`, which come
    from the patched document and manifest.
  - *The evidence witness run* is keyed by the monitor's code, the classes, the witness, the options and the targets. A target's `writes`
    come from the method's descriptor, not from the manifest (`EvidenceJudge.monitor`), so no patch changes a witness run. The verdict
    against the header is judged afresh on every run.
  - *The JVM side* reads the class files of `build/fixtures` and the inputs, which no mutant changes.
  - *A pack's neighbours.* A unit's key holds its own modules. Members share one package only when they merge (decision M2-T9), and the
    tier relies on that too.
- **What the store keeps** (`Diff.java:211-213`): PASS, NOT_MODELED, and a FAIL only with every row run and no timeout or crash. A mutant
  stopped at its first mismatch keeps nothing. So reading below, for a unit that the mutant leaves, gives the checkout's PASS, which is
  what computing it would give.
- **Hangs under MC4.**
  - No code under `frontend/` hands a child process its standard streams (no `Redirect.INHERIT`, no `inheritIO`). So no descendant holds
    RunCatalog's pipe after a command ends.
  - The per-call timeouts bound a model or JVM call.
  - A worker that hangs beside workers that progress is ended at the constant once they finish.
- **Progress under MC4.**
  - The largest deep operation's JVM and model time, at four workers, is about 104 s (`jdk_arrays_copyof_j`: 100,024 and 4,127 ms; the
    rerun's table).
  - Reading all 125 deep results takes 2,588.7 s at one worker, about 20 s an operation.
  - So no single operation, which is conformance's unit of progress, comes near 1,800 s on this tree. Not measured operation by operation
    at one worker.
- **At one job, the java-patch root holds.**
  - `LeanPackage.writeIfChanged` writes a module only when it differs.
  - A package's roots are fixed (`Types`, `Consts`, `Funs`, `Bridge`).
  - Each command writes before it builds.

  So a later mutant never builds a stale module of an earlier one.
- **MC2(b) can compare byte for byte, and it runs the rebuilt module.** Neither an IR document nor a manifest carries the tool's identity
  (`ir_sha256` is the document's hash). `fixtures dump` keeps no memo (`FixturesCommand.java:445` calls `GoldenIr.extract` with no store).

**Next.** F1 goes to the architect (rule 1 (e)). The builder's step 1 waits for a round of step 0 that finds nothing. Round 2 attacks the
redesign. The notes are for the architect's text and, after that, for the builder's self-test.
