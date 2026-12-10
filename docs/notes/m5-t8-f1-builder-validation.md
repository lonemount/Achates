# M5-T8-f1 builder validation

2026-10-10, branch M5-T8-f1, after step-0 round 3 approval `8ee5a93d`.
The shared host has four cores; this unchanged container has a two-core quota
(`cpu.max = 200000 100000`) and 7 GiB (`memory.max = 7516192768`). The two dry runs
have priority. Long commands run singly in the foreground, at `nice -n 10`.
No budget, quota, share, wall limit, sample count or production JVM flag changed.

The first real selection build passed in 7m 26s: `:frontend:own:deepSelection`
found 3 leaves in 33 class files and stored its configuration cache. One earlier
preparation build was inadvertently stopped by my `gradlew --stop`; it is not
an acceptance result. Subsequent source changes were built by the scratch proof.

The first full `scripts/gate.sh --self-test` attempt exited 1 at 504.267 s,
with 48.005 user + 17.563 system seconds in the shell's children (an existing
Gradle daemon is not included). Existing tight timing checks failed:
`background steps run at the same time`, `the queue starts the step with the
longest chain first, and a step after its dependency`, and `prelude work and
detached CPU are counted before E`. The last also left `pid-result` absent and
triggered the existing unbound `pid` in `gate-budget-test.sh:180`. Host load
was about 19–43. The new judge's then-current 22 checks passed. No comparison
or timeout was loosened; a final full self-test remains required.

Two incomplete proof attempts are retained in `build/` logs, not claimed as
acceptance. The first passed its pass/cache controls, then stopped at 49.449 s
because `reset` overwrote the caller's loop variable; `file` is now local. The
second verified the first 15 plants, then stopped at 373.617 s because I edited
the runner while its shell was waiting for Gradle, shifting its read position.
The harness now explicitly requires a judge summary before accepting a plant's
verdict. Technical runner changes were finished before the final proof attempt.

The full final `scripts/gate.sh --prove-deep-verdict` passed all **33 checks**:
wall 1055.052 s, shell-child user 101.027 + system 7.269 s. Controls: a pass,
its `FROM-CACHE` restore, the pass preceding the disabled-task plant, and a
nested launcher. Every negative plant was red, including both exit-0 JVM
terminations, cached truncated records, nested vacuity, a narrowed filter,
disabled and dry-run tasks, same-name classes in two modules, concurrent and
thread termination, and a listener impersonating the platform's namespace.
The last produced two files with the same pid and start instant and was red.
The no-module direct command also failed (h); only the empty affected list is
skipped before invoking the step.

The required `scripts/gate.sh --deep-verdict :frontend:own` passed once:
3 entries, 1 file, 3 passing tests; wall **194.604 s**, raw whole-container
CPU **17.300 s**. The CPU is the `usage_usec` difference across this command,
including the existing Gradle daemon; it is not a probe-adjusted tier reading.

The required `scripts/gate.sh --deep-verdict :frontend:structure` passed once:
23 entries, 1 complete file, 61 passing tests; wall **6619.276 s**, raw
whole-container CPU **1676.435 s**. Observed host load ranged from about 9
to 68.64; the worker continued to make progress. Both real modules stored
their configuration caches. Suite timings and outputs are in `docs/runs/M5.md`.

The second full `scripts/gate.sh --self-test` completed every check, with
the new judge's **23 checks passing**, but exited 1 at **257.393 s**
(shell-child user 57.477 + system 18.221 s). Its only failing check was the
existing `background steps run at the same time` predicate, which requires
the two 1.5-second sleeps plus tier startup to finish within 2.8 seconds.
The host's 1-minute load was about 13–18. No predicate or bound was changed.
A passing full self-test is still required for completion.

The one required gate reached its unchanged wall limit: exit 2, supervisor
wall 1805.0 s, outer wall 1810.386 s. The known table-at-limit finding
M5-cpubudget-f1 recurred (no table, C/f/Q/S unavailable). A checkpoint of
this run's background metadata provides exact completed-step timings in
`docs/runs/M5.md`; foreground timings are explicitly unavailable. Host
load started at 14.67, reached 45.37 in observed samples and ended at 27.96.
Gradle was still making progress: its CLI gate and emitter gate workers
finished; the ordinary IR worker finished just before the limit; the CLI
worker advanced from 23 to 27 CPU seconds and launched new checks. No
completed step failed and no capped set ran. It counts under AGENTS.md's
busy-host rule, is not rerun, and does not replace a green operator merge gate.

Stopped at the remaining full-self-test requirement: the second attempt
had **199 passing checks and one failing existing concurrency check**.
Neither its predicate nor the gate's table/cleanup code was changed.
The implementation and both real-module acceptances are complete; a
quieter full self-test, Done line and builder-diff review request remain.

The first pre-commit T0 reached its fixed wall limit under load 28–36:
exit 2, inner W179.3/C18.0/f1.10/judged16.4/S120.0, supervisor W182.1,
outer W207.491. Gradle was terminated, with no test failure reported;
the existing cleanup/trap bug printed repeated partial tables. This is
not a T0 pass and not a reason to bypass the hook. Waiting for lower
1-minute load, then retrying unchanged, as AGENTS.md requires.

After load fell to 6.03, the unchanged second T0 reached its wall limit as
load rose to about 9–12: exit 2, inner W180.5/C153.5/f1.00/S120.0,
supervisor W180.6, outer W182.651. Gradle was terminated, without a test
assertion failure reported. Cleanup printed repeated partial tables and
a probe-failed row during termination. This also is not a pass. Waiting
for a quieter host before another unchanged retry.

The convention's ordinary-test integration then passed in a standalone
foreground Gradle suite, using the same `short_jvm` flags and
`-Pachates.t0=true test :frontend:cli:installDist`. Configuration cache
reused, 159 tasks (structure:test executed, 158 up-to-date), W91.487 s.
This is not a T0 pass; Gradle stores only valid completed task outputs.
The unchanged third `make t0` then passed: W112.7 s, C111.2 s, f1.04,
judged106.2/S120.0, L180 s, exit 0. All 11509 methods / 574893 smoke rows
passed (11509 memo hits); goldens all match. The full table is in
`docs/runs/M5.md`. Role-path and whitespace checks pass. Completion still
needs the existing full-self-test concurrency predicate on a quieter host.

The first commit attempt's mandatory hook reran T0 and reached its wall
limit when host load spiked above 40 (47.51 observed at end): inner
W185.3/C45.6/f1.00/judged45.6/S120.0, supervisor W188.5, exit 1 from
git commit. The hook rejected the commit; no commit was created and the
staged work remains intact. No assertion failure was reported. Waiting
for lower load before retrying the commit with its hook enabled.

The second commit attempt began at load about 14, comparable to the
successful standalone T0, but load rose to about 24–27. Its hook was
terminated during the memoized smoke differential, supervisor W181.6 s,
exit 1 from git commit. Cleanup again lost the final C/f/Q/S fields.
No commit was created; no test assertion failure was reported. Waiting
for lower load before the next unchanged, hook-enabled attempt.

After the host's 1-minute load stayed around 6–7, the unchanged full
`scripts/gate.sh --self-test` passed: **200 outer checks**, including the
**23 judge checks**, exit 0, W101.199 / user58.426 / system17.583 s.
The previously failing concurrency predicate passed. Start load was
6.97, observed 7.92 during the run, end 5.49. Log:
`build/m5-t8-f1-self-test-quiet.log`. No check, limit or source changed
between this run and the earlier attempts. This closes the remaining
acceptance requirement. The builder step moves to Done, with the diff
review requested in `docs/reviews/M5-T8-f1.md` on `main...M5-T8-f1`.
The one gate is retained without rerun; the operator's merge gate must be green.
