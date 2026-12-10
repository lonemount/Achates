# M5-mutdeep-f2: the received exit stop and its group's exec

Builder, 2026-10-15, continuing `2a67c6a4`. Implements the twenty-second
note and its amendment of 2026-10-15 in `plan/M5-tasks.md`, Ю1–Ю4 and Ю6.
No judge, record format, key, catalog, fixture, trusted component or build
file changes. Ψ4 is untouched. The architect's Python probes were read,
not executed; the implementation and its drivers use Java 21.

`NativeTrace` keeps Tgid from the first received stop, after the initial
strict SETOPTIONS, so a termination's pending row uses the cached group.
It records an exec obligation for the group at its traced entry and
clears it at the made exec or its refusing syscall exit. An unread exit
adds a wait when the group's exec is pending; an unmade exec, a lost
stop or a pending entry at a received unread exit stops with the pid,
command and `exit stop not held`. No register value is read after ESRCH.
The existing X2/U4 completion of a made exec clears the same obligation.
Every other errno stays strict. Initial SETOPTIONS still uses the strict
request. The non-acknowledging owner takes the same ESRCH rule at its
resumes and GETEVENTMSG and adds an unknown task at its first report.
Finally, cleanup resumes each known task after the kills and before
reaping, with the resume results unread (Ю6).

`MutationExitStopTest` compiles its own stand-ins from the declared
`mutation/` inputs and creates a private copy of NativeTrace by exactly
the two Ю7 substitutions, each asserted to match once. Only those two
waits call `NativeTraceProbe.HeldReports.next`; the body and all requests
and resumes remain the source's bytes. The copy is never committed.
The helper implements `c`, `d` and `r` and names any other answer, EOF,
invalid hold/release or wait result of a kept pid as the copy's own stop.
All held cases start nothing beneath another tracer, by TracerPid.
Every compile has explicit absolute class/source/output paths; every
process start names its private working directory (Θ1/Θ2).

All thirteen cases are **module tests on stand-ins**, by the third note's
item 6, rather than self-test or real-tree K(d) cases. Kinds by row:

| case | kind and expected outcome |
|---|---|
| ю1 | HELD: received lone exit ended by exit_group; marker once, end 3 |
| ю2 | HELD: same exit ended by outside kill; marker once, end 137 |
| ю3 | HELD: unreceived exit under the unchanged head tracer, SIGSTOP/SIGCONT; marker once, end 3 |
| ю4 | HELD: keep T's exit, pass E's exec entry, at wait E observe T Z, release; marker once, exec, end 0 |
| ю5 | REFUSED: pending FIFO open at the ended received exit, named stop, no open row |
| ю6 | REFUSED: pending exec killed with T's exit unreceived, named unmade exec |
| ю7 | REFUSED: T blocked in read, ended received exit, named unmade exec |
| ю8 | HELD: ended O_CREAT entry, marker absent, its row once at -38, end 137 |
| ю9 | HELD: ended O_CREAT syscall exit, its descriptor row once, end 137 |
| ю10 | HELD: ended clone report, child released, complete end 137 |
| ю11 | HELD: leader env execs true, ended exec report; exec row and new command, end 137 |
| ю12 | REFUSED: first report ended, strict SETOPTIONS errno 3, no end row |
| ю14 | REFUSED: non-leader exec's ended report, X2's named stop; tracer ends |

Each report is identified by task and status, with the syscall number,
O_CREAT flag or comm where required. While a report is held, each waited
event is one the amendment names as needing no report handled. No sleep,
timer or attempt count orders a passing observation. Twenty-second
bounds fail; they never pass a stalled case or retry it. The stand-in
prepares pointers, downcalls and thread bodies before reporting readiness.
The driver reports a copy's own stop separately from a product stop.

The first forced I6 development attempt retains one failure: the new
driver's finish used its general pump's two liveness readings. The tracer
could finish between them; ю7 produced its expected unmade-exec stop,
then the driver misdiagnosed completion as premature. Twelve other new
cases and all existing tests passed. The unfinished completion wiring was
replaced with its own bounded wait before the component's validation;
no row assertion or expected outcome changed. Its full output, XML,
source diff and timing readings remain in `domain-data/yu-checkpoint/`.

The fresh full I6 measurement and standalone self-test pass, retained
under `m5-mutdeep-f2-domain-data/yu-validation/`. The former runs exactly
installDist then forced gateTest and test (487 fast, 17 gate-tagged;
zero failures, errors or skips). The native tests include all thirteen
rows. This is the component validation, not a new acceptance T/S series.
Ш restoration and the ordered acceptance remain next.
