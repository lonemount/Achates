# M4-T2a initial merge and stop

Builder-trusted, 2026-10-06. Started at `2d99a4e3`, the approved round 5
of M4-T1c. Main at `b1adc8b1` merged without conflicts, using
`git merge --no-commit main` so that the first merge commit also claims
the task and goes through the required t0 hook.

No product code or golden was edited in this session. The initial
`make t0` failed only over its fixed budget:

| Step | Result | Wall seconds | Budget | CPU seconds |
| --- | --- | ---: | ---: | ---: |
| content hash of the checkout | ok | 1.4 | — | — |
| gradle test (tag fast) | OVER BUDGET | 57.5 | 57.5 | 0.0 |
| lake build AchatesExec | ok | 7.5 | 58.5 | 7.1 |
| total | FAILED, over budget | 61.0 | 60.0 | — |

The affected fixture build and golden checks and the smoke differential
were not reached. CLAUDE.md says to record a t0 failure outside the task
and stop. Only the cancelled Gradle command is completed alone
(`./gradlew -q test :frontend:cli:installDist`): it completed successfully,
exit 0. Saving the stop still goes through the normal pre-commit hook;
no hand rerun of the tier. The commit hook passed t0 in 21.9 seconds
(93 smoke methods passed, all memoized, 5,580 rows, no mismatch).

## Resume step 1

Read `plan/M4-tasks.md`'s M4-T2a step 1, `docs/ir-spec.md` 2.6, 3.2.3,
L19, L34 and 7.1, and M4-T1c's finding 13 (round 5). Inspect the JVMS
method resolution and selection rules before implementing them, and
write their API/spec notes. The existing M4 lifter remains opt-in:
the entry points without a dialect still use M3. Step 1 will make M4
the default alongside the active goldens it changes.

The current code has these unfinished parts:

- `Calls` lists static calls with M3 descriptors and L33 constructors;
  `Linking.linkedConstructor` still refuses narrow arguments.
- `World.known` drops classes whose records cannot be written and
  `analysed` counts only writable classes. Step 1 must retain all
  analysed classes in a complete class-path index, including classes
  whose names cannot be written, and propagate the two refusals in 2.6.
- `ClassSet.records` implements rules 1 to 3, with rule 4 explicitly
  assigned to this task.
- `World.writable` does not reject duplicate instance field names.
  Finding 13 requires both `TypeDup` (duplicate name and descriptor)
  and `TwoX` (same name, different descriptors) to return refusal or a
  model instead of reaching the validator with an invalid record.
  The IR's unique-name rule makes refusal the natural route; amend
  2.6's definition and add module tests. Do not edit reviewer fixtures.

After implementation, build fixtures and update active goldens, read
every diff, and list each changed pair and its construct in
`docs/notes/lift-m4-calls.md`. The test-writer and reviewer sessions
(steps 2 and 3) must run before step 4's evidence update, gate and
round-1 request. The activation and Done lines are step 5, after
round 1 is approved. This session has not requested review of the
unimplemented calls or activated any fixture.

## Resumed session, 2026-10-06

The person corrected the initial stop: the normal hook at `7f81454f`
passed, so there was no outside-task failure. Step 1 resumed and now
implements calls, dispatch, narrow-range links, the complete class-path
index, class-set rule 4 and finding 13. The full lifter/structure
acceptance passes. See `docs/notes/lift-m4-calls.md` for source notes,
the checks and the new resume point.

The active-golden attempt exposed a real prerequisite: this checkout's
checker still calls `M4Nodes.requireNoCalls` and stops at
`spec.CallStatic#pick(ZII)I`, naming M4-T2b. It wrote no golden.
M4 remains opt-in; the default switch, changed-pair list, independent
steps 2 and 3, formal round 1 and activation are still pending.
