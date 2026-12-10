# M5-mutdeep-f2: procfs names and process state (builder, 2026-10-14)

Continues 98576e3e under the twelfth note to the fourth amendment and
decision “M5-mutdeep-f2, step 1, another task's /proc entries”. Earlier
Θ/R2/J3/S10 and post-R2 records remain records; no stopped T is rerun.

Π1 checks the tracer's /proc reference once: directory, inode 1 and
statfs type 0x9fa0. Each Y1 link reading compares the followed object's
device with that reference. For an object on that procfs, an absolute
kernel name beginning /proc/ (with its final ` (deleted)` removed) is
used without the racy second stat. The existing walk remains, and a
successful row retains the object's own type. Every other link keeps
Y1's comparison, including foreign roots and namespaces.

Π2 assigns `process` to named paths at or beneath another task's
/proc/<n>, comparing its decimal number with the caller's tid and X3's
Tgid. Endpoint and unnamed literals retain their types. The wire format
is trace/6, read by TraceRecord including its delegation comparisons.
Π3's one statement is TraceRecord.processState: a refused process row,
or /proc/<n>/stat or /proc/<n>/task/<m>/stat, is state. TestReads applies
N1-process/red-process after N2-handle and before place rules. TraceKinds
maps state to system and every other process entry to an unconditional
red process kind, even if its table declares process.

The eight named cases are in NativeTraceProbe and MutationNativeTraceTest:
(p1) a child's stat live, held/reopened after reap and refused by name;
(p2) a thread's two stat routes, held/reopened after its end; (p3) openat
beneath a reaped child's held directory; (p4) task directory listings
live and after reap; (p5) root, cwd, file/pipe/proc descriptors and exe,
with held descriptors reopened after reap; (p6) environ, cmdline, mem,
a descriptor holding another child's environ and the refused held reopen;
(p7) the reference guard and caller-number rules; (p8) both judges for
refusals, stat, task stat, environ, directory, listing and O_PATH.
The red-process cases p3, p4 and p6 run alone by TracerPid, as prescribed.
Children use readiness lines; the thread uses latches. Every new start
names its directory. The case compiler names absolute class/source/output
paths; no existing assertion, fixture, hashed nest or M changes.

Direct standalone probes (not module measurements): all eight exit 0,
complete trace/6 records. The 28 printed rows of p1–p6 compare exactly
against the recorded calls, flags, results, paths, names and types:
3/4/2/3/11/5 respectively. P7 and P8 print pass. Whole streams, compressed
records and comparison output are retained in j10-Pi/probes. The kernel
returns ESRCH for openat beneath the reaped directory and held environ
reopen, and ENOENT for the reaped task listing, as the architect's API
probe measured. No new API interpretation or unapproved case is added.

The separate component commit follows foreground T0 and the normal hook.
Next forced I6, standalone self-test, then the new Z1–Z4 series on that
commit: base, T1, Π's plant, T2–T8 and W1, followed by item 14 completion,
items 15–19 and ordered acceptance. No gate, acceptance or Done claimed.

Component foreground T0 PASS W120.3/C188.4/S240, Q4/f1.00. All steps
finished and judged CPU is within share; no load wait or rerun. Full
printed output is in component/t0.log and docs/runs/M5.md. This tier
check is not a reported I6 module measurement. The normal hook uses the
container's own ACHATES_CACHE unchanged.

Before planting T1, the Π2 implementation was read again against its
"not a literal, and not beneath one" clause. Testing only endpoint and
unnamed types misses a literal whose object lookup is absent or unknown
(Y3/X4). Walk now retains that distinction explicitly; record assigns
process only to a named walk. No new case or existing assertion changed.
The first I6/self/base measurements on 6e8026fa pass and remain records,
not the final series. The component commit is amended with this Π2
correction after foreground T0 and the hook; I6/self and a new series
follow on the corrected commit. No planted run or failed comparison was
rerun, and no comparison changed.

Correction foreground T0 PASS W115.5/C180.5/S240, Q4/f1.00; the whole
printed output is retained as component/literal-t0.log and in M5.md.
Initial measurements: I6 428 fast + 16 gate-tagged, zero failures/errors/
skips, install 2.246 s + forced 149.225 s; self-test PASS 16.273 s;
base T PASS 160.816 s, zero red, models equal, complete record with end
row and all retained copies verified. Their full evidence is retained
as initial-module, initial-self and initial-base (including that version
of NativeTrace for the initial commit's provenance). These are records
before the literal distinction correction, not the final series.

## Final measurements on 582a41c3 and the stop at T2

Forced I6 PASS: 428 fast + 16 gate-tagged, zero failures/errors/skips,
installDist then gateTest --rerun and test --rerun, --console=plain on
both commands. Fresh empty /var/tmp/m5-f2-pi-final-module/store, no lower
layer; R2's test stores are private and emptied with their work directory.
Install 0.392 s, forced tests 149.909 s; bash child user/system 0.780/
0.082 s for the latter (daemon excluded), container CPU envelope
227.907497 s for the whole invocation. Standalone self-test PASS with
another fresh empty store, no lower layer, ACHATES_NO_REBUILD=1:
W16.282 s, user/system 41.263/2.206 s, envelope 43.523552 s.
Whole streams, counts, timings, cgroup samples and XML retained in
j10-Pi/module and self. These are measurements, not ordered acceptance.

Final series /var/tmp/m5-f2-pi-final-T.yCYsxyje, on one commit,
582a41c3, with no commit between runs. Each T gets the same store path,
new and empty, with no lower layer. Each start and end listing is
header-only; R2's private in-process stores are scratch. End listings
are made before inspection, each old store renamed aside and retained.
T's scratches and their full originals remain outside the checkout.
Only curated logs, compressed complete traces, XML and retained-copy
archives are committed, with their SHA-256s; no plant source is committed.

| run | Gradle / T | fast / gate tests | wall s | bash user / system s | container CPU envelope s | Z4 |
|---|---|---|---:|---|---:|---|
| base | 0 / 0 | 428 / 16 | 162.761 | 214.653 / 24.778 | 239.999046 | zero red |
| T1 | 0 / 1 | 429 / 16 | 163.568 | 216.493 / 25.019 | 242.551797 | 0 removed, 1 added, 1 expected; PASS |
| Π | 0 / 1 | 429 / 16 | 168.745 | 221.819 / 25.672 | 247.885925 | 0 removed, 3 added, 3 expected; PASS |
| T2 | 0 / 1 | 429 / 16 | 166.525 | 222.232 / 24.721 | 247.211039 | 0 removed, 6 added, 6 expected; STOP |

Every test passes with no failure/error/skip. Every trace has its end
row, exit 0; all 62 retained copies verify in each T; both Gradle models
agree. The self-test passes under T in every run. CPU envelopes include
the session's small read-only commands, not isolated JVM costs. No row
beneath T's own scratch is red in the base. P1, P2 and P5's cases pass
under T; P3, P4 and P6 return under their TracerPid guards as specified.

T1's expected line is its own JUnit stdout: the absolute checkout path
from J8 (c)'s walk, one read of docs/testing.md. Its added set row is
exactly red-checkout/openat/0/opened at that path. Plant restored, status
empty, comparison exit 0. No earlier T1 or its stop was rerun.

Π's plant compiles its helper with absolute class/source/output paths,
one new empty class/source directory, and sources named absolute. Both
starts name their directories: helper scratch; /bin/sleep the checkout's
root from the walk. It prints the child's number and all opened
file descriptors. It holds the child's stat, reads docs/testing.md
through cwd and docs/decisions.md through root, reads environ, kills
and reaps the child, and reopens its held stat. The three expected
rows come from its printout, never from T's trace: two red-checkout
opens of the files and one red-process open of /proc/<child>/environ.
All three are exact. Its stat opens and the held reopen are N1-process.
Plant restored, status empty, comparison exit 0.

T2 starts /usr/bin/git rev-parse HEAD in the checkout's root, printing
its pid 183975 and the expected red-git class. The process exits 0;
all eleven raw red rows of T are from that printed pid. The expectation
is process<TAB>183975<TAB>red-git, extracted from JUnit stdout. The
built process expectation assigns that class to every selected red
row of the process. The exact comparison on these records is:

    Z4: base=0 plant=6 removed=0 added=6 expected=6
    UNEXPECTED red-checkout openat 0 opened file:///home/wenye/projects/codetrans/achates/wt/M5-mutdeep-f2/.git
    MISSING red-git openat 0 opened file:///home/wenye/projects/codetrans/achates/wt/M5-mutdeep-f2/.git

This checkout's .git is a regular file containing a gitdir pointer to
/home/wenye/projects/codetrans/achates/.git/worktrees/M5-mutdeep-f2
(read-only stat and first-line reading after the run). TestReads' checkout
rule precedes its git rule, so that one raw open is red-checkout. The
ten other raw rows, five distinct set rows, open the common repository's
config, worktree commondir/HEAD, branch ref and packed-refs: red-git.
The process expectation accepts one fixed class per pid, rejecting a
second directive for it. It cannot express these two place classes.
T2's approved table says git is red, without naming a uniform class.

Z4 requires a stop, never a rerun or a row dropped. The source is
restored and status empty before recording. No path expectation from
the trace, generic-red form, second class, class coalescing, classifier
change or comparison relaxation is made. The exact procedure/repair
request is under Needs a human in STATUS.md. Prepared T3–T8/W1 sources
remain only in /var/tmp/m5-f2-pi-plants, never installed or run. No
item 14 completion, items 15–19, acceptance/K(d)/overlay pass/gate/route
comparison/review request or Done. Π's implementation and passing
base/T1/Π records stand; the previous Θ/R2/J3/S10 records stand too.

Read-only post-run verification of Π's two native stat opens uses the
child's number from its printout: the initial held stat and its reopen
both name /proc/161310/stat, type process, with processState true
(N1-process). Exact rows retained in series/Pi/stat-state.tsv. No new
case or T run. Checkpoint foreground T0 PASS W4.6/C5.3/S240, Q4/f1.00;
complete printed output in checkpoint-t0.log and docs/runs/M5.md. This
is the restored tree's tier check, not a reported CLI module measurement.
Artifact digests checked before the ordinary hook; no store, budget,
share, limit or input count changed. Task remains in progress; no push.
