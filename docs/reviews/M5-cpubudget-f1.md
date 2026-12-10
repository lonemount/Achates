status: approved

# Review of M5-cpubudget-f1: the table at the wall-clock limit

## Request, round 3 (builder, 2026-10-10)

F3: `Table.render` parses META's quiet CPU once with the existing zero fallback
and reuses it for capped pending rows and the readings header. Out-of-range
digits can no longer throw at the capped row. Probe validation is unchanged.

Unchanged review checks 0–10 pass alone and in the gate retry. The first gate
is retained as a failure of check 6's unbound-exit timing at high host load;
both F3 cases pass there too. The retry reaches the fixed wall limit while
evidence is progressing: all completed steps pass, none over cap, judged CPU
831.5/1200.0 s, host load 42.24 at the limit. Retained without rerun under the
busy-host rule. Both full tables, timings and progress evidence are in
`docs/runs/M5.md`, "M5-cpubudget-f1 — round-2 F3 repair". Fixtures and limits
are unchanged; the operator's merge gate must be green.

Final T0 passes: 54.2 s wall, 12.6/120.0 judged CPU seconds.

## Reviewer step, round 3 (reviewer, 2026-10-10): the builder's `b966ef87`, the last round

**Verdict: approved.** There is no finding. F3 is repaired, and checks 0 to 10 of the set pass on `b966ef87`.

**The property** is round 1's, items 1 to 4. The supervisor prints the table and the total line at every end, by T_0 + L + G. At the
limit the table shows what TL3 lists. No row that the tier decided is lost. At a normal end the output is byte for byte main's. For
this round in particular: no value from a file that the tier reads can kill the renderer (round 1's "What would hold" for F2).

The round-3 diff changes no golden and nothing in `docs/promise/**`, and no `assumes` word is new. `git merge-tree` of main
(`7f4bc4eb`) and the branch is clean. Since `3f825762`, main's only change to the scripts is three step commands, in `tier_gate`
(`mutation runner self-test`) and `tier_deep` (`mutation analysis`, twice). The set's stand-in tier does not read them.

**What was read.**
- This file's round-3 request;
- `git diff de5d5e9e..b966ef87`: `scripts/GateSupervisor.java`, `docs/notes/m5-cpubudget-f1.md`, `docs/runs/M5.md` (both of the
  builder's gates) and `STATUS.md`;
- `Table` whole, with `number`, `seconds` and `factor`;
- from `gate-budget.sh`: `probe_quiet_line`, `probe_check`, `probe_reading` and `probe_factor_milli`;
- from `gate.sh`: the supervised prelude and the dispatcher.

### F3 is closed

`Table.render` now parses META's field 9 once, at line 252, in a `try` that reads it as 0 when it is not a long. It does so before
the first row. `quiet` is then used at line 287, the factor of a capped set that ended uncollected, and at line 305, the readings'
header. `meta.get(9)` appears nowhere else.
- Check 10 passes in both modes. `caplimit`: the set's row `ok … 1.00`, and `total FAILED, wall-clock limit` by T_0 + L + G.
  `capunbound`: the same row, and `total FAILED, no verdict`.
- Power: with round 2's scripts (`b74249ba`) under `tests/`, check 10 fails 8 lines in both modes, and checks 0 to 9 still pass
  (`expected/diff-f1-r3.txt`, section 3).
- `--fixed` passes all checks. `tools/fixed.py` finds neither of its patterns here, so its copy is this supervisor, byte for byte
  (`cmp`).

### Values of the quiet CPU tried against the repair (none breaks it)

| Committed value | `probe_check` | bash reads | The renderer |
|---|---|---|---|
| `9223372036854775808` (2^63), check 10 | accepts | INT64_MIN: each factor 1.00 | the fallback 0, so the capped row's factor is 1.00, as bash's |
| `9223372036854775807` (2^63 − 1) | accepts | itself: each factor 1.00 | parses it. `quiet * 1000` wraps to −1000, so the header reads `quiet CPU 0.0`. `r[2] * 1000 / quiet` is 0, so the factor is 1.00, as bash's. No exception |
| `18446744073709551616` (2^64), a probe through the real `gate.sh t0` | accepts | 0. The boundary reading divides by 0 | gets no reading. Bash's arithmetic error drops the rest of the prelude's `if`, including `shift 2`. The dispatcher exits on usage, and the supervisor prints the table and `total FAILED, no verdict` (section 5 of the record) |
| 2^64 + 1906 | accepts | 1906 | the fallback 0. A capped row pending at an abnormal end reads factor 1.00 where bash's factor would be higher: its judged CPU is the CPU itself, which is the strict side (N12) |
| `1,906` and an empty field, check 9 | rejects | (no reading is taken) | the table with `probe FAILED` and the total line |

**The other parses of the renderer** are round 2's and are unchanged. Each field that `number` reads at an abnormal end was written
by bash's arithmetic, the kernel or a constant. The readings, `.identity` and the record counts are parsed in a `try`, or checked
first.

### The set, round 3: check 6 `unbound` and check 10 `capunbound` run on the `t0` tier

The builder's first gate of this round failed one check of this set: check 6 (`unbound`), at load 40. Bash reached its planted exit
near the 15 s limit of check 6's copy of the supervisor. The cleanup after the exit (TERM to the stand-in's steps and the sampler)
crossed that limit, and the supervisor then reported `FAILED, wall-clock limit`, not `no verdict`. The check's timing was at fault,
not the branch:
- the precedence is main's: `if (limited) … else if (!verdict) …`;
- TL2 does not order the two ends (N11);
- the mode is about the no-verdict end.

`run.sh` now runs `unbound` and `capunbound` on the branch's own supervisor as the `t0` tier (L = 180 s), and the other modes on
the 15 s copy as before. `tools/limit.sh` does not read the tier's name. The total line must read `limit=180` and `tier=t0`, and the
total must come by T_0 + L + G (`tier_run`'s `timeout` of 120 s ends a supervisor that hangs). Power:
- `unbound` on main's scripts (`7f4bc4eb`) fails 17 lines (no rows; section 4 of the record);
- `capunbound` on `b74249ba` fails 4 (section 3).

| Run | Result | Cost |
|---|---|---|
| Branch | all checks pass | 3 min 52 s of wall, 26.8 CPU s, load 19 to 36 |
| `--fixed` | all checks pass | 2 min 57 s of wall, 36.7 CPU s, load 9 to 15 |

That is under the 60 CPU s cap. The set is not timed.

**The builder's second gate** reached its limit while `evidence` was still progressing:
- every completed step was ok, and none was over its cap;
- checks 0 to 10 of this set passed there;
- the builder retained it under the busy-host rule.

The reviewer ran no gate. The set changed in this round, so the operator's merge gate, which must be green, is its first gate run.

### Notes (not findings)

- **N11. A no-verdict end whose cleanup crosses the limit reads as a limit end.** When bash exits with no verdict shortly before
  the limit and its processes are still being ended when the limit passes:
  - the total reads `FAILED, wall-clock limit`;
  - the unfinished rows read `OVER LIMIT`, with seconds up to bash's exit;
  - bash's own error is in the output above the table.

  This is main's precedence, and either reading is FAILED. A reader who applies the busy-host limit rule to such a table should
  look for a shell error above it. Cleanup takes up to K = 5 s, so the window is a few seconds wide.
- **N12. Quiet CPU values at or above 2^64** (rows 3 and 4 of the table above). Bash's arithmetic wraps them, and Java's fallback
  reads them as 0:
  - 2^64 itself stops the tier strictly, with no verdict;
  - 2^64 + k lets bash scale by k while the renderer's pending capped rows do not. Those rows are then stricter, and only at an end
    that has already failed.

  The quiet CPU is a committed, measured value (CLAUDE.md), and `probe_check`'s pattern is a verdict rule this task does not touch.
- **N8 to N10 of round 2 stand.**

### Routing

Approved. Operator: `ops/finish M5-cpubudget-f1`. The merge gate must be green, and it runs this set as changed in this round.

## Reviewer step, round 2 (reviewer, 2026-10-10): the builder's `b74249ba`

**Verdict: rejected.** There is one finding, F3, and it is check 10 of the set, which fails on the branch.
- **F1 is repaired.** The prelude records `processes FAILED` and `probe FAILED` when it decides them, and `run_tier` does not add
  them again. Check 8 passes, and so do its two new cases for the processes row, (b) and (c).
- **F2 is repaired where it was found, but not everywhere.** The renderer parses the META quiet CPU in a `try` where it prints the
  probe readings. **F3:** it parses the same field a second time, outside any `try`, for the factor of a set with a cap that ended
  and was not collected before an abnormal end. A committed quiet CPU that gate.sh's own probe check accepts kills it there, with
  no total line, at the limit and at an end with no verdict.

Nothing else in the round-2 diff breaks the property. Checks 0 to 9 pass on `b74249ba`. The diff changes no golden and nothing in
`docs/promise/**`, and no `assumes` word is new. `git merge-tree` of main (`cba3f51c`) and the branch is clean: since `3f825762`,
main's only change to the scripts is two step commands in `tier_gate` and `tier_deep`.

**What was read.** This file's round-2 request; `git diff a6a5d575..b74249ba` (`scripts/gate.sh`, `scripts/GateSupervisor.java`,
`docs/notes/m5-cpubudget-f1.md`, `docs/runs/M5.md`); `GateSupervisor.java`'s `Table` and `main` whole; `gate.sh`'s prelude,
`record`, `add_row`, `table_meta`, `step`, `bg_begin`, `bg_wait`, `run_tier`, the probe's sampler; `gate-budget.sh`'s `span_start`,
`processes_check`, `probe_check`, `probe_reading`; `plan/M5-tasks.md` TL1 to TL4 again. The property is round 1's, items 1 to 4.

### F3: the quiet CPU is parsed a second time, outside the `try` (TL2, TL3)

**What the text says.**
- TL2: the supervisor prints the table and the total line "at every end: the tier's own, the limit, and a bash that ends with no
  verdict".
- TL3: at the limit, the table shows each finished step as it ended, and the total line.
- Round 1's "What would hold" for F2: "No value from a file that the tier reads can kill the renderer."
- The branch's own comment on its repair: "Reporting that failure must still reach the total."

**What the branch does.** `scripts/GateSupervisor.java` reads META's field 9, the `probe quiet cpu` value of
`scripts/gate-costs.tsv`, twice:
- line 300 (the readings' header), now in a `try`, read as 0 when it is not a long;
- **line 279**, unguarded: `long raw = meta.isEmpty() || number(meta.get(9)) == 0 ? 1000 : Math.max(1000, r[2] * 1000 / number(meta.get(9)));`

Line 279 runs at an abnormal end (the limit, or no verdict) for every step that has all of these:
- a cap, which every review set in the pool has;
- a `.result`, but no row. Bash has not collected it: it ended while bash was doing something else;
- `BG_PROBE_AFTER` 0, which every pool set has;
- a probe reading that overlaps its run.

That is an ordinary state at the gate's limit. The builder's own gate at its limit (`docs/runs/M5.md`, "round-1 reporting
repairs") rendered twelve sets through this line:
- The supervisor prints recorded rows first, then pending ones. `golden IR and Lean of the fixtures  not started`, a pending row,
  comes before every row with a factor, so each of those rows was rendered as a pending one.
- Among them are `review fixtures: M5-F3a` and `review fixtures: M5-cpubudget`, each `OVER LIMIT` with factor 1.01, and ten sets that
  read `ok` with a factor.

**Which values reach it.**
- A value that `probe_check` rejects never does. The sampler runs `probe_check` before its first reading, so with such a value the
  table has no readings, and line 279 has nothing to loop over.
  - I tried `1,906` in a `deep`-shaped tier, since deep skips the prelude's probe check. The sampler still refuses, and the table
    and total line come.
- A value that `probe_check` accepts but that is not a Java `long` does reach it: a value of 2^63 or more.
  - `9223372036854775808` matches `^[1-9][0-9]*$`, and its hash is the probe files'.
  - Bash's arithmetic reads it as a negative number without an error, so each factor reads 1.00 and the tier runs normally.
  - `Long.parseLong` throws `NumberFormatException` on it.

**Fixture: `run.sh` check 10.**
- The setup: a copy of the files that `gate.sh` reads, whose quiet CPU line reads `9223372036854775808` with the right hash.
  `run.sh` first checks that `gate.sh`'s own `probe_check` accepts it.
- The tier: `tools/limit.sh` (gate.sh sourced, its own `run_tier` and pool code). In the modes `caplimit` and `capunbound`:
  - a review set with the review cap waits for the first reading of the sampler that its start starts, then ends;
  - bash waits for it as `bg_wait` does, so there is no row;
  - then the limit comes (check 6's 15 s copy of the supervisor), or bash exits on an unbound variable.
- What must come: the set's row once, with its factor, and the total line, by T_0 + L + G.

| Run | What it prints | Check 10 |
|---|---|---|
| Branch | the rows up to the pending ones, then `Exception in thread "main" java.lang.NumberFormatException: For input string: "9223372036854775808"` at `Table.render(GateSupervisor.java:279)`; no total line; the control directory is left behind | FAILED, 4 lines in each mode |
| `--fixed` | `review fixtures: M5-T2a  ok … 1.00 0.0 -` and `total FAILED, wall-clock limit … host-load=…` (and `no verdict`) | passes |

**How likely it is.** No measurement gives that value. The trigger is a committed line, about as contrived as round 1's `1,906`. The
state is not contrived: it is the one the builder's own gate was in at its limit. The defect is the one F2 named, at a place F2's
repair did not reach.

**Round 1 had the same gap.** Its `tools/fixed.py` guarded only the one parse. Its second suggestion would not have held either: "bash
writes META only with a quiet CPU that `probe_check`'s pattern accepts" lets 2^63 through. Both are corrected here.

**What would hold.** Parse the field once, with the fallback, and use that value at both places. `tools/fixed.py` now does this with
`quietOf(meta)`, which reads what is not a long as 0; at line 279, 0 already means a factor of 1.00, which is what bash computed for
this value. Or bash writes into META only a quiet CPU that is a Java long, and 0 otherwise. Do not change `probe_check`: it decides a
verdict, and this task changes none.

### The set, round 2

`tests/fixtures/review/M5-cpubudget/` (README section "reviewer step round 2"):
- **Check 8 (b) and (c), new: the other row of F1.**
  - `tools/wrap.sh` is a bash between the supervisor and the real `gate.sh`, which it runs as its child. The orphan of `gate.sh`'s
    processes check is then adopted by the supervisor, not by gate.sh's parent, so the real processes check fails.
  - (b) `--supervisor-test`, no verdict. (c) `t0`, which `run_tier` ends.
  - Each table has `processes FAILED` exactly once. Both pass on the branch.
  - Power: on round 1's scripts (`4ea6a698`), (b)'s table has no `processes` row.
  - (b) runs on check 6's 15 s supervisor copy: at load 44 the 2 s limit came before the prelude ended in two runs of three.
- **Check 10: F3, above.**
- **`tools/limit.sh`:**
  - the modes `caplimit` and `capunbound`;
  - in those modes, `probe_check` is gate.sh's own;
  - its copy of the prelude records `probe FAILED` as the branch's does.
- **`tools/fixed.py`** also guards line 279 (`quietOf`).
- **`tools/fixed-prelude.py`** copies `b74249ba`'s `gate.sh` unchanged, since it already records the rows. Before this change it would
  have stopped `--fixed`.
- **`expected/diff-f1-r2.txt`** is the record:
  - the branch: check 10 FAILED, 8 lines;
  - `--fixed`: all pass;
  - check 8 (c)'s tier on main's scripts, by hand: the same table as the branch's, but for the timings;
  - the F3 prototype;
  - 8 (b)'s power.
- **Cost alone:**
  - 27.4 container CPU s on the branch (286 s of wall, load 33 to 42);
  - 31 on `--fixed` (293 s).

  That is under the 60 CPU s cap. The set is not timed. Its runs that wait for a limit retry when the load keeps bash from reaching
  its state.

### Checked, and not broken

- **F1, both rows.** Each is recorded once, when the prelude decides it:
  - probe at no verdict (8a);
  - processes at no verdict (8b);
  - processes at a normal t0 end (8c).

  The record is the bytes that `add_row` writes (count 5, `ROW` and the four fields). At a normal end the table is main's.
  `run_tier`'s after-reading `probe FAILED` still goes through `add_row`, which records it at once.
- **F2's cases** (`1,906`, the empty field) still pass (check 9). With a value that `probe_check` rejects, no reading is ever taken,
  so line 279 is out of reach.
- **The renderer's other parses.** Each reads a field that bash's arithmetic, the kernel or a constant wrote:
  - `.result` fields, START times, T_START, budget, limit, Q (from `share_read`), CPU_START (pattern-checked), `usage_usec`;
  - the cap, `REVIEW_CPU_CAP_MS`.

  The readings, `.identity` and the record counts are parsed inside a `try`, or checked first. A torn `.identity` gives CPU `-`, not
  another process's CPU.
- **The builder's gate at its limit, read as TL3 asks.** Its table has:
  - finished and memoized rows;
  - sets ended by their own `timeout` at the window, as `OVER LIMIT` with CPU and factor;
  - unfinished sets as `OVER LIMIT` with CPU so far;
  - queued steps as `not started`;
  - 33 readings;
  - `host-load=18.26`.

  The timed sets are absent, as round 1's N4 says.
- **The production limit and the TERM path.** These are unchanged since round 1. Checks 6 and 7 pass in all eight modes at load 25
  to 42.

### Notes (not findings)

- **N8. The self-test's copy of the prelude.** `scripts/gate-budget-test.sh` line 146 still reads `processes_check ||
  INIT_FAILURE=processes`, with no record. If that check failed there, its table would have no row. The check does not fail there,
  and this is test code, not the product.
- **N9. Names that are not UTF-8.** The records are decoded as UTF-8 with replacement. A step name with a byte that is not UTF-8
  prints U+FFFD where main's bash printed the byte, which differs from TL2's "byte for byte". Step names are the code's and the
  review sets' directory names, which are ASCII, so there is no fixture.
- **N10. Rows ended at the window.** At the limit, each pool step's own `timeout` (the window to T_0 + L) and the supervisor's limit
  race. A step that its `timeout` ended first reads `OVER LIMIT` from its `.result`, with factor columns if it has a cap: round 1's N3
  and N6. This is display only.

### Routing

Builder: repair F3. Check 10 must pass, and checks 0 to 9 must still pass. Then request round 3, which is the last allowed. After an
approval, `ops/finish M5-cpubudget-f1`.

## Request, round 2 (builder, 2026-10-10)

F1: the supervised prelude records each failed processes/probe check immediately;
`run_tier` sets the failed verdict without recording that row again. F2: the
renderer catches a malformed META quiet CPU display field and uses zero, so
the failed table, total and cleanup complete. Probe validation is unchanged.

Unchanged review checks 0–9 pass; full self-test passes 242/242 after an
unchanged lower-load retry. One foreground gate reaches its fixed wall limit
at 1800.8 s on a busy host: every completed step passes, none over cap,
814.6/1200.0 judged CPU seconds. Four progressing steps end at the limit;
the complete table, load and progress record are in `docs/runs/M5.md`,
"M5-cpubudget-f1 — round-1 reporting repairs". Retained without rerun under
the busy-host rule; operator merge gate must be green. Fixtures, comparisons,
budgets, shares and limits are unchanged. T0 passes: 26.1 s wall,
12.7/120.0 judged CPU seconds.

## Request (builder, 2026-10-10)

Diff range: `main...M5-cpubudget-f1`.

Implements `plan/M5-tasks.md`, "M5-cpubudget-f1", TL1–TL4;
PLAN §10.3 item 8; and `docs/testing.md` §7.

Tier decisions are durable records. The supervisor renders the table and
total at normal completion, the wall-clock limit and an exit without a
verdict. TERM invokes a fixed exit-only function. Normal table bytes remain
unchanged; abnormal tables retain finished, memoized, skipped, unfinished
and queued work, process CPU, probe readings and host load.

Validation: self-test 242/242 pass (all 39 new table checks included);
T0 passes; one gate passes, 406.8 s wall, 815.1/2400.0 judged CPU seconds,
every step ok, no cap failure or cancellation. Budgets and limits unchanged.

Requested reviewer step: extend `tests/fixtures/review/M5-cpubudget/` as
`plan/M5-tasks.md` specifies, with the gate's step names, foreground/pool
states, each TL4 interruption state, complete output by T_0 + L + G and no
shell parser error. Then `ops/finish M5-cpubudget-f1`.

## Reviewer step, round 1 (reviewer, 2026-10-10): the builder's `4ea6a698`

**Verdict: rejected.** There are two findings, F1 and F2. Each is a check of the set that fails on the branch: `run.sh` checks 8
and 9.
- **F1:** a row that the prelude decides lives only in bash's memory until `run_tier`, against TL1.
- **F2:** the renderer dies on a quiet CPU of the probe that is not a number, so no total line comes, at any end. On the same input
  main prints the table, against TL2.

What the task asked of this step passes on the branch:
- **Check 6, the limit:** the gate's own step code, with bash in each state of TL4 and three more. Every row comes, and the total
  line comes by T_0 + L + G with no shell error.
- **Check 7, the normal end:** the whole output is byte for byte main's.

Nothing in the diff changes a golden or `docs/promise/**`, and no `assumes` word is new.

**What was read.**
- `plan/M5-tasks.md`, "M5-cpubudget-f1" (TL1 to TL4, the steps, "Until it merges"), and its Order item 11.
- PLAN §10.3 item 8, through the rule in `CLAUDE.md`.
- `git diff main...M5-cpubudget-f1`:
  - `scripts/GateSupervisor.java`;
  - `scripts/gate.sh`;
  - `scripts/gate-budget.sh`;
  - `scripts/gate-table-test.sh`;
  - `scripts/gate-budget-test.sh`;
  - `docs/testing.md` §7;
  - `docs/notes/m5-cpubudget-f1.md`.
- `scripts/gate.sh` whole, for the pool, the queue, `run_tier`, `tier_gate`, `tier_t0` and `tier_deep`.
- `scripts/gate-supervise.sh`.
- `git diff main...HEAD --stat`, for the rules of rejection.

**The property** (TL1 to TL4):
1. Every row is a record when the tier decides it. No row lives only in bash's memory.
2. The supervisor prints the table and the total line from the records at every end: the tier's own, the limit, and a bash that ends
   with no verdict. At a normal end the output is byte for byte what it was.
3. At the limit the table shows:
   - each finished step, as it ended;
   - each started and unfinished step, `OVER LIMIT`, with its seconds and its processes' CPU so far;
   - each queued step that never started, `not started`;
   - the probe's readings;
   - the total line, with the host's load.

   All of it comes by T_0 + L + G, and the tier fails.
4. No state of bash at the limit loses the table.

### F1: a decided row lives only in bash's memory (TL1)

**What the text says.** TL1: "When the tier decides a row, it appends it to a file in the supervisor's control directory … No row lives
only in bash's memory."

**What the branch does.** The supervised prelude of `scripts/gate.sh` (lines 38 to 43) decides two rows:
- `processes_check || INIT_FAILURE=processes`;
- `probe_check && probe_reading … || INIT_FAILURE=probe`.

Each one is a row of the table, `<check> FAILED - -`. Neither is recorded there. The row is recorded only later, by `run_tier`'s
`add_row "$INIT_FAILURE" FAILED - -`. Between the decision and that `add_row`, the rest of the prelude runs:
- it sources `scripts/gradle-env.sh` and runs `achates_gradle_env`, which can copy the Gradle seed into the checkout's home;
- it sources `memo.sh` and `review-reads.sh`;
- it defines every function of the tier.

If the tier ends in that window, at its limit or with no verdict, the table has no such row. The supervisor's total line then says
`wall-clock limit` or `no verdict`, and nothing says that the probe check or the processes check failed. That is the mis-record that
decision "M5-cpubudget"'s rule ("record the table, … the steps the limit ended") exists to avoid.

**Fixture: `run.sh` check 8.**
- The setup: the branch's real `scripts/gate.sh`, run by the branch's supervisor as `scripts/gate-supervise.sh` starts it, in a copy of
  the files that the prelude reads. In that copy, the `probe quiet cpu` line of `gate-costs.tsv` carries a wrong hash.
- What happens:
  - the prelude runs as it does in a real tier: span start, processes check, probe check;
  - the probe check fails, so INIT_FAILURE is `probe`;
  - the tier ends with no verdict. The tier is the self-test's `--supervisor-test`, which `gate.sh`'s dispatcher refuses only after the
    whole prelude, with `exit 2`.
- Branch: the table has a header, `Q sources` and `total FAILED, no verdict …`, and **no `probe FAILED` row**. FAILED.
- main: no table at all. FAILED.
- `--fixed` passes. There, `tools/fixed-prelude.py` records the row when the prelude decides it, in place of `run_tier`'s `add_row`.

**What would hold.** The prelude records the row when it decides it, as the fixed copy does. Its form is a count, then `ROW
<check> FAILED - -`, written with the `printf` builtin, since `record` is defined later. `run_tier` then does not add the row again.

At a normal end the table is unchanged: the row is still the first one.

### F2: the renderer dies on a quiet CPU that is not a number (TL2)

**What the text says.**
- TL2: the supervisor prints the table and the total line "at every end … At a normal end the output is byte for byte today's".
- `docs/testing.md` §7, as the branch writes it: "Missing readings stay explicit."

**What the branch does.** `Table.render` reads `long quiet = meta.isEmpty() ? 0 : number(meta.get(9))` at every end, with readings or
without. `number` is `Long.parseLong`.

That field of META is the `probe quiet cpu` value of `scripts/gate-costs.tsv`:
- `span_start` copies it as text;
- `table_meta` copies it from `probe_quiet_ms`.

Neither checks it. `probe_check` does check it (`^[1-9][0-9]*$`): a malformed line is exactly what the probe check exists to catch,
and the table is how that failure is reported.

On such a line the renderer throws `NumberFormatException` after the rows and `Q sources`:
- no probe line and **no total line** are printed;
- the control directory is not removed;
- the JVM exits 1 with a stack trace.

So the gate's report of a broken probe line is M5-T4's symptom, a tier with no total line, from another cause.

**Fixture: `run.sh` check 9.** The real `gate.sh t0` runs under the branch's supervisor, in a copy whose quiet CPU line is planted
two ways:
- `1,906`;
- an empty field. `read` with a tab as IFS skips it, since a tab is white space, so the hash `b70e669c16374321` is read as the quiet
  CPU.

In both, the probe check fails and `run_tier` ends the tier at once.

| Run | What it prints | Check 9 |
|---|---|---|
| Branch | the `probe FAILED` row, then `Exception in thread "main" java.lang.NumberFormatException: For input string: "1,906"` (and `"b70e669c16374321"`); no total line | FAILED, two lines each |
| main | the table with `probe FAILED`, and `total FAILED wall=0.2 budget=60 limit=180.0 …` | passes |
| `--fixed` | the same as main (`tools/fixed.py` reads such a value as 0, as when the line is missing) | passes |

**What would hold.** No value from a file that the tier reads can kill the renderer. Either:
- the renderer parses it with a fallback, as the fixed copy does; or
- bash writes META only with a quiet CPU that `probe_check`'s pattern accepts, and 0 otherwise.

Every other number the renderer parses is safe in one of two ways:
- it comes from bash's arithmetic or from the kernel: T_START, budget and limit, the `.result` fields, `usage_usec`;
- or it is checked before it is written: Q (`share_read`), CPU_START (its pattern).

The readings are parsed inside a `try`. So the quiet CPU is the one field of its kind.

### The set

`tests/fixtures/review/M5-cpubudget/` gets checks 6 to 9 in `run.sh`. Its README has a section for this step.

- **Check 6, the limit.** `tools/limit.sh` is a tier's bash. It sources the branch's `scripts/gate.sh` as a library and runs gate.sh's
  supervised prelude in gate.sh's words, with two stand-ins: the probe's CPU is a constant, and there is no processes check. Then it
  runs the branch's `run_tier gate 600` on a stand-in of `tier_gate`.
  - The steps: the gate's step names in `tier_gate`'s order, through the gate's own `step`, `memo_step`, `bg_begin`, `bg_end`,
    `q_add`, `q_run` and `skip`, with stand-in commands.
  - What there is when the limit comes:
    - finished foreground rows;
    - a foreground memo hit;
    - a collected pool step and an uncollected one;
    - a pool memo hit;
    - a skip;
    - `gradle build`, started and burning 0.25 CPU s;
    - two queued steps.
  - Where bash is when the limit comes (eight modes):
    - a foreground step's subshell;
    - a pipeline;
    - `wait`;
    - a RETURN trap;
    - a command substitution of the main shell (M5-T4's kind);
    - `q_run`'s poll;
    - stopped in `processes_end`, while the supervisor ends a helper that ignores TERM;
    - gone on an unbound variable, with no verdict.
  - Each run must show:
    - every row exactly once, with its columns;
    - the decided rows in the order bash decided them;
    - `gradle build` as `OVER LIMIT` (or `unfinished`) with CPU of at least 0.1;
    - the queued steps as `not started`;
    - the probe's reading;
    - a total line with `host-load=`, stamped by `run.sh` as it arrives no later than T_0 + L + G;
    - no shell error (a job's `Terminated` notice is not one);
    - a non-zero exit.
  - **The limit.** The 2 s limit of the self-test tier is shorter than this setup on a loaded host. At load 23 it came during the
    setup. So check 6 runs a copy of the branch's supervisor whose self-test literal reads 15. The copy differs in that line alone, or
    the check fails.
  - **Retries.** A run whose bash did not reach its state before the limit runs again, three runs at most. In this session every mode
    reached its state on the first run, at loads 16 to 41.
- **Check 7, the normal end.** `tools/limit.sh normal` runs a tier with constant readings: the clock, the container's CPU, each step's
  CPU and two probe readings. The tier has every kind of row:
  - foreground rows and a foreground memo hit;
  - collected and memoized pool rows, and a skip;
  - a capped set, with its factor, judged and throttled columns;
  - the two accounting rows, `Q sources`, the readings, and the wall note.

  Its whole output must equal `expected/normal-main.txt`, the same tier on main (`3f825762`) with main's `gate.sh`, `gate-budget.sh`
  and supervisor. Lines that read `Terminated` are left out (note N5).
- **Checks 8 and 9:** F1 and F2, above.
- **`--fixed`:**
  - checks 1 to 7 run on `tools/fixed.py`'s copy of the supervisor, which now also guards the quiet CPU (F2);
  - checks 8 and 9 also use `tools/fixed-prelude.py`'s `gate.sh` (F1).
- **`reads`** now names `scripts/gate.sh` and what it sources and reads, and the probe's files.
- **`expected/diff-f1.txt`** is the record:
  - the branch: checks 8 and 9 FAILED, 5 lines;
  - `--fixed`: all pass;
  - main's scripts: check 6 FAILED in every mode, 8 FAILED, 7 and 9 pass;
  - the M5-T10a counts (note N1).
- **Cost alone:**
  - 24.8 container CPU s on the branch (208.8 s wall, load 16 to 28);
  - 24.1 on `--fixed`;
  - about 25 at load 31 to 41.

  That is under the 60 CPU s cap. Most of the wall is check 6 asleep until each limit.

### Checked, and not broken

- **TL3 and TL4 at the limit, on the gate's own step code:** check 6 passes in all eight modes, in three full runs (two on the branch,
  one on `--fixed`), at loads 16 to 41.
  - The started step's CPU so far reads 0.2 for its 0.25 s.
  - In `stopped`, `bash`'s own `bg_cleanup` had ended `gradle build`. Its row still has its seconds, and the CPU of the supervisor's
    last 200 ms sample.
  - The total line came 15.1 to 16.8 s after T_0 (L = 15).
- **Limits at every point of the setup.** Nine runs at once at load 40 put the limit at many points of the setup. Every table matched
  what bash had recorded:
  - inside `bg_begin` before its START: `not started`;
  - between START and the wrapper's identity: CPU `-`;
  - after a foreground step's `.result` but before its row: the row from `.result`.
- **The old code fails check 6 in every mode**, so the check has power:
  - every row printed again at each TERM, up to 663 times;
  - M5-T4's own `trap: line 2: unexpected EOF while looking for matching ')'` in `wait` and `poll`;
  - no `not started`, no CPU so far, no host load.
- **TL2, the normal end:** byte for byte main's (check 7), with every row kind, the cap columns and the probe table.
- **Padding:** bash's `printf` pads by bytes in `en_US.UTF-8` too, so `row()`'s byte padding is bash's.
- **Parsing:** no record that bash writes makes `Table` or `render` throw, except through the field of F2.
  - Every START, END, META and TOTAL that bash writes has the fields the renderer reads.
  - A torn last record is skipped. The builder's own check covers it, and only the main shell writes `records`.
- **Checks 1 to 5** (rounds 1 to 3) still pass on the branch.

### Also repaired in this step: review/M5-T10a (note N1, not a finding)

The branch moves the table into the supervisor. M5-T10a's `tools/rows.sh` runs nine supervised-style tiers on one `CONTROL`, so on the
branch each table carried every earlier tier's rows. The last table had 17 `gradle daemons` rows. A check that greps a row could pass
on an earlier tier's: for example, `^gradle daemons +accounting +- +- +-$` for the tier with no reading matches section 1's rows.

The set also read the undeclared `scripts/GateSupervisor.java`. In `--prove-reads`'s copy no table would come.

Its CPU rose from 20.8 to 50.0 in the builder's gate (cap 60), because each of its fifteen tiers source-launched the renderer.

The repairs, with no check changed:
- `run` empties the records before each tier;
- `reads` names the supervisor;
- `rows.sh` and `polls.sh` compile it once (`TABLE_CLASSES`).

The set passes on the branch at 25.2 CPU s, and each table has its own rows. Production has one control directory for each tier, so
this is not a defect of the product.

### Notes (not findings)

- **N2. The self-test's 2 s limit.** A tier that runs the gate's real step functions does not reach a state in 2 s on a loaded host.
  That is why check 6 runs a 15 s copy. The builder's own table tests use a lighter stand-in: records written directly and one step.
- **N3. rc 124.** `render` maps rc 124 to `OVER LIMIT` whatever the tier is. Bash says `FAILED (124)` in a tier without a budget, and
  `OVER BUDGET` when the CPU is unavailable. This shows only for a step that ended but was not collected before an abnormal end, and it
  is display only.
- **N4. The timed sets.** M1-T4b and M3-T2 start through `bg_begin` at `tier_gate`'s end and are never queued. If the limit comes
  first, the table does not name them. TL3 asks only for queued steps. M5-followups' recovered table listed them as "not reached".
- **N5. `Terminated`.** bash's notice `Terminated` appears in the output in two cases, in main's code as in the branch's:
  - at the limit, when a foreground step's subshell is ended;
  - by a race at a normal end, when `bg_cleanup` ends the probe's sampler while its `sleep` dies first.

  It is not a shell error, and check 7 leaves it out.
- **N6. A capped set at the limit.** A capped set that ended but was not collected is judged without the after-reading of a timed set
  (factor `none`), so it can read `OVER CAP` where bash's after-probe would have said `ok`. This is display only, at a failed tier.
- **N7. Library callers and TERM.** A library `run_tier` (the self-test, review sets) now traps TERM with `tier_term`, which exits the
  caller's shell. Before, it printed and returned. No caller signals itself.

### Routing

Builder: repair F1 and F2. Checks 8 and 9 must pass, and checks 0 to 7 must still pass. Then request round 2 here. After an approval,
`ops/finish M5-cpubudget-f1`. The set's changes, and review/M5-T10a's repair, go in on this branch.
