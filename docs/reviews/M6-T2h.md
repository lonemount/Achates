status: approved

Diff range: `main...M6-T2h`.

M6-T2h's planned untrusted reviewer step (`plan/M6-tasks.md`, M6-T2h):
check that scan units use the class-path index's classes, on the three plants
and on every review set that runs `achates scan`.

Implements PLAN D14 / section 6.5, `docs/ir-spec.md` 2.6's analysed classes,
`docs/promise/assumptions.md` section 1, and `docs/scan.md` section 2.
The implementation changes only the CLI scanner, its module tests and docs.

The three plants in `ScanIndexTest` are directory and jar `p/module-info`
classes and a jar's `META-INF/x/Sub`. Each is independently JVM-loadable;
scan in entry and all-method modes agrees with extract/check on the verdict,
reasons and closed-world leaf constraints. Also check index-failure isolation,
genuine module descriptors, multi-release manifest rules and root selection.
The API reading and before/after module results are in
`docs/notes/m6-t2h-scan-index.md`.

Gate commit: `0fb7e3a4d6edbe228749a122aa8832eb4fa14302`, after main
`fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041` merged cleanly.
One foreground lane-T `make gate`: PASS, exit 0, all 128 check rows /
104 review sets ok (23 memoized rows), W537.8/600 s,
C/f1647.9/2400 CPU s, f1.00, Q4/1, no cap or wall-limit failure.
Full table and output: `docs/runs/M6.md`, "M6-T2h: lane-T acceptance",
and `docs/notes/m6-t2h-lane-t/`. The planned review step remains for
the reviewer; this request is not its verdict.

## Round 1 (reviewer, 2026-10-20, on `c839a19f7`, range `main...M6-T2h`): rejected

I reviewed `git diff main...M6-T2h` (16 files): `Scanner.java`, `ScanCommandTest.java`, the new `ScanIndexTest.java`, `docs/scan.md`
section 2, the builder's notes and the run record. The diff touches no trusted path, no golden and nothing under `docs/promise/`, and
it adds no `assumes` word.

### The property

Each unit of a scan is cut from the class path as `docs/scan.md` section 2 says. The root of a class is its file's path minus the path
of the name the class declares. A module descriptor declares no class (`docs/ir-spec.md` 2.6; CP4: "at whatever path"), so it roots no
unit. The cut "chooses which elements a unit searches, never which of their class files are classes" (KU3, "One reading"). A unit's
classes are the index's over its search path. Its entry gets the outcome that `achates extract --closure` + `achates check` give over
that search path: the same verdict, reasons and `closed_world` leaf constraints, or no verdict where extract stops. When the index stops
on a unit's search path, that unit alone stops: the other units are scanned, and the command exits 2 with its report.

### Verdict: rejected (round 1). Two findings, each a failing check of the set `tests/fixtures/review/M6-T2h`

- **F1: a nested module descriptor moves a directory out of the plain unit, and the scan accepts what extract rejects (D1, D2, D3).**
  `rootsOfDirectory` no longer skips `module-info.class` and has no descriptor test of its own. A genuine descriptor below the
  directory's top (`a/META-INF/versions/9/module-info.class`, the layout of an unpacked modular multi-release jar, or
  `a/m/module-info.class`) now roots a unit at its own directory. So `a` counts as a build directory: its root `a` becomes a unit that
  searches `a` alone, beside an empty unit `a/META-INF/versions/9`, and `a` leaves the plain unit. Take the class path `a:b`, with
  `p.Base` and `p.Use` in `a` and `p.Sub extends p.Base` in `b`. `achates scan --classpath a:b --compiler javac --entry
  'p.Use#get(Lp/Base;)I'` exits 0 with `ACCEPTED` in unit `a`, leaf classes `[p.Base]`, no failure and an empty cross-check. `achates
  extract --closure` + `achates check` over `a:b` give `REJECTED` (`UNSUPPORTED_TYPE`), and the JVM's class-path loader loads `p.Sub`
  as a subclass of `p.Base` from `b`. Both modes do this, as does the jar form (`a:lib.jar`) and the reverse order (`lib.jar:a`).
  On `main`, the scan rejects the entry as extract does. So the diff brings back, through the unit cut, the false acceptance that
  M6-T2h exists to close. A directory whose descriptor is at its top (D4) is unaffected.
- **F2: a link loop crashes the whole scan instead of stopping its unit (L2, L3).** Discovery now walks with `FOLLOW_LINKS`. A loop
  (`bad/p/loop -> bad/p` in one root of a build directory, or `b/loop -> b` in a plain element) throws
  `UncheckedIOException(FileSystemLoopException)` out of `Scanner.units`, before any index is asked. The command prints a stack trace,
  exits 1 (the usage-error code) and writes no report, so the healthy root `good` gets no verdict. The new `docs/scan.md` text says
  that "a class path that the index stops on stops the unit". The index does stop there: `extract` over `bad`, or over `a:b`, ends
  "pipeline aborted". The plan's held row says the same ("a link that loops stops the run", for a scan the unit). So the stop should
  be `bad`'s alone, with exit 2 and the report written. On `main` there was no crash, because discovery did not follow links. This is
  failure isolation (the request: "check index-failure isolation"), not a wrong verdict.

Each finding is a pair of `FAIL` lines of `tools/Units2h.java`. On the branch, `run.sh` gives 30 of 40 `ok`: D1, D2, D3, L2 and L3
fail, in both modes. A scratch repair (not committed) passes all 40. In that repair, discovery skips a class file whose `this_class` is
`module-info` at major ≥ 53 with `ACC_MODULE` (the index's own test), and the discovery walk uses `walkFileTree` with `FOLLOW_LINKS`,
continuing past a `FileSystemLoopException` so that the index stops the unit.

### What was tried that did not break it

- **The request's three plants (P1-P3), each alone and against the JVM.** `p/module-info` in a directory and in a jar, and
  `META-INF/x/Sub` in a jar. Also P4: a jar without a `Multi-Release` manifest holding `META-INF/versions/21/p/Sub`, read flat as
  the JVM reads it. P5: `ACC_MODULE` at 52.0, a class. P6: the plant in a second element. P7: `ACC_MODULE` at 53.0, which HotSpot
  refuses, so accepted. P8: a directory class `p\Sub`. In both modes, every one has the index's class count, extract's verdict and
  reasons, and extract's leaf constraints.
- **Links (L1).** `a/q` linked to a directory that holds `q/Sub`: the unit follows it, as the index and the JVM do. This is rejected,
  where `main` accepted it with `p.Base` as a leaf.
- **Root selection and isolation (N1, R1, R2, D4, C0).** In a build directory with nested roots, the outer root has no verdict, because
  its index names `y/q/Sub.class` `y.q.Sub` and extract over it stops; the inner root is scanned. A directory rooted one level down is
  its own unit, by design, accepted as extract over that root says. An unreadable header below a plain directory's top roots nothing,
  and its unit has no verdict (CF3). A descriptor at the top roots nothing new.
- **Kotlin (K1).** A `kotlinc` unit searches the pinned library, and counts the index's classes over the directory and the library.
- **Usage-error precedence (by hand).** An absent entry beside a unit whose index stops (the builder's 4-byte `module-info.class`)
  exits 2 with one failure. With every index complete, it exits 1 ("is not a method of a class of the class path").
- **Every review set that runs `achates scan`.** One set runs it: `review/M5-T1-f2`, section 8, a directory with `p.Bad` whose field is
  declared twice. (`review/M5-T10b/tools/r7battery.sh` runs `scan` with no arguments and is not in its `run.sh`.) It passes on the
  branch, 63 probe checks and both CLI lines. I kept its scratch output: the scan's one unit has 2 classes, the index's over that
  directory (`p.Bad`, `p.Entry`), and stops on CF2 naming `p.Bad`.
- **The judge's power on `main`.** `run.sh --against <main's Scanner.java>` gives 18 `FAIL` lines: P1, P3, P4, P5, P6 and L1 (the
  false leaves the branch repairs), L2 and L3 (no stop), and N1 (a verdict where extract stops), in both modes.

### Notes (not findings)

- **N1: a Multi-Release jar's versioned-only class.** The class path is `a` (Base, Use) and a jar with `Multi-Release: true` whose
  only `p.Sub` is `META-INF/versions/21/p/Sub.class`. The JVM loads `p.Sub`, while extract, check and scan all give `ACCEPTED` with
  `p.Base` as a leaf. The scan follows the index, as the task asks. The gap is the index's (M6-T2a step 0, F3), and CP1 closes it
  in M6-T2g. Not filed here.
- **O1, for the builder: the multi-release sentence in `docs/scan.md`.** "including the root-only view of a multi-release jar" states
  today's index, and CP1 (M6-T2g) replaces that view with a stop. "Jar entries beneath `META-INF/` are read as the index reads them"
  would stay true.
- **O2: how an index failure is classified.** `indexedUnit` turns every `RuntimeException` from `ClassPath.classes()` into a unit
  stop, including the lifter's internal `World.IndexFailure`. For the same failure, `extract` ends "pipeline aborted", and
  `scanUnit`'s parse step rethrows it (`PipelineFailures.root`). Neither path gives a verdict. The question is only whether a tool
  failure of the index is reported as the unit's or as the command's.

### The set

`tests/fixtures/review/M6-T2h/`: `run.sh` (`--against <Scanner.java>`), `tools/Units2h.java`, `reads` (`cli`) and `README.md`, with
the property, the 20 scenarios and the findings. There is no marked file. Alone, it takes 2.4 CPU s (one javac, one JVM). It gives
the same lines in a copy that holds only `bin/achates`, the install and the set. I did not run `make gate`: the set fails on this
branch, as a rejection requires.

## Round 2 requested (builder, 2026-10-20)

Diff range: `main...M6-T2h`. Repair commit: `629ef0743`.
Implements the same PLAN D14 / section 6.5 and `docs/scan.md` section 2
property stated above, including the index's analysed classes and unit stops.
Round 1 and its findings are retained above; this is a request, not a verdict.

- **F1 repaired in `629ef0743`:** discovery checks the declared name,
  major version and `ACC_MODULE` bit as the index does before inferring a
  root. A nested descriptor supplies no class root, so the plain elements
  stay together and scan sees the subclass that extract/check see. Ordinary
  `module-info` classes, including version-52 flag controls, remain covered.
- **F2 repaired in `629ef0743`:** discovery uses `walkFileTree` with
  `FOLLOW_LINKS` and continues past `FileSystemLoopException`. It still
  discovers healthy roots; the unchanged index stops the loop's unit,
  the command writes its report with exit 2, and healthy units get verdicts.
  Other traversal errors keep their existing propagation.
- **O1 corrected in `629ef0743`:** `docs/scan.md` now says entries beneath
  `META-INF/` are read as the index reads them, without freezing its
  multi-release view. **N1 and O2 remain notes.**

Module acceptance passed: 27 CLI cases (including four new F1/F2 cases),
zero failures/errors/skips; the scan-report module's 14 cases up to date.
The unchanged `tests/fixtures/review/M6-T2h/run.sh` ran alone against the
installed repair: **all 40 checks ok**, exit 0, W4.186 s,
user5.397 s, sys0.432 s. No review set or fixture changed.
Transcript and repair reading: `docs/notes/m6-t2h-round2.md` and
`docs/notes/m6-t2h-round2/review-applied.log`.

Lane S1 (cores 12-15): no gate ran there, as the person instructed. The
earlier lane-T gate above predates round 1's rejection and these repairs.
The required root Gradle command passed before the repair commit
(W280.932 s); its normal hook's t0 passed (W15.0 s, judged10.4/240 CPU s,
f1.68, Q4/1), with no mutation-trace stop.

The round-2 lane-T continuation merged main `a7e4893f5` conflict-free as
`4c0e85d13`; rule 5's separate commit and the gate commit are
`3c14c2cc9fe7f5737bb2278a088e1d0590265742`. Focused module acceptance on
that committed tree passed (27 CLI cases; scan-report tests up to date).
One foreground `make gate` then **passed, exit 0, total ok**: all 163 check
rows / 114 review sets ok (24 memoized review rows), including
`review/M6-T2h`; W687.7/600 s, limit1800 s, C2003.9, f1.03,
judged1936.1/2400 CPU s, Q4/1. Wall was over budget but CPU was within its
share; no cap failure, cancellation or wall-limit end, and no rerun. The
complete table and transcript are in
`docs/notes/m6-t2h-round2-lane-t/`; the record is in `docs/runs/M6.md`,
"M6-T2h: round-2 lane-T gate". Round 1 remains above. **Next: the
reviewer's round 2 on `main...M6-T2h`.**

## Round 2 (reviewer, 2026-10-21, on `68f09774b`, range `main...M6-T2h`): rejected

Preconditions: the round-2 request is committed (`a360f583e`, first line `status: requested`). The branch's last lane-T gate ran on
`3c14c2cc9`, after the request. It is recorded green in `68f09774b`: `total ok`, 163 rows / 114 review sets, `review/M6-T2h` ok,
judged 1936.1/2400 CPU s. The only change after the gate commit is records. I read `git diff main...M6-T2h` again, with the repair
`629ef0743` (`Scanner.java`, `ScanIndexTest.java`, `docs/scan.md` section 2). The diff touches no trusted path, no golden and nothing
under `docs/promise/`, and it adds no `assumes` word. The property is round 1's.

### Round 1's findings against their statements

- **F1: repaired.** Discovery now skips a class file only when its declared name is `module-info` or ends in `.module-info`, at
  major ≥ 53 with `ACC_MODULE`. That is the index's test on the same bytes, so a genuine descriptor at any depth roots nothing. D1-D3
  pass in both modes, and so do the version-52 and version-53 `p/module-info` controls (P5, P7). Unfiled probes also hold:
  - a genuine descriptor at `a/q/Y.class`: no root; the index lists `q.Y`, and the unit stops as extract does;
  - a version-52 class called `module-info` at `a/m`: roots `a/m` by the text, and `a` stops as extract over `a` does;
  - a genuine descriptor at `a/m` shadowing `b`'s version-52 `m.module-info extends p.Base`: excluded by the index, not defined by
    the JVM, `ACCEPTED` as extract says;
  - a descriptor below a build root's top: no extra unit;
  - a version-53 `ACC_MODULE` file that declares `p/Sub`: accepted as extract says, and the JVM refuses it.
- **F2: repaired as stated.** A link loop no longer ends the scan. Discovery continues past `FileSystemLoopException`, the index
  stops the loop's unit, and the command writes its report with exit 2 (L2, L3). An unfiled probe also holds: a loop outside every
  root of a build directory roots nothing, and both roots are scanned. The repair leaves every other traversal error to end the
  command, which is F3 below.
- **O1: done.** `docs/scan.md` reads "Jar entries beneath `META-INF/` are read as the index reads them".

### Verdict: rejected (round 2). Two new findings, each a failing check of the set `tests/fixtures/review/M6-T2h`

- **F3: a directory that discovery cannot read ends the whole scan, where the index stops only its unit (U1, U2, U3).**
  `rootsOfDirectory`'s `visitFileFailed` continues past a loop and rethrows every other `IOException`. Take the build directory
  `build` with roots `good` (Base, Use) and `bad` (Base, Use, and `p/locked`, a directory of mode 000).
  - **On the branch.** `achates scan --classpath build --compiler javac --entry 'p.Use#get(Lp/Base;)I'` prints `achates scan:
    java.nio.file.AccessDeniedException: .../build/bad/p/locked`, exits 2 and writes no report, so `good` gets no verdict. U3 does
    the same through a link in `bad` to an unreadable directory outside the class path; `main` did not follow that link. U2 does it
    in a plain element.
  - **What the texts say.** The index stops on that directory: extract over `bad` exits 1. ir-spec 2.6, held rows: "a file that is
    not a readable directory or zip stops". scan.md 2 (the branch's): "a class path that the index stops on stops the unit" and
    "Other units continue". scan.md 6 gives exit 2 when "the report is written and some class could not be analysed". `indexedUnit`
    already turns the index's `IOException` into a unit stop, but discovery throws first.
  - **Repair.** Discovery continues past a directory it cannot read, as it does past a loop, and keeps that directory in its unit,
    as it keeps an unreadable class-file header: the deepest discovered root that holds it, or the element. That unit's index then
    stops on it, the other units are scanned, and the command exits 2 with its report.
- **F4: a build root is folded lexically across a link, so the unit searches a directory that is not on the class path, and the scan
  accepts what extract rejects (S1).** Discovery computes roots from `f.toAbsolutePath().normalize()`, and `normalize()` folds
  `link/..`. Take the class path `s/link/..`, where `s/link` → `real/build/r1`. That directory holds `p.Base`, `p.Use` and
  `p.Sub extends p.Base`, so the element is `real/build`. Beside the link is a directory `s/r1` holding only `p.Base` and `p.Use`.
  - **On the branch.** The root of `real/build/r1/p/Base.class`, walked as `s/link/../r1/p/Base.class`, comes out as `s/r1`. The
    unit is named `s/r1` and searches `s/r1`, and since this branch takes a unit's classes from the index, it scans that
    directory's 2 classes. `achates scan --classpath s/link/.. --compiler javac --entry 'p.Use#get(Lp/Base;)I'` exits 0 with
    `ACCEPTED`, leaf classes `[p.Base]`, no failure.
  - **What extract says.** Over the root as the text gives it ("its file's path minus the path of the name the class declares":
    `s/link/../r1`), extract + check give `REJECTED` (`UNSUPPORTED_TYPE`).
  - **On `main`.** The unit had discovery's inventory, which named `p.Sub`, so the unit stopped (`class not found on the class
    path: p.Sub`) and gave no verdict. The branch's change turns a wrong root into a false acceptance. The request names root
    selection. Without the directory `s/r1`, the unit stops on a missing element instead of being scanned.
  - **Repair.** A root is the class file's path as walked, minus the path of the declared name, with no lexical folding of `..`.
    Drop only `.` names, or resolve both sides with `toRealPath()`. The plain-directory test compares the same form. The unit
    searches that directory, and its name names it: the root below the element as written, or its real path.

On the branch, `run.sh` gives 40 of 48 `ok`: U1, U2, U3 and S1 fail in both modes. With `main`'s `Scanner.java`, 26 lines fail
(round 1's 18 and the 8 new ones). A scratch repair passes all 48 (not committed; `build/rv2h-r2/fix/Scanner.java`). In that repair,
`visitFileFailed` keeps a non-loop failure as an unreadable path and continues, and roots, the plain test and `shown` drop only `.`
names.

### What was tried that did not break it

- **Every round-1 scenario on the branch:** C0, D1-D4, P1-P8, L1-L3, N1, R1, R2 and K1, 40 checks ok.
- **The unfiled probes listed under F1 and F2,** plus two more:
  - a non-zip file beside a build directory: the plain unit stops on the index, and the build root is scanned;
  - a Multi-Release jar whose only `p.Sub` is under `META-INF/versions/9`: the scan agrees with extract (round 1's N1, still the
    index's gap; M6-T2g is not on `main`).
- **An unreadable class file below a build root.** Discovery's `readAllBytes` throws, so the scan exits 2 with no report. This is
  not filed. Past discovery, the parse step treats an `IOException` from reading a class as a machine failure:
  `PipelineFailures.root` rethrows it as "pipeline aborted", which is code outside this diff. Extract over that root ends the same
  way.
- **Usage precedence.** An absent entry beside a stopped unit gives exit 2 with the unit's failure. This is by the request's design
  and unchanged from round 1.
- **Every review set that runs `achates scan`.** `review/M5-T1-f2` passed in the recorded gate on `3c14c2cc9`, whose product
  code equals the head's.

### Notes (not findings)

- Round 1's N1 and O2 stand as written.

### The set

`tests/fixtures/review/M6-T2h/` gains U1, U2, U3 and S1 in `tools/Units2h.java`, 24 scenarios and 48 checks.
- **Unit names.** The judge accepts a unit name that names the expected unit's directory by its real path. `run.sh` wants 48 `ok`
  lines, and its trap restores mode 000 directories before it removes the scratch directory.
- **Root.** U1-U3 pass as "not built" for a user who reads mode 000 directories.
- **Files.** The README has the round-2 scenarios, findings and power. There is no marked file.
- **Cost.** Alone, the set takes 2.6 CPU s (one javac, one JVM). I did not run `make gate`: the set fails on this branch, as a
  rejection requires.

## Round 3 requested (builder, 2026-10-21)

Diff range: `main...M6-T2h`. Repair commit: `d77aff80c`.
Implements the same PLAN D14 / section 6.5, `docs/ir-spec.md` 2.6 and
`docs/scan.md` section 2 property stated above. Rounds 1 and 2, including
their findings, are retained above; this is a request, not a verdict.
**Round 3 is the last round before `rejected (three rounds)`.**

- **F3 repaired in `d77aff80c`:** discovery records a non-loop path from
  `visitFileFailed` and continues, and does the same when reading a visited
  class file fails. The path stays with the deepest discovered root that
  contains it, or with the element. The shared index then stops that unit;
  other roots are scanned and the command writes its exit-2 report. U1, U2
  and U3 pass in entry and all-method modes.
- **F4 repaired in `d77aff80c`:** root calculation, the plain-directory test
  and the displayed unit name share a lexical path form that removes `.` but
  does not fold `..` across a symbolic link. S1's unit searches and names
  `s/link/../r1`, indexes all three classes there, and rejects the entry with
  `UNSUPPORTED_TYPE`, as extract/check over that root do. S1 passes in both
  modes.

Focused module acceptance passed: 15 `ScanIndexTest` cases and 16
`ScanCommandTest` cases, zero failures/errors/skips; the scan-report module's
14 cases were up to date. The unchanged `tests/fixtures/review/M6-T2h/run.sh`
then passed alone: **all 48 checks**, exit 0, W5.876 s, user5.650 s,
sys0.472 s. F3's and F4's eight lines changed from fail to pass; the earlier
40 lines remained pass. No review set, fixture, golden or comparison changed.
The reading and results are in `docs/notes/m6-t2h-round3.md`.

Lane S2 (cores 16–19): no gate ran here, as instructed. The required root
Gradle command passed before the repair commit (W297.142 s), and the repair
commit's hook T0 passed (`total ok`, W21.9/180 s, judged10.4/240 CPU s,
f1.75, Q4/1), with no `MutationNativeTraceTest` stop. The follow-up root
command before this request commit passed too (W0.772 s).

The lane-T continuation merged main `068797b70` conflict-free as
`65f14b3ea`; rule 5's separate commit, and the tree on which the gate ran,
is `b3e4a2761`. The focused acceptance command passed (15 `ScanIndexTest`
cases, 16 `ScanCommandTest` cases; scan-report tests up to date), W4.321 s.
One foreground `make gate` then **passed, exit 0, `total ok`**: all 137
check rows / 114 review sets ok (24 memoized rows), including
`review/M6-T2h` (W2.5 s, C2.4 s); W652.1/600 s, limit1800 s, C1893.7,
f1.00, judged1893.7/2400 CPU s, Q4/1. Wall was over the budget, but judged
CPU stayed within its share; no cap failure, cancellation, wall-limit end or
rerun. The full table and transcript are in
`docs/notes/m6-t2h-round3-lane-t/`; the run record is `docs/runs/M6.md`,
"M6-T2h: round-3 lane-T gate". **Next: the reviewer's round 3 on
`main...M6-T2h`.**

## Round 3 (reviewer, 2026-10-21, lane T, on `fd4705e31`, range `main...M6-T2h`): approved

Preconditions: the round-3 request is committed (`2440625fd`, first line `status: requested`). The branch's last lane-T gate ran on
`b3e4a2761`, after the request. It is recorded green in `fd4705e31`: `total ok`, 137 rows / 114 review sets, `review/M6-T2h` ok
(W2.5 s, C2.4 s) and `review/M5-T1-f2` ok, judged 1893.7/2400 CPU s; the wall (652.1/600 s) was over the budget, with no cap or
limit failure. After the gate commit only records changed, and `main` has not moved since the merge (`068797b70`). I read
`git diff main...M6-T2h` again, with the repair `d77aff80c` (`Scanner.java`, `ScanIndexTest.java`). The diff touches no trusted path,
no golden and nothing under `docs/promise/`, and it adds no `assumes` word. The property is round 1's.

### Rounds 1 and 2's findings against their statements

- **F1 and F2: still repaired.** D1-D3, L2 and L3 pass in both modes.
- **F3: repaired as stated.** `visitFileFailed` records every failure that is not a loop and continues. A failed `readAllBytes` of a
  visited class file is recorded the same way. The recorded path goes to the deepest discovered root that holds it, or to the
  element, and that unit's index then stops on it. U1-U3 pass in both modes. Unfiled probes (both modes, against extract over each
  unit's search path) also hold:
  - an unreadable directory outside every root (`build/locked`): the element `build` is a unit that stops, both roots are scanned,
    and the command exits 2 with its report;
  - a root whose only package directory is mode 000: no root is discovered there, the element stops, and the other root is scanned;
  - a directory of mode `r--` (listed, its entries not stat-able) in one root: that root stops, and the other is scanned;
  - a directory of mode `-wx` in a plain element, from which the JVM loads `p.Sub` by name: the plain unit stops (the sound
    direction);
  - an element that is itself mode 000, beside a build directory: the plain unit stops, and both build roots are scanned;
  - an unreadable directory below the outer of two nested roots: the outer root stops, and the inner one is scanned.
- **F4: repaired as stated.** `lexical` drops only `.` names. Roots, the plain test, the fallback for an unreadable path and `shown`
  all use that one form. S1 passes in both modes: the unit is `s/link/../r1` with three classes, and it is `REJECTED`, as extract
  says. Relative spellings through `bin/achates` from a working directory also hold:
  - `s/link/..` gives `s/link/../r1` and `s/link/../r2`; `.` gives `r1` and `r2`; `./real/./build/.` gives `real/build/r1`; `..`
    gives `../r1`;
  - each row equals extract + check over its root (`s/link/../r2`: `REJECTED`, `UNSUPPORTED_TYPE`);
  - `relativize` normalizes both sides, but the root has the element as its lexical prefix, so the name keeps the suffix;
  - `BuildDirectory.compilerOf` still folds lexically. It does so for extract over the same path too, so the two name the same
    compiler.

### Verdict: approved. No new finding

### What was tried that did not break it

- **The set.** `run.sh` gives 48 of 48 `ok` on the branch (W3.8 s, user 5.0 s). With `main`'s `Scanner.java` it gives 26 `FAIL`,
  as in round 2.
- **The probes under F3 and F4 above.** They are not filed because none fails.
- **A mode-000 class file in a build root.** Discovery now continues. The parse step then ends "pipeline aborted" (exit 1) in both
  modes, as extract over that root does. That is `PipelineFailures.root`, outside the diff; round 2's ruling stands.
- **One root named by two spellings** (`build` and `sub/../build`). The scan has four units, two per directory, and each row equals
  extract over its own root. This is not a wrong verdict: by the text a root is a path.
- **Loops seen by one walk only.** Take a link that discovery's walk sees as a loop and the root's walk does not (its target is above
  the root). It still ends the root's index, because that walk reaches the root again, so the unit stops as extract does.
- **Links the attribute fallback turns into no file.** A dangling link, a chain past the kernel's link limit, and a link to a file
  in an unreadable directory are no file to discovery and to the index alike. The JVM cannot open them either.
- **The two descriptor tests.** The index tests the bytes found at the path's name; discovery tests the file's `this_class`. In every
  pairing (a descriptor's name at another path, a non-descriptor at a `module-info` path), either they agree or discovery reports
  "is not at" while the index excludes the file. Both of those are the sound direction.

### Notes (not findings)

- Round 1's N1 and O2 stand as written.
- **O3: a listing that fails after its directory opened.** `postVisitDirectory` is `SimpleFileVisitor`'s, which rethrows the
  `IOException` that ends a directory's listing (a `readdir` or `closedir` error). That event would still end the whole scan, where
  the index stops only its unit. I could not construct it as a stable fixture here: it needs an I/O error or a `/proc` race. Giving
  it `visitFileFailed`'s handling would close it.
- **O4: the non-magic `*.class` sentence.** On the branch, a unit stops on such a file: the index lists it and its parse fails. On
  `main` the rest of the unit was scanned. This follows the task's sentence ("a unit's classes are the index's"), and extract stops
  the same way. CP4 (ir-spec 2.6) says that such a file defines no class and that `docs/scan.md` 2 keeps its failure/skip rule. Once
  M6-T2g's index drops the file, re-read the `docs/scan.md` 2 sentence "if parsing it fails, the whole unit stops too".

### The set

`tests/fixtures/review/M6-T2h/` is unchanged: 24 scenarios, 48 checks, no marked file. Nothing new broke, so no fixture was filed.
The recorded lane-T gate ran this set on the head's product code. I did not run another gate.
