<!-- M6-T7 appendix: read-only sweeps (two sonnet subagents, grep/sed over docs/reviews, docs/runs, STATUS.md, fixtures), 2026-10-23, worktree wt/M6-T7; counts approximate, hashes matched by commit subject where said. Machine: NEW (wy-home-dual), lane T. -->
# M6 real bugs by component (2026-10-13 to 2026-10-23)

Compiled from seven read-only sweeps (parts A to G, appended below in full; each has its own three tables: bugs / text gaps / flakes and set faults, rounds table, counts).
Row format everywhere: id | component | WRONG behaviour | found by | finding commit | repair commit ('not found' where the log did not tie one). Hashes were checked against git log by the sweeps but several repair commits were matched by subject, not by diff.
Part order: A = T1a..T1e; B = T2a,b,c,d,d-f1,f; C = T2g,T2h,T3a,T3b,T4a; D = T4b,T4b-f1,T4c,T4e,T5,T6,T6-act; E = F1,F2,F4..F7,G3,G4,G4-r,G5,G7; F = P1-f1,r12-f1,S1-f2..f4,flake*; G = gates/deeps/dry runs/STATUS/decisions sweep (overlaps with reviews are marked "also in review").

## 1. Summary counts of REAL BUGS by component (deduped across parts)

| component | bugs | which (task: finding) |
|---|---:|---|
| lifter (frontend/lift) | 7 | T1c F1 (L29 two-arg call ends extraction); T2f F1 (static field read as instance; unsound ACCEPT, model -56 vs JVM 200); T4c F1, F2 (join-to-node slot read from unwritten local); T2g F2, F3, F4 (PathIndex: module-descriptor path, byte-compare order, directory walk). Plus T2a step0 F3 (multi-release index, design-found, implemented by T2g) and T2d-f1 O8 (JvmVerifier.link trusts main-jar JVM; observation, unrepaired) |
| structurer (frontend/structure) | 0 | none found |
| checker (frontend/own) | 6 | T1b F1 (out-of-grammar type name accepted); T1e F1 (KN4 loop never settles); T4b F1 (test operand judged a use), F2 (field step carries declaring class: false AMBIGUOUS_PATH); G4 step0 r2 F1 (checker never ends on valid documents, repaired DF8/TB); U+0085 in UNKNOWN_EXTERNAL id (M5-N8, closed in T1b; found by test writer) |
| emitter (frontend/emit) | 4 | T4b F3, F4, F5, F6 (Lean package does not build: node-typed root stores / write-back / dead sibling arm) |
| Kotlin reader (frontend/kotlin) | 0 | none |
| IR (frontend/ir) | 0 | none |
| Lean definition (lean/AchatesExec*) | 0 | none |
| untrusted: frontend/jdkclosure | 11 | T2d F1..F7, T2d-f1 F1..F4 (renderer admitted/rendered what the pinned JVM does not) |
| untrusted: scan / cli | 8 | T2h F1..F4 (Scanner); G4 F1, G4-r F1, F3 (DocumentInput crashes); P1-f1 mw F1 (KotlinServer class path) |
| untrusted: generator | 11 | T6 F1..F8, T4c-gate recipe, T1c near-miss recipes (a7fe2ce44), T6-act data class hook |
| untrusted: mutation harness / patches | ~12 | T2g F1, T3b F1, F6 F1, F6 F2 (patches); G7 F1 (observer); P1-f1 mw F2 (MutationRows); flake3-f1 F1; flake7 F1; plus gate-found: errno read, flake3/5 stalls, S1-f3 Psi4 descriptors (some overlap the review rows) |
| untrusted: gate scripts / self-tests | ~12 | S1-f2 F2, F4, F7; flake6 F1..F5; R12 keys_rows (T1c step 4); flake2 premise; S1-f2/S1-f4 carries |
| untrusted: gradlew wrapper / memo keys | 5 | S1-f4 F1..F5 |
| untrusted: jvmrun census guard + runner | 9 | P1-f1 census F1 r1..r5, F2 r4 (guard gaps, "not soundness"), runner P1 part 7 (cut reply stored as pass), part 7b P6-P8 (workers stored wrong values) |
| untrusted: fixture/review tooling, tests | ~3 | F7 F2 (KD4 census tool ignored ACC_STATIC), M5-T2-f1 GeneratedMemoryTest OOM wrap, P1-f1 build census |
| TOTAL trusted (lift+own+emit) | 17 (+1 design-found, +1 unrepaired obs) | |
| TOTAL untrusted | ~71 | (approximate: overlaps between part G and reviews removed by hand, not exactly) |

Notable: NO gate, deep or dry run exposed a wrong answer of lifter/structurer/checker/emitter/Lean def. All trusted bugs came from reviewer rounds or the reviewer's step before round 1 (plus the test writer for U+0085). Dry-run mismatches were always headers or stale review-set readers (set faults).
Text gaps (no wrong code behaviour): 14 (A) + 12 (B) + 18 (C) + 11 (D) + 15 (E) + 4 (F) + 6 (G, partly overlapping) = ~74 rows; mostly step-0/text rounds of T1a, T2a, T3a, T4a, T4b-f1, G3, G4.
Flakes and set faults: 12 (A) + 7 (B) + 8 (C) + 18 (D) + 12 (E) + ~13 (F) + ~25 (G, overlapping) = ~70 rows before dedupe. Genuine task flakes: M6-flake (errno), flake2 (budget test premise), flake3 (trace probe stall), flake4 (Batch7 Thread.State window), flake5 (hsperfdata/M3-T12 stall), flake6 (gradle lock/M3-T12 stall), flake7 (kotlin jar filter), flake8 (M3-T1c Depth#cubeMiddle JIT/size), clang SIGSEGV (T4e deep), MutateCommandTest and ArraysRunTest lake race.

## 2. Review rounds rejected / approved per task (from the sweeps; step-0/text/set rounds included; counts differ a little between sweeps)

| trusted task | rejected | approved |
|---|---:|---:|
| T1a (design+text) | 4 | 2 |
| T1b | 1 | 1 |
| T1c | 0 (findings came in steps before r1 / after r2) | 3 |
| T1d | 0 | 1 |
| T1e | 1 | 1 |
| T2a (design+text) | 4 | 2 (3 with merge round) |
| T2b | 0 | 1 |
| T2c | 0 | 2 |
| T2d | 3 | 1 (r4, person allowed) |
| T2d-f1 | 4 | 1 |
| T2f | 1 | 2 |
| T2g | 2 | 1 |
| T2h | 2 | 1 |
| T3a (design+text) | 2 | 3 |
| T3b | 0 (F1,F2 from step before r1) | 2 |
| T4a (design+text) | 5 | 3 |
| T4b | 3 | 1 (r4, person allowed) |
| T4b-f1 | 2 (step 0) | 4 (step 0 r3, code r1, merge round...) |
| T4c | 2 | 2 |
| T4e | 0 (F1,F2 from steps) | 3 |
| T5 | 1 | 1 |
| T6 | 3 | 1 (r4) |
| T6-act | 1 | 1 |
| F1/F2/F4/F5/F6/F6b/F7 | 0/0/1/2/1/0/0 | 1/1/1/1/2/1/1 |
| G3/G4/G4-r/G5/G7 | 2/3/2/0/0 | 2/1/1/1/1 |
| P1-f1 / S1-f2 / S1-f3 / S1-f4 | 6/4/1/4 | 3/1/2/1 |
| flake3-f1 / flake6 / flake7 | 1/2/1 | 1/1/1 |
| r12-f1, flake-f1, flake2-f1, flake5, flake8 | 0 each | 1 each |

Caveats: counts depend on how step-0, text and "limited" rounds are counted. "Three rounds" rule: T2d, T4b, T6, G4-r, S1-f2, S1-f4, P1-f1 needed a person-allowed extra round.

---
# APPENDIX: the seven sweeps in full

---
# Part A: M6-T1a, T1b, T1c, T1d, T1e (reviews + docs/runs/M6.md T1c sections)

Hashes are short. "r" = review round. "step-before" = the reviewer's step before round 1 (not a numbered round). Only wrong CODE behaviour is in table 1.

## Table 1: real bugs (code)

| id | component | wrong behaviour | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-T1b | own (TypeClasses.classify) | A closed-tree node whose binary name is outside the ASCII grammar (e.g. `S-hape`, `S<U+0085>`) was made a model type and ACCEPTED, where ownership 3 says UNSUPPORTED_TYPE | review round 1 | d0162e070 | 71db5b375 |
| F1 r1 of M6-T1e | own (MethodAnalysis.loop, with ownership.md 1/4/5) | KN4's null-arm refinement made the loop transfer non-monotone; a ten-line Java loop (`while(a==null){... a=null}`) alternated between two heads until the 1,000,000-judgement limit and got no manifest | review round 1 | b99ed832b | e42c2a411 |
| F1 of M6-T1c | lift (Translator.intrinsic, TypeRows) | A call of an L29 two-argument signature (`checkNotNull(Object,String)` etc.) whose message was not an `ldc` text entry ended the whole extraction (exit 2, no document) instead of a refusal; callers with --closure too | step-before (list written after the code) | 23a0252b3 | 45a19b77f |
| R12 `keys_rows` (during M6-T1c step 4) | scripts/gate.sh (key-proof conformance reader) | Refused the baseline report with "unexpected conformance row" on the CLI's `no case file yet (14)` notice for main's 14 unsigned operations; R12 exit 1, so no gate could run. Main's, not this branch's | R12 / gate (builder-trusted step 4, then reviewer round 2 wait) | 6deb0e664 (review record; STATUS.md 1325 has the builder's) | not found |
| Near-miss recipes G0003, G0004 (during M6-T1c) | generator (NearMissPrograms, Kotlin recipes `null-elements`, `field-nonnull`) | The two Kotlin recipes (`fun probe(): IntArray? = null`; null into a nullable box field) were meant to be rejected but the new flags make them ACCEPTED; `NearMissCommandTest...` red. Stale recipe, no wrong product code | builder-trusted's lane-T prerequisite check | 4059c3b2a | a7fe2ce44 |

Notes on table 1:
- M6-T1d: no finding, no bug. M6-T1a: no code existed (design and text only; see table 2).
- The G0003/G0004 row could also go in table 3 (a stale test recipe after a rule change); I kept it here because the generator is untrusted tooling that produced programs with the wrong expected verdict.
- Dry run (`docs/runs/M6.md` "M6-T1c — dry run"): its one mismatch is a set fault (table 3). "Activation" found none. Affected deep first run: red from a set (table 3). Second run: green.

## Table 2: text gaps (spec/plan/docs text; no wrong code behaviour)

| id | component | gap | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 step0 r1 of M6-T1a | ownership.md / plan KN4 design | KN4 as designed took no method that tests, dereferences or `!!`s a nullable parameter or field (maybe-null "unusable" at the join, dup;ifnull copies) | step 0 round 1 | 8f2c8b924 | b51376e36 |
| F2 step0 r1 of M6-T1a | plan KN4 / ownership 5.1 | "What nullable changes" left out the caller's binding of a nullable result (soundness: a `Ref(A(s))` fresh root bound for a result that may be the callee's own, leak in `outer`/`inner`) | step 0 round 1 | 8f2c8b924 | b51376e36 |
| F3 step0 r1 of M6-T1a | plan KN1/KN2 | Context parameters are not among KN1's values and KN2's order (context, extension receiver, value params) was wrong for them | step 0 round 1 | 8f2c8b924 | b51376e36 |
| F1 step0 r2 of M6-T1a | plan KN4 (d) | A store of `null` into a nullable field was no write of the slot, so a method reading the old object through a tested local would be accepted and wrong (soundness, design level) | step 0 round 2 | d56803d73 | 2237e9ecb |
| F2 step0 r2 of M6-T1a | plan KN2 table | `Array<T>` to `[`+T false where T is scalar/unsigned (kotlinc boxes the element); the guard then refuses the member and its other flags | step 0 round 2 | d56803d73 | 2237e9ecb |
| F3 step0 r2 of M6-T1a | plan KN2 | Value-class sentence false where kotlinc boxes the value class (nullable over primitive, array element, type argument) | step 0 round 2 | d56803d73 | 2237e9ecb |
| F4 step0 r2 of M6-T1a | plan KN1 | Setter list assumed `setterParameter` present; the library gives none for a default setter, so the arity guard refuses every default setter | step 0 round 2 | d56803d73 | 2237e9ecb |
| F1 text r1 of M6-T1a | ownership.md 6.2 | The inventory of parts the rules move omitted parts on record (e.g. review/M4 KRHold#<init>, OwnNullFieldSetter, OwnNullReturn) and called two moved parts unchanged controls | text round 1 | 1548d2e85 | 9c840cefd |
| F2 text r1 of M6-T1a | plan scope (M5-T11 notes) | M5-T11's notes neither in the diff nor mentioned (wording and scope only) | text round 1 | 1548d2e85 | aeb6b75a3 (architect decision "M6-T1a, M5-T11's notes") |
| F1 text r2 of M6-T1a | ownership.md 6.2 | Repair's stated search never read `.tsv`; `review/M5-F3a/expected/plant.tsv` pins two maybe-null uses (`useMaybeTested`, row 60 and one more) that section 4 admits | text round 2 | 96ce95563 | 206efe6ed |
| F1 step-before of M6-T1e | ownership.md 6.1 | The `nonnull-params` and `callee-models` REJECT rows cited parts (OwnMaybeNullUse, OwnCalleeRejected g/h) that sections 4/5.1 now ACCEPT; review/M4-T3b 38 FAIL | reviewer step before round 1 | d08a82331 | f6863790e |
| F2 of M6-T1c | docs/naming.md (E2) | No spelling of E2's boundary Lean line and no `maybe<n>` temporary; Reemit4 threw on OwnNullReturn and review/M4 KRejects (`--deep` check 7 red) | step-before; judged round 1 (open), still open round 2 | 23a0252b3 | bfbb76bfa |
| F4 of M6-T1c | ownership.md 6.1 | Row `field-nonnull REJECT` cited `OwnNullFieldSetter.kt`, which flags moved to REJECT ALIAS_STORE (params-borrowed); review/M4-T3b red | reviewer sweep before round 1 | 3a8caeff9 | da5f0e096 |
| F5 of M6-T1c | docs/naming.md (E2 write-back, E3) | No Lean form for E2's conditional write-back to an M(p) argument (`passFill`, `fillField`); Reemit4 threw on M6WriteBack. E3's placeholder line also unlisted (O1 of M6-T1e) | after round 2 (reviewer's F2 step) | 5f7b8e966 | ecfa918a5 |

Not counted: O14 and O16 of M6-T1e (join cost grows with the square of a copy group; section 1's "cannot make the checker run for hours" fails at 4,000 copies; the reviewer left it as an observation for the person). O5 of M6-T1b (four-component `mv`). O2 etc. in T1a/T1d "read, not a finding".

## Table 3: flakes and set faults (review sets, fixtures, stale pins, stale test tooling)

| id | component | fault | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| reads of review/M6-T1a | review set M6-T1a `reads` | `reads` omitted the 12 files `tools/inventory.py` opens, so a `cli loaded` set in the gate's copied world saw 24 MISSING parts (passed from checkout 10-13) | gate (10-18 merge gate) via triage hand-off | 41e3b943a | 44b9e0679 |
| M6-T5 check 3 javap path (seen in M6-T1a gate) | review set M6-T5 + docs/notes/kotlin-intrinsics | The committed javap disassembly's first line carries the absolute jar path of `wt/M6-T5`; `cmp` fails in any other worktree | gate (same run) | 44b9e0679 (recorded under Needs a human) | 16051c05a |
| B1 of M6-T1e | mutation/patches (20 java-patch mutants) + review/M3-T18, M4-F4, M5-F3a, M5-F3b | 20 patches no longer apply to the branch's MethodAnalysis/State/Binding; four sets red | reviewer step before round 1 | d08a82331 | c12d4ad6e (re-base), re-pins cec781a22 |
| F3 of M6-T1c | mutation/patches `lift-const-d4-all-fields-not-fixed` | Patch hunk at `// The run is fixed.` stale after the lifter edit; review/M3-T18 and M5-F3b (Plant6) red | step-before; gate (4c29b73ee) red | 23a0252b3 (gate stop 617036b75) | e8afd2a6a (pins 3a8caeff9) |
| stale KRejects evidence of M6-T1c | tests/fixtures/expected/evidence KRejects | Saved result still REJECT/NULLABLE_FIELD for `KRHold#<init>` (now ACCEPT); `evidence --all` FAILED, 1 stale of 1,956 | gate | 150103999 | 72f8b3411 |
| four Kotlin headers of M6-T1c | fixtures (OwnNullReturn, OwnKtNullableField, FieldDefaults, OwnNullFieldSetter) | Headers still said the flagless verdicts; review/M3-T3c check 3 (4 failures) and M3-T6 red | step-before | 23a0252b3 | 1351b42c4 (+ results b17b018af) |
| M6-F1, M6-F2, M6-F4 (dry run mismatch 1) | review sets | Pinned the pre-activation state (waiting lines for group N, no goldens); fail by design at activation | dry run | 5c077555b | ec7b3a286 |
| O1 of M6-T1c | review/M1-S1 `Reemit`, review/M4-T4a `Reemit4` | Reader's head list omitted S* marker methods (e.g. `KRPair#copy$default`); main's `make deep` red at review/M3-T4a check 1 and 7 since M6-T3b | round 2 | f2b9a2041 | 5f7b8e966 |
| O2 of M6-T1c | review/M1-S1 `Reemit.typeClasses` | Predated ownership 3's class-name guard; goldens of M6-F5's UnsupClassNameGrammar differ in 2 packages in `--deep` (main red since M6-F5 merge) | round 3 | d9330f10c | d9330f10c |
| review/M6-F5 and M4-T2a after activation | review sets M6-F5 (catalog9.py), M4-T2a (goldens4.py) | Expected waiting lines for UnsupNelDetail after the activation removed them; M4-T2a's prototype wrote raw U+0085 where manifests have U+FFFD; affected deep red at `review fixtures: M6-F5` | affected deep (first run) | c729c3be4 | 005329c44 (second deep green 22dea1f99) |
| M5-F4/M5-T2a pin of U+0085 | review/M5-T2a probes pin | Pin of the checker's raw U+0085 detail stale with the sanitizer (N8) | reviewer step before M6-T1b round 1 | 8c81d120f | 8c81d120f |
| merge-order stop of M6-T1c (step 1 after M6-T3b) | hook / process | `make t0` at main's KRejects.kt failed at `diff --affected` (KRPair not in value table) before M6-T3b's code merged; not a code bug | reviewer merge step | d00852b0c | b7ed1e9c8 (option (a)) |

## Rounds per review file

| file | rejected | approved | detail |
|---|---|---|---|
| docs/reviews/M6-T1a.md | 4 | 2 | step 0 r1 rejected, r2 rejected, r3 approved; text r1 rejected, r2 rejected, r3 approved |
| docs/reviews/M6-T1b.md | 1 | 1 | r1 rejected (F1), r2 approved |
| docs/reviews/M6-T1c.md | 0 | 3 | r1, r2, r3 approved; its findings F1 to F5 came from the reviewer's step before round 1 and after round 2, and were repaired before approval |
| docs/reviews/M6-T1d.md | 0 | 1 | r1 approved, no finding |
| docs/reviews/M6-T1e.md | 1 | 1 | r1 rejected (F1), r2 approved; step-before findings F1 (text), B1 |

## Per-component counts

- Table 1 (code bugs): own 2, lift 1, scripts/gate 1, generator 1. Total 5.
- Table 2 (text gaps): 14 (T1a 10, T1e 1, T1c 3).
- Table 3 (set faults and flakes): 12.

---
# Part B: M6-T2a, T2b, T2c, T2d, T2d-f1, T2f

Scope: docs/reviews/M6-T2a.md, M6-T2b.md, M6-T2c.md, M6-T2d.md, M6-T2d-f1.md, M6-T2f.md, and docs/runs/M6.md sections for T2c dry run, T2c affected deep, T2f dry run, T2b affected deep. Read-only; nothing run.

Note on M6-T2a: this is a design and text review (the code was not yet written). Its findings are false claims in the design/text. Only F3 of step 0 round 2 describes wrong behaviour of existing code (the class-path index), so it is the only one counted as a bug.

## Table 1: real bugs (wrong behaviour of code)

| id | component | wrong behaviour | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-T2d | frontend/jdkclosure (reach roots, ModelRoots.reach) | The reach rendered 11 roots; trusted calls (L29's 4th signature, KS4's 5 classes) were left out, so a changed pin loading a class reflectively there showed nowhere (94 methods, expected 104) | review round 1 | 92d4f9d92 | 57b40d48a (round 2 holds) |
| F2 r1 of M6-T2d | frontend/jdkclosure (JdkImage nest attributes, memberAccessible) | NestHost/NestMembers were read from a 52.0 class file; a private call was admitted where the pinned JVM throws IllegalAccessError | review round 1 (plant nest52) | 92d4f9d92 | 57b40d48a |
| F3 r1 of M6-T2d | frontend/jdkclosure (KotlinReach census) | An ldc of a CONSTANT_Dynamic counted as nothing; a bootstrap calling Class.forName left dynamic sites=0 and reflective-loaders=0 | review round 1 (plant condy) | 92d4f9d92 | 57b40d48a |
| F4 r1 of M6-T2d | frontend/jdkclosure (KotlinReach.call) | The reflective-loader census matched the spelled owner java/lang/ClassLoader; a SecureClassLoader.loadClass call was not counted | review round 1 (plant loader-subclass) | 92d4f9d92 | 57b40d48a |
| F5 r2 of M6-T2d | frontend/jdkclosure (class resolution of G) | A name the image lacks was read from the jar whatever its package; uintCompare calling javax/swing/Foo or java/lang/Foo was admitted, the JVM throws NoClassDefFoundError | review round 2 | bf48e0062 | 4b4bbba13 (round 3 holds) |
| F6 r2 of M6-T2d | frontend/jdkclosure (jar classes G reads) | A jar class the pinned JVM cannot derive or link (66.0, final/sealed supertype, cycle, verify error) was taken as defined; the row was admitted, the JVM ends in a LinkageError | review round 2 | bf48e0062 | 4b4bbba13 |
| F7 r3 of M6-T2d | frontend/jdkclosure (ClosureListing.nestHost) | The nest host a 55.0 jar class names was never derived; if the JVM cannot (66.0, final superclass) the call throws IllegalAccessError yet the row was admitted | review round 3 | 0b4e5632a | 13661b3ef (round 4 approved) |
| F1 r1 of M6-T2d-f1 | frontend/jdkclosure (JdkImage.header, LibraryRoots) | A jar class whose name an image module outside the boot layer holds (jdk.jcmd Jps) was read from the image; the trusted constructor left the reach and the render did not stop | review round 1 | 13396d9d2 | 1e7261eee |
| F2 r2 of M6-T2d-f1 | frontend/jdkclosure (JarLinker boot packages) | F1's stop read the renderer's own ModuleLayer.boot(); with --add-modules the shadowing jar class rendered silently again (also O5: row admitted under --limit-modules=java.se) | review round 2 | 8ddbdb878 | a84636ae7 |
| F3 r3 of M6-T2d-f1 | frontend/jdkclosure (JarLinker.link) | The link ran in the renderer's JVM; --add-exports/--add-opens/--patch-module admitted row 46 for a class the program's class-path run cannot link (IllegalAccessError, ICCE) | review round 3 | 762c79324 | 0012400da |
| F4 r4 of M6-T2d-f1 | frontend/jdkclosure (RendererArguments, link) | A main jar's manifest (Add-Exports, Add-Opens, Launcher-Agent-Class), an argfile or _JAVA_OPTIONS hid the launch; row 46 admitted while the program's run fails to link | review round 4 | e210add68 | 4f2b98f7a (link in a child JVM; round 5 holds) |
| F1 r1 of M6-T2f | frontend/lift (CallRanges.inRange, L19 d / 3.2.3 rule 7) | The `field` place read the first field of that name, static ones included; a static/instance pair of one name gave a run-stopping invalid document and an unsound ACCEPT (model -56, JVM 200) | review round 1 | b2ae9a549 | ecb9dbc9d |
| F3 r2 of M6-T2a (step 0) | class-path index (PathIndex/ClassPath.addClass) vs P2k design | The index read a multi-release jar as root entries only; a versioned Intrinsics under META-INF/versions/ passed P2k and the JVM ran it (inR(5)=false, touch(null)=1). Existing main code; design-found | step 0 round 2 | 481b55308 | e99564470 (design); implemented by M6-T2g (merge 84b6139d4) |
| O8 of M6-T2d-f1 | frontend/lift JvmVerifier.link (trusted) | Trusts its JVM by input arguments only; run from a main jar with Add-Exports it gives LINKED where the class-path run gives NOT_LINKED. Observation, left for the person; no repair task found | review round 4 (by hand) | e210add68 | not found |

## Table 2: text gaps (no wrong code behaviour)

| id | component | gap | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-T2a step 0 | KU3 text/design | Carried G's by-construction claims to the standard-library roots, which the JVM does not give (unit-defined kotlin.jvm.internal.Intrinsics runs); no choke point. Code was sound | step 0 round 1 | 25eea7f7c | 534e18233 (P2k) |
| F2 r1 of M6-T2a step 0 | KU1 text | "No UnsignedKt helper appears" is false (UByte compare uses Intrinsics.compare, ranges use uintCompare); Intrinsics.compare has two owners (KU1, KI1) | step 0 round 1 | 25eea7f7c | 534e18233 |
| F4 r2 of M6-T2a step 0 | KU1 table | A reversed until range writes URangesKt.until/reversed, outside the 14; the closed list did not say ranges must be written in place | step 0 round 2 | 481b55308 | e99564470 |
| F5 r3 of M6-T2a step 0 | KU3/KU5 placement | Standing condition 2 does not reach a program-defined shadow Intrinsics that behaves as pinned and writes elsewhere (g(new int[0])=99 vs model 7); went to the person | step 0 round 3 | cfdd810cb | 8b24cf106 (person's sentence) |
| F1 r1 of M6-T2a text | ir-spec 2.6 CP4 | CP4 said the JVM matches no backslash entry; JVMS 4.2.1 allows it (S26 would have stopped) | text round 1 | 31d5529ef | 2e6e56ad6 |
| F2 r1 of M6-T2a text | rule 3(c) inventory | Missed eleven written constructs the class-path rules read | text round 1 | 31d5529ef | 2e6e56ad6 |
| F3 r1 of M6-T2a text | validator section number | Took 10e from a text merging before it; unsigned-flag rule double-claimed (should be KN5/V-FLAG-1) | text round 1 | 31d5529ef | 2e6e56ad6 |
| O1 of M6-T2a merge round | KU3 text | Edge from an image class to a jar name: text resolves it from the jar where the JVM fails; no image class of the pin does. Observation | merge limited round | b60c5c53a | not found |
| O1 r1 of M6-T2f | ir-spec 2.6.1 (observation of D-f1 r1) | KS4 sentence omits that the class must be writable (World.canWrite). Nothing left out of the reach | M6-T2d-f1 round 1 | 13396d9d2 | not found |
| O9 of M6-T2d-f1 | LinkProcess javadoc | Says the version check covers the child's java; checkedTool does | round 5 | 4467c74f3 | not found |
| O2 of M6-T2c | 10g wording | "Each non-void call remains the whole value of an assign" read alone forbids 3.3's dropped result | round 2 | 5aaa1ec4f | not found |
| O2 of M6-T2b | naming.md | M5 sealed count (116, seven probes) not updated to 130, ten | round 1 | 1cdb48024 | not found |

## Table 3: flakes and set faults

| id | where | what | found by | commit | repair |
|---|---|---|---|---|---|
| review/M3-D2spike stale | reviewer set | Library check admitted only five Jdk namespaces; lane-T gate on 007a83e1c was red (42 problems, 21 checks) on the new Jdk.Kotlin. Rule kept by Kotlin.lean | gate | 121eea6f4 | 24ee6ea29 |
| review/M6-T2d does not compile on T2d-f1 | reviewer set | Probe6d calls removed ModelRoots.reach(); run.sh lacks lift/ir/kotlin class paths. Ported by the reviewer | builder's request | 13396d9d2 | 13396d9d2 |
| two plants masked in review/M6-T2d | reviewer set | revert-F2 and no-wrong-name-stop showed no failure because the lifter reader stopped first (O3); two new unparsed plants | round 1 | 13396d9d2 | 13396d9d2 |
| MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate | root Gradle command (T2b) | Stop outside the task, "occurrence 2", delayed round 1 | builder, item 11 | 2c26da3f5 | not found |
| lake race in ArraysRunTest | root Gradle command (T2d-f1) | Run 1 stopped on the lake race, run 2 exit 0 | builder | 9fd876acd | rerun |
| T2b affected deep stopped at its checks | triage (T2b) | Main was not an ancestor of the head; log kept | triage | 0161cafa5 | 40749a44b |
| gate over budget only | T2b, T2c, T2f, T2d-f1 | Budget-only failures counted green by rule | gate | none | none |

The T2c and T2f dry runs and the T2c and T2b affected deeps found no mismatch and no red row. M6-T2a's six pins and the other brought pins moved by the text (a designed change), so they are not set faults.

## Rounds per review file

| file | rejected | approved | note |
|---|---|---|---|
| M6-T2a | 4 | 2 | Step 0: r1, r2, r3 rejected (F1 and F2; F3 and F4; F5, to the person). Text r1 rejected (F1 to F3), text r2 approved, merge limited round approved (3 approvals counting the merge round) |
| M6-T2b | 0 | 1 | Two waits with no verdict |
| M6-T2c | 0 | 2 | Step before round 1 had no finding |
| M6-T2d | 3 | 1 | F1 to F4, F5 and F6, F7; round 4 approved after the person allowed it |
| M6-T2d-f1 | 4 | 1 | F1, F2, F3, F4; round 5 approved |
| M6-T2f | 1 | 2 | F1 in round 1; rounds 2 and 3 approved |

## Counts by component

| component | bugs |
|---|---|
| frontend/jdkclosure (untrusted) | 11 (F1 to F7 of T2d, F1 to F4 of T2d-f1) |
| frontend/lift (trusted) | 2 (F1 of T2f; O8 of T2d-f1, unrepaired) |
| class-path index (PathIndex) | 1 (design-found, repaired by M6-T2g) |
| Total | 14 |
| text gaps | 12 |
| flakes and set faults | 7 |

---
# Part C: M6-T2g, M6-T2h, M6-T3a, M6-T3b, M6-T4a

Sources: docs/reviews/M6-T2g.md, M6-T2h.md, M6-T3a.md, M6-T3b.md, M6-T4a.md; docs/runs/M6.md sections "M6-T3b dry run", "M6-T3b affected deep", "M6-T2g affected deep"; git log. Both affected deeps are green (no red row, nothing to record). The dry run is the only run-record source of findings.

## Table 1: real bugs (wrong behaviour of code)

| id | component | wrong behaviour | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 of M6-T2g (step before round 1) | mutation (untrusted): java-patch `lift-cf3-checks-used-classes-only` | After the class-path index (CP1-CP4) was added, the patch planted its CF3-scope bug in `World`, where nothing parses classes any more. The mutant changed nothing and review/M5-F3b was red. | reviewer step before round 1 (planting check) | ed9f429fe | bf70b0816 |
| F2 r1 of M6-T2g | frontend/lift `PathIndex.add` | A module descriptor at a non-binary path (`p/q.A.class`, `p.q/A.class`) took the name `p.q.A`. The real `p/q/A.class` was left out, so a false leaf was ACCEPTED while the JVM defines the subclass. | review round 1 | f408184bb | e2d3bd73a |
| F3 r1 of M6-T2g | frontend/lift `PathIndex.create` | The pin's byte comparison read later elements before earlier ones were inspected. An unreadable file of the pinned jar's size ended the run with a stack trace instead of the first element's CP4 stop. | review round 1 | f408184bb | e2d3bd73a |
| F4 r2 of M6-T2g | frontend/lift `PathIndex.directory` | The directory walk finished before any inspection. A link loop or an unlistable subdirectory ended the run with an I/O stack trace, ahead of an earlier CP4 stop. | review round 2 | 30f7c6d61 | 9b9b99ab1 |
| F1 r1 of M6-T2h | frontend/cli `Scanner.rootsOfDirectory` | A nested genuine `module-info.class` rooted a unit at its own directory. The plain unit split, and the scan ACCEPTED an entry that extract rejects (a false leaf). | review round 1 | 1c31ef8b8 | 629ef0743 |
| F2 r1 of M6-T2h | frontend/cli `Scanner` discovery | With `FOLLOW_LINKS`, a link loop threw out of `Scanner.units`. The scan crashed with exit 1 and no report instead of stopping only that unit (exit 2). | review round 1 | 1c31ef8b8 | 629ef0743 |
| F3 r2 of M6-T2h | frontend/cli `Scanner` discovery | A directory discovery cannot read (mode 000) ended the whole scan with no report. The index would stop only that unit, so healthy units got no verdict. | review round 2 | a77cb5e90 | d77aff80c |
| F4 r2 of M6-T2h | frontend/cli `Scanner` roots | `normalize()` folded `link/..` lexically, so a unit searched a directory not on the class path. The scan gave false ACCEPTED where extract gives REJECTED. | review round 2 | a77cb5e90 | d77aff80c |
| F1 of M6-T3b (step before round 1) | mutation (untrusted): java-patch `lift-const-d4-loader-defines-classpath` | The rewritten patch defined only analysed classes, so the std-lib and JDK-named classes of the class path were missing. It did not plant its entry's bug, and review/M5-F3b `d4std` plus M3-T18 were red. | reviewer step before round 1 (planting check) | 82206239e | d6f0373a1 |

## Table 2: text gaps (docs, plan text, notes; no wrong code behaviour)

| id | component | wrong claim in the text | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 step0 r1 of M6-T3a | plan/M6-tasks KD2 | The companion production cannot run under L38.4's loader as written (`new D$Companion` gives `NoClassDefFoundError`), so the form admits nothing. | step 0 round 1 | 89a773601 | 933bdb71d (redesign) |
| F2 step0 r1 of M6-T3a | plan KD2 | No class-file version clause on `D$Companion`, though D4's reason to refuse major 50 applies to it. | step 0 round 1 | 89a773601 | 933bdb71d |
| F3 step0 r1 of M6-T3a | plan KD4 / plan/M6.md | KD4 claims generated `hashCode` is refused, but no rule refuses it. It is refused only by missing JDK rows (`UNKNOWN_EXTERNAL Integer.hashCode`). | step 0 round 1 | 89a773601 | 933bdb71d |
| F1 r1 of M6-T3a text | docs/ir-spec 10e | Two violation patches (V-MARK-2, V-CALL-1) have one extra `}` and are not JSON. | text round 1 | 75af91c9 | d87a59dbe |
| F2 r1 of M6-T3a text | docs/naming.md | The example names the helper `p.A.d_default`. "Names" rule 2 and the product give `p.A.«d$default»`. | text round 1 | 75af91c9 | d87a59dbe |
| F3 r1 of M6-T3a text | docs/notes/m6-t3a-text.md | The fixture inventory of rule 3 (c) misses four fixtures whose constructs KD4 reads. | text round 1 | 75af91c9 | d87a59dbe |
| F2 of M6-T3b (step before round 1) | docs/ownership.md 8 "Callees" (M6-T3a's text) | The text says an ordinary lifted method outside S\* is rejected with the closure's reasons. The product, 1,956 goldens and M3-T3c do not, and 47 manifest entries would move. | reviewer step before round 1 | 82206239e | e8e06ba43 (decision commit 82b47dc66) |
| F1 step0 r1 of M6-T4a | plan KS1 (c) | The constructor form refuses every kotlinc hierarchy with a nested sealed class (`aconst_null` into the marker constructor). | step 0 round 1 | 23ac9657f | b04bc5739 |
| F2 step0 r1 of M6-T4a | plan KS1 (a) | An empty `PermittedSubclasses` list is a closed hierarchy with no leaf. HotSpot treats it as not sealed. | step 0 round 1 | 23ac9657f | b04bc5739 |
| F3 step0 r1 of M6-T4a | plan KS2/KS3 | A sealed interface root admits an `Object` (the verifier checks nothing against interfaces). No promise word excludes it, so KS4's unreachable arm is reachable. | step 0 round 1 | 23ac9657f | b04bc5739 |
| F4 step0 r2 of M6-T4a | plan KS2.5 | The call of a dropped delegation (and its chain) is not required to be linked. `IllegalAccessError` or `NoSuchMethodError` inside the dropped chain is missed. | step 0 round 2 | b1f3e705b | 550c3a912 |
| F5 step0 r2 of M6-T4a | plan KS1 (b)/(d) | "Node" is defined through itself, so the least solution has no intermediate node and kotlinc's `M` is refused. | step 0 round 2 | b1f3e705b | 550c3a912 |
| F6 step0 r3 of M6-T4a | plan KS1 validator bullets | The four bullets admit a super cycle, an empty list, or a final or interface marked as a node. Not a union of closed trees. | step 0 round 3 | 74b7a8446 | 2683ea7bc |
| F7 step0 r4 of M6-T4a | plan KS1 (c) record reading | The record reading exempts the listed root, so the "six checks are the rule" claim is false on documents (a root listed by its own tree). | step 0 round 4 | 38e6c6058 | 8dcd6a195 |
| F1 r1 of M6-T4a text | docs/ir-spec 7.3 / 7 | 7.3 moves every refused `instanceof` from step 1 to step 3, changing four goldens and two pins that the text does not name. | text round 1 | 8789381bc | 8628740cf |
| F2 r1 of M6-T4a text | docs/ir-spec 7.3 | A call to a method declared on a node is given to lifter step 4. By 7.1 and `callee-models` it is the checker's. | text round 1 | 8789381bc | 8628740cf |
| F3 r1 of M6-T4a text | docs/naming.md | The node-operand test and projection are worded with a strict "below", giving the wrong value on the section's own example. | text round 1 | 8789381bc | 8628740cf |
| O1 r1 of M6-T2h (observation, corrected) | docs/scan.md 2 | "root-only view of a multi-release jar" states today's index, which CP1 replaces with a stop. | review round 1 | 1c31ef8b8 | 629ef0743 |

## Table 3: flakes and set faults (review-set, fixture, stored-evidence faults; not product bugs)

| id | component | fault | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| Mismatch 1 of M6-T3b dry run | fixtures (test writer): `OwnKtDataCopyArray.kt` `dup` header | The header said `REJECT UNKNOWN_EXTERNAL` (written when `copy$default` was refused). With L40 the manifest says `NULL_ELEMENTS`. | dry run | dcd3f6281 | e1e4c11dc |
| Mismatch 2 of M6-T3b dry run | review/M3-R2 `Canon2.java` | The PARAM order table lacks the `kind` member that ir-spec 2.3 allows. Throws once the sample reaches a marker parameter. | dry run | dcd3f6281 | 85053ee80 |
| Mismatch 3 of M6-T3b dry run | review/M6-T3a `kd4-census.txt` | The census pin (10 entries) predates the activation, which adds 12 REJECTED entries. | dry run | dcd3f6281 | 85053ee80 |
| Mismatch 4 of M6-T3b dry run | review/M6-F2 section 5 | The set pins the pre-activation state (waiting lines, no goldens for group D). The activation changes it by design. | dry run | dcd3f6281 | 85053ee80 |
| Stored evidence of `kotlinc/kotlin/spec/KtStaticCompanion` (M6-T3b) | stored evidence, tests/fixtures/expected | The stored result stayed REJECT/CLINIT_SIDE_EFFECT after the header moved to ACCEPT, so the first gate stopped. | builder's own (lane-T gate) | record in 4b1f24bc6 | 8ecbf2f14 |
| Stored evidence of `kotlinc/review/M4/KRejects` `copyDefault` (M6-T3b) | stored evidence | The stored result stayed REJECT/REJECTED after the header became ACCEPT. `evidence --all` failed the lane-T gate on 4b1f24bc6. | builder's own (gate) | ae91d8a80 | 0f0b11001 |
| Gate deadlock before M6-T3b round 1 | review/M5-F3b, M6-T3a, M4, M3-T18 pins | Red on F1 and F2 until their repairs. No gate could be green before the repairs, so round 1 waited twice. This is a consequence of Table 1 F1 and Table 2 F2, not a separate fault. | reviewer (round 1 waits) | 8cc5c6ec1 | none (F1, F2 repairs) |
| Pre-repair sets red on the M6-T2g branch | review/M5-T1-f2, M5-F3b-f3, M4-T2a, M6-T2a | Pins of the old index were moved to the text's stops. The M6-T2a set was red on the branch until the merge of main. | reviewer step before round 1 | ed9f429fe | 5b2ca76b2 (M5-F3b); 68a914c07 and a84e6e509 (M5-T1-f2 merge) |

## Rounds table

A step's "rejected" means findings were filed (a step before round 1, or a design or text round).

| file | rounds rejected | rounds approved | notes |
|---|---|---|---|
| M6-T2g | 2 (r1: F2, F3; r2: F4) | 1 (r3) | F1 came from the step before round 1. |
| M6-T2h | 2 (r1: F1, F2; r2: F3, F4) | 1 (r3) | |
| M6-T3a | 2 (step 0 r1: F1-F3; text r1: F1-F3) | 3 (step 0 r2; text r2; limited merge review) | All findings are plan or text. |
| M6-T3b | 0 rejected rounds | 2 (r1, r2), plus the step-before-round-1 findings F1 and F2 | Steps (3) and (4) found nothing. |
| M6-T4a | 5 (step 0 r1: F1-F3; r2: F4, F5; r3: F6; r4: F7; text r1: F1-F3) | 3 (step 0 r5; text r2; limited merge review) | All findings are plan or text. |

## Per-component counts

| component | real bugs | text gaps | set faults |
|---|---|---|---|
| frontend/lift (PathIndex) | 3 (T2g F2, F3, F4) | 0 | 0 |
| frontend/cli (Scanner) | 4 (T2h F1-F4) | 1 (T2h O1) | 0 |
| mutation patches (untrusted) | 2 (T2g F1, T3b F1) | 0 | 0 |
| plan/docs text | 0 | 17 (T3a 6, T3b 1, T4a 10) | 0 |
| review sets, fixtures, stored evidence | 0 | 0 | 4 dry-run mismatches, 2 stale evidence results, 2 set-state notes |
| frontend/ir, structure, own, emit, kotlin, Lean | 0 | 0 | 0 |

Totals: real bugs 9 (lift 3, cli 4, mutation 2); text gaps 18 (17 plan or docs findings plus the corrected T2h O1); set faults 8 rows.

---
# Part D: M6-T4b, M6-T4b-f1, M6-T4c, M6-T4e, M6-T5, M6-T6, M6-T6-act

Hashes are short (9 chars). "Finding commit" is the commit that recorded the finding (the reviewer's round or step commit). "not found" means I did not find it. Sources: docs/reviews/M6-T4b.md, M6-T4b-f1.md, M6-T4c.md (+dir), M6-T4e.md, M6-T5.md, M6-T6.md, M6-T6-act.md, and the four docs/runs/M6.md sections.

## Table 1. Real bugs (wrong behaviour of code)

| id | component | wrong behaviour (one line) | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-T4b | own (Exprs.forEachTag) | Checker judged a `test` operand as a use, so a maybe-null or two-path local under a test was rejected (NULL_ELEMENTS/AMBIGUOUS_PATH); text accepts | reviewer step before round 1 (counted in round 1) | 925b95609 (step), 3442c5911 (r1) | d515b955b |
| F2 r1 of M6-T4b | own (PathStep.Field) | Field step carried its declaring class, so `x.w` and `y.w` joined as two paths: AMBIGUOUS_PATH on an accepted-by-text join (b20) | reviewer step before round 1 | 925b95609, 3442c5911 | d515b955b |
| F3 r1 of M6-T4b | emit (Heap/Translator) | Fresh assign-call root typed as the node, so a narrowed value moved into a field stored `Option S` into an `Option A` slot: Lean package does not build | review round 1 | 3442c5911 | d515b955b |
| F4 r1 of M6-T4b | emit (Translator.writeBack) | Call write-back through a local of a non-tree type under a node-typed root did putfield on the node's inductive: package does not build | review round 1 | 3442c5911 | d515b955b |
| F5 r2 of M6-T4b | emit (descent, regression of F2 repair) | Dead sibling arm: descent by the root's concrete class hit a field only the sibling declares: internal error in `achates lean` or lake build failure | review round 2 | a6a33d17c | bc336339e |
| F6 r3 of M6-T4b | emit (Translator.store/Flow) | Store in a dead sibling arm moved the root's variable at its own type, not the narrowed local's value: lake build fails (A into a B field) | review round 3 | bf000772b | 951c77ca2 |
| F1 r1 of M6-T4c | lift (TypeAnalysis join / Translator.storeReference) | A slot joined to a node (L30) was loaded from a local no store on the path wrote: run stopped, V-USE-2 invalid document, or a stale value gave a wrong accepted model | review round 1 | 9ae98303c | 633f2297d |
| F2 r2 of M6-T4c | lift (Translator entry) | Parameter slot (this included) joined to a node was read from a local the entry never wrote: lifter's own validator stopped the run (V-USE-2) | review round 2 | c2bba63cb | 8a705c137 |
| gate red before r1 of M6-T4c (generator sealedIf/sealedWhen) | generator (M6Programs hierarchy methods) | Generated hierarchy methods called through a three-path node local: AMBIGUOUS_PATH at every activation once the lifter reaches the join (main's recipe was unmodelable) | lane-T gate (review/M6-T6 step 9), read by reviewer | e4bc39cdb | b9f6a1fc6 |
| F1 r1 of M6-T6 | generator (M6Programs sealedIf) | Recipe narrowed (cast to Pair) on the jump edge of `instanceof Point`: unproved narrowing, UNSUPPORTED_INSN:checkcast, and a ClassCastException on Empty | review round 1 | a2da3f0be | 6096d190c |
| F2 r1 of M6-T6 | generator (Java twin) | Java twin used a sealed interface (KS8, never taken in M6): javac/ECJ hierarchy methods unmodelable, twin not the same program as Kotlin's | review round 1 | a2da3f0be | 6096d190c |
| F3 r1 of M6-T6 | generator (recipes, with section 14 text) | Recipes took a node parameter (KS7, M6-T4e) and unsigned K rows (M6-T2f): six kotlinc methods fail the differential at the stated activation | review round 1 | a2da3f0be | 6096d190c |
| F4 r1 of M6-T6 | generator (Reduction.original, DiffUnits.generatedIndex) | `achates reduce` refused every m6 source (rebuilt bare m3 tree) and refused m6 owned-class methods as "outside count" | review round 1 | a2da3f0be | 6096d190c |
| F5 r1 of M6-T6 | generator (Generator/Histogram) | m6 histogram put 24 Kotlin bins, fixed 1/program, into histogram.json for Java-only runs and miscounted uses in the Kotlin one; zero-bin check measured nothing | review round 1 | a2da3f0be | 6096d190c |
| F6 r2 of M6-T6 | generator (M6Programs nullableReturn) | Recipe returned its parameter's array: ALIAS_RETURN (+NULL_ELEMENTS in Java) at every activation, so the "ACCEPT" header was false | review round 2 (census of product reasons) | b6eaf8265 | f2ac1a974 |
| F7 r3 of M6-T6 | generator (M6Programs Java hierarchy methods) | Join of three variants on the stack made verification load unit classes, so M5's tableSum/gridSum became CLINIT_SIDE_EFFECT under javac/ECJ (L38.4) | review round 3 | 9649f59cb | c885c1484 |
| F8 r3 of M6-T6 | generator (M6Programs Kotlin companion) | Companion `val BIAS` read through its getter: UNSUPPORTED_TYPE (L38.3) at every activation, so companionValue never modelable | review round 3 | 9649f59cb | c885c1484 |

Note on F2 r2 of M6-T4e: the emitter wrote a redundant unused full read after a call on a node-free path (pure, not a soundness issue). Listed in Table 2 because the reviewer filed it as a text gap; the repair also changed code (1df073a30).

## Table 2. Text gaps (no wrong code behaviour, or design/text only)

| id | where | gap | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 step0 r1 of M6-T4b-f1 | design note (TJ rules) | Write rule and typed-junction paragraph give two readings of an untyped move; `writes` of accepted methods differ | step 0 round 1 | baf38ef53 | c3b05faad |
| F2 step0 r1 of M6-T4b-f1 | design note | Reports of an untyped junction's statement given three ways; verdict on a value-class constructor depends on which | step 0 round 1 | baf38ef53 | c3b05faad |
| F3 step0 r1 of M6-T4b-f1 | design note (TJ4) | Typed junctions silent on an M(p) operand; on M6-T1e's checker a valid kotlinc recursion would hit TB's limit | step 0 round 1 | baf38ef53 | c3b05faad |
| F4 step0 r2 of M6-T4b-f1 | design note (TJ0, TB) | TJ0 took step classes from open classes too, so a typed path outgrew L and TB would refuse a whole valid document | step 0 round 2 | dbc995574 | 7c1fa3446 |
| F1, F2 of review/M6-T6 step (before M6-T4c r1) | docs/generator.md 14, recipe note | F1: false reason that a one-allocation local carries a narrowing no test proves (KS3.2/L36 says "P is C"); F2: arm values named only sealedIf's | reviewer step on review/M6-T6 | 79b0b63ac | 2443f2268 |
| F3 of M6-T4c (step after dry run) | docs/naming.md "Closed class trees" | Lean of injection, test and projection given only as multi-line examples; goldens use one-line parenthesised forms (product not wrong) | reviewer step after triage dry run | 8c93dd90f | 27b2ae271 |
| F1 of M6-T4e (step after dry run) | docs/naming.md "Paths through boundary nodes" | Sum-path expression, boundary injections and call write-backs had no byte-level form; a second emitter could not give the goldens | reviewer step after dry run | 65befc6c8 | 65de28342 |
| F2 of M6-T4e | docs/naming.md "After a call" (+ emitter redundancy) | Read again after a call on a node-free path no sentence gives, and no spelling for a projected value as a field-store value | reviewer step on F1's repair | ace0aeec8 | 1df073a30 (text and Translator.writeBack) |
| F1 r1 of M6-T5 | Intrinsics catalog | checkNotNull(Object,String)V recorded as rejected, though M6-T1a's text adopted it as check.nonnull; counts wrong | review round 1 | 6cbad37a2 | 4d3068828 |
| F2 r1 of M6-T5 | Intrinsics catalog section 4 | Sentence that 1.3.60/1.3.72 checks still use older exception classes is false (pinned names throw NPE from 1.3.60) | review round 1 | 6cbad37a2 | 4d3068828 |
| F1 r1 of M6-T6-act | docs/generator.md 10, docs/testing.md gate row | Two live sentences still name m5 as the differential's seed set after code selects m6 | review round 1 | a61d3dbd9 | 9107b1ffc |

## Table 3. Flakes and set faults (review sets, fixtures, tooling, host)

| id | what | found by | commit of record | repair |
|---|---|---|---|---|
| M2-T1e red (M6-T4b) | review/M2-T1d Blocks.java exhaustive switch lacked `Ir.Test`; helper did not compile | builder gate | 4fc94e290 | 4fc94e290 (reviewer) |
| M5-F3b red (M6-T4b) | patch own-statics-array-write-local-alias-missed context stale after narrowing guard | builder gate | 4fc94e290-era record (6a1326d15 line) | bc0c68e7c |
| M5-F3a red (M6-T4b) | patch ir-reader-field-final-from-nullable context stale (ClassRecord return) | builder gate | not found (recorded in M6-T4b.md) | b6656b3d3 |
| M4-T16d red (M6-T4b) | tools/plants16d.py could not find old `cha \|\| namesLeaf` condition (closedTree seed added) | builder gate | 6a1326d15 | 0699761a3 (reviewer) |
| review/M6-T4b flake4 (M6-P1-f1-p7 red) | row outside the task failed on the builder's gate; person excluded it | gate | 12371e95f | not found (triage flake) |
| b03/b03c lines in M6-T4b | waiting on M6-T1e's refinement; pinned as recorded, print STALE later | reviewer | a6a33d17c | M6-T1e |
| M3-T18 red (M6-T4b-f1 deep) | patches.py check 5 did not recognise `rewriteMove` form of recording movedSlots (merge) | affected deep | 69bf589e2 | 95d88c5eb (reviewer) |
| 8 patches stale (M6-T4b-f1) | step 1's eight patches failed `git apply --check` on the branch | reviewer | 586d3d59c | ed4b62e1 |
| gate red before M6-T4c r1 | stale OwnKtNothing evidence (M3-T6 check 1, M6-F4 check 1) until triage regenerated | reviewer step | c81eae684 / bb396f700 | bb396f700 |
| M6-T4c dry run 1 | review/M3-T4a check 1 and review/M4-T2a readers had no closed trees (3 + 116 FAIL) | triage dry run | 9bb405164 | 7f93c20e8 |
| M6-T4c --deep reds O1 to O3 | main's reds: M3-T3c check 5 (b), M1-S1 --deep, M4-T2a --deep on four kotlinc files | reviewer | not found (M6-T4c step before round 1) | not found (main's) |
| M6-T4e dry run 1 | review/M1-S1, M3-T4a (F1 text), M4-T2a, M6-T1c readers predate node boundaries (4 red) | triage dry run | c27d1cfe9 | e9023dc20 |
| M6-T4e deep run 1 | clang 22.1.4 crashed (SIGSEGV) compiling Serve.c in conformance PlantedBugTest; rerun green | triage deep | c27d1cfe9 | rerun |
| M6-T5 check 3 | javap first line embeds checkout path, red in any tree but wt/M6-T5 | M6-T1a's gate | 80be4df78 | 16051c05a |
| M6-T6 round 3 red | review/M3-T1c ECJ Depth#cubeMiddle JVM did not end in 10 s (200 MB alloc under load); alone green | builder gate | 746c6dd7c | rerun (gate later green) |
| M6-T6 set read `lang` | review/M6-T6 steps 2, 4b, 5, 9 did not read the manifest's `lang` | reviewer | 9c721e0f3 | 9c721e0f3 |
| M6-T6 step 9a misread KD2 | reviewer's reasons6 mapped companion getter reason to M6-T3b; text refuses it (round 2 missed F8) | reviewer round 3 | 9649f59cb | 9649f59cb |
| M6-T6 R11 pin red | expected/r11.tsv lagged main's a7fe2ce44 (12 rows moved by main's generator) | builder gate | 3edec4f98 | eef4bcb34, ae8d603b2 |
| M6-T4c / M6-T6 Must6 | Must6 typed a cast's operand by an earlier upcast, not L36's own class (folded form) | reviewer step | 79b0b63ac | 24c5466d0 |

## Rounds per review file

| review file | rounds rejected | rounds approved | note |
|---|---|---|---|
| M6-T4b | 3 (r1 F1-F4, r2 F5, r3 F6 "three rounds") | 1 (r4, person allowed) | plus steps before r1 (F1, F2 first found there) |
| M6-T4b-f1 | 2 step-0 design rounds (r1 F1-F3, r2 F4) | step-0 r3 approved; code round 1 approved; limited round after merge approved | no code finding |
| M6-T4c | 2 (r1 F1, r2 F2) | 2 (r3, r4 limited) | gate waits and F3 text found in steps |
| M6-T4e | 0 | 3 (r1, r2, r3) | F1, F2 found by steps after dry run, not by a round |
| M6-T5 | 1 (r1 F1, F2) | 1 (r2) | M6-T5-f1 set repair, approval stands |
| M6-T6 | 3 (r1 F1-F5, r2 F6, r3 F7-F8) | 1 (r4, person allowed) | |
| M6-T6-act | 1 (r1 F1 text) | 1 (r2) | |

## Counts by component (Table 1)

| component | bugs |
|---|---|
| emit | 4 (T4b F3, F4, F5, F6) |
| own | 2 (T4b F1, F2) |
| lift | 2 (T4c F1, F2) |
| generator (untrusted) | 9 (T6 F1-F8, T4c gate recipe) |
| structure, ir, kotlin, lean/AchatesExec | 0 |
| total | 17 (8 trusted, 9 untrusted); text gaps 11 rows; set faults/flakes 18 rows |

---
# Part E: M6-F1, F2, F4, F5, F6, F6b, F7, G3, G4, G4-r, G5, G7 (read-only research)

Sources: docs/reviews/M6-F1, F2, F4, F5, F6, F6b, F7 (+ dir M6-F7, which holds only a census list), G3, G4, G4-r, G5, G7; docs/runs/M6.md sections for G4, G4-r R5, F5, T1c and T3b dry runs.
Component names follow the brief. frontend/cli is not on CLAUDE.md's trusted list, so DocumentInput counts as untrusted.

## Table 1: real bugs (wrong behaviour of code)

| id | component | wrong behaviour (one line) | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-G4 (code) | frontend/cli DocumentInput.read (untrusted) | DF2's own refusals (b)(c) threw IllegalArgumentException inside the unit, so a planted IR reader's refusal became `internal-error`, read as harness error F4 instead of `manifest-failed` | review round 1 on the code | 93755762a | 4c3a35f1c |
| F1 r2 of M6-G4-r (round 2) | frontend/cli DocumentInput.read | DF2 (c) crashed (StringIndexOutOfBounds / NPE) on a method id with no `#`, a null id or a null holder instead of refusing; evidence reads `error` | review round 2 (R6) | bed47e9dd | ac2f315e3 |
| F3 r3 of M6-G4-r (round 3) | frontend/cli DocumentInput.read | Still dereferenced a constant with a null key and a null document (NPE inside the unit; uncaught NPE at the build) | review round 3 | b4f133d1a | 33346bccf |
| F1 r2 of M6-G4 step 0 (DF8 design) | frontend/own checker (MethodAnalysis paths) | The unplanted checker never ends on valid documents: path set grows each pass (`flowloop` at base, 90 s+; `siblingloop` on main via narrowing across sibling variants, 60 s+) | step-0 review round 2, probes | 1dd96cf32 | 695c35fee (design); e6b5cdfb6 (DF8 code on M6-G4), carried to main by c6c3002b1 (M6-T4b-f1 TB) |
| F1 of M6-G7 | mutation (NativeTrace free observer) | The new observer's `getdents64` read was a traced call, so it waited on the tracer; it acted in the window in 0 of 200 opens (the old scan scored 3 to 35, main's single link 195 to 198) | reviewer step before round 1 (power measurement) | de0e67657 | eadbef03d |
| F1 r1 of M6-F6 | mutation patch `kotlin-unsigned-classifier-as-signed` | Patch removed kotlin/UInt and ULong from `UNSIGNED`, which also changed KN2's guard 3 (`matchesType`): a second defect planted | review round 1 | 165d0d00e | c07c275cb |
| F2 r1 of M6-F6 | mutation patch `kotlin-nullable-fact-dropped-param` | Patch cleared the flag on every parameter position, so it also dropped 35 setter-value flags (not in the entry's three lists); closed by narrowing the patch or widening the entry | review round 1 | 165d0d00e | 5b685adca (entry widened by the test writer; patch kept per round 2 "F2 closed by the widened entry") |
| F2 of M6-F7 | review set review/M6-T3a (KD4 census tool) | Census did not tell static from instance methods by ACC_STATIC (static `hashCode()I` of AllStaticLink counted as a KD4 entry); the code accepted it correctly | triage/reviewer at F7 goldens | 4ceb4ed2d | 99c4d0b07 |

Judgement calls:
- The G4-r F1/F3 and G4 F1 rows have no catalog entry that reaches them (reviews say so); they are real crashes of untrusted code.
- F2 of M6-F7 is a bug of the reviewer's census tool, not of the product (the product's acceptance agreed with docs/ownership.md 6). It could instead go in table 3.
- F1 of M6-G7 and F1/F2 of M6-F6 are untrusted mutation harness/patch faults.

## Table 2: text gaps (no wrong code behaviour; design notes, plan text, catalog text)

| id | component | gap | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-G3 step 0 | docs/notes/m6-g3.md (SF/RW design) | Under four of seven patches an entry's broken class made the patched run reach L12's link and stop the judging command: harness error instead of a catch | step-0 round 1 | 196f0607c | ca813786c (redesign, SF0) |
| F2 r1 of M6-G3 step 0 | docs/notes/m6-g3.md | Part of CF1's domain (cut UTF-8) stops the correct tool with a line SF3 cannot accept under any header (reader's message is not the CF1 rule line; UD1 was added) | step-0 round 1 | 196f0607c | ca813786c |
| F3 r1 of M6-G3 step 0 | docs/notes/m6-g3.md | SF4 (2) read ExtractCommand's wrapper, so an internal failure was not read as `GoldenIr.unit` reads it | step-0 round 1 | 196f0607c | ca813786c |
| F1 r2 of M6-G3 step 0 | docs/notes/m6-g3.md | A broken class named `module-info` ends every reader's command (reader reports I/O failure, pinned by review/M5-F3b-f3); plan's Module rows lead there | step-0 round 2 | 19cce559c | 510de8024 |
| F2 r2 of M6-G3 step 0 | docs/notes/m6-g3.md | UD1 moves review/M5-T1-f2's pinned summary (19 mutants to 0) though section 8 said that set stays | step-0 round 2 | 19cce559c | 510de8024 |
| F3 r2 of M6-G3 step 0 | docs/notes/m6-g3.md | review/M3-D2spike and M3-S1 fail any stop fixture under tests/fixtures/review (no IR golden); section 8 missed them | step-0 round 2 | 19cce559c | 510de8024 |
| F1 r1 of M6-G4 step 0 | docs/notes/m6-g4.md | `own-statics-store-into-owned-tree-allowed` never finishes on a document built from the plan's own constructs (loop storing a row): dump times out, harness error | step-0 round 1 | ed55b8bfe | 86286f741 |
| F2 r1 of M6-G4 step 0 | docs/notes/m6-g4.md | DF6 and sections 4, 5 misstate today's readers (`Compilers.classPath("document")`, `DiffUnits` drops Resolver errors); readers unnamed | step-0 round 1 | ed55b8bfe | 86286f741 |
| F3 r1 of M6-G4 step 0 | docs/notes/m6-g4.md | DF2 admits documents that get no manifest (method name starting with `_`, overload names) for a reason DF2 does not name | step-0 round 1 | ed55b8bfe | 86286f741 |
| F2 r2 of M6-G4 step 0 | docs/notes/m6-g4.md | DF6 has the Resolver read documents with DF2's reader outside `GoldenIr.unit`'s catch; no outcome given for its refusal under an `ir` patch | step-0 round 2 | 1dd96cf32 | 695c35fee |
| F3 r2 of M6-G4 step 0 | docs/notes/m6-g4.md | DF8 reads a type for every path root; some roots (class-flow marker `(P(0))`, no param 0) have none; exemption unstated | step-0 round 2 | 1dd96cf32 | 695c35fee |
| F2 r2 of M6-G4-r | docs/fixture-format.md | Lines 42 and 364 still cite section 14 for document fixtures (14 is stop fixtures on main) | review round 2 | bed47e9dd | ac2f315e3 |
| O1 of M6-G5 | docs/ir-spec.md L29 | L29 does not require a Methodref; literal reading covers `invokestatic ... itf` that the JVM rejects (lifter is right, requires Methodref) | review round 1 (observation) | b77442bb1 | not found (routed to the architect) |
| F2 r1 of M6-F5 | tests/fixtures/CATALOG.md / plan | Section said the class-name fixture waits for a text already on the branch; the file was unwritten (M5-F4's repro) | review round 1 | ec8a89a79 | ee7ff9173 |
| F3 r2 of M6-F5 | CATALOG.md row, plan | `UnsupClassNameGrammar` row says group N with a waiting line while its files have goldens (lint error); routing question | review round 2 | 8f99691ef | 5d9f7c933 (architect: group none), 16751569c (row) |

## Table 3: flakes and set faults (reviewer sets, fixtures, catalog, test flakes)

| id | component | fault | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-F4 | tests/fixtures/CATALOG.md | Test writer's 3.15 overwrote section 3.14 (13 rows of M3-F1 lost) | review round 1 | edc69b5a1 | a4648fc50 |
| F1 r1 of M6-F5 | tests/fixtures/CATALOG.md | `OwnStaticNonFinalRead` had two entry rows, the old one `dropped` though the file now exists and passes | review round 1 | ec8a89a79 | ee7ff9173 |
| F3 r1 of M6-F6 | mutation/catalog.toml (entry `kotlin-fact-wrong-overload`) | Entry cannot be planted as written (guard 3 still refuses; a plant that gives the flag turns guard 3 off) | review round 1 | 165d0d00e | 5b685adca |
| F4 r1 of M6-F6 | review set order / plan | Branch cannot pass gate: lift entries (KD2, KD3, KS1, KS3) and replace-def targets have no code yet; M3-T18 red | review round 1 | 165d0d00e | 2a2d04635 (hold four lift entries), 27c242e6c (decision M6-F6-order); entries restored in f084a01f6 (M6-F6b) |
| F1 of M6-F7 | tests/fixtures/expected | AllStatic fixtures lacked IR/manifest/Lean goldens | reviewer step before request | not found (step 282ecd74a per F7 text) | 4ceb4ed2d |
| S1 of M6-G3 | tests/fixtures/review/M2-T6a `reads` | `--prove-reads M2-T6a` red on main: 134 fixtures missing from declaration | reviewer step on sets | e2d4fa62d | e2d4fa62d |
| M6-G4 gate flake | MutationNativeTraceTest | `psi1h/psi2h...` two failures `IOException: trace probe stalled` (M6-flake3 stop) in `gradle build`, gate red | gate (triage) | 2f4e9aa1c | da1a5f980 (merge of M6-flake3-f1; gate then green) |
| F5 second gate | tests/fixtures/review/M4-T2a | Reviewer's set had no entry for `UnsupClassNameGrammar` (18 FAIL lines); files and goldens fine | gate on lane T | 951459148 | ca4cb836e |
| G4-r R5 for round 4 | tests/fixtures/review/M6-G4 check 3 | Red after main's M6-T3b marker kind (B14Kind, B20Mark, B21Default); set stale | affected deep (R5) | 1626104ce | 65fb001f8 |
| T1c dry run mismatch | review/M6-F1, M6-F2, M6-F4 | Sets pinned group N waiting-line state before M6-T1c's activation | dry run (triage) | 5c077555b | ec7b3a286 |
| T3b dry run mismatch 4 | review/M6-F2 section 5 | Pinned group D waiting lines/no goldens before M6-T3b's activation | dry run | docs/runs/M6.md (M6-T3b dry) | 85053ee80 |
| round 3 wait of M6-F5 / G4-r | review/M4-T2a README / run.sh | Merge conflicts with main (reviewer's own set) blocked the gate; resolved by hand | triage | 7de5dcffb | 3bfc017b8, 907110c13 |

## Review rounds per file

| File | Rejected | Approved | Detail |
|---|---|---|---|
| M6-F1 | 0 | 1 | R1 approved, no finding |
| M6-F2 | 0 | 1 | R1 approved |
| M6-F4 | 1 | 1 | R1 rejected F1; R2 approved |
| M6-F5 | 2 | 1 | R1 rejected F1, F2; R2 rejected F3; R3 approved (several waits, no verdict) |
| M6-F6 | 1 | 2 | R1 rejected F1 to F4; R2 approved; item 8 (limited round) approved |
| M6-F6b | 0 | 1 | item 5 approved, notes N1 to N4 |
| M6-F7 | 0 | 1 | R1 approved (F1, F2 were earlier reviewer steps) |
| M6-G3 | 2 (step 0) | 1 (step 0 r3) + 1 (task review) | step 0 r1 F1 to F3, r2 F1 to F3 rejected; r3 and task round approved |
| M6-G4 | 3 (step 0 r1, r2; code r1) | 1 (step 0 r3) | code round 2 moved to G4-r |
| M6-G4-r | 2 | 1 | R2 rejected F1, F2; R3 rejected F3; R4 (extra, person-allowed) approved |
| M6-G5 | 0 | 1 | R1 approved; O1, O2 |
| M6-G7 | 0 | 1 | F1 was a reviewer step before round 1; R1 approved |

## Counts per component

- Table 1 real bugs (8): frontend/cli DocumentInput 3; frontend/own checker 1; mutation/harness 3 (G7 observer, F6 F1, F6 F2); review set tool 1 (F7 F2).
- Table 2 text gaps: 15 (G3 design 6, G4 design 5, fixture-format 1, ir-spec 1, CATALOG/plan 2).
- Table 3 flakes and set faults: 12 (flake 1).
- The dry run mismatch rows of T1c/T3b are by design of the activation, listed in table 3 as set staleness.

---
# Part F: M6 reviews of P1-f1, r12-f1, S1-f2, S1-f3, S1-f4 and the flake files

Sources: docs/reviews/M6-P1-f1.md, M6-r12-f1.md, M6-S1-f2.md, M6-S1-f3.md, M6-S1-f4.md, M6-flake-f1.md, M6-flake2-f1.md,
M6-flake3-f1.md, M6-flake4-f1.md, M6-flake5.md, M6-flake6.md, M6-flake7.md, M6-flake8.md, plus git log.
Read-only research; nothing in the repo was changed. Commit hashes are short and were checked with `git log -1`.
Judgement calls:
- Census-test findings of P1-f1 (F1 r1 to r5) are untrusted test-guard defects. The reviewers say "the guard, not the runner" and
  "not soundness". I list them as bugs and mark them "guard".
- S1-f2 F1, F3, F5 and F6 are self-test checks that need an order only a sleep gives (Xi1). I list them as flakes. F2, F4 and F7
  are false-green or hang behaviour, so they are bugs.

## Table 1: bugs (wrong behaviour of code)

| id | component | wrong behaviour | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 r1 of M6-P1-f1 (parts 7/7b) | jvmrun OutputConstructionTest (census guard) | Census passes a `ChildLines` read of the worker's answers in another file, a stdout redirect to a file and stderr reads (C1..C6); it misses the plan's own red | review round 1 | c6e92091c | 976739544 |
| F1 r2 of M6-P1-f1 | jvmrun OutputConstructionTest (guard) | Census passes `ChildOutput`, `redirectError` and `EvidenceChannel` outside its drain (C7..C13), and refuses `LeanRunClient` | review round 2 | d25228abd | eae6ff7e2 |
| F1 r3 of M6-P1-f1 | jvmrun OutputConstructionTest (guard) | Four compiled reads pass the census (other socket factory, channel socket handed out, drains' text as a reply, `ChildOutput` via a nested type), and it refuses the real `LeanRunClient` | review round 3 | 2613f98b6 | d4fa9bbdc |
| F1 r4 of M6-P1-f1 | jvmrun census `site` | A second `EvidenceChannel` constructor, or a nested class named like a named owner, inherits the named-site exemptions (C18, C19), against the header | review round 4 | bee202308 | 5ca143c20 |
| F2 r4 of M6-P1-f1 | jvmrun census (guard) | Three routes to the guarded data pass (`startPipeline` C20, `tail` text C21, `/proc` path C22), and the stated limits do not name them; partly a limits-text repair | review round 4 | bee202308 | 5ca143c20 |
| F1 r5 of M6-P1-f1 | jvmrun census (EvidenceChannel check) | An `EvidenceChannel` declared as a record gets public accessors and `toString` for every field (C23..C25) and the census sees none of them | review round 5 | e1f08d604 | 87917ce51 |
| F1 of M6-P1-f1 merge-window round | frontend/cli KotlinServer.classPath() | Compile server's private class path also held `verify-0.1.0.jar` (EvidenceJvm's code source); the design allows the fixture jar and kotlinc's jars only | review (limited merge-window round 1) | c3ab3e60f | 7d7143911 |
| F2 of M6-P1-f1 merge-window round | mutation MutationRows.detection | A MISMATCH row with the appended `[heap-shape: ...]` annotation was labelled `error` (harness) not `oracle`; `failedOutcome` parsed the annotated line (pre-existing on main) | review (limited merge-window round 1) | c3ab3e60f | 7d7143911 |
| F2 r1 of M6-S1-f2 | scripts/gate.sh self-test handshakes | Self-test stalls (`st_bg_two`, `st_bg_pool`, cancel, timer, supervisor-limit cases) have no limit: rows' own plants hang silently (rc 124 at 120 s), never red | review round 1 | bd5b5d068 | 3434e73eb |
| F4 r2 of M6-S1-f2 | scripts/gate-table-test.sh (legacy TERM mode) | Check passes when the supervisor's timer never fires: the case watchdog's rc 137 plus no table satisfies it (plant `no-limit` prints self-test ok) | review round 2 | 025248053 | d952cd049 |
| F7 r4 of M6-S1-f2 | scripts/gate.sh `st_cap_over` | F6's repair passed `"$CONTROL/pool"` as an argument, so the two runs had different memo keys and "over-cap pass is not memoized" could never fail (plant memo-over passes) | review round 4 | 8e57927f6 | ba1ffe242 |
| F1 r1 of M6-S1-f4 | gradlew wrapper (prepared-checkout exclusion) | `-x :frontend:cli:installDist` applied to builds of other projects via the checkout's wrapper; whole deep tier's "deep verdict: planted worker failures" step is red | review round 1 | 3a6f0c427 | b8a42a2cc |
| F2 r2 of M6-S1-f4 | gradlew wrapper | Wrapper did not read Gradle's attached `-p<dir>`: it judged by the working directory, giving a wrong exclusion for stand-ins and a second installDist writer for the checkout | review round 2 | c862aa741 | 1247f02ea |
| F3 r3 of M6-S1-f4 | gradlew wrapper | Project found by shell `cd -P` not as Gradle selects it (link before `..`, CDPATH, `file:` URI, `-b`/`-c`): wrong exclusion in both directions | review round 3 | 5c10a8296 | 32ff98765 |
| F4 r3 of M6-S1-f4 | gradlew wrapper | Wrapper appended its options after the caller's `--`, so Gradle read them as task options (`gradlew help --` fails) | review round 3 | 5c10a8296 | 32ff98765 |
| F5 r4 of M6-S1-f4 | gate.sh memo keys / install-ready init script | The init script passed to every `./gradlew` of the prepared checkout was in no memo key (gradle build and six review sets), so a gate could report stale `ok (memoized)` | review round 4 | d1f381a31 | e621d4af9 |
| F1 r1 of M6-flake3-f1 | mutation NativeTraceProbe (held-wait diagnostics) | Shared 20 s deadline ended a held case that was still progressing (main completed in 31 s); the diagnostic fix added a new time assertion | review round 1 | 689f0d07d | 81f7d5278 |
| F1 r1 of M6-flake6 | scripts/gate.sh `gradle build` step, deep-verdict.sh | 120 s lock bound did not reach the gate's own `gradle build` or `make deep`'s verdict step (unbounded `flock -o`, ACHATES_GRADLE_LOCKED set) | review round 1 (resumed) | 90810b012 | 71cf3cc03 |
| F2 r1 of M6-flake6 | scripts/gate.sh bg_end cancel path / bg_cleanup | A low-CPU stall dump of a step the gate then cancels or cleans up never reached the run's log | review round 1 (resumed) | 90810b012 | 71cf3cc03 |
| F3 r1 of M6-flake6 | scripts/gradle-env.sh lock wrapper | Failed with `holder pid unavailable` while the holder ran, when the locker exited and a child kept the descriptor (lock absent from /proc/locks) | review round 1 (resumed) | 90810b012 | 71cf3cc03 |
| F4 r2 of M6-flake6 | scripts/deep-verdict.sh | Verdict step exec'd itself for ever when ACHATES_GRADLE_LOCKED was a value other than 1 or there was no `flock` (no limit in deep, 1 CPU s per s) | review round 2 | a2dc03fe4 | 8b1f57cfe |
| F5 r2 of M6-flake6 | scripts/gate.sh bg_end | Dump marked printed because a `.diagnostic` existed; a step reopening its log by path (`> /dev/stderr`, O_TRUNC) erased the dump and nothing printed it | review round 2 | a2dc03fe4 | 8b1f57cfe |
| F1 r1 of M6-flake7 | mutation RunCatalog `plantClassPath` | Predicate left out `kotlin-stdlib` and `kotlin-metadata-jvm`, so no `kotlin` component control could build ("package kotlin does not exist"); harness error exit 2 | review round 1 | 8bee2ba85 | 19c857c5d |

Total: 23 rows (6 census-guard rows of P1-f1, 2 P1-f1 merge-window code rows, 3 S1-f2, 5 S1-f4, 1 flake3-f1, 5 flake6, 1 flake7).

## Table 2: text gaps (no wrong code behaviour)

| id | text | gap | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| F1 of M6-P1-f1 (parts 1-6 review) | versions.toml `[java].image` comment | The documented pin-recompute command does not run (single-file launcher cannot resolve MemoCache, CacheKey, EvidenceJvm); the pin value was correct | review (approved, non-soundness) | 489874c4b | 5595469bf |
| F1 of M6-S1-f3 (step 0 round 1) | plan/M6-tasks.md and docs/notes/m6-s1-f3-form.md (the form) | Form missed that after step 1 (close_range UNSHARE) HotSpot cannot read its runtime image, so step 2's stop is exit 139, not 2; measured on copies of main's helper; no repo code was wrong | review step 0 round 1 | a8dc52ced | 47afb5d98 (form round 2) |
| Correction to the record, M6-flake6 round 1 | STATUS.md, docs/runs/M6.md, request text | Said the gate on 753057d82 had no stall dump; it had one (reviewer: "not a finding") | review round 1 (resumed) | 90810b012 | 71cf3cc03 |
| F2 r4 of M6-P1-f1 (part) | census header limits text | Stated limits did not name startPipeline, `tail`, `/proc` routes (the code half is in Table 1) | review round 4 | bee202308 | 5ca143c20 |

## Table 3: flakes and set faults

| id | what | found by | finding commit | repair commit |
|---|---|---|---|---|
| M6-flake (f1) | MutationNativeTraceTest `readlink errno=11` stops: `NativeDomain.errno()` read libc errno after other downcalls could clobber it; fixed by per-thread captured errno; cause of the historical stop not established | lane S1 test red, triage | f6015a8b4 | 54316f9e3 |
| M6-flake2 (f1) | gate-budget-test.sh daemon-CPU assertion fails on its premise: the stand-in daemon reported 0 or 1 tick | self-test red, triage | 068381d6a | 20b6b6a1c |
| M6-flake3 (f1) | MutationNativeTraceTest held-protocol stall at the 60 s guard, no diagnostics; fix adds bounded waits and evidence | test stall, triage | 7977ad8a6 | 51d67ab7d, then 81f7d5278 (after F1) |
| M6-flake4 (f1) | review/M6-P1-f1-p7 `batch sigquit` row asserted `java.lang.Thread.State`, which fell out of the runner's 2,000-char window under load (4 of 20 runs); reviewer changed the set to `JNI global refs:`, added row `sigquit-deep` | red row, triage | 70f9fbe26 | 71bff2070 |
| M6-flake5 | review/M3-T12 stalled at gate (twice; hsperfdata open in a check JVM, forced-order reproduction, not seen live); fix gives every structural check JVM `-XX:-UsePerfData` | gate stall (wait: a31fc9e95) | a31fc9e95 | 7839330b5 |
| M6-flake6 | Same review/M3-T12 stall located as a Gradle lock wait with no diagnostics; builder added a bounded lock and stall dumps (the fixes F1..F5 are in Table 1) | gate stall, triage | 0d03238a4 | 12c9d87a1 and later (see Table 1) |
| M6-flake6, set fault | review/M5-cpubudget check 6 counts any `Exception` in the output; the new stall dump printed `<unreadable: IOException>`, so the lane-T gate went red | lane-T gate, reviewer round-1 wait | 3e0370c71 | e473f96b9 |
| M6-flake7 | Mutation plant class path dropped the Achates `kotlin-0.1.0.jar` by a bare `kotlin-` prefix, so `lift` control did not build; first repair 454dda3b0, second (F1 of round 1 in Table 1) 19c857c5d | planting run, then review round 1 | 8bee2ba85 | 454dda3b0, 19c857c5d |
| M6-flake8 | review/M3-T1c row `Depth#cubeMiddle (49899440, 5, 308648513)` decided by the 10 s limit on a JVM run allocating about 200 MB; set depended on host speed; `Judge.jvmFirst` now skips by the interpreter's 2^22 bound | lane-T gate (M6-T6) at 90136b5f9, triage | b4e4556b5 | 74e09a73b |
| M6-P1-f1 merge window, set fault | review/C1-codecache-f1 check 4 pinned a three-variable env map; the design is the two-variable map `{LANG, TZ}`; reviewer corrected the assertion | builder's lane-T gate, review | c3ab3e60f | c3ab3e60f (reviewer, same commit) |
| M6-P1-f1 merge window, set fault | review/M6-P1-f1-mw (new set) pinned F2; its check 3 was red on the branch until the repair | review | c3ab3e60f | 7d7143911 |
| F1/F3/F5/F6 of M6-S1-f2 | Gate self-test checks needing an order only a sleep gives: orphan daemon row (F1), sentinel reaped by its launcher (F3), `st_burn` four checks needing the sampler reading (F5), `st_cap_over` factor 1.00 (F6) | review rounds 1, pre-2, 2, 3 | bd5b5d068; 85202720e; 025248053; 0e59feaca | 3434e73eb; c78f2f689; d952cd049; bc843f3e1 |
| M6-S1-f2 pin port | review/M6-flake2-f1 pins needed a reviewer's port after the F1 repair (F3 round, no verdict) | review before round 2 | 85202720e | 5473197e5 |
| M6-flake-f1, M6-flake2-f1, M6-flake5, M6-flake8, M6-r12-f1, M6-S1-f3 diff step | approved, no finding (see rounds table) | n/a | n/a | n/a |

## Table 4: rounds per review file

| file | rejected | approved | notes |
|---|---|---|---|
| M6-P1-f1 | 6 (parts 7/7b rounds 1-5, merge-window round 1) | 3 (parts 1-6; parts 7/7b round 6; merge-window round 2) | |
| M6-r12-f1 | 0 | 1 | no finding |
| M6-S1-f2 | 4 (rounds 1-4) | 1 (round 5) | plus two no-verdict entries (round 3 wait, pre-round-2 F3 step) |
| M6-S1-f3 | 1 (step 0 round 1) | 2 (step 0 round 2; step on the diff round 1) | F1 was against the form |
| M6-S1-f4 | 4 (rounds 1-4) | 1 (round 5) | plus no-verdict waits before rounds 1 and 4 |
| M6-flake-f1 | 0 | 1 | no finding |
| M6-flake2-f1 | 0 | 1 | no finding |
| M6-flake3-f1 | 1 | 1 | |
| M6-flake4-f1 | 0 | 0 (reviewer's own change, status approved) | no review round |
| M6-flake5 | 0 | 1 | one no-verdict wait first |
| M6-flake6 | 2 (round 1 resumed, round 2) | 1 (round 3) | one no-verdict wait first |
| M6-flake7 | 1 | 1 | |
| M6-flake8 | 0 | 1 | |
| Total | 19 | 15 | |

## Per-component counts (Table 1)

| component | bugs |
|---|---|
| jvmrun census test (OutputConstructionTest), untrusted guard | 6 |
| frontend/cli KotlinServer | 1 |
| mutation (MutationRows.detection, NativeTraceProbe, RunCatalog plantClassPath) | 3 |
| gate scripts and self-tests (gate.sh, gate-table-test.sh, deep-verdict.sh, gradle-env.sh) | 8 |
| gradlew wrapper and gate memo key | 5 |
| Total | 23 |

No row touches the lifter, structurer, checker, emitter, Kotlin reader, IR frontend or Lean definitions; all are untrusted tooling.

---
# Part G: bugs found by gates, deeps, dry runs, planting checks, the builder's own runs, and triage

Sources read: STATUS.md ("Findings", "Failures under triage", "Done this milestone" by keyword), docs/runs/M6.md (all section headings; every
RED/FAILED/OVER CAP/stalled section and all dry-run "Mismatches" sections), docs/decisions.md (M6 entries, keyword scan), git log.
Nothing run; read-only. Most of M6's non-review red runs were review-set faults or flakes; only a handful were wrong behaviour of code or tooling.
"Hash" columns use 'not found' where the log did not let me tie one commit to the change. Finding commit = the commit that recorded the red/triage.

## Table 1: real bugs (wrong behaviour of code or tooling)

| id | component | wrong behaviour (one line) | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| M6-T2f r1 F1 (also in review) | lift (CallRanges.inRange / field lookup), main | Lifter took the first same-named field, static included; on assembler classes it proved a narrow arg from the wrong field, model returned -56 where JVM returns 200 | review round 1 of M6-T2f (recorded in STATUS Findings) | 927b7e4ee (reviewed) | ecb9dbc9d (branch); main with that merge |
| M6-F5 UnsupNelDetail / N8 of M5-T2a (found by test writer; closed in M6-T1b) | own/checker header | Checker wrote an UNKNOWN_EXTERNAL callee id with raw U+0085; V-RSN-1 and ownership.md 7 want U+FFFD | test writer's fixture (evidence passes, tool disagrees) | not found (STATUS Findings 2026-10-13) | M6-T1b (hash not found) |
| T2a-r2 item 5 (also in review) | scan (Scanner) | `achates scan` skipped any `module-info.class` in a dir and any class under a jar's `META-INF/`, so it accepted a method on a false leaf class (closed_world wrong) while extract/check rejected it | architect/reviewer step 0 of M6-T2a-r2 (probe.sh) | decision "M6-T2a-r2" item 5 (hash not found) | routed to a new scan task; likely M6-T2g (629ef0743 area); not confirmed |
| P1-f1 gate-1 | build config (frontend/jvmrun build.gradle.kts, source census) | New repo-root `achates.launch.root` declaration intersected 322 excluded paths; `--check-gradle-reads` failed | lane-T gate 2026-10-14 (run M6.md "M6-P1-f1: lane T gate") | 7e8c62b3 (gate head) | not found (fixed within M6-P1-f1 later rounds) |
| P1-f1 O1 (observation, not soundness) | frontend/fixture KotlinServer | Bare `ProcessBuilder` launch with java.home outside EvidenceJvm's launch construction and the census | reviewer O1 of M6-P1-f1; STATUS Findings | not found | 723085be (KotlinServer delegates to EvidenceJvm) |
| P1-f1 part 7 P1 | verify/jvmrun runner (cut-line reader) | A JVM answer cut after the tab stored `violations=0` and replayed it with zero workers, so a cut reply became a stored pass | builder's own plant run at part 7 (51 cases, 44 expected failures on archived 5595469b); the finding itself came from reviewer round 16 (also in review) | 5595469b | part 7 commit (hash not found) |
| P1-f1 part 7b P6-P8 | jvmrun/harness (worker, JVM batch, Harness ground truth) | Worker/batch scenarios stored and replayed wrong values (id[12,13] stored as 11,12; ground truth shifted) | builder's own plants against archived e22e5c9b (4 of 6 worker scenarios red, 2 e2e red) | e22e5c9b | part 7b commit (hash not found) |
| M6-flake (errno=11) | mutation/NativeDomain (errno read) | Separate downcall without captureCallState: errno could be clobbered between a failing syscall and `errno()`, giving `readlink /proc/<tgid>/cwd errno=11` stops (3 of 3 S1 root runs). Cause best fit, not proven | tier T/root gradle test runs (MutationNativeTraceTest) | f6015a8b4 (triage) | 54316f9e3 |
| M6-flake2 | scripts/gate-budget-test.sh line 326 | Test premise wrong: stand-in daemon burns about 14 ms so its /proc tick reads 0 or 1; failed 7 of 10 alone. Accounting itself sound | self-test in lane-T acceptance (M6-runs-f1) | 068381d6a (triage) | M6-flake2-f1 (branch merged 754dccb75; record eef74e866; code commit not found) |
| M6-flake3 | mutation/NativeTraceProbe held-descriptor case + MutationNativeTraceTest guard | `trace probe stalled` at the 60 s guard (unbounded waits, guard discarded evidence); seen on S2 and in G4's and T3a-f2's lane-T gates; cause never shown | root runs (S2) and lane-T gates | 7977ad8a6 (triage) | 51d67ab7d, 81f7d5278 (M6-flake3-f1; approved) |
| M6-flake5 | mutation (structural check JVMs, perf data) | Check JVMs opened `/tmp/hsperfdata_*`; a perf-cleanup open that loses its name while the tracer is held made an unnamed trace row (reproduced by forced-order lease probe) | lane-T gate (review/M3-T12 and mutate self-test stop, branch M6-T2b) | a31fc9e95 (review wait on gate red) | 7839330b5 (`-XX:-UsePerfData`) ; hsperfdata fix gate b3c189e2a |
| M6-flake6 | scripts/gate.sh, scripts/gradle-env.sh | Gradle step had an unbounded flock wait, stalled low-CPU steps left no diagnostics (review/M3-T12 stalled to the 1800 s limit twice; cause best fit) | lane-T gates (09db96f8c, 7485724d e8a250ea4) | 0d03238a4 (triage) | 71cf3cc03, 8b1f57cfe (round 3 approved) |
| M6-flake7 | mutation/RunCatalog.java (planted install class path) | Bare `kotlin-` filename filter removed Achates' own `kotlin-0.1.0.jar`; planted lift runs stopped before planting (would also stop M3-T18 deep plant step) | builder's planting check in M6-T1c (lift-const-d4-all-fields-not-fixed) | STATUS "Failures under triage" (hash not found) | 454dda3b0 (per STATUS) / 19c857c5d (round 1 F1 repair) |
| M5-T2-f1 gate | frontend/cli GeneratedMemoryTest (whole-world control) | Test caught a bare OutOfMemoryError but J4 wraps it as LiftFailure.internal (cause OOM); control exited 1 twice | lane-T gate 183f45f7 on M5-T2-f1 | dc329d000 | e12bb4a33 |
| M6-S1-f2 / M5 carry (timer stand-ins) | gate self-tests, BatchProcessTest, HarnessTest | Passes that need a timer to end an activity that can end on its own (races) | architect's finding from M5-mutdeep-f2 (found in M5, repaired in M6) | not found | 13e622afc, 3434e73eb, 7b1d7d37f, c78f2f689 |
| M6-S1-f3 / Psi4 (M5 carry) | mutation/NativeDomain execute | Descriptors made by other JVM threads between close_range and execve reached the command (plant p1: main prints DENIED BYTES, branch closes it) | M5-mutdeep-f2 finding; plants in M6-S1-f3 run (docs/runs/M6.md "M6-S1-f3") | ffbc7e5da (form) | 4279f6b31 |
| M6-S1-f4 / G1 (M5 carry) | scripts/gate.sh install step | Gate's background `gradle build` ran installDist beside steps that run the install: false red at worst, never a stale pass | M5 finding | not found | 29223b960 area (not confirmed) |
| M6-T6-act | generator (m6 data class) / differential | Differential at seed set m6 ended every data-class entry in `error` (`NoSuchMethodException gen.G0000Data.<init>()`): data class had no `gen(int)` input hook; 75 errors in 5 programs, 750 in 50 | builder's first differential run of the seed set (first run after activation) | 6b28861f4 area; STATUS "Needs a human" | c095b020f |
| T6 round 4 note (generator Kotlin near-miss recipes) | generator NearMissPrograms | Kotlin recipes `null-elements` and `field-nonnull` and the `<owner>Box` helper did not match nullable flags (changed m4 near-miss output) | main's own repair, seen as R11 red in M6-T6's gate | not found | a7fe2ce44 |

## Table 2: text gaps (no wrong code behaviour)

| id | text | gap | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| M6-T2a-r3 item 5 | docs/promise soundness.md 3.1 | Method with L29's null check accepted with a model a program-defined `kotlin.jvm.internal.Intrinsics` (Lookup.defineClass) can make wrong; no sentence placed it outside A (nothing in code can see it) | reviewer step 0 round 3 F5; architect item 5 | not found | promise v4 approved 2bc50bf2 (A excludes such an execution) |
| M6-F2 mixed-language fixture | docs/fixture-format.md 11 | A fixture is one file with one compiler; Kotlin class plus Java writer of null cannot be a fixture | test writer 2026-10-13 (STATUS Findings) | not found | not found (set M6-T1a covers it) |
| M6-T3b dry-run 1 | OwnKtDataCopyArray header (fixture) | Header said REJECT UNKNOWN_EXTERNAL; with L40 it is lifted and NULL_ELEMENTS only (a header, not code) | triage dry run (evidence --with-waiting, mismatch 1) | docs/runs/M6.md "M6-T3b dry run" | e1e4c11dc |
| M6-T3a-f2 / T2g cat. | docs/promise-adjacent notes, catalog | KtStaticCompanion header kept M5-F2a's REJECT/CLINIT_SIDE_EFFECT; L38.3 gives ACCEPT | test writer follow-up | be8e63ac8 area | be8e63ac8 |
| M6-T2a-r2 item 5 text | docs/scan.md section 2 | Scan must use the lifter index's classes (one reading, KU3); routed, not a text bug | architect | decision "M6-T2a-r2" | not found |
| M6-T2d / M6-T4c text repairs | docs/generator.md 14 | kotlinc folds the test, no instanceof for a one-allocation local; values unnamed | reviewer rounds (T4c F1, F2) (also in review) | not found | 2443f2268 |

## Table 3: flakes and set faults (review sets, fixtures, tests, harness premises)

| id | set / test | fault | found by | finding commit | repair commit |
|---|---|---|---|---|---|
| M3-T1c ECJ Depth cubeMiddle | review/M3-T1c | 10 s jvmTimeoutMs ended the JVM at a 200 MB first-dimension allocation under load (model's NegativeArraySizeException right); load flake, not reproduced | lane-T gate before T6 round 3 | b4e4556b5 (flake8 triage) | 74e09a73b (set brought to the text, jvmFirst) |
| M6-flake8 Charge8 | review/M6-flake8 | C2 JIT timing: a background compile between a calibration and a measured call read 40 bytes too many (1 of 150 alone); reproduced at will | M6-G4-r merge gate 2026-10-21 | not found (STATUS) | 5203831c2 and 3432c110f (M6-flake8-f1, -Xbatch) |
| M6-flake4 batch sigquit | review/M6-P1-f1-p7 Batch7 | checks `Thread.State` in a 2,000-char window that holds it by 4 chars of margin; load-dependent | gate at load 15 to 26 | 70f9fbe26 | 71bff2070 (M6-flake4-f1: names `JNI global refs:`) |
| M3-T12 stall | review/M3-T12 | OVER LIMIT 1253 s at 3.4 CPU s twice in gates (09db96f8c, 7485724d); not reproduced in 6 gate runs | lane-T gates | 0d03238a4 | harness bound/diagnose by M6-flake6 (cause not shown) |
| M6-P1-f1 M5-T2c cap | review/M5-T2c | OVER CAP 127.7 vs 60 CPU s although 272 checks passed; later gate 26.7 s | lane-T gate e52ef57b | docs/runs/M6.md 1252 | set/helpers repaired by reviewer (hash not found) |
| M6-P1-f1 C1-codecache-f1 | review/C1-codecache-f1 check 4 | Still required LC_ALL and a fixture-plus-Kotlin private class path after O1's EvidenceJvm integration | merge-window gate 2026-10-19 | docs/runs/M6.md 2672 | reviewer (hash not found) |
| M6-P1-f1 p7 | review/M6-P1-f1-p7 | stale after repairs; reviewer's set repaired 'freshly green' at each gate | gate | not found | not found |
| T3a-f2 M5-T1a | review/M5-T1a | red after 6.1 tables changed (no more specific diagnostic) | lane-T gate a7b0e5ec8 | docs/runs/M6.md 5584 | set brought to the new row by reviewer (hash not found) |
| T6 gate before round 3 / after flake8 | review/M6-T6 steps 4b,5,9 | read every manifest id as a method of all three compilers; ignored `"lang": "kotlin"` (nullableReturn); 4 failures | lane-T gate bc080ab4d | docs/runs/M6.md 6882 | reviewer step (set steps adapted); hash not found |
| T6 round 4 R11 | review/M6-T6 expected/r11.tsv | pin of main's generator at 068797b70 lagged a7fe2ce44 | lane-T gate b77437891 | docs/runs/M6.md 8083 | eef4bcb34 (re-pin) |
| F5 gate 2 | review/M4-T2a | no entry for class names the value format cannot spell (UnsupClassNameGrammar, 18 failures) | lane-T gate e1da8922e | docs/runs/M6.md 7153 | reviewer (set brought to the text; hash not found) |
| T1c deep red | review/M6-F5 check 1 | pinned group N waiting lines which M6-T1c's activation removed | affected deep 2026-10-22 | docs/runs/M6.md 7922 | reviewer (hash not found) |
| G4-r R5 round 4 | review/M6-G4 check 3 | pinned B14Kind V-SYN-2; M6-T3b's marker kind made V-MARK-1 | R5 deep 2026-10-22 | 1626104ce | 65fb001f8 |
| dry-run T3b mm 2 | review/M3-R2 (Canon2) | member table lacks param `kind` ("marker"), ir-spec 2.3 | dry run | docs/runs/M6.md 7381 | reviewer (hash not found) |
| dry-run T3b mm 3 | review/M6-T3a kd4-census | census pin 10 entries; activation adds 12 | dry run | same | reviewer (hash not found) |
| dry-run T3b mm 4 / T1c mm 1 | review/M6-F1, F2, F4 | pinned pre-activation waiting lines (by design) | dry runs | docs/runs/M6.md 7381, 7530 | reviewer (hash not found) |
| dry-run T4c-act | review/M3-T4a ch.1, review/M4-T2a | second Lean emitter and class-set reader lack closed trees (ownership 3.1) | dry run (T2c activation) | docs/runs/M6.md 8048 | reviewer (hash not found) |
| dry-run T2f-act (T4e) | review/M1-S1, M3-T4a ch.7, M4-T2a, M6-T1c | readers predate node boundaries / closed-tree tests | dry run 1 of M6-T4e | docs/runs/M6.md 8410 | M6-T4e F1/F2 (T4e review file) |
| M3-T4a deep, M3-T18 | review/M3-T4a, review/M3-T18 | readers not brought to marker helper methods and class-name guard (T4a 1,7); pins stale for JdkItfMethodref and OwnStaticRowStored (T18) | deep tier | STATUS "Failures under triage" | M6-T1c reviewer step (T4a); T18 not repaired when I read |
| mutation catalog, entries not applicable | mutation/catalog.toml | kotlin-fact-wrong-overload, kotlin-arity-guard-dropped, kotlin-unsigned-classifier-as-signed (F6 item 7); lift-kd2-marker-ctor-body-unchecked, lift-kd3-marker-slot-read-allowed, lift-ks1-final-check-dropped (F6b): patch applies, 0 parts changed (no fixture shows the defect) | planting checks | docs/runs/M6-F6-eight-entries.log; M6-F6b-planting.log | F6b: f084a01f6 restored four lift entries |
| mutation catalog, stale patches | lift-const-d4-loader-defines-classpath, -reused (T3b); lift-cf3-checks-used-classes-only (T2g F1) | c2963f941 replaced the patch site; patch no longer applies | patch refresh | STATUS Findings | owner redefinition, not found |
| mutation, G4 | own-statics-store-into-owned-tree-allowed (3), -pass-writer-allowed (3), -read-anchored-as-allocation (75 of 81) | mutant accepted by checker, then ended by emitter `internal-error` guard; ends parts by another component (left to architect) | planting/patch check M6-G4 | docs/runs/M6.md 4917 | none (guard fires as expected; open question) |
| lift-cf2-name-only | mutation harness | standing harness error at both tiers (internal-failure form), seen in G3, C1-N1, F6, flake7 | mutate checks | STATUS 'standing' | none (owner: the person) |
| hook/t0 stale build dir | local build/fixtures | after a merge, `t0 --affected` compares with HEAD and rebuilds nothing; stale `build/fixtures` made `fixtures list` fail (T6 gate runs); cleared by a full `fixtures build` | builder hook runs | docs/runs/M6.md 6841, 8083 | none (documented) |

## Rounds table (heading-derived, approximate; the others' files are authoritative)

Counted `^#{1,3}` headings with 'reject' or 'approved' (excluding 'request'/'history'), so step 0, text and set steps are included; "waits" rounds are not counted. Final status of every file is approved except M6-G4 (requested).

| file | rejected | approved |
|---|---:|---:|
| F1 | 0 | 1 |
| F2 | 0 | 1 |
| F4 | 1 | 1 |
| F5 | 2 (rounds 1,2) | 1 |
| F6 | 1 | 2 |
| F6b | 0 | 1 |
| F7 | 0 | 1 |
| flake-f1 | 0 | 1 |
| flake2-f1 | 0 | 1 |
| flake3-f1 | 1 | 1 |
| flake4-f1 | 0 | 1 (no verdict heading) |
| flake5 | 0 | 1 |
| flake6 | 2 | 1 |
| flake7 | 1 | 1 |
| flake8 | 0 | 1 |
| G3 | 2 round + 2 step 0 (6 headings) | 2 |
| G4 | 3 (2 step 0) | 1 (step 0); status requested |
| G4-r | 2 | 1 |
| G5 | 0 | 1 |
| G7 | 0 | 1 |
| P1-f1 | 6 | 3 |
| r12-f1 | 0 | 1 |
| S1-f2 | 4 | 1 |
| S1-f3 | 1 (step 0) | 2 |
| S1-f4 | 4 to 7 | 1 to 2 |
| T1a | 2 to 4 | 1 to 2 |
| T1b | 1 | 1 |
| T1c | 1 | 3 |
| T1d | 0 | 1 |
| T1e | 1 | 1 |
| T2a | 1 text + step 0 rounds | 2 |
| T2b | 0 | 1 |
| T2c | 0 | 2 |
| T2d | 3 | 1 |
| T2d-f1 | 4 | 1 |
| T2f | 1 | 2 to 3 |
| T2g | 1 | 1 |
| T2h | 2 | 1 to 2 |
| T3a | 1 | 2 |
| T3b | 0 | 2 |
| T4a | 1 to 2 | 2 to 3 |
| T4b | 3 | 1 |
| T4b-f1 | 2 (step 0) | 1 step 0 + 3 |
| T4c | 2 | 2 |
| T4e | 0 | 3 |
| T5 | 1 | 1 |
| T6 | 3 | 1 |
| T6-act | 1 | 1 |

## Per-component counts (Table 1 only, 19 rows)

- mutation harness (NativeDomain, NativeTraceProbe, RunCatalog, trace/perf): 6 (flake, flake3, flake5, flake7, S1-f3, plus flake-family carry)
- gate scripts / tests / build config: 5 (flake2, flake6, S1-f2 carry, S1-f4 carry, P1-f1 gate-1)
- jvmrun/verify runner + harness (P1-f1 part 7, 7b, O1): 3
- lift (main's field lookup): 1; checker/scan (U+0085 id, scan false leaf): 2 (scan is untrusted)
- frontend/cli test: 1 (M5-T2-f1); generator: 2 (T6-act hook, a7fe2ce44)
- Trusted-component bugs found outside a reviewer round: 0 of these; the lift field-lookup bug (T2f F1) and the U+0085 id were found by reviewer/test writer, not a gate or deep.
- Gates, affected deeps and dry runs found zero wrong answers of lifter, structurer, checker, emitter or Lean definition; every dry-run mismatch was a header or a review-set reader.
