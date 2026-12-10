# Mutation report

Tier: **deep**. Control: unmutated copy, `achates diff --method all --profile deep`: pass, 0 mismatches, mutation-result	gen.G0049Obj#copy(I)[I	gen/kotlinc/s1/c0004	5060	-1		pass; unmutated copy, `achates evidence --all --profile deep`: pass, mutation-unit	evidence	assembler/review/M5-T2c/JdkRefusedUnverified\|review.JdkRefusedUnverified#lenAfterAbs(I)I	pass.

Kill rate = caught / (selected minus checked equivalent). Stale patches, compile failures, misses and harness errors remain in the denominator.

| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| runtime | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| jdk | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| lift | 9 | 8 | 0 | 0 | 0 | 0 | 1 | 0 | 88.89% |
| structure | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| own | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| emit | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| ir | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| kotlin | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| all | 11 | 10 | 0 | 0 | 0 | 0 | 1 | 0 | 90.91% |

Rows to first mismatch count a deterministic prefix of a suite's result order, including the mismatching row. Rows run also include the rest of the failing batch and other rows already executed. Each suite has one worker. Conformance completes its profile; differential stops after its first failing batch. Counts for earlier passing suites are listed separately; evidence and proofs have no input-row prefix (—).

| ID | Component | Result | Caught by | Detection | Profile | Rows run | Rows to first mismatch | First method/op | Detail |
|---|---|---|---|---|---|---:|---:|---|---|
| lift-const-d2-superclass-not-object-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticJdkSuper.java spec.StaticJdkSuper#tableAt(I)I, java/spec/StaticJdkSuper.java spec.StaticJdkSuper#tableLen()I |
| lift-const-d2-writer-scan-named-owner-only | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticWriterViaSubclass.asm spec.StaticWriterViaSubclass#at(I)I |
| lift-const-d2-writer-scan-reachable-only | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticWriterUncalled.asm spec.StaticWriterUncalled#at(I)I, java/spec/StaticWriterViaSubclass.asm spec.StaticWriterViaSubclass#at(I)I |
| lift-const-d3-handler-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticClinitHandler.asm spec.StaticClinitHandler#at(I)I |
| lift-const-d3-second-clinit-unchecked | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticClinitSecond.asm spec.StaticClinitSecond#at(I)I |
| lift-const-d4-loader-reused | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticLoaderReuse.asm spec.StaticLoaderReuse#atB(I)I |
| lift-const-d4-all-fields-not-fixed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableUnreadAlias.java spec.StaticTableUnreadAlias#aAt(I)I, kotlin/spec/StaticTableUnreadAlias.kt spec.StaticTableUnreadAliasKt#aAt(I)I |
| lift-jdk-arraycopy-merge-typed-linked | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/JdkArraycopyObjectOperand.java spec.JdkArraycopyObjectOperand#fromMerge(Z[I[J[II)V, java/spec/JdkArraycopyObjectOperand.java spec.JdkArraycopyObjectOperand#intoMerge(Z[I[I[JI)V, kotlin/spec/JdkArraycopyObjectOperand.kt spec.JdkArraycopyObjectOperandKt#fromMerge(Z[I[J[II)V |
| lift-jdk-link-interface-methodref | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-jdk-link-interface-methodref | lift | not applicable | diff:deep | pass | deep | 59118678 | — | — | — |
| own-statics-store-into-owned-tree-allowed | own | caught | evidence:all | error | deep | — | — | — | tests/fixtures/java/ownership/OwnStaticRowStored.java:1: internal-error: javac: java.lang.IllegalStateException at achates.emit.Heap.<init>: internal: ownership.OwnStaticRowStored#installTwice([[II)V reaches S(ownership.OwnStaticRowStored#M:[[I), whose allocation the resolution does not show |
| own-statics-pass-to-static-reader-allowed | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnStaticTablePassedToReader.java ownership.OwnStaticTablePassedToReader#passSame([I)I, java/ownership/OwnStaticTablePassedToReader.java ownership.OwnStaticTablePassedToReader#passOther([I)I, kotlin/ownership/OwnStaticTablePassedToReader.kt ownership.OwnStaticTablePassedToReaderKt#passSame([I)I |
