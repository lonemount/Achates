# M5-mutdeep-f2: a case whose pass requires a race to happen

Architect, 2026-10-15, on `b636add3`. Evidence for the eighteenth note of 2026-10-15 to the fourth amendment
(`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, a pass that requires a race to happen"). The builder's stop:
`docs/notes/m5-mutdeep-f2-psi-observation-stop.md` and `docs/notes/m5-mutdeep-f2-domain-data/accept-psi-stop/`.

## 1. What the stop shows

(ψ1) (`MutationNativeTraceTest.psi1AndPsi2ClosedOrReusedDescriptorsKeepTheCallsOwnRow`, `:52`–`:67`) requires
`changed > 0`: at least one of 200 marker opens typed `unknown`. That row exists only when the stand-in's second
thread closes the descriptor after the kernel installs it and before the tracer reads it at the call's end
(`NativeTraceProbe.descriptorRace`, `:43`). Nothing in the case orders those two.

| setting | `unknown` among the marker's opens | record |
|---|---|---|
| alone, the fifteenth note's probe (Python plant) | 191 of 200, twice | whole |
| alone, this probe's free runs (Part D) | 1 of 1 in each of 5 runs | whole |
| under T, the builder's T4 run | 0 of 200 | whole, zero red |

Every row the builder retained is right: the marker, `regular-file`, result 6. The failure is the requirement that
the race happen.

## 2. The held form (probe)

`raceclass/probe.py`, 19.0 s under `env -i`, scratch beneath `/var/tmp`, removed. It compiles the head's six
tracer sources and those at `b7479e50` (before Ψ: the strict lookup and no identity check). `raceclass/held.py`
opens a FIFO `O_WRONLY|O_CREAT`; its second thread closes the returned number, or `dup2`s another file or a pipe's
read end onto it, once `/proc/self/fd/<k>` names the FIFO. *Held* is H1's (c3) choreography: the driver waits until
the opening thread is in the open's body (state `S`, syscall line 257), stops the tracer (every task `T`), opens the
FIFO for reading, waits for the second thread's line, checks the opening thread at `t` in 257, continues the tracer.
No kill. Output: `raceclass/probe.out`.

| part | tracer, form | gone | file | pipe |
|---|---|---|---|---|
| A | head, held | `unknown` 5 of 5 | `unnamed` 5 of 5 | `unnamed` 5 of 5 |
| B | head, held, beneath an owner the driver holds | `unknown` 3 of 3, the delegated record the same row | | |
| C | `b7479e50`, held | stop 2 of 2 (`read=stat /proc/<n>/fd/6 errno=2`) | the other file, `regular-file`, 2 of 2 | `endpoint` 2 of 2 |
| D | head, free | `unknown` 5 of 5 | `unnamed` 5 of 5 | `unnamed` 5 of 5 |

In A to C every run has exactly one row of the FIFO, its result the number the stand-in predicted, its real path
the FIFO (A, B) and the record whole with exit 0 (A, B). At the act the opening thread was at `t` in 257 in every
held run. C is the fifteenth note's B1 and B2 at a forced order: what the reviewer's plants "the strict lookup
restored" and "Ψ1's identity removed" give, in every run.

## 3. The sweep's readings (`b636add3`)

Read for every wait, sleep, latch, timer, signal and kill in the section's cases and in `:frontend:cli`'s tests
(the forced run under T runs `:frontend:cli:test` and `:frontend:cli:gateTest`, `mutation/test-reads.sh:56`).

- `RunCatalog.byteWork` (`:4172`) polls its future every 100 ms. MC5's check at `:4451` gives it the work
  `Thread.sleep(1000)`, which ends on its own: the check passes only if a poll comes first. `blockedOpenChecks`
  (`:4614`) already gives a work that ends only when interrupted.
- `ExtractionMemoTest.parallelGivesTheResultsInTheOrderOfTheItems` (`:380`–`:400`): `most > 1` samples an overlap of
  items that sleep 0 to 2 ms. `Parallel.map` submits each item to a fixed pool (`Parallel.java`), so two items can
  be made to overlap by a handshake.
- `RunCommandTest`'s stand-in (`:40`) answers `13` with `sleep 30`, against `--timeout 300` and `100` (`:82`, `:96`).
  Its other lines are answered by `case` and `echo`, builtins; a restarted process has `--startup-timeout`
  (`RunCommand.java:51`, 10 s) before its first call.
- `MutationKeepOutcomesTest.p44ConformanceFailureIsKeptAndCrashAndLimitAreNotKept` (`:88`): the limit runner is
  `exec /bin/sleep 30`, against 2 s and 10 s.
- `KPlants` (`:13`–`:19`, `:64`): S's model runs `loop 10000000000` for M, against the model's per-call limit; the
  sleeping witness `Thread.sleep(30000)`, against `MonitorRun.TIMEOUT_MS` (20 s, `MonitorRun.java:17`). K5's
  records show S reaching its limit (12,020 ms in K5c); no record measures the loop's own length.
- Bounds on an event every order gives: `DiffUnitsModulesTest` 2 s (`:27`), `ConformanceCommandTest` 5 s (`:36`),
  `SnapshotFifoTest` 5 s (`:30`), `parallelOwnerChecks` 5 s twice (`RunCatalog.java:4735`, `:4760`),
  `blockedOpenChecks` 5 s (`:4642`), `MutationChangedPathsTest` 10 s (`:71`), `JdkClosureCommandTest` 15 s
  (`:37`), `RuntimeImportsTest` 5 min (`:32`), `MutationNativeTraceTest.run` and `MutationDomainTest` 60 s.
- Order-free or forced: (c1), (c3), H2 (held tracer); (c2), X1 (a) and (b), H5 (every order passes, the seventh
  note); (p1) to (p8) (`reap`; (p2)'s row the same in every outcome); (y1) to (y16), (ψ3), (ψ5), (φ1) to (φ5) (one
  thread, its own order); `KRuleCases`' writers (an unbounded latch; the pass holds whatever they write);
  `MutationHitsTest`'s latch (unbounded, ordered); `DomainProbe`'s victim (alive while it waits);
  `NativeTrace.delegate` (`:678`, waits while the owner lives); K0's two dates (arguments).
- Outside the section, by the same grep, not read: `frontend/conformance`'s `BatchProcessTest` (`:18`, `:79`) and
  `HarnessTest` (`:114`, `:165`); `scripts/gate.sh`'s self-test steps and `scripts/gate-budget-test.sh` and
  `scripts/gate-table-test.sh` (`sleep 30` against a budget or a limit).
