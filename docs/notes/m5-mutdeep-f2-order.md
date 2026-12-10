# M5-mutdeep-f2: a test whose written bytes depend on a per-JVM choice (architect, 2026-10-14)

The evidence for the tenth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`;
decision "M5-mutdeep-f2, step 1, a test's written bytes and a per-JVM choice"), after the
builder's stop at O1's Z4 comparison on `7374400c` (recorded at `6c1b8502`).

## The stop, read from the builder's records

`docs/notes/m5-mutdeep-f2-domain-data/j10-Z/O1/` and `docs/notes/m5-mutdeep-f2-z.md`.

- O1's series ran on one commit from Z1's empty store. Its comparison (`comparison.log`) prints
  `Z4: base=1643 plant=1648 removed=18 added=23 expected=5`: the five expected `red-T-own` rows
  are present, and 18 rows are removed and 18 more added.
- The 36 rows are the writes of the 18 stand-ins `spec/F00.class` to `spec/F17.class`, one in
  each run (`openat`, flags 193, opened), beneath `compile/<shard>/<temporary>/`. Z2 replaced each temporary as it
  should. What differs is the shard, the first two hexadecimal digits of `CompileCache`'s key:
  all 18 moved (F17: `0e` in base T, `76` in O1).
- `base-F17.javap` lists `inc` then `dbl`; `O1-F17.javap` lists `dbl` then `inc`.
- `CompileCache.key` (`frontend/fixture`, `main`'s, unchanged) hashes the run-wide parts (the
  compiler's version and flags, the class path's file names) and the source's file name and
  bytes. So a different method order is a different key, a different shard and a different
  held entry. Z2 replaces only what a run made and removed, never a held shard, as it must.
- T1's pair on the same commit passed Z4 exactly: base T and T1 drew the same order. With two
  outcomes, a pair coincides about half the time.

## The writer

`frontend/cli/src/test/java/achates/cli/PackPlanTest.java`, the same blob (`9c472e1c`) on `main`
(`6fa9d270`, 2026-10-14), at the merge base (`e9e38f2b`) and on the head: f2 has not touched it.

- `fixture(dir, pkg, name, methods)` (:102 to :112) writes one stand-in source beneath the
  test's `@TempDir`, its methods by `methods.forEach` (:108; the builder's ":107" is the line
  before it), in the order the map iterates.
- `fixturesOfADirectoryShareAPackageUpToTheChunkAndEachGoldenBlockIsInIt` (:141) calls it 18
  times with `Map.of("inc", "a + " + i, "dbl", "a * 2")` (:143), then runs `fixtures build` and
  `fixtures lean` in process (`lean()`, :114 to :125), so `CompileCache` keys each source.
- `Map.of` with two entries is `ImmutableCollections.MapN`. Its iteration starts at a place and
  in a direction drawn from `SALT32L` and `REVERSE`, which the class draws once per JVM (the
  builder's `JDK-ImmutableCollections.javap` and `JDK-MapNIterator.javap`).
- The other six calls pass one entry (:136, :159, :160, :170, :171, :226): one order.
- The test's assertions hold in both orders: they look for `def spec.F%02d.inc ` and
  `"spec.F%02d#inc(I)I"` with `contains`, and count `def registry` once.

## The probe

`docs/notes/m5-mutdeep-f2-order/probe.sh` with `Probe.java`, output `probe.out`, 5.3 s, its
scratch beneath `/var/tmp` (removed at its end). It ran twice: the first run (5.5 s) printed a
copy-check line with a trailing blank, so `probe.sh` trims it and ran again; `probe.out` is the
second run's. The first gave the same two texts, 17 and 15. It runs no achates, no Gradle and no test.

- `Probe.java` holds a copy of the helper's lines and the 18 calls; `probe.sh` checks the copy
  against `main`'s blob (three exact lines) and prints the lines it copies.
- Each JVM writes the 18 texts and prints F17's first method, a digest of the 18 texts, the
  class's `REVERSE` and the salt's low bit, and whether the same two entries handed over in the
  two orders (two `LinkedHashMap`s) give the same bytes: the planted reordering.
- Two forms: *as-is* (the helper as on `main` and the head) and *sorted* (the same entries
  written in the order of their names, `new TreeMap<>(methods).forEach`).
- 32 JVMs per form: 24 with the default class-data sharing, 8 with `-Xshare:off`.

| form | texts over 32 JVMs | F17's first method | the planted reordering |
|---|---|---|---|
| as-is | 2: 19 and 13 | `dbl` 19, `inc` 13 | different bytes, in every JVM |
| sorted | 1 | `dbl` 32 | the same bytes, in every JVM |

- *As-is,* the order follows the salt drawn at the JVM's start, with or without class-data
  sharing: `REVERSE` alone does not decide it (both orders occur with each value), the salt's
  place does too. So no JVM option or launch fixes it, and nothing short of the writer does.
- *Sorted,* the text is one of today's two (`dbl` first, the digest of the 19), whatever the
  JVM drew, and an input in either order writes it.

## On `main`

- The test is the same blob on `main`. So on `main` too, each JVM that runs it writes one of
  two texts for each of the 18 stand-ins, and `fixtures build` keys whichever it wrote.
- Is anything of it compared across runs on `main`? No (read on `main`'s tree, `6fa9d270`):
  - its verdict is the same in both orders (its assertions, above);
  - `main` runs the test JVM with the store its environment gives (`ACHATES_CACHE`, the session's
    or the tier's, when it is set; otherwise one beneath the test's own root, its scratch), so
    each order is its own key: at most two entries per stand-in, a miss the
    first time a store meets an order and a hit after it. Nothing on `main` lists that store or
    compares its rows, or the test's `@TempDir`, between two runs;
  - `git grep -l PackPlanTest main` names the test, three notes (a Gradle input listing,
    `docs/notes/c1-s2-f1-build.md`; `gate-budget.md`; `m5-f3b-f1.md`) and a run log
    (`docs/runs/M5.md`), and no script or code; `main`'s readers of test reports
    (`scripts/prove-t0warm.sh`) read a stand-in project's, and `main`'s readers of a compile
    store (`mutation/RunCatalog.java`, `scripts/prove-deep-verdict.sh`) read mutants' stores.
- So on `main` the choice costs at most one compile per stand-in per new order, and changes no
  verdict. It is a nondeterministic input all the same, and f2's T is the first thing that
  compares the rows it reaches.

## The sweep: the CLI's tests

Every file of `frontend/cli/src/test/` on the head `6c1b8502`, read in full (67 test classes) or
listed (the 22 resources: the recorded build reports with their `cases.tsv` and `README.md`,
and `m5-t9/object.json`; nothing writes them). Two read-only passes, each from a grep of every
source of a per-JVM choice (below) and then each hit in context, following its value through the
test's helpers and into the code under test where the test hands it over. Production code was
read only to follow a route.

*What a member is.* A choice made per JVM, per process or per run, not by the source and the
declared inputs, that reaches: a key or a store entry's name (any store); a path opened outside the
writer's own scratch; a record compared across runs; or a written byte that some reader's result
depends on (a command's output, a check's verdict). Bytes that vary but that every reader ignores by
its own construction (it sorts the entries, or reads names and contents and not times) are checked,
not members: they move no result.

*Sources looked for.* `Map.of`, `Map.ofEntries`, `Map.copyOf`, `Set.of`, `Set.copyOf`,
`toUnmodifiable*`; `HashMap`, `HashSet`, `toSet`, `toMap`, `groupingBy` (a member only over keys
hashed by identity); `identityHashCode`, `IdentityHashMap`; `Random`, `Math.random`,
`ThreadLocalRandom`, `SecureRandom`; `UUID`; the clock (`nanoTime`, `currentTimeMillis`,
`Instant.now`, a zip entry or a commit stamped with the time); process and thread numbers;
`@TempDir` and `createTemp*`; `Files.list`, `walk`, `find`, `newDirectoryStream`, `listFiles`;
executors, threads and parallel streams; reflection's member order (`getMethods`).

**Member** (one):

| site | choice | outcomes | reaches | disposition |
|---|---|---|---|---|
| `PackPlanTest.java`:143, iterated at :108 | `Map.of` of two entries, `forEach` | 2 per JVM (one salt for all 18 stand-ins) | the written `spec/F%02d.java` → `fixtures build` with no `--cache` (:117) → `FixturesCommand`:204 → `CommandStore.create` → the store of `ACHATES_CACHE` → `FixtureBuild`:183 `CompileCache.key` → `compile/<2 hex>/<key>`; and the class files `fixtures lean` reads (:122) | Ω1 |

**Checked, not members.** Each site with its reason (file names without their directory).

| reason | sites |
|---|---|
| bytes that vary with the clock, every reader ignoring the time (names and contents read, no key, no store, nothing compared across runs) | `ExtractCommandTest`:91 (`extract` reads entry contents; it has no memo); `AffectedCommandTest`:69, :159 (a launched `git commit`'s date; `affected` and the `--affected` commands read changed paths, and no commit id reaches a key or a checked output, `AffectedCommand`:103 to :150); `MutationClassFilesTest`:69 to :75, `MutationKeyCodeTest`:48 to :49 (every `jar()`), `MutationReferencesTest`:52 to :59, `ScanCommandTest`:257 to :260 (readers by entry name and contents; `MutationClassFilesTest`:104 patches a fixed offset); `ExtractionMemoTest`:458, :466, :489 (the time is the test's subject, "other times, other bytes of the file": `ExtractionMemo.codeHash` and `identity` read names and uncompressed bytes, sorted, `ExtractionMemo`:227 to :233); `LayeredStoreTest`:27 (a listing compared in the same JVM) |
| an entry order in a written scratch jar that every reader sorts | `MutationKeyCodeTest`:100 and :112, iterated at :49 (`ClassFiles.jar` keys entries in a `TreeMap`, `mutation/ClassFiles.java`:284; the results, "only in B" and the refusal of a name in two jars, are the same in both orders) |
| one entry or none: one order | `PackPlanTest`:136, :159, :160, :170, :171, :226 (these reach the store too, with fixed bytes); `ClosedWorldAnalysisTest`:33; `DiffPreparationTest`:96; `DocumentDerivationTest`:38; `LeanBuildTest`:111; `LeanRewritesTest`:91, :109, :118; `GoldenIrTest`:45 (to `GoldenIr.writeAll`); `LeanPackageTest`:63, :64 (`LeanPackage.write`, each file by its own name); `EvidenceJudgeTest`:90 to :416 (33 sites, looked up only); `LayeredStoreTest`:129, :130; `MutationClassFilesTest`:92, :94, :96, :99; `MutationKeyCodeTest`:65; `MutationHitsTest`:137; `MutationKeepShapeTest`:134, :135; `MutationStoreWalkTest`:31; `MutationNativeTraceTest`:146, :185, :190; `MutationTestReadsTest`:36, :50 to :56, :61, :62, :65, :69, :78, :82, :98, :105, :109, :110, :117, :124; `MutateCommandTest`:163, :165; `SeedSetTest`:50 |
| two or more entries, read in memory only (looked up, compared with `equals`, sorted, or in an exception's text) | `DiffUnitsShapesTest`:66; `LeanPackageTest`:19 (`DiffUnits.hash` sorts by a `TreeMap`, `DiffUnits`:584); `LayeredStoreTest`:97, :132; `DiffUnitsBoundsTest`:50, :73, :193; `ExtractCommandTest`:188; `ExtractionMemoTest`:306; `LayeredStoreTest`:115; `MutateCommandTest`:161, :162 (`launchEnvironment` into a map compared by `equals`), :164; `MutationClassFilesTest`:19; `MutationKeepShapeTest`:50; `MutationReferencesTest`:22 (a sorted set printed into memory); `MutationNativeTraceTest`:106, :149, :223, :244, :295, :298, :304; `MutationTestReadsTest`:116, :127 |
| `HashMap` or `HashSet` over `String`, `Path` or `Long`, or never iterated | `EvidenceJudgeTest`:98; `GeneratedMemoryTest`:59; `AffectedCommandTest`:125; `MutationNativeTraceTest`:150, :221, :236; `MutationTestReadsTest`:97 |
| ordered by construction (`LinkedHashMap`, `LinkedHashSet`, `TreeMap`, `TreeSet`; a `Map.of` read only by `get`) | `CommandLoadingTest`:86; `DiffUnitsBoundsTest`:117, :118, :164, :213; `DiffUnitsModulesTest`:47, :57; `LeanRewritesTest`:70; `IrRewritesTest`:120; `GeneratedArraysTest`:41, `GeneratedObjectsTest`:207, `GeneratedMemoryTest`:38 (`DiffUnits.SEED_SET_COMPILERS`); `MutationKeyCodeTest`:38, :94, :96; `MutationKeepShapeTest`:49; `PackPlanTest`:230, :237 |
| a listing sorted before use | `GenCommandTest`:39; `GeneratedArraysTest`:45; `GeneratedKotlinTest`:74; `GeneratedMemoryTest`:37; `GeneratedObjectsTest`:38; `LayeredStoreTest`:23; `ExtractionMemoTest`:446, :477; `PackPlanTest`:129; `MutationClassFilesTest`:70 to :72; `MutationReferencesTest`:33; `MutationDomainTest`:31, :32; `RuntimeImportsTest`:44, :45 |
| a listing in the test's scratch that is counted, matched, or has one candidate | `EvidenceJudgeTest`:247, :423; `ExtractionMemoTest`:162; `GenCommandTest`:119, :124; `LayeredStoreTest`:77; `GeneratedObjectsTest`:42 (which failing class is reported first, in memory); `MutateCommandTest`:102; `MutationHitsTest`:171; `MutationTestReadsTest`:91; `MutationKeepShapeTest`:32, :33 and `MutationKeyCodeTest`:90 (`findFirst` among the install's two jars, one candidate) |
| a walk over checkout files outside the scratch that opens every file, no early exit (the set of opened paths fixed) | `LeanBuildTest`:54; `ExtractionMemoTest`:424; `MutationKeyCodeTest`:28 to :33 |
| never run | `GeneratedMemoryTest`:159 to :162 (`main("replay")`: its unsorted walk ends at the first mismatch, but nothing launches `replay`; the one launch, :92, passes `heap`) |
| threads deciding an order in memory, or which worker writes a content-addressed entry in the test's scratch | `ConformanceCommandTest`:32, :163 to :176; `DiffUnitsModulesTest`:34, :42; `ExtractionMemoTest`:380 to :417; `LeanBuildTest`:103, :108 and `DiffPreparationTest` (`Diff.run`, results by index); `MutationHitsTest`:82 to :96, :102 to :109; `MutationDomainTest`:40 to :44; `MutationNativeTraceTest`:35 to :37 |
| reflection's member order, assertions only, or one candidate | `GeneratedKotlinTest`:53 (inputs by `Rng.forStream(seed, name + method)`, :61); `ProgressSidesTest`:20; `MutationKeyCodeTest`:43; `MutationKeepShapeTest`:39 |
| temporary names and `UUID` scratch names reaching only arguments, outputs compared in the same JVM, scratch stores and scratch builds | `@TempDir` in every file; `MutationDomainTest`:21; `MutationClassFilesTest`:67; `MutationReferencesTest`:50, :142; `ScanCommandTest`:61 (`String.hashCode`); `LeanBuildTest`:73 to :77, `GoldenIrTest`:366, `LeanCommandTest`:114 (a package's build file naming a scratch path, built in that scratch); `MutationHitsTest`:77 to :81, :139 to :142, :155 to :160 and `NearMissCommandTest`:24 (private stores). No key the commands compute holds an absolute path: `CompileCache.key` the file's name (`CompileCache`:40); `CacheKey.file` bytes (`CacheKey`:53); `JvmRunner.classpathHash` and `RuntimeKey.of` relative names, sorted; `ExtractionMemo.classPathHash` contents; `GenRun`'s key no output path; conformance's key the case file's bytes |
| fixed text into the shared store | `EvidenceCommandTest`:111, :209; `EvidenceJudgeTest`:42, :271; `ExtractionMemoTest`:75; `FixturesCommandTest`:39; `GoldenIrTest`:128; `WaitingCommandTest`:49 to :51, :73 |
| no candidate site | `MutationRowsTest`, `MutationToolCommandTest`, `MutationChangedPathsTest`, `MutationTraceRecordTest`, `PipelineFailuresTest`, `ObjectShapesTest`, `VersionTest`, `ValidateIrCommandTest`, `RunCommandTest`, `SnapshotFifoTest`, `NodeNotHandledCommandTest`, `ObjectJvmCommandTest` (`--no-cache`) |

*A measurement that agrees.* T1's pair (two JVMs, two sets of `@TempDir` names, every in-process
store row red before R2) shows 0 rows removed and exactly the plant's added, and O1's pair differs
only in the 18 rows above. So no choice with many outcomes (a temporary name, a `UUID`, the
clock, an unseeded `Random`) reaches a store name in the fast and gate tests: it would have moved
a row in both pairs. Only a choice with few outcomes can coincide in a pair, which is why the
sweep reads the code and does not rest on the runs.

*Read, outside the class.* `GenCommandTest`:30's comment says `--root` keeps the gen memo in the
test's directory. That is not so when `ACHATES_CACHE` is set (`GenCommand`:53 reads the
environment first). The gen key holds the seed, count, language, features, near-miss and the
generator's code hash, so the shared entry is deterministic: not a member. The comment is
`main`'s and is left as it is.

## The sweep: `mutation/`'s code

Every Java source of `mutation/` read in full (`ChangedPaths`, `ClassFiles`, `CompareTestReads`,
`ControlCheck`, `DomainCacheCosts`, `DomainCompileCosts`, `DomainLines`, `DomainPlatform`,
`DomainProbe`, `KeepCode`, `KeyCode`, `NativeDomain`, `NativeTrace`, `NativeTraceProbe`,
`References`, `RunCatalog` (all 5,156 lines), `ShapeCode`, `StoreWalk`, `TestReads`, `TraceKinds`,
`TraceRecord`), with `test-reads.sh` and `test-reads.init.gradle`; one read-only pass from the same
grep, plus the shell's sources (`$RANDOM`, `$$`, `mktemp`, `find`, `ls`, `sort`). The patches,
`catalog.toml` and the declaration files are inputs, not code.

*What a member is here.* The same, with the harness's own outputs: a record or listing compared
with another run's or tree's, a digest or key, the set of rows compared, or which path is opened.

**No open member.** Two sites put a value drawn per run into the `real` column of a row that
`CompareTestReads` compares (`Row.key`, `CompareTestReads.java`:13, holds the path; the projection
at :94 to :118 replaces only store temporaries):

| site | value | rows that carry it | decided by |
|---|---|---|---|
| `test-reads.sh`:11, `mktemp -d "$task_parent/T.XXXXXXXX"` | T's own scratch name, new each run | `red-T-own` rows (`TestReads.java`:54), whose real path lies beneath it | base T has no row beneath T's scratch (its own requirement, the fifth note; a stop otherwise), so a `red-T-own` row is only ever a plant's, and a plant's are written from its printout (Z3; `CompareTestReads.java`:141 to :146 relabels them by the plant's own processes). O1's five rows were read so, and matched. |
| `NativeTrace.java`:313, :316, :358, :448, :451 (type `unnamed` set at :409, :435, :452) | a process number, and a descriptor number, in a literal path (`/proc/<pid>/fd/<n>`, `/proc/<pid>/root/…`) | `red-unnamed` rows (`TestReads.java`:55) | base T is red only in J8's classes before R2 and has no red row after it, so a `red-unnamed` row is only ever a plant's (Y's), written from its printout (Z3; the ninth note names "Y's literals' process and descriptor numbers"). |

A row of either class in base T, or one a plant's printout does not name, is a stop (Z4), never a
pass. So both are the ninth note's (f) as Z3 decides it, not open.

**Checked, not members** (the reason, then the sites; `RunCatalog` is `RC`):

| reason | sites |
|---|---|
| `Set.of`, `Map.of` or `copyOf` used only for membership, equality, lookup or emptiness, or with one entry | `References`:9 to :20 (used at :41, :51, :144, :154, :176), :192; `KeepCode`:13; `CompareTestReads`:59, :67 (`Listing.entries`, read only by `isEmpty` :95 and `containsKey` :104), :81, :133, :134; `TestReads`:8, :20, :31, :109, :113; `TraceKinds`:75, :76, :80, :81, :85; `TraceRecord`:54, :56, :116; `NativeTrace`:17 (read at :412, :519); `NativeDomain`:144, :147; `NativeTraceProbe`:30, :88, :89, :94 to :98, :223, :225, :248; `DomainProbe`:121; `DomainCacheCosts`:19, :20, :32; `RC`:196, :1433, :1434, :1466, :1469, :1515, :1542, :1596, :1610, :1628, :2011, :2012, :2028, :2618, :3228 to :3242, :3430, :3435, :3980, :4273, :4274, :4348, :4716, :4792, :4806, :4807, :4810, :4811, :5090 to :5093, :5121 |
| an unordered source sorted before an output, a digest or a comparison | `NativeTrace`:72 (the filter's calls), :46, :57, :96 and `NativeDomain`:125 (the environment through a `TreeMap` before `execve`); `References`:88, `ShapeCode`:26; `RC`:2685 (the launch environment through a `TreeMap` into the tools key), :1513, :3217, :4816; sorted listings `KeyCode`:17, `ShapeCode`:12, `NativeDomain`:79, `StoreWalk`:54 (sorted at :70), :101 (at :114), `CompareTestReads`:36 to :48, `RC`:245, :246, :713, :714, :1561, :1577, :1794, :1803, :1804, :2060, :2061, :2279, :4193, :4311, :4321 (the frozen digest), :5151, `DomainPlatform`:10; `ClassFiles`:284, :364, :373, :413 to :416 (the nest set a `TreeSet`), :493 to :495; `KeyCode`:9, :22, :23, :51 to :56, :62, :80; `KeepCode`:19, :39, :51, :68; `ShapeCode`:13, :25; `References`:153, :168, :169; `test-reads.init.gradle`:45, :111 (its iteration at :59 to :109 goes only into the `TreeSet`) |
| a salted order that is discarded | `RC`:200 → :203, :300 → :301, :840 (lookups or a `TreeMap` follow); `RC`:1581 with :1629 (`Set.of` of four `--declared` words in `TraceKinds`' argv, collected into a set read by `contains`, `TraceKinds`:84, :39; argv is not a compared column, and a delegated record and its copy are written by one tracer in one order); `RC`:5049 (`putAll` from a salted map sets a child's environment order; children read variables by name, and the tracer and the domain's helper sort the environment); `NativeTraceProbe`:15, :402 (`System.getenv()` hashed by content) |
| a salted order deciding only the order of the self-test's `FAIL` lines (every failing check printed; the exit reads only whether one failed; nothing compares the lines' order) | `RC`:3232 (the `Set.copyOf` family); `RC`:4820 to :4832 (`Map.ofEntries` keyed by an enum) |
| keys hashed by content (strings, numbers, paths, lists, records of them, `ProcessHandle` by pid), looked up or iterated to an order-free result | `KeepCode`:22, :27; `References`:49, :55, :104, :121, :164, :166; `ClassFiles`:45, :178, :392, :420, :447, :453; `TraceRecord`:35, :93 to :95, :115; `TestReads`:92, :105; `TraceKinds`:72, :84; `NativeTrace`:104, :127, :131 to :139, :606, :614; `NativeDomain`:162; `StoreWalk`:73, :123, :127; `RC`:177, :180, :421, :467, :553, :1396, :2088, :2089, :2148, :2238 to :2246 (its users sort or count), :2466, :2735, :2828, :2847, :2857, :3437, :4648, :4649, :4802, :5055, :5074 |
| an unsorted listing used only for membership, emptiness, one candidate, a count or creation | `RC`:385 to :387, :396, :397, :408, :409, :830, :831, :1490 to :1492, :4289, :4346 to :4349, :4410, :4411, :4796; `KeepCode`:47, :48; `NativeTraceProbe`:239, :387; `DomainProbe`:66 |
| a listing's order deciding only which entry a stop names (the stop either way; the file system's order, not the JVM's; no plan rule names these messages) | `RC`:1849, :4351 to :4355, :2134 to :2138, :4289 to :4296, :4301 to :4305; `StoreWalk`:54 to :69, :101 to :113; `CompareTestReads`:37 |
| temporary names reaching no compared record, key or digest | `RC`:393 (argv, environment and the forbidden references only; keys hash relative paths, :4323); the self-test's scratch (`RC`:1552, :3243, :3424, :3513, :3685, :3732, :3802, :3921, :4391, :4609, :4643, :4783, :4844, :4974: beneath `/tmp` under T, `N1-tmp`, never red); `RC`:1616 (its trace record, beneath `/tmp`); `RC`:2774 (a memo temporary named by pid and thread, renamed onto its key); `NativeTrace`:216, :229 (the copies' directory, read back by path in the same run); `DomainProbe`:105, `DomainCompileCosts`:17, `DomainLines`:28, `DomainPlatform`:14 |
| process numbers and times that a comparison projects, or that nothing compares | the trace's pid, worker, result, command and argv columns (`CompareTestReads`:13, :84 to :86, :141 to :146); `TraceKinds`:63 (printed, not compared); `TraceRecord`:143 to :145 (a run's owner rows against the same run's copy); the probes' output (`DomainProbe`:18, :45 to :52, :102, :115, its check at :124 to :126 reading two columns; `DomainPlatform`:29 to :31, :44, :60, :61, :87; `NativeTraceProbe`:104, :213; `DomainCacheCosts`:22) |
| threads' scheduling | `NativeTrace`:459, :460 with :572 (rows in `wait4(-1)`'s order; every reader is order-free: `CompareTestReads`:119 to :122, :155 to :158, `TestReads`' and `TraceKinds`' sorted collections; the owner's record and its copy are written in one order by one thread, so V1's first differing position is the same); `RC`:466 to :490 (verdicts in catalog order), :4168, :4723 to :4771, :5053, :5054; `NativeTraceProbe`:290 to :325, :328 to :335, :415 (races placed on purpose) |
| no source of its own | `ChangedPaths` (git's listing order, `List.of`); `ControlCheck` (calls `RC.commandListingChecks`); `test-reads.sh` (no `$RANDOM`, `$$`, `find`, `ls` or `sort`; its `mktemp` is the row above) |

*Outside the class, read in passing.* `RC`:506 and :2877 (`LocalDate.now()`), with :756, :1283,
:2724 and :2901 (seconds), write a date and times into `docs/runs` and a memo entry. Nothing
compares them; a later key reads them only through the frozen digest of every listed file
(`RC`:63 to :66, :4207, :420), by its approved rule (round 4's form, f4), so the effect is a miss.
That is the ninth note's kind (s), state one run leaves for the next, read on purpose: not this
class.

## Outside the sweep

- The tool's own code (`frontend/cli/src/main` and the other modules): whether the tool is
  deterministic is the tool's property, not a test's or the harness's input. T1's and O1's pairs
  agree with it for every key the fast and gate tests' commands compute (no other store row moved).
- The other modules' tests: T does not run them (J9, waiting for I8).
