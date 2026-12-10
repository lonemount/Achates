# Mutation report, final (deep)

- Joined deep (C1-S5-r): `docs/runs/C1-mutate-deep-joined.json` (step 3 rows, with C1-S5-r's 22 rows).
- Rerun: `bin/achates mutate --targets all --tier deep --jobs 2 --only <11 ids of C1-s4r-deep-only.txt> --report build/mutation-deep-s4r.md`; tree `9e1edf65`; jobs 2; "0 of 11 entries come from the memo, 11 to run"; control pass.

Computed by `docs/runs/C1-s4r-join.py`. The 11 rows of the rerun replace the joined report's rows of the same ids. Kill rate = caught / (selected minus equivalent).

| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| runtime | 105 | 105 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| jdk | 26 | 26 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| lift | 48 | 39 | 0 | 0 | 0 | 0 | 8 | 1 | 81.25% |
| structure | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| own | 37 | 30 | 0 | 0 | 0 | 0 | 3 | 4 | 81.08% |
| emit | 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| ir | 6 | 5 | 0 | 0 | 0 | 0 | 0 | 1 | 83.33% |
| kotlin | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| all | 242 | 225 | 0 | 0 | 0 | 0 | 11 | 6 | 92.98% |

Rows from the rerun (11):

| ID | Component | Before | Now | Caught by | Detection |
|---|---|---|---|---|---|
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | caught | evidence:all | oracle |
| lift-const-d2-writer-scan-named-owner-only | lift | not applicable | caught | evidence:all | oracle |
| lift-const-d2-writer-scan-reachable-only | lift | not applicable | caught | evidence:all | oracle |
| lift-const-d3-handler-allowed | lift | not applicable | caught | evidence:all | oracle |
| lift-const-d3-second-clinit-unchecked | lift | not applicable | caught | evidence:all | oracle |
| lift-const-d4-loader-reused | lift | not applicable | caught | evidence:all | oracle |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | caught | evidence:all | oracle |
| lift-jdk-arraycopy-merge-typed-linked | lift | not applicable | caught | evidence:all | oracle |
| lift-jdk-link-interface-methodref | lift | not applicable | not applicable |  |  |
| own-statics-store-into-owned-tree-allowed | own | not applicable | caught | evidence:all | error |
| own-statics-pass-to-static-reader-allowed | own | not applicable | caught | evidence:all | oracle |

Non-catches of the final report:

| ID | Component | Status | Source |
|---|---|---|---|
| own-alias-args-read-only-rejected | own | harness error | rerun |
| own-summary-drop-callee-writes | own | harness error | rerun |
| lift-cf1-compare-decoded-only | lift | not applicable | step3 |
| lift-cf1-unused-entries-skipped | lift | not applicable | step3 |
| lift-cf2-off | lift | not applicable | step3 |
| lift-cf2-name-only | lift | harness error | step3 |
| lift-cf4-off | lift | not applicable | step3 |
| lift-cf4-nesthost-threshold-56 | lift | not applicable | step3 |
| lift-cf4-code-attributes-unchecked | lift | not applicable | step3 |
| lift-cf3-checks-used-classes-only | lift | not applicable | step3 |
| lift-jdk-link-interface-methodref | lift | not applicable | s4r |
| own-statics-array-write-allowed | own | not applicable | step3 |
| own-statics-array-write-local-alias-missed | own | not applicable | step3 |
| own-jdk-arraycopy-equal-path-rejected | own | harness error | rerun |
| own-jdk-arraycopy-unequal-paths-accepted | own | not applicable | step3 |
| own-jdk-copyof-result-shares-source | own | harness error | rerun |
| ir-reader-field-final-from-nullable | ir | harness error | rerun |
