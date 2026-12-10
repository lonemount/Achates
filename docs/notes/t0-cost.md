# t0 when a change selects every method (M4-t0cost)

Operator-routed task (2026-10-05), from M4-T10's finding: after a merge of `main` that changes the comparison, the generation or the listing format, `make t0`'s last two steps (`golden --affected`, `diff --affected --profile smoke`) did not fit their budgets even on a quiet host. Builder, 2026-10-06, on `main`'s code (`6a9e2908`). Measurements: `docs/runs/M4.md`, "M4-t0cost".

## 1. Where the time went

An all-selected `diff --affected` (a change to `DiffCommand.java` or the generator: every method affected, every result kept) is not a differential run: it reads 8,169 kept results. What it spent its CPU on, by JFR execution samples (884 samples at the default JIT, `main`'s build, S1 of `docs/runs/M4.md`):

| part | samples | share | what it is |
|---|---|---|---|
| `GoldenIr.extract` | 243 | 27% | each of the 992 fixture-unit documents lifted, structured, checked, written and emitted, in one thread |
| `PackagePlan.plan` | 163 | 18% | the merged emission of each pack (`OwnChecker.check` and `LeanEmitter.emit` of up to sixteen documents together), in one thread |
| the rest of `DiffUnits.fixtures` | 82 | 9% | the entries resolved again, the shapes, the hash of each unit's modules |
| `Diff.run` | 109 | 12% | the keys of the 8,169 methods and their inputs (under C1 alone, which the gate uses, `JvmRunner.classpathHash` is 293 of 701 samples: the Kotlin standard library, 1.7 MB, hashed again for each of the 288 Kotlin units, with SHA-256 at about 100 MB/s on C1 and about 350 on C2) |
| the chunks of generated programs | (not in that run) | | `DiffUnits.generated`: 15 chunks lifted, checked and emitted, 3 threads (14 CPU s by themselves in a `--no-fixtures` run) |

`golden --affected` is the first row alone (it also compares with the goldens). A change to the generation (the lifter, the emitter) adds a fourth cost: `Affected.differingBlocks` asks `git show` for each unit's golden Lean from the revision, **one process per module: 4,249 processes** for the tree (`jdk.ProcessStart` in the JFR), which is the difference of 8 CPU s between S1's and S2's `diff` before the change, and under load most of its wall time.

## 2. What was done (four commits)

1. **`frontend/affected` `Git.show` asks one `git cat-file --batch` process** that stays open (a missing object, a tree or a process that fails falls back to `git show`; a hook at JVM exit ends it). Same answers, one process for the 4,249 questions. `GitShowTest`.
2. **`ExtractionMemo` keeps each unit's extraction** (IR bytes, manifest bytes, the Lean modules in the emitter's order; the pack's merged modules, or "this pack is not the golden text") under `<cache>/extract/<key>` (gzip level 1, about 6 MB for the whole tree). `GoldenIr.extract` and `GoldenIr.generated` read it; `PackagePlan.plan` reads the packs'. The key is the hash of what the extraction reads and nothing else:
   - **the class path**: every file of a class directory (name and bytes), the bytes of a jar (the Kotlin standard library: the lifter reads it);
   - **the entries** asked for (`class|id`, in order) and the compiler name; for a pack, the SHA-256 of each member's document, in order;
   - **the code**: the content (entry names and uncompressed bytes, never the bytes of the jar file, which hold the time of the build) of the jars or class directories that `achates.ir.IrReader`, `achates.lift.Lifter`, `achates.kotlin.MetadataFacts`, `kotlin.metadata.jvm.KotlinClassMetadata`, `kotlin.Metadata`, `achates.structure.Structurer`, `achates.own.OwnChecker`, `achates.emit.LeanEmitter` and ASM's four jars and `jackson-core` were loaded from (`ExtractionMemo.CODE_ANCHORS`: the libraries by name, since the CLI does not compile against ASM's tree, analysis and util jars); the class files of `GoldenIr`, `Lifting`, `PackagePlan` and `ExtractionMemo` with their nested classes (`OWN_CLASSES`); **the JDK** (`Fingerprints.jdkIdentity`: `JvmVerifier` runs the JVM's verifier on the lifted classes).
   
   What is not in it, on purpose: the comparison (`frontend/diff`, `jvmrun`, `value`, `conformance`), `DiffUnits`, `DiffCommand`, the keys of the results, the listing, the generator, the Lean runtime, `Manifests`, `Rewrites`. A change to any of them keeps every unit; a change to anything in the list misses every unit.
3. **`Parallel.map`** runs what is not kept on `availableProcessors` threads (the container's quota; at most eight), in `GoldenIr.extract` (one task per fixture and compiler, errors and results put together in the order of the units, so the output is what one thread wrote) and in `PackagePlan.plan` (the runs are cut first, then emitted side by side). A planted rewrite (`--ir-rewrite`, `--lean-rewrite`) keeps and reads nothing, and its counters are `AtomicInteger`s.
4. **`CacheKey.file` hashes a big file once per distinct content in a process**: a file of 64 KiB to 32 MiB is read each time and compared with the bytes of the last read of that path (at most 64 MiB kept, eldest out); equal bytes have the digest they had, other bytes are hashed. The digest is the SHA-256 of the bytes as before, so no key moves (a warm run still reads 8,169 of 8,169). It lives in `frontend/verify`, whose jar is in no tool hash: a change to `frontend/diff`, `jvmrun`, `value` or `conformance` would have made every kept differential result a miss once (`Hashes.code(Diff, Verdict, ValueCodec, JvmRunner, HeapMonitor)`), and the gate cannot recompute the 8,169 results in its budget.

Which commands read it: `fixtures golden` (`--cache`, `--no-cache`), `diff`, `evidence`. Never `fixtures ir`, `fixtures lean` and `fixtures dump`: the determinism check makes both of its runs, and the mutation harness compares `dump`s of two CLIs (a patched module has another code identity anyway).

## 3. Tests: a change of each input misses

`ExtractionMemoTest` (fast): a kept extraction equals a fresh one (documents, manifests, Lean in order, the documents read back, errors), packs the same; a changed class file, other entries, another compiler, another class path (a byte, a new empty file, a renamed file, another jar, another order), another code identity, each code location changed by one byte (the real locations of this JVM, copied and changed: a jar rewritten with new file times is the same code, a changed byte, an added or a lost entry is another) and another JDK each give another key or a miss; a damaged entry is made again and removed; the commands that must make every unit keep nothing. `ExtractionMemoTreeTest` (deep, 66 s): the whole tree (992 documents, 4,960 modules, the packs) made, kept and read back equal, `parsed` documents included. `CacheKeyTest`: the digest at every size around the limits, a changed last byte with the same size and time, eviction. `GitShowTest`.

## 4. What stays, and for whom

- **Cold, a change to the extraction's own code.** The first run after such a change makes every unit once: `golden --affected` 13 CPU s, `diff --affected` 19 CPU s on this host (about 18 s of wall on two quiet cores; 35 to 40 s at host load 12 to 16). The units the merge gate (`make gate`'s whole-tree `golden`, `diff --profile quick`, `evidence --all`) makes on `main` are in the shared store for the next branch, as long as the gate runs with the same `ACHATES_CACHE`. A branch that changes the lifter itself pays it once per commit that changes it.
- **`Diff.runMethod` still hashes each unit's class directory** (a few small files) and builds 8,169 keys: about 3 CPU s warm.
- **`gradle test (tag fast)`** is the t0 step that breaks first for a commit that changes `frontend/cli` or `frontend/verify`: the cli's fast tests are 80 s of CPU (`GeneratedArraysTest` 19 s, `LeanBuildTest` 17 s, `RunCommandTest` 11 s), `verify` re-runs the tests of every module over it (2 min). Not changed here; run `./gradlew -q test` once before committing and the hook's t0 finds the step up to date.
- **For M4-T10** (`DiffUnits`, the keys, the listing format): no hunk of this change conflicts with it beyond what `main` and M4-T10 already conflict on (`git merge-tree` of both). `PackagePlan.plan` still returns every pack's `modules()` eagerly, which its `packId = hash(pack.modules())` needs; its listing keys read kept results in `<cache>/listings`, a store of its own.
