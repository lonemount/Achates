# M5-mutdeep-f5 — summaries and Lake refusals

Builder, 2026-10-11, branch from main `1fccaac1`. Task, MC6 and decision "M5-mutdeep-f2, round 5's form", items 7–8 and table V were read with `git show` from M5-mutdeep-f2 `1b37f6d7161234410ea46cc0f1cd4f00b72f0ca6`; those plan additions are not yet on main. F7 (review round 4) and N17 (round 3) are the motivating findings. PLAN §10.3 governs memoization and budgets.

## Report and API findings

- `ConformanceCommand.report` closes with `<n> operation(s) run, <f> failed`. `Report.print` in the differential closes its method table with the complete methods/units/pass/fail/not-modeled/error/rows/mismatches/memoized line. A following timeout/crash line and mutation-result rows mean that this summary need not be the final output line.
- `EvidenceCommand` prints the methods/pass/pending/fail/milestone/differential-results line only after judging methods. Its earlier header/build errors have no such summary. Its exit can also reflect golden-file differences with zero failed methods; that exit cannot establish a mutant catch under this task and is now a harness error. Pending methods preserve the existing suite's successful reading when its fail count is zero.
- `LeanBuild.lake` reads the merged streams before waiting. Classification must use all those bytes, before the 3,000-character displayed tail: an earlier signal line must defeat a later positioned type error. A process-start/read failure and an interrupted wait also need an L2 prefix so that Diff's unit-error path cannot lose their kind.
- P11–P13 establish the pinned Lake's failed-module header and positioned errors; N17 records two actual Lean exit-139 errors under load. Round 4 additionally records exit 1 by itself, an error followed by exit 137, torn-object exit 139, missing imports, cycles, a late import and recursion-depth errors. `frontend/cli/src/test/resources/achates/cli/lake-reports/README.md` documents each copied record and the exact expansion of the compact reports. No new crash/load probe was run and no fixture was edited.

## Implementation boundary

`suiteOutcome` validates the full summary, nonzero judged count, consistent counts and matching exit before one(), judge, judgePatch or a control accepts an outcome. Duplicate summaries and numeric overflow fail closed. A pack's `L2: \`lake …` message takes precedence over every suite result. Rewrites keep their further place/error rules; patches keep their changed-part and F3/F4 checks; errors before any run no longer catch solely by a part line. Controls return 2 on every result except a validated pass, before storing anything.

LeanBuild's classifier and RunCatalog's temporary copy apply the same L1 form. Each failed module needs its own positioned error before the next job or Lake's failures-list trailer. A process-exit line, a nonmodule failed job, a global error or an unknown failure is L2. Root builds and proof suites retain verdicts only for L1. The suite's own crash/timeout rows remain catches by error, as N6 requires.

Only the verdict memo moves (RunCatalog's source and the whole checkout are in its key). No differential, conformance or evidence result-hash class changes. M5-T6a/M5-T6b's records stand; no catalog mutation or deep measurement is repeated. The task changes no trusted/review-triggering path and requests no reviewer step.

## Validation

Claim: foreground T0 passed W28.5 s, C/f39.5/240.0 CPU s, Q4/1, f1.00; claim hook passed W8.6 s, C/f10.0/240.0 s. First self-test passed; initial LeanBuild acceptance passed before the process-start and trailer-boundary additions. Final acceptance: five LeanBuild tests pass (BUILD SUCCESSFUL in 1m7s); self-test all checks pass, W3.159 s, U+S7.427 s.

Cold implementation T0: every check passed, but C/f250.7/240.0 s, W105.8/180 s; budget-only, so repeated warm as the hook requires, with no load wait or budget/input change. Warm implementation T0 and implementation hook pass, W36.4 s, C/f103.2/240.0 s. Implementation commit: `85bbc22c`.

The single foreground gate on that clean commit **PASS, exit 0**: W596.9/1800 s, C/f1825.3/2400.0 CPU s, Q4/1, f1.00. All 105 check rows and 83 review sets pass (65 fresh, 18 memoized); no cap failure, cancellation, unstarted step or wall-limit termination. Quick differential 14,157/14,157 and 2,797,659 rows, zero mismatches/errors; conformance 125/125; evidence 12,239/12,239 and 1,884 stored results equal; determinism 1,227 fixtures. Host one-minute load: 3.57 at start; sampled 12.35 and 10.52 during work; 2.10 after completion. No rerun. Full output summary/table/probe readings and scoped/T0 timings: `docs/runs/M5.md`, "M5-mutdeep-f5 — suite judgements and Lake refusals". STATUS moves the task to Done for the operator; no review-triggering path changed.
