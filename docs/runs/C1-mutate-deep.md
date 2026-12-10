# Mutation report

Tier: **deep**. Control: unmutated copy, `--ops all --profile deep`: pass, 0 rows, 0 mismatches; unmutated copy, `achates diff --method all --profile deep`: pass, 0 mismatches, mutation-result	gen.G0049Obj#copy(I)[I	gen/kotlinc/s1/c0004	5060	-1		pass; unmutated copy, `achates evidence --all --profile deep`: pass, mutation-unit	evidence	assembler/review/M5-T2c/JdkRefusedUnverified\|review.JdkRefusedUnverified#lenAfterAbs(I)I	pass; unmutated copy, `lake build AchatesProof.Array AchatesProof.Runtime`: pass.

Kill rate = caught / (selected minus checked equivalent). Stale patches, compile failures, misses and harness errors remain in the denominator.

| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| runtime | 105 | 105 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| jdk | 26 | 26 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| lift | 48 | 21 | 0 | 0 | 0 | 0 | 16 | 11 | 43.75% |
| structure | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| own | 37 | 24 | 2 | 0 | 0 | 0 | 5 | 6 | 64.86% |
| emit | 14 | 14 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| ir | 6 | 2 | 0 | 0 | 0 | 0 | 0 | 4 | 33.33% |
| kotlin | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| all | 242 | 198 | 2 | 0 | 0 | 0 | 21 | 21 | 81.82% |

Rows to first mismatch count a deterministic prefix of a suite's result order, including the mismatching row. Rows run also include the rest of the failing batch and other rows already executed. Each suite has one worker. Conformance completes its profile; differential stops after its first failing batch. Counts for earlier passing suites are listed separately; evidence and proofs have no input-row prefix (—).

| ID | Component | Result | Caught by | Detection | Profile | Rows run | Rows to first mismatch | First method/op | Detail |
|---|---|---|---|---|---|---:|---:|---|---|
| rt-ishl-mask6 | runtime | caught | conformance:ishl | oracle | deep | 121123 | 4 | ishl | — |
| rt-ishl-nomask | runtime | caught | conformance:ishl | oracle | deep | 121123 | 4 | ishl | — |
| rt-ishl-mask4 | runtime | caught | conformance:ishl | oracle | deep | 121123 | 13 | ishl | — |
| rt-ishr-logical | runtime | caught | conformance:ishr | oracle | deep | 121123 | 2 | ishr | — |
| rt-ishr-mask6 | runtime | caught | conformance:ishr | oracle | deep | 121123 | 4 | ishr | — |
| rt-ishr-nomask | runtime | caught | conformance:ishr | oracle | deep | 121123 | 4 | ishr | — |
| rt-iushr-arith | runtime | caught | conformance:iushr | oracle | deep | 121123 | 2 | iushr | — |
| rt-iushr-mask6 | runtime | caught | conformance:iushr | oracle | deep | 121123 | 4 | iushr | — |
| rt-lshl-mask5 | runtime | caught | conformance:lshl | oracle | deep | 121203 | 4 | lshl | — |
| rt-lshl-mask7 | runtime | caught | conformance:lshl | oracle | deep | 121203 | 7 | lshl | — |
| rt-lshl-nomask | runtime | caught | conformance:lshl | oracle | deep | 121203 | 7 | lshl | — |
| rt-lshr-logical | runtime | caught | conformance:lshr | oracle | deep | 121203 | 2 | lshr | — |
| rt-lshr-mask5 | runtime | caught | conformance:lshr | oracle | deep | 121203 | 4 | lshr | — |
| rt-lushr-arith | runtime | caught | conformance:lushr | oracle | deep | 121203 | 2 | lushr | — |
| rt-lushr-mask5 | runtime | caught | conformance:lushr | oracle | deep | 121203 | 4 | lushr | — |
| rt-idiv-minneg-throws | runtime | caught | conformance:idiv | oracle | deep | 169699 | 14 | idiv | — |
| rt-idiv-unsigned | runtime | caught | conformance:idiv | oracle | deep | 169699 | 14 | idiv | — |
| rt-idiv-floor | runtime | caught | conformance:idiv | oracle | deep | 169699 | 24 | idiv | — |
| rt-idiv-zero-nothrow | runtime | caught | conformance:idiv | oracle | deep | 169699 | 1 | idiv | — |
| rt-idiv-zero-wrong-class | runtime | caught | conformance:idiv | oracle | deep | 169699 | 1 | idiv | — |
| rt-idiv-zero-dividend-ok | runtime | caught | conformance:idiv | oracle | deep | 169699 | 1 | idiv | — |
| rt-idiv-div | runtime | caught | conformance:idiv | oracle | deep | 169699 | 1 | idiv | — |
| rt-irem-sign-of-divisor | runtime | caught | conformance:irem | oracle | deep | 169699 | 24 | irem | — |
| rt-irem-unsigned | runtime | caught | conformance:irem | oracle | deep | 169699 | 14 | irem | — |
| rt-irem-minneg-throws | runtime | caught | conformance:irem | oracle | deep | 169699 | 14 | irem | — |
| rt-irem-zero-returns-dividend | runtime | caught | conformance:irem | oracle | deep | 169699 | 1 | irem | — |
| rt-irem-no-zero-test | runtime | caught | conformance:irem | oracle | deep | 169699 | 1 | irem | — |
| rt-ldiv-minneg-throws | runtime | caught | conformance:ldiv | oracle | deep | 170235 | 14 | ldiv | — |
| rt-ldiv-zero-low32 | runtime | caught | conformance:ldiv | oracle | deep | 170235 | 20 | ldiv | — |
| rt-ldiv-unsigned | runtime | caught | conformance:ldiv | oracle | deep | 170235 | 14 | ldiv | — |
| rt-ldiv-floor | runtime | caught | conformance:ldiv | oracle | deep | 170235 | 24 | ldiv | — |
| rt-lrem-sign-of-divisor | runtime | caught | conformance:lrem | oracle | deep | 170235 | 24 | lrem | — |
| rt-lrem-zero-low32 | runtime | caught | conformance:lrem | oracle | deep | 170235 | 20 | lrem | — |
| rt-lrem-minneg-throws | runtime | caught | conformance:lrem | oracle | deep | 170235 | 14 | lrem | — |
| rt-checkdivisor-low32 | runtime | caught | diff:deep | oracle | deep | 4177268 | 4177266 | pitfall.PitDivMinLong#div(JJ)J (javac/java/pitfall/PitDivMinLong) | 47 |
| rt-iadd-saturating | runtime | caught | conformance:iadd | oracle | deep | 169714 | 1 | iadd | — |
| rt-isub-swapped | runtime | caught | conformance:isub | oracle | deep | 169722 | 2 | isub | — |
| rt-imul-saturating | runtime | caught | conformance:imul | oracle | deep | 169721 | 1 | imul | — |
| rt-ineg-saturating | runtime | caught | conformance:ineg | oracle | deep | 198317 | 1 | ineg | — |
| rt-ineg-complement | runtime | caught | conformance:ineg | oracle | deep | 198317 | 1 | ineg | — |
| rt-ladd-saturating | runtime | caught | conformance:ladd | oracle | deep | 170251 | 1 | ladd | — |
| rt-lsub-swapped | runtime | caught | conformance:lsub | oracle | deep | 170258 | 2 | lsub | — |
| rt-lmul-32bit | runtime | caught | conformance:lmul | oracle | deep | 170257 | 1 | lmul | — |
| rt-lneg-complement | runtime | caught | conformance:lneg | oracle | deep | 198331 | 1 | lneg | — |
| rt-lneg-saturating | runtime | caught | conformance:lneg | oracle | deep | 198331 | 1 | lneg | — |
| rt-iand-as-or | runtime | caught | conformance:iand | oracle | deep | 169722 | 1 | iand | — |
| rt-ior-as-xor | runtime | caught | conformance:ior | oracle | deep | 169722 | 3 | ior | — |
| rt-ixor-as-or | runtime | caught | conformance:ixor | oracle | deep | 169722 | 3 | ixor | — |
| rt-land-as-or | runtime | caught | conformance:land | oracle | deep | 170258 | 1 | land | — |
| rt-lor-as-xor | runtime | caught | conformance:lor | oracle | deep | 170258 | 3 | lor | — |
| rt-lxor-as-or | runtime | caught | conformance:lxor | oracle | deep | 170258 | 3 | lxor | — |
| rt-land-low32 | runtime | caught | conformance:land | oracle | deep | 170258 | 3 | land | — |
| rt-i2l-zero-extend | runtime | caught | conformance:i2l | oracle | deep | 198317 | 1 | i2l | — |
| rt-l2i-saturate | runtime | caught | conformance:l2i | oracle | deep | 198403 | 1 | l2i | — |
| rt-l2i-high-bits | runtime | caught | conformance:l2i | oracle | deep | 198403 | 1 | l2i | — |
| rt-l2i-low31-signext | runtime | caught | conformance:l2i | oracle | deep | 198403 | 4 | l2i | — |
| rt-tobool-nonzero | runtime | caught | conformance:toBool | oracle | deep | 198319 | 3 | toBool | — |
| rt-tobool-eq-one | runtime | caught | conformance:toBool | oracle | deep | 198319 | 4 | toBool | — |
| rt-tobool-sign | runtime | caught | conformance:toBool | oracle | deep | 198319 | 2 | toBool | — |
| rt-ofbool-minus1 | runtime | caught | conformance:ofBool | oracle | deep | 2 | 2 | ofBool | — |
| rt-ofbool-inverted | runtime | caught | conformance:ofBool | oracle | deep | 2 | 1 | ofBool | — |
| rt-exn-arith-name | runtime | caught | conformance:idiv | oracle | deep | 169699 | 1 | idiv | — |
| rt-exn-arith-chain | runtime | caught | proofs:AchatesProof.Runtime | error | — | 0 | — | — | AchatesProof/Runtime.lean:43:0: Expression |
| rt-icmplt-unsigned | runtime | caught | conformance:icmplt | oracle | deep | 169713 | 10 | icmplt | — |
| rt-icmple-unsigned | runtime | caught | conformance:icmple | oracle | deep | 169713 | 10 | icmple | — |
| rt-icmpgt-unsigned | runtime | caught | conformance:icmpgt | oracle | deep | 169713 | 10 | icmpgt | — |
| rt-icmpge-unsigned | runtime | caught | conformance:icmpge | oracle | deep | 169713 | 10 | icmpge | — |
| rt-icmplt-nonstrict | runtime | caught | conformance:icmplt | oracle | deep | 169713 | 1 | icmplt | — |
| rt-icmple-strict | runtime | caught | conformance:icmple | oracle | deep | 169713 | 1 | icmple | — |
| rt-icmpgt-nonstrict | runtime | caught | conformance:icmpgt | oracle | deep | 169713 | 1 | icmpgt | — |
| rt-icmpge-strict | runtime | caught | conformance:icmpge | oracle | deep | 169713 | 1 | icmpge | — |
| rt-icmplt-swapped | runtime | caught | conformance:icmplt | oracle | deep | 169713 | 10 | icmplt | — |
| rt-icmpge-swapped | runtime | caught | conformance:icmpge | oracle | deep | 169713 | 10 | icmpge | — |
| rt-icmpeq-low16 | runtime | caught | conformance:icmpeq | oracle | deep | 169713 | 12 | icmpeq | — |
| rt-icmpne-low16 | runtime | caught | conformance:icmpne | oracle | deep | 169713 | 12 | icmpne | — |
| rt-icmpeq-as-le | runtime | caught | conformance:icmpeq | oracle | deep | 169713 | 10 | icmpeq | — |
| rt-icmpne-as-lt | runtime | caught | conformance:icmpne | oracle | deep | 169713 | 11 | icmpne | — |
| rt-lcmp-unsigned | runtime | caught | conformance:lcmp | oracle | deep | 171830 | 12 | lcmp | — |
| rt-lcmp-inverted | runtime | caught | conformance:lcmp | oracle | deep | 171830 | 12 | lcmp | — |
| rt-lcmp-low32 | runtime | caught | conformance:lcmp | oracle | deep | 171830 | 12 | lcmp | — |
| rt-lcmp-equal-is-1 | runtime | caught | conformance:lcmp | oracle | deep | 171830 | 1 | lcmp | — |
| rt-lcmp-equal-is-neg1 | runtime | caught | conformance:lcmp | oracle | deep | 171830 | 1 | lcmp | — |
| rt-lcmp-difference | runtime | caught | conformance:lcmp | oracle | deep | 171830 | 12 | lcmp | — |
| ir-break-outer | structure | caught | diff:deep | oracle | deep | 21372073 | 21372067 | tricky.LabeledContinue#sumSkip(I)I (javac/java/tricky/LabeledContinue) | 49 |
| ir-continue-as-break | structure | caught | diff:deep | oracle | deep | 20516285 | 20516283 | tricky.ArrBubbleSort#sortFlag([I)I (javac/java/tricky/ArrBubbleSort) | 1 |
| ir-drop-else | structure | caught | diff:deep | oracle | deep | 3913987 | 3913985 | pitfall.PitCompareSigned#absNeg(I)I (javac/java/pitfall/PitCompareSigned) | 3 |
| ir-swap-arms | structure | caught | diff:deep | oracle | deep | 208327 | 208320 | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V (javac/java/ownership/OwnCtorFreshField) | 6 |
| ir-cmp-strict | structure | caught | diff:deep | oracle | deep | 208327 | 208320 | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V (javac/java/ownership/OwnCtorFreshField) | 6 |
| ir-fallthrough-break | structure | caught | diff:deep | oracle | deep | 19525036 | 19525030 | spec.SwitchOnNarrow#fallThrough(B)I (javac/java/spec/SwitchOnNarrow) | 0 |
| lean-exit-tag-swap | emit | caught | diff:deep | oracle | deep | 9849982 | 9849975 | spec.ConstStringToExn#inLoop([I)V (javac/java/spec/ConstStringToExn) | 4 |
| lean-tuple-swap | emit | caught | diff:deep | oracle | deep | 5106370 | 5106364 | pitfall.PitLoopCounterOverflow#countInclusive(III)I (javac/java/pitfall/PitLoopCounterOverflow) | 1 |
| rt-baload-zeroext | runtime | caught | conformance:baload | oracle | deep | 100190 | 26 | baload | — |
| rt-saload-zeroext | runtime | caught | conformance:saload | oracle | deep | 100173 | 26 | saload | — |
| rt-caload-signext | runtime | caught | conformance:caload | oracle | deep | 100173 | 23 | caload | — |
| rt-ofbyte-zeroext | runtime | caught | conformance:ofByte | oracle | deep | 256 | 1 | ofByte | — |
| rt-i2b-zeroext | runtime | caught | conformance:i2b | oracle | deep | 198325 | 3 | i2b | — |
| rt-i2s-zeroext | runtime | caught | conformance:i2s | oracle | deep | 198325 | 3 | i2s | — |
| rt-i2c-signext | runtime | caught | conformance:i2c | oracle | deep | 198325 | 3 | i2c | — |
| rt-zastore-nonzero | runtime | caught | conformance:zastore | oracle | deep | 103403 | 1 | zastore | — |
| rt-bastore-mask7 | runtime | caught | conformance:bastore | oracle | deep | 105052 | 1 | bastore | — |
| rt-iaload-index-le | runtime | caught | conformance:iaload | oracle | deep | 100173 | 5 | iaload | — |
| rt-iaload-null-zero | runtime | caught | conformance:iaload | oracle | deep | 100173 | 1 | iaload | — |
| rt-iaload-index-first | runtime | caught | conformance:iaload | oracle | deep | 100173 | 2 | iaload | — |
| rt-iastore-lost | runtime | caught | conformance:iastore | oracle | deep | 103064 | 1 | iastore | — |
| rt-arraylength-null-zero | runtime | caught | conformance:arraylength | oracle | deep | 100014 | 12 | arraylength | — |
| rt-newarrayi-neg-empty | runtime | caught | conformance:newarrayI | oracle | deep | 154 | 3 | newarrayI | — |
| rt-newarrayi-neg-class | runtime | caught | conformance:newarrayI | oracle | deep | 154 | 3 | newarrayI | — |
| rt-newarrayz-fill-true | runtime | caught | conformance:newarrayZ | oracle | deep | 154 | 2 | newarrayZ | — |
| rt-checkindex-dropped | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:94:0: Expression |
| rt-checkindex-le | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:96:0: Expression |
| rt-checkindex-null-ok | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:94:0: Expression |
| rt-checkindex-signed | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:97:0: Expression |
| rt-checkindex-last-out | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:95:0: Expression |
| lift-drop-check-index | lift | harness error | diff:deep | error | deep | — | — | — | achates diff: 618 error(s) before any run (run `achates fixtures build`) |
| lift-drop-check-index-store | lift | harness error | diff:deep | error | deep | — | — | — | achates diff: 432 error(s) before any run (run `achates fixtures build`) |
| own-off-alias-store-params-borrowed | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnStoreParamIntoNested.java ownership.OwnStoreParamIntoNested#storeParam([[I[I)V, java/ownership/OwnStoreRowAlias.java ownership.OwnStoreRowAlias#rowAlias([[I)V, java/ownership/OwnStoreRowAlias.java ownership.OwnStoreRowAlias#rowAliasLocal([[III)V |
| own-off-alias-store-fresh-allocations | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnMoveIntoTwoRows.java ownership.OwnMoveIntoTwoRows#moveBoth([[I[[I)V, java/ownership/OwnMovePartOfFresh.java ownership.OwnMovePartOfFresh#partOfFresh([[I)[[I, java/ownership/OwnMoveRowTwice.java ownership.OwnMoveRowTwice#moveTwice([[I)V |
| own-off-alias-args | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#both()V, java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#interiorBoth(Lownership/OwnArgsInterior;)V, java/ownership/OwnArgsSameArray.java ownership.OwnArgsSameArray#copySame([II)V |
| own-off-alias-args-write-read | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnArgsSameArray.java ownership.OwnArgsSameArray#copySame([II)V, java/ownership/OwnArgsSameArray.java ownership.OwnArgsSameArray#selfCopy(I)V, java/ownership/OwnArgsSelf.java ownership.OwnArgsSelf#twice(I)V |
| own-off-alias-args-both-written | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#both()V, java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#interiorBoth(Lownership/OwnArgsInterior;)V, kotlin/ownership/OwnArgsInterior.kt ownership.OwnArgsInterior#both()V |
| own-alias-args-index-vars-distinct | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnArgsSameRow.java ownership.OwnArgsSameRow#sameRowVar([[III)V, java/ownership/OwnExternalArraycopyAlias.java ownership.OwnExternalArraycopyAlias#callRows([[IIII)V, java/spec/JdkArraycopyRows.java spec.JdkArraycopyRows#viaWrapperRowsOfParams([[IIII)V |
| own-alias-args-receiver-skipped | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnArgsSelf.java ownership.OwnArgsSelf#twice(I)V, java/ownership/OwnArgsSelf.java ownership.OwnArgsSelf#doubleIt(Lownership/OwnArgsSelf;I)V, java/tricky/ObjectMethodCalls.java tricky.ObjectMethodCalls#selfAdd(I)V |
| own-alias-args-read-only-rejected | own | harness error | evidence:all | oracle | deep | — | — | — | STALE evidence result: kotlinc/kotlin/tricky/ObjectMethodCalls.evidence.json (no active fixture and wired compiler produces it) |
| own-summary-drop-callee-writes | own | harness error | evidence:all | oracle | deep | — | — | — | STALE evidence result: kotlinc/review/M4/KAccepts.evidence.json (no active fixture and wired compiler produces it) |
| own-summary-drop-receiver-writes | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnArgsDisjoint.java ownership.OwnArgsDisjoint#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V, java/ownership/OwnDispatchFinalClass.java ownership.OwnDispatchFinalClass#run(Lownership/Counter;I)I, java/ownership/OwnDispatchFinalMethod.java ownership.OwnDispatchFinalMethod#run(Lownership/Gauge;I)I |
| own-summary-scc-single-round | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnSummaryMutualWrite.java ownership.OwnSummaryMutualWrite#evenPair([I[II)V, java/ownership/OwnSummaryMutualWrite.java ownership.OwnSummaryMutualWrite#callEvenSame([I)V, kotlin/ownership/OwnSummaryMutualWrite.kt ownership.OwnSummaryMutualWriteKt#evenPair([I[II)V |
| emit-tuple-drop-this | emit | caught | diff:deep | error | deep | 8 | 1 | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | 37 |
| emit-return-entry-this | emit | caught | diff:deep | oracle | deep | 8 | 2 | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | 14 |
| emit-call-no-writeback-this | emit | caught | diff:deep | oracle | deep | 5068 | 5062 | ownership.OwnArgsDisjoint#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | 3 |
| emit-ctor-result-zero-object | emit | caught | diff:deep | oracle | deep | 197680 | 197673 | ownership.OwnCtorFreshField#<init>(I)V (javac/java/ownership/OwnCtorFreshField) | 63 |
| rt-jdk-abs-i-saturate | jdk | caught | conformance:jdk_math_abs_i | oracle | deep | 100319 | 3 | jdk_math_abs_i | — |
| rt-jdk-abs-j-minus-one | jdk | caught | conformance:jdk_math_abs_j | oracle | deep | 100410 | 2 | jdk_math_abs_j | — |
| rt-jdk-min-i-unsigned | jdk | caught | conformance:jdk_math_min_i | oracle | deep | 101394 | 1 | jdk_math_min_i | — |
| rt-jdk-max-j-picks-min | jdk | caught | conformance:jdk_math_max_j | oracle | deep | 101868 | 1 | jdk_math_max_j | — |
| rt-jdk-min-j-difference-sign | jdk | caught | conformance:jdk_math_min_j | oracle | deep | 101868 | 1 | jdk_math_min_j | — |
| rt-jdk-nlz-i-zero-is-zero | jdk | caught | conformance:jdk_integer_nlz | oracle | deep | 100319 | 1 | jdk_integer_nlz | — |
| rt-jdk-ntz-j-zero-is-zero | jdk | caught | conformance:jdk_long_ntz | oracle | deep | 100410 | 1 | jdk_long_ntz | — |
| rt-jdk-bitcount-i-sign-dropped | jdk | caught | conformance:jdk_integer_bitcount | oracle | deep | 100319 | 2 | jdk_integer_bitcount | — |
| rt-jdk-bitcount-j-low-word | jdk | caught | conformance:jdk_long_bitcount | oracle | deep | 100410 | 2 | jdk_long_bitcount | — |
| rt-jdk-rotl-i-mask4 | jdk | caught | conformance:jdk_integer_rotl | oracle | deep | 106820 | 3 | jdk_integer_rotl | — |
| rt-jdk-rotr-i-direction | jdk | caught | conformance:jdk_integer_rotr | oracle | deep | 106820 | 2 | jdk_integer_rotr | — |
| rt-jdk-rotl-j-mask5 | jdk | caught | conformance:jdk_long_rotl | oracle | deep | 112100 | 4 | jdk_long_rotl | — |
| rt-jdk-rotr-j-mod32 | jdk | caught | conformance:jdk_long_rotr | oracle | deep | 112100 | 4 | jdk_long_rotr | — |
| rt-jdk-arraycopy-forward-overlap | jdk | caught | conformance:jdk_arraycopy_i | oracle | deep | 107535 | 18 | jdk_arraycopy_i | — |
| rt-jdk-arraycopy-no-source-end | jdk | caught | conformance:jdk_arraycopy_i | oracle | deep | 107535 | 21 | jdk_arraycopy_i | — |
| rt-jdk-arraycopy-zero-at-end | jdk | caught | conformance:jdk_arraycopy_i | oracle | deep | 107535 | 9 | jdk_arraycopy_i | — |
| rt-jdk-arraycopy-negative-length | jdk | caught | conformance:jdk_arraycopy_i | oracle | deep | 107535 | 31 | jdk_arraycopy_i | — |
| rt-jdk-arraycopy-wrong-class | jdk | caught | conformance:jdk_arraycopy_i | oracle | deep | 107535 | 10 | jdk_arraycopy_i | — |
| rt-jdk-arraycopy-range-before-null | jdk | caught | conformance:jdk_arraycopy_i | oracle | deep | 107535 | 4 | jdk_arraycopy_i | — |
| rt-jdk-fill-i-null-returns-null | jdk | caught | conformance:jdk_arrays_fill_i | oracle | deep | 100693 | 1 | jdk_arrays_fill_i | — |
| rt-jdk-fill-b-last-cell | jdk | caught | conformance:jdk_arrays_fill_b | oracle | deep | 104102 | 6 | jdk_arrays_fill_b | — |
| rt-jdk-fill-j-empty-throws | jdk | caught | conformance:jdk_arrays_fill_j | oracle | deep | 100697 | 3 | jdk_arrays_fill_j | — |
| rt-jdk-copyof-i-no-truncate | jdk | caught | conformance:jdk_arrays_copyof_i | oracle | deep | 100884 | 12 | jdk_arrays_copyof_i | — |
| rt-jdk-copyof-z-pads-true | jdk | caught | conformance:jdk_arrays_copyof_z | oracle | deep | 14420 | 7 | jdk_arrays_copyof_z | — |
| rt-jdk-copyof-j-negative-first | jdk | caught | conformance:jdk_arrays_copyof_j | oracle | deep | 100884 | 3 | jdk_arrays_copyof_j | — |
| rt-jdk-copyof-b-sign-pad | jdk | caught | conformance:jdk_arrays_copyof_b | oracle | deep | 100884 | 7 | jdk_arrays_copyof_b | — |
| lift-const-d1-nestmate-link | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticNestmateRead.java spec.StaticNestmateRead$Peer#read(I)I |
| lift-const-d1-owner-subclass-link | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticReadViaSubclass.java spec.StaticReadViaSubclass#viaSubclass(I)I, java/spec/StaticReadViaSubclass.java spec.StaticReadViaSubclass#lengthViaSubclass()I |
| lift-const-d1-descriptor-ignored | lift | harness error | diff:deep | error | deep | — | — | — | achates diff: 1 error(s) before any run (run `achates fixtures build`) |
| lift-const-d2-superinterface-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableImplements.java spec.StaticTableImplements#at(I)I, java/spec/StaticTableImplements.java spec.StaticTableImplements#sum(I)I |
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-d2-interface-holder-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticInterfaceTable.java spec.StaticInterfaceTable#sum(I)I, java/spec/StaticInterfaceTable.java spec.StaticInterfaceTable#at(I)I |
| lift-const-d2-writer-scan-named-owner-only | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d2-writer-scan-named-owner-only | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-d2-writer-scan-reachable-only | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d2-writer-scan-reachable-only | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-d3-backward-branch-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticClinitLoop.java spec.StaticClinitLoop#square(I)I, java/spec/StaticClinitLoop.java spec.StaticClinitLoop#literal(I)I, kotlin/spec/StaticClinitLoop.kt spec.StaticClinitLoopKt#square(I)I |
| lift-const-d3-invokestatic-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnClinitCallsUnmodeled.java ownership.OwnClinitCallsUnmodeled#read(I)I, kotlin/ownership/OwnClinitCallsUnmodeled.kt ownership.OwnClinitCallsUnmodeledKt#read(I)I |
| lift-const-d3-handler-allowed | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d3-handler-allowed | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-d3-second-clinit-unchecked | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d3-second-clinit-unchecked | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-d3-multianew-sum-of-counts | lift | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|1\|tests/fixtures/java/spec/StaticTableBound.java:1: ir-extract-failed: ecj: spec.BoundExact2#atA(I)I: the lifted document is invalid (a bug of the lifter): V-CST-4 - /constants/3: more than 1024 constant array elements for spec.BoundOverMulti	error |
| lift-const-d3-bound-exclusive | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableBound.java spec.StaticTableBound#at(I)I, java/spec/StaticTableBound.java spec.BoundExact2#atA(I)I, java/spec/StaticTableBound.java spec.BoundExact2#atB(I)I |
| lift-const-d3-bound-per-allocation | lift | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|1\|tests/fixtures/java/spec/StaticTableBound.java:1: ir-extract-failed: ecj: spec.BoundExact2#atA(I)I: the lifted document is invalid (a bug of the lifter): V-CST-4 - /constants/4: more than 1024 constant array elements for spec.BoundOver2	error |
| lift-const-d3-aconst-null-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticClinitNullConst.java spec.StaticClinitNullConst#okAt(I)I, java/spec/StaticClinitNullConst.java spec.StaticClinitNullConst#noneAt(I)I, java/spec/StaticClinitNullConst.java spec.StaticClinitNullConst#noneLength()I |
| lift-const-d4-version50-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableV50.asm spec.StaticTableV50#at50(I)I, java/spec/StaticTableV50.asm spec.StaticTableV50#len50()I, java/spec/VerifierChoiceConstant.asm spec.VerifierChoiceConstant#at50(I)I |
| lift-const-d4-loader-defines-classpath | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableLinksOther.java spec.LinksThrow#at(I)I, java/spec/StaticTableLinksOther.java spec.LinksSuper#at(I)I, java/spec/StaticTableLinksOther.java spec.LinksIface#at(I)I |
| lift-const-d4-loader-reused | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d4-loader-reused | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-const-walk-identity-unchecked | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#gridAt(II)I, java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#aAt(I)I, java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#bAt(I)I |
| lift-const-walk-sharing-within-field-only | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#aAt(I)I, java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#bAt(I)I, kotlin/spec/StaticTableSharedRow.kt spec.StaticTableSharedRowKt#aAt(I)I |
| lift-const-walk-sharing-first-field-only | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#aAt(I)I, kotlin/spec/StaticTableSharedRow.kt spec.StaticTableSharedRowKt#aAt(I)I |
| lift-const-null-value-unchecked | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticNullTop.asm spec.StaticNullTop#readNull(I)I, java/spec/StaticNullTop.asm spec.StaticNullTop#lengthNull()I |
| lift-const-null-row-allowed | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/StaticClinitNullRow.java spec.StaticClinitNullRow#rowLength(I)I |
| lift-cf1-compare-decoded-only | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf1-compare-decoded-only | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-cf1-unused-entries-skipped | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf1-unused-entries-skipped | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-cf2-off | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf2-off | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-cf2-name-only | lift | harness error | — | — | — | — | — | — | harness error: assembler/java/spec/ArrStoreNarrow.error:1: internal-failure: assembler: spec.ArrStoreNarrow#boolStore(I)I: the JVM's check class failed for another reason than the verifier: java.lang.IllegalStateException: the reader failed during a link |
| lift-cf4-off | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf4-off | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-cf4-nesthost-threshold-56 | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf4-nesthost-threshold-56 | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-cf4-code-attributes-unchecked | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf4-code-attributes-unchecked | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-cf3-checks-used-classes-only | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-cf3-checks-used-classes-only | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-jdk-arraycopy-unequal-types-linked | lift | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|2\|tests/fixtures/kotlin/spec/JdkArraycopyMixed.kt:1: ir-extract-failed: kotlinc: spec.JdkArraycopyMixedKt#byteToBoolean([B[ZI)V: the lifted document is invalid (a bug of the lifter): V-JDK-1 spec.JdkArraycopyMixedKt#byteToBoolean([B[ZI)V /methods/1/body/4/args: arraycopy needs local operands of one primitive array type (and 4 more)	error |
| lift-jdk-arraycopy-merge-typed-linked | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-jdk-range-fill-linked | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/JdkArraysFill.java spec.JdkArraysFill#rangeI([IIII)V, java/spec/JdkArraysFill.java spec.JdkArraysFill#rangeJ([JIIJ)V, java/spec/JdkArraysFill.java spec.JdkArraysFill#rangeB([BIIB)V |
| lift-jdk-link-owner-ignored | lift | caught | evidence:all | oracle | deep | — | — | — | java/spec/JdkLookalike.java spec.JdkLookalike#viaOwnAbs(I)I, java/spec/JdkLookalike.java spec.JdkLookalike#viaOwnMinMax(II)I, java/spec/JdkLookalike.java spec.JdkLookalike#viaOwnBits(I)I |
| lift-jdk-link-unlisted-same-class | lift | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|14\|tests/fixtures/kotlin/spec/JdkUnlisted.kt:1: ir-extract-failed: kotlinc: spec.JdkUnlistedKt#absExact(I)I: the lifted document is invalid (a bug of the lifter): V-CALL-2 spec.JdkUnlistedKt#absExact(I)I /methods/0/body/0/value/target: "java.lang.Math#absExact(I)I" is not the id of a lifted method of this document (and 12 more)	error |
| lift-jdk-link-interface-methodref | lift | not applicable | evidence:all | pass | deep | — | — | — | — |
| lift-jdk-link-interface-methodref | lift | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| lift-jdk-narrow-arg-range-unchecked | lift | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|0\|tests/fixtures/java/spec/JdkNarrowArgsRaw.asm:1: ir-extract-failed: assembler: spec.JdkNarrowArgsRaw#fillB200([B)V: the lifted document is invalid (a bug of the lifter): V-JDK-2 spec.JdkNarrowArgsRaw#fillB200([B)V /methods/0/body/1/args/1: a JDK narrow argument must be in range of B (3.2.3) (and 11 more)	error |
| lift-jdk-nonnull-checks-dropped | lift | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|37\|tests/fixtures/review/M5-T2c/JdkPaths.java:1: ir-extract-failed: ecj: review.JdkPaths#boolTernaryFill([ZI)I: the lifted document is invalid (a bug of the lifter): V-JDK-2 review.JdkPaths#boolTernaryFill([ZI)I /methods/0/body/2/args/0: a JDK array argument is not guarded: statement 0 of its array assigns "s0", which the check read, after the check (and 23 more)	error |
| lift-jdk-copyof-newsize-before-null | lift | caught | evidence:all | oracle | deep | — | — | — | review/M5-T2c/JdkPaths.java review.JdkPaths#copyOfNull(I)I |
| emit-jdk-arraycopy-no-writeback | emit | caught | diff:deep | oracle | deep | 444220 | 444215 | ownership.OwnExternalArraycopyAlias#shiftUp([II)V (javac/java/ownership/OwnExternalArraycopyAlias) | 74 |
| emit-jdk-arraycopy-equal-path-reads-after-rebind | emit | caught | diff:deep | oracle | deep | 444220 | 444215 | ownership.OwnExternalArraycopyAlias#shiftUp([II)V (javac/java/ownership/OwnExternalArraycopyAlias) | 72 |
| emit-jdk-fill-narrow-no-conversion | emit | caught | diff:deep | error | deep | 40586712 | — | — | 0 |
| emit-jdk-copyof-writes-back-source | emit | caught | diff:deep | oracle | deep | 12804983 | 12804980 | spec.JdkArraysCopyOf#independent([II)I (javac/java/spec/JdkArraysCopyOf) | 2 |
| emit-const-scalar-no-width-conversion | emit | caught | diff:deep | error | deep | 59003117 | — | — | 0 |
| emit-const-array-child-id-off-by-one | emit | caught | diff:deep | error | deep | 41113933 | — | — | 0 |
| emit-const-array-elements-reversed | emit | caught | diff:deep | oracle | deep | 176530 | 176523 | ownership.OwnClinitTable#fib(I)I (javac/java/ownership/OwnClinitTable) | 69 |
| emit-const-name-from-class-only | emit | caught | diff:deep | error | deep | 59040149 | — | — | 0 |
| own-statics-array-write-allowed | own | not applicable | evidence:all | pass | deep | — | — | — | — |
| own-statics-array-write-allowed | own | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| own-statics-array-write-local-alias-missed | own | not applicable | evidence:all | pass | deep | — | — | — | — |
| own-statics-return-allowed | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnStaticTableReturned.java ownership.OwnStaticTableReturned#table()[I, java/ownership/OwnStaticTableReturned.java ownership.OwnStaticTableReturned#row(I)[I, java/ownership/OwnStaticTableReturned.java ownership.OwnStaticTableReturned#rowViaLocal(I)[I |
| own-statics-store-into-owned-tree-allowed | own | not applicable | evidence:all | pass | deep | — | — | — | — |
| own-statics-store-into-owned-tree-allowed | own | not applicable | diff:deep | pass | deep | 59050724 | — | — | — |
| own-statics-pass-writer-allowed | own | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|2\|tests/fixtures/kotlin/ownership/OwnStaticTablePassed.kt:1: internal-error: kotlinc: java.lang.IllegalStateException at achates.emit.Flow.refuseFrozenWrite: internal: the checker accepted a write to a static constant	error |
| own-statics-pass-to-static-reader-allowed | own | not applicable | evidence:all | pass | deep | — | — | — | — |
| own-statics-pass-scalar-reader-refused | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnStaticTablePassed.java ownership.OwnStaticTablePassed#passScaled()I, kotlin/ownership/OwnStaticTablePassed.kt ownership.OwnStaticTablePassedKt#passScaled()I |
| own-statics-read-anchored-as-allocation | own | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|46\|tests/fixtures/kotlin/spec/StaticTableSharedRow.kt:1: internal-error: kotlinc: java.lang.IllegalStateException at achates.emit.Heap.<init>: internal: spec.StaticTableSharedRowKt#distinctAt(II)I reaches A(0), whose allocation the resolution does not show	error |
| own-extracted-constants-word-not-listed | own | survived | evidence:all | pass | deep | — | — | — | — |
| own-jdk-arraycopy-equal-path-rejected | own | harness error | evidence:all | oracle | deep | — | — | — | STALE evidence result: kotlinc/kotlin/spec/JdkArraycopyOverlap.evidence.json (no active fixture and wired compiler produces it) |
| own-jdk-arraycopy-unequal-paths-accepted | own | not applicable | evidence:all | pass | deep | — | — | — | — |
| own-jdk-fill-summary-no-write | own | caught | diff:deep | error | deep | 12904637 | 12904631 | spec.JdkArraysFill#fillI([II)V (javac/java/spec/JdkArraysFill) | 66 |
| own-jdk-arraycopy-dst-write-missing | own | caught | diff:deep | error | deep | 444220 | 444215 | ownership.OwnExternalArraycopyAlias#shiftUp([II)V (javac/java/ownership/OwnExternalArraycopyAlias) | 75 |
| own-jdk-copyof-result-shares-source | own | harness error | evidence:all | oracle | deep | — | — | — | STALE evidence result: kotlinc/kotlin/spec/JdkLookalike.evidence.json (no active fixture and wired compiler produces it) |
| own-jdk-externals-list-direct-only | own | survived | evidence:all | pass | deep | — | — | — | — |
| ir-reader-long-const-wraps-32 | ir | caught | diff:deep | oracle | deep | 1890210 | 1890210 | pitfall.PitAbsMin#absOfMinLong()J (javac/java/pitfall/PitAbsMin) | 0 |
| ir-reader-switch-key-sign-dropped | ir | caught | diff:deep | oracle | deep | 14945747 | 14945735 | spec.LookupSwitch#unsortedScaled(I)I (javac/java/spec/LookupSwitch) | 0 |
| ir-reader-field-final-from-nullable | ir | harness error | evidence:all | oracle | deep | — | — | — | STALE evidence result: kotlinc/review/M4/KRejects.evidence.json (no active fixture and wired compiler produces it) |
| ir-writer-switch-keys-text-order | ir | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|19\|tests/fixtures/review/M2-T3b/Switches.java:1: ir-extract-failed: javac: rv.Switches#fall(I)I: the lifted document is invalid (a bug of the lifter): V-SWITCH-1 rv.Switches#fall(I)I /methods/2/body/0/body/0/body/0/body/1/cases/3/keys/0: the cases ascend by their first key (and 2 more)	error |
| ir-validator-nn1-adjacent-only | ir | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|629\|tests/fixtures/review/M5-T2c/JdkPaths.java:1: ir-extract-failed: ecj: review.JdkPaths#copyRowToParam([[I[II)V: the lifted document is invalid (a bug of the lifter): V-NN-1 review.JdkPaths#copyRowToParam([[I[II)V /methods/4/body/2/value/place/array: a use of "m" has no earlier check of the same operand in its array (and 11 more)	error |
| ir-validator-div1-kill-by-read | ir | harness error | evidence:all | error | deep | — | — | — | mutation-unit	evidence	selector\|16\|tests/fixtures/review/M5-T2c/JdkIndexPaths.java:1: ir-extract-failed: ecj: review.JdkIndexPaths#fillDivRow([[IIII)V: the lifted document is invalid (a bug of the lifter): V-DIV-1 review.JdkIndexPaths#fillDivRow([[IIII)V /methods/4/body/3/value/place/index: idiv is not guarded: statement 2 of its array assigns "k", which the check read, after the check (and 2 more)	error |
| lift-no-freshness-store | lift | harness error | diff:deep | error | deep | — | — | — | achates diff: 2 error(s) before any run (run `achates fixtures build`) |
| lift-iinc-immediate-unsigned | lift | caught | diff:deep | oracle | deep | 4622726 | 4622671 | pitfall.PitFloorDivMod#floorDivHand(II)I (javac/java/pitfall/PitFloorDivMod) | 3 |
| lift-icmp-operands-swapped | lift | caught | diff:deep | oracle | deep | 208327 | 208320 | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V (javac/java/ownership/OwnCtorFreshField) | 8 |
| lift-iushr-as-ishr | lift | caught | diff:deep | oracle | deep | 3218620 | 3218614 | pitfall.PitByteSignedLoad#ushiftRight([BI)I (javac/java/pitfall/PitByteSignedLoad) | 2 |
| own-off-alias-return-params-borrowed | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnReturnField.java ownership.OwnReturnField#getW()[I, java/ownership/OwnReturnField.java ownership.OwnReturnField#inner()[I, java/ownership/OwnReturnFieldOfParam.java ownership.OwnReturnFieldOfParam#wOf(Lownership/Box;)[I |
| own-off-alias-return-fresh-moved | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnMoveRowThenReturn.java ownership.OwnMoveRowThenReturn#moveThenReturn([[I)[I, java/ownership/OwnMoveThenReturn.java ownership.OwnMoveThenReturn#moveRet()[I, java/ownership/OwnMoveThenReturn.java ownership.OwnMoveThenReturn#storeRet(Lownership/Box;)[I |
| own-off-null-elements-return | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnNullReturn.java ownership.OwnNullReturn#nothing()[I, java/ownership/OwnNullReturn.java ownership.OwnNullReturn#maybe(I)[I, java/pitfall/PitNullDefensiveCopy.java pitfall.PitNullDefensiveCopy#copyOrNull([I)[I |
| own-off-null-elements-store | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnNullStoreRow.java ownership.OwnNullStoreRow#clear([[I)V, java/ownership/OwnNullStoreRow.java ownership.OwnNullStoreRow#clearAt([[II)V, kotlin/ownership/OwnNullStoreRow.kt ownership.OwnNullStoreRowKt#clear([[I)V |
| own-off-null-elements-maybe-null-use | own | caught | evidence:all | error | deep | — | — | — | java/ownership/OwnCalleeAfterNpe.java ownership.OwnCalleeAfterNpe#f(I)I, java/ownership/OwnCalleeAfterNpe.java ownership.OwnCalleeAfterNpe#afterNpe(I)I, java/ownership/OwnCalleeAfterNpe.java ownership.OwnCalleeAfterNpe#dead([II)I |
| own-off-ambiguous-path-merge | own | caught | evidence:all | error | deep | — | — | — | java/ownership/OwnAmbigIfJoin.java ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V, java/ownership/OwnAmbigIndexTernary.java ownership.OwnAmbigIndexTernary#idxTernary([[IZ)V, java/ownership/OwnAmbigLoopRebind.java ownership.OwnAmbigLoopRebind#loopRebind([I[II)V |
| own-off-ambiguous-path-slot-write-stale | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnStaleDeepPath.java ownership.OwnStaleDeepPath#deep([[[I)V, java/ownership/OwnStaleMayEqual.java ownership.OwnStaleMayEqual#mayEqual([[III)V, java/ownership/OwnStaleRowMove.java ownership.OwnStaleRowMove#stale([[I)V |
| own-off-ambiguous-path-index-assign-stale | own | caught | evidence:all | oracle | deep | — | — | — | java/ownership/OwnLenReassigned.java ownership.OwnLenReassigned#lenReassigned([[I[I[I)V, java/ownership/OwnStaleIndexInc.java ownership.OwnStaleIndexInc#idx([[II)V, kotlin/ownership/OwnLenReassigned.kt ownership.OwnLenReassignedKt#lenReassigned([[I[I[I)V |
| own-summary-writes-store-readonly | own | caught | diff:deep | error | deep | 8 | 2 | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | 21 |
| own-summary-writes-last-param-readonly | own | caught | diff:deep | error | deep | 57004 | 56998 | ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V (javac/java/ownership/OwnArgsInterior) | 3 |
| own-summary-writes-move-readonly | own | caught | diff:deep | error | deep | 690340 | 690333 | ownership.OwnFreshMoveField#reset(I)V (javac/java/ownership/OwnFreshMoveField) | 11 |
