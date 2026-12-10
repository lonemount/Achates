# Mutation report

Tier: **quick**. Control: unmutated copy, `achates evidence --all --profile quick`: pass, mutation-unit	evidence	assembler/review/M5-T2c/JdkRefusedUnverified\|review.JdkRefusedUnverified#lenAfterAbs(I)I	pass.

Kill rate = caught / (selected minus checked equivalent). Stale patches, compile failures, misses and harness errors remain in the denominator.

| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| runtime | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| jdk | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| lift | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| structure | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| own | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| emit | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| ir | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| kotlin | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| all | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |

Rows to first mismatch count a deterministic prefix of a suite's result order, including the mismatching row. Rows run also include the rest of the failing batch and other rows already executed. Each suite has one worker. Conformance completes its profile; differential stops after its first failing batch. Counts for earlier passing suites are listed separately; evidence and proofs have no input-row prefix (—).

| ID | Component | Result | Caught by | Detection | Profile | Rows run | Rows to first mismatch | First method/op | Detail |
|---|---|---|---|---|---|---:|---:|---|---|
| own-jdk-arraycopy-unequal-paths-accepted | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArraycopyRowsMayOverlap.java ownership.OwnArraycopyRowsMayOverlap#rowsVar([[IIII)V, java/ownership/OwnArraycopyRowsMayOverlap.java ownership.OwnArraycopyRowsMayOverlap#rowsLocal([[IIII)V, kotlin/ownership/OwnArraycopyRowsMayOverlap.kt ownership.OwnArraycopyRowsMayOverlapKt#rowsVar([[IIII)V |
rc=0 wall=1512
