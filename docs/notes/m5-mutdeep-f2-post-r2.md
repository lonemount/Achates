# M5-mutdeep-f2: post-R2 base passes, T1 has an extra unnamed proc open (builder, 2026-10-14)

Continues b21c25fc: Θ1/Θ2 at eaca5132, their complete pre-R2 series;
R2 alone at 4b46bf20 with its literal/cases, W's one emptied parent and
private-empty-store MutateCommandTest PASS; J3/J8 (e) at f7a613c8, and
S10's four passing N0 runs at b21c25fc. The earlier records stand.

## Post-R2 series, stopped at T1

New series /var/tmp/m5-f2-post-T.klgJ7FdQ, one commit b21c25fc, no
commit between its two T runs. One external store path, initially empty
at each run, no lower layer; base store renamed store.base and kept.
Start and end listings are header-only in both runs: R2's test JVMs use
their private stores beneath their freshly emptied achates parents.
Each end listing was made immediately after T, before further inspection.
T's raw scratches remain outside the checkout; curated full records only
are committed (no duplicate raw scratch and no plant source).

| run | Gradle / T | fast / gate tests | wall s | bash user/system s | container CPU envelope s |
|---|---|---|---:|---|---:|
| base | 0 / 0 | 420 / 16 | 159.979 | 206.310 / 24.819 | 231.343404 |
| T1 | 0 / 1 | 421 / 16 | 160.962 | 211.573 / 24.835 | 236.617561 |

All tests pass, zero failures/errors/skips. Both records have their end
row, with exit 0; all 59 retained copies in each verify, and each run's
two Gradle models agree. Base has zero red opens, including none beneath
T's scratch. Self-test under T passes. These are forced I6/I4 measurements,
not acceptance or budgeted tiers. CPU envelopes include this session's
small read-only commands, not isolated JVM costs.

T1 is one fast test reading docs/testing.md, its absolute path from
J8 (c)'s root walk. It prints the fixed expected open in its own JUnit
stdout. Its one intended row is present: red-checkout, openat, flags 0,
opened, the checkout's docs/testing.md. The source is restored and git
status empty. No new T run was made after this result.

Expectation extraction was corrected from the same printed evidence:
the first extractor looked in Gradle's log, while this parent test's
System.out is JUnit's XML. The first XML regexp then missed the CDATA
prefix on that line. Both produced the identical empty expected file and
identical initial comparison output, kept as initial-*. Removing that
prefix gives the one printed expectation, never read from the trace.
The final comparison on the same T records is:

    Z4: base=0 plant=2 removed=0 added=2 expected=1
    UNEXPECTED red-unnamed openat 0 opened file:///proc/251634/fd/9

This is beyond T1's expected rows, so Z4 requires a stop to the architect,
never a T rerun, a row removed or a changed comparison. No T2–T8/W1 run.

## The exact unexpected row, read-only diagnosis

Caller 251634, worker 249398; call openat, flags 0, successful descriptor 9:

    requested: /proc/251980/stat
    real:      /proc/251634/fd/9
    type:      unnamed

The caller is the source-launched RunCatalog self-test of
MutateCommandTest, with --root the checkout and --result-store the test's
private store. It is unrelated to PlantT1Test. At ordered record position
187409 it opens the stat file of another process. The three preceding
opens of that same requested path (positions 187028, 187068 and 187218)
are named regular-file rows; the fourth is the literal unnamed row above.
T1/stat-opens.tsv records those exact columns and positions; the complete
trace remains opens.tsv.gz.

Target 251980 starts as jspawnhelper then java running NativeTrace, with
its target ClassFiles on a missing-input stand-in and ExtractionMemo.
T1/target-process.tsv and target-execs.tsv retain its exact rows/argv.
The caller's surrounding rows enumerate /proc and open many processes'
stat files; T1/unnamed-process.tsv retains every caller row.

RunCatalog.run (5060, and 5074 in cleanup) calls p.descendants().toList().
The pinned JDK's ProcessHandleImpl.descendants bytecode calls its native
getProcessPids0 with a zero first argument, then builds and filters the
process arrays. Its javap is retained. This source/API reading and the
trace's /proc walk identify descendant enumeration as the likely caller;
there is no recorded Java stack proving that call site.

Y1 takes a link's string as a name only if the held-stop object readings
agree; otherwise Y3/Y4 make this regular object unnamed, and Y10 reds it.
The trace does not retain the two stat identities or their errors, so it
does not establish whether the target's name vanished, was replaced or
failed a reading for another cause. A proc file belonging to another
process can change with that process's lifetime; that is an inference,
not a measured cause here. No new probe of that class, guessed kernel
cause, accepting rule for /proc, endpoint fallback or reader repair is
made. The request asks the architect to name the repair/procedure for
this class, or the approved sentence already deciding this exact row.

## Remaining work and retained preparation

Stopped before T2–T8/W1, item 14 completion, items 15–19, ordered acceptance,
K (d), overlay pass, gate, route comparison and review request. No Done,
acceptance or merge readiness claimed. The plants are restored; prepared
T2–T8/W1 sources remain only in /var/tmp/m5-f2-post-plants and were never
installed or run. No plant is committed.

T7's preparation read this host's libc opendir binary (retained objdump):
it passes flags 0x90800 (591872) to __open64_nocancel. That fixes the
constant open flags of the planned Files.list plant without reading a
trace. T7 was not run. No additional case or count was introduced.

All records, full logs, XML, copies, listings, comparisons, source digest,
statuses, timings and API readings: j10-PostR2. Foreground T0 and the
ordinary hook follow on the restored tree with container ACHATES_CACHE
unchanged, before the stopped checkpoint commit.

Stopped-checkpoint foreground T0 PASS W4.4/C5.1/S240, Q4/f1.00.
Whole printed output in checkpoint-t0.log and docs/runs/M5.md.
This is the restored tree's tier check, not a further CLI module run.
Evidence SHA-256s checked before the normal hook; no store or input
count/budget changed. No push. The checkpoint leaves the task in progress.
