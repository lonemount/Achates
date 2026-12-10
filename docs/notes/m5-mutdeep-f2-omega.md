# M5-mutdeep-f2: defined helper source bytes (builder, 2026-10-14)

Continues `2fcea23f`, under the tenth note to the fourth amendment
and decision “M5-mutdeep-f2, step 1, a test's written bytes and a
per-JVM choice”. The sweep and JDK readings remain recorded in
`docs/notes/m5-mutdeep-f2-order.md`.

Ω1 sorts the helper's method entries by name in `PackPlanTest.fixture`.
The seven existing call sites and every existing assertion are unchanged.
Ω2 hands that helper two entries in a `LinkedHashMap`, reads the written
source bytes, then writes the same stand-in with the entries in the
reverse order and compares every byte. This is a module case of the
writer's rule on its own scratch stand-in, with no domain. No mutation
code, trace, judge, comparison, build file, hashed nest or M changes.

The repair and case are committed first, after foreground T0 and the
ordinary hook. The forced private-store I6 measurement and standalone
self-test follow on that commit, then a new clean-tree Z1 series with
base T, O1 and Y, each with start and end listings and exact Z4 comparison.
T1 and V2 on `7374400c` stand as their records; they do not run again
before R2. No gate, acceptance, Done or review request is claimed yet.

Component foreground T0 PASS: W112.0/C169.8/S240, Q4/f1.00;
all steps finished, judged CPU within share. Whole printed output is
in j10-Omega/component-t0.log and docs/runs/M5.md. This tier check
is not a reported forced CLI module measurement. Ordinary hook follows.

## Forced measurements on 333191c1

I6 PASS, new empty ACHATES_CACHE=/var/tmp/m5-f2-omega-module/store,
ACHATES_CACHE_BELOW unset. Exact form: installDist, then gateTest --rerun
and test --rerun, --console=plain on each invocation. 414 fast + 16
gate-tagged tests, zero failures/errors/skips. Wall 168.416 s; bash child
CPU 1.580 user + 0.172 system s excludes Gradle's daemon. The whole-container
CPU interval is 252.347416 s; it includes this session's small scratch
preparation and read-only commands, so it is an envelope, not isolated JVM
cost. The new Ω case and MutateCommandTest pass. j10-Omega/module/ keeps
both Gradle logs, timing, interval samples, counts and those two XML files.

Standalone self-test PASS: new empty store
/var/tmp/m5-f2-omega-self/store, no lower layer, ACHATES_NO_REBUILD=1.
Wall 16.601 s, bash child CPU 41.563 user + 2.118 system s. Both streams,
interval samples, timing and exit are in j10-Omega/self/. The expected
crash-table STOP lines are followed by “RunCatalog self-test: all checks pass”.

## Clean-tree pre-R2 series on 333191c1

Series /var/tmp/m5-f2-omega-T.1PQzbiJv, no commit between runs. Each run
uses that series' store at the same path, new and empty, no lower layer.
Base's store is renamed store.base before O1, and both stores are kept.
Start and end listings are recorded; both starts contain their header
alone. Each end listing is made immediately after T, before other
inspection, rename or cleanup of the store. T's scratch remains where
its own script made it. Every plant is restored before recording changes
in the checkout; O1's restored status is empty.

| run | Gradle | T | fast/gate tests | wall s | bash user/system s | container CPU envelope s |
|---|---:|---:|---|---:|---|---:|
| base | 0 | 1 | 414 / 16 | 175.902 | 226.895 / 24.362 | 252.044281 |
| O1 | 0 | 1 | 415 / 16 | 178.754 | 229.902 / 25.862 | 256.414162 |

These are forced measurements, not budgeted tiers or acceptance. All
tests pass, no skips, failures or errors. Base's complete record ends
with exit 0; all 59 retained copies verify and the two task models agree.
Raw red rows: 3706 store + 166 checkout, only J8's classes. No red-T-own,
red-unnamed or red-other. This records T5/T6's before-R2 halves and the
self-test under T. The base's projected set has 1643 rows.

O1 is a fast test of its own outside MutationNativeTraceTest. Its helper
delegates /usr/bin/true, reads its TracerPid's cmdline to find T's record,
lists the record directory and its copies directory, and opens the first
copy read-only. The helper uses native openat/getdents64, prints pid/tid,
returned descriptors and actual paths, and prints each expected row from
those calls. The two directories' opens/listings and the copy's open give
five distinct expected rows (seven raw rows). They all occur, each
red-T-own. All 60 copies verify and the two task models agree. Prepared
plant source bytes remain in private scratch; only their hashes and run
output are committed. No plant is committed.

## Mandatory stop: O1's bootstrap compiler lists the checkout

The built comparison, on the same two records and the five expectations
read from the plant's own Gradle printout:

    Z4: base=1643 plant=1650 removed=0 added=7 expected=5
    UNEXPECTED red-checkout getdents64 65536 opened <checkout>/frontend/cli
    UNEXPECTED red-checkout openat 0 opened <checkout>/frontend/cli

No held shard moves and nothing is removed: the Ω repair holds for this
pair. Three extra raw rows (one open, two getdents64 calls) collapse to
the two extra set rows. They belong to the fast worker thread 77763,
worker root 77761, between its reads of NativeDomain.java, NativeTrace.java
and PlantO1.java and its writes of the helper's classes. The context's
first seven columns are kept in O1/compile-context.tsv; the complete
record is opens.tsv.gz.

The builder introduced --class-path with an empty string in the plant's
in-process ToolProvider compiler call. The compiler runs in the pre-R2
worker's frontend/cli working directory; only the later helper child is
started with its JUnit scratch as working directory. Read-only javap of
this JDK's Locations$ClassPathLocationHandler shows createPath setting
emptyPathDefault to Path("."); SearchPath.addFiles passes that default
to Locations.getPathEntries. This explains the observed dot-directory
listing. No new Gradle, achates or trace probe was run for this diagnosis.
The exact bytecode readings are kept beside the series record.

An avoidable recording mistake preceded that comparison: the expectation
extractor first read JUnit's XML. inheritIO sends the helper's output to
Gradle's log; the XML holds only the parent's O1-test-process line. The
first expected file was empty and the comparison reported all seven
additions unexpected. Both initial artifacts are kept under initial-*.
The extractor was corrected to read Z3-EXPECTED lines from the actual
Gradle printout, never the trace. Reading the same T records again with
those five expectations reports the two extra rows above. No T run was
repeated, row dropped or expected set widened.

Z4 requires a stop on any difference beyond the plant's expected rows,
never a retry. The plant is removed and the restored status is empty.
The request in STATUS.md asks the architect to name the bootstrap
class-path procedure and how the stopped series continues or is replaced.
A private empty directory named by a nonempty class-path word would avoid
this JDK's empty-entry route, but it is not installed or run after this
stop. Y's prepared sources were never installed or run.

Stopped before Y, R2 and its private-store MutateCommandTest check,
J3/S10/post-R2 T1–T8/W1, item 14 completion, items 15–19 and the ordered
acceptance/gate/route comparison/review. T1's exact pair and V2's named
stop on 7374400c stand. No gate, acceptance, Done or review request is
claimed. Foreground T0 and the ordinary hook follow on the restored tree,
with this container's ACHATES_CACHE unchanged.

Stopped-checkpoint foreground T0 PASS W4.4/C5.1/S240, Q4/f1.00.
Whole printed output is in j10-Omega/checkpoint-t0.log and docs/runs/M5.md.
This is the restored tree's tier check, not a further forced module test
measurement. Evidence digests are checked before the ordinary hook.
