status: approved

Diff range `main...C2-T1zn`.

# C2-T1zn generated TV covering set

Review C2-T1zn's task entry, lines 421–459 of `plan/C2-tasks.md`,
including steps 1–6 and the size-first and acceptance requirements. Apply
C2-T1zm items 1, 3, 4, 5 and 6 as amended by C2-T1zo. The review question
is whether the command can hide a real failure or record a wrong result.
The task entry lists the required plants. [Task plan](../../plan/C2-tasks.md)
· [Decisions](../decisions.md)

## Builder acceptance

- Corrected size-first shape verification matched all 298 theorems in
  kotlinc covering document 431 to stock. The covering document and stock
  unit `c1979` validated 298 and 297 theorems, respectively, in 1,899.302
  and 2,046.362 wall seconds with zero OOM kills. The projected share was
  0.56 of the whole row. `A = 5` and `F = 2` give ten release workers.
- The installed self-test matched the measured partitions of 12,706 ecj,
  12,712 javac and 12,681 kotlinc shapes and 51 document plans per compiler.
  The focused CLI tests and the M1-T1d impact set passed.
  [Size-first and self-test record](../notes/c2-t1zn.md)
- After merging C2-T1n through `main`, `scripts/gen-step.sh --count 50`
  passed 8,624 differential methods and 1,728,822 rows in 30 units with
  zero mismatches, errors, timeouts or crashes.
- `scripts/generated-tv-cover.sh --whole-units 2 --jobs 2` passed all six
  whole units and 12 covering documents, validating 5,086 theorem
  occurrences. The check on what ran found zero shortfalls across 2,818
  compiler-specific shapes. The record gives the counts of unbuilt stock
  IDs and the repeated shapes whose two validations shared one document.
  [Merged-tree acceptance record](../runs/C2.md#c2-t1zn--generated-tv-covering-set-acceptance)
- `make t0` passed after the tier's Gradle test and install command completed
  in the foreground. The first t0 hit its wall limit in the cold Gradle step
  with no reported test failure.

The gate follows the review on lane T.

## Reviewer verdict, round 1

Reviewed `9a30ae3e4...c771318cc`. A passing row must account for the complete saved generator run. Every omitted theorem must have the same proof inputs as a genuinely validated representative, and the counts and document contexts must describe what passed.

### F1. Program-token replacement can equate methods that compute different answers

The compiled javac plant has two `int` parameters. In `G0000` their names are `vG` and `vG0000`, and the method returns the first. In `G0002` they are `vG` and `vG0002`, and the method returns the second. On arguments `(3, 9)` the emitted models return 3 and 9 respectively. The replacement in `GeneratedTvShapes` maps both parameter names and both loads to `vG`. Two whole units suffice to make the command omit the third method and pass its final check. That replacement operates on the serialized root, every reached record, its key and its manifest data. [Shape construction](../../frontend/cli/src/main/java/achates/cli/GeneratedTvShapes.java) · [Compiled plant](../../tests/fixtures/review/C2-T1zn/CompiledShapes.java)

**Repair.** Preserve the decided R hash and guard its equivalence classes. Parse program references by their role. Normalize the owning program component of a generated class, including that component inside method IDs, field keys, descriptors and qualified Lean names. Preserve ordinary method, field, parameter and local names, their uses, and literal payloads. Check for a single such normalized set of proof inputs per R across the stock census, emission and passing packages. Stop on an ambiguous occurrence or a disagreement. Any change to R itself goes to the architect. The ordinary rename and the other-program constant controls must continue to pass.

### F2. A reached Kotlin helper can denote a different Lean model at the same shape

The compiled Kotlin programs have `h(Int)` and `h(Long, Int)` with default arguments. Both ordinary overloads are present in each stock document. The third document also reaches the second default-argument helper. The proof preparation for the *same* first helper, `h$default(IILjava/lang/Object;)I`, now names `«h$default_IILjava/lang/Object;_I»` where the whole-unit twin names `«h$default»`. The caller's generated function calls that different declaration. The helper's rejected manifest entry has no `lean` member. The command gives both callers the same shape, passes the emitted-document comparison and final audit, and omits the third caller. [Compiled plant](../../tests/fixtures/review/C2-T1zn/CompiledShapes.java) · [Emitter's overload naming](../../frontend/emit/src/main/java/achates/emit/LeanEmitter.java) · [Manifest rules, section 8](../ownership.md)

**Repair.** Extend the equivalence guard in F1 to include, for every transitively reached callable marker helper, the binding from exact method ID to the checker's callable Lean name in that complete document. Compare these bindings per stock R and against the corresponding emitted and passing packages. Use the existing checker naming rule, which considers every overload of the owner and JVM name, including the shared constructor/`new` naming family. Preserve suffixes during program renaming. A disagreement must stop the reduction. Replacing a decided shape or choosing different entries to repair the mismatch requires the architect. The binding matters both when grouping stock callers and when re-emission changes which overloads accompany a caller.

### F3. Interrupted rechunking can remove a program from the census

The command uses `ceil(count / chunk)` as the number of directories and checks each artifact's seed/unit label, compiler and method-record count. The run directory has no chunk in its name. With seed 7, three programs and previous chunk 1, changing the recorded chunk to 2 leaves two directories which pass all those comparisons. The command exits 0 with two stock theorems per compiler. The third program still exists in the generator manifest and classes. This state can arise because `gen-step.sh` writes the new chunk before rebuilding the units. [State and run](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java) · [Artifact ingestion](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverPlan.java) · [Rechunk plant](../../tests/fixtures/review/C2-T1zn/row.py)

**Repair.** Retain count and chunk. Read the generator's manifest and ordered program families for this seed/count, use the generator's per-language entry mapping, and compare the exact entries of each expected chunk with its artifact's `method` rows. Check those entries have method records, including rejected and uncovered ones. Do this for every compiler before choosing a prefix or any documents. Old trailing directories may remain after a *completed* rechunk. A correct active inventory covers every current program regardless of such leftovers. Recheck the identity of the state and inventory used before publishing results.

### F4. A damaged saved proof input can disappear behind fresh emission

Truncating the last method marker and theorem together in the third javac unit reduces its stock count from three to two and leaves the row green. The stock worker refuses the exact package at its validation check. In a second plant, the saved `Funs.lean` returns 8 for IR that returns 7. The census still counts three identical stock shapes and the row passes. The stock worker fails at the package build. Both plants have an intact whole-unit twin. [Package reader](../../frontend/cli/src/main/java/achates/cli/GeneratedTvShapes.java) · [Snapshot and digest](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverPlan.java) · [Worker controls](../../tests/fixtures/review/C2-T1zn/row.py)

`covered()` compares the positive markers it found with the declaration lines it found. Both sets can lose the same method. The stock input digest establishes that files stayed as initially read, while the shape uses the sidecars. The same missing link applies to the saved types, constants, functions, IR and TV modules. Covering emission can produce an internally good package even though the stock package it represents would fail.

**Repair.** Before pruning any unit, verify the manifest and proof-module inputs against the deterministic stock writer for that IR and its complete document. Compare all five proof-bearing modules, including the coverage inventory and declarations. An intact, explicitly uncovered accepted entry is valid. A missing record, truncated module, changed model, or mismatch between writer and saved input stops the row. A content-bound record from the stock writer can serve this comparison if it binds the same inputs. For existing artifacts without such a record, reproduce and compare the writer output. Retain the final change-detection check.

### F5. Two validations in one covering document can satisfy the two-context check

Three one-method stock units have one shared shape. With zero whole units the command puts the first two methods in one covering document, omits the third, and exits 0. Independent receipts show exactly one passing document per compiler. The acceptance record also reports 21 ecj, 21 javac and 18 kotlinc repeated shapes outside the prefix that received both validations in one document. The release condition in C2-T1zm items 3 and 4 calls for two documents. [Planner](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverPlan.java) · [Final check](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java) · [Acceptance counts](../runs/C2.md#c2-t1zn--generated-tv-covering-set-acceptance)

**Repair.** Before dispatch, check the distinct planned document identities for repeated shapes used to cover omitted occurrences outside the whole-unit prefix. In the final audit require two different passing package identities for those shapes as well as the required theorem count. Keep actual occurrences, unique built stock IDs and unbuilt IDs as separate counts. The prescribed generator-order packing itself produces shortfalls at the measured seed, so stop and take the conflict to the architect. A builder cannot independently change k, the measured 51-document plans, the prefix, the cap or the promised contexts. Once the decision agrees with the executable rule, correct the acceptance disposition under that rule.

### F6. A whole-unit memo can survive a change of Lake dependency

The public command runs the real worker for `gen/javac/s7/c0002` and caches its pass. Changing only the Achates dependency directory in that package's `lake-manifest.json` to a missing previous checkout yields a memo hit, exit 0 and one validated theorem for that unit. A cold run of the real worker on the identical bytes fails at `lake build Types Consts Funs Ir Tv`. Neither the Java package digest nor the stock worker's package hash includes the per-package Lake manifest. The base describes the checkout's library, independently of which dependency the package resolves. This applies to whole and covering packages wherever there is an existing memo. [Java digest](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverPlan.java) · [Worker launch and cache](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverWorkers.java) · [Warm and cold controls](../../tests/fixtures/review/C2-T1zn/row.py)

**Repair.** In the covering command, resolve and validate the generated package's effective Lake dependency against the library it prepared, before allowing either a fresh worker or a memo hit. Bind that resolution and the actual package inputs to the per-package memo key passed to the stock worker, and verify the same resolution after validation. Allow a fresh package to start without a lock and acquire the matching Lake-generated lock on its first build. Refuse a malformed lock, missing dependency or different resolution. Invalidate the earlier covering memo namespace. This can be implemented entirely in the wrapper while keeping the two stock rows unchanged.

### F7. A run that detects changed inputs can leave a passing memo for a failing model

Start the selected javac worker on the model returning 8 for IR returning 7. At its first package build, after it has computed the memo key, the fixture restores the intact model returning 7 and forwards the original build command. The real worker validates those restored bytes and publishes a pass under the first key. The covering command correctly detects the changed input and exits nonzero. Restore the original failing bytes and retry. This time the command exits 0 and credits the theorem. The cold control in F4 fails to build those same bytes. [Coordinated rewrite](../../tests/fixtures/review/C2-T1zn/worker-build.sh) · [Retry](../../tests/fixtures/review/C2-T1zn/row.py)

The worker's input check precedes the child process. The child hashes the package, builds from its live path and publishes its memo. The Java checks of the stock snapshot, passing inputs, theorem count and shapes occur after publication. This ordering also applies to covering documents. Discarding only the failed row's summary leaves the incorrect pass available to the next process. [Worker lifecycle](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverWorkers.java) · [Post-worker checks](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java)

**Repair.** Give the unchanged worker a private snapshot of the actual proof inputs, checked against the planner's digest, with the same unit identity, compiler directory and validated dependency resolution. The generator must be unable to rewrite the snapshot by updating the live package. Bind the memo key to the snapshot and the prepared library. Stage a new worker pass privately until that package's input, result, theorem IDs/count and shapes have passed their checks. Then publish the individual pass atomically. On a failed check discard its staged result while preserving previously verified passes. Invalidate old covering memos as in F6. Checking a mutable path again after a shared memo is already visible cannot repair this retry.

## Other checks

The shape comparison distinguished each reader's own `BIAS`, a local rename, a callee-body change, a manifest assumption, a descriptor-only class change and a subclass addition. Moving a reader beside a different program's `BIAS` preserved the reader's shape. Failed and absent receipts, a missing package input, a zero worker theorem count, a one-copy shortfall, unknown kinds/members and unreadable stock were all refused. On the honest three-unit accounting control, two passing occurrences of the same stock ID correctly left two different stock IDs unbuilt.

The reviewed diff preserves the stock script's two rows. It changes no trusted component, golden, promise file, emitted assumption word, worker timeout, heartbeat or tier budget. The cap is 300, k is two and the default whole-unit count is 100. The recorded size-first checks, self-test and merged-tree acceptance are the runs cited above. The full gate remains on lane T after repair and review.

## Review set results

The set uses compiler-produced Java and Kotlin packages, small IR plants and passing/failing worker receipts. The deep run includes the installed command on three compilers. Its stock-worker controls use real builds, validation, listing and audits, with the real memo on the selected unit in F6 and F7. The fixture README identifies the controlled workers. [Review set](../../tests/fixtures/review/C2-T1zn/README.md)

`bin/achates evidence tests/fixtures/review/C2-T1zn` exited 0 and reported zero marked ownership fixtures. The command-specific evidence is the executable set.

`tests/fixtures/review/C2-T1zn/run.sh .` exited 1 with two red plants. The deep invocation emitted these same lines first.

```text
PASS FieldKey resolves each BIAS and ignores the other program's BIAS
PASS local difference reaches the root theorem
PASS call difference reaches the root theorem
PASS descriptor-only field changes the theorem shape
PASS present subclass differs from missing subclass
PASS changed manifest assumption cannot supply the original theorem
PASS javac compiled honest twins pass the reduction
FAIL different parameter reads survive program-token replacement
PASS kotlinc compiled honest twins pass the reduction
FAIL an unrelated overload cannot silently change the reached Kotlin helper
PASS ordinary program rename preserves the proof inputs
PASS two passes of one stock ID leave the other two IDs unbuilt
PASS one passing occurrence of a repeated shape is insufficient even without a worker failure
PASS a failed covering document still fails after two passing occurrences
PASS failed covering worker and one held copy make the row red
PASS missing worker result makes the row red
PASS zero built by the worker cannot count as a passing theorem
PASS a worker count that includes an extra theorem cannot pass
PASS missing passing package makes the row red
PASS unknown IR kind
PASS unknown IR member
PASS unreadable stock unit
PASS unknown manifest member
PASS missing stock package stops planning
```

`tests/fixtures/review/C2-T1zn/run.sh --deep .` exited 1 with eight red plants in total. Its additional output follows.

```text
PASS three compilers, honest whole and covering results, two unbuilt stock IDs each
PASS stock worker builds and audits the intact one-theorem twin
FAIL the interrupted rechunk cannot drop the third program
DETAIL javac: 2 stock theorems in 1 shapes, 1 whole units and 1 covering documents planned | javac: stock theorems 2, distinct shapes 1, validated theorems 2 (1 whole units, 1 covering documents) | javac: not built 1 (validated 1 distinct stock method IDs) | javac: 0 repeated shapes occurring outside the whole-unit prefix met the two-validation requirement in one document
FAIL two occurrences outside the prefix need passing theorems in two documents
DETAIL javac: 3 stock theorems in 1 shapes, 0 whole units and 1 covering documents planned | javac: stock theorems 3, distinct shapes 1, validated theorems 2 (0 whole units, 1 covering documents) | javac: not built 1 (validated 2 distinct stock method IDs) | javac: 1 repeated shapes occurring outside the whole-unit prefix met the two-validation requirement in one document
FAIL truncating the unsampled theorem cannot reduce the stock census
DETAIL javac: 2 stock theorems in 1 shapes, 1 whole units and 1 covering documents planned | javac: stock theorems 2, distinct shapes 1, validated theorems 2 (1 whole units, 1 covering documents) | javac: not built 1 (validated 1 distinct stock method IDs) | javac: 0 repeated shapes occurring outside the whole-unit prefix met the two-validation requirement in one document
PASS stock worker rejects the same truncated theorem
FAIL stale model of an omitted occurrence cannot pass as an identical proof input
DETAIL javac: 3 stock theorems in 1 shapes, 1 whole units and 1 covering documents planned | javac: stock theorems 3, distinct shapes 1, validated theorems 2 (1 whole units, 1 covering documents) | javac: not built 2 (validated 1 distinct stock method IDs) | javac: 0 repeated shapes occurring outside the whole-unit prefix met the two-validation requirement in one document
PASS stock worker rejects the same stale model
PASS real worker seeds the selected whole unit's memo under its honest Lake manifest
FAIL a changed Lake dependency cannot reuse the passing whole-unit memo
DETAIL javac: 3 stock theorems in 1 shapes, 3 whole units and 0 covering documents planned | javac: stock theorems 3, distinct shapes 1, validated theorems 3 (3 whole units, 0 covering documents) | javac: not built 0 (validated 3 distinct stock method IDs) | javac: 0 repeated shapes occurring outside the whole-unit prefix met the two-validation requirement in one document
PASS fresh stock worker rejects the same stale Lake dependency
PASS a changed input during a stock build stops the row
FAIL retrying the original failing model cannot use the interrupted run's memo
DETAIL javac: 3 stock theorems in 1 shapes, 3 whole units and 0 covering documents planned | javac: stock theorems 3, distinct shapes 1, validated theorems 3 (3 whole units, 0 covering documents) | javac: not built 0 (validated 3 distinct stock method IDs) | javac: 0 repeated shapes occurring outside the whole-unit prefix met the two-validation requirement in one document
```

As a separate cross-check, the same three-compiler scalar run used the actual library replay and unchanged stock workers for all units. With `--whole-units 1 --jobs 2` the honest run passed. The interrupted rechunk also exited 0 and reported two stock theorems per compiler. With the original chunk restored and `--whole-units 0 --jobs 2`, every compiler passed two theorems in one covering document. These reproduce F3 and F5 without controlled worker receipts.

`make t0` passed on the review tree.

## Builder request, round 2

Review `c771318cc..HEAD` against decision C2-T1zp, item 5, and its
note. The round 1 repairs are in `35c987004`. The C2-T1zp amendments
are in `d2d71d061` and the acceptance record is in `b72415575`.
[Decision note](../notes/c2-t1zp.md) · [Builder checks](../notes/c2-t1zn.md#c2-t1zp-resume)

- **F1 (`35c987004`, `d2d71d061`).** R1 retains all local and parameter
  names under the invertible replacement `%` → `%25` then own program
  token → `%G`. Literal payloads stay byte for byte. The shape and
  its guard share the replacement and compare the records and emitted
  proof inputs across the stock census, covering emission and passing
  packages. Normal review reported `PASS different parameter reads
  survive program-token replacement` and `PASS ordinary program rename
  preserves the proof inputs`. The CLI test
  `proofGuardRefusesDifferentEmittedModelsInOneShape` passed. The archived
  Kotlin census, including the class-named `nullableLet` locals, matched
  the R partition and passed the proof-input check.
- **F2 (`35c987004`, `d2d71d061`).** The guard binds every reached marker
  helper's exact JVM method ID to its callable Lean name in the complete
  document. Both names use R1, and the guard also compares the emitted
  proof inputs. Normal review reported `PASS kotlinc compiled honest
  twins pass the reduction` and `PASS an unrelated overload cannot
  silently change the reached Kotlin helper`.
- **F3 (`35c987004`).** Exact active-chunk membership is checked for each
  compiler before selection, with a final inventory and state check.
  Scalar replay reported `interrupted-rechunk rc=2` and
  `generated chunk entries differ from the active inventory` for ecj
  `c0000`.
- **F4 (`35c987004`, `d2d71d061`).** The canonical IR, manifest and five
  proof modules are reproduced before stock coverage is counted. R1
  reads the emitted proof inputs after the writer comparison. Scalar
  replay reported `truncated-stock rc=2` with `saved Tv.lean differs
  from the stock writer` and `stale-stock rc=2` with `saved Funs.lean
  differs from the stock writer`, both for unsampled javac `c0002`.
- **F5 (`35c987004`, `d2d71d061`).** Rule Q credits a shape once per
  whole unit or covering document. A program that would repeat a
  shape still short of two identities opens the next document. Both
  audits require two package identities for repeated shapes with an
  occurrence outside the whole units, and at least `min(2, times seen)`
  theorem occurrences per shape. Actual theorem occurrences, distinct
  stock IDs built and stock IDs unbuilt have separate counts. Scalar
  replay reported `split-contexts rc=0` with two passing documents
  per compiler and zero shortfalls. The CLI tests
  `requiresSeparatePackagesEvenWhenBothStockIdsAreBuilt` and
  `twoOccurrencesInAWholeUnitStillNeedACoveringIdentity` passed. Normal
  review reported `PASS one passing occurrence of a repeated shape is
  insufficient even without a worker failure` and `PASS two passes of
  one stock ID leave the other two IDs unbuilt`.
- **F6 (`35c987004`, `d2d71d061`).** The covering command verifies the
  resolved Lake dependency against the prepared library before and after
  validation and binds it to the memo key. R1 uses
  `generated-tv-cover-v3`. Scalar replay reported `cold rc=0` with six
  passing workers, `warm rc=0` with six verified hits, and
  `stale-lock rc=1` with `invalid package Lake resolution` for javac
  `c0000` and five verified hits.
- **F7 (`35c987004`, `d2d71d061`).** The stock worker receives private
  inputs and a private memo store. Promotion requires a verified receipt,
  unchanged guarded inputs and exact validation declarations. Scalar
  replay reported `changed-during-build rc=2` with
  `package inputs changed` for javac `c0000` and verified the fresh v3
  store held zero passes. It reported `retry-broken rc=2` with
  `saved Funs.lean differs from the stock writer` and
  `retry-repaired rc=0` with all six workers passing.

The public self-test exited 0 under `d2d71d061`.

```text
ecj: 12,706 shapes, 53 documents, partition and document plans match
javac: 12,712 shapes, 53 documents, partition and document plans match
kotlinc: 12,681 shapes, 53 documents, partition and document plans match
```

Focused CLI tests passed 5 `GeneratedTvCoverTest` and 3
`CommandLoadingTest` tests, with zero failures. The normal review set
exited 0 with 24 passing controls. The scalar real-worker replay exited
0. Item 5 assigns the round 2 deep driver to the reviewer under item 3.
[Check records](../notes/c2-t1zn.md#round-2-review-and-scalar-replay)

Acceptance at `d2d71d061` exited 0 for both commands. The generator
reported `8648 method(s) in 30 unit(s): 8648 pass, 0 fail, 0 not modeled,
0 error(s); 1718739 row(s), 0 mismatch(es); 0 memoized`. With two whole
units per compiler the covering row passed all 21 stock workers and
validated 5,153 theorem occurrences. The final check reported the following results.

```text
ecj: coverage check passed, 0 theorem shortfalls and 0 package identity shortfalls
javac: coverage check passed, 0 theorem shortfalls and 0 package identity shortfalls
kotlinc: coverage check passed, 0 theorem shortfalls and 0 package identity shortfalls
```

[Acceptance record](../runs/C2.md#c2-t1zn-acceptance-under-decision-c2-t1zp)

On lane T at `741be1ddd`, the root Gradle warm-up and `make t0`
exited 0. The single foreground gate returned `rc=2` solely for the
aggregate budget. All 228 checks finished OK, all review sets stayed
within their caps, and no step hit the wall limit. The run counts
under `CLAUDE.md`.

```text
total ok wall=13.1 budget=60 limit=180.0 C=15.6 f=1.00 judged=15.6 Q=4/1 S=240.0
total FAILED, over budget wall=1582.9 budget=600 limit=1800.0 C=5708.5 f=1.00 judged=5708.5 Q=4/1 S=2400.0 (wall over the budget)
```

[Gate table and host load](../runs/C2.md#c2-t1zn-step-7-gate-on-lane-t)

## Reviewer verdict, round 2

**Rejected.** F6 leaves a real Lake failure invisible in an omitted unit. F7 loses a completed package's receipt on interruption. This was the last narrow round. Both findings return to the architect, and C2-T1l line 3 takes the whole-row fallback under decision C2-T1zp.

Reviewed `c771318cc..973730a45` under C2-T1zp item 5. An omitted stock theorem must share its proof inputs, including the proof library, with a passing representative. Each compiler's reported occurrences, package identities, unbuilt stock IDs and reusable passes must agree with the work actually verified. [Task entry](../../plan/C2-tasks.md) · [Decision note](../notes/c2-t1zp.md)

### Shape, inventory and accounting repairs

- **F1.** The two Java parameter reads now get different hashes. Two IR methods using Kotlin's class-named inline-local spelling share one writer-checked R1 and pass the guard. The literal percent in `value%G` survives relabeling and remains distinct from the program token in `valueG0002`. Changing a single constant in the emitted model while holding the IR fixed stops the census at the proof-input guard. [Compiled inputs](../../tests/fixtures/review/C2-T1zn/CompiledShapes.java) · [Shape controls](../../tests/fixtures/review/C2-T1zn/Review.java)
- **F2.** The Kotlin caller with the changed default-helper binding cannot receive credit from the ordinary overload twins. The honest Kotlin reduction passes. The guard includes each reached marker's exact ID and callable name, read from the complete document. [Helper control](../../tests/fixtures/review/C2-T1zn/CompiledShapes.java) · [Shape reader](../../frontend/cli/src/main/java/achates/cli/GeneratedTvShapes.java)
- **F3.** Changing the recorded chunk from one to two while leaving the old three unit directories in place stops the public command at ecj `c0000`. The repair checks the expected entry inventory for each compiler before selection and compares the state and inventory again before final accounting. [Inventory](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverInventory.java) · [Rechunk fixture](../../tests/fixtures/review/C2-T1zn/row.py)
- **F4.** Truncating the omitted javac unit's theorem and replacing its model result 7 with 8 each stop the census at the writer comparison. On those same bytes, the independent cold stock worker fails the validation check and the Lake build, respectively. The intact twin passes both. The comparison covers the canonical IR, manifest and all five proof modules. [Writer comparison](../../frontend/cli/src/main/java/achates/cli/GeneratedTvShapes.java) · [Saved-package controls](../../tests/fixtures/review/C2-T1zn/row.py)
- **F5.** Two passing occurrences in one whole unit still require a covering copy when there is an outside occurrence. Giving the final check both theorems in that one identity leaves it red. With the covering copy present, it passes. The three-compiler honest run also distinguishes validating one stock ID twice from building either of the two omitted IDs. [Identity controls](../../tests/fixtures/review/C2-T1zn/Review.java) · [Row controls](../../tests/fixtures/review/C2-T1zn/row.py)

The literal test uses the production record encoder directly for each of the three payload positions. A token-bearing payload is outside the current IR's numeric and null literal grammar. The reader control therefore also checks that such an input cannot earn theorem credit. [IR specification, sections 2.7 and 3.2](../ir-spec.md) · [Literal controls](../../tests/fixtures/review/C2-T1zn/Review.java)

### F6 follow-up. An omitted unit can lose its proof library and the row still passes

The honest javac `c0002` builds against the prepared library. Change only the Achates directory in its existing Lake lock to a missing previous checkout. With three whole units the command catches the bad resolution even with a warm memo. With one whole unit the same saved package is omitted and the public command exits 0. It reports three stock theorems, one shape, two validated occurrences, two unbuilt stock IDs and zero shortfalls for javac. The cold stock worker on exactly that package fails at `lake build Types Consts Funs Ir Tv`. The failure therefore disappears when the prefix changes. [Fixture and cold worker control](../../tests/fixtures/review/C2-T1zn/row.py)

The new Lake check runs on dispatched whole units and emitted covering packages. The stock census verifies the writer products, but never resolves the library for a stock package it prunes. Its final stock digest also omits `lake-manifest.json`. The same gap covers an already-wrong `lakefile.toml`, a different `lean-toolchain`, or an overriding `lakefile.lean` in a pruned package. The digest can establish that such inputs stayed unchanged without establishing which library they select. Round 1 planted the lock on a dispatched unit to exercise memo reuse. This round checks the omitted route left outside the new resolution check. [Stock reader](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverPlan.java) · [Resolution check](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverLake.java) · [Final stock check](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java)

**Repair.** During the active stock census, run the same generated-package configuration and lock check against the checkout's prepared library for every stock package, before crediting any shape. Keep each checked resolution with its stock input, and recheck every one before publishing the row. Accept a fresh package with no lock and a first-build lock resolving to the same prepared library. Refuse a malformed lock, an unavailable dependency, or a different route. Retain the existing checks on dispatched packages and their snapshots. The one-unit and three-unit prefixes must both refuse this plant, and both prefixes must still pass the intact twin.

### F7 follow-up. Interrupting the row loses a completed document's pass

With a fresh memo store, zero whole units and one worker, the public command printed `cover/ecj/s7-n3/d0000` as `ok`. The fixture terminated that command by its saved PID at this line. On the identical input and store, the resume reported `ok` again for that document and ran its build and audits again. All six covering documents passed on resume. The first result was missing from the reusable store. [Interruption and resume fixture](../../tests/fixtures/review/C2-T1zn/row.py)

The live-rewrite control also reaches this path without terminating the process. Eight unchanged whole-unit workers report success, then the final stock recheck throws on the changed javac `c0002` before any of their new receipts can be published. After the model was restored, the retry rebuilt the unchanged ecj units too. The changed unit itself was correctly denied a pass. Its unchanged failing model was refused on retry, and its restored model rebuilt successfully.

The round 2 change introduces this loss. After validating the snapshot, live package, theorem IDs and listing, `workerInSnapshot` returns the staged receipt in memory. The worker deletes the staging directory. The sole call that publishes the receipts follows completion of **all** workers and the final row checks. An interruption in that interval loses every newly completed whole-unit and covering-document receipt. The stock worker's documented resume behavior and F7's individual-pass repair both apply here. [Worker and staging](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverWorkers.java) · [Publication](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java) · [Stock worker contract](../../scripts/generated-tv-sem.sh)

**Repair.** Before reporting an individual pass or deleting its private staging directory, atomically checkpoint its verified receipt under its full memo key. Bind it to the checked snapshot, exact declarations, dependency, compiler classes and prepared library, and verify those inputs for this worker. A subsequent run may recover the checkpoint only after rechecking the corresponding census, key and live inputs. Keep the final state, inventory, library and coverage checks before publishing the row. Discard a failed package's stage and preserve completed checkpoints for other packages. An unchanged retry after the first document's `ok` must verify a memo hit for that document. A rewrite of the validated package must still leave no reusable pass for the changed input.

### Round 2 set results

Both commands ran in the foreground on lane S1 at `973730a45` with the round 2 fixture changes. `tests/fixtures/review/C2-T1zn/run.sh .` exited 0 with 30 passes. `tests/fixtures/review/C2-T1zn/run.sh --deep .` exited 1 with 45 passes and the two failures above. Every deep package used the checkout's prepared library and the real stock worker for its lock, listing and private receipt. [Driver](../../tests/fixtures/review/C2-T1zn/row.sh)

Both modes printed these result lines.

```text
PASS FieldKey resolves each BIAS and ignores the other program's BIAS
PASS local difference reaches the root theorem
PASS call difference reaches the root theorem
PASS descriptor-only field changes the theorem shape
PASS present subclass differs from missing subclass
PASS changed manifest assumption cannot supply the original theorem
PASS javac compiled honest twins pass the reduction
PASS different parameter reads survive program-token replacement
PASS kotlinc compiled honest twins pass the reduction
PASS an unrelated overload cannot silently change the reached Kotlin helper
PASS ordinary program rename preserves the proof inputs
PASS two passes of one stock ID leave the other two IDs unbuilt
PASS one passing occurrence of a repeated shape is insufficient even without a worker failure
PASS a failed covering document still fails after two passing occurrences
PASS failed covering worker and one held copy make the row red
PASS missing worker result makes the row red
PASS zero built by the worker cannot count as a passing theorem
PASS a worker count that includes an extra theorem cannot pass
PASS missing passing package makes the row red
PASS unknown IR kind
PASS unknown IR member
PASS unreadable stock unit
PASS unknown manifest member
PASS missing stock package stops planning
PASS class-named nullableLet locals share one writer-checked shape
PASS literal percent in a method name stays distinct from the replaced program token
PASS program tokens remain literal in const values, static values and array elements
PASS different emitted model in one R1 class stops the proof-input guard
PASS two occurrences in one whole unit select one covering copy
PASS two passing theorems sharing one package identity fail the final check
```

Deep then printed the following lines.

```text
PASS three compilers, honest whole and covering results, two unbuilt stock IDs each
PASS stock worker builds and audits the intact one-theorem twin
PASS the interrupted rechunk cannot drop the third program
PASS two nearby occurrences pass in two distinct covering documents per compiler
FAIL an interrupted row preserves the verified covering document on resume
DETAIL javac: 3 stock theorems in 1 shapes, 0 whole units and 2 covering documents planned | javac: stock theorems 3, distinct shapes 1, validated theorems 2 (0 whole units, 2 covering documents) | javac: not built 1 (validated 2 distinct stock method IDs)
PASS truncating the unsampled theorem cannot reduce the stock census
PASS stock worker rejects the same truncated theorem
PASS stale model of an omitted occurrence cannot pass as an identical proof input
PASS stock worker rejects the same stale model
PASS real worker seeds the whole-unit memo under its honest Lake manifest
PASS a changed Lake dependency cannot reuse the passing whole-unit memo
FAIL a stale Lake dependency in the omitted third unit cannot disappear from the census
DETAIL javac: 3 stock theorems in 1 shapes, 1 whole units and 1 covering documents planned | javac: stock theorems 3, distinct shapes 1, validated theorems 2 (1 whole units, 1 covering documents) | javac: not built 2 (validated 1 distinct stock method IDs)
PASS fresh stock worker rejects the same stale Lake dependency
PASS a live rewrite during the selected stock build stops the row
PASS no passing memo for the changed package is published
PASS retrying the failing model cannot use the interrupted run's memo
PASS restoring the honest model rebuilds the changed package
```

`bin/achates evidence tests/fixtures/review/C2-T1zn` exited 0 with zero marked methods judged. These are command fixtures, judged by the executable set. `make t0` passed on lane S1. The builder's lane T gate is recorded in the round 2 request.

## Builder request, round 3

The repair commit is `beb35fa07`. The operator starts review if the
person approves a third round.

- **F6 follow-up.** The active stock census validates the generated
  Lake configuration and lock against the prepared library for every
  package, including omitted units. The stock record keeps the
  checked route for the final recheck. A first-build lock is accepted
  when it resolves to the same library. The real stale dependency was
  refused with the one-unit and three-unit prefixes. The intact twins
  passed with both prefixes. Repair in `beb35fa07`.
- **F7 follow-up.** Each passing worker atomically checkpoints its
  verified receipt before stage cleanup and `ok` output. The memo key
  binds the snapshot, exact declarations, dependency, compiler classes
  and prepared library. A retry checks the census and live inputs
  before using the checkpoint. The final row checks verify state,
  inventory, library and coverage. The interrupted document resumed
  with `ok-memoized`. The changed package left no passing receipt, the
  unchanged ecj receipt was reused, and the restored javac package
  rebuilt. Repair in `beb35fa07`.

| Check | Exit | Result |
|---|---:|---|
| Root Gradle warm-up | 0 | The pinned T0 test and install command completed. |
| Focused Gradle tests | 0 | Six `GeneratedTvCoverTest` and three `CommandLoadingTest` tests passed. |
| `bash tests/fixtures/review/C2-T1zn/run.sh .` | 0 | All 30 controls passed. |
| `bash tests/fixtures/review/C2-T1zn/run.sh --deep .` | 0 | All 47 controls passed. |
| `bin/achates evidence tests/fixtures/review/C2-T1zn` | 0 | `0 method(s) judged`. |
| `bash build/C2-T1zn/round3/scalar.sh` | 0 | Six warm hits. `unchanged ecj checkpoint reused and restored javac rebuilt`. |
| `scripts/generated-tv-cover.sh --self-test` on the archived first 200 units | 0 | ecj 12,706, javac 12,712 and kotlinc 12,681 shapes. Each compiler matched its partition and 53 document plans. |
| `scripts/gen-step.sh --count 50` | 0 | 8,648 methods passed, 8,648 memoized, zero mismatches. |
| `JOBS=2 scripts/generated-tv-cover.sh --whole-units 2` | 0 | 6 whole units and 15 covering documents passed. 5,153 validated occurrences. Zero theorem and package identity shortfalls per compiler. |
| `make t0` and the repair commit hook | 0 | `total ok` at 12.8 s and 12.6 s respectively. |
| `setsid -w make gate </dev/null >build/gate-2.log 2>&1` | 2 | All 228 checks finished `ok`. Judged CPU 4,651.7 s against 2,400 s. The aggregate budget was the sole failure, so the gate counts under `CLAUDE.md`. |
| `make t0` before the round 3 request commit | 0 | `total ok wall=11.7 budget=60 limit=180.0 C=14.3 f=1.00 judged=14.3 Q=4/1 S=240.0`. |

```text
PASS an interrupted row preserves the verified covering document on resume
PASS a stale Lake dependency in the omitted third unit cannot disappear from the census
```

[Commands, timings and repair evidence](../notes/c2-t1zn.md#round-3-repairs) ·
[50-program acceptance](../runs/C2.md#c2-t1zn-round-3-acceptance-on-lane-t) ·
[Gate table and failing verdict lines](../runs/C2.md#c2-t1zn-round-3-gate-on-lane-t)

## Reviewer verdict, round 3

**Rejected.** The row marked a verified javac theorem’s package as failed and discarded its receipt when Lake wrote a matching first lock. This ends the third round. C2-T1l line 3 takes the whole-row fallback.

Reviewed `973730a45..54241c74c`, including repair `beb35fa07`, on lane S1. The property for F6 and F7 is that every saved stock package resolves to the prepared proof library, including packages omitted from the build. Each package that the stock worker validates against unchanged proof inputs must retain its own reusable pass, including when Lake first writes a lock resolving to that same library. [Task entry](../../plan/C2-tasks.md)

### F6 and F7 follow-up — a valid first lock can discard a passing whole unit

The active census accepts a package without a lock and checks the dependency again after Lake creates one. The final count applies a different rule to a dispatched unit. The normal fixture emits one javac theorem, records its passing result with no live lock, then invokes the checkout's Lake route in that package. Lake writes its first lock. The stock input recheck accepts it. The final count stops with `package Lake resolution changed`. A first lock pointing to an unavailable checkout is refused as required. [Final-count fixture](../../tests/fixtures/review/C2-T1zn/Review.java)

The deep fixture reproduces the consequence through the public command. With all three whole units selected, javac `c0002` starts without a live lock. While the worker validates its private snapshot, a stock `lake build Types` on the live package creates the same dependency lock as the intact control. The worker lists `gen.G0002.value.tv` and returns `ok<TAB>gen/javac/s7/c0002<TAB>1<TAB>1`. The covering command then reports `package Lake resolution changed`, counts only two of the three javac theorems, and leaves zero shared receipts for the third unit. The eight unchanged sibling packages reuse their verified receipts. This loses a passing proof result on the real worker with unchanged source, configuration and dependency. [Build trigger](../../tests/fixtures/review/C2-T1zn/worker-build.sh) · [Receipt and count checks](../../tests/fixtures/review/C2-T1zn/row.py)

The discrepancy has two call sites. `GeneratedTvCoverWorkers.requireLiveInputs` compares the live lock bytes with the worker's initial lock before looking up the memo and after checking the worker receipt. `GeneratedTvCoverCommand.check` compares the result's saved lock bytes with those at the final count. Both call `requireSameLiveLock`, which treats the transition from absent to present as a change even when the checked dependency and every proof input agree. They apply to whole units and covering documents. Round 2 tested a stale **existing** lock and interruption after a completed worker. The round 3 repair introduced the rule for a matching first lock in the stock census and the live-input checks around each checkpoint. The older final comparison now disagrees with that census on the same bytes. [Census rule](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverLake.java) · [Worker checks](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverWorkers.java) · [Final count](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java)

**Repair.** At worker entry, before memo lookup, before checkpointing, and at the final count, validate the current generated configuration and lock against the prepared library. When the last verified live state had no lock, allow a first lock only after it resolves to that same library. Carry the newly observed state forward to the next check and into the worker result. When a lock has already been observed, retain the byte comparison and refuse its removal or replacement. Use this transition rule for both whole units and covering documents. Keep the private snapshot's cold-build lock requirement, declaration and listing checks, memo key, atomic checkpoint and stale-dependency refusal. The same successful stock receipt must count and remain reusable whether the matching lock first appears before, during or after the snapshot build.

### Round 2 counterexamples retested

- **F6.** Changing javac `c0002`'s lock to an unavailable previous checkout stopped the public row with both one and three whole units. A cold stock worker failed on that same package. The intact package built, and both intact prefixes gave the expected counts.
- **F7.** With zero whole units and one worker, the driver stopped the command immediately after `cover/ecj/s7-n3/d0000` printed `ok`. The identical retry read `ok-memoized` for that document and passed two distinct covering documents per compiler. [Public command and stock-worker controls](../../tests/fixtures/review/C2-T1zn/row.py)

The live-model rewrite also remained red on retry until its source was restored. After restoration, the unchanged ecj whole unit reused its checkpoint and javac rebuilt the changed package.

### Round 3 set results

On lane S1 at `54241c74c`, the original normal and deep sets passed all 30 and 47 controls respectively. With the round 3 controls included, `tests/fixtures/review/C2-T1zn/run.sh .` exited 1 with 31 passes and one failure. `tests/fixtures/review/C2-T1zn/run.sh --deep .` exited 1 with 49 passes and three failures. The three failures exercise the final count, worker result and reusable receipt for the same matching first lock.

Both runs printed these result lines.

```text
PASS FieldKey resolves each BIAS and ignores the other program's BIAS
PASS local difference reaches the root theorem
PASS call difference reaches the root theorem
PASS descriptor-only field changes the theorem shape
PASS present subclass differs from missing subclass
PASS changed manifest assumption cannot supply the original theorem
PASS javac compiled honest twins pass the reduction
PASS different parameter reads survive program-token replacement
PASS kotlinc compiled honest twins pass the reduction
PASS an unrelated overload cannot silently change the reached Kotlin helper
PASS ordinary program rename preserves the proof inputs
PASS two passes of one stock ID leave the other two IDs unbuilt
PASS one passing occurrence of a repeated shape is insufficient even without a worker failure
PASS a failed covering document still fails after two passing occurrences
PASS failed covering worker and one held copy make the row red
PASS missing worker result makes the row red
PASS zero built by the worker cannot count as a passing theorem
PASS a worker count that includes an extra theorem cannot pass
PASS missing passing package makes the row red
PASS unknown IR kind
PASS unknown IR member
PASS unreadable stock unit
PASS unknown manifest member
PASS missing stock package stops planning
PASS class-named nullableLet locals share one writer-checked shape
PASS literal percent in a method name stays distinct from the replaced program token
PASS program tokens remain literal in const values, static values and array elements
PASS different emitted model in one R1 class stops the proof-input guard
PASS two occurrences in one whole unit select one covering copy
PASS two passing theorems sharing one package identity fail the final check
FAIL final count accepts the matching first lock after a whole unit passed
PASS final count refuses a first lock pointing to an unavailable library
```

The deep run also printed these result lines.

```text
PASS three compilers, honest whole and covering results, two unbuilt stock IDs each
PASS stock worker builds and audits the intact one-theorem twin
PASS the interrupted rechunk cannot drop the third program
PASS two nearby occurrences pass in two distinct covering documents per compiler
PASS an interrupted row preserves the verified covering document on resume
PASS truncating the unsampled theorem cannot reduce the stock census
PASS stock worker rejects the same truncated theorem
PASS stale model of an omitted occurrence cannot pass as an identical proof input
PASS stock worker rejects the same stale model
PASS real worker seeds the whole-unit memo under its honest Lake manifest
PASS a changed Lake dependency cannot reuse the passing whole-unit memo
PASS a stale Lake dependency in the omitted third unit cannot disappear from the census
PASS fresh stock worker rejects the same stale Lake dependency
PASS a live rewrite during the selected stock build stops the row
PASS no passing memo for the changed package is published
PASS retrying the failing model cannot use the interrupted run's memo
FAIL first Lake build of the live unit preserves its successful snapshot validation
FAIL the successful snapshot with the matching first lock has a reusable receipt
PASS restoring the honest model rebuilds the changed package
PASS the unchanged whole unit reuses its checkpoint after its sibling failed
```

`bin/achates evidence tests/fixtures/review/C2-T1zn` exited 0 with zero marked methods judged. The executable review set judges the command. `make t0` passed. The builder’s lane T gate is recorded in the round 3 request.

## Builder request, round 4

**F6 and F7 follow-up.** A valid first Lake lock could discard a passing
whole unit. The shared transition validates the current configuration and
lock against the prepared library and carries the first matching lock
forward. It compares the exact bytes at later checks and refuses removal
or replacement. Whole units and covering documents use this transition
at worker entry, before memo lookup, before checkpointing and at final
count. A passing worker returns the latest verified state with the
receipt, and the final stock recheck passes any newly observed lock to
the count. Repair commit `8fe4475f1`.

| Check | Exit | Result |
|---|---:|---|
| Root Gradle warm-up on the merged tree, repair and request | 0 | T0's exact Gradle test and install command passed in each case. |
| Focused Gradle tests | 0 | `GeneratedTvCoverTest` 7 passed and `CommandLoadingTest` 3 passed. |
| `bash tests/fixtures/review/C2-T1zn/run.sh .` | 0 | `PASS=32 FAIL=0`. |
| `bash tests/fixtures/review/C2-T1zn/run.sh --deep .` | 0 | `PASS=52 FAIL=0`. |
| `bin/achates evidence tests/fixtures/review/C2-T1zn` | 0 | `0 method(s) judged`. |
| `bash build/C2-T1zn/round4/scalar.sh` | 0 | Six warm memo hits. `unchanged ecj checkpoint reused and restored javac rebuilt`. |
| `scripts/generated-tv-cover.sh --self-test` on the archived first 200 units | 0 | ecj 12,706, javac 12,712 and kotlinc 12,681 shapes. Each compiler matched its partition and 53 document plans. |
| `scripts/gen-step.sh --count 50` | 0 | 8,648 methods passed and memoized. Zero mismatches. |
| `JOBS=2 scripts/generated-tv-cover.sh --whole-units 2` | 0 | All 21 packages passed. The count recorded 5,153 validated occurrences with zero theorem and package identity shortfalls per compiler. |
| `make t0` and the repair commit hook | 0 | `total ok` at 14.1 s and 12.8 s respectively. |
| `setsid -w make gate </dev/null >build/gate-3.log 2>&1` | 2 | All 229 checks finished `ok`. Judged CPU was 5,545.3 s against 2,400 s. The aggregate budget was the sole failure, so the gate counts under `CLAUDE.md`. |
| `make t0` before the round 4 request commit | 0 | `total ok wall=11.9 budget=60 limit=180.0 C=14.2 f=1.00 judged=14.2 Q=4/1 S=240.0`. |

The normal set passed the first line below. The deep set passed all three.

```text
PASS final count accepts the matching first lock after a whole unit passed
PASS first Lake build of the live unit preserves its successful snapshot validation
PASS the successful snapshot with the matching first lock has a reusable receipt
```

[Commands, timings and repair evidence](../notes/c2-t1zn.md#round-4-repair-and-replay) ·
[50-program acceptance](../runs/C2.md#c2-t1zn-round-4-acceptance-on-lane-t) ·
[Gate table and failing verdict lines](../runs/C2.md#c2-t1zn-round-4-gate-on-lane-t)

## Reviewer verdict, round 4

**Approved.** The matching first lock preserves the verified pass and its receipt for reuse. Round 3’s F6/F7 follow-up is resolved. The covering set can proceed to the lane T gate for C2-T1l line 3.

Reviewed `54241c74c..7b5ba82ad` on lane S1, including repair `8fe4475f1`. The F6/F7 property is that a package the stock worker validated must count and retain its reusable receipt when Lake first writes a lock for the same prepared library. Once a check observes that lock, removing it or changing its bytes must stop the result from counting. [Round 3 finding](#f6-and-f7-follow-up--a-valid-first-lock-can-discard-a-passing-whole-unit)

At worker entry, before memo lookup and before publishing the receipt, the worker checks the current package inputs and Lake resolution. It returns the last verified lock with the receipt. The final stock recheck carries that state into the count for a passing whole unit. A covering document goes directly from the worker result to the same count check. Every production path to a passing result carries the verified Lake state. [Lake transition](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverLake.java) · [Worker](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverWorkers.java) · [Final count](../../frontend/cli/src/main/java/achates/cli/GeneratedTvCoverCommand.java)

The normal set starts with a one-theorem javac unit and lets Lake create its first lock after the worker result. The count accepts it. After the stock recheck observes the lock, appending a newline or deleting the file stops the count. A first lock pointing to an unavailable library also stops it. [Final-count controls](../../tests/fixtures/review/C2-T1zn/Review.java)

The deep set reproduced round 3's timing with the stock worker. Lake wrote the first matching lock on live javac unit `c0002` while the private snapshot built. The worker returned `ok`, the row counted all three javac theorems, and the identical retry returned `ok-memoized` for that unit and counted all three again. With a one-unit prefix, the first lock on live covering document `d0000` also preserved its pass. The javac row counted one whole-unit occurrence and one covering occurrence, with two distinct stock IDs unbuilt. [Live Lake calls](../../tests/fixtures/review/C2-T1zn/worker-build.sh) · [Public command, receipts and counts](../../tests/fixtures/review/C2-T1zn/row.py)

### Round 4 set results

Both commands exited 0 on lane S1. `tests/fixtures/review/C2-T1zn/run.sh .` passed all 35 checks. `tests/fixtures/review/C2-T1zn/run.sh --deep .` repeated those 35 and passed 22 additional checks, for 57 in total. The evidence command exited 0 and reported zero marked methods. The executable set judges the command and its receipts.

Both runs printed these 35 result lines.

```text
PASS FieldKey resolves each BIAS and ignores the other program's BIAS
PASS local difference reaches the root theorem
PASS call difference reaches the root theorem
PASS descriptor-only field changes the theorem shape
PASS present subclass differs from missing subclass
PASS changed manifest assumption cannot supply the original theorem
PASS javac compiled honest twins pass the reduction
PASS different parameter reads survive program-token replacement
PASS kotlinc compiled honest twins pass the reduction
PASS an unrelated overload cannot silently change the reached Kotlin helper
PASS ordinary program rename preserves the proof inputs
PASS two passes of one stock ID leave the other two IDs unbuilt
PASS one passing occurrence of a repeated shape is insufficient even without a worker failure
PASS a failed covering document still fails after two passing occurrences
PASS failed covering worker and one held copy make the row red
PASS missing worker result makes the row red
PASS zero built by the worker cannot count as a passing theorem
PASS a worker count that includes an extra theorem cannot pass
PASS missing passing package makes the row red
PASS unknown IR kind
PASS unknown IR member
PASS unreadable stock unit
PASS unknown manifest member
PASS missing stock package stops planning
PASS class-named nullableLet locals share one writer-checked shape
PASS literal percent in a method name stays distinct from the replaced program token
PASS program tokens remain literal in const values, static values and array elements
PASS different emitted model in one R1 class stops the proof-input guard
PASS two occurrences in one whole unit select one covering copy
PASS two passing theorems sharing one package identity fail the final check
PASS final count accepts the matching first lock after a whole unit passed
PASS whole unit counts with the first lock observed by the stock recheck
PASS changing only whitespace in an observed lock stops the count
PASS removing the lock observed by the stock recheck stops the count
PASS final count refuses a first lock pointing to an unavailable library
```

The deep run then printed these 22 result lines.

```text
PASS three compilers, honest whole and covering results, two unbuilt stock IDs each
PASS a live covering document acquiring its first matching lock still counts
PASS stock worker builds and audits the intact one-theorem twin
PASS the interrupted rechunk cannot drop the third program
PASS two nearby occurrences pass in two distinct covering documents per compiler
PASS an interrupted row preserves the verified covering document on resume
PASS truncating the unsampled theorem cannot reduce the stock census
PASS stock worker rejects the same truncated theorem
PASS stale model of an omitted occurrence cannot pass as an identical proof input
PASS stock worker rejects the same stale model
PASS real worker seeds the whole-unit memo under its honest Lake manifest
PASS a changed Lake dependency cannot reuse the passing whole-unit memo
PASS a stale Lake dependency in the omitted third unit cannot disappear from the census
PASS fresh stock worker rejects the same stale Lake dependency
PASS a live rewrite during the selected stock build stops the row
PASS no passing memo for the changed package is published
PASS retrying the failing model cannot use the interrupted run's memo
PASS first Lake build of the live unit preserves its successful snapshot validation
PASS the successful snapshot with the matching first lock has a reusable receipt
PASS retry reuses the first-lock receipt and counts all three javac theorems
PASS restoring the honest model rebuilds the changed package
PASS the unchanged whole unit reuses its checkpoint after its sibling failed
```
