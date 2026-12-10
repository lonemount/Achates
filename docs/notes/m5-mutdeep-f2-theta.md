# M5-mutdeep-f2: explicit path settings (builder, 2026-10-14)

Continues `7436c182` under the eleventh note to the fourth amendment
and decision “M5-mutdeep-f2, step 1, a path setting that means the
working directory”. The architect's API reading and sweep remain in
`docs/notes/m5-mutdeep-f2-wd.md`.

Θ1 gives T's javac one new empty directory for both class and source
paths. Before making any scratch, T validates every PATH entry and
each set ACHATES_CACHE, ACHATES_CACHE_BELOW and GRADLE_USER_HOME value.
NativeDomain validates the entire PATH before its lookup, including
trailing empty entries. RunCatalog requires --root, including for its
self-test. Θ2 names all eight formerly inherited process directories,
using each case's own directory. SnapshotFifoTest's helper becomes an
instance method to use its @TempDir. No existing assertion changes.

MutationPathSettingsTest implements only the six cases named by the
note: NativeDomain with an empty and a relative PATH entry; T with each
and with a relative ACHATES_CACHE, exit 2 before making anything; and
RunCatalog without --root, exit 2 naming it. Its helper compiler has
explicit absolute class, source and output directories, and absolute
sources; every process start names the test's scratch directory.

The repairs and cases are committed first after foreground T0 and the
ordinary hook. The forced I6 measurement and standalone self-test follow
on that commit, then a new pre-R2 Z1 series. No tracer, judge, comparison,
build file, hashed nest, M or fixture changes in this component.

Component foreground T0 PASS: W113.3/C173.6/S240, Q4/f1.00.
Every step finished; judged CPU is within share. Full output is in
j10-Theta/component-t0.log and docs/runs/M5.md. The ordinary commit hook
follows with this container's ACHATES_CACHE unchanged. This tier check
is not a reported forced module measurement.

## Forced measurements on eaca5132

I6 PASS: 420 fast + 16 gate-tagged tests, no skips, failures or errors.
New empty ACHATES_CACHE=/var/tmp/m5-f2-theta-module/store, no lower layer.
Form: installDist, then gateTest --rerun and test --rerun, --console=plain
on both commands. Wall 168.416 s, bash child CPU 1.511 user + 0.208 system s
(the Gradle daemon is excluded). Container CPU envelope 247.920468 s.
The six new cases and MutateCommandTest pass; XML, both full Gradle logs,
counts, timings, command and cgroup samples are in j10-Theta/module/.

Standalone self-test PASS: new empty /var/tmp/m5-f2-theta-self/store,
no lower layer, ACHATES_NO_REBUILD=1. Wall 16.491 s, user/system
41.570/2.272 s, container CPU envelope 43.898984 s. After the series,
the standalone self-test passes again with a new empty store at
/var/tmp/m5-f2-theta-postself/store: wall 17.227 s, user/system
43.013/2.335 s. Both complete streams and samples are retained.
These are measurements, not acceptance or budgeted tiers.

## Complete pre-R2 series on eaca5132

Series /var/tmp/m5-f2-theta-T.HCA1wT1N. No commit between its three
T runs. Each uses its one store path, initially empty, no lower layer;
the previous store is renamed store.base and store.O1 and kept. Every
start listing contains its header alone. Each end listing is recorded
immediately after T, before inspection or renaming. All plants are
restored, every restored status empty. No plant source is committed;
prepared sources are kept only in private scratch, their hashes recorded.

| run | Gradle / T | fast / gate tests | wall s | bash user / system s | container CPU envelope s | comparison |
|---|---|---|---:|---|---:|---|
| base | 0 / 1 | 420 / 16 | 183.131 | 233.901 / 25.692 | 263.827559 | only J8 red |
| O1 | 0 / 1 | 421 / 16 | 184.251 | 241.220 / 26.476 | 268.214741 | 0 removed, 5 added, 5 expected; exit 0 |
| Y | 0 / 1 | 421 / 16 | 179.612 | 234.593 / 26.007 | 261.139760 | 0 removed, 12 added, 12 expected; exit 0 |

CPU envelopes include small preparation/read-only commands of this
session; they are not isolated JVM costs. Each record has its end row
with exit 0, and the two Gradle models agree. Base and Y each have 59
retained copies verified by T; O1 has 60. Base has 3706 store + 166
checkout raw red rows, no red-T-own, red-unnamed or red-other, and no
red beneath T's scratch. Its self-test under T passes. This records
T5/T6's before-R2 halves and the self-test both ways.

O1 is a fast test outside MutationNativeTraceTest. Its compiler has
explicit absolute --class-path and --source-path naming one new empty
directory, -d and every source absolute beneath its scratch or a declared
mutation input; both child starts name their own scratch. Its stand-in
delegates /usr/bin/true, finds T's record in its TracerPid's cmdline,
opens/lists the record and copies directories, and opens one copy. Its
printed native calls give five expected set rows (seven raw), all
red-T-own. Nothing is added at frontend/cli. Z4 is exactly the note's
removed=0 added=5 expected=5. Its projected set has 1648 rows, base 1643.

Y is a fast test of its own, with the same compiler and directory form.
Its seven children make (y10) through (y16): namespace, memfd (reopen
and exec), deleted file/directory, O_TMPFILE, deep working directory,
deleted working directory, and openat2 with RESOLVE_IN_ROOT. It prints
process/thread numbers, descriptors, calls, flags, outcomes and paths.
The twelve distinct expected set rows (fourteen raw) are all red-unnamed;
its projected set has 1655 rows. No row is removed or unexpectedly added.

Y's convenience Z3-EXPECTED labels use its process ID in their /proc
placeholder. Before comparison, expected.tsv was built from its actual
Y-call fields: a descriptor or relative-cwd literal uses the printed
syscall thread ID (NativeTrace.base and record), while explicit
/proc/self/cwd uses the printed process ID (NativeTrace.canonical).
The printed call fields, not the trace, supply every drawn number.
The initial extractor incorrectly took column eight for the path;
Y-call has seven columns. This wrote malformed file:// values and the
comparison exited 2 before comparing any set. That extractor was fixed
using the same printout, without another T run; initial-* retains both
artifacts. The corrected comparison is the exact result above. No row
was dropped, trace-derived expectation added or comparison rule changed.

Next is R2 in its own commit, its exact literal and named K(b) cases,
and the private-empty-store MutateCommandTest check; then J3/S10, the
post-R2 series and item 14, items 15–19 and the ordered acceptance. No
acceptance, gate, Done or review request is claimed in this checkpoint.

Series-record foreground T0 PASS W5.5/C5.7/S240, Q4/f1.00.
Whole printed output is in checkpoint-t0.log and docs/runs/M5.md.
Post-series standalone container CPU envelope: 45.741325 s.
Evidence SHA-256s checked before the ordinary hook. The session's
ACHATES_CACHE remains unchanged for both T0 and the hook.

Record-copy correction: fdbc45fe's directory copy also imported each
T.* raw scratch beneath the curated record. Those redundant documentation
copies are removed; the original /var/tmp scratches remain, and every
complete compressed trace, Gradle/driver log, ordered retained copy,
result, model summary, listing and XML in the curated record stays.
The digest manifest is updated and checked. No measurement reruns.
