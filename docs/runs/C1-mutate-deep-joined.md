# Mutation report, joined (deep)

- Step 3: `bin/achates mutate --targets all --tier deep --report build/mutation-deep.md`; tree `a300a798`; jobs 1; "0 of 242 entries come from the memo, 242 to run"; snapshot `ac03949dcdf493566b1e41456ea3981527705977d158d2efd9800ab24eec9cdc`; control pass.
- Rerun: `bin/achates mutate --targets lift,own,ir --tier deep --jobs 2 --only lift-drop-check-index,lift-drop-check-index-store,own-alias-args-read-only-rejected,own-summary-drop-callee-writes,lift-const-d1-descriptor-ignored,lift-const-d3-multianew-sum-of-counts,lift-const-d3-bound-per-allocation,lift-jdk-arraycopy-unequal-types-linked,lift-jdk-link-unlisted-same-class,lift-jdk-narrow-arg-range-unchecked,lift-jdk-nonnull-checks-dropped,own-statics-pass-writer-allowed,own-statics-read-anchored-as-allocation,own-extracted-constants-word-not-listed,own-jdk-arraycopy-equal-path-rejected,own-jdk-copyof-result-shares-source,own-jdk-externals-list-direct-only,ir-reader-field-final-from-nullable,ir-writer-switch-keys-text-order,ir-validator-nn1-adjacent-only,ir-validator-div1-kill-by-read,lift-no-freshness-store --report build/mutation-deep-s5r.md`; tree `611ddf3e`; jobs 2; "0 of 22 entries come from the memo, 22 to run"; snapshot `39a054fae9c17fcdb770149bbb1d28b9105ed7ac86d45bbe43dcc5ca732be021`; control pass.

Computed by `build/join_s5r.py` from `C1-mutate-deep.json` (step 3, 242 rows) and `C1-s5r-mutate-deep.json` (C1-S5-r, 22 rows, which replace step 3's rows of the same ids). Kill rate = caught / (selected minus equivalent).

| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| runtime | 105 | 105 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| jdk | 26 | 26 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| lift | 48 | 31 | 0 | 0 | 0 | 0 | 16 | 1 | 64.58% |
| structure | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| own | 37 | 28 | 0 | 0 | 0 | 0 | 5 | 4 | 75.68% |
| emit | 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| ir | 6 | 5 | 0 | 0 | 0 | 0 | 0 | 1 | 83.33% |
| kotlin | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| all | 242 | 215 | 0 | 0 | 0 | 0 | 21 | 6 | 88.84% |

Rows from the rerun (22), with step 3's status:

| ID | Component | Step 3 | Rerun | Caught by | Detection |
|---|---|---|---|---|---|
| lift-drop-check-index | lift | harness error | caught | diff:deep | error |
| lift-drop-check-index-store | lift | harness error | caught | diff:deep | error |
| own-alias-args-read-only-rejected | own | harness error | harness error | evidence:all | oracle |
| own-summary-drop-callee-writes | own | harness error | harness error | evidence:all | oracle |
| lift-const-d1-descriptor-ignored | lift | harness error | caught | diff:deep | error |
| lift-const-d3-multianew-sum-of-counts | lift | harness error | caught | evidence:all | error |
| lift-const-d3-bound-per-allocation | lift | harness error | caught | evidence:all | error |
| lift-jdk-arraycopy-unequal-types-linked | lift | harness error | caught | evidence:all | error |
| lift-jdk-link-unlisted-same-class | lift | harness error | caught | evidence:all | error |
| lift-jdk-narrow-arg-range-unchecked | lift | harness error | caught | evidence:all | error |
| lift-jdk-nonnull-checks-dropped | lift | harness error | caught | evidence:all | error |
| own-statics-pass-writer-allowed | own | harness error | caught | evidence:all | error |
| own-statics-read-anchored-as-allocation | own | harness error | caught | evidence:all | error |
| own-extracted-constants-word-not-listed | own | survived | caught | manifest | manifest |
| own-jdk-arraycopy-equal-path-rejected | own | harness error | harness error | evidence:all | oracle |
| own-jdk-copyof-result-shares-source | own | harness error | harness error | evidence:all | oracle |
| own-jdk-externals-list-direct-only | own | survived | caught | manifest | manifest |
| ir-reader-field-final-from-nullable | ir | harness error | harness error | evidence:all | oracle |
| ir-writer-switch-keys-text-order | ir | harness error | caught | evidence:all | error |
| ir-validator-nn1-adjacent-only | ir | harness error | caught | evidence:all | error |
| ir-validator-div1-kill-by-read | ir | harness error | caught | evidence:all | error |
| lift-no-freshness-store | lift | harness error | caught | diff:deep | error |

Non-catches of the joined report:

| ID | Component | Status | Source |
|---|---|---|---|
| own-alias-args-read-only-rejected | own | harness error | rerun |
| own-summary-drop-callee-writes | own | harness error | rerun |
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | step3 |
| lift-const-d2-writer-scan-named-owner-only | lift | not applicable | step3 |
| lift-const-d2-writer-scan-reachable-only | lift | not applicable | step3 |
| lift-const-d3-handler-allowed | lift | not applicable | step3 |
| lift-const-d3-second-clinit-unchecked | lift | not applicable | step3 |
| lift-const-d4-loader-reused | lift | not applicable | step3 |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | step3 |
| lift-cf1-compare-decoded-only | lift | not applicable | step3 |
| lift-cf1-unused-entries-skipped | lift | not applicable | step3 |
| lift-cf2-off | lift | not applicable | step3 |
| lift-cf2-name-only | lift | harness error | step3 |
| lift-cf4-off | lift | not applicable | step3 |
| lift-cf4-nesthost-threshold-56 | lift | not applicable | step3 |
| lift-cf4-code-attributes-unchecked | lift | not applicable | step3 |
| lift-cf3-checks-used-classes-only | lift | not applicable | step3 |
| lift-jdk-arraycopy-merge-typed-linked | lift | not applicable | step3 |
| lift-jdk-link-interface-methodref | lift | not applicable | step3 |
| own-statics-array-write-allowed | own | not applicable | step3 |
| own-statics-array-write-local-alias-missed | own | not applicable | step3 |
| own-statics-store-into-owned-tree-allowed | own | not applicable | step3 |
| own-statics-pass-to-static-reader-allowed | own | not applicable | step3 |
| own-jdk-arraycopy-equal-path-rejected | own | harness error | rerun |
| own-jdk-arraycopy-unequal-paths-accepted | own | not applicable | step3 |
| own-jdk-copyof-result-shares-source | own | harness error | rerun |
| ir-reader-field-final-from-nullable | ir | harness error | rerun |
