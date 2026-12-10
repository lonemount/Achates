# M4-T2a — required main merge conflict

Builder-trusted, 2026-10-07. Resumed from
`96b92816ce117ef5003587c60a4d1fae0faf583e`; main is
`01a7e8bafd7547afbdb7b84df547acd348d9e166` (Merge M4-T4b).

## Stop and evidence

`git merge --no-commit main` reports a single content conflict in
`tests/fixtures/review/M4-T1a/README.md`, after line 66. HEAD appends
"Section 4 since the review of M4-T1c (round 2, 2026-10-06)": the
structurer handles the M4 block forms. Main appends "Since M4-T4b's
reviewer step (2026-10-06)": the emitter writes exactly the checker’s
accepted methods. Both notes describe distinct approved changes.
`Review4.java` and the other incoming files merge automatically.

M4-T2a step 1.1 in `plan/M4-tasks.md` requires: "A conflict is a stop:
run git merge --abort, then write under Needs a human." The reviewer
README is also outside the builder-trusted allowlist. Followed that
rule: `git merge --abort` exited 0, and `git status --short` was empty.
No conflict resolution, partial merge or incoming file was retained.

The main emitter prerequisite is now available; the merge conflict
supersedes the previous missing-consumer blocker. No default or golden
update was attempted without the merge. No product, fixture, pin,
promise, budget or governance path changed in this continuation.

## Continue after the conflict is resolved

The operator resolves/authorizes retaining both appended review notes.
Then resume step 1: merge main, implement M4-S2 item 13 (unspellable
exception names), switch both default dialect overloads to M4, build
fixtures, update/read the allowed active goldens and list each changed
pair with its construct. Independent test-writer step 2 and reviewer
step 3 must run before step 4 and formal round 1; activation is step 5
after approval. Finding 13 stays fixed/closed. NullField5's stale pin is
for step 3's reviewer, as the person specified. No Done lines or waiting
lines were changed.

## Verification on the restored tree

The acceptance command
`./gradlew :frontend:lift:test :frontend:structure:test --console=plain`
passed in 3 seconds, 23 tasks: 2 from cache and 21 up-to-date. This is
reuse of the exact-source lift/structure results, not a new M4-default
validation.

No new gate or deep run: the merge conflict is the explicit step-1 stop,
and the product tree is unchanged from the prior budget-only gate
recorded in `docs/notes/lift-m4-calls.md` (610.3/600s, every completed
step ok; not rerun). Step 4's gate and step 5's gate/deep remain pending.
The generator step is M4-genrun1/M4-genrun2's, not this task's.

Final explicit `make t0` passed in 6.9/60s, every step ok. Lint: 894
files valid, 0 errors, 1,031 waiting parts. Documentation-only affected
selection: 0 of 894 fixtures, no differential result affected. The
normal pre-commit hook remains enabled and runs t0 again; no hook or
verification file was changed or bypassed.

```
tier t0: step                                result          seconds   budget      cpu
content hash of the checkout                 ok                  1.3        -        -
gradle test (tag fast)                       ok (memoized)       0.0        -        -
install the achates command                  ok                  1.3     57.7      1.1
achates fixtures lint                        ok                  0.6     56.3      0.8
achates fixtures build (--affected)          ok                  0.6     55.7      0.8
achates fixtures list                        ok                  1.0     55.1      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     54.1      0.8
lake build AchatesExec                       ok                  0.1     58.6      0.0
achates diff --affected --profile smoke      ok                  0.3     53.4      0.5
total                                        ok                  6.9     60.0
```

Tables are retained in this allowed notes path for triage to transfer to
`docs/runs/M4.md`, which builder-trusted's allowlist excludes.
