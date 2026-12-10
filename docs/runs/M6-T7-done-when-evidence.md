<!-- M6-T7 appendix: read-only sweeps (two sonnet subagents, grep/sed over docs/reviews, docs/runs, STATUS.md, fixtures), 2026-10-23, worktree wt/M6-T7; counts approximate, hashes matched by commit subject where said. Machine: NEW (wy-home-dual), lane T. -->
# M6-T7 evidence for "Done when" (read-only collection, worktree wt/M6-T7, 2026-10-23)

Sources: plan/M6.md, plan/M6-tasks.md (M6-T7 at line 1724, M6-F2 at 2482), docs/runs/M6.md (8495 lines), tests/fixtures/CATALOG.md,
tests/fixtures/{java,kotlin}/ownership, docs/notes/kotlin-intrinsics.md. Nothing was run; counts below are grep/awk over files.

Done when (plan/M6.md): (1) zero mismatches on Kotlin programs; every M6 construct has a fixture. (2) Open question 7 has a first number in docs/runs/M6.md.
M6-T7 (plan/M6-tasks.md 1724-1731) also lists: OQ8 first data from M6-T5; a table of every real bug found in M6 by component (M7's input); every table names its machine and, on NEW, its shape.
Neither OQ7 nor OQ8 has a number/data in docs/runs/M6.md or docs/decisions.md yet (grep "question 7|question 8|OQ7|OQ8" finds nothing there).

---------------------------------------------------------------------------------------------------
## (A) Zero mismatches: records in docs/runs/M6.md

All on lane T (nproc 4, cpuset 0,2,4,6, 12 GiB) unless noted. "affected deep" = `DEEP_GENERATOR=later AFFECTED=1 make deep`
(generator at scale skipped, LATER, decision "M6-runs" item 1(c)); dry run = triage's scratch activation + every review set alone + deepTest of affected modules.

### Affected deep sections (all green; "diff --profile deep --affected" mismatch counts; monitor violations)
| Section (runs/M6.md line) | Date | Head / main | Result | diff deep --affected | near-miss | monitor |
|---|---|---|---|---|---|---|
| M6-T4b, affected deep (4631) | 2026-10-20 (02:12-02:39Z) | 57de79c8 (HEAD caa22827); main 6c5698e0 | total ok, W1636.7 s, C4805.8, f1.04 judged 4590.0 | 4,221 methods/15 units, 4,221 pass, 0 fail, 17,801,130 rows, **0 mismatches** | seed 1792463938: 150 exact-code rejections, 5,376 accepted, 0 failures | quick differential 14,189 methods, 0 mismatches; no row red |
| M6-T4b-f1 / M6-G3 triage part 2 (6026) | 2026-10-20 | merge bab7f72ba | gate total ok W684.3 (over wall budget only), affected deep total ok W1105.1 | 4,236 of 14,227 methods/28 units, 0 fail, 17,880,208 rows, **0 mismatches** | seed 1792519682: 150, 5,322, 0 failures | "none reported" |
| M5-T2-f1, affected deep (4872) | (M5 follow-up, 05:23Z) | 4575a6755 | total ok | 4,221 of 14,189, 17,801,130 rows, 0 mismatches | seed 1792475088, 0 failures | - |
| C1-N1 affected deep (6785) | 2026-10-21 15:40Z | 97a51e36b; main bb7475deb | total ok, W1475.2 | 4,221 of 14,340 methods, 0 mismatches | seed 1792597180: 150, 5,328, 0 failures | none |
| **M6-T2b** affected deep (6813) | 2026-10-21 16:28Z | b3399ebce; main 17ba31bc2 | total ok, W1256.8, C3742.8, f1.01 | 913 of 14,340 methods/97 units, 913 pass, 3,867,647 rows, **0 mismatches**, 0 timeouts/crashes | seed 1792600099: 150, 5,370, 0 failures | none (158 review rows ok) |
| **M6-T2g** affected deep (7429) | 2026-10-21 21:10Z | a2f3108f9; main 56ca80397 | total ok, W1337.9, C3841.4 | 4,221 of 14,340/15 units, 17,801,130 rows, **0 mismatches** | seed 1792617033: 150, 5,316, 0 failures | none |
| **M6-T3b** affected deep (7467) | 2026-10-21 22:18Z | 89bfd1a5f; main 84b6139d4 | total ok, W1519.4, C4427.6 | 4,248 methods/21 units, 4,248 pass, 17,928,817 rows, **0 mismatches** | seed 1792621098: 150, 5,358, 0 failures | none (98 timed ok, 44 memoized) |
| **M6-T1c** affected deep, run 1 (7922) | 2026-10-22 | 50ee4c582; main 248b7a665 | **FAILED line exit=2**, W234.4: red row `review fixtures: M6-F5` (reviewer's set pinned group N's waiting lines; activation had removed them). No mismatch/violation printed in rows that ran. Resolved by triage regenerating UnsupNelDetail goldens (item 1), re-running cancelled rows alone (all rc 0); owner: reviewer (set) | - | - | - |
| **M6-T1c** affected deep, run 2 (7946) | 2026-10-22 12:25Z | d9330f10c; main 248b7a665 | **GREEN exit 0**, total ok W1290.8, C3808.9 | 14,517 methods in 1,426 units, 0 fail, 0 mismatches, 2,859,663 rows (per the cut text) | - | none printed |
| **M6-T2c** affected deep (8070) | 2026-10-22 18:27Z | bd4b5892e; main ddae3a8cc | total ok W1243.9, C3578.6 | 4,221 of 14,517 methods/15 units, 17,801,130 rows, **0 mismatches**, 0 timeouts/crashes | seed 1792693614: 50 intended rejections per compiler, 0 on valid | none |
| **M6-T4c** affected deep (8243) | 2026-10-23 03:57Z | 1a4cd1e77; main f25a12756 | total ok W1271.1, C3732.0 | 4,240 methods/23 units, 17,853,203 rows, **0 mismatches**; quick diff 14,535 methods, 2,862,349 rows, 0 mismatches | seed 1792727808: 150, 5,370, 0 failures | none |
| **M6-T2f** affected deep (8326) | 2026-10-23 ~06:10Z | 46591ba2c; main bb2d3a90b | total ok W1209.2, C3462.4 | 4,221 of 14,535/15 units, 17,801,130 rows, **0 mismatches**; quick diff 14,535 pass 2,862,349 rows 0 mismatches | fresh-seed 50 ok | none |
| **M6-T4e** affected deep (8473) | 2026-10-23 18:53Z | 472fa2189; main 25251b89c | total ok W3413.9, C11429.1 (full, no memoization) | **19,021 of 19,021 methods in 1,439 units, 19,021 pass, 82,273,570 rows, 0 mismatches**; conformance deep --affected 139 of 139 ops, 0 failed | seed 1792781600: 150, 5,286, 0 failures | none |
No separate "affected deep" section found for M6-T2a, M6-T2d(-f1), M6-T3a, M6-T1b, M6-T1d, M6-T1e, M6-T2e, M6-T2h, M6-T5, M6-T6, M6-T6-act (they have gates; see below).
M6-T2d-f1 has only a gate (8486).

### Dry runs / activations ("Mismatches, with the text's reading and the owner")
| Section (line) | Date | Head | Activation result | Mismatches and resolution |
|---|---|---|---|---|
| M6-T3b dry run (7353), activation (7416) | 2026-10-21 | ad9dfc7e0; act 85053ee80 | dry: group D 10 files: 49 methods judged, 48 pass, **1 fail**; scratch activation 12,477 judged, 12,476 pass, 1 fail; act: 12,477/12,477 pass, 0 fail, 87 stops; no existing golden moved; deepTest modules=7 ok | **4 mismatches**: (1) `OwnKtDataCopyArray#dup` header said UNKNOWN_EXTERNAL, manifest NULL_ELEMENTS (header written before L40 lifted `copy$default`) -> owner test writer; fixed `e1e4c11dc` (header now NULL_ELEMENTS; question to architect answered by 5.1 as written). (2) review/M3-R2 (`kind` member missing in table) (3) review/M6-T3a kd4-census pin (4) review/M6-F2 section 5 -> all reviewer's sets, re-pinned `85053ee80`. No code mismatch. |
| M6-T1c dry run (7497), activation (7552) | 2026-10-22 | 4c98c86e4; act ec7b3a286 | dry: group N 16 files: 74 judged, 74 pass, 0 fail; scratch 12,551 judged/12,551 pass; no golden moved; deepTest modules=9 ok | **1 mismatch** (3 sets): review/M6-F1, M6-F2, M6-F4 pin pre-activation waiting lines -> owner reviewer; re-pinned `ec7b3a286`. Nothing for test writer/builder-trusted. Act: 12,551/12,551, 142 changed (80 new files). |
| M6-T2c dry run (8018), activation (8057) | 2026-10-22 | 416248e9f | no group U fixture exists, (a) not run; 12,792/12,792 pass; **0 golden changed**; 132 sets ok; deepTest ok | **None.** |
| M6-T4c dry run (8179), activation (8231) | 2026-10-23 | 1cea4bcb9; act 9f6fac8a3 | no group S fixture exists; 12,815/12,815 pass; 49 new files (review/M6-T4c) | **2 mismatches**: review/M3-T4a (second Emitter reader lacks closed trees), review/M4-T2a (no closed trees in class-set reader) -> owner reviewer; repaired `7f93c20e8`/`8c93dd90f`; alone now exit 0. |
| M6-T2f dry run (8275), activation (8313) | 2026-10-23 | 8e6f36bfa | no U+K fixture; 12,815/12,815; 0 changed; 136 sets ok; deepTest ok | **None.** |
| M6-T4e dry run 1 (8373), dry run 2 (8434), activation (8462) | 2026-10-23 | 1942372ed; 2: aafa0835d; act b44fddbcd | reviewer's 4 parts: 105/105 pass; 12,920/12,920; 12 new golden files | dry 1: **4 mismatches** (review/M1-S1, M3-T4a, M4-T2a, M6-T1c readers predate node boundaries) -> reviewer; deepTest run 1 stopped on clang SIGSEGV compiling Serve.c (host, not reproduced; same class alone passes; run 2 ok). dry 2: **None**. |

### Gates (make gate) per merge, lane T (examples with dates)
- M6-T6 gate (6416, 2026-10-21): PASS W670.3/600, judged 1984.3/2400, differential 14,340/14,340, 2,829,631 rows, 0 mismatches. Later T6 repair gates (6757, 6841, 6882, 6941, 7880, 8083, 8147) include reds in a *reviewer's set* (M3-T1c, M6-T6 step 6/R11) resolved by re-pin; last green 8147.
- M6-F6b gate (8353, 2026-10-23 06:26Z, 173052a1c): exit 0, total ok W688.3, judged 1990.2/2400, 160 rows ok.
- **M6-T6-act gate (8363, 2026-10-23 08:07Z, 99219c7f4): exit 0, total ok W738.7, judged 2341.8/2400; quick diff with seed set at m6: 18,935 methods in 1,433 units, 18,935 pass, 3,827,779 rows, 0 mismatches, 0 errors; evidence --all 12,815/12,815 pass, 87 stops.**
- M6-T2d-f1 gate (8486, 2026-10-23 19:59Z, 9fd876acd): `total FAILED, over budget` wall 1281.6, judged 4406.4 vs share 2400; every step ok, 27 memoized/136 run, no set over cap, nothing ended by limit -> counts per CLAUDE.md, not rerun (cause: cold generated-code build after a lean/AchatesExec/Bridge/Json.lean change, 1020.6 s). (Note for T7: not a mismatch; budget issue only.)

### M6-G14 (runs/M6.md 2639): generator step at scale, once
2026-10-18, 22:13-22:44Z, `scripts/gen-step.sh` then `bin/achates near-miss --seed $(date +%s) --count 50`, main 01e9ae53, lane T 12 GB. Seed 20261018, 9,999 programs,
1,200 units: `846588 methods in 1200 units: 846588 pass, 0 fail, 0 not modeled, 0 errors; 151,247,412 rows, 0 mismatches; 846,553 memoized; 0 JVM timeouts, 0 model timeouts, 0 crashes`.
Memoized resume of C1-S6's seed (35 methods actually re-run: 3 JVM timeouts + 32 prepare timeouts of C1-S6, all pass). F-S6-1 closed as environmental. Near-miss seed 1792363464: 150 exact-code rejections, 5,292 accepted, 0 failures.
Not a fresh seed (plan/M6-tasks.md 324: "A run from a fresh seed: none in M6; next is C2's step 1"). This ran at the m5 generator; no 9,999-program *differential* with the m6 feature set has been run (affected deeps all skipped it, LATER; docs/notes/m6-t6-act.md l.58: "gen at 9,999 programs ran here; the differential did not").

### Generator at M6: Kotlin generated set (M6-T6, M6-T6-act)
- M6-T6: feature set `m6` (selectable; gate seed remained m5 until activation), gate 6416; R11 pins ten byte-for-byte.
- **M6-T6-act (runs/M6.md 8340; docs/notes/m6-t6-act.md)**: `DiffUnits.SEED_SET_FEATURES = m6`. Gate seed: seed 1, 50 programs, chunk 10, three compilers -> 15 units (5 chunks x 3).
  Entries: **2,857 under javac, 2,857 under ecj, 2,907 under kotlinc** (all ACCEPTED; closure adds 150, 150, 200). Smoke diff: 8,621 methods in 15 units, 8,621 pass, 431,369 rows, 0 mismatches.
  `gen --features m6 --lang both --strict`: seed 1: 2,907 methods, 105 files; seed 7: 2,910/105; seed 20261009: 2,903/105 (all 50 programs); seed 20261023: 9,999 programs, 582,051 methods, 20,003 files; no zero bin in any; 24 m6 bins (smallest 50 at 50 programs, 9,999 at scale);
  seed 1 bins: nullable-parameter 200, nullable-return 50, elvis 100, bang-bang 50, safe-call 100, let 50, unsigned-arithmetic:I 150, -division:I 50, -remainder:I 50, -comparison:I 100, -conversion:I 100, same for :J (150/50/50/100/150), data-class 50, data-copy 50, data-component 100, default-argument 100, companion-const 50, companion-val 50, sealed-if-is 100, sealed-when-no-subject 50.
  Gate numbers above (8363). Not run: mutation harness over the new seed set (left to C2 step 2 and M6-T7), fresh seed differential at scale.

### Open items for A
- Gaps that bear on "zero mismatches on Kotlin programs": no source fixtures yet for groups U, S, B (see B), so no *fixture-based* Kotlin mismatch evidence exists for unsigned, sealed, boundary nodes; the Kotlin evidence for them is the reviewer sets (review/M6-T2a..f, M6-T4a..e) and the m6 generated set (kotlinc 2,907 entries/seed 1).
- Non-zero results all resolved: T3b mismatch 1 (header, test writer), reviewer sets (T3b 2-4, T1c 1, T4c 1-2, T4e 1-4: re-pins); no code-level mismatch, no monitor violation recorded in any M6 deep.
- M6-T7's required table of real bugs by component is not in docs/runs/M6.md yet.

---------------------------------------------------------------------------------------------------
## (B) Every M6 construct has a fixture? (tests/fixtures; CATALOG.md rows; review sets)

Fixture counts: tests/fixtures/kotlin/ownership 174 files, java/ownership 166; kotlin/tricky has 3 M6 files (KtBangBang, KtLetApplyAlso, KtNamedArgs).
Kotlin source fixtures *do not exist* for most M6 constructs. M6-F1 (STATUS.md l.6758): "Done: part 1 (constructs existing docs decide); **part 2 (the files that wait for the texts of M6-T1a to M6-T4a) is not written and is carried by a later test-writer session.**"
plan/M6-tasks.md 2606-2607 (Written at M6-S1): "No file of group U, S or B exists yet." Dry runs T2c, T2f, T4c, T4e each say "(a) no input: no group U / U+K / S / B file exists". CATALOG rows below are still `planned`.

| Construct (plan/M6.md task) | Source fixtures in tests/fixtures (java/kotlin) | Other evidence | Status |
|---|---|---|---|
| T1 nullable -> Option (flags nullable) | kotlin/ownership/OwnKtSafeCallField.kt (+java twin), OwnKtNullableField.kt, OwnNullReturn.kt, OwnMaybeNullEscape.kt, OwnNullFieldSetter.kt, OwnKtNonNullTypes.kt, OwnKtValFields.kt, OwnKtPlatformJdk.kt, OwnKtInteropField.kt, OwnKtLateinitIs.kt, OwnKtLateinitRead.kt; spec/UnsupNelDetail.* | review/M6-T1a..T1e probes (Kn*.kt, Act1c*.kt); gen bins nullable-parameter/-return | catalog `KtNullableOption` still **planned** (no kotlin/tricky/KtNullableOption.kt); coverage by ownership files + reviewer sets |
| T1 `!!` -> check.nonnull | kotlin/tricky/KtBangBang.kt (M6-F1, group N, now activated at M6-T1c) | gen bin bang-bang | **written** |
| T1 `?:` | none as KtElvis.kt (catalog `KtElvis` planned); `a?.size ?: 0` inside OwnKtSafeCallField.kt | review/M6-T1e Kn4*.kt; gen bin elvis | **no dedicated fixture**; partly in OwnKtSafeCallField |
| T1 safe call `?.` | OwnKtSafeCallField.kt (`a?.size ?: 0` on param and field); `KtSafeCall` row planned | gen bin safe-call; reviewer probes | partly (ownership file); tricky/KtSafeCall **absent** |
| inlined let/apply/also/run | kotlin/tricky/KtLetApplyAlso.kt | gen bin let | **written** (group none) |
| T2 UInt/ULong arithmetic, wraparound, compare, conversions, shifts (KtUnsignedTypes/Add/Mul/DivRem/Compare/Conv/Shift, JdkUnsignedInt/Long, PitUnsignedHelper) | **none** (grep for UInt/ULong in tests/fixtures/{kotlin,java} finds nothing; CATALOG rows `planned`; "group U ... no file exists") | conformance/cases: kotlin_uint_compare, kotlin_ulong_compare, kotlin_uint_constructor, kotlin_ulong_constructor, kotlin_ubyte_constructor, kotlin_ushort_constructor, kotlin_intrinsics_compare_i (M6-F3, merged df64c54c3 2026-10-21); review/M6-T2a/kt/Unsigned2a.kt, Ranges2a.kt; review/M6-T2f/probes (K2f.kt, Comp2f.kt); gen bins unsigned-* (m6, seed 1: 24 bins incl. :I/:J) | **no source fixture**; reviewer probes + conformance + generator. CATALOG pending |
| T2 Integer/Long divideUnsigned, remainderUnsigned, compareUnsigned, toUnsignedLong models | no Java source fixture (JdkUnsignedInt/JdkUnsignedLong planned, absent) | conformance/cases/jdk_integer_{divide_unsigned,remainder_unsigned,compare_unsigned,to_unsigned_long}.case, jdk_long_{divide,remainder,compare}_unsigned.case (7 cases); runs/M6.md M6-T2b/T2c/T2e gates; deep conformance 139 of 139 ops 0 failed (T4e) | models + conformance exist; **source fixtures absent** |
| T2 UnsignedKt helpers (the K rows: 4 constructor-impl, Intrinsics.compare(II)I, uintCompare, ulongCompare) | none (no U+K file) | M6-T2f activated 2026-10-23 (promise v4 sentence KU5/M6-P1); conformance kotlin_* cases above; M6-T2f dry run: "no U+K fixture, 0 changed" | rows implemented & activated; **no fixture exercising a K caller** (reviewer's O1 "did not bite: no golden holds a K caller") |
| T3 data class copy / componentN accepted | kotlin/ownership/OwnKtDataClassCopy.kt (+java), OwnKtDataCopyArray.kt, spec/ImmutableValue.kt; `KtDataClass/KtDataCopy/KtDataComponents` planned | review/M6-T3a/kt/Probe3a-c; gen bins data-class/-copy/-component | accepted (copy/component1/component2 ACCEPT) in OwnKtDataClassCopy; tricky rows **absent** |
| T3 generated equals/hashCode/toString rejected when called | kotlin/ownership/OwnKtDataClassEquals.kt (REJECT UNKNOWN_EXTERNAL; Java twin INVOKEDYNAMIC), OwnRecordEquals/HashCode/ToString/Value.kt (+java) | review/M6-T3a, KD4 census pin (22 entries, 0 accepted) | **written**, group D activated (M6-T3b) |
| T3 companion objects as constants | kotlin/spec/KtStaticCompanion.kt (M3), many ownership files use `companion object`; `KtCompanion`, `KtCompanionConst` planned/absent | gen bins companion-const/-val; review/M6-T3b | partial; M6 tricky rows **absent** |
| T3 `$default` default arguments | no `KtDefaultArgs.kt`; `OwnKtDataCopyArray#dup` (`copy$default` caller, REJECT NULL_ELEMENTS) and `KtNamedArgs.kt` (no default, group none) | gen bin default-argument 100; review/M6-T3a/T3b; mutants lift-kd2-marker-ctor-body-unchecked, lift-kd3-marker-slot-read-allowed (M6-F6b) | callers covered via data-class `copy`; the `$default` methods' *own entries stay refused* until the promise has a word for the marker (plan/M6.md "Amended at M6-T3a's redesign"; "Needs a human"; M6-T3a-f1 if person says yes) |
| T4 instanceof / checkcast (lifted) | java/spec/UnsupInstanceof.java, UnsupCheckcast.java (M4 refusals); `ObjInstanceofSealed` planned, absent | review/M6-T4a java/Seal4j.java, kt/Seal4*.kt; review/M6-T4c SlotJoin/SlotStale (java+kt), ParamJoin.asm; M6-T4e Boundary4e/Round4e (+J) | covered by reviewer's fixtures only; source fixtures **absent** (group S "no file exists") |
| T4 sealed classes -> inductive; `when` over `is` -> match (KtSealedInductive/KtSealedWhen/KtSealedWhenElse/KtObjectSingleton) | **none** in java/ or kotlin/ (grep `sealed`: only java/spec/UnsupCheckcast.java, UnsupSwitchPattern.java) | review/M6-T4c (SlotJoinK.kt, SlotStaleK.kt), review/M6-T4e (Boundary4e.kt: node as param/result/field; Round4e.kt); gen bins sealed-if-is 100, sealed-when-no-subject 50 | **no catalog fixture**; reviewer sets + generator |
| T4 sealed *interfaces* | none; refused (UNSUPPORTED_TYPE), PLAN M11 | decisions.md 15379 ("M6-T4a-r2/r1" F3: nodes are classes in M6) | **explicitly deferred**: KS8 not chosen (decision at 14410: v4 says nothing of interfaces); moves to M11 unless person takes KS8 |
| T4 `typeSwitch` (exhaustive `when` with >=2 `is` arms, Java pattern switch) | java/spec/UnsupSwitchPattern.java (javac, ecj; refusal fixture, M6-F1) | decisions.md 17737: "(A). typeSwitch stays refused; task 4 takes the instanceof chain; offered again with M7's count" | **explicitly refused/deferred** to M7 count / PLAN §3.2 |
| T4 sealed class as parameter/result/field (needs promise v4 sentence) | none (group B) | review/M6-T4e (4 parts, activated 2026-10-23, b44fddbcd) | activated; **no fixture outside reviewer set** |
| T5 intrinsics catalog | spec/KtIntrinsicsNoop.kt, KtIntrinsicsCheckNotNull.kt, KtArrayParams.kt (M3); OwnKtLateinit(Read).kt (throwUninitializedProperty...); spec/UnsupStringSwitch.kt (areEqual) | docs/notes/kotlin-intrinsics.md; review/M6-T5 (778 catalog checks) | **written** |
| M6-F4 Kotlin near-misses of M4 rules | kotlin/ownership/OwnKt{Require,StdlibCall,EqualsOp,LocalFun,Spread,Pair,TopLevelVar,Inner,InitOrder,Nothing,Delegation,LateinitIs}.kt (12 files) | CATALOG 3.15 | written (group none) |

Summary for B: **Not met as stated** ("every M6 construct has a fixture"). Constructs with fixtures: `!!`, let/apply/also, nullable/safe-call (in ownership pairs), data-class copy/componentN and the generated-method rejections (record + data twins), companion (older M3 files), intrinsics, near-misses. Without a source fixture under tests/fixtures/{java,kotlin}: unsigned (all of task 2, source-level), `?:` and `?.` as tricky rows, default arguments (`KtDefaultArgs`), `KtCompanion`/`KtCompanionConst`, `KtDataClass/KtDataCopy/KtDataComponents` tricky rows, sealed classes/when/`KtObjectSingleton`/`ObjInstanceofSealed`, boundary nodes (group B). For those the evidence is reviewer sets (tests/fixtures/review/M6-T*), conformance cases (M6-F3: 14 cases), the m6 generator (24 bins, none zero), plus mutants (M6-F6/F6b). The test-writer file for them ("M6-F1 part 2") is recorded as not written and carried by a later test-writer session (STATUS.md 6758); CATALOG.md rows 766-813 still `planned`.
Deferred/refused on record: sealed interfaces (M11, KS8 not chosen), `typeSwitch` (refused; M7's count), `$default` own entries (refused until the promise names the marker; M6-T3a-f1 only on the person's yes), `compare(JJ)I` etc. refused (catalog), `UnsignedKt` methods other than the 7 K rows (UNKNOWN_EXTERNAL).
Not found: any decision recording that M6-F1 part 2 was dropped; check STATUS.md "Tasks in progress" for M6-F1 follow-ups before M6-T7 claims the Done-when.

---------------------------------------------------------------------------------------------------
## (C) Open question 7: first number

PLAN.md section 16 item 7 (line 725): "How many Kotlin ownership rejections disappear on their own thanks to `val`, data classes and non-null types? (M6)".
plan/M6-tasks.md M6-F2 (2482-2496): write each case as a pair, the Kotlin form and the Java twin; "For open question 7 ... M6-T7 counts the pairs." M6-T7 (1724): "open question 7's first number, from M6-F2's pairs".
decisions.md 14057: "Open question 7 is then measured on what Kotlin's guarantees put in the bytecode (M6-F2)" (no list of non-null sources from metadata).
Existing note with a number: **none in docs/runs/M6.md.** The test writer's table is in tests/fixtures/CATALOG.md 1747-1768 ("Open question 7, the pairs ... for M6-T7's count; the join is by stem, kotlin/ownership/<stem>.kt against java/ownership/<stem>.java, on the verdicts and codes of their headers"); docs/reviews/M6-F2.md l.57 says that table "agrees with the headers of all twelve pairs" and l.65 "For M6-T7 (open question 7), not a finding".

### The pairs (12; join by stem; paths tests/fixtures/kotlin/ownership/<stem>.kt and tests/fixtures/java/ownership/<stem>.java; checked by me against current headers)
Per-pair methods (m) and REJECT methods (r) read from headers (awk):
| Stem | Kotlin m/r | Java m/r | Verdict same? |
|---|---|---|---|
| OwnKtValFields | 7/0 | 7/0 | yes (A) |
| OwnKtNonNullTypes | 6/0 | 6/0 | yes (A) |
| OwnKtSafeCallField | 2/0 | 2/0 | yes (A) |
| OwnKtCtorPropParam | 1/1 ALIAS_STORE | 1/1 | yes |
| OwnKtGetterArray | 1/1 ALIAS_RETURN | 1/1 | yes |
| OwnKtVarProperty | 2/2 | 2/2 | yes |
| OwnKtDataClassCopy | 6/0 | 6/0 | yes (A) |
| OwnKtDataClassEquals | 4/4 UNKNOWN_EXTERNAL | 3/3 INVOKEDYNAMIC (record) | both rejected, other code; Kotlin has one extra method (`sameOp`, `==`) |
| OwnKtDataCopyArray | 4/4 (ALIAS_STORE, UNKNOWN_EXTERNAL, UNKNOWN_EXTERNAL, **NULL_ELEMENTS** for `dup` since e1e4c11dc) | 4/4 (last is UNKNOWN_EXTERNAL) | rejected in both; `dup` code differs (note: CATALOG's table, written before the fix, says "the same") |
| OwnKtLateinitRead | 2/1 (`first` REJECT UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL) | 2/0 | **no: Kotlin idiom rejected, Java by-hand form accepted** |
| OwnKtPlatformJdk | 3/0 | 2/0 | yes (Kotlin extra accepted part `copyKt`) |
| OwnKtInteropField | 2/0 | 2/0 | yes (A) |
Totals over the 12 pairs: Kotlin 40 methods, 13 rejected; Java 38 methods, 11 rejected. Pairs with the same verdict on every method: 10 of 12... precisely: 9 identical in verdict and code; 2 same verdict (reject) with a different code (DataClassEquals, DataCopyArray `dup`); 1 differing verdict (LateinitRead).
**Rejections that disappear because of Kotlin in these 12 pairs: 0. Rejections Kotlin adds: 2 methods (`OwnKtLateinitRead#first`, `OwnKtDataClassEquals#sameOp`) plus the Kotlin accessors rejected without a line of code (CtorPropParam, GetterArray, VarProperty are rejected in both, same code).**

### The language-removed cases (CATALOG 1760-1768, still true; I re-counted)
Java ownership files whose header reasons include NULLABLE_FIELD or NULL_ELEMENTS: **13** (grep over tests/fixtures/java/ownership: OwnCalleeMaybe, OwnCalleeRow, OwnMaybeNullEscape, OwnNullElemsMultiPartial, OwnNullElemsNew2D, OwnNullElemsObjects, OwnNullFieldMaybe, OwnNullFieldNull, OwnNullFieldReadEarly, OwnNullFieldSetter, OwnNullFieldUnset, OwnNullReturn, OwnNullStoreRow).
- 4 have no Kotlin file because kotlinc refuses the source: OwnNullFieldReadEarly (use before assignment), OwnNullFieldNull and OwnNullFieldMaybe (null into non-null field; Kotlin's opt-in form is `var w: IntArray?`), OwnNullElemsMultiPartial (`new int[a][b][]`).
- 9 have a Kotlin twin, which reaches the null only by opting in (`lateinit`, `?` types, `arrayOfNulls`, callee that does): OwnCalleeRow, OwnMaybeNullEscape, OwnNullElemsNew2D, OwnNullElemsObjects, OwnNullFieldSetter, OwnNullFieldUnset, OwnNullReturn, OwnNullStoreRow (+ OwnCalleeMaybe has none). Counting by files in kotlin/ownership with NULLABLE_FIELD/NULL_ELEMENTS: OwnCalleeRow, OwnMaybeNullEscape, OwnNullElemsNew2D, OwnNullElemsObjects, OwnNullFieldUnset, OwnNullStoreRow (+ OwnKtArrayInit, OwnKtLateinit, OwnKtDataCopyArray, OwnKtInitOrder).
- Where the Kotlin twin's header is NOT a rejection while the Java file's is (from my header-set diff over all 157 shared stems, /tmp/t7/alldiff.txt): **OwnNullReturn** (Java REJECT NULL_ELEMENTS x2 methods; Kotlin ACCEPT: `IntArray?` return gets the nullable flag from metadata, header re-derived at M6-T1c 1351b42c4); **OwnNullFieldSetter** (Java NULLABLE_FIELD; Kotlin only ALIAS_STORE: the nullable flag removes the null reason); **OwnMaybeNullEscape** (Java 5 of 7 methods rejected, Kotlin 1 of 3, but the Kotlin file keeps only 3 of the parts: two parts "Kotlin can write with a stable verdict"). Those are the cases where Kotlin's *nullable metadata* (not val/data/non-null) removes a rejection; per CATALOG, written in natural non-null Kotlin none of the nine would have the null at all.

### The number, computed as the plan says ("counts the pairs"), and a caveat
Method used: join kotlin/ownership/<stem>.kt with java/ownership/<stem>.java on stem; read each file's header `method:`/`verdict:`/`reason:` lines (awk over the header block, first blank line ends it; verdict may be file-level or per-method); a rejection "disappears" when the Java file's method is REJECT and the Kotlin twin's is ACCEPT.
- Over the **12 M6-F2 pairs: 0 disappear, 2 appear, 11 vs 13 rejected methods** (Java 11 of 38 methods rejected = 28.9%; Kotlin 13 of 40 = 32.5%).
- Over **all 157 shared stems** (includes 5 Kotlin twins of M4 rows and the earlier twins; /tmp/t7/pairs.txt): header sets differ in 15 stems (/tmp/t7/alldiff.txt); rough method counts Kotlin 369 methods/148 rejected vs Java 372/153 (my awk misses Java files that give only a file-level verdict with no method lines, e.g. java OwnNullReturn counts 0 methods; treat as +-3, not exact). Net: about 5 fewer rejected methods in Kotlin, from OwnClinitCallsUnmodeled, OwnExnThrowNonFresh, OwnMaybeNullEscape, OwnStaticRowStored (fewer methods written in Kotlin or `throw null` impossible), OwnNullReturn.
- The honest first number is therefore: in M6-F2's 12 pairs, val/non-null/data-class idioms **did not remove any ownership rejection** (the accessor rejections ALIAS_STORE/ALIAS_RETURN are the same in both languages and Kotlin writes them implicitly: `class C(val cells: IntArray)`, getters of `val`/`var` array properties); what Kotlin's guarantees remove is a *kind of source*: 13 Java null-field/null-element rejects, of which 4 cannot be written in Kotlin and 9 only by opting in to nullable types; and in 3 twins the nullable metadata flag (M6-T1b/T1c) turns the Java NULL_ELEMENTS/NULLABLE_FIELD into acceptance or a different reason. Reviewer note (docs/reviews/M6-F2.md l.65): "the Kotlin idiom reaches further: every caller of a `class C(val a: IntArray)` constructor is refused (UNKNOWN_EXTERNAL, probe `makeTwo`), where Java code that copies by hand is not."
- **Decision needed by M6-T7:** which count is "the number" (the plan says "from M6-F2's pairs"; no definition of the unit is in plan/M6-tasks.md). I recommend recording: 12 pairs, 0 rejections removed by val/non-null/data classes, 2 added (lateinit read, `==` on data class), 13 -> 4 unwritable + 9 opt-in null cases, and the generator's 24 m6 bins as the non-null/nullable mix (nullable-parameter 200 of ~2,907 Kotlin methods in seed 1). Not found: any existing computed number.

---------------------------------------------------------------------------------------------------
## (D) Open question 8, first data

PLAN.md section 16 item 8 (line 726): "Which Kotlin intrinsics appear in real code, and which can be no-ops under the manifest assumptions? (M6, M7)".
M6 part: docs/notes/kotlin-intrinsics.md (M6-T5; merged 816ad4625 2026-10-18; round 2 approved on 4d306882; branch gate green, record docs/notes/m6-t5-gate.md, m6-t5-continuation.md, m6-t5-round2.md; set review/M6-T5: 778 catalog checks, 96 lifter checks, 17 plants). Evidence date 2026-10-13 at 80ba0287; pinned kotlin-stdlib-2.4.20.jar (sha256 2226de46...e25f; Intrinsics.class sha256 e058fcae...3488).
The note's M7 column ("Seen in M7 libraries") is "none on record (M7 to fill)" for every row: **"real code" half belongs to M7; M6 supplies the fixture census and the classification.**

- Declared methods in Intrinsics.class: **46** (docs/notes/kotlin-intrinsics.md section 1; census class_method_count=46, method_rows=46; docs/notes/kotlin-intrinsics/census.txt, methods.tsv).
- Classification (section 2 and 3, 46 rows; my awk over the table's Class column): **3 modeled** (`checkNotNull(Object)V`, `checkNotNullExpressionValue(Object,String)V`, `checkNotNullParameter(Object,String)V`: L29's three signatures -> `check.nonnull`, NPE check kept; a no-op only at the checker when the value is established non-null under `nonnull(p)`/field proof, not by metadata), **1 adopted by M6-T1a's text** (`checkNotNull(Object,String)V`: L29's M6 row, lifted from M6-T1c), **41 rejected** (UNKNOWN_EXTERNAL, "R"), **1 owned by task 2** (`compare(II)I`, KU1's K row; `compare(JJ)I` stays rejected). **Zero additional "no-op under assumptions" admissions** ("No row is an additional no-op under assumptions admission: the counts are three modeled, zero additional no-ops, 41 rejected and one owned by task 2, plus one row adopted by M6-T1a's text"; sum 3+1+41+1 = 46).
- Standing conditions relied on: modeled/adopted rows rely on standing condition 1 (class resolves) and 2 (resolution and pinned behavior); rejected rows rely on none. Oldest stdlib with each: 1.0.0 for most; `throwJavaNpe` x2 from 1.3.60 (annotated 1.4); private helpers from 1.4.0; six boxed floating `areEqual` overloads from 1.1.0 (`@SinceKotlin("1.1")`) (docs/notes/kotlin-intrinsics.md section 4; history.tsv for 1.0.0, 1.0.7, 1.1.0, 1.3.50, 1.3.60-72, 1.4.0).
- Which appear in fixtures (census over built fixtures, `fixtures build --no-cache`: 3,138 class files = 733 kotlinc, 1,134 javac, 1,072 ECJ, 199 assembler; 1,884 built, token M5; wall 69.9 s): **1,305 direct call sites of Intrinsics**, 1,297 by kotlinc, 8 by the assembler, 0 by javac/ECJ.
  | descriptor | kotlinc | assembler | total |
  |---|---|---|---|
  | checkNotNullParameter(Object,String)V | 1,233 | 3 | 1,236 |
  | checkNotNull(Object)V | 43 | 2 | 45 |
  | checkNotNullExpressionValue(Object,String)V | 17 | 1 | 18 |
  | areEqual(Object,Object)Z (rejected) | 2 | 0 | 2 |
  | throwUninitializedPropertyAccessException(String)V (rejected) | 2 | 0 | 2 |
  | checkNotNull(Object,String)V (adopted) | 0 | 1 | 1 |
  | checkNotNullParameter(Object,String)Z (not a declared method; one assembler site, review/M3-T1c Refusals ldcOtherDescriptor) | 0 | 1 | 1 |
  Sum 1,305. So the three modeled checks are 1,233+43+17 = **1,293 of the 1,297 kotlinc sites (99.7%)**; the 4 others are the 2 `areEqual` (spec/UnsupStringSwitch) and 2 `throwUninitializedPropertyAccessException` (ownership/OwnKtLateinit, review/M4/KRejects). 41 of 46 declared methods have **no** site in any fixture ("none on record").
  Note the caveat in the note: counts identify the symbolic owner, not platform origin/link; fixtures are tests, not real code; the real-code count is M7's.
- Files: docs/notes/kotlin-intrinsics.md, docs/notes/kotlin-intrinsics/{census.txt, methods.tsv, sites.tsv, history.tsv, history-sources.tsv, Census.java, check.py, acceptance.txt, fixture-inventory.tsv}. Reviewer: docs/reviews/M6-T5.md (round 2 approved).
- Not found: any entry in docs/runs/M6.md for OQ8; nothing in decisions.md that states an answer. First data for M6-T7 to copy: the table above plus "no row can be a no-op by metadata alone; the checker drops a check only for a value already established non-null".

---------------------------------------------------------------------------------------------------
## Extra items M6-T7 asks for that I did not collect
- The table of every real bug found in M6 by component (lifter, structurer, checker, emitter, Kotlin reader, IR, Lean definition, untrusted) is not in docs/runs/M6.md; STATUS.md and docs/reviews/M6-*.md hold the findings (not read for this task).
- "Every table names its machine and, on NEW, its shape (C1-host item 5)": the deep/gate records above name lane T (nproc 4, cpuset 0,2,4,6, cpu.max 400000/100000, 12 GiB); the T1c/T2c/T4c/T4e activations ran on lanes L1/L2/S1 (not timed).
