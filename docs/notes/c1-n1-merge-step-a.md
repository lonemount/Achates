# C1-N1: builder merge step (a)

Builder, 2026-10-20, branch `C1-N1`, lane L2 (cores 9,11, quota two
cores). Only step (a) of the operator's role-ordered merge is authorized
in this session.

## Prerequisite and restoration

The preceding lane-T stop is committed at `630970a00`, including
`docs/notes/c1-n1-lane-t-stop.md`. The starting worktree was clean.
Current main is `fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041`.

Ran exactly:

```sh
git checkout main -- mutation/patches/lift-const-d4-all-fields-not-fixed.patch
```

Ordinary commit `5ad648017d6f2a561757cf6a2518c8490dac2b89` contains that
restoration and the step's claim in STATUS.md. The patch's blob is
`b6dc4b7d25387ba91032422e814371cea8b9f940` on both the branch and main;
`git diff --exit-code HEAD main -- mutation/patches/lift-const-d4-all-fields-not-fixed.patch`
exits 0. This temporarily removes the C1-N1 port; `69b8ded8` retains
that port for the builder's step (d), after the trusted merge.

## Preview after the restoration commit

At HEAD `5ad648017`, ran
`git merge-tree --write-tree --name-only HEAD main`.
Exit 1 is expected for the remaining content conflicts. Complete output:

```text
0c546b4e3fe55cbd7085c90bc98c7f69e7543b03
frontend/lift/src/main/java/achates/lift/Lifter.java
frontend/lift/src/main/java/achates/lift/Refusal.java
frontend/lift/src/test/resources/catch-census.txt
tests/fixtures/review/M5-F3b-f3/tools/plants.txt
tests/fixtures/review/M5-F3b/expected/changed-lines.sha256

Auto-merging STATUS.md
Auto-merging frontend/lift/src/main/java/achates/lift/Lifter.java
CONFLICT (content): Merge conflict in frontend/lift/src/main/java/achates/lift/Lifter.java
Auto-merging frontend/lift/src/main/java/achates/lift/Refusal.java
CONFLICT (content): Merge conflict in frontend/lift/src/main/java/achates/lift/Refusal.java
Auto-merging frontend/lift/src/test/resources/catch-census.txt
CONFLICT (content): Merge conflict in frontend/lift/src/test/resources/catch-census.txt
Auto-merging tests/fixtures/review/M5-F3b-f3/README.md
Auto-merging tests/fixtures/review/M5-F3b-f3/tools/plants.txt
CONFLICT (content): Merge conflict in tests/fixtures/review/M5-F3b-f3/tools/plants.txt
Auto-merging tests/fixtures/review/M5-F3b/expected/changed-lines.sha256
CONFLICT (content): Merge conflict in tests/fixtures/review/M5-F3b/expected/changed-lines.sha256
```

The named conflicts are exactly builder-trusted's three files and the
reviewer's two files from the operator's brief. There is no mutation-patch
conflict and no additional conflict. This is a preview only: it changes no
index, worktree or branch.

## Validation

Before the restoration commit:

- Required foreground
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  PASS, exit 0, quiet output; no MutationNativeTraceTest stop.
- Standalone foreground `make t0`: PASS, exit 0, `total ok`;
  W9.7/180 s, budget 60 s, C10.9 CPU s, f1.00,
  judged 10.9/120 CPU s, Q2/1.
- Restoration commit's unchanged hook: PASS, `total ok`;
  W7.8/180 s, C9.3 CPU s, f1.00, judged 9.3/120 CPU s, Q2/1.

After the final STATUS.md edit, before the record commit:

- Required foreground root Gradle command again: PASS, exit 0, quiet
  output; no MutationNativeTraceTest stop.
- Standalone foreground `make t0`: PASS, exit 0, `total ok`;
  W8.9/180 s, C10.6 CPU s, f1.00, judged 10.6/120 CPU s, Q2/1.
- The record commit also runs the unchanged pre-commit hook's T0;
  it must pass. No hook bypass or files hidden from its run.

## Handoff

Step (b) belongs to the reviewer on this branch, after checking these
step-(a) commits: restore the reviewer's two files to main's bytes.
Then builder-trusted owns step (c), the builder owns step (d), and the
reviewer owns step (e), before lane T's gate.

C1-N1 remains in Tasks in progress. This session performs no actual merge,
gate, affected deep, Done move or review request. The existing review
document and its Step before round 1 remain untouched. No trusted source,
fixture, reviewed pin, budget or governance file changes.
