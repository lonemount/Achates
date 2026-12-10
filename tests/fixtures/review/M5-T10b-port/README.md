# Review set M5-T10b-port — the CLI's world in a `cli loaded` run (F5, after the port's merge gate)

The task: `plan/M5-tasks.md` on branch `M5-T7d`, section M5-T10b (R3, R6), and the port of the branch to main (the merge
`0f305126` of main `36309747`). The verdict is `docs/reviews/M5-T10b.md`, "The port to main, the merge gate". This set is
review/M5-T10b's sixth finding kept apart from that set, which is at about 45 CPU s alone against the 60 s cap.

`run.sh [<repo root>]` fails on any failure. It reads `scripts/` and `bin/achates` of the root and the CLI's install (`cli`),
and plants everything else in a scratch repository of its own. About 9 CPU s alone, 6 to 9 s of wall, at host load 3 to 9.
Needs bash 5, git, java and javac (the pinned JDK 21).

## The property

R6: "the pass is a pass of the cut world, which differs from the whole install only by absent entries". The moved sets' shims say
the same of their own JVMs: "adds JAVA_OPTS' -Xlog:class+load option and no other". So a `cli loaded` run gives the CLI the
world that a `cli` run gives it, apart from absent entries, and the CLI answers as it does outside the reducer.

Since the port, main's constant extraction is in the merged tree (`docs/ir-spec.md` L38.4, "Measurements before first constant
use"; `frontend/lift` `ConstantExtraction.requireMeasurements`). Before the first constant read, it checks every JVM input
argument against a closed list, `getInputArguments()`, which also holds JAVA_TOOL_OPTIONS and the expanded options files. Any
other argument makes every constant-reading method a tool failure. `reads_loaded_once` adds
`-Xlog:class+load=info:file=<out>/logs/classes-%p.log:uptime,level,tags:filecount=0` to the JAVA_OPTS of every run. The CLI's
JVM (`bin/achates`) gets it from there, and a set's own JVMs get it through their shims. The argument is not on the list.

## F5 — `run.sh`: in a `cli loaded` world the CLI refuses every constant read

**The planted repository.** It holds:
- the root's `scripts/` and `bin/achates`;
- a copy of the root's install;
- a build file `frontend/<m>/build.gradle.kts` for each `<m>-0.1.0.jar` of the install, so those jars count as project jars
  and are cut as in the gate;
- one set, CONST (`cli loaded`).

CONST compiles `p.K`, whose `f()` reads two frozen statics:

```java
package p;
public final class K {
    static final int N;
    static final int[] T = {4, 5, 6};
    static { N = 7; }
    public static int f() { return N + T[1]; }
}
```

It then runs `bin/achates extract --compiler=javac --entry='p.K#f()I'` and prints the exit code and the document's `constants`.

**What must hold.** The output must be these two pinned lines in three places: the set on its own (the control), the whole world
of the gate's `reads_loaded_once`, and the world cut by that run's trace. That trace must also hold
`lift-0.1.0.jar achates/lift/ConstantExtraction.class`.

```
extract exit 0
"constants":[{"class":"p.K","name":"N","type":"I","value":"7"},{"class":"p.K","name":"T","type":"[I","root":0,"arrays":[{"id":0,"type":"[I","elements":["4","5","6"]}]}]}
```

**On the branch** (`f213f9b3`, the merge with main `9720ae93`), the control passes, and the whole world and the cut world print
the following and exit 2:

```
extract exit 2
achates extract: p.K#f()I: constant extraction refuses this JVM input argument: -Xlog:class+load=info:file=…
```

R6 cannot see this, because both of its worlds carry the argument. The same happens to review/M4-T6. Its `achates evidence`
stops with `2 error(s) before any run`, on the `ir-extract-failed` of `probe.StaticShapes#helper()V`. That is the merge gate's
"141 of 141 expected lines are missing". It happens in its whole world and in its cut, and the set passes plain.

**Power, on scratch roots** (`build/rv10bg/power/` of the review session):

| root | result |
|---|---|
| the guard also admits the reducer's exact form, `-Xlog:class\+load=info:file=[^:]+:uptime,level,tags:filecount=0` (the install's lift jar with that line) | all ok |
| the reducer adds no `-Xlog` to JAVA_OPTS | FAIL: the whole run's trace has no entry (the CLI's classes are not traced) |

A repair passes when the CLI's JVM is traced and nothing the trace needs is an input argument off the closed list. Two ways are
the guard's list, which is spec text (L38.4), or a trace the JVM does not take as an argument.

## Check 2 — F5's repair: L38.4's trace form through the real CLI (`tools/form.sh`; reviewer, 2026-10-11)

The verdict is `docs/reviews/M5-T10b.md`, "F5's repair, the reviewer's round". The repair admits one form into L38.4's closed list,
exactly `-Xlog:class+load=info:file=` P `:uptime,level,tags:filecount=0` (P: `/`, then ASCII letters, digits, `.`, `_`, `-`, `/` or
`%p`; `ConstantExtraction.permitted`). The check runs the root's `bin/achates extract --compiler=javac` on `p.K#f()I` (two frozen
statics, so constant extraction checks the JVM's input arguments) with the gate's JAVA_OPTS plus one argument:

- the control (nothing more): exit 0, both constants, nothing on stderr;
- the exact form with P under `mktemp -d`: exit 0, and stdout, stderr and the document equal the control's byte for byte; its log
  names `achates.lift.ConstantExtraction`;
- six near-misses of the plan's list, one of each kind, which the JVM starts with: level `debug`, tag set `class+unload`,
  `-verbose:class`, output `stdout`, a relative P, `%t` in P. Each must exit 2 with the one line `achates extract: p.K#f()I: constant
  extraction refuses this JVM input argument: <the argument>` (the JVM's own class-loading lines aside);
- `--deep` (`run.sh --deep`): the other fourteen (`class+load*`, `all`, no level, a second selection, `-Xlog:disable`,
  `-Xlog:async`, `stderr`, decorator `time`, `filecount=1`, `filesize`, no output options, `,` `=` and a blank in P), and the two
  that JDK 21's HotSpot refuses before the CLI runs, each named by the JVM: `class+load+cause` (no tag `cause` in 21) and `stdout`
  with `filecount`.

Power (scratch roots under `build/rv10bh/power/`, the install copied and its lift jar patched with `jar uf`): with `main`'s
`ConstantExtraction` (the list before the repair) the exact form is refused, 1 FAIL; with a `permitted` that admits every `-Xlog:`
argument, 19 near-misses pass, 19 FAIL. Cost: the set 14.0 CPU s alone (W 25.5, load 44), `--deep` 20.1; `--prove-reads
M5-T10b-port` passes.

## M5-T1-f1, the merge of main (2026-10-11)

The verdict is `docs/reviews/M5-T1-f1.md`, "The merge of main after M5-T10b". On M5-T1-f1, the JVM's arguments are checked by G0's
measurement (L12, `JvmVerifier`), which every link that G6 does not decide reads, and which D4 reads too. Two things change for check 2:

- **The near-miss line.** The text fixes what the stop says only as the reading method's id (L12, L38.4) and the argument it names
  (decision "M5-T1-f1, the tool JVM's arguments", item 1); the words between are the tool's. `refused` checks exit 2, no document,
  and one line beginning `achates extract: <id>: ` and ending `: <the argument>`. It no longer checks D4's words ("constant
  extraction refuses this JVM input argument"), which G0 does not print: they failed all six near-misses on the merge `a89622b6`,
  each still refused with the argument named.
- **A link alone** (decision "M5-T10b, F5", items 3 and 5). `p.L#h(Lp/M;)I` is a `getfield` of the class-path class `p.M` (L32's
  link), with no constant. It must be lifted on its own and under the exact form, with the same stdout, stderr and document, and
  under `-verbose:class` it must be the tool's, with the id and the argument named. On `main` before the merge, only constant
  extraction checked the arguments, so a near-miss left a link lifted.

Power (scratch roots under the worktree's `build/rv1f1-merge/power/`, the install copied and its lift jar patched with `jar uf`):
- `constants-only` puts the argument check back in constant extraction alone, in D4's words. It fails exactly
  "-verbose:class, a link alone".
- `old-list` is `permitted` without the trace form. It fails the two exact-form checks, the constant's and the link's.

Cost on the merge: the set 15.8 CPU s alone (W 19, load 6), `--deep` 22.5; `--prove-reads M5-T10b-port` passes.

## M12-T2d, the launcher sets `extract`'s environment (2026-11-12)

Since M12-T2d `bin/achates` starts `extract` in an environment built from nothing (`LANG=C.UTF-8`, `TZ=UTC`, `JAVA_HOME` and no
other), so `JAVA_OPTS` no longer reaches that JVM: neither the reducer's trace argument (check 1) nor a near-miss (check 2). Every
other command still starts through the install's start script (`frontend/cli/build/install/achates/bin/achates`), which reads
`JAVA_OPTS` as before. So each plant of this set now has two legs, and no comparison of the sections above is dropped:

- **The JVM leg**, on the install's start script: every comparison that the sections above make "through `bin/achates`" with an
  argument in `JAVA_OPTS`, unchanged (the exact form and its log, the 6 and, with `--deep`, 22 near-misses, the link alone).
- **The launcher leg**, on the root's `bin/achates` with the same arguments in `JAVA_OPTS`: exit 0, stdout, stderr and the
  document equal the control's byte for byte, and no log file is written under the scratch directory. Three runs: the exact form
  alone; the link's exact form with `-verbose:class`; every near-miss of the run in one `JAVA_OPTS` (the variable is one route).
  The controls are `bin/achates`'s; the start script's own control must equal them.
- **Check 1.** CONST extracts `p.K#f()I` on both routes and prints each route's two lines (a blank line between). The control, the
  whole world and the cut world must print them; the whole run's trace must hold `ConstantExtraction` (the start script's JVM is
  traced), and the whole run must leave exactly one class-loading log, that JVM's: `bin/achates`'s JVM took nothing of the
  reducer's. In the cut world the launcher's `extract` runs from the cut jars, on the classes that the start script's run traced.

What this means for a `cli loaded` set: a JVM that `bin/achates extract` starts is no longer traced, so a set whose only run of
`extract` is through `bin/achates` cannot pass in a world cut by its own trace. The eight such sets declare `cli` again
(`M1-T1d`, `M2-S1`, `M4-F4`, `M4-T2a`, `M5-F4`, `M5-T1-f2`, `M5-T2a`, `M6-T1a`; each `reads` says so).

Power: against `main`'s `bin/achates` of before M12-T2d (a scratch root with that file, the branch's install and `scripts/`),
`run.sh --deep` fails the one-log check of check 1 (2 logs) and the three launcher legs of check 2 (a log written; the link's
`-verbose:class` refused; the JVM's own refusal of `class+load+cause`), and passes the other 32.

Cost on the branch: the set 21.6 CPU s alone (W 15.8, load 6), 20 checks; `--deep` 26.9 (W 20.3), 36 checks;
`--prove-reads M5-T10b-port` passes.
