# M5-T8: acceptance and busy-host T0

The two required deep runs are complete; their measurements and unchanged
test identities are in `m5-t8-codecache.md` and its before/after result
files. No passing deep check is repeated.

The supporting foreground short-test build passed in 345.421 s, with
the original tier-1 worker flags. First budgeted T0 failed only over its
60-second budget (60.1 s). All completed steps passed, including all
1,690 IR/manifest goldens and 8,450 Lean modules. Smoke differential
was cut after 41.0 s without a final result. The budget remains 60 s;
the repository explicitly allows retrying T0 after host load falls.

While waiting, finish only that uncompleted smoke step, once, as a
foreground command, with the exact selection and profile of
`scripts/gate.sh:567`:

```sh
set -o pipefail
TIMEFORMAT='M5-T8 smoke timing: wall=%3R user=%3U sys=%3S seconds'
{ time bin/achates diff --method all --affected --profile smoke; } 2>&1 | tee /tmp/m5-t8-smoke.log
```

The gate's human-readable step label omits `--method all`; the actual
command includes it. The CLI requires `--method ID|all` even when
`--affected` is present. An initial supporting launch that omitted it
exited 2 at argument validation in 8.491 s, running no comparison. The
corrected command selects the same 11,509 methods in 1,189 units and
builds model executables missing from the cache. It uses the existing
method timeout, inputs and profile. Successful results populate the
normal content-keyed store; this changes no T0 budget or check.

Host load initially fell from about 8 to 5.7, then rose to 37 on the
four-CPU host during the standalone smoke run. Continue with budgeted
T0 after the supporting run and low one-minute load, then one gate.
Record all tables unchanged in `docs/runs/M5.md`.

The one corrected standalone smoke run passes in **3,525.969 s**:
11,509 methods in 1,189 units all pass, 574,893 rows, zero failures,
unmodeled methods, errors or mismatches; 2,753 comparisons were already
memoized. The successful uncached comparisons now populate the normal
store. All timing and the exact summary are recorded in `docs/runs/M5.md`.

The first T0 retry also finishes only over budget, **60.4/60 s**.
Gradle tests are memoized, and every completed check passes. The cached
smoke read is cut at 37.5 s; host one-minute load rises from 8.57 before
the retry to 16.42 afterwards. Wait for a quieter host before the next
budgeted T0. No gate has run, and no budget or check has changed.

Reading `frontend/diff/.../Diff.java`, `runMethod`, confirms why a fully
cached smoke run still does work: object hooks generate their actual
inputs and hash those lines before looking up the result. The key also
includes the classpath, Lean package/runtime, tools, input recipe and
timeouts. `DiffCommand`'s affected selection changes the selected units,
not these dependencies. This task preserves that lookup and its sound
dependency keys; cached results are not a reason to skip input generation.

## Completion after the CPU-budget merge

The operator's continuation instruction supersedes the historical quiet-host
wait above. Preserved work was committed as `04b77243`: an initial T0
ended only over its old wall budget at 60.3 s, then the unmodified commit
hook's T0 passed at 59.5/60 s. The hook was not bypassed. `git merge main`
completed cleanly at `8ec30531`, bringing in M5-cpubudget.

One foreground `make t0` then passed: 110.7 s wall, 181.5 judged CPU s
against a 240 CPU-s share, factor 1.00, actual quota four CPUs; fixed
180 s wall limit respected. One foreground `make gate` passed: 1,068.8 s
wall, 2,161.8 judged CPU s against a 2,400 CPU-s share, factor 1.00;
fixed 1,800 s wall limit respected. Every step passed, no set exceeded
its cap, and nothing was cancelled. Host one-minute load observations
rose from 15.25 to 47.77; no budget, share or limit changed.

All 11,509 quick differential methods / 2,368,665 rows pass with zero
mismatches/errors; evidence 10,927/10,927 pass. Exact tables and probe
readings are retained in `docs/runs/M5.md`. Both required deep measurements
remain unchanged and were not repeated. M5-T8 moves to Done. The branch
diff against `main` changes build logic and documentation only, so the
conditional trusted-code review request does not apply. The separate
deep-test error-reporting follow-up remains outside this task.
