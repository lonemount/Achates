# M6-S1-f2: F4 and F5 repairs for round 3

Builder, 2026-10-20, lane S2, cores 16–19, four CPUs. Starting head
`533ca8a25`; no gate on this lane. This explicit builder continuation
resolves the earlier builder-trusted role blocker. No review set changes.

## F4: require the supervisor's limit verdict

The prepared patch was read against round 2's F4 and applied as written.
The legacy renderer check keeps both existing conditions (nonzero exit,
no `legacy-render-complete`) and requires the supervisor's own
`total FAILED, wall-clock limit` line. The independent 17-second case limit
cannot supply that line. Removing the supervisor's timer must now turn
this check red rather than pass through a killed renderer.

## F5: force the sampler's observation before completion

The prepared patch's second edit was also applied as written. The four
`st_burn` sets perform their unchanged calibrated work and then wait for
their pool's `probe.log` or `probe.fail` to become nonempty, with a
20-second nonzero-failure deadline. `bg_begin` records the set's start
before launching its sampler; `probe_reading` publishes its line after
its reading completes. Publication therefore precedes the set's end,
forcing the required overlap without a finite sleep. A missing publication
fails at the deadline. Calibration, caps, factors and all eight assertions
remain unchanged. The fake probe's `sleep 0.05` stays byte-for-byte, so the
reviewer's held-reading match needs no port. `st_burn_after` explicitly
reads after the set and does not need an overlapping reading.

The original census in `m6-s1-f2.md` now identifies required sampler overlap
as Xi1, rather than calling it only a measurement. This implements
`plan/M6-tasks.md`, M6-S1-f2; Xi1–Xi3 in `plan/M5-tasks.md`'s eighteenth
note; PLAN section 10.3 item 8 and section 11.6; `docs/testing.md` section 7.

## O4 and O5

F2's case limits and F5's handshake do not cover the reads tier's inherited
stdin. As explicitly authorized, its `rt` helper now gives `run_tier` and
its children stdin from `/dev/null`. The planted `more` command and every
assertion remain unchanged. Validation gives the full self-test a FIFO
opened read/write by its parent: stdin stays an open pipe throughout, yet
the reads checks return. This adds no timer.

O5 remains an observation: the table case's 17-second limit still starts
before the JVM, while its L + G assertion starts at the supervisor's T_0.
Neither limit, assertion nor start point changes.

## Validation

All commands run sequentially in the foreground. Logs and timing files
are in `m6-s1-f2-round3-data/builder/` beside this note. Lane-S checks are
acceptance checks, not records judged against lane-T review-set caps.
The gate and final acceptance remain for lane T before round 3.

Three complete `bash scripts/gate.sh --self-test` executions used the open
FIFO stdin described above. Each ran all 347 top-level assertions: 345 pass,
two fail. The only failures in each are `the probe JVM flags stay equal
under a one-CPU mask` and `the caller CPU mask cannot raise Q`: their
unchanged `taskset -c 0` cannot run on this lane's cpuset 16–19. Every repaired
case and every reads-tier assertion passes in all three runs. Exit 1 is
retained, not represented as green acceptance; lane T includes CPU 0.

| Full self-test | Wall seconds | User seconds | System seconds | Result |
|---|---:|---:|---:|---|
| 1 | 97.102 | 68.235 | 13.497 | 345 pass, two lane-mask failures |
| 2 | 96.488 | 67.466 | 13.086 | same |
| 3 | 96.013 | 67.752 | 13.089 | same |

Unchanged `review/M6-S1-f2/run.sh --deep`, alone: **exit 1, 19/20 checks
pass**, W82.796/U66.246/S7.674 seconds. The gate portion passes all eight
checks, including F1/F3's held orders and F5's four first readings held for
their full two-second bounds. All six plants turn their named checks red;
the F4 legacy control passes and its removed-supervisor-limit plant is red
at 19 reported seconds, before the reviewer's outer 120-second bound.

The only failure is the unchanged `bg-two` deep control: its elapsed
assertion requires under 2.8 seconds and reports 3 seconds. The deep runner
starts its controls and plants side by side; the set alone still runs them
concurrently on S2's four slow cores. Its other five controls pass. The
full self-test's identical background-pair assertion passes in all three
sequential runs above. Host load before the review run: 3.77/5.49/5.33;
before the next command: 2.91/4.83/5.11. This remains a red Xi3 limit, not a
pass or grounds to change a comparison, mask, review set or limit. The set
and control are not retried. Lane-T acceptance is outstanding.

Unchanged `review/M6-flake2-f1/run.sh`, alone: **exit 0, all nine checks
pass**, W15.014/U20.123/S3.321 seconds. Four pins, the eight-run premise,
worker plant, control and both supervisor plants are unchanged and pass.

Conformance module acceptance, forced:
`./gradlew -q -Pachates.t0=true :frontend:conformance:test --rerun`:
**exit 0**, 209 tests, zero failures/errors/skips. Wrapper
W113.656/U1.334/S0.178 seconds; user/system times exclude the reused Gradle
daemon. XML totals are retained in `conformance-summary.txt`.

Required foreground root command after the STATUS edit, before the repair
commit: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
**exit 0**, W1.131/U1.019/S0.090 seconds. No native-trace stop occurred.
Explicit `make t0`: **PASS**, total ok, W11.8/180 seconds, C15.0,
f1.68, judged8.9/240 CPU seconds, Q4/1. Shell syntax and `git diff --check`
pass. The ordinary commit hook must pass as well. No test is hidden or
changed for a hook run; no gate, push or merge occurs on this lane.

Repair committed as **`d952cd049`**, `Role: builder`. Its ordinary hook's
T0 also passes: W10.9/180 seconds, C13.5, f1.68, judged8.0/240 CPU seconds,
Q4/1. The following records commit requests round 3 with that repair hash,
retains all earlier rounds and explicitly leaves lane-T acceptance/gate
outstanding. Round 3 is the last before `rejected (three rounds)`.
STATUS keeps the person's exact handoff wording under Tasks in progress.

After the final STATUS edit, the required foreground root command passes
again, exit 0, W0.775/U0.984/S0.089 seconds (`root-request.*`); no native-trace
stop. Explicit records-commit `make t0` passes: W10.5/180 seconds, C13.1,
f1.72, judged7.6/240 CPU seconds, Q4/1 (`t0-request.log`). The normal hook
still decides the records commit. No gate was run on S2.
