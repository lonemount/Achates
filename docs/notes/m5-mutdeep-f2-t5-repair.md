# M5-mutdeep-f2: T5 stand-in repair (2026-10-14)

The operator answered the stop recorded at e9005619 and 04ebd23c:
answered by the operator: a defect of the builder's own stand-in;
repaired in its own commit; a new series per Z1; no plan change.

Only the stand-in's written fixture text changes: the space after
`package spec;` becomes a newline. The package declaration therefore
occupies its own line. FixtureSet, the loader and both assertions remain
unchanged: fixtures build must exit 0 and report
`1 class file(s), 1 judged method(s)`. No --cache is passed.

The earlier container's /var/tmp scratch is gone. Its compiled
PlantT5Test.class remains in the build output; javap recovers the exact
fixture literal, command words and assertions. They are retained in
/var/tmp/m5-f2-t5-repair/component for comparison. The prepared repaired
JUnit stand-in is /var/tmp/m5-f2-t5-repair/plants/PlantT5Test.java,
SHA-256 9714bb68b4d29ba671f03fceb71ece63b632ca96da7cff46d1d859f54f060ea4.
The preparation and the plants stay outside the committed tree, as the
task requires. This separate repair commit records the changed text;
no plant is committed.

Next: a new one-commit Z1 series, base T then T1 to T5 in order, each
restored and compared exactly by Z4. Continue at T6 only after those
comparisons pass. Each run starts from the series' one newly empty store,
with its start and end listings recorded, no lower layer. The previous
series remains evidence, never a rerun or a claimed T5 pass.

Foreground repair T0 PASS: W4.4/C5.2/S240, Q4/f1.00. Whole table
retained in docs/runs/M5.md; memoized Gradle is a tier check, not an
I6 module measurement. The ordinary hook uses this container's
ACHATES_CACHE unchanged. No host-load wait or hook bypass.

## New series on 80360f6e: exact through W1

No commit occurred between runs. Each starts with a new empty store at
/var/tmp/m5-f2-t5-repair/series/store, with no lower layer. Every start
and end listing is header-only. Before each subsequent run the previous
store was renamed aside, never deleted. All plants were restored, and
every restored git status is empty. No plant source or class is committed.

| run | Gradle / T | fast / gate | wall s | user / system s | container CPU envelope s | Z4 removed / added / expected |
|---|---|---|---:|---|---:|---|
| base | 0 / 0 | 432 / 16 | 161.719 | 211.550 / 24.871 | 236.822133 | zero red |
| T1 | 0 / 1 | 433 / 16 | 163.741 | 217.289 / 24.830 | 244.336183 | 0 / 1 / 1 |
| T2 | 0 / 1 | 433 / 16 | 161.454 | 209.455 / 24.669 | 234.492593 | 0 / 6 / 6 |
| T3 | 0 / 1 | 433 / 16 | 162.987 | 214.029 / 24.591 | 239.027460 | 0 / 1 / 1 |
| T4 | 0 / 0 | 433 / 16 | 161.843 | 210.046 / 24.555 | 235.076812 | 0 / 0 / 0 |
| T5 | 0 / 0 | 433 / 16 | 163.477 | 212.865 / 25.078 | 238.304190 | 0 / 0 / 0 |
| T6 | 0 / 0 | 433 / 16 | 166.971 | 221.229 / 25.016 | 248.686696 | 0 / 0 / 0 |
| T7 | 0 / 1 | 433 / 16 | 165.754 | 218.098 / 24.891 | 243.949680 | 0 / 2 / 2 |
| T8 | 0 / 1 | 433 / 16 | 168.307 | 223.556 / 25.233 | 249.784301 | 0 / 1 / 1 |
| W1 | 0 / 0 | 433 / 16 | 166.213 | 218.327 / 24.653 | 244.166036 | 0 / 0 / 0 |

Each complete record ends with command exit 0. Both Test models agree
in every run. T verifies all 62 measured copies in each run against the
owner's complete ordered rows; the subsequent audit verifies each copy's
size and digest, and each archive holds exactly 62 files. Standalone
self-test PASS on the same commit: W16.547, user41.679/system2.297 s,
container CPU envelope 44.015341 s. The self-test under T passes in every
run (`MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`). Envelopes
include the session's small inspection commands; no tier budget is applied
to these measurements. Every reported module run is T's forced I4 form.

T1's sole row is the fast worker's read of docs/testing.md. T2 prints
git process 63629: all eleven raw red rows (six set rows) are that
process's red-git, including the checkout entry. Its expectation is
process<TAB>63629<TAB>red-git, read from its JUnit stdout. T3's literal
names the series store's missing plant-T3, its one refused openat, flags 0.
T4's new mutation file is in both models and its checkout read is recorded
in the fast worker. The old malformed T5 remains a record; the repaired
stand-in now passes both original assertions and prints the private Test
store. Its private compile accesses are retained as selected rows.
T6's relative write (577) and read (0) lie beneath the private work root.

T7's openat has flags 0, followed by two getdents64 calls, both recorded
with the tracer's directory flag 65536 (NativeTrace.entry). Its exact set
expectation, fixed from those calls and the installed JDK's directory
provider, is two rows; no expectation was extracted from the trace.
T8 prints process 193774 and fd 4. Its main thread 193775 opens the file
with O_PATH (2097152), counted as N2-handle, then reads /proc/self/fd/4.
That reopen's real path is docs/testing.md, its single red-checkout row.
Its compile uses explicit absolute empty class/source paths, its child
has an explicit absolute class path and names its JUnit directory (Θ1/Θ2).

Before W1, the earlier file is written into the actual private work root
and its digest recorded. The worker's openat at the read returns -2,
type absent, scratch: HELD, with no red row. The artifact includes this
row and its passing assertion. Each plant's expectation is fixed from
its call and printout, never from the trace; every Z4 is exact. Π's pass
on 582a41c3 stands and was not repeated. T1 is repeated here because the
operator's new-series instruction expressly requires it.

Curated evidence: docs/notes/m5-mutdeep-f2-domain-data/j10-T5Repair/.
Complete compressed traces and Gradle logs, copy archives, result and
comparison files, start/end listings, XML, timings and CPU samples are
kept; SHA256SUMS is checked. T1's archive was made from its retained raw
copies during curation, after its earlier digest verification. The raw
scratches and stores remain outside the checkout. The self-test retains
its full streams and measurements. No retry, weakened comparison, changed
loader/assertion, fixture edit, plant commit or push.

Item 14's tracer, per-check kind/reader-load table, source-read plants,
crash table and standalone/outer-T self-tests are complete as components,
with earlier records standing and this exact post-R2 series closing J2.
Actual acceptance K(a)–(c) traces follow the ordered acceptance; items
15–19 and all acceptance/K(d)/passes/gate/route comparison/review request
remain pending at this checkpoint. This is not Done or merge readiness.

Foreground checkpoint T0 PASS W4.8/C5.6/S240, Q4/f1.00, all steps ok.
Whole printed output is kept in docs/runs/M5.md. This and the normal hook
use the container's ACHATES_CACHE unchanged, with no load wait or bypass.
