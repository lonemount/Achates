# M4-T2a round 4: required main merge stopped

2026-10-07, builder-trusted. Starting HEAD: `3decf5d6`; main:
`b976acc4`. The person's round-4 instruction authorizes F13 only, the
reviewer's tested major-version boundary in all four places (Dispatch
included), and a separate builder refresh of the two stale M3-T18
mutation patches. It requires merging main first.

## Conflict and stop

`git merge --no-commit main` fails with one content conflict:
`tests/fixtures/review/M3-T6/tools/attribution.txt`, at the `Instance`
and `Pending` evidence pins after line 57. Main's M4-T6 review replaces
pending checks with pass/fail checks; this branch's M4-T2a reviewer step
also changes the instance method's manifest verdict. Main pins a rejected
instance method and its header contradiction in its M3 scratch root;
this branch records that the M4 lifter/checker accepts it. Neither side
alone incorporates both changes to the reviewed behavior.

This conflict is already anticipated in the branch's
`tests/fixtures/review/M3-T6/README.md`, "Checked on a scratch copy":
"`tools/attribution.txt` already conflicts with `main` on the `Instance`
and `Pending` lines: a reviewer's merge".

`plan/M4-tasks.md`, M4-T2a step 1.1, says: "A conflict is a stop: run
git merge --abort, then write under 'Needs a human'." `CLAUDE.md` also
forbids builders from editing fixtures. The round-4 authorization names
the trusted F13 repair and mutation-patch refresh, not a change to these
independent evidence verdicts. Ran `git merge --abort` successfully;
`git status --short` was empty afterwards. No incoming merge content,
conflict resolution or product change was retained.

## Resume

A reviewer must merge main and derive the conflicting evidence pins
from the combined contracts and scratch run, preserving both sets of
reviewed checks. Then resume the already authorized round 4:

1. Apply the F13 major-version test (`>= 53`) at
   `ClassPath.moduleDescriptor`, `World.index`,
   `World.analysed`/`analysedClasses`, and Dispatch's concrete receivers.
   Below 53, retain the class and its overrides despite `ACC_MODULE`.
2. Apply the prepared constructor-context refresh from
   `docs/notes/m4-t2a-round3-mutant-context.patch` if the two mutation
   patches remain stale. The person has authorized this separate builder
   scope; no further scope approval is pending.
3. Run the unchanged `tests/fixtures/review/M4-T2a/run.sh` (the tested
   repair gives 67 ok / zero FAIL) and unchanged M3-T18 patch judge;
   run the acceptance command and one foreground `make gate`.
4. Record the results and set `docs/reviews/M4-T2a.md` to
   `status: requested (round 4)`; run `make t0` and commit. Step-5
   activation and Done lines remain after approval.

No round-4 acceptance set or gate was run: the merge-first prerequisite
failed before the F13 repair. No review request, Done line, waiting line,
fixture, golden, evidence result, mutation patch, budget, promise or
governance file changed. The prior round-3 review status remains rejected.

## Commit verification

Explicit `make t0` passes, exit 0, **9.6/60 s**. Every step is ok;
Gradle reuses its exact-source memo. Fixture lint: 965 files valid, zero
errors, 1,425 waiting parts. The documentation-only affected selection
is empty (zero fixture builds/goldens, no differential result affected).
The normal pre-commit hook remains enabled and runs T0 again. This
continuation changes only this note and STATUS.md.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  4.2     57.9      1.2
achates fixtures lint                        ok                  0.6     53.6      0.8
achates fixtures build (--affected)          ok                  0.6     52.9      0.9
achates fixtures list                        ok                  0.7     52.3      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     51.5      0.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  0.3     50.8      0.5
total                                        ok                  9.6     60.0
```
