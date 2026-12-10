# M5-mutdeep-f2: required ψ1 observation missing under T

Builder, 2026-10-15. Stopped in acceptance step 1b, on implementation
commit 0e7a85af, before T4's comparison. This is the task's stop rule for
a case that does not run as the approved form requires. No new rule or
exception is chosen here.

## What passed and what stopped

Σ1/Σ2 and fresh whole K5 passed (759049f4); all six read-back requirements,
empty upper, unchanged lower. N55 and the pass's limit/rerun paths were
finished at a192b314. Its forced I6 passed 470 fast + 17 gate tests.
The separate own-script wiring repair 0e7a85af gives the unchanged Z4
reader a view omitting only Ψ3's informational T-unknown line. Complete
native outputs remain beside those views. No comparison code changed.

The fresh series /var/tmp/m5-f2-accept-TS.4TF3bgHs runs entirely on
0e7a85af. Each run starts from a new empty store at its one store path;
the predecessor is renamed aside, with start/end listings retained.
There is no commit between runs. Base T passes with zero red opens;
T1, T2 and T3 each pass exactly under Z4. T4's forced Gradle run fails
an existing fast case, not PlantT4Test:

    MutationNativeTraceTest.psi1AndPsi2ClosedOrReusedDescriptorsKeepTheCallsOwnRow
    [1] gone, MutationNativeTraceTest.java:66
    no descriptor race observed: psi-race gone descriptor 6 opens 200

Native XML: 471 fast tests, one failure, no errors/skips; 17 gate tests,
all passing. T's ordered record ends with the Gradle command's exit 1.
T verifies all 67 delegated copies, reports 9 worker roots and zero red
opens, then stops because the forced Gradle run failed: T exit 2.
There is no own limit, crash or incomplete trace. The series stops there;
no T4 comparison or T5–T8/W1 run follows. The script's exit trap restores
both T4's test and its new mutation file; tracked sources are unchanged.

## The retained rows and the rule

The fifteenth note's ψ1 requires all 200 opens to keep the call's path
and returned descriptor, each regular-file or unknown, and at least one
unknown. Alone and under T. The count is fixed; its 191-of-200 probe is
a record, not an expectation substituted into this run.

PsiRows.java streams the completed owner record using the unchanged
TraceRecord reader; it starts no target or test. It selects only marker
opens whose recorded command is NativeTraceProbe psi-race ... gone.
All 200 rows have flags 0, result 6, argument and real path the marker,
and type regular-file. Zero unknown. The process is 365719, worker
360703; the marker is /tmp/junit-13274919835283172267/psi-gone/marker.
The complete owner summary is:

    helper 349379; rows 321905; lines 330176; bytes 436169713
    end: end<TAB>349379<TAB>1
    SHA-256 b3f01dc582e99fe185ac6f6d46ffa794e7d076edbd8a3a8fea793446400c94b1

This is a missing required observation. No wrong real path or descriptor
is observed in those rows. No causal claim is made about T4's added file.
The same case passed in the preceding runs of the same source tree.

Source reading: NativeTraceProbe.descriptorRace arms the second thread
before the marker open. The observer waits for readlink to name the
marker, closes the descriptor, then releases acted. The first thread
waits for acted after its open returns. This orders the close before
the next iteration, but does not establish that it precedes the tracer's
descriptor readings. That is an inference from code, not a measured
ordering of this run. No timing instrumentation or further probe is run.

H1–H6 require a case to pass at every interleaving its trigger allows;
holding a tracer to plant an interleaving is allowed only for its own
tracer, alone. ψ1 expressly also runs under T. The required at-least-one
assertion cannot be dropped, its 200 increased, or the tracer changed
under the task's standing setup-repair exception. This is no missing
argument, path, initialization or script wiring. The precise disposition
request is under Needs a human in STATUS.md.

## Record and resume

Full native traces, measured copies, Gradle logs/models, native XML,
start/end listings, exact comparisons, timings, source digests and the
200 selected rows are in domain-data/accept-psi-stop/. No plant source
or class is committed. Earlier failed/wiring attempts remain records.

Resume at this ψ1-under-T disposition and acceptance step 1b. T5–T8/W1,
all N0 S1–S10 rows, remaining item 18 measurements, K(a)–(c), full K(d),
overlay passes and mutation acceptance lines, G1/gate, printed-table
route comparison and requested review are pending. No gate, Done,
review request, helper Ψ4 change or push is claimed. The session's
ACHATES_CACHE is unchanged; own probes used scratch stores. Required
foreground T0 and the ordinary hook run on this fully restored tree.
