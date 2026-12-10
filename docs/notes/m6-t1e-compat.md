# M6-T1e: builder compatibility step

2026-10-20, builder, lane L2: effective cpuset `9,11`, quota `200000 100000`.
Scope: the mutation patches and this record. No trusted source, catalog meaning,
fixture, review pin, budget, input count or governance file is edited. No gate.

## Main and rule 5

`git merge-tree --write-tree HEAD main` returned a tree and no conflicts.
Main at `6c5698e06` merged automatically in `73a974d4f`. Reading
`git diff main -- STATUS.md` found only this branch's own task records and
blocker; no line main removed was restored by the union driver. Nothing needed
removal. STATUS-only commit `33906aaf2` records that reading and claims this step.

Before that commit, the required exact root command ran in the foreground:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

The first run failed only in `MutationNativeTraceTest`: 517 tests, one failure,
`psi1hAndPsi2hHeldDescriptorsKeepExactlyTheCallsOwnRow`, `[2] gone-nested`,
`java.io.IOException: trace probe stalled`. This is one more occurrence of the
known stop (M6-flake3) the person's brief permits recording and continuing past. The first
two ordinary commit hooks reached T0's wall limit while testing (no test failure
emitted): W180.4, C231.7, f1.08, judged212.8/120, host load21.34; then W180.4,
C248.8, f1.13, judged220.0/120, host load8.57. A thread sample in the second run
was in `MutationNativeTraceTest.psi3StableSuccessfulOpensKeepTheirPathsAndTypes`.
The root command then passed on retry, W199.266 s. The ordinary hook passed:
W9.3, C10.2, f1.17, judged8.6/120 CPU s. No hook was bypassed.

Logs: [first root](m6-t1e-compat/root-before-status.log),
[root retry](m6-t1e-compat/root-retry-before-status.log),
[first hook](m6-t1e-compat/status-commit.log),
[second hook](m6-t1e-compat/status-commit-retry.log),
[passing hook](m6-t1e-compat/status-commit-final.log).

## Reading the entries and porting their defects

Before editing, strict `git apply --check` found exactly the 20 stale patches
listed in B1 of `docs/reviews/M6-T1e.md`. Nineteen are ported. The twentieth is
finding B1-M below, left byte for byte. One additional patch still applied but
needed a semantic port: `own-statics-pass-writer-allowed` (the duplicated report
noted in the review's O7). Thus 20 patches are ported, 82 left as is, one finding.
The complete per-patch inventory is below; `mutation/catalog.toml` is unchanged.

| Entry | Defect preserved in the port |
|---|---|
| `own-jdk-copyof-result-shares-source` | The reference-result transfer binds copyOf to its source instead of allocating a result root; the other calls keep their nullable-result transfer. |
| `own-off-alias-return-params-borrowed` | A provenance bit separates original parameter references from references rewritten by a move, as before. Original parameter returns lose ALIAS_RETURN, moved returns retain it. The bit survives the new refinement and conditional move transfers. |
| `own-off-alias-return-fresh-moved` | The complementary return relaxation; moved provenance is joined with AND as before, retained by refinement and set by a conditional move. Original parameter returns still reject. |
| `own-off-alias-store-params-borrowed` | At the rewritten row-store refusal, permit parameter-rooted values except previously moved slots. Track the new conditional field move too. The universal write has already occurred and stays. |
| `own-off-alias-store-fresh-allocations` | At the same refusal, permit allocation-rooted parts and previously moved slots, including the new conditional field move; original parameter references still reject. |
| `own-off-ambiguous-path-index-assign-stale` | Suppress event 1's binding staleness at `killAfterAssign`, but still end affected slot holds through `State.transform`. |
| `own-off-ambiguous-path-merge` | In the use classifier, choose one of multiple non-stale paths, retaining nullability. |
| `own-off-ambiguous-path-slot-write-stale` | In the common write, keep W and the static-write report but suppress event 2's binding staleness. End covered slot holds separately; allocation and index-assignment invalidation remain. |
| `own-off-null-elements-return` | Permit null at the return boundary (constant, Null and M); the independent alias-return check remains. |
| `own-off-null-elements-store` | In the common value classifier, remove the two reports for constant/Null array-row values only. Maybe-null uses and field-store reports remain. |
| `own-statics-array-write-allowed` | Bypass the static-write report for element stores, retaining invalidation; call and field writes keep their reports. |
| `own-statics-array-write-local-alias-missed` | Track static local copies and row loads as before; their element stores bypass the common static-write report, retaining invalidation. |
| `own-statics-read-anchored-as-allocation` | Give each static-array read site a synthetic allocation root instead of S(F), with the new state's root/slot read transfer. |
| `own-statics-return-allowed` | Remove the frozen-root alternative from the rewritten return alias check. |
| `own-statics-store-into-owned-tree-allowed` | Admit frozen roots in the rewritten row/field fresh-move branches. |
| `own-summary-drop-callee-writes` | At calls, retain static-write reporting and binding invalidation but omit callee effects from W. Direct stores keep W. |
| `own-summary-drop-receiver-writes` | The same omission only for position 0 of instance callees; other argument effects retain the common write. |
| `own-summary-writes-store-readonly` | Direct scalar element/field stores add R instead of W. Frozen-root stores retain their report. Reference stores and calls keep the common write. |
| `own-summary-writes-move-readonly` | Successful reference moves/copies skip the universal write at their store site, losing W and covered-binding staleness. End covered slot holds separately; scalar/null/refused-value stores and calls keep the common write. |
| `own-statics-pass-writer-allowed` | Remove both the explicit call-site STATIC_ARRAY_WRITE and the new common-write duplicate for a frozen actual, retaining binding invalidation. |

### B1-M: the old maybe-null-use entry describes an admitted example

Entry `own-off-null-elements-maybe-null-use`, catalog `bug` sentence:

> The checker treats a binding that is nullable and has a path (the join of `Null` and a `Ref`) as usable at a use, where docs/ownership.md section 4 rejects it with NULL_ELEMENTS: `int[] t = c ? a : null; return t[0];` is accepted.

KN4 removed the refusal at the guard that valid IR places before this example's
heap read. `docs/ownership.md` section 4, **The two null refinements (KN4 (b))**:

> After `check.nonnull x` on `M(p)`, use that same non-null refinement: the null execution throws before the following state. Neither statement reports a reason for an `M(p)`.

The entry's `caught_by` names `OwnMaybeNullUse.may` and `testedFirst`, both now
ACCEPT by that text. Other direct M uses and unflagged boundaries still have
refusals; silently retargeting this patch to them would replace the entry's
stated example and catches. Its re-derived `bug` and `caught_by` are the mutation
fixture task's work (`plan/M6-tasks.md`, **M6-F6**, and ownership 6.2's final
sentence). Leave this patch and its catalog entry unchanged. Its old hunk no
longer applies. This is a recorded finding, not a successful planting.

## Planting and the four sets

The foreground run of every catalog entry completed (exit 2, W63m3.163s;
shell child CPU user90m42.777s, system11m57.174s):

```sh
bin/achates mutate --check-planting --tier quick
```

No `--one-per-path`, component filter or id filter. The runner's planting mode
checks all selected entries without keeping mutation verdicts; its Java-patch
path applies, compiles and dumps. Its immutable snapshot id is in the log.
This is a planting audit, not a new mutation-score measurement.

The all-entry run's snapshot is
`7eb8e393a49a87d1a1323c366d025f6f027981bd524dc50838ef464f5611e6fa`.
Every one of the 242 catalog IDs has exactly one result (checked against the
catalog, not just a line count): **226 ok, 11 not applicable, 5 FAILED**.
Two failures were initial port errors, corrected below. The 11 not-applicable
IDs are all already named as such in the reviewer's existing
`M3-T18/expected/check-patches.tsv`; none is new. They apply and compile but
change zero active fixture parts. The full output and per-entry TSV preserve
all results, including dumps ended by another component. An apply/compile/dump
success is not a claim that the mutant executed or was caught by a suite.

After the all-entry run started, the two alias-store ports gained the provenance
update at KN4's conditional field move. It also exposed two initial port errors:
`own-off-ambiguous-path-slot-write-stale` and
`own-summary-writes-move-readonly` left a slot held by two copy groups
(`OwnFreshDefensiveCopy`, `P(0)[i]`), causing an own-component internal error.
`State.invalidate` combines binding staleness with ending slot holds; disabling
the whole transfer disabled both. The entries' defects concern stale bindings,
not the new partition's uniqueness invariant. The final ports use
`State.transform` to retain the bindings and end the holds separately. The
index-assignment port makes the same separation for event 1. No trusted source
changes and no comparison is loosened. The final bytes of those five patches
have a targeted follow-up, without rerunning the catalog:

```sh
bin/achates mutate --check-planting --tier quick --only own-off-alias-store-params-borrowed,own-off-alias-store-fresh-allocations,own-off-ambiguous-path-slot-write-stale,own-off-ambiguous-path-index-assign-stale,own-summary-writes-move-readonly
```

The full audit also exposed `ir-swap-arms`: `diff:smoke` exits 1 because
`tests/fixtures/review/M3-T1a/Guards.java`, javac,
`review.Guards#whileNull([I)I` exceeds the existing 1,000,000 statement
judgement limit and produces no manifest. The runner reports **harness error**,
not a planting success or a mutation catch (15.3 s). This is an IR-rewrite entry,
not one of the stale Java patches. It is left unchanged; no checker limit or
comparison is relaxed to make the audit green.

The other non-port failure, `lift-cf2-name-only`, is the exact standing
link-reader internal failure recorded by
`tests/fixtures/review/M3-T18/expected/check-patches.tsv`: the assembler's
`spec.ArrStoreNarrow#boolStore(I)I`, "the JVM's check class failed for another
reason than the verifier", "the reader failed during a link". It is unchanged.
The fifth failure is B1-M's deliberately unchanged stale patch.

**Final-five follow-up: PASS, exit 0, W111.739 s**, snapshot
`6d85c3932c106761d998fa834c7d9fd34dff8b965543af9f862fcb578f914e84`.
Changed parts, in command order: **17, 14, 25, 22, 91**. This resolves both
initial port errors and checks the final conditional-move and hold-ending
transfers. Combining these final results with the unchanged entries of the
all-entry audit gives **228 ok, 11 not applicable, 3 unresolved failures**;
the all-entry command itself still has its original exit 2 and five failures.
It was not rerun. All 102 Java patches other than B1-M strictly apply to the
current source. The 20 ported patches compile (18 change active parts; the two
static element-write patches are among the standing not-applicable entries).

Artifacts: [all-entry output](m6-t1e-compat/planting.log),
[every result by ID](m6-t1e-compat/planting-results.tsv),
[catalog-ID coverage check](m6-t1e-compat/audit-results.txt),
[final-five output](m6-t1e-compat/planting-final-five.log),
[initial strict applicability](m6-t1e-compat/applicability-before.txt).
[Partial host-load samples](m6-t1e-compat/planting-load.txt) began during the
run; no launch reading was captured. No budget judgement is made for this
standalone planting audit.

### The four requested sets alone

Each command was `bash tests/fixtures/review/<set>/run.sh .`, in that order,
with no `--deep`, no gate and no changes to any set.

| Set | Exit / wall s | Result and owner follow-up |
|---|---|---|
| `M3-T18` | 1 / 0.162 | 103 patches parsed. Old hashes, file/count pins and literal alias-store shape checks reject the ports (38 diagnostics); B1-M is still stale. The runner judge's self-test passes all 23 plants. Reviewer re-pin after checking the port meanings; the obsolete entry needs its catalog owner's re-derivation. |
| `M4-F4` | 1 / 4.619 | Only `patches4.py` fails: six old-text diagnostics for the two summary ports (old `writes.add` layout and a ban on literal `rep(`, now needed to retain the existing static-write report outside the common write). All 14 variants run; all 57 own, 12 static-table and 49 emitter probe rows match the unchanged pins. Reviewer text-reader update. |
| `M5-F3a` | 1 / 8.068 | `patches5.py` has 15 old-file/line diagnostics. Plant5 runs the variants; its only planting failure is unchanged B1-M. Its final probe-table judge is consequently not run. Reviewer text-reader update after the entry owner's re-derivation. |
| `M5-F3b` | 0 / 16.144 | All 66 variants (control plus 65 patches) run; all 420 lines equal the unchanged `expected/plant.tsv`. No re-pin needed here. |

Logs: [M3-T18](m6-t1e-compat/review-M3-T18.log),
[M4-F4](m6-t1e-compat/review-M4-F4.log),
[M5-F3a](m6-t1e-compat/review-M5-F3a.log),
[M5-F3b](m6-t1e-compat/review-M5-F3b.log).
The remaining patch-pin/text failures belong to the reviewer. Stop the
compatibility work here, as the brief requires; no pins, fixtures, catalog
meanings or trusted code are changed to make those sets green.

### Validation before the final commit

After the final STATUS edit, the required exact foreground root Gradle command
passed, exit 0, W178.822 s. [Output](m6-t1e-compat/root-before-final.log).
Then `make t0` passed, exit 0: W7.7 s, C8.6, f1.03, judged8.3/120 CPU s,
Q2/1, every row ok. [Full T0 table](m6-t1e-compat/t0-before-final.log).
The ordinary pre-commit hook remains mandatory. No gate, push or merge into
main in this step. The parent task remains in progress for the recorded owners.

## Every Java patch

| Patch entry | Disposition |
|---|---|
| `lift-drop-check-index` | as is |
| `lift-drop-check-index-store` | as is |
| `own-off-alias-store-params-borrowed` | ported |
| `own-off-alias-store-fresh-allocations` | ported |
| `own-off-alias-args` | as is |
| `own-off-alias-args-write-read` | as is |
| `own-off-alias-args-both-written` | as is |
| `own-alias-args-index-vars-distinct` | as is |
| `own-alias-args-receiver-skipped` | as is |
| `own-alias-args-read-only-rejected` | as is |
| `own-summary-drop-callee-writes` | ported |
| `own-summary-drop-receiver-writes` | ported |
| `own-summary-scc-single-round` | as is |
| `emit-tuple-drop-this` | as is |
| `emit-return-entry-this` | as is |
| `emit-call-no-writeback-this` | as is |
| `emit-ctor-result-zero-object` | as is |
| `lift-const-d1-nestmate-link` | as is |
| `lift-const-d1-owner-subclass-link` | as is |
| `lift-const-d1-descriptor-ignored` | as is |
| `lift-const-d2-superinterface-allowed` | as is |
| `lift-const-d2-superclass-not-object-allowed` | as is |
| `lift-const-d2-interface-holder-allowed` | as is |
| `lift-const-d2-writer-scan-named-owner-only` | as is |
| `lift-const-d2-writer-scan-reachable-only` | as is |
| `lift-const-d3-backward-branch-allowed` | as is |
| `lift-const-d3-invokestatic-allowed` | as is |
| `lift-const-d3-handler-allowed` | as is |
| `lift-const-d3-second-clinit-unchecked` | as is |
| `lift-const-d3-multianew-sum-of-counts` | as is |
| `lift-const-d3-bound-exclusive` | as is |
| `lift-const-d3-bound-per-allocation` | as is |
| `lift-const-d3-aconst-null-allowed` | as is |
| `lift-const-d4-version50-allowed` | as is |
| `lift-const-d4-loader-defines-classpath` | as is |
| `lift-const-d4-loader-reused` | as is |
| `lift-const-d4-all-fields-not-fixed` | as is |
| `lift-const-walk-identity-unchecked` | as is |
| `lift-const-walk-sharing-within-field-only` | as is |
| `lift-const-walk-sharing-first-field-only` | as is |
| `lift-const-null-value-unchecked` | as is |
| `lift-const-null-row-allowed` | as is |
| `lift-cf1-compare-decoded-only` | as is |
| `lift-cf1-unused-entries-skipped` | as is |
| `lift-cf2-off` | as is |
| `lift-cf2-name-only` | as is |
| `lift-cf4-off` | as is |
| `lift-cf4-nesthost-threshold-56` | as is |
| `lift-cf4-code-attributes-unchecked` | as is |
| `lift-cf3-checks-used-classes-only` | as is |
| `lift-jdk-arraycopy-unequal-types-linked` | as is |
| `lift-jdk-arraycopy-merge-typed-linked` | as is |
| `lift-jdk-range-fill-linked` | as is |
| `lift-jdk-link-owner-ignored` | as is |
| `lift-jdk-link-unlisted-same-class` | as is |
| `lift-jdk-link-interface-methodref` | as is |
| `lift-jdk-narrow-arg-range-unchecked` | as is |
| `lift-jdk-nonnull-checks-dropped` | as is |
| `lift-jdk-copyof-newsize-before-null` | as is |
| `emit-jdk-arraycopy-no-writeback` | as is |
| `emit-jdk-arraycopy-equal-path-reads-after-rebind` | as is |
| `emit-jdk-fill-narrow-no-conversion` | as is |
| `emit-jdk-copyof-writes-back-source` | as is |
| `emit-const-scalar-no-width-conversion` | as is |
| `emit-const-array-child-id-off-by-one` | as is |
| `emit-const-array-elements-reversed` | as is |
| `emit-const-name-from-class-only` | as is |
| `own-statics-array-write-allowed` | ported |
| `own-statics-array-write-local-alias-missed` | ported |
| `own-statics-return-allowed` | ported |
| `own-statics-store-into-owned-tree-allowed` | ported |
| `own-statics-pass-writer-allowed` | ported |
| `own-statics-pass-to-static-reader-allowed` | as is |
| `own-statics-pass-scalar-reader-refused` | as is |
| `own-statics-read-anchored-as-allocation` | ported |
| `own-extracted-constants-word-not-listed` | as is |
| `own-jdk-arraycopy-equal-path-rejected` | as is |
| `own-jdk-arraycopy-unequal-paths-accepted` | as is |
| `own-jdk-fill-summary-no-write` | as is |
| `own-jdk-arraycopy-dst-write-missing` | as is |
| `own-jdk-copyof-result-shares-source` | ported |
| `own-jdk-externals-list-direct-only` | as is |
| `ir-reader-long-const-wraps-32` | as is |
| `ir-reader-switch-key-sign-dropped` | as is |
| `ir-reader-field-final-from-nullable` | as is |
| `ir-writer-switch-keys-text-order` | as is |
| `ir-validator-nn1-adjacent-only` | as is |
| `ir-validator-div1-kill-by-read` | as is |
| `lift-no-freshness-store` | as is |
| `lift-iinc-immediate-unsigned` | as is |
| `lift-icmp-operands-swapped` | as is |
| `lift-iushr-as-ishr` | as is |
| `own-off-alias-return-params-borrowed` | ported |
| `own-off-alias-return-fresh-moved` | ported |
| `own-off-null-elements-return` | ported |
| `own-off-null-elements-store` | ported |
| `own-off-null-elements-maybe-null-use` | finding B1-M; unchanged |
| `own-off-ambiguous-path-merge` | ported |
| `own-off-ambiguous-path-slot-write-stale` | ported |
| `own-off-ambiguous-path-index-assign-stale` | ported |
| `own-summary-writes-store-readonly` | ported |
| `own-summary-writes-last-param-readonly` | as is |
| `own-summary-writes-move-readonly` | ported |
