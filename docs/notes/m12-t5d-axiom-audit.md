# M12-T5d: discard recovery axioms from rejected certificates

2026-11-08, builder-trusted, lane S1 (cores 12–15), 16 GB, nothing timed.
The worktree was clean at `28b50f28d` before the task was claimed.
Stage acceptance remains `c51467a00`; the prover's products remain
`28b50f28d`. No statement, audit, allowlist, script, fixture or limit changes.

## Cause and exact evidence

This is an automation error in two owned helpers, not a test-form or
listing-collection error. The unchanged listing
(`scripts/check_statements.lean:317,334,416`) imports the modules, enumerates
their declarations by module, and calls `Lean.collectAxioms` for each.
The original listing has these lines:

```text
18538–18540: cha_call_tv depends on Classical.choice, Quot.sound, propext
18546: axiom StageFourBoundaries.cha_call_tv._proof_1_3 StageFourBoundaries.cha_call_tv._proof_1_3
28525: type StageFourBoundaries.cha_call_tv._proof_1_3 Eq Bool (Sem.Tv.valueClassGuarded StageFourBoundaries.chaDoc <lit>) Bool.true
```

An import probe reads both `env.find?` and `env.checked.get.find?`:
the auxiliary is `axiomInfo` in both, and its collected dependencies include
itself. The parent is a checked theorem with only the three standard axioms.
The declaration really is an axiom; changing the collection would hide it.

All **112 refused declarations** are self-pairs. Grouping their listed types:

| Rejected equation's query | Count |
|---|---:|
| `Sem.Tv.valueClassGuarded` | 85 |
| `Sem.Tv.noValueClassesGuarded` | 23 |
| `Sem.Tv.ownerHasNoChildren` | 1 |
| `Sem.Tv.mutableOwnerGuarded` | 1 |
| `Sem.Tv.valueLayoutGuarded` | 1 |
| `Sem.findMethod` (an `Option MethodRecord` equation) | 1 |

There are 136 self-pairs in total: the remaining 24 are the existing
`bv_decide` certificate axioms, admitted by the unchanged name-and-type rule.
No parent theorem depends on a refused auxiliary: the attempted proof was
discarded and the actual Boolean outcome or original lookup route used.

## Inspected pinned Lean APIs

Read the installed **v4.34.1** source under
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`:

- `Lean/Meta/AppBuilder.lean:574–579`, `mkDecideProof`, constructs an
  `of_decide_eq_true` term with an expected-type hint. Constructing it does
  not certify that the closed proposition is true.
- `Lean/Meta/Tactic/AuxLemma.lean:43–85`, `mkAuxLemma`, allocates a `_proof`
  name and calls `addDecl` before caching a successful declaration.
- `Lean/AddDecl.lean:156–218`: synchronous declaration checking still uses
  a provisional environment. On rejection, `doAdd` calls `addAsAxiom`, which
  installs a recovery axiom with the rejected declaration's name and type,
  then rethrows. Catching that exception does not undo the environment.
- `Lean/Util/CollectAxioms.lean:32–67,119–155` collects dependencies from
  the checked environment, records an axiom's own name, and exports those
  dependencies for imports. The listing is reporting this correctly.
- `Lean/Util/MonadBacktrack.lean:62–68`, `commitIfNoEx`, restores state on
  an exception and rethrows. `Lean/Meta/Basic.lean:620–630` and
  `Lean/CoreM.lean:407–411` confirm that Meta's snapshot includes the Core
  environment and restores it along with backtrackable elaboration state.
  It does not reset consumed heartbeats.

`ValueGraph.closedEquation?` tries checked Boolean equations, including a
positive candidate before a negative result. `MethodLookup.checked?` tries
an equation against the expected complete method record. Both disable
asynchronous checking and catch a failed `mkAuxLemma` without restoring
state. Thus a false candidate leaves precisely the recovery axiom above.
The lookup instance comes from the unchanged negative control in
`MethodLookupRegression.checked_selection`.

A minimal probe of the actual helper, with `trace.addDecl` enabled:

```lean
let before ← getEnv
let result ← AchatesProof.Tv.ValueGraph.closedEquation?
  (mkConst ``Bool.false) (mkConst ``Bool.true)
-- result.isNone = true, yet the pre-repair environment has a new
-- _example._proof_3: elaborator=axiomInfo, kernel=axiomInfo,
-- collected axioms=[_example._proof_3]. The addDecl trace reports failure.
```

This reproduces the issue without a `#guard_msgs` command or a failing
theorem. The test's form is not the cause.

## Why M12-T5c had none, and repair

At first-parent `38cb1e4f1` (Merge M12-T5c),
`git grep -n mkAuxLemma 38cb1e4f1 -- lean/AchatesProof/Tv` has no matches.
Its `ValueGraph.layout?` reduces the query and returns an inline expected-type
hint only for a true result; `MethodLookup.lean` does not exist there.
The stage-4 certificate helpers introduced the failed declaration attempts.
Existing tests can therefore acquire recovery axioms without changing their
statements: for example, `AutoStoreFoundation.field_forest_both` has the
same statement on both trees but gains one refused auxiliary on stage 4.
The prover's passing M12-T5c audit is recorded in
`docs/notes/m12-t5c-axiom-audit.md` (15,466 declarations).

Wrap only each helper's synchronous `mkAuxLemma` operation in
`commitIfNoEx`. A success still retains its kernel-checked theorem and cache;
a failure restores the environment before the existing catch returns `none`
or propagates the existing heartbeat/recursion exception. Candidate order,
fallbacks, comparisons and statements stay the same.

Regression checks assert that a rejected Boolean equation and a rejected
method record add no declaration. They also check that a successful
certificate remains a checked theorem and is reused after rejection.
All existing theorem statements and negative controls are preserved.
The focused helper build and extracted regressions pass.

## Validation

The dedicated full Tv.Tests command ran once in the foreground, alone on
S1: `taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.Tests`.
It failed only at the two new environment guards (876.971929 wall /
998.956460 CPU s, peak child 5,074,424 KiB). No other test failure was
reported; four existing unused-variable warnings remain. The errors at 19731 and
20192 both named the already realized declaration
`AchatesProof.Tv.Tests.RegionWalk.DivLoopProbe.loop.fixpoint_induct`.
Owner: this task's new regression oracle, not an outside failure.

Inspected `Lean/Environment.lean:734–735,1138–1146`: `constants` returns
the kernel constant map, while `Environment.contains` defaults
`skipRealize := true`. The original guard iterated the first view but tested
membership in the second, falsely identifying an existing realized theorem
as a new declaration. `Lean/Elab/PreDefinition/PartialFixpoint/Induction.lean:115–119`
creates these induction principles through `realizeConst`.
Correct the guard by snapshotting the kernel constant map before the attempt
and comparing membership in that same map afterward. It still rejects
**every** added declaration, without a name/kind exception or a weaker rule.
A focused partial-fixpoint probe confirms membership
`map=true, default contains=false, contains(skipRealize=false)=true`, and
both corrected extracted regressions pass with that realized lemma present.

Then `taskset -c 12-15 make proofs` ran once, alone in the foreground:
**pass, all nine steps**, 930.237022 wall / 1119.231229 CPU s,
peak child 5,789,540 KiB. Its library step successfully rebuilt full Tv.Tests
with the corrected guards (818 s reported by Lake), then completed the library
(253 jobs). All nine generated models match the emitter; ProofRegression
builds (265 jobs). No separate full-test rerun was needed.

The unchanged audit reports **21,859 declarations, 12,804 using standard
axioms, zero refused**. Exactly 112 declarations disappear from the old
21,971. All non-certificate self-pairs are gone; the remaining 24 are the
existing `bv_decide` certificates, with 48 native-dependent declarations
admitted by the same name-and-type rule. `audit-axioms: ok`.
The statement check reports 12 statements, 12 witnesses, four templates,
54 IR entries and 54 Sem.tv theorems; `proofs: ok`.

No outside failure or MutationNativeTrace stop.
No stage acceptance or review-set rerun; the reviewer next updates its
stage-4 pins, with the final-source tv-build and lane-T gate remaining
separate stage sessions.

Explicit `taskset -c 12-15 make t0` passes: wall 43.0 s, C=50.4 s,
factor 1.70, judged 29.6/240.0 CPU s. Every row is ok; no cold Gradle
limit, real test failure or MutationNativeTrace stop. The commit uses the
normal hook, which runs t0 again.

Raw evidence stays untracked. The original listing is copied before the
unchanged proofs command regenerates `build/proofs/listing.txt`; its checksum
matches the prover's recorded listing. The probes run through
`bash scripts/lake.sh env lean <absolute-probe-path>`; the full commands are
above. Timing JSON files alongside the logs retain the commands and metrics.

| Evidence | Bytes | SHA-256 |
|---|---:|---|
| `build/m12-t5d-axiom-audit/before-listing.txt` | 2,043,144 | 54da67bb02c151e5aa5a6ed321c603307cf7546ff66b2e571c91b50fc5ace495 |
| `build/m12-t5d-axiom-audit/inspect-before.log` | 9,990 | 83018a5e37eceae98b6c3881b903c27025b69c633adefe3a872a166d9d377a5f |
| `build/m12-t5d-axiom-audit/targeted-realized.log` | 56 | 6e275d31274de859b9ee53ddf4c54bf32f11d3b4832d54a29a2d83ebe3d7b4c4 |
| `build/m12-t5d-axiom-audit/tv-tests.log` (initial guard failure) | 56,818 | b287e2eaa0eee91256d80f2e241ffcc197ffbc82b5a4311ee44fe85e7453192a |
| `build/m12-t5d-axiom-audit/make-proofs.log` | 97,733 | bc556e00a90d57c0f45644562abef701bc099de06372f3afaf95395aff46d613 |
| `build/proofs/listing.txt` (passing) | 1,981,405 | c3ea8065a0c41c21ec7a4c8df5e84571f8089886e0869775f1e84df64372d11c |
