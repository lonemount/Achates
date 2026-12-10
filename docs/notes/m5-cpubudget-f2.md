# M5-cpubudget-f2: the supervisor's adopted processes (F6 of M5-T10b's review)

Architect, 2026-10-11, on branch `M5-cpubudget-f2` from `main` at `921bac58`. The evidence of decision "M5-cpubudget-f2". The
finding is F6 of `docs/reviews/M5-T10b.md` ("F5's repair, the reviewer's round"); its program is
`tests/fixtures/review/M5-cpubudget/tools/orphans.sh`. Line numbers below are of `main` at `921bac58`.

## 1. What the reviewer measured (cited, not rerun)

- `orphans.sh 1500 M5-cpubudget` (the real supervisor, gate.sh's prelude, a step that leaves 1,500 short-lived orphans, then
  gate.sh's own timed stage): after the stage, 1,503 zombies whose parent is the supervisor. The supervisor's own CPU (utime and
  stime of its `stat`) grew 26.5 s over the stage's 54 s; with `orphans.sh 0`, 0.8 s.
- review/M5-cpubudget's old form read 89.7 CPU s there (OVER CAP), 87.1 in M5-T10b's step-2 gate, 46.9 alone, 107.0 beside 2,000
  zombies held outside its tree. Its new gate form: 21.2 with no orphans, 32.2 to 37.2 after 1,500.
- "The gate's own shell" (`accounting_rows`, `gate.sh:129-138`: C minus the step rows minus the daemon row; display only): 830.5
  CPU s in M5-T10b's step-2 gate; 90.6 to 202.3 in earlier gates; 545.2 and 275.0 in M5-T10b's two merge gates (the brief's
  figures).

## 2. Readings in this session (foreground, short; two cores, 1-minute load 7 to 11)

**Zombies hold pids.** A process forked 300 children that exit at once and are not waited for:

| reading | value |
|---|---|
| `pids.current` before | 15 |
| `pids.current` with the 300 zombies | 315 |
| zombies in the PID namespace then | 300 |
| `pids.current` after the parent ended (PID 1 reaps them) | 15 |
| `pids.max` of the container | 38,224 |
| `/proc/sys/kernel/threads-max` | 254,832 (15 % of it is 38,224.8: systemd's default task limit) |
| `/proc/sys/kernel/pid_max` | 4,194,304 |

So each unreaped zombie holds one of the container's 38,224 tasks, as each thread of a JVM does. When they are used up, every
`fork` and every new thread fails.

**A zombie's CPU is in the cgroup before its reap; the reap adds none.** A process forked 20 children that each ran a busy loop
for 0.1 s of wall and exited; it waited until `/proc/<pid>/stat` showed each in state `Z`, read `usage_usec`, reaped all 20 with
`waitpid`, read `usage_usec` again:

| reading | value |
|---|---|
| the children's CPU, from the parent's `times` after the reaps (cutime + cstime) | 0.160 s |
| `usage_usec`, from before the forks to "all are zombies" | +0.172 s |
| `usage_usec` across the 20 reaps | +0.000 s |

The kernel charges a task's CPU to its cgroup as it runs. A zombie runs no more, and its reap moves no CPU into or out of the
cgroup. The script is in section 5.

**The kernel lists a process's direct children.** `/proc/<pid>/task/<tid>/children` exists in this container's kernel (6.14).

## 3. The supervisor's walks of /proc (`scripts/GateSupervisor.java` at `921bac58`)

The JDK's `ProcessHandle.children()` and `descendants()` (Linux) open `/proc`, read the `stat` of every process of the PID
namespace for its parent and start time, and keep the matches. So each call costs one read per process of the namespace, whatever
its parent: live, a zombie of the supervisor, or a zombie of anyone.

| walk | lines | when | reads per pass |
|---|---|---|---|
| `daemonSample` | 65-75 | every 200 ms (374-380), not while cleaning | `SELF.children()` (a scan of the namespace); each child's `stat`; the `cmdline` of each child not yet known as a daemon (57), so of every zombie child on every pass |
| `stepSample`, `processCpu` | 38-47, 222-244 | every 200 ms | the `records` file (grows with the tier's step events, not its processes); for each started step with no result, one `descendants()` scan of the namespace and the `stat` of each process of the step's tree |
| `descendants()` | 98-119 | every 20 ms while cleaning: at the tier's cleanup request (`processes_end`), at the end, at the limit; each episode at most G = 15 s | `SELF.descendants()` (a scan); each descendant's `stat` and the daemon reading; a zombie's task list; `waitpid(pid, WNOHANG)` for an adopted zombie with one task, not the tier |
| `Table` | 193-217 | once at the end, once at the limit | `processCpu` for each started step not reported |
| the loop | 369-413 | every 20 ms | `child.isAlive()`; `exists(cleanup)`; the tier's `stat` once it asks for cleanup |

Only `descendants()` reaps. So between the tier's start and its cleanup request, every process that a step orphans and that then
ends stays a zombie of the supervisor, and each pass of the first two walks reads it two to three times plus once per live step.

**Other walkers of the namespace in the tiers** (each pays per zombie too): `BatchProcess.java:193` (the conformance batch's end),
`RunCatalog.java:2702` and `MutateCommand.java:100` (the mutation runner's), and review/M5-cpubudget's supervisor copies
(50 passes a second in their cleanup).

**What reads CPU, and from where.**
- C, the judged total: `usage_usec` of the cgroup at T_0 and at E, minus P (B1; `span_start`, `gate-budget.sh:72-98`).
- A step's `cpu`: its own waited-for CPU, bash `times` (`cpu_record`, `gate-budget.sh:59-68`).
- A live step's CPU at the limit: the sum over its live tree (`processCpu`).
- The daemon row: `DAEMON_TICKS`, the largest reading of each daemon by pid and start time (`daemonReading`, 51-64), from
  `daemonSample` while it lives and from `descendants()` before its reap.
- "The gate's own shell": the rest of C. It holds the supervisor's own CPU, the orphans' CPU, the tier's bash and the CPU of a
  daemon that is not the supervisor's child.

## 4. F6 and C1's step 2 (an estimate)

- **The supervisor's slope.** 26.5 CPU s over 54 s at about 1,500 zombies, with the timed stage's steps sampled: about 0.33 ms of
  CPU per second per zombie. Its 200 ms sample fills one core at about 3,000 zombies.
- **The rate of orphans.** About 1,500 in a gate of about 1,150 s (the reviewer's reading from the container CPU of check 6's
  tiers). Step 2's rate is not measured; at the gate's rate:
  - one core of the supervisor's from about half an hour in, to the end of the run;
  - 38,224 tasks, less the live processes' threads, reached after about 7 hours (the generator step alone took 7 h 45 min at
    M4-genrun2).
- **The affected deep runs since M5-cpubudget** (four cores):

| record | W s | C s | the gate's own shell | daemon row |
|---|---:|---:|---:|---:|
| `docs/notes/m5-t1c-shared-deep.md` | 6,534.4 | 9,987.5 | 4,667.2 | 0.0 |
| `docs/notes/m5-t1d-affected-deep.md` | 5,680.5 | 11,023.7 | 4,568.7 | 5.5 |
| `docs/notes/m5-t2c-final-deep.md` | 3,595.8 | 9,694.6 | 5,945.0 | 0.0 |

  The rest row also holds a Gradle daemon's `deepTest` work when that daemon is not the supervisor's child (the step rows of
  `gradle deepTest` read 3.9 to 4.6 CPU s for 2,072 to 3,090 s of wall). So the records do not say how much of the row is F6.

## 5. The script of section 2's second reading

```perl
use strict; use POSIX ":sys_wait_h"; use Time::HiRes qw(time sleep);
sub usage { open(my $f,"<","/sys/fs/cgroup/cpu.stat") or die; while(<$f>){ return $1 if /^usage_usec (\d+)/ } }
my $n=20; my $a=usage(); my @kids;
for (1..$n) { my $p=fork; die unless defined $p; if(!$p){ my $e=time+0.1; my $x=0; while(time<$e){$x++} POSIX::_exit(0) } push @kids,$p }
for my $k (@kids) { while (1) { open(my $s,"<","/proc/$k/stat") or last; my $l=<$s>; $l=~s/^.*\) //; last if $l=~/^Z/; sleep 0.01 } }
my $b=usage();
my $reaped=0; for my $k (@kids) { $reaped++ if waitpid($k,0)==$k }
my $c=usage(); my @t=times;
printf "children %d, reaped %d\nusage before fork -> all zombies: %.3f s\nusage across the reaps: %.3f s\nreaped children's CPU (cutime+cstime): %.3f s\n", $n, $reaped, ($b-$a)/1e6, ($c-$b)/1e6, $t[2]+$t[3];
```

Output: `children 20, reaped 20`, `0.172 s`, `0.000 s`, `0.160 s`. The first reading was a one-line `perl -e` that forked 300
children that `exit 0`, slept 1 s, read `pids.current` and counted state `Z` in `/proc/*/stat`.
