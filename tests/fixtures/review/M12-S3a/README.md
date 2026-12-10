# Review set M12-S3a

Filed by the reviewer in round 1 (2026-11-11) of `docs/reviews/M12-S3a.md`, checks 4 and 5 added in round 2 and check 6 in round 3 (the same day), against the branch `M12-S3a` (P1 to P5, P7 and
P8 of `docs/notes/m12-s3-test-review.md`). The property: every failure the tests caught before the branch is still
caught. `run.sh`'s header says each check; nothing here is a fixture to be judged (no `// achates-fixture` marker).

| file | what it is |
|---|---|
| `run.sh` | checks 1, 2, 4, 5 and 6 in the gate, check 3 with `--deep` |
| `reads` | what checks 1, 2, 4, 5 and 6 read (proved on a copy with `repairs/round1.patch` applied: `scripts/gate.sh --prove-reads M12-S3a`) |
| `tools/open-reading.sh` | F1: a stand-in tier (the self-test's form: `scripts/gate.sh` as a library, a fake probe, a calibrated burn) with one capped pool step that ends while a reading of the probe is open |
| `expected/open-reading.txt` | F1's pin: `OVER CAP` at factor 1.00, no memo entry, the tier fails |
| `tools/milestone.sh`, `tools/Ms.java` | F2: pairs of small trees that differ in `STATUS.md` alone; the tools' reading (`Milestone.current`, `Waiting.read`) against the key of the twelve tool steps (`tool_tree`) |
| `expected/milestone-tool.txt` | the tools' readings of the eleven pairs (the driver's pin; the key's column is judged by rule: a moved reading moves the key) |
| `tools/Limit7.java`, `expected/limit7.txt` | P7 (no finding): the limit mode's first run under the start limit the test's text gives it |
| `repairs/round1.patch` | the repairs of F1 and F2 as one patch of `scripts/gate.sh`, the text the verdict gives; with it this set passes, `gate.sh --self-test` is all ok (550 checks) and `M6-S1-f2`, `M5-T10a`, `M5-T10b`, `M5-cpubudget`, `M6-flake6`, `M6-S1-f4`, `C1-S2-f2` and `M1-T2` pass |
| `tools/stop-open.sh`, `expected/stop-open.txt` | F3 (round 2): check 1's tier, stopped as the supervisor stops it (TERM to the sampler, then to what it started, then to the tier's shell every 20 ms until it has ended) while the capped step has finished and reading 2 is open; the pin: the step unsettled, no memo entry |
| `tools/stop-open.sh <root> late`, `expected/stop-late.txt` | check 6 (round 3, no finding): the same stop with three polls of the tier's shell between the sampler's end and the first TERM to the shell, the state a handler that bash lost leaves; the pin is the same |
| `expected/milestone-round2.txt` | F4 (round 2): the readings of the five pairs of `tools/milestone.sh` named `r2-` (the tools' over a file with a NUL; the milestone as `M1-T2`'s `run.sh` reads it; the entries as `M3-D2spike`'s `run.sh` reads them); the key's column is judged by rule |
| `repairs/round2.patch` | the repairs of F3 and F4 as one patch of `scripts/gate.sh` on the branch at `5161fc412` (`git apply`): with it this set passes with `--deep`, `gate.sh --self-test` is all ok (550 checks), `--prove-reads M12-S3a` and `--prove-tool-key` pass, and `M6-S1-f2`, `M5-T10a`, `M5-T10b`, `M5-cpubudget`, `M6-flake6`, `M6-S1-f4`, `C1-S2-f2`, `M1-T2` and `M4-T3b` pass |

## Running the tools alone

```
bash tests/fixtures/review/M12-S3a/tools/open-reading.sh <root>
bash tests/fixtures/review/M12-S3a/tools/milestone.sh <root> <install lib dir> <scratch dir>
bash tests/fixtures/review/M12-S3a/tools/stop-open.sh <root> [late]
```

`<root>` needs only `scripts/` (and an empty `lean/`): `git archive main scripts versions.toml | tar -x -C <dir>` gives
`main`'s answer (`OVER CAP` at 1.00; every pair's key moved, the steps being keyed on the whole checkout there; at a stop
the step unsettled and no memo entry, `main` recording nothing in a stopped tier).

## Porting

- Check 1 forces its order by files (`r1`, `r2.open`, `a.exiting`, `close`, `b.go` in the tool's scratch) and judges no
  time. The second reading closes when the queue has returned or 3 s after the step's last command, so a repair that
  waits for the open reading inside the queue is not held by the driver. If the fake probe's interface changes
  (`probe_check`, `probe_quiet_ms`, `probe_cpu_ms`, `PROBE_PERIOD_S`), port the three functions; the row's columns are
  read by position (`verdict:` and `factor:` in the tool).
- Check 2's key is `tool_tree` where the root has it. If the tool steps get another key function, name it in
  `tools/milestone.sh`'s `key`. A new part of `STATUS.md` that a tool reads gets a pair here.
- Check 3 reads the limit from the test's line `long startupMillis=mode.equals("limit") ? <a> : <b>;`; if the test is
  rewritten, port the match (the check fails when it finds none).
- Checks 4 and 6 force the stop's order by files and `/proc`: the step's `.done`, then TERM to the sampler (the pid in the
  pool's `probe.spid`) and after it to what it had started, then, when the tier's shell has reaped it (`/proc/<pid>` gone) and,
  in check 6, has polled three more times (a wrapper of `bg_pause` appends a line to `polls` after each), TERM to the shell
  that runs `run_tier`, every 20 ms until it has ended or is a zombie (20 s, then KILL and the line `tier: not ended by TERM
  in 20 s`). One TERM is not enough: bash 5.2.21 loses a trap that falls into the expansion of a command substitution, and the
  shell goes on. A driver that reads the tool's output through a pipe waits for the stand-ins' orphans; send it to a file. The slot's path comes from `bg_slot_get` inside the stand-in tier. If the handler's name or the pool's files change
  (`probe.spid`, `<slot>.done`, `<slot>.settled`), port those reads. A repair that records the step at a stop only when no
  reading was open at its end also passes; one that records it from the readings in the log at the stop does not.
- Check 5's `set` and `entries` readers are copies of `M1-T2/run.sh`'s sed and `M3-D2spike/run.sh`'s awk; if those sets change
  how they read `STATUS.md`, copy the new text. The key's part is `review_milestone <dir>` for `set` (what a declaration's
  `status milestone` puts in the key) and `status_part` for `entries`.
