# M3-T4b: the first commit (the merge of `main`) could not be made by builder-trusted

Written by builder-trusted, 2026-10-04, on branch `M3-T4b` (`a52aef6`, M3-T1c's approved tip; `main` at `d04388b`). Decision "M3-integ" item 3 and `plan/M3-tasks.md` (M3-T4b, "The branch and its first commit") say what the first commit is. This note says what was tried, what the merge looked like, and the one thing that stops it.

## What was done, in the order of the plan

1. `git merge --no-commit --no-ff main`: **no conflict** (`STATUS.md`, `docs/decisions.md`, `plan/M3-tasks.md` and `tests/fixtures/CATALOG.md` auto-merged; 1,235 files differ from `a52aef6`).
2. `bin/achates fixtures build --out build/fixtures` (532 built, 0 errors), then `bin/achates fixtures golden --update`: **25 documents changed, all of them manifest goldens, none of the IR or Lean goldens** (532 documents, 2,660 modules equal). The 25 paths equal the list of decision "M3-integ" name for name (compared with `sort`/`diff`): `assembler` 8, `javac` 8, `ecj` 5, `kotlinc` 4. The diffs read as the decision says: `Refuse#arrays([I[I)I` and `#v()V` are `ACCEPTED` now (`returns: value` and `void`, `assumes` with `nonnull`/`unshared`/`disjoint` for the arrays), and the lists of the `Unsup*` and `Refuse` methods lose the reasons the lifter no longer gives (`UNSUPPORTED_INSN:astore`, `areturn`, `UNSUPPORTED_TYPE:V`).
3. The two `STATUS.md` marks (the "Needs a human" item "Operator: M3-T1c needs three more sessions" and the last sentence of the M3-T1c review line) were made, and then discarded with the merge: they are four lines of text, redone in the commit that makes the merge.
4. `make t0`: **FAILED**, 60.3 s (the Gradle step 58.5 s of 58.4, a cold worktree), `lake build AchatesExec` ok. One test failed, over every module (`./gradlew test --continue`: 168 tests in `:frontend:cli`, 1 failed, nothing else in any module):

   `EvidenceJudgeTest > monitorEvidenceNeedsAnActivationThatShowsTheSharingTheCodeNames()`, `frontend/cli/src/test/java/achates/cli/EvidenceJudgeTest.java:155`, `assertTrue(shows.failed())`.

   The rest of t0, by hand: `bin/achates diff --method all --affected --profile smoke` **ok** (4,701 methods, 4,701 pass, 0 not modeled, 0 mismatches, 364 s), `fixtures golden` equal after the update.

## Why the test is red, and why builder-trusted cannot fix it

- The test was written by M3-T6's builder while the lifter did not lift arrays. Its fixture `Own1` is `verdict: REJECT`, `reason: ALIAS_STORE` on `static void store(int[][] a, int[][] b) { a[0] = b[0]; }`, and line 154 says "the reasons of this method are not what the checker says (it does not lift arrays yet)", so `shows.failed()` is `true` there. With M3-T1c's lifter and M3-T3c's checker the method lifts, and the checker says exactly the header's reason.
- **Probe** (a scratch root `build/m3-t4b/probe1/`, the fixture text of the test, `achates fixtures build` and `fixtures golden --update --root` on it): the manifest says `ownership.Own1#store([[I[[I)V` `REJECTED`, `[{"code":"ALIAS_STORE","line":17}]`. The header's reason equals it, so the part has no problem and does not fail. The test's expectation is the old state, not a monitor or checker fault.
- `frontend/cli/**` is not in builder-trusted's paths (`agents/paths.toml`), so the fix is not this role's, and no commit that carries it from this role passes `scripts/check-role-paths.sh`. CLAUDE.md: a commit gets past the hook by `make t0` passing and by nothing else; a failure outside the task goes to `STATUS.md` and the session stops. Decision "M3-integ" item 3: "any other change or conflict stops the merge (`git merge --abort`) and goes under 'Needs a human'". The merge was aborted (`HEAD` is `a52aef6`, the tree clean).

The change the test needs (for the role that owns it; not applied): lines 154 and 155 state the old state, so after the lifter they become a check that the part has no problem, for example

```java
// M3-T1c's lifter lifts arrays: the checker says REJECTED, ALIAS_STORE, which is the header's reason
assertEquals(List.of(), shows.problems());
```

(`Judged.problems()` is used the same way at line 82 of the file on `main`; the file does not exist on this branch until `main` is merged.) Whether the rest of the method (`Own2`, `Own3`, `Own4`) still holds on the merged tree is not known: the failing assertion is the first in the method, and the others did not run. The builder who changes it runs the test.

## A second finding, not in the decision: the pinned evidence results

M3-T6 merged after the decision's base (`045e858`), so decision "M3-integ" did not count `tests/fixtures/expected/evidence/`. On the merged tree `bin/achates evidence --all` (no `--update`, 22 s, exit 1) says:

- **4 methods fail**: the four reviewer headers that decision "M3-integ" item 5 leaves to the review (`review/M1-T1a/Refuse#arrays([I[I)I` and `#v()V`, `review/M2-T2b/NopCallee#voidCallee(I)V`, `NopDead#nopBesideRefused(I)I`: "the header says REJECT ..., the manifest says ACCEPTED"). Plan: the gate may be red there. But note that **the gate step `evidence --all` is red there too, and the plan's list of allowed red checks names only `review fixtures: M3-T3c` (check 3), `Deferred` and the re-emitting sets**: the architect should add the gate step `evidence --all` to that list or settle the four headers before the gate.
- **17 pinned results differ** from the ones `tests/fixtures/expected/evidence/` holds: `assembler/java/spec/UnsupJsrRet`, `assembler/review/M2-T1a/Refusals`, `assembler/review/M2-T1e/Shape`, `Unsup{Lambda,MethodRef,TryCatch,TryFinally,TryResources}` under `javac` and `ecj`, and `Unsup{Lambda,MethodRef,TryCatch,TryFinally}` under `kotlinc`. They follow from the 25 manifests (the same fixtures, `reasons` shortened) and `achates evidence --all --update` would write them. That path is in builder-trusted's allowlist, but the decision names only the 25 manifests ("Anything else is a stop"), so this role did not write them; the architect decides.
- **3 results are stale** (`NopCallee`, `NopDead`, `javac/.../Refuse`): the parts fail, so no result is written until the headers are derived again.

`--update` for the 17 was not run.

## How to make the first commit (the redo takes minutes)

> **Superseded** (architect, 2026-10-04; decision "M3-integ-merge"). Follow `plan/M3-tasks.md` (M3-T4b, "Amended at M3-integ-merge"), not the commands below. That paragraph differs from them in three ways:
> - the untrusted `builder` makes the commit;
> - it merges `main` at `473959a`;
> - it also writes the 17 evidence results, with the twelve fixtures named. `evidence --all --update` would delete the three stale results.

The state to reach is the plan's: a commit that merges `main`, with the 25 manifests rewritten, the two `STATUS.md` marks, `make t0` green. It needs a role that may write `frontend/cli/src/test` and `tests/fixtures/expected/**` and `STATUS.md`, which is the untrusted `builder` (its allow is `**`; none of these paths is in its deny list), or a decision that moves the test's fix elsewhere:

```
git merge --no-commit --no-ff main
bin/achates fixtures build --out build/fixtures
bin/achates fixtures golden --update        # exactly the 25 paths of decision M3-integ; nothing under ir/ or lean/
# the two STATUS.md marks (plan/M3-tasks.md, "The branch and its first commit", step 3)
# frontend/cli/src/test/java/achates/cli/EvidenceJudgeTest.java: lines 154-155 as above
make t0
git commit -m 'M3: emit: merge main into M3-T4b (M3-T1c'"'"'s lifter with M3-T3c'"'"'s checker; 25 manifest goldens written again)'
```

The merge will then be the branch's second commit (the first is the commit that carries this note and the claim). The review request's range `<merge>..M3-T4b` and the merge's own changes `git diff <merge>^2 <merge> -- tests/fixtures/expected/manifest/` do not depend on its place; they must be written with the merge's real hash.

The 17 evidence results are a separate question for the architect (above). Everything else of M3-T4b (the emitter, `Deferred`, `docs/naming.md`, the Done lines, the review request) starts after the merge and is not begun.
