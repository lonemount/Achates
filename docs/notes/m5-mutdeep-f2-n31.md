# M5-mutdeep-f2, the thirty-first note: Б2 (c)'s unit row beside its detail rows

Architect, 2026-10-17, on `da68d620`. The plan's text is the thirty-first note of 2026-10-17 to the fourth
amendment (`plan/M5-tasks.md`), decision "M5-mutdeep-f2, Б2 (c), a unit row beside its detail rows". This file
holds what I read and measured. The probe is `m5-mutdeep-f2-n31/probe.sh` with `N31Probe.java`, and its output
is `probe.out` (2 s, on copies of the kept records, its scratch beneath `/var/tmp`; nothing written to the
checkout or to `/cache/achates`).

## 1. The stop and the class

The builder's first full K (d) on `d8380e45` passed K0 to K4, then stopped at K5a line 2:
`INCONCLUSIVE: K(d): K5a own K5 result reached its limit: diff javac/review/M5-mutdeep-f2-K5/K5Plant`.

Where the two forms come from: `achates diff` prints one row per method when a run has at most 400 methods
(`frontend/diff/src/main/java/achates/diff/Report.java`:19, :33-39). Above that it prints:
- one row per unit (:41-53), whose `timeouts` is the sum over all the unit's methods of
  `jvmTimeouts + modelTimeouts + crashes` (:50, :112);
- then one row for each method that did not pass (:54-58).

K5's diff lines run over the whole fixture set: on the record, 4,223 methods in 16 units, so the unit form. `KRows`
keeps a unit row by its unit's name. It keeps each method row under the unit header as `detail:<method> (<unit>)`
(`mutation/KRows.java`:77-78, :94).

K5's reader at the head (`mutation/K5.java`:86-92) goes through every row. It exempts the rows whose names begin
with S's or W's method. The plant's unit row holds S's one model timeout a second time, under the unit's name,
which no exemption reaches. The builder's B2Cases (c) took its diff input from `KRuleCases.result`, which is the
method form with two methods. Of the product's two forms, that is the one K (d)'s diff line never prints. This is
the thirtieth note's kind of gap: a stand-in that lacks something every real line has.

The class: a reader that judges a report's results by name, on a report whose rows nest. An aggregate row sums
the rows of the results it holds, so one limit appears at two levels, and an exemption by name reaches only one
of them. Its one member is this branch. `conformance` prints one row per operation and no aggregate
(`frontend/cli/src/main/java/achates/cli/ConformanceCommand.java`:238-277).

## 2. The accounting, measured as a prototype

`N31Probe.account` is the form the plan names. It reads each limit or crash of the report once, at the result
that holds it, in four steps:
1. **Structure first; each failure is a STOP.** A detail row with no unit row. A unit row with fewer `timeouts`
   than its detail rows' sum. The `timeouts` the rows hold not equal to the detailed totals' JVM timeouts + model
   timeouts + crashes. The rows that count toward that sum are the operation rows, the method rows, or, in the
   unit form, the unit rows; detail rows are not counted again.
2. **A crash anywhere** is the line's own.
3. **Each result row is judged by its name, as built:** S exempt, W left to N55, any other with a timeout the
   line's own.
4. **Each unit row is read only for its remainder:** its `timeouts` minus the sum of its detail rows'
   `timeouts`, exempt or not. A remainder above 0 is the line's own, and no name exempts it.

Part 1 of `probe.out` covers every kept K5 line in four records: this run (`K-d-m5-f2-b23-K.uV1XsF4x`, K5a), the
full K (d) on `02c717da` (`K-d-m5-f2-n24-K-first.MbmtvKfb`, K5a to K5d), and `k5-sigma` and `k5-prepared` (K5a
to K5d). That is 13 conformance, 13 diff and 12 evidence lines, plus the fixture builds, which have no results.
- The head's reader is inconclusive on all 12 unit-form diff lines (16 unit rows and 110 detail rows each, totals
  1). It passes the rest, including `k5-prepared`'s K5d diff line, which is in the method form (1 row).
- The accounting passes all 26 report lines, and its structure checks hold on each.
- `failingPlantLimit` (N55) passes all of them.

Part 2 plants copies of K5a's kept lines 1 and 2 and of the method-form stand-in. Each copy is a text edit read
again by `KRows.read`. Each plant gave the outcome the note requires (`ok` on every row):

| plant | edit | the head | the accounting | N55 |
|---|---|---|---|---|
| d0 | none (the stop's input) | INCONCLUSIVE | pass | pass |
| d1 | a timeout on a unit with no detail row | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |
| d2 | a crash on a unit with no detail row | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |
| d3 | the plant's unit over its exempt details | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |
| d4 | an unplanted method's detail row with a timeout | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |
| d5 | W's limit, in its detail row and its unit row | INCONCLUSIVE | pass | INCONCLUSIVE |
| d6 | a unit row below its details | pass | STOP | pass |
| d7 | totals with a limit no row holds | INCONCLUSIVE | STOP | pass |
| d8 | S's limit on a passing method of its unit | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |
| c0 | conformance, none | pass | pass | pass |
| c1 | W's operation limit | pass | pass | INCONCLUSIVE |
| c2 | totals with a limit no row holds | pass | STOP | pass |
| c3 | a crash on S's operation | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |
| m0 | method-form stand-in, none | pass | pass | pass |
| m1 | method form, an unplanted method with a timeout | INCONCLUSIVE | INCONCLUSIVE, rerun RED | pass |

`c2` and `d6` are gains: the head passes a report whose rows do not hold the limits its totals count, or whose
unit row holds fewer limits than its detail rows.

Alternatives, rejected:
- Exempting the plant's unit row by name: an unplanted limit on another method of that unit would pass (`d3`).
- Skipping unit rows: a limit on a method with no detail row would pass (`d1`, `d8`).
- Reading a unit row only when it has no detail rows: `d3` would pass.
- `KRows.Report.limits`: it adds both levels together and takes the larger of that and the totals. It is a count,
  not where the limits are.

## 3. The sweep: the other readers Б2 and Б3 added or changed

| reader | what was read | result |
|---|---|---|
| Б2 (c), evidence | the 12 kept evidence lines (part 1) | pass |
| Б2 (c), fixture build | its lines | no results; not read |
| Б2 (a) domain line, (b) HotSpot's lines, later-line comparison from line 2 | every kept non-result line (K1, K2, K4) of the six full K (d) records (part 3) | 69 lines; one domain form, `abi 6 [write=2, write-file=1]`; keys `read`, `withheld`, `write`, `write-file`; 0 HotSpot lines; the 44 K2/K4 lines compared with K1's line by `KSteps.compareRows`, each passing |
| Б2 (e), `unresolved` | every kept domain line | the key never appears. It is host state and is not compared |
| Б2 (f), the fresh lines | 12 listing pairs in each of the six records, each listing read by its kept digest (`GateListing.retained`), then `freshNames` with the two dates | fresh: `near-miss suite (50 programs, fresh seed)` alone; no STOP |
| Б2 (d), the jobs comparison | its record on `d8380e45` (`b23-acceptance-stop/jobs.stdout`) | 2 verdicts and all attempt lines equal, exit 0; with no difference, its unclean-attempt branch is not reached |

One record, `K-d-m5-f2-K-full.D4cIHHgG` (an early one), kept no masked streams, so part 3 reads nothing there.
`ch-K-rerun` and `yusha` stopped before K4's later lines, so they hold 12 lines each.

Readers that are not members:
- `KSteps.readOutcome`'s test for lines outside the plants (`limits()>0 || crashes()>0`). It reads the whole
  report and exempts nothing, so counting a limit twice cannot change it.
- `K5.method`, `six` and `failingPlantLimit`. Each names one method's row (`name (` or `detail:name (`) and
  requires it to be unique; on the unit form each reads the detail row.
- Б3's readers. They read trace rows, not reports, and their runs on `d8380e45` passed: the self-test, base T,
  traced K (a) to (c), K0's traced listings and `step2.sh literal`.
- Ч's wrapping. `K5.run` calls the reader outside `readOutcome`'s `try`, so an inconclusive there carries K's own
  message, not a fill's.

## 4. What stands and what runs again

What the repair's bytes reach: `mutation/K5.java`, `B2Cases.java` and `KRuleCases.java`. These are compiled and
run by `MutationKDriverTest` (the forced I6, and the tests base T traces) and by K (d)'s script. They are not
compiled or run by:
- the self-test: `RunCatalog.java` and the install do not change, and neither does the tracer;
- K (a) to (c): they read the installs' jars;
- the reviewer's reproducers: Б1's lines, the tracer and the domain helper;
- the jobs comparison: `MutationAcceptance`.

Those four stand as records of `d8380e45`. K (d) on `d8380e45` stopped, so it is a record (K0 to K4 passed) and is
not resumed. The order after the repair's commit is in the plan's note.
