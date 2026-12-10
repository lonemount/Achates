# Translation-validation mutation record

`tv` builds the reached fixture packages' `Tv` modules first; uncaught entries use `diff` or `sem-diff`.

| Entry | Component | tv | diff | sem-diff | Result | Survivor class | Detail |
|---|---|---:|---:|---:|---|---|---|
| `lean-exit-tag-swap` | emit | caught | not-run | not-run | caught | — | javac/java/tricky/AlgoBinSearch (the mutant's Tv.lean is refused; its control builds) |
| `lean-tuple-swap` | emit | caught | not-run | not-run | caught | — | javac/java/tricky/AlgoAdler (the mutant's Tv.lean is refused; its control builds) |
| `own-off-alias-store-params-borrowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-alias-store-fresh-allocations` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-alias-args` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-alias-args-write-read` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-alias-args-both-written` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-alias-args-index-vars-distinct` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-alias-args-receiver-skipped` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-alias-args-read-only-rejected` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-summary-drop-callee-writes` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-summary-drop-receiver-writes` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-summary-scc-single-round` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-tuple-drop-this` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-return-entry-this` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-call-no-writeback-this` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-ctor-result-zero-object` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-jdk-arraycopy-no-writeback` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-jdk-arraycopy-equal-path-reads-after-rebind` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-jdk-fill-narrow-no-conversion` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-jdk-copyof-writes-back-source` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-const-scalar-no-width-conversion` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-const-array-child-id-off-by-one` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-const-array-elements-reversed` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `emit-const-name-from-class-only` | emit | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-array-write-allowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-array-write-local-alias-missed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-return-allowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-store-into-owned-tree-allowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-pass-writer-allowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-pass-to-static-reader-allowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-pass-scalar-reader-refused` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-statics-read-anchored-as-allocation` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-extracted-constants-word-not-listed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-jdk-arraycopy-equal-path-rejected` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-jdk-arraycopy-unequal-paths-accepted` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-jdk-fill-summary-no-write` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-jdk-arraycopy-dst-write-missing` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-jdk-copyof-result-shares-source` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-jdk-externals-list-direct-only` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-alias-return-params-borrowed` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-alias-return-fresh-moved` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-null-elements-return` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-null-elements-store` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-null-elements-maybe-null-use` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-ambiguous-path-merge` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-ambiguous-path-slot-write-stale` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-off-ambiguous-path-index-assign-stale` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-summary-writes-store-readonly` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-summary-writes-last-param-readonly` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-summary-writes-move-readonly` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-kn4-refine-equal-binding` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-kn4-allocation-rule-dropped` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `own-kn4-null-arg-unflagged-param` | own | missed | missed | not-run | not applicable | unreached construct | 0 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `sem-select-case-default` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-conv-i2b-keeps` | runtime | caught | not-run | not-run | caught | — | javac/java/tricky/AlgoCrcStep (the mutant's Tv.lean is refused; its control builds) |
| `sem-conv-i2s-keeps` | runtime | missed | not-run | missed | survived | gap | 9 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `sem-conv-i2c-keeps` | runtime | missed | not-run | missed | survived | gap | 9 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `sem-cmp-lt-unsigned` | runtime | caught | not-run | not-run | caught | — | javac/java/tricky/RecursionGcd (the mutant's Tv.lean is refused; its control builds) |
| `sem-cmp-gt-unsigned` | runtime | caught | not-run | not-run | caught | — | javac/java/tricky/AlgoBinSearch (the mutant's Tv.lean is refused; its control builds) |
| `sem-store-place-wrong-field` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-store-place-next-index` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-read-place-wrong-field` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-jdk-fill-throw-stuck` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-abstract-array-short` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-word-nonnull-root-only` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-word-unshared-no-tree` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-word-disjoint-root-only` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-word-constants-unchecked` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-word-inrange-unchecked` | runtime | missed | not-run | missed | survived | gap | 9 reached theorem-bearing Tv module(s) build; 0 header-only module(s) have no kill criterion |
| `sem-runstmts-reversed` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-loop-break-continues` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-loop-continue-breaks` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-loop-runs-once` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-check-divisor-npe` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-check-nonnull-arith` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-check-index-negsize` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-check-newsize-aioobe` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-call-cha-other-method` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
| `sem-arr-store-next-index` | runtime | not-run | not-run | not-run | harness error | — | javac/java/tricky/AlgoAdler: mutant Tv check is not a positioned theorem refusal: error: build failed |
