# M5-T1-f2 — acceptance continuation interrupted

Builder-trusted, 2026-10-09, on `8476224f` (round 1 approved with no finding; implementation `6e86250b`; base `e48f4c31`). No implementation, fixture, golden, comparison, budget or count changed in this session.

## The one deep invocation

The person's continuation explicitly authorized one `AFFECTED=1 make deep` after the reviewer pinned the six CF2 stops and cleared M4-T2b's host-caused cap reading. The session claimed the continuation in `STATUS.md` and invoked it exactly once. Resources read before it: `cpu.max = 400000 100000` (4 CPUs), `cpu.weight = 532`, `memory.max = 10737418240` (10 GiB); host 1-minute load 7.75. No resource limit was changed.

Start: 2026-10-09 10:00:18 UTC. Last log write: 10:10:08 UTC. Log: `/tmp/m5-t1-f2-acceptance-xzwdE1/deep.log`; PID file: `deep.pid` in that directory, PID 223. The command shell was:

```sh
task_run_dir=$(mktemp -d /tmp/m5-t1-f2-acceptance-XXXXXX)
nohup bash -c 'AFFECTED=1 make deep; task_deep_rc=$?; printf "%s\n" "$task_deep_rc" > "$1"; exit "$task_deep_rc"' _ "$task_run_dir/deep.exit" > "$task_run_dir/deep.log" 2>&1 < /dev/null &
task_deep_pid=$!
printf '%s\n' "$task_deep_pid" > "$task_run_dir/deep.pid"
timeout 590 tail -f --pid="$task_deep_pid" /dev/null
```

The session stayed active and polled the foreground command about every 50 seconds. The first `tail` timeout returned 124. Ending that command shell also ended its process group in the Codex command runner: `nohup` did not protect its job from that cleanup. The immediately following `timeout 590 tail -f --pid=223 /dev/null` returned 0; all of PIDs 223/225/226/227 were gone, and `deep.exit` had not been written. The log ended with:

```text
AFFECTED=1: deep checks limited to what changed since main.
== gradle deepTest (affected since main)
WARNING: Using incubator modules: jdk.incubator.vector
make: *** wait: No child processes.  Stop.
make: *** Waiting for unfinished jobs....
make: *** wait: No child processes.  Stop.
```

**Stopping point and owner:** the builder-trusted session's command-launch/wait lifecycle, not a reviewer fixture or a semantic failure. The affected deep tests were interrupted with no result. There is no tier verdict, exit marker or final printed tier table. Acceptance is incomplete, so the task stays under "Tasks in progress". No second deep invocation, targeted recovery run, standalone `make gate` or merge was attempted. The earlier gate records remain in `m5-t1-f2-reader.md` and the review. T0 is still required for the documentation commit.

## Completed checks

Every step completed before the interruption was ok. The gate portion returned without setting `FAILED`: `step` in `scripts/gate.sh` starts the affected deep tests only when it is still zero. All completed background slots have exit 0, and the log reports no `OVER CAP` or `OVER BUDGET`.

- `review/M4-T1c`: 126 ok, 0 FAIL, 0 OPEN, including the six CF2 stops.
- `review/M4-T2b`: 200 expectations agree, zero judge or plant failures; **35.6 CPU s**, below its unchanged 60 s cap.
- `review/M5-T1-f2`: all 62 probe checks, summary pin and both CLI checks pass; **12.4 CPU s**.
- Fixture goldens: all 1,664 IR documents/manifests and 8,320 Lean modules unchanged. Determinism: 1,664 IR documents, 1,664 manifests and 8,232 package files identical in two runs for all 1,077 fixture sources.
- Quick conformance: 91 operations, zero failures. Quick differential: 11,414 methods in 1,164 units, all pass, 2,346,688 rows, zero mismatches/errors, 11,414 memoized comparisons.
- Evidence: 1,664 files equal, 10,773 methods pass, zero pending/failures, 8,843 differential results read.
- JDK model closure, generated builds, coverage, licenses and quick near-miss passed. The affected deep tests, deep conformance/differential and the 50-program near-miss suite have no passing result from this run. Generator at scale was not run.

## Recovered partial table

This is a transcription of completed-step results, **not** a final table emitted by the tier. Background wall and CPU columns come from its surviving `.done` (exit code and microseconds) and `.cpu` (milliseconds) records in `/tmp/tmp.iu1nSzGfI1`, truncated to tenths exactly as the gate formats them. A memoized result is identified by the log. Sequential-step timings and the content-hash row lived only in the interrupted shell's `ROWS` array and cannot be recovered; unavailable is not zero. Review factor/judged/throttle columns are omitted rather than fabricated. The log's transition to deep tests confirms that each completed review passed its cap.

| Step | Result | Wall s | CPU s |
|---|---|---:|---:|
| install the achates command | ok | unavailable | unavailable |
| achates fixtures lint | ok | unavailable | unavailable |
| achates fixtures build | ok | unavailable | unavailable |
| achates fixtures list | ok | unavailable | unavailable |
| no forbidden keyword in AchatesExec | ok | unavailable | unavailable |
| mutation runner self-test | ok | unavailable | unavailable |
| make check-promise | ok | unavailable | unavailable |
| lake build AchatesExec AchatesProof conformance | ok | 0.2 | 0.0 |
| golden IR and Lean of the fixtures | ok | 8.2 | 8.8 |
| JDK model closure (35 roots) | ok | 29.8 | 32.5 |
| make check-roles | ok | 0.9 | 0.3 |
| review fixtures: M0-T3b | ok (memoized) | 0.0 | — |
| review fixtures: M0-T4 | ok (memoized) | 0.0 | — |
| review fixtures: M0-T5 | ok (memoized) | 0.0 | — |
| review fixtures: M0-T6 | ok (memoized) | 0.0 | — |
| review fixtures: M1-S1 | ok | 121.0 | 31.2 |
| review fixtures: M1-S2 | ok (memoized) | 0.0 | — |
| review fixtures: M1-T1a | ok (memoized) | 0.0 | — |
| review fixtures: M1-T1d | ok (memoized) | 0.0 | — |
| review fixtures: M1-T2 | ok (memoized) | 0.0 | — |
| review fixtures: M1-T3 | ok (memoized) | 0.0 | — |
| review fixtures: M1-T6 | ok (memoized) | 0.0 | — |
| review fixtures: M2-S1 | ok | 17.7 | 17.8 |
| review fixtures: M2-T1a | ok (memoized) | 0.0 | — |
| review fixtures: M2-T1c | ok (memoized) | 0.0 | — |
| review fixtures: M2-T1d | ok (memoized) | 0.0 | — |
| review fixtures: M2-T1e | ok (memoized) | 0.0 | — |
| review fixtures: M2-T2a | ok (memoized) | 0.0 | — |
| review fixtures: M2-T2b | ok (memoized) | 0.0 | — |
| review fixtures: M2-T3a | ok (memoized) | 0.0 | — |
| review fixtures: M2-T3b | ok (memoized) | 0.0 | — |
| review fixtures: M2-T6a | ok | 50.3 | 26.1 |
| review fixtures: M3-D2spike | ok | 93.2 | 40.0 |
| review fixtures: M3-R2 | ok (memoized) | 0.0 | — |
| review fixtures: M3-S1 | ok | 25.2 | 20.2 |
| review fixtures: M3-T11 | ok (memoized) | 0.0 | — |
| review fixtures: M3-T12 | ok | 147.2 | 31.0 |
| review fixtures: M3-T13a | ok (memoized) | 0.0 | — |
| review fixtures: M3-T16b | ok (memoized) | 0.0 | — |
| review fixtures: M3-T18 | ok | 0.2 | 0.1 |
| review fixtures: M3-T1a | ok (memoized) | 0.0 | — |
| review fixtures: M3-T1c | ok | 27.7 | 26.4 |
| review fixtures: M3-T3a | ok (memoized) | 0.0 | — |
| review fixtures: M3-T3b | ok | 60.7 | 38.4 |
| review fixtures: M3-T3c | ok | 80.8 | 34.7 |
| review fixtures: M3-T4a | ok (memoized) | 0.0 | — |
| review fixtures: M3-T6 | ok | 40.6 | 24.8 |
| review fixtures: M4-F2 | ok (memoized) | 0.0 | — |
| review fixtures: M4-F4 | ok | 24.6 | 11.9 |
| review fixtures: M4 | ok (memoized) | 0.0 | — |
| review fixtures: M4-T15a | ok (memoized) | 0.0 | — |
| review fixtures: M4-T15b | ok (memoized) | 0.0 | — |
| review fixtures: M4-T16b | ok (memoized) | 0.0 | — |
| review fixtures: M4-T16c | ok (memoized) | 0.0 | — |
| review fixtures: M4-T16d | ok (memoized) | 0.0 | — |
| review fixtures: M4-T1a | ok (memoized) | 0.0 | — |
| review fixtures: M4-T1c | ok | 13.1 | 6.1 |
| review fixtures: M4-T1d | ok (memoized) | 0.0 | — |
| review fixtures: M4-T1e | ok (memoized) | 0.0 | — |
| review fixtures: M4-T2a | ok (memoized) | 0.0 | — |
| review fixtures: M4-T2b | ok | 70.1 | 35.6 |
| review fixtures: M4-T3a | ok | 68.8 | 25.8 |
| review fixtures: M4-T3b | ok (memoized) | 0.0 | — |
| review fixtures: M4-T4a | ok (memoized) | 0.0 | — |
| review fixtures: M4-T4b | ok (memoized) | 0.0 | — |
| review fixtures: M4-T6 | ok (memoized) | 0.0 | — |
| review fixtures: M4-T8e | ok (memoized) | 0.0 | — |
| review fixtures: M5-diffmemo | ok (memoized) | 0.0 | — |
| review fixtures: M5-t0warm | ok | 20.9 | 4.6 |
| review fixtures: M5-T1-f2 | ok | 22.3 | 12.4 |
| review fixtures: M5-T2d | ok (memoized) | 0.0 | — |
| build of generated code | ok | 69.8 | 91.0 |
| conformance --profile quick | ok | 7.2 | 7.6 |
| determinism check (extract, lean twice, cmp) | ok | 181.3 | 229.7 |
| near-miss quick (11 programs, all compilers) | ok | 8.1 | 11.2 |
| diff --profile quick, fixtures + generated | ok | 144.3 | 152.6 |
| evidence --all | ok | 83.5 | 112.8 |
| coverage rule (achates coverage) | ok | 4.3 | 4.4 |
| licenses of the public fixtures (achates licenses check) | ok | 6.1 | 5.4 |
| gradle deepTest (affected since main) | interrupted; no result | unavailable | unavailable |
| conformance --profile deep --affected | not started | — | — |
| diff --profile deep --affected | not started | — | — |
| generator at scale | not reached; not this task's run | — | — |
| review fixtures, left-out paths and --deep | not reached; AFFECTED skips this | — | — |
| near-miss suite (50 programs, fresh seed) | not started | — | — |
| mutation / corpora / proof regression | not reached; milestone skips apply | — | — |
| total | interrupted; acceptance incomplete | approximately 590 | unavailable |

## Continuation

Round 1's approval at `8476224f` stands; the review request's first line is `status: requested` as the person's handoff instruction requires, with the approved round retained below it. This session adds acceptance records only. Triage can transcribe this table to `docs/runs/M5.md`, which is outside builder-trusted's allowlist.

The remaining work is affected module deep tests, affected deep conformance/differential, the 50-program near-miss suite, and the requested standalone gate before marking Done. A future session must follow the one-run rule: continue the missing stages, or obtain the person's explicit authorization for another whole-tier invocation. Do not describe this interrupted invocation as green acceptance.

For an authorized future long invocation, keep the enclosing command shell alive across **all** 590-second waits. For example, after starting its `nohup` job, keep a foreground loop in the same shell, then wait for the job's result:

```sh
while kill -0 "$task_deep_pid" 2>/dev/null; do
  task_wait_rc=0
  timeout 590 tail -f --pid="$task_deep_pid" /dev/null || task_wait_rc=$?
  if [ "$task_wait_rc" != 0 ] && [ "$task_wait_rc" != 124 ]; then
    exit "$task_wait_rc"
  fi
done
wait "$task_deep_pid"
```

This prevents an intermediate tail timeout from ending the owning command session. No governance script was changed to work around the interruption.

## Documentation commit validation

Explicit `make t0` passed in **12.0/60 s**, every step ok; no changed file affects a differential result. Staged role-path check and `git diff --check` passed. The pre-commit hook still runs its own T0 and must pass.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.3     54.0      0.4
achates fixtures lint                        ok                  1.1     53.6      0.8
achates fixtures build (--affected)          ok                  0.9     52.5      1.0
achates fixtures list                        ok                  1.3     51.5      1.1
golden IR and Lean of the fixtures (--affected) ok                  1.1     50.1      1.0
lake build AchatesExec                       ok                  0.3     57.2      0.0
achates diff --affected --profile smoke      ok                  0.6     48.9      0.6
total                                        ok                 12.0     60.0
```
