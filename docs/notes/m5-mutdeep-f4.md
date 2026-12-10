# M5-mutdeep-f4 — whole-checkout mutation memo key

Builder, 2026-10-11, branch `M5-mutdeep-f4`, base `7e38beba`.

The task section and decision are not on the base. Read from branch
`M5-mutdeep-f2`: `plan/M5-tasks.md`, "M5-mutdeep-f4";
`docs/decisions.md`, "M5-mutdeep-f2, round 4's form", item 2;
`docs/reviews/M5-mutdeep-f2.md`, round 3 F5; and
`tests/fixtures/review/M5-mutdeep-f2/tools/Key3.java`.
This implements PLAN §10.3's whole-dependency memoization rule.

## Listing and STATUS

`codeKey` now runs `git ls-files -z -co --exclude-standard` without a
pathspec and hashes the resulting paths and file bytes with the existing
`hashFiles`. The NUL-delimited listing preserves spaces and newlines in
filenames. Both tracked files and untracked files that are not ignored are
listed; git metadata is absent. Committing an untracked input with unchanged
bytes leaves the file key unchanged. Ignored untracked output changes no key.
The self-test demonstrates these properties in a temporary independent
repository and deletes it afterwards.

`CODE_ROOTS` and `statusKey` are removed. Regression pins, documentation,
plans, and the entire STATUS file now participate. The harness has no second
milestone parser. The self-test covers F5's paragraph token and two-space
token line, including changing M5 to M6 on the latter, and ordinary STATUS
body edits. Entry fields, tools, tier, patch and equivalence-proof keys and
verdict rules are unchanged. No trusted path or fixture is edited.

Records change the key too. Resume and join before writing the run's record;
C1's step 3 must use step 2's unchanged worktree or its report, as the decision
says. Old memo entries miss after the runner changes. M5-T6a and M5-T6b's
records stand under the decision; no catalog or deep run was repeated.

## Checkpoint validation

- `bin/achates mutate --self-test`: all checks pass; wall 2.001 s,
  shell user + system 5.941 s. Output: `RunCatalog self-test: all checks pass`.
- `./gradlew -q -Pachates.t0=true :frontend:cli:test --tests achates.cli.MutateCommandTest`:
  exit 0, all five tests pass, no failure/error/skip; wall 4.538 s,
  shell user + system 1.236 s (Gradle daemon work is not included in that CPU).
- Claim commit's normal hook T0: PASS, wall 42.6 s, C/f 53.9/240.0 CPU s,
  Q 4/1, factor 1.00. All steps pass. The first claim-hook attempt failed
  because the runner was edited while the hook was still testing it:
  `statusKey`'s callers remained during compilation. This task-local partial
  edit was completed before the passing retry; wall 83.9 s,
  C/f 121.1/240.0 s for the failed attempt. No hook was bypassed.
- Implementation checkpoint `0f7b8faf`'s normal hook T0: PASS, wall 10.0 s,
  C/f 12.2/240.0 CPU s, Q 4/1, factor 1.00; all steps pass.

The implementation and scoped checks precede the timed gate. The operator's
condition is a first-parent main log entry `Merge M5-cpubudget-f3` among the
last 15 commits. Until that entry exists, no gate is started. Once it exists,
run `make gate` once in the foreground without a load wait, retain its full
table in `docs/runs/M5.md`, then record Done if the result counts. A real
failing row stops the task; a budget-only gate is retained without rerun.

## Foreground wait and stopping point

The wait ran from 18:18:22 to 18:33:22 UTC on 2026-10-11: six checks at
150-second intervals and a final check, fifteen minutes in all, with the
individual foreground sleeps bounded at 50 seconds. Each check read
`git log --first-parent --oneline -15 main`. All seven lacked
`Merge M5-cpubudget-f3`; main's head remained `7e38beba Merge M5-T1-f1`.

As the operator instructed for this condition, the session stops with the
implementation checkpoint committed. No gate was started and no task Done
line was added. STATUS records the exact continuation: after the required
merge appears, one foreground `make gate` without a load wait, its full table
in `docs/runs/M5.md`, then the result and Done line if it counts, with a normal
T0-hook commit. A real failing gate row is recorded and stops the task.

## Completion in the operator's slot

2026-10-11: the operator supplied the slot, four cores, unconfined with
priority, and directed no wait for host load. Main now has both required
merges: `c411e1af Merge M5-cpubudget-f3` and `4e84e4ab Merge C1-S1`.
The checkpoint `0f7b8faf` stays unchanged under decision
"M5-mutdeep-f2, round 5's form", item 8 (read on `M5-mutdeep-f2`):
F7 on main belongs to M5-mutdeep-f5.

Main merged cleanly at `4b95011c`. The STATUS diff adds only this task's
own entry; no unrelated union-restored line needs a cleanup commit.
The rule-5 Gradle command passed in the foreground. The normal merge hook's
T0 then passed (W10.1 s, C/f12.4/240 CPU s, Q4/1, f1.00).
Post-merge `bin/achates mutate --self-test` passed all checks.

The single foreground `make gate` passed, exit 0:
`total ok wall=564.5 budget=600 limit=1800.0 C=1616.1 f=1.00 judged=1616.1 Q=4/1 S=2400.0`.
All 106 checks and 83 reviews pass (65 fresh, 18 memoized), no cap failure,
cancellation or limit termination. Full emitted table and probe readings:
`docs/runs/M5.md`, "M5-mutdeep-f4 — completion in the operator's slot".
Quick differential 14,157/14,157, 2,797,659 rows, zero mismatches/errors;
conformance 125/125; evidence 12,239/12,239, all 1,884 stored results equal;
determinism 1,227 fixtures. No gate or deep/catalog rerun.

STATUS moves this task to Done. `git diff --name-only main...HEAD` has
no trusted component, fixture/expected, ProofRegression or bridge change,
so no conditional review request is needed. The operator owns
`ops/finish M5-mutdeep-f4`; no push.
