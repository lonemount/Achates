# review/M6-F6 — the M6-F6 patches against their entries

Filed at round 1 of M6-F6's reviewer step (`docs/reviews/M6-F6.md`). The property (decision "M3-mutkinds", items 1, 4 and 5): each
`java-patch` of the M6-F6 entries in `mutation/catalog.toml` plants its entry's `bug`, in its entry's `component`, and nothing else; and
what its `caught_by` names sees it. A plant is judged against the text (`docs/ir-spec.md` 6a for `kotlin`, `docs/ownership.md`
sections 4, 5.0 and 5.1 for `own`) with the entry's one defect, never against the product's output alone.

`run.sh` (about 37 CPU s; `--deep` about 56 more, since C2-T1zw) — see its header. No file here carries the fixture marker.

| File | What it is |
|---|---|
| `probes/Kn6f.kt` | Kotlin shapes the six kotlin patches move: setter values, extension receivers, unsigned values at every position, hidden parameters, overloads, one JVM name shared by a function and a property's accessor (round 2). Compiled with review/M6-T1a's probes and review/M6-T1b's `Kn1b.kt`, `Names1b.kt` (part 6's class files). |
| `probes/Forge6f.kt` | The source of the forged class files. |
| `tools/Forge6f.java` | Rewrites a member's JVM signature in its `kotlin.Metadata` (strict read, written back by the pinned library) and in the class file together: `fu(Ljava/lang/String;[I)I` with values `(UInt, IntArray?)`, `fl([I)Ljava/lang/Object;` returning `ULong`, `fa([Ljava/lang/String;[I)I` with `Array<UInt>`, and `FF.pu:Ljava/lang/String;` for a `UInt?` property. KN2 guard 3 gives each member no fact. |
| `tools/Plant6f.java` | The plant driver (after review/M4-F4's `Plant4`): the patch applied strictly to a copy of the component's sources, compiled, first in a class loader of its own; `kotlin` runs `Judge6f` in that loader, `own` the product's `OwnChecker` on each document. |
| `tools/Judge6f.java` | Per member: the planted reader (`Reader1b.production`) against the text (`Reader1b.text`) and against the text with the entry's one defect (its header gives each entry's reading). Lines `entry`, `MISSED`, `OTHER`; the `name-only` lines for `kotlin-fact-wrong-overload`. |
| `probes/Own6f.java` | Java shapes the three own patches move, and their neighbours that must not move. |
| `probes/marker6f.kotlinc.ir.json` | Item 8, written by hand (a kotlinc document: V-FLAG-1 allows a `nullable` flag only there): two `$default` callees with a trailing marker (L40), one unflagged `[I` and one flagged, called with `const null`, a `Null` and an `M` argument, the flagged one with `const null`, and the unflagged one with a nonnull parameter. |
| `expected/kotlin.txt` | Every line of parts 1 and 2. |
| `expected/own.txt` | Every manifest entry that a planted checker changes on the probes, review/M6-T1e's documents and the goldens of `OwnMaybeNullEscape`, `OwnMaybeNullStale`, `OwnMaybeNullUse`. |
| `expected/own-corpus.txt` | `--deep`: the same over every IR golden: each patch's differing entries (document, method, verdict move) and their number. It holds no total of the corpus since C2-T1zw: `run.sh` counts the documents and their methods from the files at run time and checks the control's and each variant's totals against that count. |
| `expected/changed-lines.sha256`, `expected/patches.tsv` | The pins of the approved patches, read by review/M3-T18's `tools/patches.py` (`PIN_SETS`). |

## Round 1 (2026-10-21)

**kotlin.** The control (the unpatched reader) agrees with the text on all 1,005 members of 142 class files, the four forged ones
included. Then, per patch (`entry` lines: moved as the bug says; `OTHER`: moved where it does not say):
- `kotlin-nullable-fact-dropped-return`: 112 entry, 0 OTHER. Every `ret:nullable` of a function or a getter goes, nothing else.
- `kotlin-nullable-fact-dropped-field`: 72 entry, 0 OTHER.
- `kotlin-arity-guard-dropped`: 45 entry, 0 OTHER. Every member whose descriptor has more parameters than its values gets the facts of
  its values mapped from the descriptor's start (the value-class marker constructors, inner and enum constructors, suspend
  continuations, defaults constructors). An equal count is as before. A smaller count keeps no fact, and the entry says nothing of it.
- `kotlin-nullable-fact-dropped-param`: 190 entry, **35 OTHER** (finding F2). All 35 are the last position of a setter, the setter
  value (`O1.setOp([I)V`, `Sp.setS([I)V`, `Props.setExt([I[I)V`'s second position, ...). KN1's table takes it from `setterParameter`
  or the property's `returnType`, neither of the three lists the bug names. The patch drops every parameter's flag.
- `kotlin-unsigned-classifier-as-signed`: 55 entry, **4 OTHER** (finding F1). The four forged members: the patch shrinks the
  `UNSIGNED` map, and `matchesType` (guard 3) reads that map too. So `kotlin/UInt`, `kotlin/ULong` and `Array<UInt>` are no longer
  compared, and a member whose value meets a descriptor outside its set gets a fact: `fu` `[p1:nullable]`, `fl` `[p0:nullable]`, `fa`
  `[p1:nullable]`, `FF.pu` `[nullable]`, where the text and the entry give no fact. The entry's bug is the placement only.
- Each patch moves members of review/M6-T1b's part 6 (DISAGREE 95, 210, 59, 41, 38): that part, which its `caught_by` names, sees all
  five. review/M6-T1a, M6-T1d and M6-T2a, also named, never run `frontend/kotlin` on this tree (note N2 of the review).

**kotlin-fact-wrong-overload** (no patch; the builder's finding, confirmed): by name alone, `g([J)I` read with the values of `g([I)I` is
`NO FACT (types at 0: kotlin/IntArray?->[[I] vs [J)`. Guard 3 refuses it, so the entry's example cannot give `g([J)I` a flag. A pair
whose differing position the table does not compare does show the defect: `h([ILjava/lang/Object;)I` read with
`h([ILjava/lang/String;)I`'s values is `[p0:nullable]`, where the text gives `[]` (F3).

**own.** Each line of `expected/own.txt`, read against the entries. Every move is REJECTED to ACCEPTED, and the other members of the
entry come with the acceptance.
- `own-kn4-refine-equal-binding`: `twoLocals` (javac, ECJ), `twoIndep` (independent conditions: `u` can be null when `t` is not),
  `twoCheck` (the `check.nonnull` form), `nullArm` (the null arm binds `u` and `m` `Null` with `t`, so `if (u != null)` has no
  reachable arm and `first(m)` goes). Each is a local of a binding equal to the tested one's in another group, refined. Not moved:
  `oneGroup`, `sameGroup`, `testWrongOne` (one group), `twoPaths` (other paths), review/M6-T1e's `copyTest`, `leaveGroup`, `sameNull`
  (one group each: the entry's `caught_by` names them, note N3).
- `own-kn4-allocation-rule-dropped`: `prev` (javac, ECJ, kotlinc), `prevStore`, `prevBox` (`new`), `prevCall` (a call's result),
  review/M6-T1e's `twoRuns` and `prevAfterCall` (nullable call result). In each, the previous run's object is no longer stale at the
  new run, so its test refines it to the new root. Not moved: `prevRef` (its binding has two paths from the head join anyway), `oneRun`,
  `freshEach`, `loopAlloc`, `prevBeforeCall`.
- `own-kn4-null-arg-unflagged-param`: `passMaybe`, `twoLocals`, `testWrongOne` (javac, ECJ), `passNull` (`const null`),
  `passNullLocal` (`Null`), `passMaybeArg`, `twoIndep`, `twoCheck`, `twoPaths`, `nullArm` (`M`), `newWithNull` (a constructor's
  parameter). Each is a null or maybe-null argument for a parameter the IR does not mark. Not moved: `retNull`, `rowNull`, `fieldNull`,
  `storeMaybe`, `returnMaybe` (the other boundaries), `fillMaybe` (the lifter's `check.nonnull` before a JDK row's array argument
  leaves no `M` there), review/M6-T1e's `nullParam` (no call argument, note N3).
- `--deep`, all 1,956 IR goldens: only the methods above move (2, 3 and 6 entries). These are the builder's `changed` counts (2, 3, 2
  parts).

## Round 2 (2026-10-21)

The three Kotlin patches that round 1 left are read again, each against its entry as it stands after the test writer's `5b685adca`;
the six of round 1 are unchanged and stay pinned. `tools/Judge6f.java` gains the readings below; the kotlin part now plants six patches.
- `kotlin-nullable-fact-dropped-param` (F2): the entry now names every parameter position of a member that the guards passed, a setter's
  last included, so its reading drops every `p<i>:nullable`. The patch of `bc5b4ce55`: 228 entry, 0 OTHER, 0 MISSED (round 1's 35
  setter values are entry lines now).
- `kotlin-unsigned-classifier-as-signed` (F1): the repair `c07c275cb` tests the classifier in `widen` alone and keeps `UNSIGNED`, which
  guard 3 reads. 55 entry, 0 OTHER: the four forged members keep no fact.
- `kotlin-fact-wrong-overload` (F3): the patch `c07c275cb` reads a method with the member of the first recorded signature of its name,
  then guards 2 and 3. Its reading (`byNameAlone`): the first signature of that name in KN1's walk (functions, then a class's
  constructors, then properties: getter, setter, the two synthetic methods), one member there as guard 1 counts them, then
  `Facts.kn2` on the method's own descriptor. 18 entry, 0 OTHER, 0 MISSED: `h([ILjava/lang/Object;)I` gets `p0:nullable`;
  `g([J)I` gets no fact; the value-class and defaults constructors with no recorded signature of their own (`KU`, `Def`, review/M6-T1b's
  `Dc`, `Uw`, `HasPV`, `HasVB`, review/M6-T1a's `D`, `KP`, `KPN`, `KUN`) take the facts of the first recorded `<init>`; a secondary
  constructor (`WithSecondary`) meets guard 2. `Cross` in `probes/Kn6f.kt` (new) shares one JVM name between a function and a property's
  accessor: the getter `getR()Ljava/lang/Object;` gets `ret:nullable` from the function `getR()`, `setW([I)V` and `getV()[I` meet
  guard 2. So the patch's "first recorded" is KN1's walk, functions first. review/M6-T1b's part 6 sees it: 11 DISAGREE lines, all
  constructors (no pair like `h` is in `Kn1b.kt`).
- The pins of the three are in `expected/changed-lines.sha256` and `expected/patches.tsv` (nine patches).

## Item 8 (2026-10-22)

The limited round of decision "M6-F6-order", item 8. Item 7 refreshed `own-kn4-null-arg-unflagged-param` after `main`'s M6-T3b
(`c2963f941`) renamed `callee.params()` to `callee.ordinaryParams()` on the two lines the patch deletes. The added lines are
byte-identical, and the entry is unchanged. `ordinaryParams()` is `params` without a trailing marker, and `callParams` reads the same
list, so the plant waives the report at every ordinary parameter of every callee, a marker callee included, as before.
- `expected/changed-lines.sha256`: that line only, `5b249aa90570…`. `expected/patches.tsv` is unchanged (2 and 2).
- `probes/marker6f.kotlinc.ir.json` (new): `nullConst`, `nullLocal` and `maybeLocal` move from REJECTED `NULL_ELEMENTS` to
  ACCEPTED. `nullFlagged` and `passA` do not move, and the other two own patches move nothing there.
- `--deep`: 2,031 IR goldens, moves of 2, 3 and 7 entries. The seventh is `OwnKtDataCopyArrayKt#dup` (kotlinc, group D). Its
  `b.copy()` is `copy$default(b, null, 1, null)`: the marker's `null` is dropped from the call, the `null` in the ordinary slot `w`
  is not. The plant waives `NULL_ELEMENTS@46`. `dup` then joins S, and section 8's closure gives it `UNKNOWN_EXTERNAL` for
  `copy$default`, which is rejected.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `expected/own-corpus.txt` re-pinned, each difference read. The corpus is 2,192 documents and 15,404 entries (2,031 and 13,401): 161 IR goldens came with seven triage commits since the pin (`cab614d5e` 64, `d3f1577ab` 44, `3bf0aa8c9` 30, `805a503b6` 8, `89dbacf30` 7, `70b2914af` 6, `1208b3a89` 2), none went, and they hold exactly the 2,003 entries more. `own-kn4-null-arg-unflagged-param` differs on 11 (7): the four new lines are `tricky/KtDataCopy` (kotlinc, `d3f1577ab`), `replaceA`, `replaceB`, `replaceNone` and `nestedCopy`, each a `copy(...)` that leaves a reference parameter out, so `copy$default` gets `null` for a parameter without the flag (`NULL_ELEMENTS` at the call, the fixture's header); the plant waives it, the method joins S and section 8's closure gives `UNKNOWN_EXTERNAL` for `Seg#copy$default`, which is rejected: the reading of the seventh line above (`OwnKtDataCopyArrayKt#dup`). `replaceBoth`, which gives every argument, does not move.

**C2-T2c (reviewer, 2026-11-17; C2-T1a's F5, routed to this step).** `expected/own-corpus.txt` re-pinned by the set's rule (`run.sh --deep --update`, the diff read): four lines change, each only in its two counts, 2,192 documents and 15,404 entries to 2,193 and 15,405. The one IR golden more is `javac/review/M12-T8/ValidationBoundary` (M12-T8's review fixture; one method, `review.ValidationBoundary#value()I`), the only file added under `tests/fixtures/expected/ir` since the pin (`git diff --name-status 49a4608f0 HEAD`); no own patch moves its entry, so every per-plant line and count (2, 3 and 11 that differ from the control) is as pinned. `run.sh .` and `run.sh --deep .` exit 0 after it (24 and 25 checks).

**C2-T1zw (reviewer, 2026-12-05; the set's owner, after C2-T1l run 4's one red deep row, `M6-F6 review: FAILED (1 FAIL, 24 ok)` on `0718d91e0`).** The corpus's totals are no longer pinned.
- The cause: only the four total lines differed, 2,193 documents and 15,405 entries pinned against 2,328 and 16,179 read. Since the pin (`74b18e745`) `git diff --name-status 74b18e745 HEAD -- tests/fixtures/expected/ir` gives 135 added files, none modified, none removed: `9e857efb7` 45 (165 methods) and `6717274b7` 90 (609), the 45 `ownership/MutualBound*` fixtures under each of javac, ECJ and kotlinc. Counted from the files, apart from the planted checker: the 2,193 older documents hold 15,405 methods, the 135 added hold 774, all 2,328 hold 16,179. The 16 entry lines were equal to the pin byte for byte (the same documents, methods and verdict moves: 2, 3 and 11), so no added document moves under any patch; and none should: their 774 golden manifest entries are 462 ACCEPTED and 312 REJECTED, by `FIXPOINT_BLOCK` (276) and `UNKNOWN_EXTERNAL` (36) only, where every moved entry is refused by `NULL_ELEMENTS` or `AMBIGUOUS_PATH`. Nothing else changed.
- The repair (`run.sh` part 5): the documents and their methods are counted at run time from the corpus's files (python, not the planted checker); the control and each of the three variants must print exactly that count, so every document is judged by every variant and holds one entry per method (a document without a manifest would count one entry and fail). `expected/own-corpus.txt` keeps what decides the check, each patch's differing entries with their verdict moves and their number, with the totals taken out of its four `==` lines by hand (the 16 entry lines untouched, then `run.sh --deep .` equal to them). No total stays pinned: a pinned total goes stale with every task that adds goldens (three re-pins before this one: item 8, M12-S4, C2-T2c) and decides nothing the count and the entry lines do not; a golden that goes away is seen where a patch moved it (plant A), and the goldens themselves are pinned by their own gate steps.
- Checks: `run.sh .` `M6-F6 review: ok (24 checks)`; `run.sh --deep .` `M6-F6 review: ok (26 checks)` (`ok   5. the control and each of the 3 variants judge the whole corpus as counted here from its files: 2328 documents, 16179 entries (one per method)`, `ok   16 lines equal expected/own-corpus.txt`). Two plants in a scratch root (symlinks, its own copy of `tests/fixtures/expected/ir`; not committed). Plant A, `kotlinc/kotlin/tricky/KtDataCopy.ir.json` taken out (four of `own-kn4-null-arg-unflagged-param`'s entries): the totals check is ok at 2,327 documents and 16,143 entries, and `FAIL the lines differ from expected/own-corpus.txt` (the four lines gone, `11 differ` read as `7 differ`), `M6-F6 review: FAILED (1 FAIL, 25 ok)`. Plant B, a copy of `OwnMaybeNullStale.ir.json` (two methods) with an unknown `schema` added as one more document: `FAIL 5. a total differs from the corpus counted here from its files (2329 documents, 16181 entries)` against the variants' 16,180, while the 16 entry lines stay equal, `M6-F6 review: FAILED (1 FAIL, 25 ok)`.
