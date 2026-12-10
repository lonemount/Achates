# M5-T2-f1: mutation patch compatibility

Builder step, 2026-10-19–20, lane L1 (cores 8,10), starting at `ffd0fa66`.
This addresses F2 of the reviewer's "Step before round 1" in
`docs/reviews/M5-T2-f1.md`. No trusted source, catalog entry, fixture or
reviewer pin changes in this step. No gate.

The branch's base is `53511791` (`git merge-base main HEAD`). The audit took
every `java-patch` entry of `mutation/catalog.toml`, copied its target files
outside any repository, and ran `git apply --check` there. Of 103 patches,
98 applied as is and the five below were stale. The planting selection is
the union of every lift entry and every entry whose patch names a file in
`git diff --name-only 53511791 HEAD`: exactly 48 entries, all lift Java patches.
No other component's patch names a branch-changed file. Every patch passes
strict application after the ports. The table below records every patch,
including those outside the required planting selection.

The four CF ports change only hunk positions and context: their ordered
added/deleted lines, including whitespace, are identical to their old
versions. Their existing changed-line pins therefore still match.

| Port | Defect retained from the catalog |
|---|---|
| `lift-cf1-unused-entries-skipped` | Remember nonstandard UTF entries, then reject them only at class/super/interface and member name/descriptor reads. Unused entries, attribute names, string constants and signatures escape CF1. CF5/CF6 remain in place. |
| `lift-cf4-off` | Replace the attribute-version condition with `false`, at the new site after CF6's BootstrapMethods capture. |
| `lift-cf4-code-attributes-unchecked` | Exempt CODE and COMPONENT from the attribute-version condition, leaving the other locations checked. |
| `lift-cf3-checks-used-classes-only` | Bypass ClassFiles checks while indexing; recheck a cached class's bytes when used after indexing. J7's new hierarchy-cache types remain unchanged. |
| `lift-const-d4-all-fields-not-fixed` | Collect GETSTATIC field requests across the fixed entry/callee run before extraction; filter D's extraction keys to those requests, so unrequested fields no longer participate in cross-field sharing checks. |

D4 needs an implementation port, with the same defect. Its
old `Refusal.Scan`/`Refusal.scan` no longer exist after J6: the early pass now
uses `List<Ir.Reason>`/`Refusal.reasons`. The patch defers that scan until
requests for the fixed run are collected, then recomputes `classReason` and
`instructionClasses` just as before. It preserves the new meter and J4
catch, and does not move J6's static flow from step 3. The obsolete hunk
that substituted `scan.staticFlowFailure()` for `u.staticFlowFailure()` is
removed: neither accessor exists on this branch. ExtractedConstants' added
request map, collection walk and field filter retain their old changed
lines exactly. Its old changed-line hash and line counts require the
reviewer to re-pin; they are not changed here. No stale patch was found
that could not represent its catalogued defect on this branch.

## Per-patch audit

"As is" means the patch bytes are unchanged; "ported" means one of the five
ports above. "Planting" marks membership in the 48-entry selection; the
other entries were checked for strict application only.

| Patch/catalog id | State | Planting |
|---|---|---|
| `lift-drop-check-index` | as is | selected |
| `lift-drop-check-index-store` | as is | selected |
| `own-off-alias-store-params-borrowed` | as is | outside scope |
| `own-off-alias-store-fresh-allocations` | as is | outside scope |
| `own-off-alias-args` | as is | outside scope |
| `own-off-alias-args-write-read` | as is | outside scope |
| `own-off-alias-args-both-written` | as is | outside scope |
| `own-alias-args-index-vars-distinct` | as is | outside scope |
| `own-alias-args-receiver-skipped` | as is | outside scope |
| `own-alias-args-read-only-rejected` | as is | outside scope |
| `own-summary-drop-callee-writes` | as is | outside scope |
| `own-summary-drop-receiver-writes` | as is | outside scope |
| `own-summary-scc-single-round` | as is | outside scope |
| `emit-tuple-drop-this` | as is | outside scope |
| `emit-return-entry-this` | as is | outside scope |
| `emit-call-no-writeback-this` | as is | outside scope |
| `emit-ctor-result-zero-object` | as is | outside scope |
| `lift-const-d1-nestmate-link` | as is | selected |
| `lift-const-d1-owner-subclass-link` | as is | selected |
| `lift-const-d1-descriptor-ignored` | as is | selected |
| `lift-const-d2-superinterface-allowed` | as is | selected |
| `lift-const-d2-superclass-not-object-allowed` | as is | selected |
| `lift-const-d2-interface-holder-allowed` | as is | selected |
| `lift-const-d2-writer-scan-named-owner-only` | as is | selected |
| `lift-const-d2-writer-scan-reachable-only` | as is | selected |
| `lift-const-d3-backward-branch-allowed` | as is | selected |
| `lift-const-d3-invokestatic-allowed` | as is | selected |
| `lift-const-d3-handler-allowed` | as is | selected |
| `lift-const-d3-second-clinit-unchecked` | as is | selected |
| `lift-const-d3-multianew-sum-of-counts` | as is | selected |
| `lift-const-d3-bound-exclusive` | as is | selected |
| `lift-const-d3-bound-per-allocation` | as is | selected |
| `lift-const-d3-aconst-null-allowed` | as is | selected |
| `lift-const-d4-version50-allowed` | as is | selected |
| `lift-const-d4-loader-defines-classpath` | as is | selected |
| `lift-const-d4-loader-reused` | as is | selected |
| `lift-const-d4-all-fields-not-fixed` | ported | selected |
| `lift-const-walk-identity-unchecked` | as is | selected |
| `lift-const-walk-sharing-within-field-only` | as is | selected |
| `lift-const-walk-sharing-first-field-only` | as is | selected |
| `lift-const-null-value-unchecked` | as is | selected |
| `lift-const-null-row-allowed` | as is | selected |
| `lift-cf1-compare-decoded-only` | as is | selected |
| `lift-cf1-unused-entries-skipped` | ported | selected |
| `lift-cf2-off` | as is | selected |
| `lift-cf2-name-only` | as is | selected |
| `lift-cf4-off` | ported | selected |
| `lift-cf4-nesthost-threshold-56` | as is | selected |
| `lift-cf4-code-attributes-unchecked` | ported | selected |
| `lift-cf3-checks-used-classes-only` | ported | selected |
| `lift-jdk-arraycopy-unequal-types-linked` | as is | selected |
| `lift-jdk-arraycopy-merge-typed-linked` | as is | selected |
| `lift-jdk-range-fill-linked` | as is | selected |
| `lift-jdk-link-owner-ignored` | as is | selected |
| `lift-jdk-link-unlisted-same-class` | as is | selected |
| `lift-jdk-link-interface-methodref` | as is | selected |
| `lift-jdk-narrow-arg-range-unchecked` | as is | selected |
| `lift-jdk-nonnull-checks-dropped` | as is | selected |
| `lift-jdk-copyof-newsize-before-null` | as is | selected |
| `emit-jdk-arraycopy-no-writeback` | as is | outside scope |
| `emit-jdk-arraycopy-equal-path-reads-after-rebind` | as is | outside scope |
| `emit-jdk-fill-narrow-no-conversion` | as is | outside scope |
| `emit-jdk-copyof-writes-back-source` | as is | outside scope |
| `emit-const-scalar-no-width-conversion` | as is | outside scope |
| `emit-const-array-child-id-off-by-one` | as is | outside scope |
| `emit-const-array-elements-reversed` | as is | outside scope |
| `emit-const-name-from-class-only` | as is | outside scope |
| `own-statics-array-write-allowed` | as is | outside scope |
| `own-statics-array-write-local-alias-missed` | as is | outside scope |
| `own-statics-return-allowed` | as is | outside scope |
| `own-statics-store-into-owned-tree-allowed` | as is | outside scope |
| `own-statics-pass-writer-allowed` | as is | outside scope |
| `own-statics-pass-to-static-reader-allowed` | as is | outside scope |
| `own-statics-pass-scalar-reader-refused` | as is | outside scope |
| `own-statics-read-anchored-as-allocation` | as is | outside scope |
| `own-extracted-constants-word-not-listed` | as is | outside scope |
| `own-jdk-arraycopy-equal-path-rejected` | as is | outside scope |
| `own-jdk-arraycopy-unequal-paths-accepted` | as is | outside scope |
| `own-jdk-fill-summary-no-write` | as is | outside scope |
| `own-jdk-arraycopy-dst-write-missing` | as is | outside scope |
| `own-jdk-copyof-result-shares-source` | as is | outside scope |
| `own-jdk-externals-list-direct-only` | as is | outside scope |
| `ir-reader-long-const-wraps-32` | as is | outside scope |
| `ir-reader-switch-key-sign-dropped` | as is | outside scope |
| `ir-reader-field-final-from-nullable` | as is | outside scope |
| `ir-writer-switch-keys-text-order` | as is | outside scope |
| `ir-validator-nn1-adjacent-only` | as is | outside scope |
| `ir-validator-div1-kill-by-read` | as is | outside scope |
| `lift-no-freshness-store` | as is | selected |
| `lift-iinc-immediate-unsigned` | as is | selected |
| `lift-icmp-operands-swapped` | as is | selected |
| `lift-iushr-as-ishr` | as is | selected |
| `own-off-alias-return-params-borrowed` | as is | outside scope |
| `own-off-alias-return-fresh-moved` | as is | outside scope |
| `own-off-null-elements-return` | as is | outside scope |
| `own-off-null-elements-store` | as is | outside scope |
| `own-off-null-elements-maybe-null-use` | as is | outside scope |
| `own-off-ambiguous-path-merge` | as is | outside scope |
| `own-off-ambiguous-path-slot-write-stale` | as is | outside scope |
| `own-off-ambiguous-path-index-assign-stale` | as is | outside scope |
| `own-summary-writes-store-readonly` | as is | outside scope |
| `own-summary-writes-last-param-readonly` | as is | outside scope |
| `own-summary-writes-move-readonly` | as is | outside scope |

## Validation

The required foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, wall 3.797 s, user 0.910 s, system 0.064 s.

The foreground preflight used `bin/achates mutate --check-planting --tier quick`
with `--only` listing the 48 selected ids in catalog order (equivalent selection:
`--targets lift`). It completed all 48: **39 ok, eight not applicable, one
FAILED**, exit 2. Wall 986.257 s, user 1,466.468 s, system 147.808 s.
Snapshot: `cb60f9f7093e389b1c55dfc6012a9c41b2f2d694d0a67a208976bc87ad0342bd`.
The host's sampled 1-minute load was about 8–17. This was a scoped preflight,
not a tier or kill-rate run. Full [result lines](m5-t2-f1-mutation-compat/planting.txt)
and [standard error](m5-t2-f1-mutation-compat/planting-stderr.txt) are retained.

**Existing finding, left as is:** `lift-cf2-name-only` applies and compiles but
its dump fails on `ArrStoreNarrow#boolStore(I)I`, with `internal-failure`:
"the JVM's check class failed for another reason than the verifier:
java.lang.IllegalStateException: the reader failed during a link". This is
the catalogued name-only CF2 defect rejecting legal overloads during a link,
and the existing review pins already classify its preflight as a harness
error (`review/M3-T18/expected/check-patches.tsv`). No port or catalog change
is appropriate. It is the preflight's sole failure. All five ported patches
apply and compile; D4 changes three ordinary fixture parts, and the four CF
ports change none, as the catalog's malformed-class coverage notes predict.

Then each named review set ran alone, without `--deep`:

| Command | Result | Wall s | User + system s |
|---|---|---:|---:|
| `bash tests/fixtures/review/M3-T18/run.sh .` | exit 1, D4 changed-line pins only | 0.250 | 0.248 |
| `bash tests/fixtures/review/M5-F3b/run.sh .` | exit 0, all ok | 18.168 | 22.524 |

[M3-T18 output](m5-t2-f1-mutation-compat/M3-T18.txt): 103 patches parse and
apply; only D4's hash and per-file counts differ. Its new hash is
`680d710c9fa56ecea43979b325ed0b605036349b8a05ed6fc635e81779ca7ceb`, replacing
`07b974cba0d9695286ebc1aef17274051a6791bb03ef6a37ed83e1c28202b062`.
The Lifter hunk is now 7 added / 3 deleted lines, previously 9 / 5;
ExtractedConstants remains 12 / 1. The 23 checkpatches self-test plants pass.

[M5-F3b output](m5-t2-f1-mutation-compat/M5-F3b.txt): all 66 variants (control
and 65 mutants) plant, and all 420 lines equal `expected/plant.tsv`, including
D4's `BAliasOne#aAt` acceptance and its extracted `A` constant. Thus the
ported patches retain the reviewed behavior. As instructed, stop at the
reviewer's old D4 byte pins; no reviewer fixture or pin is changed.

The final formatting pass removes single-space blank context lines in the
patches (matching the repository's patch style); it changes no added/deleted
line. Strict application was checked again on the final patch files.

The first foreground `make t0` reached its wall limit in the Gradle step:
wall 180.4/180 s, C 242.1 CPU s, f 1.21, judged 199.4 against S 120.0,
Q 2/1, host load 4.70; Lake passed. The CLI test worker's CPU advanced
from 25 s to 68 s between observations, with its child JVM still present.
There was no printed test failure. The lane-L1 rule requires a rerun of a
t0 that reaches the limit while making progress; no limit or share changes.
The [first table](m5-t2-f1-mutation-compat/t0-first.txt) is retained.

The required rerun also reached the wall limit in Gradle: wall 180.1/180 s,
C 246.1 CPU s, f 1.06, judged 231.3 against S 120.0, Q 2/1,
host load 11.77; no printed test failure, Lake passed. A read-only thread
snapshot during it showed javac compiling `MutationExitStopTest`'s harness,
not a blocked NativeTrace test. Its [table](m5-t2-f1-mutation-compat/t0-second.txt)
is retained. The CLI test task's declared inputs include the whole mutation
directory (`frontend/cli/build.gradle.kts:70`): the initial cached root
command preceded the patch edits, which invalidate the CLI test task.
Complete the explicitly required foreground root command on the final
patch tree before rerunning t0; no budget, share or limit is raised.

The foreground root command on the final patch tree **passed**, exit 0,
wall 186.139 s, with no output or failed test report. No NativeTrace stop
occurred. This completes the test task invalidated by the patch edits;
t0 is rerun below with its original budget and wall limit.

The final foreground `make t0` **passed**, exit 0: `total ok`, wall
10.4/60 s, C 9.7 CPU s, f 1.00, judged 9.7 against S 120.0,
Q 2/1; every row ok. The [complete table](m5-t2-f1-mutation-compat/t0-final.txt)
is retained. The normal commit hook still runs its own t0. No gate was run.
