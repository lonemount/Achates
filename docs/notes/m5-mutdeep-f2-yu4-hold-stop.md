# M5-mutdeep-f2: (ю4)'s held copy cannot force its stated order

Builder, 2026-10-15, starting at `1d038124`. Not Done. This is a source
inspection stop before the Ю component commit or its forced I6 measurement.
It does not supersede any earlier run or assert a new kernel measurement.

The twenty-second note of `plan/M5-tasks.md`, lines 6380–6392, requires
the case's own copy of `NativeTrace`, made with exact substitutions, with
FIFO handshakes before and after each `wait4` in `run`. It says:

> Nothing else differs, and it is never committed.

Its (ю4) order is: hold the copy at T's own exit stop; then E execs
`/usr/bin/true`; observe T `Z`; release the copy. T's register read must
therefore happen after the exec ended its received exit stop. The record
must complete, including E's exec row. Ξ1, the eighteenth note, requires
the case to force the order instead of requiring a race to happen.

The head's code has these properties:

1. `NativeTrace.Child.filter`, lines 69–84, traces every `CALLS` syscall.
   `CALLS`, line 17, includes `execve` and `execveat`. E cannot replace
   its image until this tracer handles and resumes that call's seccomp
   entry. The helper installs the filter before its target exec.
2. `NativeTrace.run`, lines 632–653, receives one report, handles it,
   and only then returns to `waitFor`. On an exit event it calls
   `dying(pid, ...)`, then resumes that same task. There is no queue that
   leaves this received exit event unhandled while processing another.
3. `dying`, lines 572–574, reads that task's registers before returning.
   Ю2's proposed change decides what to do if that read gets ESRCH; it
   does not move the read after another wait or defer a received stop.
4. At the allowed after-wait handshake for T's exit event, the tracing
   thread is blocked on its FIFO. No handler can process E's entry.
   Releasing that handshake takes it to T's register read before it can
   receive E's report.

Consequently, with E started as the row says (after the held report), E
stops at its seccomp entry and cannot cause T `Z` before the release.
Releasing first makes the read happen before that exec can end T's stop.
Moving E's start earlier could let the kernel execute E concurrently with
the receipt of T's exit report, but this does not force the stated order:
the case would depend on receiving that report before E's kill removes
it. A delay, repeated attempts or a required lucky observation would
contradict Ξ1. This is a missing permitted ordering operation, not a
missing path, argument or initialization in a case driver.

The architect's kernel probe uses an operation the specified held copy
does not have. In `docs/notes/m5-mutdeep-f2-exitstop/probe.py`, part A8
(lines 400 onward), its tracer leaves T in its `held` set, pumps E's
seccomp event and resumes E separately, then pumps the remaining events.
That demonstrates the kernel scenario with a tracer capable of retaining
one received exit stop while handling other tasks. It does not give the
FIFO-only copy of `NativeTrace.run` that capability. The probe was read,
not executed; the builder's Java/Lean-only rule is unchanged.

The architect needs to supply a forceable order using the specified copy,
or amend what that copy may do. No event deferral, new hook action,
filter exception, untraced exec, relaxed row or race-dependent assertion
has been built. No finding about the other eleven rows is claimed here.

An incomplete Ю source sketch in `NativeTrace.java` and
`NativeTraceProbe.java` was permanently removed as soon as this blocker
was established, before any compile or test. No case or plant was added.
Both source files and every test remain the head's bytes; no restoration
follows the commit checks. The sketch has no validation or completion
claim and is not a basis for the continuation.

Resume with Ю1–Ю4 and all twelve cases in their isolated commit, with
the forced I6 measurement and self-test passing; then restore/repair and
validate Ш separately; then begin the ordered acceptance afresh. No
forced I6, standalone self-test, Ш restoration, T/S series, K(d), gate,
route comparison or review request ran during this continuation. Ψ4
remains untouched. The only validation for this records-only checkpoint
is foreground T0 and the ordinary commit hook, recorded in
`docs/runs/M5.md`.
