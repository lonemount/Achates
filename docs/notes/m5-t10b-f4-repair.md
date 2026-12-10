# M5-T10b: port F4 repair (builder, 2026-10-11)

Starting point: reviewer port `da128351`, after merge `0f305126` of main
`36309747`. Finding: `docs/reviews/M5-T10b.md`, "The port to main", F4.
Round 3's reducer approval stands. This session runs no gate, deep tier or
catalog mutants; the operator's merge gate follows M5-T6b's line.

## One definition of a step's cap

Choose the shell producer repair: `bg_begin` converts the scheduling selector
`runs` to an empty aggregate cap once, before writing either the pool's
`.cap` file or the durable START record. Both receive that same local value.
Remove `bg_end`'s private conversion. The shell collector and supervisor now
read one definition: numeric milliseconds, or empty for no aggregate cap.
The per-invocation loaded-world cap remains in `review-loaded-run.sh`.

This is the reviewer's repair (b), extended to the pool file so there are
not two representations of the same started step. Teaching only the Java
reader to ignore nonnumeric caps would leave the shell's separate `runs`
interpretation in place. The supervisor's existing numeric parsing can stay
strict, because every production cap assignment is empty, `runs`, or the
numeric review cap. No budget, cap, limit, CPU share or probe changes.

## Producer/reader audit

`q_add`'s `q*.cap` is a queued command's scheduling configuration. `q_run`
reads it only to pass `BG_CPU_CAP_MS` to `bg_begin`, where normalization
occurs. It is not a started step's cap, and no numeric reader consumes it.
Foreground and checkout-hash START records already write empty caps.
`bg_end` reads the normalized `.cap`; `Table.render` reads its identical
START field. No other step-cap reader exists.

`cpu_record` writes integer milliseconds, including zero. `step_result`
writes the END exit code, elapsed microseconds, CPU microseconds and end
clock as integers; foreground and pool producers both use it. The shell's
`.done` stores integer exit code and elapsed microseconds; `bg_wait`,
`bg_report_failed`, `bg_end` and `q_state` read those values numerically.
The supervisor reads END integers, and prints ROW strings without parsing
their display values. A memo hit has HIT rather than numeric completion;
an unstarted queue has QUEUE without START; a live step has START without
END. The supervisor distinguishes all three before reading completion
numbers. Missing live CPU is displayed as unavailable. No CPU or state
form emitted by these producers requires a new reader conversion.

## Regression

`bash scripts/gate-table-test.sh --loaded` runs eight checks. It is also
called by the existing full gate self-test. Real `bg_begin` and `bg_wait`
produce four completed but unreported steps: uncapped, numeric cap,
`cli loaded` with `runs`, and a step after it. Only memo/probe work uses
stand-ins. Preparation finishes before the unchanged two-second supervisor
test clock starts, so unrelated host startup delays cannot consume it.

The tier then either sleeps past that limit or exits on an unbound variable
without a verdict. Each case checks matching stored caps, all four rows and
their CPU columns, cap columns only on the numeric row, exactly one failed
total with the correct reason, absence of exceptions, and control-directory
removal. The test neither collects rows early nor changes the supervisor.

Focused regression: **8/8 pass**, W 6.051 s, user 2.893 s, system 0.312 s,
at nice 19 on affinity 2–3 and cgroup quota 200000/100000.
The unchanged M5-T10b set passes all five checks, including normal, limit
and no-verdict ends: W 80.586 s, user 35.402 s, system 7.283 s.
The unchanged M5-cpubudget set passes all checks: W 176.601 s, user
28.059 s, system 13.293 s. T0 and the complete validation record are in
`docs/runs/M5.md`. The stale merge-block STATUS entries are removed:
the person committed `0f305126`, `60defa8d` did rule 5's cleanup, and
`da128351` completed the reviewer's declaration and copy-list ports.
