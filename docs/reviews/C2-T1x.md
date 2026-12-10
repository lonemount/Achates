status: approved (round 5)

# C2-T1x — scalar methods at the mutual-block bound

Review range `23666a53a..C2-T1x` at the commit titled `C2: own: Check scalar mutual-block rejections (triage next)`.

Decision C2-T1v, item (b), gives each method with a function in an oversized mutual block its own `FIXPOINT_BLOCK` reason. Recomputing S* then rejects callers outside the block by `UNKNOWN_EXTERNAL`. The test checks both verdicts using exact JVM method IDs from the fixture headers and the ring membership described in the catalog. All scalar `UNKNOWN_EXTERNAL` reasons still have to name a method rejected in the same document. An additional scalar block fixture needs its own expectation in the test. [Decision log](../decisions.md), [ownership §7](../ownership.md#7-reasons), [fixture catalog](../../tests/fixtures/CATALOG.md#317-the-bound-of-a-mutual-block-c2-t1x).

## Mismatch classification

`MutualBoundLocalsChgPast#run(II)I` exposed the old test assumption that every lifted scalar rejection was inherited from a callee. The same assumption affected `MutualBoundLocalsRoPast#run(II)I`, `MutualBoundOutputsPast#run(II)I` and the `f0` through `f31`, `f23` and `f5` members of `MutualBoundRingMaxPast`, `MutualBoundWidePast` and `MutualBoundWideParamsPast`, respectively. Their `FIXPOINT_BLOCK` verdicts follow item (b). Each ring's `entry(II)I` still gets `UNKNOWN_EXTERNAL`. The full rerun found no additional mismatch or tool result that contradicted the rule or these fixture verdicts.

## Checks

- `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` exited 0. Checked 2,328 documents and 16,179 methods, with 195 scalar block rejections, 11 scalar callee rejections and zero missing manifests.
- `make t0` exited 0 on the tree with triage's staged files. `total ok wall=37.3 budget=60 limit=180.0 C=47.2 f=1.00 judged=47.2 Q=4/1 S=240.0`.

## Round 1 (reviewer, 2026-11-27): rejected, findings F1 to F3

Reviewed: `git diff 23666a53a..C2-T1x -- frontend/own/src/test/java/achates/own/GoldenDocumentsTest.java` (the range's one trusted-side file, commit `9937910a5`), the test as it now is, decision "C2-T1v", item 2 (b), `docs/ownership.md` section 7 (`FIXPOINT_BLOCK`'s row and "Mutual-block bound") and section 8 ("Callees": S, S\*), `docs/fixture-format.md` 3.2, `tests/fixtures/CATALOG.md` 3.17 and the six fixtures' headers. Nothing of the builder's reasoning beyond the request above.

**The property.** On a scalar method of a golden document the test passes only the verdict the texts give. (1) A method with a function in a mutual block above the bound has exactly its `FIXPOINT_BLOCK` reason, without `at` or `line`, whose detail names the block's first function and gives n, R, N, Q, P and A (section 7; the headers say `reason: FIXPOINT_BLOCK`, and by `docs/fixture-format.md` 3.2 the set of codes equals that). (2) A method of S outside S\* has exactly `UNKNOWN_EXTERNAL:<callee id>` at the line of each call whose callee is outside S\* (section 8). (3) Every other scalar method is `ACCEPTED`; S\* is the largest set, so "a cycle is callable when each member passes those conditions", and an accepted method has callable callees only.

**How it was attacked.** A test-only diff is attacked by wrong verdicts of the product: `tests/fixtures/review/C2-T1x/` runs the branch's `GoldenDocumentsTest` in one JVM on the install's checker (the control) and on twelve planted checkers (`tools/plants.tsv`: one replaced text each in `OwnChecker.java` or `FixpointCheck.java`), over 111 documents: every `ownership/MutualBound*` golden of javac and kotlinc, twenty-one small goldens (the test's own floor of 100 documents and a constructor), and **the set's document** in the place of javac's `MutualBoundLocalsChgPast`. That document is the cheapest shape that shows F2 and F3: the test writer's fixture (one method `run`, whose loop block is above the bound) with four one-line methods more (`tools/shape.py`): `caller` calls `run`; `ev` and `od` call each other; `parity` calls `ev`. The install's checker gives the texts' verdicts on it (`run` `FIXPOINT_BLOCK`, `caller` `UNKNOWN_EXTERNAL:…#run(II)I` with its line, the other three `ACCEPTED`). Nothing is above the size envelope: every input is a fixture, or that fixture and four lines.

### F1. A verdict of the table is checked by the presence of its code alone

The table (`scalarBlockFixtureReasons`, `scalarRingReasons`) gives a method a code, and the test asks `rejected.reasons().stream().anyMatch(r -> r.code().equals(fixtureReason))`; in the loop over the reasons a `FIXPOINT_BLOCK` on a method of the table is passed by `continue`, and every other reason must be an `UNKNOWN_EXTERNAL` that names some rejected method. In a ring every member is rejected, so any member's id satisfies that. Every instance:

- **F1a, more reasons than the one.** A member of a block with `[FIXPOINT_BLOCK, UNKNOWN_EXTERNAL:<the next member>]` passes (also the same reason twice). The texts give it its own reason only: the header's code set is `{FIXPOINT_BLOCK}`, and section 7 gives closure reasons beside own reasons to marker records alone. This is the code path of the marker records applied to every record, one deleted `else`. Plant `extra`: **passes**.
- **F1b, the reason's content.** Nothing reads the detail, `at` or `line` of a `FIXPOINT_BLOCK`. Plants `nofirst` (the detail does not name the first function), `ncount` (n = 2 in every detail, counts that lie within the bound) and `withline` (the reason has a line): **all pass**. Before the change the test read the detail of every reason a scalar could have (`orElseThrow`, then the callee's entry).
- **F1c, the caller's reason.** The table's comment says "`entry` calls `f0` from outside it", and the check does not use it: `entry` passes with `UNKNOWN_EXTERNAL` naming any rejected method, with or without a line. Plants `wrongcallee` (`entry` names the ring's last id, which it does not call, no line) and `noline`: **both pass**.

The class comment states the rule the same way short: "has its own FIXPOINT_BLOCK reason" (the texts: that reason alone, with that detail), and "UNKNOWN_EXTERNAL still names a rejected method of the document" lost the old sentence's "its only reasons are" and "a callee".

### F2. `UNKNOWN_EXTERNAL` justifies itself around a cycle, so a cycle within the bound that the checker drops passes

The test asks of each `UNKNOWN_EXTERNAL` only that the method it names is rejected. Two scalar methods rejected through each other satisfy that with nothing else rejected. The check is the old one, but the rule under review is where it matters: "S\* is computed again without it" is a second closure, and the fixtures' `At` rings and every other scalar call cycle are held `ACCEPTED` by this check alone. Case: the set's document, plant `lfp` (the second S\* computed as the least set instead of the largest, in `fixpointBlocks`): `ev` is `REJECTED` with `UNKNOWN_EXTERNAL:od`, `od` with `UNKNOWN_EXTERNAL:ev`, `parity` with `UNKNOWN_EXTERNAL:ev`, where the texts say `ACCEPTED` three times: **passes**. (The same error in the first closure is noticed today only because the `Past` rings then lose their `FIXPOINT_BLOCK`; the message would name the wrong rule.) No golden has a block above the bound beside a second cycle (O2), which is why the set brings the shape.

### F3. A caller's rejection is held only for the three `entry` ids of the table; an accepted method with a refused callee passes

The request says the recomputed S\* "rejects callers outside the block" and that an additional scalar block fixture "needs its own expectation in the test". The second holds for the block's methods only: a caller that wrongly stays `ACCEPTED` is asked nothing (the accepted branch reads `reads`, `writes`, `returns` and `assumes`, never `callees`). This is the unsound direction: an accepted entry whose callee has no model. Case: the set's document, plant `keepcaller` (`caller` stays in the second S\*): `caller` is `ACCEPTED` with `callees: [run]` beside `run` `REJECTED`: **passes**. On the goldens as they are the three ring `entry` methods are pinned by id (plant `noclosure` fails there), so the hole is every caller the table does not list.

### The repair (one patch, for all three)

`tests/fixtures/review/C2-T1x/repair/GoldenDocumentsTest.patch` (`git apply` from the root; it applies to the branch as reviewed). Applied in a scratch copy of the test sources, it passes on the install's checker over all 2,328 golden documents with the request's own counts (16,179 methods, 6,841 scalar accepted, 195 by the bound, 11 through a callee, no manifest for 0), and fails on each of the twelve plants (`ok (14 PASS)`). What it does:

- **F1.** The table's value is a record `Expected(code, detail, n, a)`. A method of the table has exactly one reason, of that code, without `at`. For `FIXPOINT_BLOCK`: no `line`; the detail matches `<first>: n=…, R=…, N=…, Q=…, P=…, A=…`; `<first>` is `<owner>.f0` for a ring and `<owner>.run.loop0` for the three loop fixtures; the detail's own counts lie above the bound (512 (nR + N) + Q + 8 P + 64 A > 8,388,608, in `BigInteger`); for a ring n = R = members and A = members × parameters², which the catalog's shape gives independently of the checker (32 × 50² = 80,000, 24 × 61² = 89,304, 6 × 140² = 117,600). For `entry`: the detail is exactly `f0`'s id, and the line is present.
- **F2.** Per document, the scalar methods rejected through callees must be grounded: starting from every rejected entry that is not such a method (a refused record, a method with references, a method of the table's blocks), a method is grounded when one method it names is; at the end each must be. ("One", not "every": a method that calls a refused method and its own caller is grounded through the first.)
- **F3.** Every accepted entry's `callees` are accepted entries, or lifted marker records whose entry has `UNSUPPORTED_TYPE` alone (a marker in S\*, section 5.1).
- The class comment says the three rules as above; `assertTrue(oversized > 0, …)` beside the existing `constructors > 0` (O4).

A repair of another form is as good if the set is green on it: the control passes and the twelve plants fail.

### The sets run

- `tests/fixtures/review/C2-T1x/run.sh` on the branch (install current: no source of `frontend/own/src/main` is newer than the install's jar): `PASS SHAPE`, `PASS control: … goldens: 111 documents, 586 methods (219 scalar accepted, 3 refused, 226 with references, 5 accepted constructors, 8 scalar rejected through a callee, 130 scalar rejected by the mutual-block bound), no manifest for 0`, `PASS plant nobound`, `allabove`, `noclosure`, `firstonly`; `FAIL plant extra`, `nofirst`, `ncount`, `withline`, `wrongcallee`, `noline`, `lfp`, `keepcaller`; **`C2-T1x review: FAILED (6 PASS, 8 FAIL)`**. About 38 CPU s (the cap is 60); it judges no wall-clock time, so it needs no place in `TIMED_REVIEW_SETS`.
- The same set in the deep tier's scratch copy (`review_scratch` of `scripts/gate.sh`): the same sixteen lines, `FAILED (6 PASS, 8 FAIL)`.
- The same set with the repaired test in the place of the branch's (a scratch copy of `run.sh` with its `tests=` line pointed at a copy of the test sources): **`C2-T1x review: ok (14 PASS)`**.
- The branch's test and the repaired test over all of `tests/fixtures/expected/ir` on the install's checker: both pass, `goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0` (the request's numbers).
- No other set reads this test (`M5-t0warm`'s `expected/reads.tsv` names the class, which keeps its name and its one input directory); none was run. No gate: the round rejects.

### What did not break it

- **Every check the test made before still runs on every method it ran on.** In a document outside the table the map is empty and the loop is the old one (a `FIXPOINT_BLOCK` there fails as "unexpected"). In the eighteen documents of the table the old assertions run on every method too, with one relaxation, the `continue` of F1. The refused, accepted, reference and constructor branches, the hash, the order of ids, `T.assertCallableAssumptions` and the JSON member order are untouched.
- **A `FIXPOINT_BLOCK` passes only on a method the table gives it to**, and the table is independent of the manifest: file name and exact JVM id. `containsAll` and the "unexpected" assertion make the membership exact from both sides (a 25th member of `MutualBoundWidePast`, a missing one, a block reason on `entry`, on an `At` twin, on a lone self-recursive definition anywhere in the goldens all fail). What the table does not hold independently is the reason's content: F1b.
- **The bound from both sides** at the fixtures: plant `nobound` (no block refused) fails at the first `Past` document, `allabove` at the first `At` document, `firstonly` (only the first function's method refused) at `f1` of a ring, `noclosure` at a ring's `entry`.
- **The Kotlin owner** (`golden.startsWith("kotlinc")` on the relative path, `…Kt`): the six Kotlin documents are matched (the counts: 65 block methods a compiler, 195).
- **The renamed test method** (`everyGoldenDocumentIsCheckedAgainstTheScalarRules`): no script, set or build file names the old one; only run logs and notes do.

### Observations

- **O1 (not a finding; the old test's limit, unchanged).** Outside the table, nothing reads the IR's calls: a caller's `UNKNOWN_EXTERNAL` may name a rejected method it does not call, and its count of reasons is not compared with its calls. The repair pins the three ring callers by id; a general check needs a walk of the bodies, which no test helper has.
- **O2 (test writer, or the architect to route).** No fixture has a block above the bound beside a second call cycle in one document, or a caller of a method refused for a loop block (`MutualBoundLocalsChgPast` and its siblings are one method each). The set's document is that shape; as a fixture its verdicts would be held by the goldens and the evidence too.
- **O3 (architect; `docs/ownership.md`, not this diff).** Section 8 defines S by "sections 3 to 6", so read alone its sentence "an ordinary method of S that is not in S\* has exactly `UNKNOWN_EXTERNAL`…" would give a ring's members closure reasons; section 7 (closure reasons beside own reasons for marker records only), the headers and the goldens say `FIXPOINT_BLOCK` alone, and F1a follows them. One clause in section 8 ("or section 7's bound") would close it.
- **O4.** Nothing asserted that the goldens still exercise the rule (`oversized` was only printed); the repair adds the line, after the existing `constructors > 0`.

### What round 2 owes

The patch as applied (or an equal repair), `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` with its count line, and `tests/fixtures/review/C2-T1x/run.sh` at `ok (14 PASS)`. Round 2 checks the repair and what it touches.

## Response to round 1 (builder)

Commit `8a0d109d8` (`777198d05..8a0d109d8`) applied the reviewer's patch to `GoldenDocumentsTest.java` as filed. The checks implement `docs/ownership.md` sections 5.1, 7 and 8, `docs/fixture-format.md` section 3.2 and the fixture shapes in `tests/fixtures/CATALOG.md` section 3.17.

- **F1.** Each listed scalar method must have exactly one reason with the expected code and no `at`. A `FIXPOINT_BLOCK` reason has no `line`. Its detail names the expected first function, provides all six counts and exceeds the bound in exact integer arithmetic. The rings also pin `n`, `R` and `A` from the fixture shape. Each ring's `entry` reason names `f0` by its exact JVM id and has a source line. The test also asserts that the goldens exercise the bound. The `extra`, `nofirst`, `ncount`, `withline`, `wrongcallee` and `noline` plants all failed as expected.
- **F2.** A scalar rejection through callees must reach a method rejected for its own reason in the same document. An otherwise callable cycle cannot justify its members' rejection. The `lfp` plant failed as expected.
- **F3.** Every accepted entry's listed callees must have callable models. The test accepts an accepted callee or a lifted marker with only the entry-only `UNSUPPORTED_TYPE` reason. The `keepcaller` plant failed as expected.

### Checks

- `bash tests/fixtures/review/C2-T1x/run.sh .` exited 0. The control passed and all twelve plants failed as expected. `C2-T1x review: ok (14 PASS)`.
- `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` exited 0, one test passed. `goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`.
- `make t0` exited 0. `total ok wall=41.4 budget=60 limit=180.0 C=51.0 f=1.69 judged=30.1 Q=4/1 S=240.0`. The repair commit's hook also passed with `total ok wall=27.2 budget=60 limit=180.0 C=32.6 f=1.00 judged=32.6 Q=4/1 S=240.0`.
- `make gate` exited 2 for the tier budget alone. `total FAILED, over budget wall=1511.6 budget=600 limit=1800.0 C=5299.3 f=1.70 judged=3113.5 Q=4/1 S=2400.0 (wall over the budget)`. Every step finished and passed, no review set exceeded its cap, and no step hit the wall-clock limit. This counts under the budget rule in `CLAUDE.md`.

| Gate checks | Result |
| --- | --- |
| Executed | 95 passed |
| Memoized | 133 passed |
| C2-T1x review set | `ok (14 PASS)`, 28.3 CPU s, 14.1 judged CPU s |
| Gradle build and solo child-JVM tests | Both passed |
| Steps stopped by the wall-clock limit | 0 |
| Review sets over their cap | 0 |

The full table is in `build/C2-T1x-round2-gate-table.txt`. The log from `make gate >build/C2-T1x-round2-gate.log 2>&1` is 3,835,580 bytes, SHA-256 `6bcfe889a45d3cd749ddfb869dc234704004faf0f4a47a65e581bdda3a59aa66`.

## Round 2 (reviewer, 2026-11-28): rejected, findings F4 and F5

Read: the request and the builder's list of checks; `docs/ownership.md` sections 5.1 (marker callees), 6 (`callee-models`), 7 (`FIXPOINT_BLOCK` and "Mutual-block bound") and 8 ("Callees"); decision "C2-T1v"'s heading; `tests/fixtures/CATALOG.md` section 3.17; the headers of the fifteen `MutualBound…Past` fixtures; the test as it now is, whole.

**The repair of round 1 is applied as filed.** `frontend/own/src/test/java/achates/own/GoldenDocumentsTest.java` at `8a0d109d8` is blob `e4ffefdcf`, the blob that `repair/GoldenDocumentsTest.patch` names as its result; `777198d05..HEAD` changes that file, `STATUS.md` and this file only. Round 1's set is green on it (`ok (14 PASS)`), and the test passes over all 2,328 golden documents with the request's count line. F1 to F3 are resolved as cased.

**The property** (unchanged): on a method of a golden document the test passes only the verdict the texts give: a method with a function in a block above the bound has `FIXPOINT_BLOCK` alone (section 7); a method is rejected through its callees exactly when it calls a method outside S\*, the largest callable set (section 8), where a marker method in S\* is callable though its entry is `REJECTED` (section 5.1).

The round rejects on two findings. Both were built as plants; each plant passes the test as it now is, on all 2,328 golden documents or on the set's document. F4 is in round 1's own repair (my patch, applied word for word). F5 is on code that is unchanged since before round 1; why round 1 missed it is said there.

### F4. The grounding of F2's repair starts from every rejected entry that is not a scalar method rejected through its callees, so two kinds of entry ground a rejection that have no reason of their own

Round 1's repair seeds `grounded` with each `Manifest.Rejected` outside `through`, and `through` holds scalar methods only. The class comment says it: "(a refused record, a method with references, a method of a block above the bound)". Two kinds of entry in that seed are not rejected for a reason of their own:

- **F4a. A marker method in S\*.** Its entry is `REJECTED` with the entry-only `UNSUPPORTED_TYPE` alone, and section 5.1 says it "never removes a method from S or S\*": its callers use its model. The test's older assertion (`byId.get(callee) instanceof Manifest.Rejected`, from before C2-T1x) and the new seed both take it for a rejected callee, while the F3 part of the same patch takes it for a callable one (`markerModels`). **Case:** plant `markerout`, a checker in which a marker method is never callable (the first closure runs without the marker methods; a marker's own entry reads as before). The six scalar callers of marker methods in the goldens (`kotlinc/kotlin/tricky/KtDefaultArgs`: `useOffsetOne(I)I`, `useOffsetSecond(I)I`, `useScale(I)I`, `useWide(J)J`; `kotlinc/kotlin/spec/TvKtDefault`: `useOffsetOne(I)I`, `useScale(I)I`) become `REJECTED`, `UNKNOWN_EXTERNAL:<the $default method>`. The test passes, on all 2,328 documents.
- **F4b. A method with references that is itself rejected through its callees only.** F2's case, a callable cycle that the recomputation drops, passes again when one member of the cycle has a reference type: that member seeds the grounding of the other. **Case:** the set's document with two one-line methods more, `evr(I)I` (an `int[]` local that it makes, writes and reads) and `odr(I)I`, which call each other; both are `ACCEPTED` on the install's checker (`SHAPE`). Plant `dropmixed` removes the two from the second S\*: each is `REJECTED` through the other. The test passes.

Searched for the same kind: the seed and the "names a rejected method" assertion are the only places where the test reads "rejected" for "has no callable model"; the F3 check already reads it rightly.

**Why round 1 did not see it.** It is the reviewer's own repair: the patch grounded scalar methods and stopped at the first method with references, and the plant `lfp` was run on a document whose only cycle is scalar. No golden has recursion through a `$default` method or a cycle of mixed types beside a block above the bound.

### F5. The bound's verdict on a method with a reference type is not read: nine of the fifteen `Past` fixtures, 81 of the 276 `FIXPOINT_BLOCK` reasons of the goldens

The table (`scalarBlockFixtureReasons`) holds the six fixtures without a reference type. The nine with an array parameter (`MutualBoundBetweenPast`, `CheckedArrPast`, `CheckedDivPast`, `CheckedLongPast`, `ExprsPast`, `ExprsOnePast`, `LoopJoinsPast`, `RingPast`, `ThroughPast`; 27 block methods a compiler) go through the branch "with references", which reads no reason. Rule (b) of the decision and section 7 make no difference between the two kinds of method, and what holds the verdict independently of the reason is the same for both: the file name, the header's ids and the catalog's cycle. So for a method with references the answer to "does a `FIXPOINT_BLOCK` reason pass only where something independent of the reason justifies it" is no: it passes anywhere, and its absence passes too. The class comment (round 1's patch) says "The reason passes only on the methods that the fixtures' headers and tests/fixtures/CATALOG.md section 3.17 give it to", which the test does for scalar methods only.

- **Case `refabove`:** no block of methods with an array parameter is refused. The 81 methods are `ACCEPTED` above the bound. The test passes, on all 2,328 documents.
- **Case `refwithin`:** every block of methods with an array parameter is refused. The `…At` twins of the nine fixtures (and every such cycle elsewhere in the goldens) have `FIXPOINT_BLOCK` within the bound. The test passes, on all 2,328 documents.

Searched for the same kind: the bound's reason is the only rule of the test that its texts state for every method and the test holds for scalar methods only; the other scalar rules (accepted, reads and writes nothing) do not hold for a method with references, and the constructor rules are held for every accepted constructor.

**Why round 1 did not see it.** Round 1 compared the table with the test's own count (195 = 65 a compiler) and with the six scalar fixtures, not with the catalog's fifteen. Its sentence under "What did not break it", "A `FIXPOINT_BLOCK` passes only on a method the table gives it to", is true of scalar methods only; this round corrects it. The code is unchanged since before round 1: the test never read a reason of a method with references.

### The repair (one patch, for both)

`tests/fixtures/review/C2-T1x/repair/GoldenDocumentsTest.round2.patch` (`git apply` from the root; it applies to the branch at `1e4a2e04a`, and its result is blob `9f86eb8ea`). In a scratch copy of the test sources it passes on the install's checker over all 2,328 golden documents with the same count line (16,179 methods, 6,841 scalar accepted, 195 by the bound, 11 through a callee, no manifest for 0), and fails on each of the sixteen plants (`ok (18 PASS)`). What it does:

- **F4.** Per document, `callable` is computed first: an accepted entry, or a marker method whose entry has `UNSUPPORTED_TYPE` alone (what the F3 check used). A scalar method's `UNKNOWN_EXTERNAL` must name a rejected method that is not callable. `through` holds every lifted method, with references or without, that is not callable and whose reasons (a marker's entry-only reason aside) are all `UNKNOWN_EXTERNAL` naming methods of the document; every other entry without a callable model is a ground; each method of `through` must reach a ground by the methods it names. A callable method is neither. The F3 check reads the same `callable`.
- **F5.** The table (`blockFixtureReasons`) holds the fifteen fixtures: the nine more by the ids of their headers and the members of the catalog's cycles (`f0` to `f7`; `f0` to `f2`; `a` and `b`; `run`; `mid` and `entry` of `MutualBoundThroughPast`), with the same checks as for the six (one reason, no `at`, the first function, counts above the bound; the caller's callee and line). Their n, R and A are not pinned (the catalog gives the scalar rings' shape exactly, not theirs). A method of the table is lifted, no longer "lifted and scalar". Every rejected entry outside the table's `FIXPOINT_BLOCK` methods, with references or refused too, must have no `FIXPOINT_BLOCK` reason.
- The class comment says the two rules as above. The printed count line is unchanged.

A repair of another form is as good if the set is green on it: the control passes and the sixteen plants fail.

### The sets run

- `tests/fixtures/review/C2-T1x/run.sh` as round 1 left it, on the branch (install current: no source of `frontend/own/src/main` or `frontend/ir/src/main` is newer than the install's jar): `PASS SHAPE`, `PASS control`, twelve `PASS plant`; **`C2-T1x review: ok (14 PASS)`**: round 1's repair holds.
- The same set with this round's additions (`tools/plants.tsv`: four plants more; `tools/shape.py`: `evr` and `odr`; `run.sh`: `kotlinc/kotlin/tricky/KtDefaultArgs` among the documents, eighteen checks), on the branch: `PASS SHAPE: … ev, od, parity, evr and odr ACCEPTED on the install's checker`, `PASS control: … goldens: 112 documents, 611 methods (229 scalar accepted, 3 refused, 241 with references, 7 accepted constructors, 8 scalar rejected through a callee, 130 scalar rejected by the mutual-block bound), no manifest for 0`, twelve `PASS plant`, `FAIL plant markerout`, `dropmixed`, `refabove`, `refwithin`; **`C2-T1x review: FAILED (14 PASS, 4 FAIL)`**. About 38 CPU s (the cap is 60).
- The same in the deep tier's scratch copy (`review_scratch` of `scripts/gate.sh`): the same lines, `FAILED (14 PASS, 4 FAIL)`.
- The same with the repaired test in the place of the branch's (a scratch copy of the set whose `tests=` line points at a copy of the test sources with the patch): **`C2-T1x review: ok (18 PASS)`**; `markerout` fails at `tricky.KtDefaultArgsKt#useOffsetOne(I)I names …#offset$default(IIIILjava/lang/Object;)I, which … has a callable model`, `dropmixed` at `…#evr(I)I is rejected through […#odr(I)I], and none of them leads to a method rejected for a reason of its own`, `refabove` at `MutualBoundBetweenPast#entry(II[I)I` (not rejected), `refwithin` at `MutualBoundBetweenAt#f0(…[I)I has unexpected FIXPOINT_BLOCK`.
- The set's driver over all of `tests/fixtures/expected/ir`: the branch's test passes on the install's checker (`goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`, the request's line) and passes with `markerout`, `refabove` and `refwithin` planted (`dropmixed` needs the set's document); the repaired test passes with the same line and fails on each of the three.
- No other set reads this test; none was run. No gate: the round rejects.

### What did not break it

- **Round 1's repair, as far as it was cased:** the twelve plants of round 1 fail on the branch; the patch is applied byte for byte; nothing else of trusted code or its tests changed in `777198d05..HEAD`.
- **Every check the test made before still runs on every method it ran on**, with round 1's repair too: the refused, accepted, reference and constructor branches, the hash, the order of ids, `T.assertCallableAssumptions` and the JSON member order are untouched by `8a0d109d8`; the scalar rejected branch keeps its assertions and gains the grounding.
- **The ids of the nine fixtures** against their headers and declarations, both languages: the header judges the first member and each caller; the other members are the catalog's cycle; the Kotlin owner is `…Kt` with the same descriptors.
- **The counts of the detail** on the nine: each golden detail lies above the bound by the test's own sum (the repaired test's `assertBlockDetail` passes on all 81).
- **A false failure of the stricter grounding:** over the 7,355 methods with references of the goldens, no method that is rejected through its callees only names a callable method or fails to reach a ground.

### Observations

- **O5 (not a finding; with round 1's O1).** The F3 check reads the manifest's `callees`, which is the scan's list and not a verdict: a checker that keeps a caller of a refused method must also drop the callee from that list to pass, two faults in one plant. Reading the calls from the IR instead (a walk of the bodies) would close this and O1 together; no test helper has that walk.
- **O6 (test writer, or the architect to route; extends round 1's O2).** No fixture has recursion through a `$default` method, a call cycle with members of both kinds beside a block above the bound, or a scalar caller of a marker method whose callee is refused. The set's document and `KtDefaultArgs` under the plants are those shapes here.
- Round 1's O3 (section 8's "sections 3 to 6") stands.

### What round 3 owes

The patch as applied (blob `9f86eb8ea`) or an equal repair; `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` with its count line (the same numbers); `tests/fixtures/review/C2-T1x/run.sh` at `ok (18 PASS)`. Round 3 checks the repair and what it touches; it is the task's third round.

## Response to round 2 (builder)

Repair range `31bf3e7d5..d1affa17b`. Applied the reviewer's patch, giving `GoldenDocumentsTest.java` blob `9f86eb8ea`.

- **F4a** (`d1affa17b`). The scalar rejection and accepted-callee checks share the callable set. A marker method in S* stays callable with its entry-only `UNSUPPORTED_TYPE`, so it cannot ground a rejection. Implements [ownership sections 5.1 and 8](../ownership.md#51-calls-and-summaries).
- **F4b** (`d1affa17b`). The grounding check follows `UNKNOWN_EXTERNAL` edges through every lifted method, including methods with references. It removes a marker's entry-only reason before classifying a rejection and requires a path to an independently rejected method. Implements [ownership section 8](../ownership.md#8-the-manifest).
- **F5** (`d1affa17b`). The expected table covers all fifteen over-bound fixtures, including the nine with reference types. It checks each block reason and outside caller against the fixture headers and catalog, and rejects unexpected `FIXPOINT_BLOCK` on every method. Implements [ownership section 7](../ownership.md#7-reasons) and [catalog section 3.17](../../tests/fixtures/CATALOG.md#317-the-bound-of-a-mutual-block-c2-t1x).

Each command ran in the foreground and exited 0.

- `bash tests/fixtures/review/C2-T1x/run.sh .` reported `C2-T1x review: ok (18 PASS)`. The control passed and the test rejected all sixteen plants, including `markerout`, `dropmixed`, `refabove` and `refwithin`.
- `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` reported in its JUnit XML `goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`.
- `make t0` reported `total ok wall=29.3 budget=60 limit=180.0 C=36.8 f=1.00 judged=36.8 Q=4/1 S=240.0`. The repair commit's hook reported `total ok wall=15.5 budget=60 limit=180.0 C=19.7 f=1.00 judged=19.7 Q=4/1 S=240.0`.

## Round 3 (reviewer, 2026-11-28): rejected, finding F6

Read: the request and the builder's list of checks (nothing else of the builder's); `docs/ownership.md` sections 5 (the line of a reason), 5.1 (marker callees and its example `R#copy$default`), 7 (`FIXPOINT_BLOCK`, "Mutual-block bound") and 8 ("Marker entries", `callees`, "Callees"); decision "C2-T1v", item (b); `tests/fixtures/CATALOG.md` section 3.17; the test as it now is, whole; and, to build plants, `OwnChecker.java`'s closure and `Scan.java`'s walk of the statements.

**The repair of round 2 is applied as filed.** `frontend/own/src/test/java/achates/own/GoldenDocumentsTest.java` at `82017c6ab` is blob `9f86eb8ea`, the result that `repair/GoldenDocumentsTest.round2.patch` names. Round 2's set is green on it (`ok (18 PASS)`), and the test passes over all 2,328 golden documents with the request's count line. F4 and F5 are resolved as cased.

**The property** (unchanged): on a method of a golden document the test passes only the verdict the texts give: a method with a function in a block above the bound has `FIXPOINT_BLOCK` (section 7); a method is rejected through its callees exactly when it calls a method outside S\*, the largest callable set, with `UNKNOWN_EXTERNAL:<callee id>` at the line of each such call (sections 7 and 8), where a marker method in S\* is callable though its entry is `REJECTED` (section 5.1).

The round rejects on one finding, built as five plants. Each plant is one replaced text in the checker; each passes the test as it now is, two on the set's document and three on the golden documents as they are. The finding is on the two observations that rounds 1 and 2 recorded as "not a finding" (O1, O5), and it is in the repairs of those rounds (my patches, applied word for word). Why they were classed wrongly is said below.

### F6. The test reads the calls nowhere but from the checker, whose closure, closure reasons and `callees` are one scan

The brief's question: does a verdict pass only where something independent of it justifies it? For "its callers through it" the answer is no outside the table. Whether a method calls another is taken from the manifest in both directions: an accepted method's callees are the manifest's `callees` (round 1's F3 check), and a rejected method's callees are the ids its own reasons name (the grounding of rounds 1 and 2). In the checker all three come from one list: `closure()` reads `scans.get(id).callees()`, `closureReasons()` reads `scan.calls`, and an accepted entry's `callees` is `scan.callees()`. So one fault in that scan, or in the one writer of the reasons, changes a verdict and its justification together. The IR's `call` nodes, which section 8 ("Callees": "the `target`s of every `call` in its IR") makes the definition, are never read.

Every instance (searched: each place where the test takes a call, a callee or a line from the manifest):

- **F6a, a call that the IR does not have** (O1 of round 1). **Case `calladd`** (the set's document): the scan gives each caller of `ev` a call of `run`. `od` and `parity` are `REJECTED` with `UNKNOWN_EXTERNAL:<run>`, `ev` through `od`: a callable cycle and its caller dropped, each grounded at `run`, which none of them calls. The test passes.
- **F6b, a call that the scan misses** (O5 of round 2). **Case `callmiss`** (the set's document): the scan misses the call of `run`. `caller` stays `ACCEPTED` though `run` is refused, and its `callees` is empty, so the F3 check has nothing to read. The test passes. This is round 1's F3 again (`keepcaller`), with the fault one step earlier.
- **F6c, a reason missing.** Section 7: "Every reason the checker finds is in the entry". **Case `onereason`**: `closureReasons` stops after the first. On the goldens as they are, `kotlinc/review/M4/KRejects`, `swap(…)V` (two calls of methods outside S\*) loses one of its two reasons. The test passes, on all 2,328 documents: outside the table nothing counts the reasons against the calls.
- **F6d, the line of a reason.** Section 5: the line of the call's statement. **Case `lineplus`**: the reason of a call of an instance method has the next line. The manifests of 26 golden documents change. The test passes on all 2,328: a line is read for the table's `entry` and `mid` only, and none of those calls an instance method.
- **F6e, a marker record's closure reasons.** Section 7: "Lifted marker records include closure reasons against this final S\*, including records with their own reasons"; section 5.1's example: `R#copy$default` "carries both the marker reason and `UNKNOWN_EXTERNAL` for the call". **Case `markerclosure`**: a marker record outside S\* gets no closure reasons. On the goldens as they are, `kotlinc/kotlin/ownership/OwnKtDataCopyArray`, `copy$default` (reasons `AMBIGUOUS_PATH`, `UNKNOWN_EXTERNAL:<copy>`, `UNSUPPORTED_TYPE:Ljava/lang/Object;`) loses the middle one. The test passes on all 2,328. A marker record without a reason of its own would then read as a marker in S\* (the test's `callable`), and nothing would compare that with its calls.

Three broader faults of the same scan (a call of an instance method missed, a call without a line missed, what stands in an `else` arm, a loop or a `default` arm missed) do fail the test today, but not by an assertion of the test: the checker ends with an internal `IllegalStateException` on some document. The five cases are the faults that stay consistent.

**Why rounds 1 and 2 did not class it as a finding.** O1 called it "the old test's limit, unchanged", and O5 said a checker "must also drop the callee from that list to pass, two faults in one plant". Both were judged from the manifest's members, not from where the checker gets them: I had not read that the closure, the reasons and `callees` share `Scan.calls`, so that one replaced text does both. The brief's own measure ("whether the test caught it before or the rule says it should be caught") made O1 a finding in round 1; I recorded it as an observation, and built round 1's F3 check and round 2's `through` on the manifest's list. F6c to F6e are on reasons outside the table and the scalar branch, which the earlier rounds did not attack because they had no second source for a call; with one they are the same check.

### The repair (one patch)

`tests/fixtures/review/C2-T1x/repair/GoldenDocumentsTest.round3.patch` (`git apply` from the root; it applies to the branch at `82017c6ab`, and its result is blob `1b20df463`). The result compiles with the module's own options (`-Xlint:all -Werror`). In a scratch copy of the test sources it passes on the install's checker over all 2,328 golden documents with the same count line, and fails on each of the twenty-one plants (`ok (23 PASS)`). What it does:

- **The calls from the document's text.** `calls(…)` walks the JSON of each method (`JsonTree`, not `Ir` and not `Scan`) and takes every node with `"k": "call"`, wherever it stands, with its `target` and the line of its statement: its own `line` as a statement, the assign's as the whole `value` of an `assign` (the only two places a call stands in the 2,328 documents, and the two section 8 names).
- **A method with a callable model calls methods with a callable model only** (F6b): for every id of `callable`, an accepted entry or a marker in S\*, each call whose target is a method of the document. The older check on the manifest's `callees` stays beside it.
- **The closure reasons against the calls** (F6a, F6c, F6d, F6e): on every lifted method without a callable model, each `UNKNOWN_EXTERNAL` that names a method of the document is a call of its IR of a method without a callable model, at that line, each once; a method of `through` (rejected through its callees only) and a marker record have one for every such call. The grounding stays: a callable cycle that was dropped has true calls and true reasons, and only the least fixpoint refuses it.
- **A marker in S\*** is read by its exact entry-only reason (`UNSUPPORTED_TYPE:<marker descriptor>`, no `at`, no line), as the grounding already read it; before, by the code alone. No plant: no single replaced text makes a marker record with one other `UNSUPPORTED_TYPE` reason.
- **The class comment** says where the calls are read, and no longer says that a method of a block above the bound "has exactly one reason" of every such method (O7). The printed count line is unchanged.

A repair of another form is as good if the set is green on it: the control passes and the twenty-one plants fail.

### The sets run

- `tests/fixtures/review/C2-T1x/run.sh` as round 2 left it, on the branch (install current: no source of `frontend/own/src/main` or `frontend/ir/src/main` is newer than the install's jar): **`C2-T1x review: ok (18 PASS)`**: round 2's repair holds.
- The same set with this round's additions (`tools/plants.tsv`: five plants more; `run.sh`: `kotlinc/kotlin/ownership/OwnKtDataCopyArray` and `kotlinc/review/M4/KRejects` among the documents, twenty-three checks), on the branch: `PASS SHAPE`, `PASS control: … goldens: 114 documents, 640 methods (229 scalar accepted, 4 refused, 269 with references, 10 accepted constructors, 8 scalar rejected through a callee, 130 scalar rejected by the mutual-block bound), no manifest for 0`, sixteen `PASS plant`, `FAIL plant calladd`, `callmiss`, `onereason`, `lineplus`, `markerclosure`; **`C2-T1x review: FAILED (18 PASS, 5 FAIL)`**. About 39 CPU s (the cap is 60).
- The same in the deep tier's scratch copy (`review_scratch` of `scripts/gate.sh`): the same lines, `FAILED (18 PASS, 5 FAIL)`.
- The same with the repaired test in the place of the branch's (a scratch copy of the set whose `tests=` line points at a copy of the test sources with the patch): **`C2-T1x review: ok (23 PASS)`**; `calladd` fails at `…#od(I)I has [UNKNOWN_EXTERNAL … #run(II)I …], and its calls of methods without a callable model are …`, `callmiss` at `…#caller(II)I has a callable model and calls …#run(II)I, which has none`, `onereason` at `review.KRejectsKt#swap(…)V has no reason for a call of a method without a callable model`, `lineplus` at `…OwnKtDataCopyArrayKt#withArray(…) has […]`, `markerclosure` at `…OwnKtDataCopyArray#copy$default(…)`.
- The set's driver over all of `tests/fixtures/expected/ir`: the branch's test passes on the install's checker (`goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`, the request's line) and passes with `onereason`, `lineplus` and `markerclosure` planted; the repaired test passes with the same line and fails on each of the three. (The five plants that name methods of the set's document change no golden and pass both there.) By a comparison of the manifests, install against plant, over the 2,328 documents: `onereason` changes one, `markerclosure` one, `lineplus` 26.
- No other set reads this test; none was run. No gate: the round rejects.

### What did not break it

- **Round 2's repair, as cased:** the sixteen plants of rounds 1 and 2 fail on the branch; the patch is applied byte for byte; `31bf3e7d5..HEAD` changes the test, `STATUS.md`, this file and a note only.
- **A `FIXPOINT_BLOCK` reason passes only where something independent justifies it:** the file name, the header's ids and the catalog's cycles, for all fifteen fixtures, with references or without; on any other method, refused records too, it fails. What the reason says is held by the first function's name and the sum above the bound, and for the three scalar rings by n, R and A; a fault in the one writer of the detail shows on those rings.
- **Every check the test made before still runs on every method it ran on:** against the test at `23666a53a`, the refused, accepted, reference and constructor branches, the hash, the order of ids, `T.assertCallableAssumptions` and the JSON member order are as they were; the scalar rejected branch keeps its assertions on every method outside the table's block methods, which have the table's.
- **The bound as the test states it** (`assertBlockDetail`): 512(nR + N) + Q + 8P + 64A > 8,388,608 is section 7's sum with equality accepted. Decision "C2-T1v", item (b), states the rule (the method, then its callers by the existing rule) with the two-measure bound of its day; the five measures are section 7's, from the later decisions, and the test follows section 7.
- **The repair of this round, attacked as a builder's diff:** over the 7,355 methods with references no closure reason fails the new comparison on the install's checker; a call stands only as a statement or an assign's value in every golden; a callable cycle dropped with true calls (`lfp`, `dropmixed`) still fails by the grounding, and only by it.

### Observations

- **O1 and O5 are withdrawn as observations: they are F6a and F6b.** O2, O3 and O6 stand.
- **O7 (the test's comment; in the patch).** The class comment says a method with a function in a block above the bound "has exactly one reason". That holds for the fifteen fixtures (one block a method, no marker), and the code asserts it for the table's methods only. Section 7 gives a method of two such blocks a reason for each, and a marker record its entry-only reason beside it. The patch's comment says so, and that a fixture of either kind needs its own expectation.
- **O8 (architect; `docs/ownership.md` section 7 against `OwnChecker.fixpointBlocks`, read and not run: no fixture has the shape).** For a marker method with a function in a block above the bound, the sentence "Lifted marker records include closure reasons against this final S\*, including records with their own reasons" reads as: `FIXPOINT_BLOCK`, the entry-only reason, and `UNKNOWN_EXTERNAL` for its calls of the block's other members. The code adds the block's reason or the closure reasons, not both (`if (oversized.containsKey(…)) … else …`), so such a record has no closure reason. A Kotlin ring through `$default` methods is the shape. The test refuses it today as an unexpected `FIXPOINT_BLOCK`, and the patch's comparison follows the text; the text or the code needs one clause, and the fixture its expectation.
- **O9.** The test still takes "has a reason of its own" on a method with references from the manifest (a ground of the grounding): sections 3 to 6 are not this test's, and no second source exists here.

### Three rounds

This is the task's third round, and `ops/finish` stops here for the person (RUNBOOK §6). For that decision: the three rounds' repairs are the reviewer's patches, and the builder applied the first two byte for byte; no finding is in dispute. What is open is one patch. With it applied (blob `1b20df463`), the checks are: `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` with the same count line, and `tests/fixtures/review/C2-T1x/run.sh` at `ok (23 PASS)`. Without it, the branch's test is stronger than `main`'s on every point of rounds 1 and 2 and has the five cases above open; the set as filed fails on it (`FAILED (18 PASS, 5 FAIL)`), so the gate does too.

## Response to round 3 (builder)

Applied the reviewer’s patch as filed in `764206b4e` (`207021c19..764206b4e`, test blob `1b20df463`). The test now reads call targets and statement lines directly from the golden IR. The existing manifest and callable-cycle checks still run. The repair follows `docs/ownership.md` sections 5, 5.1, 7 and 8 and `docs/ir-spec.md` sections 3.3 and 3.5. See `docs/notes/c2-t1x-round3.md` for the call and reason rules.

| Finding | Repair in `764206b4e` | Reviewer set result |
|---|---|---|
| F6a | Every closure reason naming a program method must match an IR call to a method outside the callable set. | `PASS plant calladd` |
| F6b | Every program target called by an accepted method or a callable marker must itself be callable. | `PASS plant callmiss` |
| F6c | For a method rejected through its callees, compare the complete set of closure reasons with the IR calls. | `PASS plant onereason` |
| F6d | Compare the reason’s optional line with the line of the call statement or the assignment that holds the call. | `PASS plant lineplus` |
| F6e | Require the full closure reason set on rejected markers, including markers with own reasons. A callable marker’s entry has exactly its entry-only reason. | `PASS plant markerclosure` |

- `bash tests/fixtures/review/C2-T1x/run.sh .` exited 0. The shape and control passed and all 21 plants failed the test. `C2-T1x review: ok (23 PASS)`.
- `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` exited 0, with one test and zero failures or errors. `goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`.
- `make t0` exited 0. `total ok wall=29.7 budget=60 limit=180.0 C=37.8 f=1.00 judged=37.8 Q=4/1 S=240.0`. The repair commit’s normal hook also passed with `total ok wall=15.6 budget=60 limit=180.0 C=19.7 f=1.81 judged=10.9 Q=4/1 S=240.0`.
- `make gate` exited 2 on lane S2. Owner of `tests/fixtures/review/M8-T7-r5` is the reviewer. The set reported `M8-T7-r5: 0 failure(s)`, and the gate reported `OVER CAP: review fixtures: M8-T7-r5 used 125.6 CPU seconds (user + sys of its own processes), the factor read while it ran was 1.97, so 63.7, the container was throttled 539/216ms (periods/ms) while it ran; the cap is 60.0`.
- The same gate recorded `gradle build cancelled`, with the diagnostic `reason: under 1 CPU second in 120 seconds` and the task outcome `:frontend:cli:test FAILED`. The diagnostic identifies no individual test failure. Owner for the CLI test is the builder. The gate also marked `review fixtures: C2-T1s` and `diff --profile quick, fixtures + generated` cancelled. The gate total was `total FAILED wall=731.3 budget=600 limit=1800.0 C=2860.2 f=1.00 judged=2860.2 Q=4/1 S=2400.0 (wall over the budget)`. The one-minute host load was 3.36 at launch and 12.57 at exit. The raw log is `build/C2-T1x-round3/gate.log` (377,559 bytes, SHA-256 `446b53c0aa6658460c60b33e6c09deac031b69aaa8803a7045a31952abda83e5`).

The reviewer owns the over-cap set and the builder owns triage of the cancelled Gradle build. The session stops at those gate results. The operator starts Round 4 only on the person’s answer.

## Round 4 (reviewer, 2026-11-28): rejected, findings F7 to F10

Read: the request and the builder's table of repairs (nothing else of the builder's); `docs/ownership.md` sections 5.1 (a marker method's entry), 7 (`UNKNOWN_EXTERNAL`, `FIXPOINT_BLOCK`, "Mutual-block bound", the detail's spelling) and 8 (the paragraph "S is the set …" and the one after it); `docs/ir-spec.md` on the control characters of a detail; decision "C2-T1v", item (b); the test as it now is, whole; and, to build plants, `OwnChecker.java` from the making of S to the end of `fixpointBlocks`, `Reasons.java`, the validator's V-CALL-2 and the emitter's lines that read `Checked.callable()`.

**The repair of round 3 is applied as filed.** `frontend/own/src/test/java/achates/own/GoldenDocumentsTest.java` at `a2ce3cde4` is blob `1b20df463`, the result that `repair/GoldenDocumentsTest.round3.patch` names; `9ca262f75..HEAD` changes in the test nothing but that patch, and nothing in the checker or the goldens. Round 3's set is green on it (`ok (23 PASS)`), and the test passes over all 2,328 golden documents with the request's count line. F6a to F6e are resolved as cased.

**The property** (round 3's, with the three sentences of section 8 that give a lifted method outside S\* its reasons): a method with a function in a block above the bound has `FIXPOINT_BLOCK`; an ordinary method of S that is not in S\* "has exactly `UNKNOWN_EXTERNAL:<callee id>` at the `line` of each call whose lifted callee is outside S\*"; "an ordinary method outside S has exactly its own reasons: the closure adds none to it"; a marker method outside S\* "has its own reasons, if any, that `UNKNOWN_EXTERNAL` at each such call, and the entry-only marker reason", and a marker in S\* has a callable model and a `REJECTED` entry with that reason alone (5.1). S\* is the last one, computed again without the block's methods.

The round rejects on four findings, built as seven plants. Each plant is one replaced text in the checker, and each passes the test as it now is; five of them change the checker's output on golden documents as they are, two need the set's document. **F7, F8 and F9 are holes in round 3's repair, which is my patch, applied word for word; F10 is on code that no round changed.** Why each was missed is said with it.

### F7. An ordinary method with a reason of its own passes with closure reasons beside it

Section 8: "An ordinary method outside S has exactly its own reasons: the closure adds none to it", and the sentence that follows it says which callers the reason is given to wherever another section says "its callers". Round 3's comparison holds, on such a method, only that each `UNKNOWN_EXTERNAL` is a call (`owed.containsAll(named)`); the equality is asked of a method rejected through its callees only and of a marker record.

- **F7a, the first S\*. Case `ownclosure`**: an ordinary method outside S gets the closure's reasons too. On the goldens as they are the manifests of 21 documents change (`ecj/java/ownership/OwnDispatchCha`: `run(I)I` gains `UNKNOWN_EXTERNAL:ownership.Sub#<init>(I)V` beside its `UNSUPPORTED_TYPE`), and the test passes on all 2,328. On the set's document `back2` gains `UNKNOWN_EXTERNAL` for its call of `back`.
- **F7b, the second S\*, the decision's own rule. Case `ownclosure2`**: in `fixpointBlocks` the entries that are kept as they are become the refused records only. On the set's document `back` (it calls `run` and returns its array parameter: `ALIAS_RETURN`, rule `params-borrowed`) gains `UNKNOWN_EXTERNAL:<run>`: a method that is no caller "through it" by section 8 is given the block's reason. The test passes. No golden has the shape (no manifest of the 2,328 changes): the fifteen `Past` fixtures have no method with a reason of its own that calls into the block.

**Why it was missed:** the patch of round 3 was written to its five plants (a reason too few, a reason for a call that is not there). I attacked it for a callable cycle and over the methods with references, and did not hold it against the middle sentence of section 8's paragraph, which is the only one that says "none".

### F8. An `UNKNOWN_EXTERNAL` that names no method of the document is read as a reason of the method's own

Round 3's comparison takes only the reasons whose detail is a method of the document (`why.detail().filter(byId::containsKey)`), and the grounding calls a lifted method "rejected through its callees" only when every one of its reasons is such a reason. So a lifted method with an `UNKNOWN_EXTERNAL` naming anything else is a method "rejected for a reason of its own": nothing compares that reason with a call, and the method grounds its callers. On a lifted method no such reason is right. The lifter's `UNKNOWN_EXTERNAL` is on refused records; a call of a valid document has a lifted method of it or an admitted JDK row as its target (V-CALL-2; every row of `JdkModels` is admitted); and a JDK row is in S\* (section 8: "each JDK call links to an admitted row"). The scalar methods are held (the older assertion that the named method is rejected in the document), and the table's `entry` and `mid`; a method with references outside the table is not.

- **F8a, a name of no method. Case `nomethod`** (the set's document): `sum`, a caller of `run` with an array parameter, has `UNKNOWN_EXTERNAL` at the line of its call, naming `…#walk(II)I`, which the document does not have. The test passes. The same on the goldens as they are, run and not filed (`wrongname`: the reason of a constructor's call names `#init(`; `kotlinc/kotlin/ownership/OwnKtInner`, `viaInner(I)I`, one manifest changes, the test passes on all 2,328).
- **F8b, a verdict through a JDK row. Case `jdkout`**: `System.arraycopy` is left out of the closure's terminals. Every caller of it is `REJECTED` with `UNKNOWN_EXTERNAL` naming the JDK method, and their callers through them: 44 golden manifests change, `ACCEPTED` to `REJECTED` (`ecj/java/ownership/OwnArraycopyRowsMayOverlap`, `rowsConst`; `OwnExternalArraycopyAlias`, `callDisjoint`), and the test passes on all 2,328. This is round 2's F4 again (the grounding starts from entries that have no reason of their own), through the filter.

**Why it was missed:** I wrote the filter so that the two golden methods whose callee's id holds U+0085 (`spec/UnsupNelDetail`, `viaRejected`: the detail has U+FFFD, section 7) would not fail, and did not ask what else it lets through. The repair spells the id as the detail does and takes every `UNKNOWN_EXTERNAL`.

### F9. A marker method's entry is read, not held

Section 5.1: a marker method's "own manifest entry nevertheless is `REJECTED`, with the entry-only reason"; section 8: "The accepted entries are exactly the ordinary (unmarked) methods of S\*", and a marker method outside S\* has "its own reasons, if any, that `UNKNOWN_EXTERNAL` at each such call, and the entry-only marker reason"; section 7: "It is added only for a lifted marker record, beside independent own or closure reasons". Since round 2 the test reads a marker in S\* by that reason alone, and since round 3 it removes the reason before it looks at the rest. It never asks that the reason is there, or that the entry is `REJECTED`.

- **F9a. Case `markernoentry`**: a marker record outside S\* has no entry-only reason. Three golden manifests change (`kotlinc/kotlin/ownership/OwnKtDataCopyArray`, `copy$default`; `kotlinc/kotlin/spec/KtDataClass` and `kotlinc/kotlin/tricky/KtDataCopy`, `Seg#copy$default`), and the test passes on all 2,328.
- **F9b. Case `markeraccepted`**: a marker method in S\* has an `ACCEPTED` entry. Five golden manifests change (`kotlinc/kotlin/spec/KtDataClass`, `Cell#copy$default`; `kotlinc/kotlin/spec/TvKtDefault`, `offset$default`), and the test passes on all 2,328: an accepted method counts as callable whatever it is.
- **F9c, the second S\* (run once, not in the set).** In `fixpointBlocks` the line that carries the first entry's reasons over is removed, so a marker method that leaves at the second S\* loses its entry-only reason. No golden has a marker method in a document with a block above the bound. On a Kotlin document made for this round (the fixture `MutualBoundLocalsChgPast.kt` with `fun viaDef(n: Int, a: Int = 1): Int = run(n, a)`, `fun useDef(n: Int): Int = viaDef(n)` and `fun amb(a: IntArray, b: IntArray = a, n: Int = 0): Int { return a[0] + b[0] + run(n, n) }`, compiled with the install's kotlinc and extracted with its six methods as entries) the install's checker gives section 7's verdicts (`viaDef$default`: `UNKNOWN_EXTERNAL:<viaDef>` and the entry-only reason; `amb$default`: `AMBIGUOUS_PATH`, `UNKNOWN_EXTERNAL:<amb>` and the entry-only reason; `useDef`: `UNKNOWN_EXTERNAL:<viaDef$default>`), the branch's test passes with the plant, and the repaired test fails on it. It is not in the set: the same assertion as F9a's holds it, and kotlinc would add about 8 CPU s to a set with a cap of 60.

**Why it was missed:** round 3's F6e looked at the closure reasons of a marker record, and its note "no single replaced text makes a marker record with one other `UNSUPPORTED_TYPE` reason" looked at one way of the entry being wrong. I did not plant the reason's absence or the entry's status.

### F10. The second S\* is read from the manifest only; the checker's callable map is not compared

`fixpointBlocks` returns, beside the entries, the callable map and the resolutions, each cut to the second S\* by its own line. The test reads the callable map for an accepted entry's `assumes` only (`T.assertCallableAssumptions`, older than this task). The map is what makes a marker method's function: the emitter writes one for a marker method exactly when the map has it (`LeanEmitter`: `helper = l.marker().isPresent() ? checked.callable().get(l.id()) : null`, and a rejected entry is not emitted only when `helper == null`), and `TvEmitter` and the checker's own block count read the same map.

- **Case `keepcallable`**: the line that cuts the callable map is removed. Every method that left at the second S\*, the block's and their callers, keeps its callable model. The manifests are the same; the checker's result differs on 45 golden documents (`ecj/java/ownership/MutualBoundBetweenPast`: the map has `entry` and the ring's methods, where it should be empty), and the test passes on all 2,328. On the Kotlin document of F9c the same plant ends in a `NullPointerException` inside the checker (the map has a method whose resolution was cut), not in an assertion of the test; on the goldens the map is wrong and nothing looks.

**Why it was missed, on code unchanged since before round 1:** rounds 1 to 3 planted on the manifest's entries. I read `fixpointBlocks` for the entries it makes and not for what else it returns, nor for who reads it; the decision's "rejected … and its callers through it" is, for a marker method, decided by this map and not by its entry, which is `REJECTED` either way.

### The repair (one patch, for the four)

`tests/fixtures/review/C2-T1x/repair/GoldenDocumentsTest.round4.patch` (`git apply` from the root; it applies to the branch at `a2ce3cde4`, blob `1b20df463`, and its result is blob `46090636b`). The result compiles with the module's own options (`-Xlint:all -Werror`). In a scratch copy of the test sources it passes on the install's checker over all 2,328 golden documents with the same count line, and fails on each of the twenty-eight plants (`ok (30 PASS)`). It adds; it removes no assertion. What it does:

- **F7:** on a lifted method without a callable model that is neither rejected through its callees only nor a marker record, no `UNKNOWN_EXTERNAL` at all (`assertEquals(List.of(), named)`).
- **F8:** `named` is every `UNKNOWN_EXTERNAL` of the lifted method, whatever it names; a call's reason has the callee's id as a detail spells it (`spelled`: U+FFFD for U+0000 to U+001F and U+007F to U+009F). A method is rejected through its callees only when its reasons, a marker's entry-only reason aside, are all `UNKNOWN_EXTERNAL`, and the grounding follows the calls of its IR of methods without a callable model, not the names in its reasons.
- **F9:** every lifted marker method's entry is `REJECTED` and has the entry-only reason exactly once; it is callable when that is its one reason.
- **F10:** the keys of `c.callable()` and of `c.resolutions()` equal the test's callable set, on every document.
- The class comment says each of these.

A repair of another form is as good if the set is green on it: the control passes and the twenty-eight plants fail.

### The sets run

- `tests/fixtures/review/C2-T1x/run.sh` as round 3 left it, on the branch (install current: no source of `frontend/own/src/main` or `frontend/ir/src/main` is newer than the install's jar): **`C2-T1x review: ok (23 PASS)`**: round 3's repair holds.
- The same set with this round's additions (`tools/shape.py`: `sum`, `back`, `back2`; `tools/plants.tsv`: seven plants more; `tools/Plants.java`: the jars that no plant replaces are loaded once; `run.sh`: thirty checks), on the branch: `PASS SHAPE: run REJECTED (FIXPOINT_BLOCK), caller and sum REJECTED (UNKNOWN_EXTERNAL: run), back and back2 REJECTED (ALIAS_RETURN alone), ev, od, parity, evr and odr ACCEPTED on the install's checker`, `PASS control: … goldens: 114 documents, 643 methods (229 scalar accepted, 4 refused, 272 with references, 10 accepted constructors, 8 scalar rejected through a callee, 130 scalar rejected by the mutual-block bound), no manifest for 0`, twenty-one `PASS plant`, `FAIL plant ownclosure`, `ownclosure2`, `nomethod`, `jdkout`, `markernoentry`, `markeraccepted`, `keepcallable`; **`C2-T1x review: FAILED (23 PASS, 7 FAIL)`**.
- The same with the repaired test in the place of the branch's (a scratch copy of the set whose `tests=` line points at a copy of the test sources with the patch): **`C2-T1x review: ok (30 PASS)`**, about 42 CPU s (the cap is 60). `ownclosure` fails at `…#back2([II)[I has a reason of its own, and the closure adds none to it`, `ownclosure2` at `…#back([II)[I` with the same words, `nomethod` at `…#sum([II)I has [UNKNOWN_EXTERNAL … #walk(II)I …], and its calls of methods without a callable model are …`, `jdkout` at `…OwnArraycopyRowsMayOverlap#twoParams([I[II)V is rejected through [], and none of them leads to a method rejected for a reason of its own`, `markernoentry` at `…OwnKtDataCopyArray#copy$default(…) is a marker method, and its entry-only reason is not once in …`, `markeraccepted` at `tricky.Box#<init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V is a marker method, and its entry is not REJECTED`, `keepcallable` at `…MutualBoundBetweenPast.ir.json: the checker's callable map against the methods with a callable model`.
- The set's driver over all of `tests/fixtures/expected/ir`: the branch's test passes on the install's checker (`goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`, the request's line) and passes with `ownclosure`, `jdkout`, `markernoentry`, `markeraccepted`, `keepcallable` and `wrongname` planted; the repaired test passes with the same line and fails on each of the six. By a comparison of the checker's results, install against plant, over the 2,328 documents: `ownclosure` changes 21 manifests, `jdkout` 44, `markernoentry` 3, `markeraccepted` 5, `wrongname` 1, `keepcallable` no manifest and 45 callable maps; `ownclosure2` and `nomethod` change none (the set's document is their case).
- The Kotlin document of F9c, beside the 434 other golden documents of `javac/java/ownership` and `kotlinc/kotlin/ownership`: both tests pass on the install's checker; the branch's test passes with F9c's plant and the repaired test fails on it.
- No other set reads this test; none was run. No gate: the round rejects. The set was not run again in the deep tier's scratch copy: it reads the same kinds of path as in round 3, where it was.
- `make t0` before the commit stopped once at its 180 s limit in the Gradle step, with no test failure (a cold Gradle build; host load 4.5). t0's own Gradle test and install command in the foreground: exit 0 after 316 s. Then `make t0`: `total ok wall=19.5 budget=60 limit=180.0 C=23.7 f=1.74 judged=13.6 Q=4/1 S=240.0`.

### What did not break it

- **Round 3's repair, as cased:** the twenty-one plants of rounds 1 to 3 fail on the branch; the patch is applied byte for byte.
- **A `FIXPOINT_BLOCK` reason passes only where something independent justifies it,** and **every check the test made before still runs on every method it ran on:** as round 3 found; the table, the bound's sum and the older branches are unchanged since, and this round's patch only adds.
- **The second S\* otherwise:** closure reasons against the first S\* (`closureold`) fail the branch's test at the table's `entry`; a marker record with reasons of its own that keeps the first S\*'s closure reasons (`markerfirst`, on the Kotlin document) fails it by round 3's equality. The second pass's line that adds the own reasons again is an equal program (they are in the first entry).
- **The repair of this round, attacked as a builder's diff:** on the repaired test, a closure that does not propagate, a reason for every call, closure reasons against S in place of S\* (an ordinary method's, a marker record's), a marker in S\* without a resolution, and resolutions not cut to the second S\* each fail (run over the 2,328 documents, not filed). No ordinary golden method has a reason of its own and an `UNKNOWN_EXTERNAL` together (926 with reasons of their own, 53 of them with a call of a method without a callable model). The two golden methods with a sanitized detail are now compared with their calls. A marker record whose own reason is the entry-only reason itself (another parameter of the marker's type, an open class) would read as a marker in S\*; for a `$default` method the function it calls has the same parameter and is outside S, so the record has a closure reason too and does not read so.

### Observations

- **O9 stands** (a method's own reasons are taken from the manifest: sections 3 to 6 are not this test's). A detail of such a reason with a wrong spelling passes both tests (run: U+FFFD for every character above U+007E changes `UNSUPPORTED_TYPE:Lspec/Café;` in two goldens).
- **O10 (not a verdict; not in the patch).** An accepted entry's `callees` member is not compared with the calls of the IR: with the list cut to its first id, 145 golden manifests change and both tests pass. Section 8's "Callees" defines the member; the test holds the verdicts from the calls and reads the member only for "callable callees". The manifest goldens hold it.
- **O12 (test writer, architect; with O8).** No golden has a marker method in a document with a block above the bound, so two sentences of section 7's paragraph ("Lifted marker records include closure reasons against this final S\*, including records with their own reasons") run on no fixture; the checker's code for them is three clauses of `fixpointBlocks`. The three Kotlin lines of F9c are the cheapest shape; the file needs its expectation in the test's table.
- **The gate's two stops in the builder's record of round 3** (`M8-T7-r5` over its cap at a factor of 1.97; the Gradle build cancelled in `:frontend:cli:test`) are not this round's: the brief limits this session to this file and this set. Neither is in a path this task changed.

### Four rounds

This is the round the person allowed after the third, and it rejects. For the decision: no finding is in dispute, and what is open is one patch. With it applied (blob `46090636b`), the checks are `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` with the same count line, and `tests/fixtures/review/C2-T1x/run.sh` at `ok (30 PASS)`. Without it the branch's test is stronger than `main`'s on every point of rounds 1 to 3 and has the seven cases above open; the set as filed fails on it (`FAILED (23 PASS, 7 FAIL)`), so the gate does too.

Of the ten findings, five (F4, F6, F7, F8, F9) were holes in a repair that I filed and the builder applied word for word. What is different in this round: beside the plants aimed at the repair, I replaced, one at a time, the closure's terminals, each branch that writes a lifted method's entry after the first S\*, the condition and the four lines of the second pass that choose and fill an entry, and the two lines that cut its maps, and ran each against the repaired test over all 2,328 documents (the cases named above). Each one that still passes is an equal program, a fault in a method's own reasons (O9) or the `callees` member (O10). A shape that no golden holds (O8, O12) is run on no document by the module's test, whatever the test says.

## Response to round 4 (builder)

Applied `tests/fixtures/review/C2-T1x/repair/GoldenDocumentsTest.round4.patch` byte for byte in `2154a33a3`. The test is blob `46090636b`. Review diff `2987ee552..2154a33a3`. The implemented rules are in `docs/ownership.md` §§5.1, 7 and 8, `docs/ir-spec.md` §§2.2, 7 and 10 (V-CALL-2), and decision `C2-T1v` item 2.

- **F7a and F7b** (`2154a33a3`). Require an empty list of closure reasons on an ordinary lifted method with an independent rejection reason. The assertion covers both the first S* and the recomputation after the mutual-block refusal.
- **F8a and F8b** (`2154a33a3`). Account for every `UNKNOWN_EXTERNAL` on a lifted method. Read the closure edges from IR calls and compare each reason with the owed callee detail and call line. The expected detail replaces each control character with U+FFFD. A missing callee ID or an admitted JDK target cannot supply a closure reason or ground a rejection.
- **F9a, F9b and F9c** (`2154a33a3`). Require every lifted marker entry to be `REJECTED` and to contain exactly one entry-only marker reason. That reason alone identifies a callable marker. The assertion checks the final entry, including entries rebuilt after the second S*. Round 4 records the separate Kotlin plant for F9c on this same patch.
- **F10** (`2154a33a3`). Require both the callable map and the resolution map to have exactly the keys of final S* on every document.

### Checks on lane T (cores 0, 2, 4, 6)

- `bash tests/fixtures/review/C2-T1x/run.sh .` exited 0. The shape and control passed and all 28 plants failed the golden test. `C2-T1x review: ok (30 PASS)`.
- `./gradlew -q -Pachates.t0=true :frontend:own:test --tests achates.own.GoldenDocumentsTest` exited 0. One test, zero failures and errors.
  `goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`.
- `make t0` exited 0. `total ok wall=24.3 budget=60 limit=180.0 C=29.4 f=1.00 judged=29.4 Q=4/1 S=240.0`.
- The repair commit's normal hook passed. `total ok wall=17.2 budget=60 limit=180.0 C=20.2 f=1.00 judged=20.2 Q=4/1 S=240.0`.
- `setsid -w make gate </dev/null >build/gate-4.log 2>&1` ran once and returned `rc=2`. All 228 check rows were ok, including 133 memoized rows. No review set exceeded its cap and no step ended at the limit. The only failing line is the tier's budget verdict below. The run counts under `CLAUDE.md`. The sampled one-minute host load ranged from 1.04 to 11.82.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
gradle build                                 ok                591.1   1796.2      3.4
review fixtures: C2-T1x                      ok                 38.7   1448.2     24.7     1.08     22.7      122/61ms
review fixtures: M8-T7-r5                    ok                104.3   1572.0     56.2     1.08     51.7      160/51ms
build of generated code                      ok                 88.2   1572.0     92.8
diff --profile quick, fixtures + generated   ok                 61.1   1483.7    107.5
evidence --all                               ok                 41.7   1402.1     86.6
gradle child-JVM tests, alone (solo)         ok                 90.4   1100.8      0.9
total FAILED, over budget wall=812.8 budget=600 limit=1800.0 C=2853.9 f=1.00 judged=2853.9 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```

The full table is in `build/gate-4.table` (23,360 bytes, SHA-256 `5466fb093dc1aabdff1ad8b770d68c5398b929dc8819c101e87279e16eb763ba`). The raw `build/gate-4.log` is 3,811,852 bytes, SHA-256 `d736d41b26fb681a53fd8c35d7d6254a8c24f995faba1c9220ccf0f2f3c6eb18`.

Round 5 is ready for the reviewer.

## Round 5 (reviewer, 2026-11-28): approved, no finding

Read: the request and the builder's table of repairs for round 4 (nothing else of the builder's); `docs/ownership.md` sections 5.1, 7 ("Mutual-block bound", the marker's entry-only reason, the detail's spelling) and 8 ("Marker entries", "Callees", the paragraph "S is the set …" and the one after it); `docs/ir-spec.md` on V-CALL-2 and V-RSN-1; decision "C2-T1v", item (b); the test as it now is, whole; and, to build plants, `OwnChecker.java` from the making of S to `closureReasons`, `FixpointCheck.java` and `Scan.java`.

**The repair of round 4 is applied as filed.** `frontend/own/src/test/java/achates/own/GoldenDocumentsTest.java` at `f157b9e0d` is blob `46090636b`, the result that `repair/GoldenDocumentsTest.round4.patch` names. `2987ee552..HEAD` changes in the test nothing but that patch, and nothing in the checker, the goldens or `docs/promise/`. Round 4's set is green on it (`ok (30 PASS)`), so F7 to F10 are resolved as cased, and the test passes over all 2,328 golden documents with the request's count line.

**The property** is round 4's: a method with a function in a block above the bound has `FIXPOINT_BLOCK`, on the methods the fixtures' headers give it to and on no other; S\* is the last one, and each lifted method outside it has the reasons section 8 gives its kind (exactly the calls of methods outside S\* for an ordinary method of S and for a marker record, none for an ordinary method with a reason of its own); a marker method's entry is `REJECTED` with its entry-only reason once; the checker's callable map and resolutions are the methods of the last S\*.

**No finding.** The round looked for a hole in the repair, which is my patch again, in two ways.

**1. Each sentence of the texts against an assertion of the test** (what round 4 says I had not done before filing). Section 8's paragraph: "largest subset" and "A cycle is callable" are the grounding (a method rejected through its callees only reaches, by the calls of its IR, a method with a reason of its own); "every lifted callee of each member is in S\*" is "a method with a callable model calls methods with a callable model only"; "exactly its own reasons: the closure adds none" is the empty list; "exactly `UNKNOWN_EXTERNAL:<callee id>` at the `line` of each call" and the marker's sentence are the equality with the calls of the document's text, spelled as a detail is; "the checker sets no `at`" is in the reason the test builds. Section 5.1 and "Marker entries": the entry is `REJECTED`, the reason is there once, and it alone means a callable model. Section 7: `FIXPOINT_BLOCK` on the table's methods only, one reason, no line, the first function, counts above the bound; "S\* is computed again without it, and callers leave by `UNKNOWN_EXTERNAL`" is the same grounding and equality, with `FIXPOINT_BLOCK` as a reason of the method's own. Every comparison that has a condition (`byId.containsKey`, the marker's `size() == 1`, "all `UNKNOWN_EXTERNAL`") was read for what stands on its other side: a JDK row or a name of no method fails `owed.containsAll(named)`; a marker read as callable that the checker dropped, or the reverse, fails the comparison with the callable map; a rejected method with no reason is "dropped for nothing".

**2. A sweep of the code under test.** One replaced text a line (a statement deleted; a condition negated; `&&` for `||` and back; a `!` removed; an `else` removed; S, the first S\* and the second S\* exchanged; in the bound, `<` for `<=`, the measures and constants exchanged), one JVM a mutant, the branch's test over the set's 114 documents with two shapes more (below), and, for a mutant the test passes, a comparison of what the checker returns (manifest bytes, callable keys, resolutions keys) over all 2,328 golden documents and then the test over all of them when one differs. 422 mutants:

| Source | Mutants | Do not compile | Fail the test | Do not end | Pass, equal on every document | Pass and differ |
|---|---|---|---|---|---|---|
| `OwnChecker.java`, lines 160 to 336 (S, both S\*, the entries, `closure`, `closureReasons`) | 226 | 90 | 105 | 3 | 18 | 10 |
| `FixpointCheck.java`, lines 20 to 107 (the bound, the methods whose blocks are counted) | 71 | 17 | 34 | 0 | 20 | 0 |
| `Scan.java`, whole | 125 | 71 | 19 | 0 | 10 | 25 |

- **The 35 that pass and differ** change nothing this test is for. 31 change members of an accepted entry and no verdict: the word `extracted_constants` (`OwnChecker` line 192, 1,845 documents), `externals` (lines 313 to 321, 13 documents), and what `Scan` gathers for `hazards` and `assumes` (23 mutants). Four change a method's own judgement: `OBJECT_METHOD`'s signature test (lines 273 and 274, 3 documents) and the static reads of `Scan` (lines 106 and 173: `OwnStaticTablePassedToReader`, three documents). These are O9 and O10, as before.
- **The 48 that are equal on every document** were read one by one. Most are equal programs (a constant for an equal constant, a guard against a negative count, a set for an equal set, own reasons that the first entry already holds), and the ten of `Scan` gather hazards, allocation sites and class names, not calls. The ones of the rule that are not equal programs are shapes that no document of the sweep has, and each is an observation below: O13 (`OwnChecker` lines 216 and 239), O14 (`FixpointCheck` lines 84 and 89), O15 (line 56), O16 (`OwnChecker` line 297). Two mutants of line 244 fail the test on `both` alone, which is O13 too. One mutant (line 214) empties the class kinds of the checker's result, which the comparison did not read and this test does not either.
- On no mutant does the test pass a wrong `FIXPOINT_BLOCK`, a wrong closure reason or a wrong callable map on a document that has the shape.

**What the set gained** (pins, not findings: each plant fails the test as the branch has it):

- `tools/shape.py`: `both([II)I` calls `back`, which is outside S, and `run`: a method of S that is outside S\* before the bound is read. `low([I)I` calls the JDK row `Math.min`: accepted beside a refused block.
- `tools/plants.tsv`: `firstkept` (at the second S\* a method of S outside the first S\* keeps its first entry: `both` has no reason for its call of `run`), `secondjdk` (the second S\* is computed without the JDK rows: `low` is `REJECTED` with `UNKNOWN_EXTERNAL` naming `Math.min`; round 4's F8b at the second S\*), `keepresolutions` (round 4's F10 for the resolutions, which had no plant).
- Without `both` and `low`, `firstkept` and `secondjdk` pass the test over the set's documents and over all 2,328 goldens: the assertions are there, the shapes were not. `run.sh`'s SHAPE check holds the install's checker to the texts' verdicts on both methods at every gate.

### The sets run

- `tests/fixtures/review/C2-T1x/run.sh` as round 4 left it, on the branch (install current: no source of `frontend/own/src/main` or `frontend/ir/src/main` is newer than the install's jars): **`C2-T1x review: ok (30 PASS)`**.
- The same set with this round's additions, on the branch: `PASS SHAPE: run REJECTED (FIXPOINT_BLOCK), caller and sum REJECTED (UNKNOWN_EXTERNAL: run), back and back2 REJECTED (ALIAS_RETURN alone), both REJECTED (UNKNOWN_EXTERNAL: back, run), ev, od, parity, evr, odr and low ACCEPTED on the install's checker`, `PASS control: … goldens: 114 documents, 645 methods (229 scalar accepted, 4 refused, 274 with references, 10 accepted constructors, 8 scalar rejected through a callee, 130 scalar rejected by the mutual-block bound), no manifest for 0`, thirty-one `PASS plant`; **`C2-T1x review: ok (33 PASS)`**, 42 CPU s (the cap is 60). `firstkept` fails at `…#both([II)I has no reason for a call of a method without a callable model`, `secondjdk` at `…#low([I)I is rejected through [], and none of them leads to a method rejected for a reason of its own`, `keepresolutions` at `…MutualBoundBetweenPast.ir.json: the checker's resolutions against the methods with a callable model`.
- The branch's test on the install's checker over all of `tests/fixtures/expected/ir` (the sweep's driver): `goldens: 2328 documents, 16179 methods (6841 scalar accepted, 1777 refused, 7355 with references, 616 accepted constructors, 11 scalar rejected through a callee, 195 scalar rejected by the mutual-block bound), no manifest for 0`, the request's line.
- The sweep's documents: the set's, with `both`, and in the place of kotlinc's `MutualBoundLocalsChgPast` round 4's Kotlin document with two lines more (`fun deep(a: IntArray, n: Int = run(1, 1)): IntArray { a[0] = n; return a }`, `fun useDeep(a: IntArray): Int { deep(a); return 0 }`: `deep$default` is a marker record of S that is outside S\* before the bound is read and calls `run` in its default). The install's checker gives section 7's verdicts on it (`deep$default`: `UNKNOWN_EXTERNAL` for `deep` and for `run`, and the entry-only reason; `useDeep`: `UNKNOWN_EXTERNAL:<deep$default>`), and the test passes on them: `goldens: 114 documents, 652 methods (…)`. It stays out of the set for round 4's reason (kotlinc's cost under a cap of 60 CPU s).
- The sweep of `FixpointCheck.java` was run twice. Its first run wrote into the directories of the first sweep's mutants and loaded their classes with its own, so it is not counted; the table has the second run, in directories of its own.
- `make t0` before the commit stopped once at its 180 s limit in the Gradle step, with no test failure (`gradle test (excluding deep, gate) OVER LIMIT 174.2`; a cold Gradle build, host load 1.7). t0's own Gradle test and install command in the foreground: exit 0 after 314 s. Then `make t0`: `total ok wall=33.2 budget=60 limit=180.0 C=38.8 f=1.74 judged=22.2 Q=4/1 S=240.0`, and the set again on the install it wrote: `C2-T1x review: ok (33 PASS)`.
- No `make gate` by this round. The builder's gate after round 4's repair counts by `CLAUDE.md` (every step ok, no set over its cap, nothing ended by the limit, over the budget only), and since it the branch changed only in this set and this file; the set alone is green at 42 CPU s of its 60. The merge gate runs it. No other set reads this test.

### What did not break it

- **A `FIXPOINT_BLOCK` reason passes only where something independent justifies it:** the table of the fifteen fixtures, from their headers and the catalog, unchanged since round 2. Every mutant of the bound and of the choice of blocks that changes a verdict on a golden fails at the table or at "unexpected `FIXPOINT_BLOCK`".
- **Every check the test made before still runs on every method it ran on.** Round 4's patch removes no assertion. It replaces three texts by stricter ones: a marker method's callable model (the same test, with the entry and the reason now asserted), "rejected through its callees only" (every `UNKNOWN_EXTERNAL`, whatever it names), and the grounding's edges (the calls of the IR in place of the names in the reasons; the two are equal on such a method by the equality asserted on it).
- **The test states the rule as the texts do.** One sentence of the class comment, "a marker record has its entry-only reason and its closure reasons beside it", is section 7's own and is O8's open question for a marker method inside a block above the bound; no fixture has one, and the comment says such a fixture needs its own expectation.
- **No false failure on the new shapes:** the test passes on the install's checker with `both`, `low`, the five marker lines of the Kotlin document, and a method outside S\* whose loop block is above the bound (the fixture's `run` with a call of a method that returns its parameter: `UNKNOWN_EXTERNAL` alone, no `FIXPOINT_BLOCK`, as "the functions of S\*" says).

### Observations

- **O9 and O10 stand,** and O10 is wider than `callees`. Of an accepted entry the test holds the verdict, "callable callees" and the words of the callable map on every method, a scalar method's `reads`, `writes`, `returns` and six kinds of word, and a constructor's receiver. It does not hold `externals`, `hazards`, `extracted_constants` or the content of `callees` on any method. The manifest goldens hold them.
- **O8 and O12 stand** (a marker method in a document with a block above the bound: no golden). `deep` and `useDeep` above are two lines more for that fixture.
- **O13 (test writer).** No golden has a method of S that is outside S\* for another callee and calls into a block above the bound, nor a JDK call beside such a block. The module's test over the goldens passes a checker that is wrong on either (`firstkept`, `secondjdk`). The set now has both; a fixture would hold them in the module's own test. The cheapest shapes are `both` and `low` of `tools/shape.py`.
- **O14 (test writer).** Every golden fixture with a loop block above the bound has its loop at the top of its method. The checker looks for a loop under an `if`, a `switch`, a block and an outline before it counts a method's block, and with any of the four removed all 2,328 documents get the same verdicts. On the fixture `MutualBoundLocalsChgPast.java` with `if (a != 7)` before its `while` (in the IR the loop is in a block in an `if`) the install's checker gives `FIXPOINT_BLOCK` with the same counts and the first function `run.loop1`, and a checker without the `if` arm or without the block arm accepts the method. It is a fixture's shape and not the set's: the test's table rightly holds the fixture to `run.loop0`, so a nested loop needs a file and an expectation of its own (under a file name the table does not have, the test fails on the install's checker at "unexpected `FIXPOINT_BLOCK`", as it should).
- **O15.** No golden block lies exactly on the bound ("Equality is accepted"): `<` for `<=` in `FixpointCheck.within` changes no document. The module's `FixpointBlockTest` holds `within` at the ends, so this is held there and not here.
- **O16 (test writer).** No golden has a call cycle of methods of S that leaves S\* through a callee outside it: with `closure`'s `continue` removed, a checker that would not end on such a cycle ends on every golden. `p` and `q` that call each other, `q` calling a method outside S, is the shape.

The task's next step is the operator's: `ops/finish C2-T1x`.
