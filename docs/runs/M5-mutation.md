# Mutation report

Tier: **quick**. Control: unmutated copy, `--ops all --profile quick`: pass, 3119509 rows, 0 mismatches; unmutated copy, `achates diff --method all --profile quick`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 2788065 row(s), 0 mismatch(es); 0 memoized; unmutated copy, `achates diff --method all --profile smoke`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 676380 row(s), 0 mismatch(es); 0 memoized; unmutated emit (its module rebuilt from its sources), `achates diff --method all --profile quick`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 2788065 row(s), 0 mismatch(es); 0 memoized; unmutated emit (its module rebuilt from its sources), `achates diff --method all --profile smoke`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 676380 row(s), 0 mismatch(es); 0 memoized; unmutated ir (its module rebuilt from its sources), `achates diff --method all --profile quick`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 2788065 row(s), 0 mismatch(es); 14122 memoized; unmutated ir (its module rebuilt from its sources), `achates diff --method all --profile smoke`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 676380 row(s), 0 mismatch(es); 14122 memoized; unmutated ir (its module rebuilt from its sources), `achates evidence --all`: pass, evidence: 12168 method(s) judged, 12168 pass, 0 pending, 0 fail, milestone M5, 9901 differential result(s) read; unmutated lift (its module rebuilt from its sources), `achates diff --method all --profile quick`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 2788065 row(s), 0 mismatch(es); 14122 memoized; unmutated lift (its module rebuilt from its sources), `achates diff --method all --profile smoke`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 676380 row(s), 0 mismatch(es); 14122 memoized; unmutated lift (its module rebuilt from its sources), `achates evidence --all`: pass, evidence: 12168 method(s) judged, 12168 pass, 0 pending, 0 fail, milestone M5, 9901 differential result(s) read; unmutated own (its module rebuilt from its sources), `achates diff --method all --profile quick`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 2788065 row(s), 0 mismatch(es); 0 memoized; unmutated own (its module rebuilt from its sources), `achates diff --method all --profile smoke`: pass, 0 mismatches, 14122 method(s) in 1310 unit(s): 14122 pass, 0 fail, 0 not modeled, 0 error(s); 676380 row(s), 0 mismatch(es); 0 memoized; unmutated own (its module rebuilt from its sources), `achates evidence --all`: pass, evidence: 12168 method(s) judged, 12168 pass, 0 pending, 0 fail, milestone M5, 9901 differential result(s) read; unmutated copy, `lake build AchatesProof.Array AchatesProof.Runtime`: pass.

Kill rate = caught / (selected minus checked equivalent). Stale patches, compile failures, misses and harness errors remain in the denominator.

| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| runtime | 105 | 105 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| jdk | 26 | 26 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| lift | 48 | 26 | 0 | 0 | 0 | 0 | 22 | 0 | 54.17% |
| structure | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| own | 37 | 30 | 2 | 0 | 0 | 0 | 5 | 0 | 81.08% |
| emit | 14 | 13 | 1 | 0 | 0 | 0 | 0 | 0 | 92.86% |
| ir | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 100.00% |
| kotlin | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — |
| all | 242 | 212 | 3 | 0 | 0 | 0 | 27 | 0 | 87.60% |

Rows to first mismatch count a deterministic prefix of a suite's result order, including the mismatching row. Rows run also include the rest of the failing batch and other rows already executed. Each suite has one worker. Conformance completes its profile; differential stops after its first failing batch. Counts for earlier passing suites are listed separately; evidence and proofs have no input-row prefix (—).

| ID | Component | Result | Caught by | Detection | Profile | Rows run | Rows to first mismatch | First method/op | Detail |
|---|---|---|---|---|---|---:|---:|---|---|
| rt-ishl-mask6 | runtime | caught | conformance:ishl | oracle | smoke | 60 | 4 | ishl | ishl |
| rt-ishl-nomask | runtime | caught | conformance:ishl | oracle | smoke | 60 | 4 | ishl | ishl |
| rt-ishl-mask4 | runtime | caught | conformance:ishl | oracle | smoke | 60 | 13 | ishl | ishl |
| rt-ishr-logical | runtime | caught | conformance:ishr | oracle | smoke | 60 | 2 | ishr | ishr |
| rt-ishr-mask6 | runtime | caught | conformance:ishr | oracle | smoke | 60 | 4 | ishr | ishr |
| rt-ishr-nomask | runtime | caught | conformance:ishr | oracle | smoke | 60 | 4 | ishr | ishr |
| rt-iushr-arith | runtime | caught | conformance:iushr | oracle | smoke | 60 | 2 | iushr | iushr |
| rt-iushr-mask6 | runtime | caught | conformance:iushr | oracle | smoke | 60 | 4 | iushr | iushr |
| rt-lshl-mask5 | runtime | caught | conformance:lshl | oracle | smoke | 60 | 4 | lshl | lshl |
| rt-lshl-mask7 | runtime | caught | conformance:lshl | oracle | smoke | 60 | 7 | lshl | lshl |
| rt-lshl-nomask | runtime | caught | conformance:lshl | oracle | smoke | 60 | 7 | lshl | lshl |
| rt-lshr-logical | runtime | caught | conformance:lshr | oracle | smoke | 60 | 2 | lshr | lshr |
| rt-lshr-mask5 | runtime | caught | conformance:lshr | oracle | smoke | 60 | 4 | lshr | lshr |
| rt-lushr-arith | runtime | caught | conformance:lushr | oracle | smoke | 60 | 2 | lushr | lushr |
| rt-lushr-mask5 | runtime | caught | conformance:lushr | oracle | smoke | 60 | 4 | lushr | lushr |
| rt-idiv-minneg-throws | runtime | caught | conformance:idiv | oracle | smoke | 60 | 14 | idiv | idiv |
| rt-idiv-unsigned | runtime | caught | conformance:idiv | oracle | smoke | 60 | 14 | idiv | idiv |
| rt-idiv-floor | runtime | caught | conformance:idiv | oracle | smoke | 60 | 24 | idiv | idiv |
| rt-idiv-zero-nothrow | runtime | caught | conformance:idiv | oracle | smoke | 60 | 1 | idiv | idiv |
| rt-idiv-zero-wrong-class | runtime | caught | conformance:idiv | oracle | smoke | 60 | 1 | idiv | idiv |
| rt-idiv-zero-dividend-ok | runtime | caught | conformance:idiv | oracle | smoke | 60 | 1 | idiv | idiv |
| rt-idiv-div | runtime | caught | conformance:idiv | oracle | smoke | 60 | 1 | idiv | idiv |
| rt-irem-sign-of-divisor | runtime | caught | conformance:irem | oracle | smoke | 60 | 24 | irem | irem |
| rt-irem-unsigned | runtime | caught | conformance:irem | oracle | smoke | 60 | 14 | irem | irem |
| rt-irem-minneg-throws | runtime | caught | conformance:irem | oracle | smoke | 60 | 14 | irem | irem |
| rt-irem-zero-returns-dividend | runtime | caught | conformance:irem | oracle | smoke | 60 | 1 | irem | irem |
| rt-irem-no-zero-test | runtime | caught | conformance:irem | oracle | smoke | 60 | 1 | irem | irem |
| rt-ldiv-minneg-throws | runtime | caught | conformance:ldiv | oracle | smoke | 60 | 14 | ldiv | ldiv |
| rt-ldiv-zero-low32 | runtime | caught | conformance:ldiv | oracle | smoke | 60 | 20 | ldiv | ldiv |
| rt-ldiv-unsigned | runtime | caught | conformance:ldiv | oracle | smoke | 60 | 14 | ldiv | ldiv |
| rt-ldiv-floor | runtime | caught | conformance:ldiv | oracle | smoke | 60 | 24 | ldiv | ldiv |
| rt-lrem-sign-of-divisor | runtime | caught | conformance:lrem | oracle | smoke | 60 | 24 | lrem | lrem |
| rt-lrem-zero-low32 | runtime | caught | conformance:lrem | oracle | smoke | 60 | 20 | lrem | lrem |
| rt-lrem-minneg-throws | runtime | caught | conformance:lrem | oracle | smoke | 60 | 14 | lrem | lrem |
| rt-checkdivisor-low32 | runtime | caught | diff:quick | oracle | quick | 189614 | 189612 | pitfall.PitDivMinLong#div(JJ)J (javac/java/pitfall/PitDivMinLong) | pitfall.PitDivMinLong#div(JJ)J |
| rt-iadd-saturating | runtime | caught | conformance:iadd | oracle | smoke | 60 | 1 | iadd | iadd |
| rt-isub-swapped | runtime | caught | conformance:isub | oracle | smoke | 60 | 2 | isub | isub |
| rt-imul-saturating | runtime | caught | conformance:imul | oracle | smoke | 60 | 1 | imul | imul |
| rt-ineg-saturating | runtime | caught | conformance:ineg | oracle | smoke | 46 | 1 | ineg | ineg |
| rt-ineg-complement | runtime | caught | conformance:ineg | oracle | smoke | 46 | 1 | ineg | ineg |
| rt-ladd-saturating | runtime | caught | conformance:ladd | oracle | smoke | 60 | 1 | ladd | ladd |
| rt-lsub-swapped | runtime | caught | conformance:lsub | oracle | smoke | 60 | 2 | lsub | lsub |
| rt-lmul-32bit | runtime | caught | conformance:lmul | oracle | smoke | 60 | 1 | lmul | lmul |
| rt-lneg-complement | runtime | caught | conformance:lneg | oracle | smoke | 50 | 1 | lneg | lneg |
| rt-lneg-saturating | runtime | caught | conformance:lneg | oracle | smoke | 50 | 1 | lneg | lneg |
| rt-iand-as-or | runtime | caught | conformance:iand | oracle | smoke | 60 | 1 | iand | iand |
| rt-ior-as-xor | runtime | caught | conformance:ior | oracle | smoke | 60 | 3 | ior | ior |
| rt-ixor-as-or | runtime | caught | conformance:ixor | oracle | smoke | 60 | 3 | ixor | ixor |
| rt-land-as-or | runtime | caught | conformance:land | oracle | smoke | 60 | 1 | land | land |
| rt-lor-as-xor | runtime | caught | conformance:lor | oracle | smoke | 60 | 3 | lor | lor |
| rt-lxor-as-or | runtime | caught | conformance:lxor | oracle | smoke | 60 | 3 | lxor | lxor |
| rt-land-low32 | runtime | caught | conformance:land | oracle | smoke | 60 | 3 | land | land |
| rt-i2l-zero-extend | runtime | caught | conformance:i2l | oracle | smoke | 46 | 1 | i2l | i2l |
| rt-l2i-saturate | runtime | caught | conformance:l2i | oracle | smoke | 58 | 1 | l2i | l2i |
| rt-l2i-high-bits | runtime | caught | conformance:l2i | oracle | smoke | 58 | 1 | l2i | l2i |
| rt-l2i-low31-signext | runtime | caught | conformance:l2i | oracle | smoke | 58 | 4 | l2i | l2i |
| rt-tobool-nonzero | runtime | caught | conformance:toBool | oracle | smoke | 53 | 3 | toBool | toBool |
| rt-tobool-eq-one | runtime | caught | conformance:toBool | oracle | smoke | 53 | 4 | toBool | toBool |
| rt-tobool-sign | runtime | caught | conformance:toBool | oracle | smoke | 53 | 2 | toBool | toBool |
| rt-ofbool-minus1 | runtime | caught | conformance:ofBool | oracle | smoke | 2 | 2 | ofBool | ofBool |
| rt-ofbool-inverted | runtime | caught | conformance:ofBool | oracle | smoke | 2 | 1 | ofBool | ofBool |
| rt-exn-arith-name | runtime | caught | conformance:idiv | oracle | smoke | 60 | 1 | idiv | idiv |
| rt-exn-arith-chain | runtime | caught | proofs:AchatesProof.Runtime | error | — | 0 | — | — | AchatesProof/Runtime.lean:43:0: Expression |
| rt-icmplt-unsigned | runtime | caught | conformance:icmplt | oracle | smoke | 60 | 10 | icmplt | icmplt |
| rt-icmple-unsigned | runtime | caught | conformance:icmple | oracle | smoke | 60 | 10 | icmple | icmple |
| rt-icmpgt-unsigned | runtime | caught | conformance:icmpgt | oracle | smoke | 60 | 10 | icmpgt | icmpgt |
| rt-icmpge-unsigned | runtime | caught | conformance:icmpge | oracle | smoke | 60 | 10 | icmpge | icmpge |
| rt-icmplt-nonstrict | runtime | caught | conformance:icmplt | oracle | smoke | 60 | 1 | icmplt | icmplt |
| rt-icmple-strict | runtime | caught | conformance:icmple | oracle | smoke | 60 | 1 | icmple | icmple |
| rt-icmpgt-nonstrict | runtime | caught | conformance:icmpgt | oracle | smoke | 60 | 1 | icmpgt | icmpgt |
| rt-icmpge-strict | runtime | caught | conformance:icmpge | oracle | smoke | 60 | 1 | icmpge | icmpge |
| rt-icmplt-swapped | runtime | caught | conformance:icmplt | oracle | smoke | 60 | 10 | icmplt | icmplt |
| rt-icmpge-swapped | runtime | caught | conformance:icmpge | oracle | smoke | 60 | 10 | icmpge | icmpge |
| rt-icmpeq-low16 | runtime | caught | conformance:icmpeq | oracle | smoke | 60 | 12 | icmpeq | icmpeq |
| rt-icmpne-low16 | runtime | caught | conformance:icmpne | oracle | smoke | 60 | 12 | icmpne | icmpne |
| rt-icmpeq-as-le | runtime | caught | conformance:icmpeq | oracle | smoke | 60 | 10 | icmpeq | icmpeq |
| rt-icmpne-as-lt | runtime | caught | conformance:icmpne | oracle | smoke | 60 | 11 | icmpne | icmpne |
| rt-lcmp-unsigned | runtime | caught | conformance:lcmp | oracle | smoke | 60 | 12 | lcmp | lcmp |
| rt-lcmp-inverted | runtime | caught | conformance:lcmp | oracle | smoke | 60 | 12 | lcmp | lcmp |
| rt-lcmp-low32 | runtime | caught | conformance:lcmp | oracle | smoke | 60 | 12 | lcmp | lcmp |
| rt-lcmp-equal-is-1 | runtime | caught | conformance:lcmp | oracle | smoke | 60 | 1 | lcmp | lcmp |
| rt-lcmp-equal-is-neg1 | runtime | caught | conformance:lcmp | oracle | smoke | 60 | 1 | lcmp | lcmp |
| rt-lcmp-difference | runtime | caught | conformance:lcmp | oracle | smoke | 60 | 12 | lcmp | lcmp |
| ir-break-outer | structure | caught | diff:smoke | oracle | smoke | 245588 | 245582 | tricky.LabeledContinue#sumSkip(I)I (javac/java/tricky/LabeledContinue) | tricky.LabeledContinue#sumSkip(I)I |
| ir-continue-as-break | structure | caught | diff:smoke | oracle | smoke | 238126 | 238124 | tricky.ArrBubbleSort#sortFlag([I)I (javac/java/tricky/ArrBubbleSort) | tricky.ArrBubbleSort#sortFlag([I)I |
| ir-drop-else | structure | caught | diff:smoke | oracle | smoke | 45046 | 45044 | pitfall.PitCompareSigned#absNeg(I)I (javac/java/pitfall/PitCompareSigned) | pitfall.PitCompareSigned#absNeg(I)I |
| ir-swap-arms | structure | caught | diff:smoke | oracle | smoke | 2590 | 2583 | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V (javac/java/ownership/OwnCtorFreshField) | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V |
| ir-cmp-strict | structure | caught | diff:smoke | oracle | smoke | 2590 | 2583 | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V (javac/java/ownership/OwnCtorFreshField) | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V |
| ir-fallthrough-break | structure | caught | diff:smoke | oracle | smoke | 228468 | 228462 | spec.SwitchOnNarrow#fallThrough(B)I (javac/java/spec/SwitchOnNarrow) | spec.SwitchOnNarrow#fallThrough(B)I |
| lean-exit-tag-swap | emit | caught | diff:smoke | oracle | smoke | 113342 | 113335 | spec.ConstStringToExn#inLoop([I)V (javac/java/spec/ConstStringToExn) | spec.ConstStringToExn#inLoop([I)V |
| lean-tuple-swap | emit | caught | diff:smoke | oracle | smoke | 58600 | 58594 | pitfall.PitLoopCounterOverflow#countInclusive(III)I (javac/java/pitfall/PitLoopCounterOverflow) | pitfall.PitLoopCounterOverflow#countInclusive(III)I |
| rt-baload-zeroext | runtime | caught | conformance:baload | oracle | smoke | 60 | 26 | baload | baload |
| rt-saload-zeroext | runtime | caught | conformance:saload | oracle | smoke | 60 | 26 | saload | saload |
| rt-caload-signext | runtime | caught | conformance:caload | oracle | smoke | 60 | 23 | caload | caload |
| rt-ofbyte-zeroext | runtime | caught | conformance:ofByte | oracle | smoke | 18 | 1 | ofByte | ofByte |
| rt-i2b-zeroext | runtime | caught | conformance:i2b | oracle | smoke | 58 | 3 | i2b | i2b |
| rt-i2s-zeroext | runtime | caught | conformance:i2s | oracle | smoke | 58 | 3 | i2s | i2s |
| rt-i2c-signext | runtime | caught | conformance:i2c | oracle | smoke | 58 | 3 | i2c | i2c |
| rt-zastore-nonzero | runtime | caught | conformance:zastore | oracle | smoke | 60 | 1 | zastore | zastore |
| rt-bastore-mask7 | runtime | caught | conformance:bastore | oracle | smoke | 60 | 1 | bastore | bastore |
| rt-iaload-index-le | runtime | caught | conformance:iaload | oracle | smoke | 60 | 5 | iaload | iaload |
| rt-iaload-null-zero | runtime | caught | conformance:iaload | oracle | smoke | 60 | 1 | iaload | iaload |
| rt-iaload-index-first | runtime | caught | conformance:iaload | oracle | smoke | 60 | 2 | iaload | iaload |
| rt-iastore-lost | runtime | caught | conformance:iastore | oracle | smoke | 60 | 1 | iastore | iastore |
| rt-arraylength-null-zero | runtime | caught | conformance:arraylength | oracle | smoke | 14 | 12 | arraylength | arraylength |
| rt-newarrayi-neg-empty | runtime | caught | conformance:newarrayI | oracle | smoke | 33 | 3 | newarrayI | newarrayI |
| rt-newarrayi-neg-class | runtime | caught | conformance:newarrayI | oracle | smoke | 33 | 3 | newarrayI | newarrayI |
| rt-newarrayz-fill-true | runtime | caught | conformance:newarrayZ | oracle | smoke | 33 | 2 | newarrayZ | newarrayZ |
| rt-checkindex-dropped | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:94:0: Expression |
| rt-checkindex-le | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:96:0: Expression |
| rt-checkindex-null-ok | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:94:0: Expression |
| rt-checkindex-signed | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:97:0: Expression |
| rt-checkindex-last-out | runtime | caught | proofs:AchatesProof.Array | error | — | 0 | — | — | AchatesProof/Array.lean:95:0: Expression |
| lift-drop-check-index | lift | caught | diff:smoke | error | smoke | — | — | — | tests/fixtures/java/ownership/OwnAmbigIfJoin.java:1: ir-extract-failed: javac: ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V: the lifted document is invalid (a bug of the lifter): V-IDX-1 ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V /methods/0/body/3/place/array: an element is not guarded: statement 1 of its array assigns "t", which the check read, after the check |
| lift-drop-check-index-store | lift | caught | diff:smoke | error | smoke | — | — | — | tests/fixtures/java/ownership/OwnAmbigIfJoin.java:1: ir-extract-failed: javac: ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V: the lifted document is invalid (a bug of the lifter): V-IDX-1 ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V /methods/0/body/3/place/array: an element is not guarded: statement 1 of its array assigns "t", which the check read, after the check |
| own-off-alias-store-params-borrowed | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnStoreParamIntoNested.java ownership.OwnStoreParamIntoNested#storeParam([[I[I)V, java/ownership/OwnStoreRowAlias.java ownership.OwnStoreRowAlias#rowAlias([[I)V, java/ownership/OwnStoreRowAlias.java ownership.OwnStoreRowAlias#rowAliasLocal([[III)V |
| own-off-alias-store-fresh-allocations | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnMoveIntoTwoRows.java ownership.OwnMoveIntoTwoRows#moveBoth([[I[[I)V, java/ownership/OwnMovePartOfFresh.java ownership.OwnMovePartOfFresh#partOfFresh([[I)[[I, java/ownership/OwnMoveRowTwice.java ownership.OwnMoveRowTwice#moveTwice([[I)V |
| own-off-alias-args | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#both()V, java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#interiorBoth(Lownership/OwnArgsInterior;)V, java/ownership/OwnArgsSameArray.java ownership.OwnArgsSameArray#copySame([II)V |
| own-off-alias-args-write-read | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsSameArray.java ownership.OwnArgsSameArray#copySame([II)V, java/ownership/OwnArgsSameArray.java ownership.OwnArgsSameArray#selfCopy(I)V, java/ownership/OwnArgsSelf.java ownership.OwnArgsSelf#twice(I)V |
| own-off-alias-args-both-written | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#both()V, java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#interiorBoth(Lownership/OwnArgsInterior;)V, kotlin/ownership/OwnArgsInterior.kt ownership.OwnArgsInterior#both()V |
| own-alias-args-index-vars-distinct | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsSameRow.java ownership.OwnArgsSameRow#sameRowVar([[III)V, java/ownership/OwnExternalArraycopyAlias.java ownership.OwnExternalArraycopyAlias#callRows([[IIII)V, java/spec/JdkArraycopyRows.java spec.JdkArraycopyRows#viaWrapperRowsOfParams([[IIII)V |
| own-alias-args-receiver-skipped | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsSelf.java ownership.OwnArgsSelf#twice(I)V, java/ownership/OwnArgsSelf.java ownership.OwnArgsSelf#doubleIt(Lownership/OwnArgsSelf;I)V, java/tricky/ObjectMethodCalls.java tricky.ObjectMethodCalls#selfAdd(I)V |
| own-alias-args-read-only-rejected | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#interiorOk(Lownership/OwnArgsInterior;)V, java/ownership/OwnArgsSelfReadOnly.java ownership.OwnArgsSelfReadOnly#twice(I)I, java/ownership/OwnArgsSelfReadOnly.java ownership.OwnArgsSelfReadOnly#sq(Lownership/OwnArgsSelfReadOnly;I)I |
| own-summary-drop-callee-writes | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsDisjoint.java ownership.OwnArgsDisjoint#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V, java/ownership/OwnArgsDisjoint.java ownership.OwnArgsDisjoint#addRow(Lownership/OwnArgsDisjoint;I)V, java/ownership/OwnArgsInterior.java ownership.OwnArgsInterior#interiorOk(Lownership/OwnArgsInterior;)V |
| own-summary-drop-receiver-writes | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnArgsDisjoint.java ownership.OwnArgsDisjoint#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V, java/ownership/OwnDispatchFinalClass.java ownership.OwnDispatchFinalClass#run(Lownership/Counter;I)I, java/ownership/OwnDispatchFinalMethod.java ownership.OwnDispatchFinalMethod#run(Lownership/Gauge;I)I |
| own-summary-scc-single-round | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnSummaryMutualWrite.java ownership.OwnSummaryMutualWrite#evenPair([I[II)V, java/ownership/OwnSummaryMutualWrite.java ownership.OwnSummaryMutualWrite#callEvenSame([I)V, kotlin/ownership/OwnSummaryMutualWrite.kt ownership.OwnSummaryMutualWriteKt#evenPair([I[II)V |
| emit-tuple-drop-this | emit | caught | diff:smoke | error | smoke | 8 | 1 | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V |
| emit-return-entry-this | emit | caught | diff:smoke | oracle | smoke | 8 | 2 | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V |
| emit-call-no-writeback-this | emit | caught | diff:smoke | oracle | smoke | 68 | 62 | ownership.OwnArgsDisjoint#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | ownership.OwnArgsDisjoint#addTo(Lownership/OwnArgsDisjoint;Lownership/OwnArgsDisjoint;I)V |
| emit-ctor-result-zero-object | emit | caught | diff:smoke | oracle | smoke | 2450 | 2443 | ownership.OwnCtorFreshField#<init>(I)V (javac/java/ownership/OwnCtorFreshField) | ownership.OwnCtorFreshField#<init>(I)V |
| rt-jdk-abs-i-saturate | jdk | caught | conformance:jdk_math_abs_i | oracle | smoke | 60 | 3 | jdk_math_abs_i | jdk_math_abs_i |
| rt-jdk-abs-j-minus-one | jdk | caught | conformance:jdk_math_abs_j | oracle | smoke | 60 | 2 | jdk_math_abs_j | jdk_math_abs_j |
| rt-jdk-min-i-unsigned | jdk | caught | conformance:jdk_math_min_i | oracle | smoke | 60 | 1 | jdk_math_min_i | jdk_math_min_i |
| rt-jdk-max-j-picks-min | jdk | caught | conformance:jdk_math_max_j | oracle | smoke | 60 | 1 | jdk_math_max_j | jdk_math_max_j |
| rt-jdk-min-j-difference-sign | jdk | caught | conformance:jdk_math_min_j | oracle | smoke | 60 | 1 | jdk_math_min_j | jdk_math_min_j |
| rt-jdk-nlz-i-zero-is-zero | jdk | caught | conformance:jdk_integer_nlz | oracle | smoke | 60 | 1 | jdk_integer_nlz | jdk_integer_nlz |
| rt-jdk-ntz-j-zero-is-zero | jdk | caught | conformance:jdk_long_ntz | oracle | smoke | 60 | 1 | jdk_long_ntz | jdk_long_ntz |
| rt-jdk-bitcount-i-sign-dropped | jdk | caught | conformance:jdk_integer_bitcount | oracle | smoke | 60 | 2 | jdk_integer_bitcount | jdk_integer_bitcount |
| rt-jdk-bitcount-j-low-word | jdk | caught | conformance:jdk_long_bitcount | oracle | smoke | 60 | 2 | jdk_long_bitcount | jdk_long_bitcount |
| rt-jdk-rotl-i-mask4 | jdk | caught | conformance:jdk_integer_rotl | oracle | smoke | 60 | 3 | jdk_integer_rotl | jdk_integer_rotl |
| rt-jdk-rotr-i-direction | jdk | caught | conformance:jdk_integer_rotr | oracle | smoke | 60 | 2 | jdk_integer_rotr | jdk_integer_rotr |
| rt-jdk-rotl-j-mask5 | jdk | caught | conformance:jdk_long_rotl | oracle | smoke | 60 | 4 | jdk_long_rotl | jdk_long_rotl |
| rt-jdk-rotr-j-mod32 | jdk | caught | conformance:jdk_long_rotr | oracle | smoke | 60 | 4 | jdk_long_rotr | jdk_long_rotr |
| rt-jdk-arraycopy-forward-overlap | jdk | caught | conformance:jdk_arraycopy_i | oracle | smoke | 60 | 18 | jdk_arraycopy_i | jdk_arraycopy_i |
| rt-jdk-arraycopy-no-source-end | jdk | caught | conformance:jdk_arraycopy_i | oracle | smoke | 60 | 21 | jdk_arraycopy_i | jdk_arraycopy_i |
| rt-jdk-arraycopy-zero-at-end | jdk | caught | conformance:jdk_arraycopy_i | oracle | smoke | 60 | 9 | jdk_arraycopy_i | jdk_arraycopy_i |
| rt-jdk-arraycopy-negative-length | jdk | caught | conformance:jdk_arraycopy_i | oracle | smoke | 60 | 31 | jdk_arraycopy_i | jdk_arraycopy_i |
| rt-jdk-arraycopy-wrong-class | jdk | caught | conformance:jdk_arraycopy_i | oracle | smoke | 60 | 10 | jdk_arraycopy_i | jdk_arraycopy_i |
| rt-jdk-arraycopy-range-before-null | jdk | caught | conformance:jdk_arraycopy_i | oracle | smoke | 60 | 4 | jdk_arraycopy_i | jdk_arraycopy_i |
| rt-jdk-fill-i-null-returns-null | jdk | caught | conformance:jdk_arrays_fill_i | oracle | smoke | 60 | 1 | jdk_arrays_fill_i | jdk_arrays_fill_i |
| rt-jdk-fill-b-last-cell | jdk | caught | conformance:jdk_arrays_fill_b | oracle | smoke | 60 | 6 | jdk_arrays_fill_b | jdk_arrays_fill_b |
| rt-jdk-fill-j-empty-throws | jdk | caught | conformance:jdk_arrays_fill_j | oracle | smoke | 60 | 3 | jdk_arrays_fill_j | jdk_arrays_fill_j |
| rt-jdk-copyof-i-no-truncate | jdk | caught | conformance:jdk_arrays_copyof_i | oracle | smoke | 60 | 12 | jdk_arrays_copyof_i | jdk_arrays_copyof_i |
| rt-jdk-copyof-z-pads-true | jdk | caught | conformance:jdk_arrays_copyof_z | oracle | smoke | 60 | 7 | jdk_arrays_copyof_z | jdk_arrays_copyof_z |
| rt-jdk-copyof-j-negative-first | jdk | caught | conformance:jdk_arrays_copyof_j | oracle | smoke | 60 | 3 | jdk_arrays_copyof_j | jdk_arrays_copyof_j |
| rt-jdk-copyof-b-sign-pad | jdk | caught | conformance:jdk_arrays_copyof_b | oracle | smoke | 60 | 7 | jdk_arrays_copyof_b | jdk_arrays_copyof_b |
| lift-const-d1-nestmate-link | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d1-nestmate-link | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d1-nestmate-link | lift | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| lift-const-d1-owner-subclass-link | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d1-owner-subclass-link | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d1-owner-subclass-link | lift | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| lift-const-d1-descriptor-ignored | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d1-descriptor-ignored | lift | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| lift-const-d1-descriptor-ignored | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d2-superinterface-allowed | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticTableImplements.java spec.StaticTableImplements#at(I)I, java/spec/StaticTableImplements.java spec.StaticTableImplements#sum(I)I |
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d2-superclass-not-object-allowed | lift | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| lift-const-d2-interface-holder-allowed | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticInterfaceTable.java spec.StaticInterfaceTable#sum(I)I, java/spec/StaticInterfaceTable.java spec.StaticInterfaceTable#at(I)I |
| lift-const-d2-writer-scan-named-owner-only | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d2-writer-scan-named-owner-only | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d2-writer-scan-reachable-only | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d2-writer-scan-reachable-only | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d3-backward-branch-allowed | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticClinitLoop.java spec.StaticClinitLoop#square(I)I, java/spec/StaticClinitLoop.java spec.StaticClinitLoop#literal(I)I, kotlin/spec/StaticClinitLoop.kt spec.StaticClinitLoopKt#square(I)I |
| lift-const-d3-invokestatic-allowed | lift | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnClinitCallsUnmodeled.java ownership.OwnClinitCallsUnmodeled#read(I)I, kotlin/ownership/OwnClinitCallsUnmodeled.kt ownership.OwnClinitCallsUnmodeledKt#read(I)I |
| lift-const-d3-handler-allowed | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d3-handler-allowed | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d3-second-clinit-unchecked | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d3-second-clinit-unchecked | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d3-multianew-sum-of-counts | lift | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/spec/StaticTableBound.java:1: ir-extract-failed: javac: spec.BoundExact2#atA(I)I: the lifted document is invalid (a bug of the lifter): V-CST-4 - /constants/3: more than 1024 constant array elements for spec.BoundOverMulti |
| lift-const-d3-bound-exclusive | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticTableBound.java spec.StaticTableBound#at(I)I, java/spec/StaticTableBound.java spec.BoundExact2#atA(I)I, java/spec/StaticTableBound.java spec.BoundExact2#atB(I)I |
| lift-const-d3-bound-per-allocation | lift | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/spec/StaticTableBound.java:1: ir-extract-failed: javac: spec.BoundExact2#atA(I)I: the lifted document is invalid (a bug of the lifter): V-CST-4 - /constants/4: more than 1024 constant array elements for spec.BoundOver2 |
| lift-const-d3-aconst-null-allowed | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d4-version50-allowed | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d4-version50-allowed | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d4-version50-allowed | lift | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| lift-const-d4-loader-defines-classpath | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticTableLinksOther.java spec.LinksThrow#at(I)I, java/spec/StaticTableLinksOther.java spec.LinksSuper#at(I)I, java/spec/StaticTableLinksOther.java spec.LinksIface#at(I)I |
| lift-const-d4-loader-reused | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d4-loader-reused | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-const-d4-all-fields-not-fixed | lift | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| lift-const-walk-identity-unchecked | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#gridAt(II)I, java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#aAt(I)I, java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#bAt(I)I |
| lift-const-walk-sharing-within-field-only | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#aAt(I)I, java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#bAt(I)I, kotlin/spec/StaticTableSharedRow.kt spec.StaticTableSharedRowKt#aAt(I)I |
| lift-const-walk-sharing-first-field-only | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticTableSharedRow.java spec.StaticTableSharedRow#aAt(I)I, kotlin/spec/StaticTableSharedRow.kt spec.StaticTableSharedRowKt#aAt(I)I |
| lift-const-null-value-unchecked | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-const-null-row-allowed | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/StaticClinitNullRow.java spec.StaticClinitNullRow#rowLength(I)I |
| lift-cf1-compare-decoded-only | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf1-compare-decoded-only | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-cf1-unused-entries-skipped | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf1-unused-entries-skipped | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-cf2-off | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf2-off | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-cf2-name-only | lift | caught | diff:smoke | error | smoke | — | — | — | tests/fixtures/java/ownership/OwnCtorFreshField.java:1: ir-extract-failed: javac: ownership.OwnCtorFreshField#*: the class file cannot be read: CF2: duplicate method <init>:(II)V |
| lift-cf4-off | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf4-off | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-cf4-nesthost-threshold-56 | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf4-nesthost-threshold-56 | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-cf4-code-attributes-unchecked | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf4-code-attributes-unchecked | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-cf3-checks-used-classes-only | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-cf3-checks-used-classes-only | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-jdk-arraycopy-unequal-types-linked | lift | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/spec/JdkArraycopyMixed.java:1: ir-extract-failed: javac: spec.JdkArraycopyMixed#byteToBoolean([B[ZI)V: the lifted document is invalid (a bug of the lifter): V-JDK-1 spec.JdkArraycopyMixed#byteToBoolean([B[ZI)V /methods/1/body/2/args: arraycopy needs local operands of one primitive array type (and 4 more) |
| lift-jdk-arraycopy-merge-typed-linked | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-jdk-range-fill-linked | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/JdkArraysFill.java spec.JdkArraysFill#rangeI([IIII)V, java/spec/JdkArraysFill.java spec.JdkArraysFill#rangeJ([JIIJ)V, java/spec/JdkArraysFill.java spec.JdkArraysFill#rangeB([BIIB)V |
| lift-jdk-link-owner-ignored | lift | caught | evidence:all | oracle | quick | — | — | — | java/spec/JdkLookalike.java spec.JdkLookalike#viaOwnAbs(I)I, java/spec/JdkLookalike.java spec.JdkLookalike#viaOwnMinMax(II)I, java/spec/JdkLookalike.java spec.JdkLookalike#viaOwnBits(I)I |
| lift-jdk-link-unlisted-same-class | lift | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/ownership/OwnExternalUnknown.java:1: ir-extract-failed: javac: ownership.OwnExternalUnknown#rev(I)I: the lifted document is invalid (a bug of the lifter): V-CALL-2 ownership.OwnExternalUnknown#rev(I)I /methods/0/body/0/value/target: "java.lang.Integer#reverse(I)I" is not the id of a lifted method of this document (and 1 more) |
| lift-jdk-link-interface-methodref | lift | not applicable | evidence:all | pass | quick | — | — | — | — |
| lift-jdk-link-interface-methodref | lift | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| lift-jdk-narrow-arg-range-unchecked | lift | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/spec/JdkNarrowArgsRaw.asm:1: ir-extract-failed: assembler: spec.JdkNarrowArgsRaw#fillB200([B)V: the lifted document is invalid (a bug of the lifter): V-JDK-2 spec.JdkNarrowArgsRaw#fillB200([B)V /methods/0/body/1/args/1: a JDK narrow argument must be in range of B (3.2.3) (and 11 more) |
| lift-jdk-nonnull-checks-dropped | lift | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/ownership/OwnExternalArraycopyAlias.java:1: ir-extract-failed: javac: ownership.OwnExternalArraycopyAlias#move([I[II)V: the lifted document is invalid (a bug of the lifter): V-JDK-2 ownership.OwnExternalArraycopyAlias#move([I[II)V /methods/6/body/0/args/0: a JDK array argument has no earlier check of the same operand in its array (and 13 more) |
| lift-jdk-copyof-newsize-before-null | lift | caught | evidence:all | oracle | quick | — | — | — | review/M5-T2c/JdkPaths.java review.JdkPaths#copyOfNull(I)I |
| emit-jdk-arraycopy-no-writeback | emit | caught | diff:smoke | oracle | smoke | 5538 | 5533 | ownership.OwnExternalArraycopyAlias#shiftUp([II)V (javac/java/ownership/OwnExternalArraycopyAlias) | ownership.OwnExternalArraycopyAlias#shiftUp([II)V |
| emit-jdk-arraycopy-equal-path-reads-after-rebind | emit | caught | diff:smoke | oracle | smoke | 5538 | 5533 | ownership.OwnExternalArraycopyAlias#shiftUp([II)V (javac/java/ownership/OwnExternalArraycopyAlias) | ownership.OwnExternalArraycopyAlias#shiftUp([II)V |
| emit-jdk-fill-narrow-no-conversion | emit | caught | diff:smoke | error | smoke | 478336 | — | — | spec.JdkArraysFill#fillI([II)V, spec.JdkArraysFill#fillJ([JJ)V, spec.JdkArraysFill#fillB([BB)V |
| emit-jdk-copyof-writes-back-source | emit | caught | diff:smoke | oracle | smoke | 151320 | 151317 | spec.JdkArraysCopyOf#independent([II)I (javac/java/spec/JdkArraysCopyOf) | spec.JdkArraysCopyOf#independent([II)I |
| emit-const-scalar-no-width-conversion | emit | caught | diff:smoke | error | smoke | 675816 | — | — | ownership.OwnMutableStaticClinitOk#scale(I)I, ownership.OwnMutableStaticClinitOk#widen(J)J, ownership.OwnMutableStaticClinitOk#narrow(I)I |
| emit-const-array-child-id-off-by-one | emit | caught | diff:smoke | error | smoke | 484236 | — | — | ownership.OwnStaticTablePassed#passRead()I, ownership.OwnStaticTablePassed#passRow(I)I, ownership.OwnStaticTablePassed#passScaled()I |
| emit-const-array-elements-reversed | emit | caught | diff:smoke | oracle | smoke | 2208 | 2201 | ownership.OwnClinitTable#fib(I)I (javac/java/ownership/OwnClinitTable) | ownership.OwnClinitTable#fib(I)I |
| emit-const-name-from-class-only | emit | survived | diff:smoke | pass | smoke | 676380 | — | — | — |
| emit-const-name-from-class-only | emit | survived | diff:quick | pass | quick | 2788065 | — | — | — |
| own-statics-array-write-allowed | own | not applicable | evidence:all | pass | quick | — | — | — | — |
| own-statics-array-write-allowed | own | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| own-statics-array-write-allowed | own | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| own-statics-array-write-local-alias-missed | own | not applicable | evidence:all | pass | quick | — | — | — | — |
| own-statics-return-allowed | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnStaticTableReturned.java ownership.OwnStaticTableReturned#table()[I, java/ownership/OwnStaticTableReturned.java ownership.OwnStaticTableReturned#row(I)[I, java/ownership/OwnStaticTableReturned.java ownership.OwnStaticTableReturned#rowViaLocal(I)[I |
| own-statics-store-into-owned-tree-allowed | own | not applicable | evidence:all | pass | quick | — | — | — | — |
| own-statics-store-into-owned-tree-allowed | own | not applicable | diff:smoke | pass | smoke | 676380 | — | — | — |
| own-statics-store-into-owned-tree-allowed | own | not applicable | diff:quick | pass | quick | 2788065 | — | — | — |
| own-statics-pass-writer-allowed | own | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/ownership/OwnStaticTablePassed.java:1: internal-error: javac: java.lang.IllegalStateException at achates.emit.Flow.refuseFrozenWrite: internal: the checker accepted a write to a static constant |
| own-statics-pass-to-static-reader-allowed | own | not applicable | evidence:all | pass | quick | — | — | — | — |
| own-statics-pass-scalar-reader-refused | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnStaticTablePassed.java ownership.OwnStaticTablePassed#passScaled()I, kotlin/ownership/OwnStaticTablePassed.kt ownership.OwnStaticTablePassedKt#passScaled()I |
| own-statics-read-anchored-as-allocation | own | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/ownership/OwnClinitTable.java:1: internal-error: javac: java.lang.IllegalStateException at achates.emit.Heap.<init>: internal: ownership.OwnClinitTable#fib(I)I reaches A(0), whose allocation the resolution does not show |
| own-extracted-constants-word-not-listed | own | survived | evidence:all | pass | quick | — | — | — | — |
| own-jdk-arraycopy-equal-path-rejected | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnExternalArraycopyAlias.java ownership.OwnExternalArraycopyAlias#shiftUp([II)V, java/ownership/OwnExternalArraycopyAlias.java ownership.OwnExternalArraycopyAlias#shiftDown([II)V, java/ownership/OwnExternalArraycopyAlias.java ownership.OwnExternalArraycopyAlias#samePos([II)V |
| own-jdk-arraycopy-unequal-paths-accepted | own | not applicable | evidence:all | pass | quick | — | — | — | — |
| own-jdk-fill-summary-no-write | own | caught | diff:smoke | oracle | smoke | 152248 | 152242 | spec.JdkArraysFill#fillI([II)V (javac/java/spec/JdkArraysFill) | spec.JdkArraysFill#fillI([II)V |
| own-jdk-arraycopy-dst-write-missing | own | caught | diff:smoke | oracle | smoke | 5538 | 5533 | ownership.OwnExternalArraycopyAlias#shiftUp([II)V (javac/java/ownership/OwnExternalArraycopyAlias) | ownership.OwnExternalArraycopyAlias#shiftUp([II)V |
| own-jdk-copyof-result-shares-source | own | caught | evidence:all | oracle | quick | — | — | — | java/spec/JdkArraysCopyOf.java spec.JdkArraysCopyOf#growI([II)[I, java/spec/JdkArraysCopyOf.java spec.JdkArraysCopyOf#growJ([JI)[J, java/spec/JdkArraysCopyOf.java spec.JdkArraysCopyOf#growB([BI)[B |
| own-jdk-externals-list-direct-only | own | survived | evidence:all | pass | quick | — | — | — | — |
| ir-reader-long-const-wraps-32 | ir | caught | diff:smoke | oracle | smoke | 21970 | 21970 | pitfall.PitAbsMin#absOfMinLong()J (javac/java/pitfall/PitAbsMin) | pitfall.PitAbsMin#absOfMinLong()J |
| ir-reader-switch-key-sign-dropped | ir | caught | diff:smoke | oracle | smoke | 175056 | 175049 | spec.LookupSwitch#unsortedScaled(I)I (javac/java/spec/LookupSwitch) | spec.LookupSwitch#unsortedScaled(I)I |
| ir-reader-field-final-from-nullable | ir | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnTypeImmutableNested.java ownership.OwnTypeImmutableNested#grow(Lownership/Seg;I)Lownership/Seg;, java/ownership/OwnTypeImmutableNested.java ownership.OwnTypeImmutableNested#start(Lownership/Seg;)Lownership/Pt;, java/ownership/OwnTypeImmutableNested.java ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V |
| ir-writer-switch-keys-text-order | ir | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/spec/LookupSwitch.java:1: ir-extract-failed: javac: spec.LookupSwitch#unsortedScaled(I)I: the lifted document is invalid (a bug of the lifter): V-SWITCH-1 spec.LookupSwitch#unsortedScaled(I)I /methods/3/body/0/cases/4/keys/0: the cases ascend by their first key (and 1 more) |
| ir-validator-nn1-adjacent-only | ir | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/ownership/OwnAmbigIfJoin.java:1: ir-extract-failed: javac: ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V: the lifted document is invalid (a bug of the lifter): V-NN-1 ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V /methods/0/body/4/place/array: a use of "t" has no earlier check of the same operand in its array |
| ir-validator-div1-kill-by-read | ir | caught | evidence:all | error | quick | — | — | — | tests/fixtures/java/pitfall/PitBoundsMaxIndex.java:1: ir-extract-failed: javac: pitfall.PitBoundsMaxIndex#wrapIndex([II)I: the lifted document is invalid (a bug of the lifter): V-DIV-1 pitfall.PitBoundsMaxIndex#wrapIndex([II)I /methods/12/body/4/index: irem is not guarded: statement 3 of its array assigns "a", which the check read, after the check (and 1 more) |
| lift-no-freshness-store | lift | caught | diff:smoke | error | smoke | — | — | — | tests/fixtures/review/M1-T1a/Fresh.java:1: ir-extract-failed: javac: review.Fresh#divThenPost(II)I: the lifted document is invalid (a bug of the lifter): V-DIV-1 review.Fresh#divThenPost(II)I /methods/7/body/2/value/left: idiv is not guarded: statement 1 of its array assigns "b", which the check read, after the check (and 3 more) |
| lift-iinc-immediate-unsigned | lift | caught | diff:smoke | oracle | smoke | 54636 | 54629 | pitfall.PitIncOverflowInt#decr(I)I (javac/java/pitfall/PitIncOverflowInt) | pitfall.PitIncOverflowInt#decr(I)I |
| lift-icmp-operands-swapped | lift | caught | diff:smoke | oracle | smoke | 2590 | 2583 | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V (javac/java/ownership/OwnCtorFreshField) | ownership.OwnCtorFreshField#<init>(Lownership/Box;)V |
| lift-iushr-as-ishr | lift | caught | diff:smoke | oracle | smoke | 68490 | 68485 | pitfall.PitShiftLongCount#intUshrLong(IJ)I (javac/java/pitfall/PitShiftLongCount) | pitfall.PitShiftLongCount#intUshrLong(IJ)I |
| own-off-alias-return-params-borrowed | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnReturnField.java ownership.OwnReturnField#getW()[I, java/ownership/OwnReturnField.java ownership.OwnReturnField#inner()[I, java/ownership/OwnReturnFieldOfParam.java ownership.OwnReturnFieldOfParam#wOf(Lownership/Box;)[I |
| own-off-alias-return-fresh-moved | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnMoveRowThenReturn.java ownership.OwnMoveRowThenReturn#moveThenReturn([[I)[I, java/ownership/OwnMoveThenReturn.java ownership.OwnMoveThenReturn#moveRet()[I, java/ownership/OwnMoveThenReturn.java ownership.OwnMoveThenReturn#storeRet(Lownership/Box;)[I |
| own-off-null-elements-return | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnNullReturn.java ownership.OwnNullReturn#nothing()[I, java/ownership/OwnNullReturn.java ownership.OwnNullReturn#maybe(I)[I, java/pitfall/PitNullDefensiveCopy.java pitfall.PitNullDefensiveCopy#copyOrNull([I)[I |
| own-off-null-elements-store | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnNullStoreRow.java ownership.OwnNullStoreRow#clear([[I)V, java/ownership/OwnNullStoreRow.java ownership.OwnNullStoreRow#clearAt([[II)V, kotlin/ownership/OwnNullStoreRow.kt ownership.OwnNullStoreRowKt#clear([[I)V |
| own-off-null-elements-maybe-null-use | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnCalleeAfterNpe.java ownership.OwnCalleeAfterNpe#f(I)I, java/ownership/OwnCalleeAfterNpe.java ownership.OwnCalleeAfterNpe#afterNpe(I)I, java/ownership/OwnCalleeAfterNpe.java ownership.OwnCalleeAfterNpe#dead([II)I |
| own-off-ambiguous-path-merge | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnAmbigIfJoin.java ownership.OwnAmbigIfJoin#ifJoin([I[IZ)V, java/ownership/OwnAmbigIndexTernary.java ownership.OwnAmbigIndexTernary#idxTernary([[IZ)V, java/ownership/OwnAmbigLoopRebind.java ownership.OwnAmbigLoopRebind#loopRebind([I[II)V |
| own-off-ambiguous-path-slot-write-stale | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnStaleDeepPath.java ownership.OwnStaleDeepPath#deep([[[I)V, java/ownership/OwnStaleMayEqual.java ownership.OwnStaleMayEqual#mayEqual([[III)V, java/ownership/OwnStaleRowMove.java ownership.OwnStaleRowMove#stale([[I)V |
| own-off-ambiguous-path-index-assign-stale | own | caught | evidence:all | oracle | quick | — | — | — | java/ownership/OwnLenReassigned.java ownership.OwnLenReassigned#lenReassigned([[I[I[I)V, java/ownership/OwnStaleIndexInc.java ownership.OwnStaleIndexInc#idx([[II)V, kotlin/ownership/OwnLenReassigned.kt ownership.OwnLenReassignedKt#lenReassigned([[I[I[I)V |
| own-summary-writes-store-readonly | own | caught | diff:smoke | oracle | smoke | 8 | 2 | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V (javac/java/ownership/OwnArgsDisjoint) | ownership.OwnArgsDisjoint#add(Lownership/OwnArgsDisjoint;I)V |
| own-summary-writes-last-param-readonly | own | caught | diff:smoke | oracle | smoke | 660 | 654 | ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V (javac/java/ownership/OwnArgsInterior) | ownership.OwnArgsInterior#writeBoth(Lownership/OwnArgsInterior;[I)V |
| own-summary-writes-move-readonly | own | caught | diff:smoke | oracle | smoke | 8322 | 8315 | ownership.OwnFreshMoveField#reset(I)V (javac/java/ownership/OwnFreshMoveField) | ownership.OwnFreshMoveField#reset(I)V |
