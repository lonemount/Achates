# M5-T1a: reconcile the approved text with main

Builder-trusted, 2026-10-09. Start: `ab9126e1`; main: `76f18d98`; common base: `07eef605`. The operator reported conflicts in the three owned specification files and the architect's `plan/M5-tasks.md`. This continuation imports only the documentation changes into the existing branch in ordinary commits, without a merge, a change to the plan or a change to `docs/reviews/M5-T1a.md`.

## Preservation

The two diffs from the common base were compared separately. Main supplies M5-T2a's JDK calls, ownership summaries, manifest and external-template rules; M5-T1-f2's CF1 to CF4; and M5-F4's intervening documentation edits. The approved constants text supplies the constants records, L38, constant roots, extraction and generated constant declarations. Neither implementation nor fixture activation changes.

The five overlapping regions are resolved by preserving main's paragraphs and placing the constants-specific additions across unchanged document anchors. Combining both edits in the same changed line would still conflict in a later merge, even if the result stated both rules.

- IR: the constants member and its class-holder exception are stated in 2.7, alongside its record. The constants validator table moves from 10d to 9a, with both normative references updated; main's JDK validator section keeps 10d. All five constants validator rules and examples are unchanged.
- Naming: main's module table, JDK imports and external-template paragraph remain intact. The constants section states the existing M5 exception for the literal-list length proof in `Consts`, and restates the contents that the constants table row had specified.
- Ownership: the complete approved M5 static-rule block is retained before the unchanged monitor paragraph. Main's external-write and historical static-rule paragraph remains intact after that anchor. Both the static path rules and the JDK write obligation therefore remain explicit.

An exact-line audit of additions from the common base found every nonblank main-added line in the reconciled files: IR 332/332, naming 181/181, ownership 91/91. All ownership lines from this branch are retained. Four IR lines are restated only for the section number or the combined call/class-declaration rule; two naming lines are restated in the constants section. The other branch-added lines are retained exactly. Each reconciled file passed a three-way `git merge-file -p --diff3` rehearsal against the common base and main with exit 0. This command was used on scratch files under `build/`, not as a merge into the worktree or index.

## Verification

`git diff --check` passed. The task acceptance and the one required gate were already run before approval and are recorded in `m5-t1a-text-round2.md`; the gate failed only over its budget and is not repeated under AGENTS.md and decision "M2-over-budget". This documentation synchronization requires foreground t0 and the operator-requested `git merge-tree --write-tree HEAD main` check on the committed reconciliation.

The first foreground `make t0` failed only over its wall budget, **60.9/60 s**, exit 2: content hash ok 3.1 s; Gradle canceled at 55.2 s; Lean ok 0.1 s. No test assertion failed. The same foreground Gradle command, `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, then completed successfully, exit 0. No file, test, comparison, count or budget is changed for verification. After waiting for the 1-minute host load to fall below 8, the foreground t0 retry began at load 7.35 and **passed, 10.7/60 s, exit 0**. Every step passed; no fixture or differential result was affected by these documentation changes. The commit hook must run t0 again.

The reconciliation is committed as `c87b1c97`, with `Role: builder-trusted`; its foreground commit hook passed t0, **16.4/60 s**. The staged role path check also passed.

On that commit, `git merge-tree --write-tree HEAD main` returned tree `8a9f710a969ed99da18dbe87c118eeae3699c414`, exit 1. Its only conflicted path is **`plan/M5-tasks.md`**, the architect's. None of the three owned files conflicts, and comparing each blob in that tree with `HEAD` confirmed identical bytes. Thus the later merge would make no further change to these reconciled files. Both the plan and `docs/reviews/M5-T1a.md` are unchanged from `ab9126e1`. No `git merge`, merge commit or push was performed. STATUS keeps M5-T1a in "Done this milestone" and records this completed continuation. A final ordinary commit records the result.

Before that completion-record commit, foreground `make t0` passed again, **11.2/60 s**, exit 0; every step was ok (Gradle reused its passing result for identical inputs). No code, fixture or comparison changed after the reconciliation commit.
