# M5-mutdeep-f2: two notes' rules that decide one row (the sixteenth note's evidence)

Architect, 2026-10-14, on `90b309c8` (the builder's stop before Ψ's component commit; its record
`docs/notes/m5-mutdeep-f2-psi-stop.md` and `docs/notes/m5-mutdeep-f2-domain-data/psi/`). The answer is the
sixteenth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, two
notes' rules that decide one row").

## What was read

- The fifteenth note's Ψ1 to Ψ3 and its probe (`docs/notes/m5-mutdeep-f2-fdrace/probe.py`, whose `PATCH` is the
  prototype its measurement ran, `psi1-prototype.diff`).
- The builder's attempt (`attempt.patch.gz`, its `NativeTrace.java` hunks): its `established` adds three
  conditions the prototype did not have: the entry walk's type not `unnamed`; a literal of type `unnamed` refused;
  and the walk of the descriptor's string (`canonical` at the exit) must reach the object, its `ENOENT` read as
  "gone".
- The head's `NativeTrace.record`, `link` and `canonical` (`mutation/NativeTrace.java`): `record` reads the
  descriptor's `stat` first, then `link` reads its `stat`, its `readlink` and, where Y1 compares, the string's
  `stat`; Π1's name is taken without a lookup; `canonical`'s early returns (a component `absent` or `unknown`)
  keep no final object.
- `MutationNativeTraceTest`'s (p1) to (p6) and (y1) to (y16) checks, and `NativeTraceProbe`'s stand-ins.
- The earlier notes' rules and cases, for the sweep (the sixteenth note lists what each gave).

## The probe

`probe.py` (this directory), run from the worktree's root; one scratch beneath `/var/tmp`, removed at its end; no
achates command, no Gradle. It compiles four copies of `mutation/` (`NativeDomain`, `NativeTrace`,
`NativeTraceProbe`, `TraceRecord`, `TraceKinds`, `TestReads`): the head; **p15**, the fifteenth note's prototype
(its probe's `PATCH`, imported); **attempt**, the builder's `NativeTrace.java` hunks applied with `git apply`
outside any repository; **r16**, the head with this note's reading (`r16-prototype.diff`, written by the probe; the
probe's own replacements, not the builder's code):

- `link` first, then `record`'s `stat` of the descriptor, so the string is read between two `stat`s;
- the call's when both `stat`s reach one object D and D is the call's object: on the tracer's procfs, D's Π1 name
  (walked) is the entry walk's path; elsewhere D is the entry walk's final object by `st_dev` and `st_ino`, or, when
  the walk kept none, the object at the walk's path read at the call's end;
- otherwise the call's own row: `unknown` when a `stat` or the `readlink` gives `ENOENT`, else `unnamed`; the
  entry walk's type `unnamed` makes it `unnamed`.

Part A runs the head's stand-ins under the head and r16 (and the five conflicting cases and (y14) under p15 and the
attempt) and checks each as `MutationNativeTraceTest` does; then (p2) five times more under the attempt and r16.
Part B runs the fifteenth note's `plant.py` (gone, another file, a pipe; 200 opens a run) three times each under
p15 and r16. Part C runs its six workloads with no plant under the head and r16. Part D runs two successful
`openat2` calls with a `resolve` (a Python stand-in) under the head and r16.

Committed run: `probe.out`, under `env -i`, 49.4 s. It ran four times before, while it was written (the counts below that name "runs" add those).

## What it shows (`probe.out`)

| reading | the head | p15 | the attempt | r16 |
|---|---|---|---|---|
| (p2): an ended thread's held entry, reopened | pass | pass | **fail**, `unknown` (5 of 6 in the committed run) | pass (6 of 6) |
| (y10) namespace; (y11) memfd; (y12) deleted file | pass | pass | **fail**: the entry walk's path, `/proc/<group>/…` | pass |
| (y13) `O_TMPFILE` | the literal `/proc/<pid>/fd/<r>` | the directory, `unnamed` | the directory | the directory, `unnamed` |
| (y14) `open("x")` created in a directory deeper than `PATH_MAX` | `/proc/<pid>/fd/<r>` | `/proc/<pid>/cwd/x` (not established) | `/proc/<pid>/cwd/x` | `/proc/<pid>/fd/<r>` |
| (p1), (p5), (p6), (y1), (y5), (y7) | pass | — | — | pass |
| plant, gone / file / pipe (B) | — | `unknown` / `unnamed`; no stop | — | `unknown` / `unnamed`; no stop; never a literal |
| workloads with no plant (C) | — | — | — | 0 rows not established |
| `openat2` `RESOLVE_BENEATH` `f` / `RESOLVE_IN_ROOT` `/f` (D) | the file / the file | — | — | the file / `/f`, `unnamed` |

- **(y14)** passes `MutationNativeTraceTest`'s check under every tracer: the check reads the prefix
  `/proc/<row pid>`, where the eighth note's table names `/proc/<pid>/fd/<result>`.
- **(y10) to (y12)** fail under the attempt only because the stand-in's opening thread is not its group's leader:
  the entry walk's path names the group (`/proc/self` is the group), the check the thread.
- **B, the literal row.** With `record`'s `stat` before `link` (p15, and r16 before its order moved, in the
  probe's first runs while it was written), a reuse between `link`'s `stat` and its `readlink` gives Y1's literal
  of the call's object, `/proc/<pid>/fd/<k>`, `unnamed`: 2 rows in 10 such pipe runs (2,000 opens) over the
  probe's runs, none in the committed run's three. With the order moved (r16), none in 12 pipe runs and 12 file
  runs.
- **The attempt's (p2)** is timing-dependent: the reopened entry is `unknown` exactly when the ended thread's task
  directory is gone at the exit read: 5 of 6 in the committed run, 17 of 20 over the probe's runs. r16 passes 21 of
  21; the head's row and r16's are the same in both outcomes.
- **C.** r16 establishes every successful descriptor row of `java -version`, `javac`, the bash workload (now also
  reading `/proc/mounts` and `/proc/net/dev`, links into `self`), `git status --porcelain` (about 4,375 rows), the
  `/dev/ptmx` open and the domain's helper. Row counts move by one or two between runs of the same workload (the
  JVM's own class loading), under the head as under r16.

## Not measured, and why

- A reuse of a number between the entry and the call's end whose new object takes the entry object's inode
  number (the note's Ψ1′): it needs a file system's inode reuse inside one call; no plant here.
- A deterministic plant of the reuse between `link`'s `stat` and its `readlink`: it needs a pause in the tracer
  (the reviewer's plant, as H3's). B's rates are records, not a pass.
- Gradle, `MutationNativeTraceTest` itself and T: not run (the brief; the builder's component commit runs them).
