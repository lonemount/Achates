# M5-mutdeep-f2: unreceived stops and ordered cases (builder, 2026-10-14)

Continuation from `3d6678c8`, implementing the seventh note to the fourth
amendment of the consolidated step-1 section in plan/M5-tasks.md, and decision
"M5-mutdeep-f2, step 1, a stop the tracer has not received". X1–X5 stand.

## Component

NativeTrace reads GETREGS at every exit stop. With no pending entry and no
lost stop, a traced orig_rax and rax -38 reconstruct the entry and its refused
row (U1). The pending entry remains U2's route. A positive fork-family result
attributes and releases an unknown task (U3); both that route and X2's lost
fork return before changing known or attribution if the tid is in ended.
Termination adds that tid to ended. A pending exec with result 0 takes the
same exec path as a received exec stop, including command attribution,
memory-channel closure and delegation start. An exec with result 0 and no
exec entry under its pid stops if the pid's last handled report was not its
exec stop (U4). Signal, group and first stops add no completion (U5).

The seventh note's two informational costs remain not claimed: U1′, a
second refused row for a made call refused with ENOSYS and killed before
returning to user mode; U3′, reuse of a pid before its parent's exit stop is
handled. The judges' unit case duplicates the refused row and verifies
that neither judge makes the duplicated record more favourable.

H1 replaces the old seccomp/stat trigger. (c1) and (c3) hold their own
tracer, await every tracer task in T, use the stand-in's identity/go line,
and fail on a wrong first t, naming its syscall line. (c1) requires the
name absent, then kills and continues; (c3) waits for the FIFO body, holds
the tracer, supplies a reader, then kills at t and continues. (c2)'s FIFO
has no reader; its monitor's preopened syscall descriptor and pread match
openat, the allocated pathname address and flags 65, independent of state.
H2 holds a tracer over a shell's fork-family call and requires the child's
exec row. (c1), (c3) and H2 start nothing under another tracer, by TracerPid.
The direct ended-tid unit exercises U3 and X2's guard separately.

H4's loops report after their first iteration, read before the kill delay.
H5's shell inherits its output, but its input is ProcessBuilder's default
pipe with only the root holding its writer. It reads to EOF before cat.
No fixture byte, traced stop guess, assertion removal or retry is used.
H3's private-owner exec plant remains the reviewer's as specified.

## Measurements

Records are in docs/notes/m5-mutdeep-f2-domain-data/j10-U/.
Direct Java probes, each once, beneath /var/tmp/m5-f2-u.cfZkVuvm:
(c1) complete 137, one row -38, absent name; (c3) complete 137,
one FIFO row result 7/type other; H2 complete 137, child exec present
(the trigger is vfork 58 here); (c2) complete 137, one FIFO row -512,
flags 65/type other. Both ended-tid recovery paths preserve known.

The exact forced I6 module measurement used installDist, then gateTest
--rerun and test --rerun, ACHATES_CACHE a new empty /var/tmp store and
ACHATES_CACHE_BELOW unset. PASS: 387 fast + 16 gate-tagged tests, no
failures/errors/skips. Install W3.234 s; forced W170.877 s; whole-container
CPU envelope 237.075926 s, daemons included. This was before the final
clarification that U4(b)'s "no exec entry" also covers a pending non-exec
entry. Its logs, times, CPU samples and changed test classes' XML are kept;
it is a measurement, not R2. No S filtered run is called a module run.

Standalone self-test on the final component: PASS, W16.969/U42.083/S2.215 s,
private store, no lower environment. Full output, time and CPU samples kept.
Required foreground T0 and normal hook follow; their Gradle rows are tier
checks, not reported CLI module measurements. The final clean-tree base T
follows the component commit, before T1/V2/O1 and R2.

Component foreground T0 PASS: W107.7, judged CPU 152.7/240 s,
Q4/f1.00 (wall over budget, CPU within share). Full table retained in
j10-U/component-t0.log and docs/runs/M5.md; ordinary hook follows.

## Final clean-tree base T on 1020cfb4

PASS before R2: forced Gradle exit 0; T exit 1. W155.949/U199.494/S25.733 s,
raw whole-container CPU 225.633015 s. The 294,329-line owner record has its
end row. All 49 delegated copies verify; both Test models agree. Red rows
are J8 alone: 4,932 store and 166 checkout probes (164 PATH exec probes and
two Kotlin working-directory probes). No red-T-own/red-other. T5/T6's
before-R2 halves are recorded in those rows.

The native class passes all 21 cases under T, and MutateCommandTest passes
all 10, including its delegated self-test. H1(c2)'s single FIFO row is
openat/65/-38/other here; it is retained in final-base/fifo-rows.tsv. The
held-tracer cases start nothing under T, as required by their TracerPid.

The full owner and Gradle model/log are gzip artifacts; every retained
copy is in final-base/copies.tgz, with the original copy markers and their
digests. The original scratch remains at
/var/tmp/m5-f2-u-T.Hfwoh9xp/base/T.toEoM8Fh.
No artifact was substituted for a failed record. The baseline's restored
status is empty.

## Mandatory stop: T1 fails before its source reader runs

The new fast source-reader test was added for T1's one run, outside
MutationNativeTraceTest. Its only read would be docs/testing.md. It makes
compileTestJava run, followed by testClasses and test-class verification.
After those first two task lines, the native owner stops:

    STOP: native trace: java.lang.NullPointerException: Cannot invoke "java.nio.file.Path.resolve(java.nio.file.Path)" because "<local5>" is null

Forced command exit 2; T exit 2, correctly rejecting "trace has no end row".
W5.368/U3.887/S0.472 s; raw container CPU 9.810270 s. No gateTest/test line,
no passing module-test claim, no source-reader result and no J2 set
comparison can be claimed from this incomplete 6,421-line record. The
driver attempted its diagnostic set subtraction after the stop; that
subtracts an empty failed judgment and is not a comparison result.

The source is restored (the new file removed) and git status after restore
is empty. Its bytes remain only in private scratch; no plant source is
committed. The plant's SHA-256, full incomplete owner record, Gradle
model/log, error, last completed rows, timing/CPU and restored status are
retained in j10-U/T1-stopped. Its scratch remains at
/var/tmp/m5-f2-u-T.Hfwoh9xp/T1/T.t2idZWYB.

Read-only inspection, no reproduction or retry: javap of T's own tracer
class assigns canonical's local 5 from Path.getRoot, then invokes resolve
on it (bytecode offsets 10/15 and 83). The record method sends a successful
open's descriptor link into canonical; link with descriptorArgument=false
can return the kernel's non-path spelling, such as pipe:[...]. That route
would pass a path with no root. The final completed commands include
comm -23 /dev/fd/63 /dev/fd/62, grep and sed, exactly the process-substitution
pipeline scripts/jar-complete.sh:44 runs through VerifyClasses. The failed
open itself is absent, and the owner prints no stack, so the exact
offending pid/path/call and non-path spelling are not claimed.

X5 gives a literal /proc/<pid>/fd/<n> for an argument descriptor with no
pathname. Its named pipe cases are refused calls. Neither those sentences
nor H1's FIFO (whose descriptor has a pathname) names the columns of a
successful open returning an anonymous descriptor. The precise request
under STATUS's Needs a human is to classify that case and name its
real-path/type rule and case, or identify the existing approved rule.
No guessed directory, row omission, fallback to unknown or absence,
new case, script edit, retry or changed assertion is chosen.

Stopped before V2/O1 and R2. J3/S10, post-R2 plants/item 14 completion,
items 15–19, K(d), the overlay passes, all ordered acceptance/gate/route
comparison/review work remain pending. R2/W/form (1) remain approved.
Nothing moves to Done. Required final foreground T0 and ordinary hook
follow on the full recorded checkpoint, with the container's own
ACHATES_CACHE unchanged, no host-load wait and no bypass.

Final stopped-checkpoint foreground T0 PASS: W4.3, judged CPU 5.0/240 s,
Q4/f1.00. Its complete printed table is in T1-stopped/checkpoint-t0.log
and docs/runs/M5.md. Its memoized Gradle row is not a CLI module
measurement. Evidence SHA-256s checked; ordinary hook follows.
