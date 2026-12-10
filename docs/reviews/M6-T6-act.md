status: approved

diff: `main...M6-T6-act`; round 2 is one commit on round 1's head `a61d3dbd9` (`git diff a61d3dbd9..M6-T6-act`): docs only, `docs/generator.md`, `docs/testing.md`, `docs/runs/M6.md`, this file and `STATUS.md`. No code, test or fixture.

## Round 2 (reviewer, 2026-10-23, lane L1 (cores 8,10); nothing timed): APPROVED, no finding

**Verdict: approved (round 2).** The round covered F1's repair and what followed round 1, nothing else. The request was committed before
the round: first line `status: requested (round 2)`, `9107b1ffc`, tree clean. `git diff a61d3dbd9..9107b1ffc` touches only
`docs/generator.md`, `docs/testing.md`, `docs/runs/M6.md`, this file and `STATUS.md`. It changes no code, test, fixture, golden, rule or
`docs/promise/**`. The item-11 command ran first: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0, with no
`MutationNativeTraceTest` stop.

**The property** is round 1's, last item: the texts name the seed set the code selects. In code, `DiffUnits.SEED_SET_FEATURES` is
`Generator.FEATURES_M6` and `KOTLIN_SEED_SET` is `true` (`--lang both`); the chunk default is 10 (`DiffCommand --gen-chunk`).

### F1, read again: repaired as stated

- **docs/generator.md section 10 (line 247)** now reads: "The generated differential uses `m6` (section 14), which keeps all of `m4`'s
  object constructors and instance methods, in the same per-program chunks as before." This is round 1's wording. The rest of the
  paragraph also holds at `m6`, checked on `bin/achates gen --seed 1 --count 50 --lang both`, `m4` against `m6`:
  - m6's manifest keeps all 261 of m4's `Obj` entries, 50 of them constructors, and every other m4 entry; none is lost.
  - It lists no `<init>` of the outer class `G<nnnn>`, so the implicit constructor is still left out, now by the manifest.
  - The chunk is still 10.
  - `achates gen` still defaults to `m2`.
- **docs/testing.md section 10, the `make gate` row (line 340)** now reads: "the m6 generated seed set (docs/generator.md section 14: each
  compiler's entries from the manifest), including constant-table and JDK entries (M5-T4), object constructors and instance methods
  (M4-T5a)". This is round 1's wording, and each clause holds at `m6`.
- **Every sentence of `docs/` that names the differential's seed set**, read against the code. I grepped all of `docs/*.md` and
  `docs/promise/*.md` (records, reviews and notes are history) for `seed set`, `generated differential`, `generated seed`,
  `SEED_SET`, `KOTLIN_SEED`, `FEATURES_M`, `--features m<k>`, `` `m1` ``..`` `m6` ``, `fixed seed` and `generated set`:
  - **Present tense, naming a feature set, all `m6`:**
    - generator.md: 16 (`--features`: "`m6`: section 14 (the seed set of the differential)"), 247 and 328 (`SEED_SET_FEATURES` is
      `FEATURES_M6`);
    - testing.md: 84 (`achates gen --seed 1 --count 50 --features m6 --lang both`, packages of 10) and 340.
  - **Present tense, naming no feature set, consistent with the code:**
    - generator.md: 63 (the manifest is read "to select each compiler's entries of the seed set (section 14)"), 148 (8.2: `--lang both`
      and the three compilers; `KOTLIN_SEED_SET` was `false` only until M2-T2b) and 330 to 336;
    - testing.md: 82 and 98.
  - **History:** generator.md 227 ("Before M4-T5a ... was `m3`"), 298 ("used `m5` ... until M6-T6-act moved it to `m6`"), 328's first
    sentence and 332 ("a limit of 5, as `m5` allowed").
  - **Other senses:** value-format.md 213 ("generated set" is `jvm-run`'s input file). conformance-format.md 233 ("fixed seed" is the
    conformance rows). testing.md 184 ("generator (M1, M2, M6)" is the owner column). promise/soundness.md 243, 261 and 279 say "generated
    programs" and name no feature set.
  - **No hits:** fixture-format.md, ir-spec.md, ownership.md, naming.md, mutation.md and scan.md never name the seed set's feature set.

  No sentence names `m5` (or another set) as the current seed set, so the builder's sweep in the request holds. My sweep found the same
  five sentences that `texts6a.py` reads, plus generator.md 63, which names no set.

### Runs (each alone, recorded; no set edited, nothing new filed)

The 1-minute load was 1.6 to 2.7 (other lanes). CPU is user + sys of the set's process tree.

| Set | Result | Wall | CPU |
|---|---|---|---|
| review/M6-T6-act | **45 ok, 0 failed** (round 1: 42 ok, 3 failed); step 4 `texts6a.py`: generator.md 16, 247, 328 and testing.md 84, 340, all `m6` | 13.4 s | 17.2 s |
| review/M6-T6-act `--deep` | **47 ok, 0 failed** (round 1: 44 ok, 3 failed); 50 programs in chunks of 10; step 5: smoke differential of programs 0 and 1, 335 of 335 pass, 0 mismatches; the 30 hook-built entries pass | 45.2 s | 53.5 s |
| review/M6-T6 | **41 ok, 0 failed**, as in round 1 | 18.6 s | 25.4 s |

**Filed this round:** nothing. Round 1's set is unchanged, and its step 4 is F1's fixture: it fails on round 1's head `279d67012` and
passes now.

**Kept from round 1:**
- the property;
- the hook `c095b020f` (it stays);
- the plants (`expected/plants.txt`);
- O1 to O3, which are for the architect.

**Next:** the builder's gate on lane T, which must be green and must record the quick differential's +4,400 methods and its CPU share;
then the merge.

## Round 2 request (builder, 2026-10-23, lane L1 (cores 8,10); nothing timed)

Round 1 (kept below as the reviewer wrote it) rejected on one finding, F1 (a text). Repaired as the reviewer stated it:

- `docs/generator.md` section 10: "The generated differential uses `m5`, retaining all of `m4`'s object constructors and instance methods, ..." is now "The generated differential uses `m6` (section 14), which keeps all of `m4`'s object constructors and instance methods, ...". The rest of the paragraph stays and holds at `m6`: the manifest lists no entry for the outer Java class's implicit constructor (`GeneratedEntries` selects the manifest's), `m6` keeps `m4`'s `Obj` constructors and instance methods, and `achates gen` still defaults to `m2`.
- `docs/testing.md` section 10, the `make gate` row: "the m5 generated seed set" is now "the m6 generated seed set (docs/generator.md section 14: each compiler's entries from the manifest)". The rest of the row is kept (constant-table and JDK entries, object constructors and instance methods).

**Every other present-tense sentence of `docs/` that names the differential's seed set** (a case-sensitive `grep` for `` `m1` ``..`` `m5` ``, "seed set", "generated differential", "generated seed set", "SEED_SET", "fixed seed", "50 programs" over `docs/` without the records, reviews, notes and `decisions.md`; `git grep` ignores case here), each read against `DiffUnits.SEED_SET_FEATURES` (`Generator.FEATURES_M6`) and `KOTLIN_SEED_SET` (`true`): `generator.md` 16 and 328 and `testing.md` 84 name `m6` already; 63 names no set; 148 (8.2) is about the compilers and the `nop` condition of M2-T2b, with no feature set; 227 (`m3` before M4-T5a), 298 (`m5` "used ... until M6-T6-act moved it") and 332 ("a limit of 5, as `m5` allowed") are history; `testing.md` 82 and 98 name no set; `value-format.md` 213 says "generated set" for `jvm-run`'s input file, no feature set. None else named `m5` as the current set, so none else changed.

**Run** (the reviewer's set is not mine: run alone, recorded, never edited): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` first, exit 0 (up to date, 2.7 s, no `MutationNativeTraceTest` stop). Then `bash tests/fixtures/review/M6-T6-act/run.sh`: **45 ok, 0 failed** (round 1: 42 ok, 3 failed), 13 s wall and 16.7 CPU s. Its step 4 (`texts6a.py`) now finds five sentences, all `m6`: `generator.md` 16, 247 and 328, `testing.md` 84 and 340. No other set was run; the only file in `tests/fixtures/review` that pins the changed wording is this set's own (`texts6a.py`, `README.md`), and the other sets that name the two texts do so in comments.

**Kept from round 1:** the activation's code (`b8175d21d`), the hook `c095b020f` (it stays, as the reviewer ruled), the record `docs/notes/m6-t6-act.md` and the run entry. O1 to O3 are for the architect, not for this round. No gate on this lane; the quick differential's CPU share is lane T's question (see `STATUS.md`).

## Request (round 1, retained)

Implements:

- `plan/M6-tasks.md`, "Order" item 6 (M6-T6's activation: `m6` into the gate's seed set after the last activation it uses) and M6-T6 ("`m6` joins the gate's fixed seed set at its activation ... The feature histogram has no zero bin for `m6`'s features"; R11)
- `docs/generator.md` section 14, last paragraph (the lane-T activation selects each compiler's entries from the manifest, `nullableReturn` for Kotlin only), brought to the change; sections 1, 5 and 12 for the sentences that named `m5` as the seed set; `docs/testing.md` section 4's sentence on the generated seed set
- `docs/fixture-format.md` 9.1 (the input hook `gen(int)` of an object input) and `docs/ir-spec.md` 7.1 (the run: the entries, and with the closure what they call), read for the two changes below that the texts do not give

The change is in `frontend/cli` and `generator` only (untrusted paths): `DiffUnits`, `GeneratedEntries` (new), `GeneratedDump`, `GoldenIr` (the family check, `generated`'s `closure`), `ExtractionMemo` (a comment); `M6Programs` and `M6GeneratorTest`. Nothing under `frontend/{ir,lift,structure,own,emit,kotlin}`, `lean/` or `tests/fixtures`. The record, each finding with its evidence and the acceptance: `docs/notes/m6-t6-act.md`; the run: `docs/runs/M6.md`, "M6-T6-act".

**What the reviewer should read first.** The brief is the seed selection and each compiler's entries from the manifest. Four changes beyond it were forced by the first runs of the activation (the note's table), and one of them is the generator's:

1. the closure for the seed set (`GoldenIr.generated(..., closure)`): the manifest lists the entries and not their callees, and without the closure 200 of `kotlinc`'s 2,907 entries are `UNKNOWN_EXTERNAL`;
2. the family check takes m6's class names (without it the first dump stops);
3. `generatedRanges` resolves every part of the header (the limit 5 dropped `jdkCopy`'s bound once the header said M6; the probe failed with `out-of-memory` rows);
4. **the data class's `gen(int)` hook in `M6Programs`, in its own commit `c095b020f`** (`git revert c095b020f` takes it back alone): without it the five data-class entries of each program are `error` in the differential (`NoSuchMethodException ... <init>()`), so the gate on lane T would be red at 750 entries. The reviewer decides whether it stays on this branch (STATUS "Needs a human", the same route as M6-T4c's recipe repair). `M6GeneratorTest`'s R11 pins (m1 to m5) and `review/M6-T6` (41 ok, `--deep` 117 ok) pass unchanged.

The differential of the generated set (the quick profile) runs in the gate on lane T; here the smoke profile ran as the commit hook runs it: 8,621 of 8,621 methods pass, 0 mismatches. The gate's CPU share is the open question of the activation (+4,400 methods, about +31%): the note says what is and is not measured.

## Round 1 (reviewer, 2026-10-23, lane L1, cores 8 and 10; nothing timed)

**Verdict: rejected (round 1), one finding (F1, a text).** The code of the activation holds the property on every check and plant below.
The request was committed before the round (first line `status: requested`, `279d67012`, tree clean). The item-11 command ran first:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0, up to date, and no `MutationNativeTraceTest` stop.

**The property** (plan/M6-tasks.md, M6-T6 and "Order" item 6; docs/generator.md sections 5, 13 and 14; docs/fixture-format.md 9.1):

- The differential's generated seed set is `achates gen --seed 1 --count 50 --features m6 --lang both`.
- Each compiler's units compare exactly the manifest's entries for its source language, in the manifest's order, and nothing a compiler
  adds. So `nullableReturn` is kotlinc's alone.
- Every entry is ACCEPTED and modeled. The dump of the extraction goldens and the replay of one method select alike.
- The header's bounds reach the inputs. The data class's objects come from its `gen(int)` hook, which is no entry.
- R11 holds (m1 to m5 byte for byte), and the gate's seed has no zero bin.
- The texts name the seed set the code selects.

**Filed:** `tests/fixtures/review/M6-T6-act/` (README.md has the table):

- `run.sh` (the gate part about 22 CPU s; `--deep` about 82);
- `tools/Units6a.java`, `act6a.py` and `texts6a.py`;
- `tools/plant6a.sh`, with its record in `expected/plants.txt`.

On the branch: plain 42 ok, 3 failed (all F1); `--deep` 44 ok, 3 failed (all F1).

### F1: two live sentences still say the differential's seed set is `m5`

- `docs/generator.md` section 10 (line 247): "The generated differential uses `m5`, retaining all of `m4`'s object constructors and instance
  methods, in the same per-program chunks as before."
- `docs/testing.md` section 10, the `make gate` row (line 340): "`achates diff --method all --profile quick` (the method differential,
  check 2: the judged ACCEPT methods of the fixtures and the m5 generated seed set, including constant-table and JDK entries (M5-T4), …".

The request says the texts that named `m5` as the seed set were brought to the change (generator.md sections 1, 5 and 12, and testing.md
section 4); these two were missed. Both moved from `m4` to `m5` at M5's activation (`553c8e318`), with the code.

- **Evidence:** `tools/texts6a.py` (run.sh step 4) reads `DiffUnits.SEED_SET_FEATURES` from the source. It then reads every present-tense
  sentence of the two texts that names the differential's seed set (five today). On the branch, two of the five name `m5` and the code
  selects `m6`: FAIL. On `main`'s two texts and `main`'s `DiffUnits.java`, all five name `m5`, as `main`'s code selects: ok.
- **Repair (docs only):** bring both sentences to `m6`. For example, section 10: "The generated differential uses `m6` (section 14), which
  keeps all of `m4`'s object constructors and instance methods, in the same per-program chunks as before." testing.md: "… and the m6
  generated seed set (docs/generator.md section 14: each compiler's entries from the manifest), including constant-table and JDK entries
  (M5-T4), …". The rest of each sentence stays true at `m6`. In particular, the outer Java class's implicit constructor is still no entry:
  the manifest does not list it. The set's step 4 then passes. No product code changes.

### The hook (`c095b020f`): it stays on this branch

The request leaves this decision to the reviewer. The hook is the form docs/fixture-format.md 9.1 names: Java's `static C gen(int seed)`;
Kotlin's `companion object { @JvmStatic fun gen(seed: Int): C }`.

- **On the JVM:** under the three compilers, for all 50 programs, `gen` is static, returns `C`, and is fresh, non-null and of class `C`
  itself. It is deterministic and gives (seed − 3, 5·seed), as section 14 says (`Units6a`'s `hook` lines).
- **No entry:** the manifest lists no entry for it, and no unit selects it.
- **No record moves:** with `M6Programs` before `c095b020f` (plant `no-hook`), every one of 728 checker records of 4 programs under the three
  compilers equals the record with the hook (`act6a.py same`).
- **End to end:** the smoke differential of programs 0 and 1 (`--deep` step 5) passes 335 of 335 methods, 0 mismatches. That includes, under
  each compiler, the five entries whose object input only the hook builds (30 pass).
- **R11:** review/M6-T6 step 6 matches main's generator (441 requests).
- **Alone:** the commit's reverse patch applies cleanly to HEAD (`git show c095b020f | git apply -R --check`). It touches
  `docs/generator.md`, `M6Programs` and `M6GeneratorTest` only.

### What I tried that did not break it

- **The selection** (`act6a.py units`, my reading of the manifest), on 10 programs (plain) and on the gate's own 50 in chunks of 10
  (`--deep`):
  - The units select 2,857 (javac), 2,857 (ECJ) and 2,907 (kotlinc) entries: the manifest's for each language, in order.
  - The 50 `"lang": "kotlin"` entries are kotlinc's alone: 50 `nullableReturn` under kotlinc, 0 under javac and ECJ.
  - There is one unit per compiler and chunk, and each unit holds only its chunk's programs.
  - Every entry is ACCEPTED in its document and is in its package's `Main.lean` registry, so none is `not modeled` (8,621 of 8,621).
  - The dump has the same 15 units, and its Lean modules equal the differential's byte for byte (75 modules).
  - No document holds an entry of the other language.
  - The rest of each document is the closure of its entries' callees: 500 methods, 150 of them REJECTED, all kotlinc's marker methods
    (KD3).
- **The bounds:** every `bound` of every source header (`// milestone: M6`) reaches the units' input ranges under its compilers (`#2 in
  -3..40` of `jdkCopy`, 50 methods under each compiler), and no other range appears.
- **Replays of one method** (section 13): the last program's `nullableReturn` (kotlinc's unit only), its `Data#<init>(II)V` and its first
  entry. Each replay exits 0, and each compiler's unit holds that program's entries for its language.
- **Against the class files:** the class files' selection of m5 and before, on the same m6 classes, lists 2,507 / 2,507 / 2,607 methods. The
  manifest's selection drops only kotlinc's 50 `defaultValue$default`, each synthetic. No method that the m5 seed set compared is lost.
  What the manifest leaves out of the classes is listed by `Units6a`'s `c` lines:
  - implicit constructors and `<clinit>`;
  - the record's and the data class's object methods;
  - the accessors (`x()`/`getX()`, `left()`, `value()`);
  - the `$default` and marker methods;
  - the hook.
  The accessors are reached through the closure where an entry calls them.
- **The gate's seed** (seed 1, 50 programs, `--strict`): exit 0. Neither histogram has a zero bin (210 and 31 bins); the 24 m6 bins
  (`kotlin:*`) are positive, smallest 50.
- **Plants** (`tools/plant6a.sh`, `expected/plants.txt`, about 95 s): the control has no FAIL. Each of twelve slips is reported:
  - `SEED_SET_FEATURES` back to m5;
  - `GeneratedEntries` ignoring `lang`, taking only unmarked entries, or reading ECJ as Kotlin;
  - `DiffUnits` selecting by the class files;
  - no closure in the differential, and no closure in the dump;
  - the dump reading Kotlin's entries for javac;
  - `generatedRanges` with the limit 5;
  - the family check taking `Obj` only;
  - the hook's values changed, and no hook.

  A dump that selects by the class files is no plant: with the closure it reaches the same methods, and a document does not mark its
  entries, so its files equal the control's.
- **The other readers of the selection:** `affected`, `evidence` and `reduce` go through `DiffUnits.generated` or `generatedIndex`.
  `NearMissCommand` and `GeneratedObjectsTest` keep the class files' selection with `Obj`, as at m5.

### My sets that read the seed set or `DiffUnits` (`git grep`), each alone on this branch, unchanged

None of these sets is moved by the change, and none was edited. Each line gives the result and the wall time; the 1-minute load was 2.5 to
5.3 (other lanes).

| Set | Result | Wall |
|---|---|---|
| review/M6-T6 | 41 ok, CPU 25 s | 18.5 s |
| review/M6-T6 `--deep` | 117 ok, CPU 92 s | 64.9 s |
| review/M5-deeprow-f1 | all pass | 8 s |
| review/M5-deeprow-f1 `--deep` | all pass; its 12 plants of `DiffUnits`/`Resolver`/`HeaderParser`/`InputGenerator` still reported | 37 s |
| review/M4-T15b | all pass | 2 s |
| review/M6-T1d | 6 ok | 12 s |
| review/M5-F3b-f1 | all ok | 2 s |
| review/M5-F3b-f2 | all ok | 8 s |
| review/M3-T6 | all ok | 16 s |
| review/M4-T3b | all ok | 3 s |
| review/M5-F3a | all ok | 10 s |
| review/M5-T2c | 272 checks ok | 18 s |
| review/M6-G4 | ok | 13 s |
| review/M6-G4-r | ok | 23 s |
| review/C1-S4-f1 | 0 failed | 6 s |

review/M6-G3 and review/C1-S5-f1 match only in by-hand step-0 probes, which their `run.sh` does not run.

### Observations (no fixture; not findings of this activation)

- **O1 (architect, t0's selection):** `Affected`'s lists (`GENERATION`, `DIFF_TOOL`) do not name `DiffUnits.java`, the new
  `GeneratedEntries.java` or `GeneratedDump.java`, and neither does docs/testing.md's table of what is affected. A change to the seed
  set's selection alone (only `GeneratedEntries` or `DiffUnits`) therefore makes t0's `diff --affected` leave out every generated unit. The
  gate still runs them, and the keys of their results cover what they read. For `DiffUnits` this predates the branch.
- **O2 (the hook's inputs):** the hook gives x in −3.. and y = 5·seed over the profile's seeds, never an edge value, so
  `dataComponents`'s `x + y` never overflows in the differential. 9.1 does not ask a hook for edge values, and `dataCopy`'s `d.x + dx` and
  `copy(II)` take edge values through their int parameters.
- **O3 (C2's scale step):** at `m6` the generator at scale has about 58 entries a program instead of 28. That is about 1.72 million
  methods at 9,999 programs against C1-S6's 846,588, so `make deep`'s generator step costs about twice as much. The record does not say
  so (`docs/notes/m6-t6-act.md`, "What this record cannot show").

**Next:** the builder's docs-only repair of F1 and a round-2 request, then round 2 (run.sh plain and `--deep`). After approval come the
builder's gate on lane T and the merge.
