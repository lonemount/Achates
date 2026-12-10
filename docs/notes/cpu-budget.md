# CPU budgets: implementation inspection (M5-cpubudget)

Builder, 2026-10-09, following revision 3 of `plan-change-3.md` section 2,
approved at `856c0e39`. Governance and PLAN wording remain the person's step.

## Sources and readings

The [kernel cgroup v2 documentation](https://docs.kernel.org/admin-guide/cgroup-v2.html)
defines `/proc/self/cgroup`'s `0::<path>` membership, `cpu.stat`'s cumulative
`usage_usec`, `cpu.max`'s quota/period and `max`, and
`cpuset.cpus.effective`'s granted CPUs. Bash reads these files directly. This
container exposes `0::/`, `cpu.max = 200000 100000`, and four effective CPUs.
Q is therefore 2 and t0's share is 120 CPU seconds. The implementation keeps Q
as a fraction, takes every visible ancestor's smaller quota, and rounds S down
only once. Its table names the source files and prints nonzero `cpu.max.burst`.
Invisible quotas above the cgroup namespace remain the design's assumption.

T_0 is captured before the sourced prelude. The CPU reading at E follows seed
publication and cleanup of all live supervisor descendants except the tier bash.
The cumulative reading includes a pre-existing daemon's work during the span,
even though cleanup does not end it. Each completed probe contributes at most
the cgroup CPU delta over that reading to P. Interrupted readings subtract nothing.
R_end runs only if final C exceeds S; its CPU falls after E and is not subtracted.
Boundary rest above 50 thousandths of a core forces that reading's factor to 1.

## Supervisor and orphan ownership

The [Linux subreaper manual](https://www.man7.org/linux/man-pages/man2/PR_SET_CHILD_SUBREAPER.2const.html)
states that an orphan moves to its nearest living subreaper ancestor. The flag
survives `execve`, but children do not inherit it across `fork`/`clone`.
`GateSupervisor.java` calls libc `prctl(36, 1, 0, 0, 0)` using
[Java 21's preview foreign linker](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/foreign/Linker.html).
The source launcher needs `--enable-preview --source 21` and
`--enable-native-access=ALL-UNNAMED`; no native build or Python is needed.

The process walk roots at `ProcessHandle.current()` in the supervisor, **not**
at the tier bash (R3-N1). Adopted zombies are reaped with `waitpid`;
Java's own process reaper owns the immediate tier child. Live descendants get
TERM, then KILL after five seconds. Repeated walks catch children orphaned
while cleanup runs. A pre-existing process is outside this fresh ancestry.
For normal cleanup the bash writes a request and stops itself with a builtin;
the supervisor acknowledges only after the other live descendants are gone,
then continues the bash. This avoids creating polling children during cleanup.
Sampler cancellation reads `/proc/<pid>/task/*/children` with bash builtins,
not `pgrep` from PATH. Inspection showed that this proc file lacks a trailing
newline: `read` assigns the children but returns 1, which must not erase the list.

The supervisor starts with an empty environment and fixed VM flags. Bash saves
the caller's exported environment/functions before launching it; a child bash
restores them for the steps. None of these values selects the supervisor's
limits or its programs. Source compilation happens before T_0. Limits are 180
and 1800 seconds, with five-second kill escalation and a fifteen-second bound
for cleanup/verdict. The test tier uses a separate two-second literal, never
an environment override of a production tier.

R3-N4: an uninterruptible kernel sleep can survive KILL. The supervisor reports
a strict wall-limit failure and exits after the grace period; it cannot promise
that a D-state process has disappeared. R3-N5: killing the supervisor itself
(for example by OOM) can suppress the total line. Neither limitation grants a pass.

## Probe and clock

The probe's programs have absolute paths and empty environments. Both JVMs use
one processor, 2 GiB and Serial GC; Lean uses `-j1 -M2048` (R3-N2).
The [JDK launcher reference](https://docs.oracle.com/en/java/javase/21/docs/specs/man/java.html)
describes `ActiveProcessorCount`, `MaxRAM`, `UseSerialGC` and `PrintFlagsFinal`.
The self-test compares final flags under the normal and one-CPU affinity views,
excluding the CDS base address, and checks the Lean path against `versions.toml`.
The probe hash includes its script, both input files, and the pinned JDK's release file.

Bash `times` records child CPU in its waiting shell. It is not evaluated inside
a command substitution, which would measure a fresh subshell. Its decimal parse
uses builtins; judgement programs never come from PATH. EPOCHREALTIME supplies
the clock; SECONDS is not read. Decimal-separator normalization applies only to
the clock parse (R3-N3); the steps retain their locale. An initial LC_ALL=C
implementation broke Gradle's restoration of `Sample$Wéird.class`, showing why
the tier must preserve the steps' character encoding.

The image's Dockerfile starts from Temurin 21, installs Ubuntu's `/usr/bin`
programs, puts elan on `/cache`, and runs as uid 1000. Inspection here:
`/usr/bin/bash`, `/usr/bin/env`, and `/opt/java/openjdk/bin/java` are root-owned,
mode 755. Lean's pinned executable is agent-owned, mode 755, on the shared
toolchain volume; edits there are edits of the checker, outside this rule's input.

## Calibration and session command limit

With fixed probe flags, the 15 successful CPU readings in order were:
1872, 1826, 1840, 1854, 1890, 1743, 1849, 1788, 1854, 1846, 1893,
1752, 1831, 1906, 1854 ms. The committed upper bound is **1906 ms**, hash
`b70e669c16374321`. Host load at each start, in the same order:
16.22, 15.88, 15.88, 15.88, 15.33, 15.33, 15.31, 15.31, 15.92,
15.92, 15.61, 15.61, 16.36, 16.36, 16.33.
The host was busy: this maximum is a conservative upper bound, not a claim
that the readings were taken on a quiet host. A larger baseline gives less
discount. A future quiet calibration uses the same highest-of-15 method;
neither the budgets nor the sample count changes.

The required foreground `/usr/bin/sleep 660` finished with exit 0, through
the tool's foreground session handle and waits of at most five seconds.
There was no ten-minute command cancellation. Long gates can be waited for
in short calls without ending the agent session.
