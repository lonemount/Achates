# M5-mutdeep-f2: eighth-note Y1–Y10 continuation (builder, 2026-10-14)

Continues `2fc571f6`, before R2. Implements the eighth note of 2026-10-14
to the fourth amendment in plan/M5-tasks.md and decision
“M5-mutdeep-f2, step 1, a value the tracer reads that is not a path”.
The earlier X/U/H components remain in place.

`NativeTrace` reads a link's followed object (device, inode and mode) and
its string at the held stop, then compares the string's object. A mismatch,
a missing string at ENAMETOOLONG, or a closed argument descriptor leaves
the literal. The component walk retains `.` and `..`; a literal's own `..`
is kept, and its descendants use X4's lookup rule. The row uses the
literal's object to distinguish endpoint, unnamed and absent. A successful
open reads its returned descriptor, and directory checks use the object's
type with __O_TMPFILE excluded from directory opens.

Procfs self/thread-self are found by the root's device/inode, including
paths reaching them after `.` or `..` and a relative symbolic link. Another
procfs root makes the remaining path unnamed. Each path-reading entry
compares the tracee's root and mount namespace with the tracer's. A root
or namespace difference retains the call's literal bases. The reference
root can be changed only in the named unit case, not by a CLI option.

NULL, EIO before NUL, no NUL within 1 MiB, and an empty path without
execveat's AT_EMPTY_PATH use the unwalked base and absent. Other memory
reads still stop. The path-memory read is capped at the remaining bytes
of that bound. execveat's flags and openat2's resolve are read from the
call. No-follow stops at the final link; a refused nonzero resolve is
unnamed. Successful descriptor opens retain the descriptor's own answer.

Raw names are decoded component by component using file-URI percent
encoding, without relativize. Kernel-byte components are retained in a
map keyed by Path's byte equality; resolve and getParent retain their
components. Constructed ASCII/UTF-8 names use their own encoding. `name`
and the row's URI columns compose those bytes without Path.toUri or a
filesystem lookup. A relative path reaching name, canonical or a row is
a named stop. The y8 unit checks a newline, non-UTF-8 bytes, no directory
slash, all three relative stops, and the own/other reference root.

TraceRecord reads trace/5 and endpoint/unnamed. TestReads checks
red-T-own, then red-unnamed and N1-endpoint. TraceKinds reds unnamed
regardless of its table and admits endpoints by kind regardless of it;
its tree rule now reads the real path. Existing unknown rules are kept.
y9 checks both new types at a checkout path, a system path, a copied file
and an unlisted directory, including a table admitting unnamed and one
admitting no kind at all.

The y1–y16 NativeTraceProbe stand-ins and MutationNativeTraceTest cases
are the note's cases. y1 includes both ends and both proc/dev routes, plus
bash's process-substitution comm in its own test. y3 also executes each
of the three proc identity routes. y10–y16 start nothing under T by the
test JVM's TracerPid. Each case owns its files and descriptors. The deep
case removes its nested directories from inside the same stand-in.

## Development and measurement records

All sixteen final direct probes complete with an end row and exit 0.
The record/log archive, scratch, shell timings and cgroup CPU samples
are in docs/notes/m5-mutdeep-f2-domain-data/j10-Y/probes.*.
Earlier direct development calls used /var/tmp/m5-f2-y-dev/classes and
private stand-ins. An initial y7 stand-in used NativeDomain.path on a
symlink to a directory, whose toUri supplied a final slash. The stand-in
now passes the exact ASCII name to the kernel; NativeDomain is unchanged.

The first forced CLI run accidentally inherited the session store. It is
kept as diagnostic-forced.*, not the private-store measurement. It found
three new assertion mistakes: y2's refused proc alias names the tgid;
y11's successful exec row is attributed to the leader but retains its
entry thread's literal; y15's explicit self uses the tgid while its
relative cwd uses the calling tid. The probes now print their own tgid
and tid, and the assertions compare the note's exact paths. No tracer
rule or existing assertion was relaxed. That diagnostic run was 406 fast
tests (3 failures) and 16 gate-tagged tests, W148.571/U201.297/S16.033 s.
The failed /usr/bin/time launch before it started no Gradle process;
measurements here use bash's time and the cgroup samples.

The corrected forced I6 measurement uses a new empty /var/tmp store and
no lower environment. It runs installDist then gateTest --rerun and
test --rerun. The foreground tier and normal hook use the container's
ACHATES_CACHE=/cache/achates unchanged.

Corrected forced I6 PASS: 406 fast + 16 gate-tagged tests, no
failures/errors/skips. Install W0.477/U0.621/S0.058 s; forced
W169.876/U230.191/S16.789 s. Whole-container envelope 261.762021 CPU s
includes the concurrent final direct probes (W5.809/U9.520/S0.895 s), so
it is not reported as an isolated module CPU measurement. The forced
command's shell CPU is 246.980 s. All native cases (40) and the ten
MutateCommandTest cases pass. Counts and their selected XML are retained.

Standalone self-test on the same component passes; its complete output,
shell time and cgroup readings are in self.*. Foreground T0 and the normal
hook follow before the component commit. Final clean-tree base T comes
next, before T1/V2/O1/Y and R2. Acceptance, gate and review are pending.

Standalone self-test PASS W16.691/U41.721/S2.239 s; raw cgroup envelope
44.206542 CPU s. Component foreground T0 PASS W4.9/C6.0/S240, Q4/f1.00.
Its full printed table is in component-t0.log and docs/runs/M5.md. No gate
or acceptance claim; the ordinary hook follows on all these recorded files.

## Final clean-tree base T on 856e89fd

Base T starts on the committed, clean component, with ACHATES_CACHE a
new empty private directory `/var/tmp/m5-f2-y-T.BaVEJzC5/store` and no
lower environment. Gradle exits 0; T exits 1 before R2 as required.
W179.848/U233.546/S26.214 s; raw cgroup CPU envelope 260.315833 s.
The owner's record is complete with its end row. All 59 retained copies
are checked by TraceRecord.verifyDelegations before T's judgment; test
and gate models agree. Native cases (40) and MutateCommandTest (10,
including the self-test under T) pass.

Red only in J8's classes: 3,706 store rows and 166 checkout probes
(164 PATH exec probes and two Kotlin working-directory probes). No
red-T-own, red-unnamed or red-other. T classifies 20 endpoint rows.
These are T5/T6's before-R2 halves. Full record/model/log/copies/XML and
timings are kept in j10-Y/final-base. Original scratch remains at
`/var/tmp/m5-f2-y-T.BaVEJzC5/base/T.FWSZhvV4`.

## Mandatory stop: T1's exact J2 set comparison

T1 adds one fast test outside MutationNativeTraceTest reading
`docs/testing.md`, with no fixture change. Its run uses the same private
ACHATES_CACHE path, now holding what base T computed. This pre-state was
not restored or primed between the runs.

The forced run completes: Gradle 0, T 1, W159.209/U204.177/S24.758 s;
raw cgroup CPU envelope 229.395595 s. All 59 copies verify, the models
agree, every test passes. The owner writes the former stop's two
worker-0 comm /dev/fd endpoint rows. Their full rows are kept in
worker-zero-endpoints.tsv. This resolves the eighth note's original
returned-pipe stop.

But J2 requires a set difference containing exactly the plant's open.
The unchanged CompareT reader, using (class, call, flags, refused/opened,
real URI) and excluding only pid, worker and order, reports:

    base=1648 plant=1378 removed=500 added=230

The complete grouped differences are:

    ADDED   red-checkout openat     0      opened   1
    ADDED   red-store    getdents64 65536  opened  84
    ADDED   red-store    openat     0      opened 145
    REMOVED red-store    openat     0      refused 26
    REMOVED red-store    openat     193    opened 448
    REMOVED red-store    openat     577    opened  26

The one added checkout row is exactly docs/testing.md. Every other change
is in the store class: absent entry reads and temporary-file writes in
the empty-store run give way to hits and compilation-directory reads in
the next. Read-only inspection of MemoCache.get/put/getOrCompute
(frontend/verify) shows its own form: a missing read returns empty, put
makes/writes a fresh temporary file, and a later get reads the resulting
entry. The recorded removed flags-193 rows include those newly named
files. A store's bytes can stay valid while its observed opens change.
No changed cache byte is inferred from this inspection.

This is not the exact J2 difference; classifying both sets only as J8,
ignoring store rows/write opens, normalizing newly named files, or comparing
only the added checkout row would loosen it. The text does not name the
initial store bytes or an initial-state procedure for these pre-R2
base/plant pairs. The explicit request under Needs a human is to specify
that procedure (including newly named temporary writes) or identify an
existing approved sentence that decides it. No reset, reseed, warm-up,
retry, exclusion, R2 advance, fallback or new comparison is chosen.

The plant was removed and the captured restored git status is empty.
Only its SHA-256 is committed; all four prepared plant sources remain
in private scratch. j10-Y/T1-stopped retains both the complete record and
its exact comparison, copies, model/log, timings and XML. Original scratch:
`/var/tmp/m5-f2-y-T.BaVEJzC5/T1/T.5hfiQBoQ`.

Stopped before V2/O1/Y, R2, J3/S10 and post-R2 plants, item 14 completion,
items 15–19 and the ordered acceptance/gate/route comparison/review.
No Done or review request. Required checkpoint foreground T0 and the
ordinary hook follow with the container's ACHATES_CACHE unchanged.

Stopped-checkpoint foreground T0 PASS W4.2/C4.9/S240, Q4/f1.00.
Complete printed output is in T1-stopped/checkpoint-t0.log and
 docs/runs/M5.md. It is a tier check, not a module-test measurement.
The T1 XML audit is 407 fast + 16 gate-tagged, no failures/errors/skips;
it includes the single temporary plant, which is removed before leaving.
Evidence SHA-256s are checked before the normal checkpoint hook.
