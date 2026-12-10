# M5-cpubudget-f1: keep the table at the wall-clock limit

Builder, 2026-10-10; base `3f825762` (M5-T10a merged). Implements
`plan/M5-tasks.md`, TL1–TL4, and PLAN §10.3 item 8's reporting rule.

## Round-2 reporting repair (2026-10-10)

F3 exposed a second parse of META's raw quiet CPU field when rendering an
uncollected capped step at an abnormal end. The digit pattern in `probe_check`
accepts `9223372036854775808`, but Java's `Long.parseLong` cannot represent it.
The previous fallback covered the readings header only; the capped row could
still throw before the total and control-directory cleanup.

`Table.render` now parses the field once before rendering any rows, retaining
the existing zero fallback for malformed or out-of-range values. Both the
capped row's factor and the readings header use that value. Zero still gives
the capped row a factor of 1.00. The review's unchanged check 10 exercises the
limit and no-verdict paths after a capped step finishes uncollected; checks
0–9 cover the earlier repairs and the normal table's exact bytes. Validation
results and the foreground gate table are recorded in `docs/runs/M5.md`.

The first gate retry path is a timing failure in unchanged check 6 (unbound),
not F3. `GateSupervisor.main` sets `limited` whenever its deadline is reached,
including during descendant cleanup after Bash exits without a verdict.
At host load 40.37 the stand-in's planted exit was followed by cleanup past
its 15-second test deadline; the correct table was therefore a wall-limit
table, while this test case required no verdict. Both F3 cases passed in the
same gate. The failure is retained in the run record; its actual fixture
failure does not qualify for the busy-host-limit exception. No limit or
comparison is changed to avoid it; validation retries at lower host load.

The unchanged review passes all checks in the retry. The gate then reaches
its production limit with only evidence still running on the busy host;
all completed work passes, no cap exceeded. Its table and readings complete.
The retained witness-worker snapshot and final step CPU provide the progress
record. `MemoCache.fromEnvironment` selects the shared `/cache/achates` here;
its API publishes immutable entries under opaque hashes with the first writer
winning. Shared cache timestamps alone cannot attribute progress to a
worktree, so the record uses this tier's processes instead. Full measurements
are in the run record. Final T0 passes (54.2 s wall, 12.6 CPU s), and round 3
is requested without changing any fixture or limit.

## Reproduction and cause

Before changing the implementation, a stand-in tier used the original gate
functions, real step names, a completed Lake step, started determinism, queued
evidence and a skip. Its formatter slept inside the original nested append,
`ROWS+=("$(fmt_row …)")`. The existing supervisor's literal test limit was
two seconds; no real gate or probe was needed. It printed:

```
== lake build AchatesExec AchatesProof conformance (ran in the background)
scripts/gate.sh: trap: line 2: unexpected EOF while looking for matching `)'
total FAILED, wall-clock limit wall=7.0 limit=2 C=unavailable f=unavailable Q=unavailable S=unavailable tier=--supervisor-test
```

Exit 1, no table. This is M5-T4's parser error at small scale. The TERM trap
entered row formatting while Bash was interrupted inside a nested command
substitution. Its only copy of previously decided rows was the Bash array;
the supervisor had neither the rows nor the span's accounting metadata.
Changing quote spelling alone cannot make that reporting reliable. The legacy
self-test keeps the original trap and nested append and checks that its renderer
does not complete; the exact parser diagnostic depends on where Bash receives
TERM. The fixed cases require a full table and no trap/parser diagnostic.

## Records and renderer

`record` appends one count followed by that many NUL-terminated fields with a
single Bash builtin `printf`. The main shell alone appends the journal. `META`
holds the start, initial container CPU, cgroup path, rational Q, budget, limit,
quiet probe CPU and Q's source descriptions. The initial metadata is written
before the process check and boundary probe. `QUEUE`, `START`, `HIT`, `ROW` and
`TOTAL` hold declarations, starts, memo hits, finalized row fields and the
existing final judgement. Fields are data, never evaluated shell text.

Each wrapper publishes its own identity and raw completion in separate files;
an atomic rename makes completion visible. This avoids interleaved child writes
to the journal and preserves a completed pool step before `bg_end` collects it.
The pool is under the control directory, and cleanup leaves its records for the
renderer. An incomplete trailing journal record is ignored; preceding records
remain readable. Java removes the control tree after rendering.

The sole table renderer is in `GateSupervisor.java`. Normal tables use finalized
row fields in the old order and the existing Bash judgement's exact total
values. It pads UTF-8 byte lengths, like the old Bash `printf`. `ROWS` and
`fmt_row` remain only for library callers that inspect them (the unchanged
M5-T10a review), and the self-test's independent formatting oracle. Production
rows are never stored in that array. Library tiers invoke the same Java renderer
after recording their result, and also skip the compatibility array while a
tier runs. Standalone library helpers retain the array. Probe rows are formatted
only by Java; cleanup leaves their raw reading file for it.

## `/proc` and abnormal ends

The inspected Linux stat layout matches the supervisor's existing daemon
accounting: after the last closing parenthesis, state is index 0, PPID index 1,
user/system and waited-for child ticks indexes 11–14, start time index 19.
The wrapper records PID, start time and its initial tick total with builtins.
Java rejects an identity mismatch, reads live descendant CPU, and subtracts the
wrapper's baseline. The cgroup's `usage_usec` remains the source of C; step
CPU never decides the tier budget. Completed probe deductions and minimum
factors come from the existing five-column readings file.

The supervisor retains step CPU observations alongside daemon observations
every 200 ms and takes a final snapshot before TERM. If a process exits during
the `/proc` walk, its last available reading survives; absent readings print
`-`. Those observations are display-only and are not an assertion of progress.
At an abnormal end, finalized rows are followed by unresolved declarations in
their recorded order: raw completions, memo hits, started unfinished work, and
unstarted queue entries. C is read after cleanup, so it includes cleanup work;
the steps and host load are frozen at the limit. No new probe runs at the limit.

TERM calls one fixed `tier_term` function, which only exits. All descendant
termination, the five-second KILL threshold and the fifteen-second cleanup
bound remain the supervisor's unchanged rules. Budgets and production limits
remain t0 60/180 and gate 600/1800.

## Validation

The shared host's deep run has priority. Renderer plants use stand-in records,
the real record/step functions and the existing two-second supervisor limit;
they perform no Gradle build, checkout hash or real probe. Full acceptance and
the one foreground gate are recorded in `docs/runs/M5.md` when finished.

First full self-test: 240 of 241 checks pass, 842.697 s wall, 82.810 user +
20.243 system CPU seconds. Its sole failure is the pre-existing background
overlap assertion's unchanged 2.8-s wall bound, on the shared busy host. The
original `3f825762` runner fails the same assertion alone at 3.012783 s (load
13.25 afterwards). No comparison, sleep duration or input count was changed.
The completed-library render path now defers unused FFM process-controller
initialization; supervision initializes the same handles before its timer.
The pool uses one recorded end timestamp for both its raw completion and its
collected row, avoiding extra clock subprocesses. At lower load (8.84
afterwards), the unchanged standalone assertion passes at 2.485461 s.
These timings span different host loads and are not a controlled speedup
measurement. Full acceptance is rerun after that refinement.

The second full attempt ended at 266.019 s wall / 68.314 CPU s: the overlap
assertion failed again, and the existing detached-process plant missed its
two-second deadline before writing its PID result. Its identical standalone
case subsequently passed (wall 1.0 s, C 0.2 s, adopted daemon CPU 50,000 us).
No timing assertion or limit was changed. The third full attempt removes
redundant compatibility-array and probe-table formatting inside library tiers.
Older stand-ins that provide only a verdict file retain that verdict in the
supervisor's fallback total; missing accounting values remain explicit. A
separate regression check covers that compatibility path.

Third full attempt: 238/242 checks pass, wall 445.396 s, user 69.483 s and
system 18.573 s (88.056 CPU s). All 39 added table checks pass. Four existing
assertions fail: the overlap bound and the detached plant's three CPU/accounting
assertions. The detached plant's remaining cleanup assertions pass; its old
test does not retain the captured supervisor output, so the precise failure
path must be captured on resumption. Unlike the second attempt, the suite finishes.
The host load after the run is 16.33. Full acceptance remains pending; no gate
has run. Start records now also precede foreground progress messages.

After that ordering refinement, the focused suite passes 39/39. Final
foreground T0 passes: wall 30.4 s, C 11.5 s, f 1.00, Q 2/1, S 120.0 s.
STATUS.md leaves the task in progress with the exact acceptance resume point;
the checkpoint is not a request to merge.

## Continuation: captured failure and test-launch work (2026-10-10)

The initial focused CPU-budget suite passes all 40 checks at a sampled load
around 12. Its detached plant's accounting checks and cleanup pass. The test
now prints the detached supervisor's captured output and host load when its
exit or verdict fails, retaining the evidence previously discarded.

The fourth full foreground acceptance finishes with **232/242 checks passing**,
exit 1, wall **1182.211 s**, user **70.015 s**, system **19.064 s**. All **39
table checks pass**, including the normal-format byte comparison. Sampled
host load rises from about 12 to a highest observed 60.19; it is 37.55 after
completion. The detached plant prints:

```
detached supervisor exit=1, host load=46.75 43.63 32.32 56/3458 21663

tier supervisor-test: step                   result          seconds    limit      cpu   factor   judged     throttled
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=max 100000
total FAILED, wall-clock limit wall=4.5 limit=2 C=0.3 f=1.00 judged=0.3 Q=4/1 S=0.0 tier=--supervisor-test host-load=46.47
```

The three accounting assertions fail because the supervisor returns a limit
failure before the normal accounting rows and measured-daemon line. This is
not a successful tier whose renderer lost those rows. The fixed two-second
test limit still fails the tier. The other seven failures are the unchanged
overlap bound, four pre-existing-process observations after its 60-second
sleep has expired, and two outer invocation bounds. The new table tests,
which judge the supervisor's own span, all retain their rows and totals.

`budget_self_test` formerly source-launched the now-larger Java file on every
iteration, with the baseline process started before those launches. It now
uses the class that `self_test` already compiles once, as `table_self_test`
does. The VM flags, timer, sleeps, comparison bounds and input counts are
unchanged. This removes repeated compilation before the timer, rather than
extending any observation's lifetime.

The first focused run with that reuse, at load 49.66, ends at **17.227 s**
wall, **0.892 s** user and **0.309 s** system CPU, exit 127. The detached
plant again reaches its two-second limit, this time before publishing its
PID; the old unguarded read aborts on the unbound variable. The test now
reports a missing PID as an explicit failed cleanup observation and continues
to the remaining cases. It never treats absence of an identity as proof of
cleanup. The accounting failures retain the supervisor's exact output.

A mock overlap diagnostic on the busy host shows both background jobs taking
1.5–1.6 seconds while checkout hashing alone takes 3.7–9.1 seconds. Its two
whole invocations take 14.056729 and 7.714417 seconds at loads around 49.
An exploratory C1 renderer has a longer startup in this uncontrolled sample
(2.187178 versus 1.140783 seconds), so **no renderer VM option changes**.
The diagnostic mock has no probe-costs file and is not an acceptance run.

No gate is claimed from these failed acceptance attempts. The resume point
is full `bash scripts/gate.sh --self-test` at lower host load with the compiled
test launcher, then one foreground `make gate`, its table in `docs/runs/M5.md`,
the Done entry and the planned reviewer step. Production budgets, shares and
limits remain unchanged.

Final-source focused budget run: **35/40 pass**, exit 1, wall **88.803 s**,
user **4.659 s**, system **0.723 s**, detached host load **63.49**. The
supervisor reaches its limit before the PID is published; the new guard
records the cleanup failure and the suite finishes all 40 checks. All five
baseline-process observations and both outer invocation bounds pass with
class reuse. The remaining failures are the short CPU-burner's boundary
assertion and the detached plant's four observations. Full acceptance and
the gate remain pending at this stop.

The first continuation T0 reaches its production limit on the busy host:
wall **182.9/180 s**, C **9.9 s**, f **1.00**, Q **4/1**, S **240 s**,
host load at the limit **52.58**. Completed steps pass; the limit ends
`achates fixtures list` after the other fixture steps have made progress.
The supervisor prints the full table, readings and total with no shell parser
error, within L + G. This is a real-tier instance of the repaired reporting
path, not a passing T0. The session must wait for lower one-minute host load
and obtain passing T0 before committing, as the repository's busy-host rule
requires. Full table: `docs/runs/M5.md`.

## Completion after waiting for the host (2026-10-10)

The busy-host T0 is retained; after waiting for one-minute load 9.71 the
unchanged command passes (wall 9.5 s, C/f 11.0/240.0 CPU s, Q 4/1).
Full final-source acceptance then passes **242/242 checks**, wall 108.798 s,
79.048 CPU s, including every unchanged timing/accounting assertion and all
39 added table checks. One foreground gate passes: wall **406.8 s**,
C/f **815.1/2400.0 CPU s**, f 1.00, Q 4/1, no cap failures or cancellations.
Full table and the earlier failed attempts remain in `docs/runs/M5.md`.

The continuation changes only the self-test launcher and failure diagnostics:
compile once, preserve failed detached output, and fail a missing-PID cleanup
observation explicitly. No production verdict, budget, cap, share, limit,
probe, test bound, input count or renderer VM flag changed. The task is Done
for the builder and the planned reviewer step is requested.

Final documentation T0 passes too: wall 47.9 s, C/f 12.7/240.0 CPU s,
f 1.00, Q 4/1. Its overall invocation includes source-startup delay during
another host-load spike; every tier step still finishes within the fixed
180-second limit. The passing acceptance and gate are retained without rerun.

## Round-1 reporting repairs (2026-10-10)

Review `docs/reviews/M5-cpubudget-f1.md` rejected two reporting paths.
F1 occurs before `record` and `add_row` are defined: a failed initial
processes/probe check sets `INIT_FAILURE`, but an exit before `run_tier`
loses its row. The prelude now writes the same length-counted NUL record
with bash's `printf` builtin at the decision (`5`, `ROW`, check name,
`FAILED`, `-`, `-`). `run_tier` still sets its failure verdict, without
recording that row a second time. Normal row order and columns are unchanged.

F2 comes from META's raw costs-file field. `span_start` preserves it before
`probe_check` validates it; bash's tab-delimited `read` also takes the hash
as the quiet CPU when the numeric field is empty. The Java renderer now
catches `NumberFormatException` for this display field and uses zero, as for
a missing quiet CPU. The probe check continues to fail and the tier exits
nonzero, while its table, total and control-directory cleanup complete.
Numeric judgement, probe validation and all budgets and limits are unchanged.

The review's follow-up cases live in `tests/fixtures/review/M5-cpubudget/`,
as the plan and review specify; there is no separate M5-cpubudget-f1 fixture
directory. No fixture or expected output is edited in this repair.

Round-1 repair acceptance: unchanged reviewer checks 0–9 all pass (143.157 s
wall), including exact normal bytes and both findings' regression cases.
Full self-test passes 242/242 (117.448 s wall) on an unchanged retry after
host load fell; the first run's lone existing overlap timing failure is
retained in `docs/runs/M5.md`. No fixture or timing bound changed.

One foreground gate reaches its unchanged 1800-second wall limit on the
busy host (1800.8 s, 814.6/1200.0 judged CPU s; load 18.26 at the limit,
sampled peak 46.76). All completed steps pass; no cap failure. Four progressing
steps end at the limit; the complete table, readings and progress record
are retained in `docs/runs/M5.md` without rerun under the busy-host rule.
T0 passes: 26.1 s wall, 12.7/120.0 judged CPU s. Round 2 is requested;
the operator's merge gate must be green.
