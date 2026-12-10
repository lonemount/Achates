# M5-T2a: isolated M3-T4a cap reading and review handoff

Builder-trusted, 2026-10-09, branch `M5-T2a`, continuing from `ab652ce2`.
The person's continuation instruction applies decision "M3-S4" item 5
to the single gate recorded in `m5-t2a-text.md`. No second gate ran.

## The isolated run

One foreground `bash tests/fixtures/review/M3-T4a/run.sh .` ran from the
repository root, 2026-10-09T07:57:03Z to 2026-10-09T08:01:56Z. No other
test suite ran in this session during it. The host was busy: `/proc/loadavg`
read `19.38 9.75 8.27` before and `20.91 18.22 12.56` after; an intermediate
reading was `20.52 17.87 12.29`. The container's `cpu.max` was
`200000 100000`, a two-core quota.

The wrapper sourced `scripts/gate.sh` for its unchanged helpers and
called `short_jvm`, matching the gate's short-JVM options. The set adds its
own `-XX:ActiveProcessorCount=1` as usual. The exact inherited `JAVA_OPTS`
was `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`.
The script was invoked once without `--deep` and without changing any
fixture, option in the set, input count, cap or budget.

CPU was measured exactly by the gate's `cpu_record`: in a subshell, run
the foreground command, save its exit code, then read the child-process
line of Bash `times` and sum user and system CPU in milliseconds. Wall
time used `now_us`; the before/after readings and delta used
`throttle_read` and `throttle_col` on `/sys/fs/cgroup/cpu.stat`.
Sourcing the helpers starts no tier or probe. The raw measurement is
retained at `/tmp/m5-t2a-m3-t4a.KZ0pLz` in this session; the committed
readings below are the durable record.

| Reading | Result |
|---|---|
| Exit | 0; every functional check passed |
| Child CPU | 48,574 ms = **48.574 s**, gate display 48.5 s |
| CPU cap | 60 s; **under cap** without normalization |
| Wall | 293,400,224 µs = 293.400224 s, gate display 293.4 s |
| `nr_throttled`, before → after | 0 → 0 |
| `throttled_usec`, before → after | 0 → 0 |
| Gate-format throttle delta | `0/0ms` |
| `nr_periods`, before → after | 377 → 2,630 |
| Cgroup `usage_usec`, before → after | 2,286,065 → 51,560,600 |
| Cgroup `user_usec`, before → after | 1,360,219 → 47,709,703 |
| Cgroup `system_usec`, before → after | 925,846 → 3,850,897 |

The cgroup totals cover the whole container; the cap comparison uses the
set's child CPU above, as the gate does.

All nine groups passed: 1,664 Lean packages compared block by block;
400 one-method, 200 three-method and 120 nine-method random documents;
30 generated programs with 174 methods; the old-emitter and join-point
power checks; all fuel/sealed-definition text pins; all 1,664 packages
compared in full with the planted golden seen; 23 object documents;
and the three mixed-cycle documents, with all 25 plants seen by each
reader. The final line was `M3-T4a review: all checks pass`.

## Classification and completion

The prior gate row was `OVER CAP`: 61.9 judged CPU s / 60, factor 1.00,
186.5 s wall, throttle delta `1740/228082ms`. This isolated run is below
the same cap, and the gate's throttle count rose. Decision "M3-S4" item 5
therefore classifies the gate's cap reading as **host contention**.
There is no finding against the set and no change to its checks or cap.
The prior gate stays **red**, including its 604.3/600 s total and cancelled
steps; this reading does not turn it into a passing or budget-only gate.
The operator's merge gate must run every step and be green.

At the person's instruction, the completed M5-T2a text moves to
"Done this milestone" and requests its text review in
`docs/reviews/M5-T2a.md`, first line `status: requested`, range
`main...M5-T2a`. That request includes the original full gate table and
this reading, and preserves the reviewer's two step-0 rounds.
M5-T2d's redesigned renderer review/merge remains a separate prerequisite.
No main merge or runtime/pipeline/fixture change was made here.

The text implements PLAN §3, §6, §7 and §8, D2/D7 and the M5 task-2 plan:
IR 7.2/10d, ownership 5.2 and naming's JDK models/template sections.
The authoritative text and its 29-row/34-operation audit, the redesigned
listing's commit/digest, R2-N1–R2-N7 mapping and 41 passing step-0 checks
are in `m5-t2a-text.md`. Its earlier stop is superseded by this completion.

The builder-trusted allowlist excludes `docs/runs/`; triage should copy
the original T1 gate table and this reading to `docs/runs/M5.md`.

## Final T0 and commit verification

Foreground `make t0` passed, exit 0, **7.3/60 s**, on the completion and
review records. Gradle's unchanged inputs reused their content-keyed pass;
fixture build/goldens selected no affected files, and the smoke differential
reported nothing affected since HEAD. The runtime build passed. No test
selection or file was changed for this run. `git diff --check` passed.
The commit hook independently runs unchanged T0 again on the final staged
records; no hook is bypassed.

| T0 step | Result | Seconds |
|---|---|---:|
| Content hash | ok | 1.7 |
| Gradle test (excluding deep, gate) | ok (memoized) | 0.0 |
| Install CLI | ok | 0.2 |
| Fixture lint | ok | 0.5 |
| Fixture build (affected) | ok | 0.7 |
| Fixture list | ok | 0.8 |
| Golden IR and Lean (affected) | ok | 0.6 |
| Lake build AchatesExec | ok | 0.1 |
| Smoke differential (affected) | ok | 0.4 |
| Total | ok | 7.3/60 |
