# M5-mutdeep-f2: sixth-note X1–X5 (builder, 2026-10-14)

Continuation from `3b5b190e`, after the final-base stop at `ddf9d2cf`.
The scope is the sixth note to the fourth amendment of the consolidated
step-1 section. No R2 byte is written before the required pre-R2 runs.

X1 adds PTRACE_O_TRACEEXIT and resumes exit events with no signal. X2
checks syscall-info's op, and reads GETSIGINFO after GETEVENTMSG before
using an exec/fork message. ESRCH at a resume is a killed stop. An unread
stop is deferred to its exit event, where GETREGS supplies orig_rax,
the six arguments and rax. An unread seccomp entry is recorded there
with -38; a pending entry uses rax and a returned descriptor there.
Lost fork events attribute/release rax's child, including parked children.
A lost exec uses its pid as the former id; a missing corresponding exec
entry names the lost non-leader exec and stops. At termination, an entry
still pending is recorded from its saved entry with -38. Completion,
delegation membership and measured-copy ownership remain as approved.

X3 uses native errno for ptrace, memory and proc-link/type reads. A refused
read names pid, attributed command, operation, errno and fd-directory uid.
It writes no row for an unread value. Cleanup must now resume exit events
after killing tracees too, before reaping them.

X4 walks with native newfstatat (AT_SYMLINK_NOFOLLOW) and readlinkat, one
component at a time. ENOENT/ENOTDIR finish as absent; other failures finish
as unknown, with the remaining components appended. The tracee's own proc
state retains X3's refusal. The format is trace/4; its reader admits unknown.
T never treats unknown as an unlisted directory or bound copy. TraceKinds
requires both the place's kind and directories for unknown, keeping its
evidence/source/store refusals first.

X5 saves the named path, walk and type at entry. Successful descriptor opens
read the returned descriptor's link and type at exit. Successful execs use
the saved entry walk and the kernel's regular-file answer. Closed and
non-path descriptor arguments retain the literal /proc/pid/fd/n with the
relative name. A successful listing/O_DIRECTORY open requires directory.
The native read buffers are reused by the single tracer thread. Native
Unix names preserve URI-encoded bytes and remove UnixPath.toUri's added
directory slash, so lstat/readlink retain their actual semantics.

The API reading used the approved architect's probe and the
[Linux ptrace manual](https://man7.org/linux/man-pages/man2/ptrace.2.html):
ptrace operates per thread; TRACEEXIT stops before final exit with registers
available; GETEVENTMSG's exec message supplies a former thread id. The
approved sixth-note recovery rules, including its measured SIGKILL races,
govern this implementation. The new not-claimed item is another thread
changing an argument or closing/reusing a descriptor during the tracer's
read; no code is added for that limitation.

The named cases are X1(a)'s ten killed open/exec loops (five delays each,
one traced run); X1(b)'s descriptor observer (immediate, 2 ms, exit_group);
X2(c)'s preopened thread-stat observer at an O_CREAT seccomp stop; X3(d/e)'s
not-dumpable and execute-only targets (start nothing under T by TracerPid);
X4's four failed walks and both judges' unknown cases; X5's closed/pipe
descriptor calls and close-on-exec descriptor exec. No existing assertion
is removed. The cases use private stand-ins, no fixture plant.

Development direct probes first found a readlink EINVAL caused by the
URI's directory slash. After its repair, X1(b)/X2(c) each finish with their
expected target exit and end row, X1(a) finishes with exit 0, X4/X5 finish
with exit 0, and X3(d/e) stop with EACCES and fd-owner=0. The initial attempt
to use /usr/bin/time started no probe (that program is absent); all recorded
measurements use bash time. Records/logs are in j10-X/probes.

Exact forced I6 module measurement: installDist, then gateTest --rerun and
test --rerun, with a new private store and ACHATES_CACHE_BELOW unset. PASS:
382 fast + 16 gate-tagged tests, zero failures/errors/skips. Install W2.327 s;
forced run W161.305 s; whole-container CPU envelope 236.840 s (daemons
included). This is a measurement, not R2's repair. Logs, timing, CPU samples
and the two changed classes' XML are in j10-X/module.

Standalone self-test PASS, W17.165/U42.653/S2.324 s, private store. Its full
stdout/stderr and CPU samples are in j10-X/self-test. The forced module
measurement also runs the self-test alone. The required final base T,
T1/V2/O1 and self-test under T follow on the committed component tree,
before R2, J3/S10/post-R2 plants and items 15–19/ordered acceptance.

Component foreground T0 PASS: W4.9 s, judged CPU 5.9/240 s,
Q4/f1.00. Its full table is retained in component-t0.log and docs/runs/M5.md;
its reused Gradle row is not a CLI module measurement. Normal hook follows.

## Base T and X2(c)'s stand-in repair

The first clean-tree final base T on `890b908a` completes. Gradle exits 0;
T exits 1 as required before R2. All 49 delegated copies verify; there are
3,706 red-store rows and 166 red-checkout rows (164 bin/ exec probes and
2 Kotlin working-directory probes), zero red-T-own/red-other. The models
agree. W175.370/U224.927/S27.477 s, whole-container CPU 252.812 s. The record
has its end row and 288,444 lines. Full records, model/log, copies, result,
timing and CPU samples are in j10-X/final-base. Original scratch is retained
at /var/tmp/m5-f2-x-T.EkM1UHlY/base/T.p5qb26F8.

J2's separate pre-plant baseline in that populated private store fails in
X2(c), before any T1 plant. Its trace completes and its copies verify, but
the fast test finds zero marker rows instead of one. W153.795 s, raw
container CPU 223.254 s; Gradle exit 1, T exit 2. The copied seccomp record
ends at the monitor's open of /proc/self/task/78280/stat and has no marker
open. The monitor can run while the tracer still holds the opening thread
at Thread.start's clone event: state t alone was too early. Evidence,
including the failure XML and copy 78262.tsv, is in j10-X/preplant-base-failed.
No plant, R2 byte or looser assertion is chosen.

The stand-in now arms the monitor after Thread.start returns and the
monitor's preopened stat descriptor is ready. It checks that arm before
pread, so it cannot use a stat snapshot obtained before the arm. The next
traced call of the opening thread is its marker open. This repairs the
named X2(c) case; its complete-record, one-row and result/name assertions
are unchanged. The native walk also reads each component, including dot
and dot-dot, before updating its current directory, as X4 requires.

Forced I6 repair measurements, each installDist then gateTest --rerun and
 test --rerun, private store, no lower environment:

| tree | install wall s | forced wall s | whole-container CPU s | result |
|---|---:|---:|---:|---|
| first arm, before the pread-order clarification | 0.402 | 155.047 | 224.446 | PASS 382 fast + 16 gate |
| final arm/pread order | 0.411 | 157.443 | 224.067 | PASS 382 fast + 16 gate |
| final component walk and arm | 0.393 | 161.105 | 236.245 | PASS 382 fast + 16 gate |

All have zero failures/errors/skips. Their complete logs and timing/CPU
samples, plus final native-case XML, are in j10-X/repair. The last is the
measurement of the repaired component tree. A new final base T follows
its commit, before T1/V2/O1 and R2. The successful base on `890b908a` stays
an earlier measurement, not the repaired tree's final base.

Repaired standalone self-test PASS, W18.071/U43.609/S2.401 s; full output
and CPU samples in j10-X/repair/self-final.*. Repair foreground T0 PASS,
its full table kept with the repair evidence and in docs/runs/M5.md. No
host-load wait or bypass. The ordinary hook follows on all these files.

## Mandatory stop: repaired final base T still fails X2(c)

The final clean-tree T on `a16fc137` uses its existing private store, no
lower environment. W153.438/U193.341/S25.896 s, raw container CPU 219.396 s.
Gradle exits 1; T exits 2 on its forced-command-exit check. The 292,797-line
trace has its end row (root 158305, exit 1); all 49 delegated copies verify.
Both models agree. Its only red classes are J8's: 5,040 store rows, 164
bin/ exec probes and two Kotlin working-directory probes; no T-own/other.

The fast suite has 382 cases, one failure: X2(c), `seccomp,137`, expects
one marker row and finds zero. Gate-tagged tests pass. The target's copy
178879.tsv ends with its end row, exit 137. Its opening tid is 178897,
monitor tid 178914; the last named operation is the monitor's open of
/proc/self/task/178897/stat. There is no marker row. The archive retains
that full copy, full owner/model/result, all other copies, failure XML,
last rows, timings and CPU samples. Original scratch is retained at
/var/tmp/m5-f2-x-T.EkM1UHlY/repaired-base/T.UOaWYi03.

The earlier clone-stop explanation was an inference from the release
order, not a proven stop event. The arm repair did not resolve this run.
The existing record has completed calls, not the sequence of stop kinds,
so it cannot establish whether the monitor killed at an earlier stop or
the tracer lost an entered marker call. The
[ptrace manual](https://man7.org/linux/man-pages/man2/ptrace.2.html)
distinguishes signal, event and syscall stops by wait status/siginfo;
syscall-info's ENTRY and SECCOMP are separate ops. These are possible
classes to inspect, not a diagnosis of this run.

The requested question under STATUS's Needs a human is how X2(c)'s stat
`t` observation establishes *its O_CREAT seccomp stop*, and the disposition
of a different stop or an entered call absent from the record. No new
preopened proc/syscall selector, owner handshake, unread-syscall-entry
recovery, guessed row or changed assertion is chosen. The required line
still does not run as specified, so the user's stop rule applies. No
retry follows this stop. No T1/V2/O1 transient plant was installed (the
prepared T1 file stays in private scratch, never in the worktree).

R2, its literal/cases, J3/S10/post-R2 plants, item 14 completion, items
15–19, K(d), the overlay passes, every ordered acceptance/gate/route
comparison and the review request remain pending. R2/W/form (1) stay
approved. Nothing moves to Done; no gate is run out of order. The final
foreground T0 and ordinary hook follow on the full recorded checkpoint;
neither is claimed as a CLI module measurement or as an under-T pass.

Final stopped-checkpoint foreground T0 PASS; its whole printed table is in
repaired-base-stopped/checkpoint-t0.log and docs/runs/M5.md. Its memoized
Gradle row is not a module measurement. All evidence digests are checked;
the normal hook follows with no source hidden, changed selection or bypass.
