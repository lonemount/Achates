# M5-mutdeep-f2: the checkout's repository (builder, 2026-10-14)

Continues 10a8e615 under the thirteenth note to the fourth amendment and
decision “M5-mutdeep-f2, step 1, the checkout's repository”. The series
on 582a41c3 remains a record; its exact T1 and Π passes stand.

Γ1 discovers the checkout's git dir and common dir with
`git rev-parse --path-format=absolute --git-dir --git-common-dir`, in
T's unchanged environment and working directory before tracing starts.
The script resolves both and passes `--git-dir` and `--git-common-dir`.
Both are required, existing directories. Its preflight rejects a
checkout, store, lower store or scratch beneath either directory;
TestReads also checks the actual scratch, checkout and stores before
reading the model or trace. Every rejection is named, exit 2.

The checkout's `.git` entry and paths at or beneath either repository
directory are red-git, after bound and bound-copy and before the
checkout and every other place rule. T's `.git` component rule and
its layout-specific comment are removed. TraceKinds is unchanged.
Existing TestReads callers receive explicit stand-in repository paths;
no existing assertion changes.

The four named cases sit beside T's cases in MutationTestReadsTest:
(γ1) the entry's row from git and Java, both red-git; (γ2) the main
checkout layout, private repositories in /tmp and the task's scratch,
the tracked .gitignore and a .git path outside every place; (γ3) a
checkout beneath the common dir and either missing directory option,
each exit 2, named; (γ4) item 14's entry and repository file are git,
and its .gitignore is checkout-other. These are classifier rows and
stand-ins, as the note requires, with no T plant. The new JVM starts
use an absolute class path and name their own scratch as directory.

NativeDomain.real, inspected while implementing the preflight, resolves
an existing ancestor by toRealPath and appends the missing components.
Thus the guard can judge the record's parent before the record exists;
repository options themselves use toRealPath and require directories.

Evidence: docs/notes/m5-mutdeep-f2-domain-data/j10-Gamma/. Component
foreground T0 and the normal hook precede the component commit. Forced
I6 and the standalone self-test follow it, then the new Z1–Z4 series:
base T, T2–T8 and W1, each restored. No gate or acceptance claimed here.

Component foreground T0 PASS: W117.1/C181.9/S240, Q4/f1.00.
All steps finished and judged CPU is within share. Its whole printed
output is retained as component/t0.log and in docs/runs/M5.md. This is
not a reported I6 module measurement. No load wait or tier rerun.

## Measurements on e9005619

Γ1 and (γ1)–(γ4) were committed alone at e9005619. Forced I6 PASS:
432 fast + 16 gate-tagged tests, zero failures/errors/skips. Form:
installDist, then gateTest --rerun and test --rerun, --console=plain
on both commands. New empty /var/tmp/m5-f2-gamma/module/store, no lower
layer; R2 gives each Test JVM its private emptied store and work directory.
Install wall 2.165 s, forced tests 149.874 s, bash child user/system
0.770/0.112 s (daemon excluded), whole invocation container CPU envelope
228.654336 s. Standalone self-test PASS in a separate fresh empty store:
W16.595 s, user/system 42.173/2.203 s, CPU envelope 44.410049 s.
Both full Gradle logs, both XML sets, self-test streams and samples kept.
These are measurements, not ordered acceptance.

## New series and stop at T5's invalid stand-in

Series /var/tmp/m5-f2-gamma/series, one commit e9005619 with no commit
between runs. Each T starts from a new empty store at its one store
path, no lower layer. Start and end listings are header-only in all
five runs. Each end listing precedes the store's rename aside; the old
stores and all original T scratches remain outside the checkout.
Every plant is restored, and each restored status is empty. Curated
compressed complete traces, logs, measured-copy archives and XML alone
are retained here; no plant source, raw scratch or compiled class is
committed. Prepared plants' SHA-256s are recorded.

| run | Gradle / T | fast / gate tests | wall s | bash user/system s | container CPU envelope s | comparison |
|---|---|---|---:|---|---:|---|
| base | 0 / 0 | 432 / 16 pass | 163.388 | 214.846 / 24.923 | 240.947616 | zero red |
| T2 | 0 / 1 | 433 / 16 pass | 163.288 | 211.639 / 25.089 | 237.324119 | Z4 exact 0 removed / 6 added / 6 expected |
| T3 | 0 / 1 | 433 / 16 pass | 163.701 | 215.908 / 24.806 | 241.173810 | Z4 exact 0 / 1 / 1 |
| T4 | 0 / 0 | 433 / 16 pass | 163.859 | 216.193 / 25.038 | 241.665915 | Z4 exact 0 / 0 / 0 |
| T5 | 1 / 2 | 433 fast: 1 failure; 16 gate pass | 162.628 | 211.810 / 25.067 | 237.280212 | STOP before Z4: forced Gradle failed |

All five traces have their end row, with the actual command exit; each
has 62 measured copies verified by T. Archives hold exactly 62 files.
Both Test models agree in every run. The self-test under T passes in
all five runs. CPU envelopes include this session's small read-only
commands, not isolated JVM costs. T1 and Π's exact passes on 582a41c3
stand and were not repeated.

T2 prints process 77341 and red-git. Its expectation is exactly
process<TAB>77341<TAB>red-git, from JUnit stdout. All eleven raw red
rows, six set rows, belong to that git process and are red-git, including
the checkout's .git entry. T3's literal names the series' external
store's missing plant-T3: one refused openat, flags 0, red-store.
T4 names its new mutation file absolute from the root walk. Both Test
models declare it, and its worker open is recorded; retained
opened-bound.tsv and declared-model.tsv show it. It adds no red row.

T5's preparation was the builder's error. The new private fixture put
its package declaration and class on one line. FixtureSet.packageLine
(:330–342, inspected read-only) matches PACKAGE against each entire
stripped line, so the extra class text prevents recognition. The sole
failed test is PlantT5Test, whose fixtures build exits 1 with:

    tests/fixtures/java/spec/Plant.java:1: package: no package statement: the package is 'spec' (section 8)

This happens before compilation or the intended private-store check.
The fixture is a new JUnit stand-in, not an existing fixture's byte.
Its prepared test source SHA-256 is
4d3d937db3c04fffc4af11807f3760c0a9bff4138dcedf7e514820b095b2b424.
The trace is complete, zero red, but T correctly exits 2 because Gradle
failed. This is not an unexpected red class, a proven R2 defect or a
passing T5. No Z4 comparison is claimed for it. No assertion, verdict,
classifier or fixture-loader rule is changed, and T5 is not rerun.

The task's explicit stop for a line that does not run as required is
recorded under Needs a human. T6–T8/W1 were not installed or run; item 14
completion, items 15–19, acceptance/K(d)/overlay pass/gate/route comparison
and review request remain pending. No Done or merge readiness claimed.

T7 preparation also inspected this installed JDK's UnixFileSystemProvider
newDirectoryStream bytecode and libnio open0, retained beside the series.
Its openat-supported branch calls open with flags 0 and fdopendir;
the other branch calls libc opendir. This is a source/API reading only:
T7 was not run and no result is credited to that preparation.

Stopped-checkpoint foreground T0 PASS W4.5/C5.2/S240, Q4/f1.00.
Whole printed output retained in checkpoint-t0.log and docs/runs/M5.md.
Its memoized Gradle step is a tier check, not a module measurement.
Evidence digests are checked before the normal commit hook; the container's
ACHATES_CACHE is unchanged for both runs. No load wait or push.
