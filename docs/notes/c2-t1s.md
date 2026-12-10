# C2-T1s — bounded document lists

2026-11-19, builder-trusted; machine `achates` (container hostname); base `3ec3f9a43` (`Merge C2-T1r`), branch `C2-T1s`; lane L, cores 8 to 11, 16 GB. Implements decision "C2-T1r", item 1 (a), within item 1 (d)'s paths, and `plan/C2-tasks.md`, C2-T1s items 1–3. This session leaves the single gate for lane T, then the reviewer.

## Representation and inspected reference

The root list is **inline**, as before. Methods and constants use `RecordWriter.records` with one node for each existing definition's name. Classes retain their node-counted records. The existing leaf chunks and names remain unchanged. When their list of names exceeds `RecordWriter.LIMIT` (still 256), consecutive groups of at most 256 names become definitions of the same list type, each `_root_.List.flatten [names]`. Repeat until the inline root holds at most 256 names. Each level preserves the sequence, duplicates and empty lists. The new `methods` and `constants` kinds use their own writer keys, separate from the existing record names. No public helper was needed.

The pinned Lean 4.34.1 source was inspected, rather than assuming the meaning of `flatten`: `Init/Prelude.lean` 3156–3158 defines `List.flatten [] = []` and `List.flatten (l :: L) = List.append l (flatten L)`; `Init/Data/List/Basic.lean` 671–672 proves those equations by `rfl`. Thus successive contiguous grouping and flattening preserve the original list definitionally. The six generated documents below additionally check the actual emitted values by the kernel at its default heartbeat count. No semantics or validation-check source changes.

`BoundedDocumentListsTest` reads the emitted definitions as a graph, checks every part and the root against 256, expands each part exactly once, and compares the ordered leaves with the original literal. It covers 0, 1, 256, 257 and 65,537 entries for classes and constants, and the nonzero sizes for methods. The zero-method case checks the existing `V-DOC-2` refusal: no valid IR document can have an empty methods list. Empty classes and constants are tested in documents with one lifted method. Nonempty constants are all read. Each nonempty class is named by a parameter of its own small lifted method (IR sections 2.6 and 2.7). Method ids and class/constant names are padded to preserve the required UTF-8 order (section 2.1). At 65,537 leaves the 257 leaf parts require an extra level, so the test checks part-name bounds too.

## Checks

Pre-implementation-commit commands ran at `a9af01a3b` plus the uncommitted writer diff now committed as `3883a4cf3`; the test-input adjustment is described below. The selected review-set runner started on that same product diff. Product sources did not change during its run. The generator and value probes ran on `3883a4cf3`; subsequent commits change records only.

- Claim: `make t0` exit 0, wall 25.2 s, judged CPU 31.2 s of 240; the normal commit hook passed, wall 6.2 s.
- First full module invocation, `./gradlew -q :frontend:ir:test :frontend:cli:test :frontend:cli:installDist`: exit 1 after 4m19s, only the CLI gate test `MutationHitsTest.conformanceOperationAndVectorBracketsUseTheHashedResultsOwnBytes` at line 157 (`expected true but was false`). This is the cold conformance build recorded in `docs/notes/c2-t4a.md` and `docs/notes/m12-t4b.md`. `bash scripts/lake.sh build conformance`: exit 0, 64 jobs. A concurrent attempt through `bin/achates conformance` waited 120 s for the active Gradle build lock and did not start the conformance check; no lock rule changed.
- Initial boundary-test attempt correctly refused the empty methods documents (`V-DOC-2`); corrected the test inputs, without changing validation.
- Golden writer comparison: every one of the **2,193 golden IR documents** under `tests/fixtures/expected/ir` is read and emitted by both `main`'s writer and this writer with the same SHA-256 of its input bytes; **all writer bytes equal**. Log `build/C2-T1s/golden-bytes.log`: `ok bytes documents=2193`. This checks the writer alone, including any golden inputs without a Lean module.
- Packs: use the unchanged `PackagePlan.plan` on the fixture members and their golden modules, with no memo, before and after substituting this writer. Both: **2,084 members, 49 multi-member packs, 1,605 members built one each**. The complete ordered pack and membership listings are byte-equal (`diff -u build/C2-T1s/packs-before.log build/C2-T1s/packs-after.log`, exit 0); **no pack moved**. `FixtureSet.load(root, List.of())` supplies the fixtures; `GoldenIr.relative` and `GoldenIr.packageDir` select their existing golden IR/modules for javac, ECJ and kotlinc. `GoldenIr.Extraction` holds the parsed documents and modules, with a null memo; `PackagePlan.plan` emits and checks every merged candidate itself. The probe is `build/C2-T1s/PackCounts.java`, compiled against the installed CLI. The baseline classpath puts `main`'s compiled `IrLeanWriter` before the installed jars; the new classpath puts `frontend/ir/build/classes/java/main` first. No CLI source changes.

## Patch and review-set impact

The selection command is the entry's exact grep (directory diagnostics do not denote matching files):

```sh
grep -lE 'IrLeanWriter|«#method|methods := |PackagePlan|_pack-' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

Selected sets: `M12-S7`, `M12-T4`, `M12-T7e`, `M12-T7f`, `M3-T13a`, `M5-F3b-f1`. Run each `bash tests/fixtures/review/<set>/run.sh .`, and `--deep .` for the three sets whose interface supports it (`M12-S7`, `M12-T7e`, `M3-T13a`). The others accept only the root argument.

- Targeted boundary tests: `./gradlew -q -Pachates.t0=true :frontend:ir:test --tests achates.ir.BoundedDocumentListsTest`, exit 0; three tests, zero failures. The initial synthetic inputs were rejected for missing reason detail, unsorted ids, unused constants and unreachable classes; corrected the programs to meet IR sections 2.1, 2.4, 2.6 and 2.7 without changing any validator rule.
- First `M12-T4` attempt overlapped the module tests and ended with two Gradle-lock acquisition timeouts (F1 and F2); all its other checks passed. Retain this attempt in `build/C2-T1s/set-M12-T4.log`; serial rerun exited 0 (`build/C2-T1s/set-M12-T4-serial.log`).
- Patch intersection: the changed files share no path with the 27 paths named by `+++ b/` in `mutation/patches/*.patch`; `grep -lF 'frontend/ir/src/main/java/achates/ir/IrLeanWriter.java' mutation/patches/*.patch` prints nothing (exit 1).

- Full module acceptance: `./gradlew -q :frontend:ir:test :frontend:cli:test :frontend:cli:installDist`, exit 0 (`build/C2-T1s/modules-acceptance.log`).
- Implementation T0, `make t0`: all tests and goldens passed, then the 180 s limit ended the affected smoke differential while it was using CPU (111.4 CPU s in 46.0 wall s), no test failure reported. Host load 11.60, 20 online CPUs; total wall 180.1 s, CPU 492.5 s, factor 1.00, judged 492.5 of 240 CPU s. Required retry after the load drops, with the completed steps/results memoized; no limit changes. Selected table:

| Step | Result | Wall s | CPU s |
|---|---|---:|---:|
| Gradle tests | ok | 113.6 | 0.6 (daemon accounting separate) |
| Golden IR/Lean, all 1,543 affected fixtures | ok | 12.2 | 28.6 |
| AchatesExec | ok | 0.1 | 0.1 |
| Affected smoke differential | OVER LIMIT | 46.0 | 111.4 |

Goldens: 2,193 IR documents, 2,193 manifests, 15,642 Lean modules in 2,193 packages, all equal, zero missing or failures. The earlier full/module attempts' only product failure was the documented cold conformance build; the other failures were this task's corrected synthetic test inputs.

- Second T0 (`build/C2-T1s/implementation-t0-retry.log`): Gradle and golden rows memoized/ok; smoke package builds made progress (18 successful build completions in the log), then the unchanged 180 s limit ended that row. Smoke wall 170.0 s, CPU 576.1 s; total wall 180.4 s, CPU/judged 694.1 s, factor 1.00, host load 26.19. No mismatch/test failure reported. Keep the record, wait for the host load to drop, then retry; no step result or comparison changes.

- Validation check: `bash scripts/tv-check.sh --self-test`, exit 0. `tv-check self-test: ok (22 plants and 22 honest forms)`; wrapper honest package: `tv-check: 1 accepted, 1 validated, 0 uncovered`; the swapped-function and kernel plants were refused as required. `lean/AchatesProof/TvCheck/**` is unchanged. The cold proof-library build completed 286 jobs; `Tv.Tests` printed informational upstream array-index backtraces but built successfully, and the required self-test itself passed.
- All selected review sets pass; final normal/deep results are listed below. The first M12-T4 lock failures remain in its original log, followed by the successful serial result.

The large class case originally used one lifted method with 65,537 assigned locals. The final test gives each class its own small method and parameter, retaining the same class count, ordering and graph assertions. This avoids spending T0 on unrelated large-local-table validation. `./gradlew -q -Pachates.t0=true :frontend:ir:test --tests achates.ir.BoundedDocumentListsTest`: exit 0, all three tests pass (`build/C2-T1s/boundary-final.log`). No production change accompanied this test-input adjustment.

- Final full module rerun after the test-input adjustment: `./gradlew -q :frontend:ir:test :frontend:cli:test :frontend:cli:installDist`, exit 0 (`build/C2-T1s/modules-final-acceptance.log`).
- Third T0 (`build/C2-T1s/implementation-t0-third.log`), started after the 1-minute load fell to 10.17: tests/goldens ok; smoke packages continued compiling and the unchanged tier limit ended the row. Smoke wall 164.6 s, CPU 315.9 s; total wall 180.1 s, CPU/judged 492.1 s, factor 1.00, host load 15.58. No mismatch/test failure. Completing the exact smoke command in the foreground (`bin/achates diff --method all --affected --profile smoke`) before the next unchanged T0; no budget, limit, inputs, step, memo rule or result comparison changed.

- Exact smoke command completed, exit 0 (`build/C2-T1s/smoke-complete.log`): 8,621 methods in 15 units, all pass; 431,369 rows, zero mismatches, errors, JVM/model timeouts or crashes; 6,873 methods memoized. This completed the real cold package builds and checks; the normal T0 and commit hook remain required.

- Unchanged T0 after smoke completion: exit 0 (`build/C2-T1s/implementation-t0-pass.log`), wall 24.9 s, CPU/judged 68.7 of 240 s, factor 1.00. The affected smoke row passed in 14.0 s; every row ok. The implementation commit `3883a4cf3` passed its normal hook T0 too: wall 23.8 s, judged CPU 66.4 s, all rows ok (`build/C2-T1s/implementation-commit.log`).

All lane-L acceptance checks pass: the final set table is below. Gate and review remain for the later session. Checkpoint `c6c906c1b` records the six values; its preceding T0 and normal hook both passed (hook wall 10.0 s, judged CPU 36.1 s). No gate or review request in this lane-L session.

## Final selected-set results

Every selected set's normal command is `bash tests/fixtures/review/<set>/run.sh .`; the deep command is `bash tests/fixtures/review/<set>/run.sh --deep .`. No `CASES` filter or input/timeout override was used. The three other sets have no deep interface. All runs finished in the foreground before this session ended; no reviewer fixture was edited.

| Set | Normal exit | Deep exit | Evidence under `build/C2-T1s/` |
|---|---:|---:|---|
| M5-F3b-f1 | 0 | no deep interface | `set-M5-F3b-f1.log` |
| M12-T4 | 0 | no deep interface | `set-M12-T4-serial.log` |
| M12-T7f | 0 | no deep interface | `set-M12-T7f-serial.log` |
| M12-T7e | 0 | 0 | `set-M12-T7e-serial.log`, `set-M12-T7e-deep.log` |
| M12-S7 | 0 | 0 | `set-M12-S7-serial.log`, `set-M12-S7-deep.log` |
| M3-T13a | 0 | 0 | `set-M3-T13a-serial.log`, `set-M3-T13a-deep.log` |

`M12-T7e --deep` passed its words, worker and proof-workflow plants. `M12-S7 --deep`: 32 control theorems close and 32 planted twins fail at statements; its deep semantic differential passed 53 methods/208,869 rows with zero mismatches, then all 53 generated theorems close (23 Kotlin, 15 javac, 15 ECJ). `M3-T13a --deep`'s unlocked control exposed the race (two failed-build rounds and one cache entry with classes missing), so its lock proof has power. No selected set has an unresolved failure.

The first M12-T4 attempt's two failures were invocation overlap, not a changed writer result: F1 `FAIL F1: javac, extract or check` and F2 `FAIL F2: validate-ir or check refuses the re-indented document`, each followed by `gradlew: timed out after 120 seconds waiting for the Gradle build lock` held by the concurrent module command. The identical serial set returned 0. The original failed attempt remains `set-M12-T4.log`.

Scope checks remain empty:

```sh
git diff --stat main...C2-T1s -- tests/fixtures/expected lean/ProofRegression lean/AchatesProof/TvCheck
grep -h '^+++ b/' mutation/patches/*.patch | cut -c7- | sort -u > build/C2-T1s/patch-paths.txt
git diff --name-only main...C2-T1s | sort -u > build/C2-T1s/changed-paths.txt
comm -12 build/C2-T1s/changed-paths.txt build/C2-T1s/patch-paths.txt
```

Only the five allowed paths changed: the writer, its new module test, the specified naming sentence, this note and STATUS. No golden, promise, check, semantics, emitter, CLI or build-configuration change. The lane-L work is complete; leave the task in **Tasks in progress** for the one lane-T `make gate`, then `docs/reviews/C2-T1s.md` and the review. No gate or review request was run/written in this session, as explicitly instructed.

## Six generated-unit values

Head `3883a4cf3`. `bash scripts/gen-step.sh --count 50 --seed 20261116` uses its unchanged default chunk 25 and writes all six artifacts. Once all six complete input/Ir files existed, `bash build/C2-T1s/run-rfl.sh` (the commands in “Reproducing” below) appended the main writer's renamed `doc` to each actual generated `Ir.lean`. **Exit 0: all six `example : doc = mainDoc := rfl` checks pass.** The probes set no `maxHeartbeats` option; the original writer's `maxRecDepth 16384` is unchanged. The prefix check verifies each actual artifact contains this writer's output for that input and SHA-256. Log: `build/C2-T1s/rfl.log`.

The complete seed command also returned **exit 0** (`build/C2-T1s/gen-step.log`): 8,639 methods in six units, all pass; 1,734,978 rows, zero mismatches, errors, JVM/model timeouts or crashes; no model rows unrun and no batch stopped by a failure. No count, chunk, seed, job count or timeout was changed.

The generated sources and inputs are raw evidence, kept only under `build/`. Reproduce them with the seed command and the Java probe below. Unit order corresponds to `unit0.lean` through `unit5.lean`:

| Unit | Methods | Classes | Constants | Probe bytes | Probe SHA-256 |
|---|---:|---:|---:|---:|---|
| ecj/c0000 | 1511 | 150 | 50 | 1740210 | `1189bd07fb8b353fb193ac02ef539df9614031b2289155e9eebb794e7e6648e3` |
| ecj/c0001 | 1502 | 150 | 50 | 1762125 | `753279a9d4b85a9d8b9ea16079fc0177c527b7346d6c0ed232425cd6fcafc98e` |
| javac/c0000 | 1511 | 150 | 50 | 1773978 | `8cee1ee92f222465bafe4cab6f6425c45227c51529abeff1fd609af494c2e64c` |
| javac/c0001 | 1502 | 150 | 50 | 1806245 | `09d1a36f9d6fe71199f3675f7d76c75ae5c55de8e944309dc8fdda0a61d54aa3` |
| kotlinc/c0000 | 1561 | 150 | 75 | 1995618 | `2c7578b2121782654e6d9690eadf8bee062ba886c7e6c26bd4906cac3c242924` |
| kotlinc/c0001 | 1552 | 150 | 75 | 2037922 | `4de02d232916ae545f426d57f1739f3964541a16f449438ed504e6288f5eb03c` |

| Unit input | Bytes | SHA-256 |
|---|---:|---|
| ecj/c0000/.achates-ir.json | 3017583 | `dae6a6e2239410f49a6d11085d469a3bb2b2398db192e5f45d0e57a2e3c5dea9` |
| ecj/c0001/.achates-ir.json | 3130796 | `56bc8ccf08d1d5efa074206a5398bbbe41d40eaa558ef6f80583c6725fc36363` |
| javac/c0000/.achates-ir.json | 3113030 | `3ef23a0d98b0cdd3c98a87e2f60fa4d9632d7a44389a6459314358287dfd3eeb` |
| javac/c0001/.achates-ir.json | 3253394 | `435a8bc6d30d5a0193c466e2a189dd73737d845f0cce539d08a6e2b093ace28b` |
| kotlinc/c0000/.achates-ir.json | 3546261 | `8aa3c2a61146d1a10a549008f521cb34fdbd37bed12b4780afb8698edddedfc1` |
| kotlinc/c0001/.achates-ir.json | 3716266 | `7218c8bc0739f70fffa97914c8f5234c9eee3a9d88bd1e8a37a588a21df7c8e8` |

## Reproducing the build-only comparisons

The probes use the installed CLI's jars and write only `build/`. To make the baseline, save `git show 3ec3f9a43:frontend/ir/src/main/java/achates/ir/IrLeanWriter.java` as `build/C2-T1s/main-src/IrLeanWriter.java` and compile with `javac -cp 'frontend/cli/build/install/achates/lib/*' -d build/C2-T1s/main-classes build/C2-T1s/main-src/IrLeanWriter.java`. Also replace every `IrLeanWriter` in that source with `IrLeanWriterBaseline`, save as `build/C2-T1s/IrLeanWriterBaseline.java`, and compile to `build/C2-T1s/classes` with the same dependency classpath. The renamed copy is for value/byte comparison; the original class name and separate classpath are for `PackagePlan`.

Save this as `build/C2-T1s/WriterProbe.java`:

```java
import achates.ir.*;
import java.nio.file.*;
import java.util.*;
public class WriterProbe {
 public static void main(String[] args) throws Exception {
  int count=0;
  try(var paths=Files.walk(Path.of(args[1]))) { for(Path path:paths.filter(p->p.toString().endsWith("ir.json")).sorted().toList()) {
   byte[] bytes=Files.readAllBytes(path); Ir.Document doc=IrReader.read(bytes);
   String sha=java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256").digest(bytes));
   String before=IrLeanWriterBaseline.text(doc,sha), after=IrLeanWriter.text(doc,sha);
   if(args[0].equals("bytes")) { if(!before.equals(after)) throw new AssertionError("writer bytes changed: "+path); }
   else {
    int start=before.indexOf("\ndef doc :"),end=before.indexOf("\n\ndef sha256",start);
    String old=before.substring(start,end).replaceFirst("def doc :","def mainDoc :");
    String emitted=Files.readString(path.getParent().resolve("Ir.lean"));
    if(!emitted.contains(after.substring(0,after.indexOf("\nend Ir\n")))) throw new AssertionError("artifact writer differs: "+path);
    String probe=emitted+"\nnamespace Ir\n"+old+"\n\nexample : doc = mainDoc := rfl\n\nend Ir\n";
    Path target=Path.of(args[2]).resolve("unit"+count+".lean");Files.createDirectories(target.getParent());Files.writeString(target,probe);
    System.out.println(target+" methods="+doc.methods().size()+" classes="+doc.classes().size()+" constants="+doc.constants().size());
   } count++;
  }}
  System.out.println("ok "+args[0]+" documents="+count);
 }
}
```

```sh
javac -cp 'build/C2-T1s/classes:frontend/cli/build/install/achates/lib/*' -d build/C2-T1s/classes build/C2-T1s/WriterProbe.java
java -cp 'build/C2-T1s/classes:frontend/ir/build/classes/java/main:frontend/cli/build/install/achates/lib/*' WriterProbe bytes tests/fixtures/expected/ir
# After gen-step has written its six units:
java -cp 'build/C2-T1s/classes:frontend/ir/build/classes/java/main:frontend/cli/build/install/achates/lib/*' WriterProbe rfl build/gen/s20261116-n50/lean build/C2-T1s/rfl
for probe in build/C2-T1s/rfl/unit*.lean; do
  bash scripts/lake.sh env lean "$PWD/$probe" || exit "$?"
done
```

Save this as `build/C2-T1s/PackCounts.java`:

```java
package achates.cli;
import achates.fixture.*;
import achates.ir.*;
import java.nio.file.*;
import java.util.*;
public class PackCounts {
  public static void main(String[] args) throws Exception {
    Path root=Path.of(".").toAbsolutePath().normalize();
    FixtureSet set=FixtureSet.load(root,List.of());
    var docs=new LinkedHashMap<String,byte[]>();
    var owners=new LinkedHashMap<String,Fixture>();
    var lean=new LinkedHashMap<String,byte[]>();
    var leanOwners=new LinkedHashMap<String,Fixture>();
    var parsed=new LinkedHashMap<String,Ir.Document>();
    for (Fixture f:set.fixtures()) for (String compiler:List.of("javac","ecj","kotlinc")) {
      String rel=GoldenIr.relative(compiler,f);
      Path ir=root.resolve("tests/fixtures/expected/ir").resolve(rel);
      Path dir=root.resolve("tests/fixtures/expected/lean").resolve(GoldenIr.packageDir(compiler,f));
      if (!Files.isRegularFile(ir) || !Files.isDirectory(dir)) continue;
      byte[] bytes=Files.readAllBytes(ir); docs.put(rel,bytes); owners.put(rel,f); parsed.put(rel,IrReader.read(bytes));
      try (var files=Files.list(dir)) { for(Path file:files.sorted().toList()) if(file.toString().endsWith(".lean")) {
        String key=GoldenIr.packageDir(compiler,f)+"/"+file.getFileName();
        lean.put(key,Files.readAllBytes(file));leanOwners.put(key,f);
      }}
    }
    var found=new GoldenIr.Extraction(docs,owners,lean,leanOwners,parsed,Map.of(),Map.of(),List.of(),null);
    var packs=PackagePlan.plan(found);
    System.out.println("members="+PackagePlan.members(found).size()+" packs="+packs.stream().filter(p->p.members().size()>1).count()+" singles="+packs.stream().filter(p->p.members().size()==1).count());
    for(var p:packs) System.out.println(p.dir()+"\t"+p.members().stream().map(PackagePlan.Member::dirKey).toList());
  }
}
```

```sh
javac -cp 'frontend/cli/build/install/achates/lib/*' -d build/C2-T1s/classes build/C2-T1s/PackCounts.java
java -cp 'build/C2-T1s/main-classes:build/C2-T1s/classes:frontend/cli/build/install/achates/lib/*' achates.cli.PackCounts > build/C2-T1s/packs-before.log
java -cp 'build/C2-T1s/classes:frontend/ir/build/classes/java/main:frontend/cli/build/install/achates/lib/*' achates.cli.PackCounts > build/C2-T1s/packs-after.log
diff -u build/C2-T1s/packs-before.log build/C2-T1s/packs-after.log
```

## Final lane-L T0

`make t0` returned 0 (`build/C2-T1s/final-t0.log`): all rows ok, wall 6.7 s, CPU 8.8 s, factor 1.11, judged 7.9 of 240 CPU s. All requested foreground commands have finished. The final subject ends in `(gate next)`; the normal commit hook is used. Gate and review are the next session's work, not claimed complete here.

## Lane T: main integration and touched acceptance

2026-11-19, builder-trusted; cores 0,2,4,6, 16 GB. The session started with a clean tree at `1cbb4d1d6`. `main` had five commits this branch lacked, ending at `ccda7e3a4` (`Merge C2-T1p`). `git merge main` returned 0 without conflicts, creating `107215b01`; it brought C2-T1p’s M12-T7e header-list repair and records. No writer or other product code changed in the merge. `git diff --exit-code 3ec3f9a43 main -- frontend/ir/src/main/java/achates/ir/IrLeanWriter.java` returned 0: the baseline used for the byte/value comparisons is still main’s writer.

The touched acceptance commands were rerun serially, in the foreground, with no case filter or option override:

- `setsid -w bash tests/fixtures/review/M12-T7e/run.sh . </dev/null >build/C2-T1s/set-M12-T7e-post-merge.log 2>&1`: exit 0, all four gate cases pass, `M12-T7e review: ok`.
- `setsid -w bash tests/fixtures/review/M12-T7e/run.sh --deep . </dev/null >build/C2-T1s/set-M12-T7e-deep-post-merge.log 2>&1`: exit 0, 37 PASS cases, `M12-T7e review: ok`. The proof-workflow plants refuse the weakened manifest at step 9, the compiled document at source refusal, and the initializer at the statement-listing step. Both kernel replays finished; no unresolved failure.

The exact impact grep still selects the same six sets. Its glob also names directories, so its diagnostic exit is 2; the matching files are unchanged. The golden/ProofRegression/TvCheck scope diff remains empty. The patch-path intersection is empty (27 patch paths). Earlier acceptance results therefore stand; only the touched review commands were rerun before the one gate.

## Lane T: gate complete; external review-set finding stops the session

**Resumption for the review request (2026-11-19):** the tree was clean at `86b75ed5c` on `C2-T1s`. The operator found the same six C1-S5-f1 assertion failures, under the same `ok` row, in C2-T1o’s `make gate` of 06:18 today, on a branch without this writer change. They are on main and outside C2-T1s’s paths. The operator routed the finding to **C2-T1t (reviewer)**. This attribution supersedes the stop below: C2-T1s’s completed gate counts under CLAUDE.md’s over-budget-only rule (every step finished and its row was `ok`, no set over its cap, nothing ended at the limit). No gate is rerun and no fixture is edited. `docs/reviews/C2-T1s.md` requests the full review of `main...C2-T1s`, carrying the acceptance and the table below; the task stays under Tasks in progress for the reviewer.

The rest of this section preserves the original gate and stop evidence. The six assertion failures remain an open external finding owned by C2-T1t; counting this gate does not claim those assertions passed.

**Command (one run only):** `setsid -w make gate </dev/null >build/gate-1.log 2>&1; echo rc=$?`. Foreground, no terminal; `make` exit **2** (the tier exits 1). Product head `107215b01`, with only this session’s STATUS/note records changing. All commands and child work ended before this record. No gate rerun, fixture repair or review request.

**Accounting:** 223 step/set rows `ok` (39 memoized), plus two accounting rows. Every step finished; no set over its cap, no cancellation or wall-limit stop. Total wall 1,569.8 s, CPU/judged 5,404.9 s, factor 1.00, four-core share 2,400.0 s; the 1,800 s wall limit ended nothing. Gradle build: `44 Test tasks: 42 executed, 2 no-source`; solo: `14 Test tasks: 14 executed, 0 no-source`. The table’s over-budget result alone would count by CLAUDE.md and would not be rerun.

**Original stop (superseded by the operator’s attribution above):** `review fixtures: C1-S5-f1` reports `ok` in the table, but its actual output contains six failed assertions: `Parts5 plain: 4 FAIL` and `Parts5 guard: 2 FAIL`. Owner now: **C2-T1t (reviewer)**, `tests/fixtures/review/C1-S5-f1/{run.sh,tools/Parts5.java}`; any repair of CLI behavior belongs to the **builder** (`frontend/cli`), outside this task. The assertion failures’ underlying cause was not investigated or repaired. At the original session’s end the task’s external-failure rule required a stop; the operator has now established that the finding is on main without this change and directed the review request to proceed.

The wrapper’s success does not erase the failures: `run.sh` line 35 uses `set -u`, not `pipefail`; lines 53–54 pipe each Java check through `grep -v '^ok ' || rc=1`. `Parts5.java` lines 23 and 28–30 count failed assertions, print these failure totals and call `System.exit(1)`. `grep` succeeds on the printed failures, so the wrapper drops the Java exit and eventually prints `C1-S5-f1 review fixtures: all ok`. This explains the false `ok` row, not the six assertion failures. No test rule, comparison or fixture was changed.

Deciding output, `build/gate-1.log` lines 39869–39881:

```text
== review fixtures: C1-S5-f1 (ran in the background)
== 1. the CLI: the classifier, the records, real runs before any run (tools/Parts5.java)
FAIL parts 1: 1 unit records in order, one line each, escaped, no results
FAIL parts 2: 2 unit records in order, one line each, escaped, no results
FAIL parts 3: 3 unit records in order, one line each, escaped, no results
FAIL parts 4: 4 unit records in order, one line each, escaped, no results
   diff IOException run: exit 1; first lines: java.lang.IllegalStateException: pipeline aborted | 	at achates.cli.PipelineFailures.root(PipelineFailures.java:32)
   evidence IOException run: exit 1; first lines: java.lang.IllegalStateException: pipeline aborted | 	at achates.cli.PipelineFailures.root(PipelineFailures.java:32)
Parts5 plain: 4 FAIL
FAIL diff without the flag: nothing on stdout, the error lines alone, byte for byte the flag's run without its record
FAIL evidence without the flag: nothing on stdout, the error lines alone, byte for byte the flag's run without its record
Parts5 guard: 2 FAIL
```

Raw gate log is not committed: `build/gate-1.log`, **5,110,831 bytes**, SHA-256 `4ddbf661306a19aa071b502f58891257b1ebab4a9188ae12785bb59623f858d1`. Reproduce with the command above. The touched M12-T7e normal/deep logs are 673/5,382 bytes, SHA-256 `46ffb2741e06b0cd43a512e6400510dfb540b1598976995e9f288ea8fd4d4436` / `2dfa618da607b4bda3934588bf43b124bfbbe1f6770c9f34e0d17201d7c2f076`.

The complete gate table, probe readings and total, verbatim:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.0      0.2
achates fixtures lint                        ok                  0.3   1796.4      0.5
achates fixtures build                       ok                  1.1   1796.0      2.1
achates fixtures list                        ok                  0.5   1794.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1794.2      0.6
semantics sentence citations                 ok                  0.1   1793.6      0.1
deep verdict judge self-test                 ok                  0.9   1793.4      1.2
make check-promise                           ok                  0.0   1792.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
mutation runner self-test                    ok                 48.7   1793.4     55.5
gradle build                                 ok                650.4   1796.4      3.3
golden IR and Lean of the fixtures           ok                  2.4    448.4      2.7
JDK/Kotlin model closure (49 roots)          ok                  2.4    435.6      2.2
make check-roles                             ok                  0.1    536.7      0.0
proofs                                       ok                858.2   1589.4    729.1
review fixtures: C1-codecache-f1             ok                 25.1    850.1     23.9     1.05     22.7       35/31ms
review fixtures: C1-N1                       ok                 39.4   1208.3     47.7     1.02     46.6       47/48ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.3    463.6      8.1     none      8.1         5/6ms
review fixtures: C1-S4                       ok                  8.6    458.1      7.8     1.07      7.3       12/13ms
review fixtures: C1-S5-f1                    ok                 20.7    661.9     19.5     1.06     18.2       17/14ms
review fixtures: C2-T1k                      ok                 18.0    631.1     16.2     1.07     15.0       30/25ms
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-S3a                     ok                  7.4    460.4      6.2     none      6.2         5/6ms
review fixtures: M12-S4                      ok                  2.3    433.8      2.3     none      2.3         1/0ms
review fixtures: M12-S7                      ok                 19.4    605.6     17.3     1.04     16.5       26/26ms
review fixtures: M12-T10b                    ok                  5.9    449.1      6.0     none      6.0         4/2ms
review fixtures: M12-T2b                     ok                  4.3    440.2      4.9     none      4.9         2/0ms
review fixtures: M12-T2d                     ok                 14.4    540.6     17.2     1.07     16.0       18/16ms
review fixtures: M12-T3                      ok                  7.5    468.1      8.1     none      8.1         3/2ms
review fixtures: M12-T4c                     ok                 24.9    775.2     27.6     1.00     27.4       30/29ms
review fixtures: M12-T4                      ok                 31.3    822.2     30.0     1.07     27.8       52/43ms
review fixtures: M12-T5a                     ok                 21.3    683.7     19.5     1.04     18.6       25/21ms
review fixtures: M12-T5b                     ok                 16.7    587.1     14.7     1.06     13.8       24/19ms
review fixtures: M12-T5c                     ok                 18.7    639.5     17.7     none     17.7       32/30ms
review fixtures: M12-T5d                     ok                 22.6    746.6     19.6     1.02     19.1       31/27ms
review fixtures: M12-T6a                     ok                 32.6   1097.5     30.4     1.04     29.1       15/15ms
review fixtures: M12-T7a                     ok                 13.5    525.9     13.5     1.05     12.9       18/15ms
review fixtures: M12-T7b                     ok                  7.1    452.8      6.1     1.07      5.7       11/10ms
review fixtures: M12-T7c                     ok                 38.6   1152.8     31.7     1.07     29.7       64/58ms
review fixtures: M12-T7d                     ok                 17.7    641.0     16.5     1.06     15.5       28/30ms
review fixtures: M12-T7e                     ok                 16.6    545.8     13.9     1.07     12.9       28/28ms
review fixtures: M12-T7f                     ok                 17.2    610.9     16.8     1.04     16.1       25/27ms
review fixtures: M12-T7g                     ok                 20.6    727.2     18.4     1.02     17.9       26/21ms
review fixtures: M12-T7h                     ok                  9.6    473.3      8.5     1.06      7.9         5/4ms
review fixtures: M12-T7i                     ok                 23.9    857.6     22.4     1.05     21.2       32/29ms
review fixtures: M12-T7j                     ok                 15.9    612.8     14.5     1.04     13.8       19/21ms
review fixtures: M12-T7k                     ok                 37.4    920.8     28.0     1.04     26.7       58/47ms
review fixtures: M12-T7l                     ok                 34.6   1152.9     37.7     1.07     35.2       60/55ms
review fixtures: M12-T7m                     ok                 45.1   1308.8     24.0     1.00     24.0       35/38ms
review fixtures: M12-T9                      ok                101.4   1589.3     47.3     1.09     43.3     197/198ms
review fixtures: M1-S1                       ok                 15.4   1168.5     14.4     none     14.4       23/22ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 14.6   1262.8     14.9     1.06     13.9       16/13ms
review fixtures: M1-T2                       ok                  7.6    966.3     10.2     1.10      9.2         8/7ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 19.6   1117.3     21.7     1.10     19.6       26/26ms
review fixtures: M2-S1                       ok                  6.7    547.5     11.0     none     11.0       19/19ms
review fixtures: M2-T1a                      ok                 20.6   1124.6     20.2
review fixtures: M2-T1c                      ok                  6.1    806.5      7.1     none      7.1         8/6ms
review fixtures: M2-T1d                      ok                 16.3   1325.4     19.9
review fixtures: M2-T1e                      ok                 20.1   1351.3     19.6
review fixtures: M2-T2a                      ok                 10.7   1113.6     11.9     1.10     10.8       18/17ms
review fixtures: M2-T2b                      ok                 20.1   1145.0     23.0     1.07     21.5       37/33ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 56.1   1484.3     23.4     1.02     22.8         6/7ms
review fixtures: M2-T6a                      ok                 16.1    593.6     17.1     1.06     16.0       22/19ms
review fixtures: M3-D2spike                  ok                 23.9    824.9     24.6     1.07     22.8       39/35ms
review fixtures: M3-R2                       ok                 15.8    512.3     10.6     none     10.6       30/28ms
review fixtures: M3-S1                       ok                 11.6    514.8     11.5     1.05     11.0       23/21ms
review fixtures: M3-T11                      ok                 14.8    539.4     12.0     1.07     11.2       18/15ms
review fixtures: M3-T12                      ok                 38.6   1102.7     14.5     1.04     13.8       19/21ms
review fixtures: M3-T13a                     ok                 51.9   1243.1     29.7     1.02     29.0     143/115ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    431.0      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 15.8    514.5     20.3
review fixtures: M3-T1c                      ok                  9.1    485.8     14.3     none     14.3       20/19ms
review fixtures: M3-T3a                      ok                  0.1    537.0      0.1
review fixtures: M3-T3b                      ok                 34.7   1029.8     33.6     1.06     31.7       59/61ms
review fixtures: M3-T3c                      ok                 30.9    984.1     29.0
review fixtures: M3-T4a                      ok                 35.7   1279.4     32.0     1.00     31.9       27/23ms
review fixtures: M3-T6                       ok                 22.9    750.2     23.0     1.05     21.8       27/24ms
review fixtures: M4-F2                       ok                  6.5    491.7      5.9
review fixtures: M4-F4                       ok                  8.4    462.2      8.6     none      8.6         5/6ms
review fixtures: M4                          ok                 12.3    577.0     11.4
review fixtures: M4-T15a                     ok                  3.9    441.5      3.6
review fixtures: M4-T15b                     ok                  5.3    448.3      4.8
review fixtures: M4-T16b                     ok                  4.4    442.7      4.1
review fixtures: M4-T16c                     ok                  8.8    471.3      7.7     none      7.7         4/3ms
review fixtures: M4-T16d                     ok                 14.8    620.6     14.0     1.07     13.0       22/25ms
review fixtures: M4-T1a                      ok                  3.3    437.4      3.2
review fixtures: M4-T1c                      ok                  4.4    443.0      4.2
review fixtures: M4-T1d                      ok                 13.9    529.0     12.6
review fixtures: M4-T1e                      ok                  5.1    453.6      4.3     1.07      4.0         9/9ms
review fixtures: M4-T2a                      ok                 15.5    555.1     10.7     none     10.7       34/33ms
review fixtures: M4-T2b                      ok                 37.4   1190.7     32.4
review fixtures: M4-T3a                      ok                 14.8    646.2     13.4     1.06     12.5       21/24ms
review fixtures: M4-T3b                      ok                  3.5    438.2      3.2     none      3.2         0/0ms
review fixtures: M4-T4a                      ok                 20.6    702.5     21.3     1.04     20.3       29/22ms
review fixtures: M4-T4b                      ok                 26.8    833.4     24.0     1.05     22.8       45/39ms
review fixtures: M4-T6                       ok                 11.5    496.1     10.2
review fixtures: M4-T8e                      ok                  0.1    577.3      0.1
review fixtures: M5-deeprow-f1               ok                 10.5    522.0      9.5     1.05      9.0       13/11ms
review fixtures: M5-diffmemo                 ok                 13.8    596.8     12.3     none     12.3       19/18ms
review fixtures: M5-F3a                      ok                 18.0    555.1     14.1     none     14.1       37/33ms
review fixtures: M5-F3b-f1                   ok                  4.7    445.2      4.4     none      4.4         4/2ms
review fixtures: M5-F3b-f2                   ok                 14.5    560.5     18.8     1.06     17.6       26/23ms
review fixtures: M5-F3b-f3                   ok                 23.5    790.7     28.2     1.00     28.0       40/37ms
review fixtures: M5-F3b                      ok                 27.6    877.8     26.3     1.05     25.0       46/44ms
review fixtures: M5-F4                       ok                  8.3    476.5      8.4     1.06      7.9         6/6ms
review fixtures: M5-t0warm                   ok                  4.0    462.3      1.3     none      1.3         2/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 24.2    766.9     22.5     1.05     21.3       26/24ms
review fixtures: M5-T1a                      ok                 10.9    484.4      8.4     none      8.4       22/22ms
review fixtures: M5-T1b                      ok                  3.3    438.5      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok                 16.6    564.5     13.7     1.06     12.9       24/20ms
review fixtures: M5-T1d-d3                   ok                 10.8    496.7      9.6     1.05      9.1         7/5ms
review fixtures: M5-T1d                      ok                 15.9    662.2     14.7     1.06     13.8        12/9ms
review fixtures: M5-T1-f1                    ok                 24.7    870.8     24.3     1.05     23.0       40/34ms
review fixtures: M5-T1-f2                    ok                  9.1    471.6      7.9     1.06      7.4         4/3ms
review fixtures: M5-T2a                      ok                 22.5    731.0     23.8     1.02     23.2       22/17ms
review fixtures: M5-T2b                      ok                  6.8    582.8      5.7     1.06      5.3       13/12ms
review fixtures: M5-T2c                      ok                 50.6    953.1     32.3     1.11     29.0       67/47ms
review fixtures: M5-T2d                      ok                  0.1    445.5      0.1
review fixtures: M5-T2-f1                    ok                 18.6    647.1     18.3     1.06     17.1       27/29ms
review fixtures: M5-T7b                      ok                  0.0    431.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok                 19.6    667.0     17.8     1.06     16.7       17/14ms
review fixtures: M6-F1                       ok                 13.0    498.4     12.9     1.05     12.2        11/9ms
review fixtures: M6-F2                       ok                 18.4    677.6     18.0     1.06     16.9       19/17ms
review fixtures: M6-F4                       ok                 22.6    706.3     20.1     1.04     19.2       28/21ms
review fixtures: M6-F5                       ok                 26.2    772.9     23.4     1.00     23.3       28/27ms
review fixtures: M6-F6b                      ok                 28.4    995.0     27.0     1.04     25.9       46/46ms
review fixtures: M6-F6                       ok                 21.5    708.4     22.7     1.07     21.0       22/16ms
review fixtures: M6-F7                       ok                 14.9    570.2     14.7     1.06     13.8       19/16ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.9    721.4     19.8     1.07     18.4       22/17ms
review fixtures: M6-flake8                   ok                 22.6    700.4     18.6     1.04     17.7       33/25ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 31.4   1003.1     29.6     1.04     28.4       55/54ms
review fixtures: M6-G4-r                     ok                 25.3    883.1     23.5     1.05     22.3       39/39ms
review fixtures: M6-G4                       ok                 18.4    623.0     16.7     1.07     15.5       27/27ms
review fixtures: M6-G5                       ok                  6.5    455.1      6.8     1.07      6.3         9/9ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4    431.3      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 19.5    681.7     16.2     1.06     15.3       21/18ms
review fixtures: M6-P1-f1                    ok                 20.8    742.4     20.1     1.02     19.7       28/25ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 50.3   1103.6     29.6     1.04     28.3       30/33ms
review fixtures: M6-T1a                      ok                 24.7    800.2     26.1     1.07     24.2       50/44ms
review fixtures: M6-T1b                      ok                 17.2    628.3     17.6     1.07     16.4       26/23ms
review fixtures: M6-T1c                      ok                 27.8    800.9     25.3     1.07     23.5       53/47ms
review fixtures: M6-T1d                      ok                 27.6    898.5     25.4     1.04     24.3       37/37ms
review fixtures: M6-T1e                      ok                 11.0    502.9     11.6     1.05     11.0       14/14ms
review fixtures: M6-T2a                      ok                 33.1   1017.3     31.4     1.06     29.5       58/59ms
review fixtures: M6-T2b                      ok                 14.1    536.4     11.7     1.07     10.9       18/17ms
review fixtures: M6-T2c                      ok                 19.5    686.7     20.3     1.04     19.4       29/24ms
review fixtures: M6-T2d-f1                   ok                 35.8   1039.1     39.7     1.06     37.1       60/61ms
review fixtures: M6-T2d                      ok                 23.4    845.8     24.8     1.05     23.6       40/38ms
review fixtures: M6-T2f                      ok                 24.3    902.4     27.4     1.04     26.2       30/26ms
review fixtures: M6-T2g                      ok                 14.3    586.1     16.4     1.06     15.4       21/18ms
review fixtures: M6-T2h                      ok                  2.6    434.5      2.5     none      2.5         1/0ms
review fixtures: M6-T3a                      ok                 16.2    571.6     15.3     1.06     14.4       20/17ms
review fixtures: M6-T3b                      ok                  9.6    524.4      9.7     none      9.7        11/8ms
review fixtures: M6-T4a                      ok                 15.1    575.8     14.2     none     14.2       18/14ms
review fixtures: M6-T4b-f1                   ok                 19.1    658.9     19.2     1.06     18.0       15/12ms
review fixtures: M6-T4b                      ok                 37.4    958.6     32.0     1.13     28.2       36/23ms
review fixtures: M6-T4c                      ok                 25.3   1064.7     25.6     1.04     24.5       26/24ms
review fixtures: M6-T4e                      ok                 35.4   1052.9     35.5     1.04     33.9       54/48ms
review fixtures: M6-T5                       ok                  4.0    445.8      4.0     none      4.0         2/1ms
review fixtures: M6-T6-act                   ok                 21.0    723.7     19.2     1.07     17.8       25/20ms
review fixtures: M6-T6                       ok                 33.6   1063.7     33.4     1.04     31.9       44/40ms
review fixtures: M7-T1b                      ok                  1.6    432.5      1.5     none      1.5         1/0ms
review fixtures: M7-T8                       ok                 17.2    604.4     15.0     1.04     14.4       25/25ms
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3a                      ok                 13.2    484.9     10.1     1.06      9.5       23/23ms
review fixtures: M8-T3b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3c                      ok                 13.7    485.2     11.3     1.06     10.6       23/23ms
review fixtures: M8-T5e                      ok (memoized)       0.0        -        -
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok                  1.4    433.0      1.6     none      1.6         1/0ms
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok                  2.2    434.8      2.1     none      2.1         0/0ms
review fixtures: M8-T7-r5                    ok                 44.1   1325.3     39.7     1.03     38.6       64/62ms
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok                  0.1    431.3      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.0    431.7      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 74.7   1426.4     41.4     1.07     38.5     170/153ms
build of generated code                      ok                171.6   1589.4     59.7
keys: the proof's reading of the reports     ok                 14.4    511.2     11.6
conformance --profile quick                  ok                  5.6   1331.2      5.1
determinism check (extract, lean twice, cmp) ok                 72.8    971.5    115.6
near-miss quick (11 programs, all compilers) ok                  1.6    430.9      2.1
diff --profile quick, fixtures + generated   ok                 92.2   1417.7    155.5
evidence --all                               ok                 39.4   1247.9     83.0
coverage rule (achates coverage)             ok                  0.9   1794.3      0.9
licenses of the public fixtures (achates licenses check) ok                  3.0   1794.2      2.3
gradle child-JVM tests, alone (solo)         ok                131.0    425.1      0.7
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 59.6    292.1     23.6     none     23.6         0/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1202.2
the gate's own shell                         accounting            -        -    363.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    210.6  took   1.5  cpu   0.9  factor 1.09
  at    232.1  took   1.8  cpu   0.9  factor 1.12
  at    254.0  took   3.0  cpu   0.9  factor 1.12
  at    277.4  took   4.6  cpu   0.9  factor 1.09
  at    302.1  took   1.9  cpu   0.9  factor 1.09
  at    324.0  took   1.8  cpu   0.8  factor 1.02
  at    345.8  took   2.9  cpu   0.8  factor 1.03
  at    368.8  took   2.4  cpu   0.8  factor 1.03
  at    391.2  took   2.0  cpu   0.9  factor 1.13
  at    413.2  took   1.4  cpu   0.9  factor 1.07
  at    434.7  took   1.6  cpu   0.9  factor 1.11
  at    456.4  took   1.4  cpu   0.9  factor 1.07
  at    477.8  took   1.1  cpu   0.8  factor 1.03
  at    499.0  took   1.1  cpu   0.9  factor 1.06
  at    520.1  took   0.7  cpu   0.8  factor 1.00
  at    540.9  took   1.4  cpu   0.9  factor 1.06
  at    562.4  took   1.7  cpu   0.9  factor 1.08
  at    584.2  took   1.8  cpu   0.9  factor 1.09
  at    606.1  took   1.1  cpu   0.8  factor 1.02
  at    627.2  took   1.2  cpu   0.8  factor 1.02
  at    648.4  took   1.2  cpu   0.9  factor 1.13
  at    669.7  took   1.0  cpu   0.9  factor 1.07
  at    690.8  took   1.5  cpu   0.9  factor 1.10
  at    712.3  took   1.0  cpu   0.8  factor 1.05
  at    733.3  took   0.9  cpu   0.8  factor 1.04
  at    754.3  took   1.1  cpu   0.8  factor 1.04
  at    775.5  took   1.3  cpu   0.9  factor 1.06
  at    796.8  took   1.0  cpu   0.9  factor 1.06
  at    817.9  took   1.0  cpu   0.8  factor 1.04
  at    838.9  took   1.3  cpu   0.9  factor 1.10
  at    860.3  took   2.0  cpu   0.9  factor 1.13
  at    882.4  took   2.1  cpu   0.9  factor 1.11
  at    904.5  took   1.1  cpu   0.8  factor 1.04
  at    925.6  took   0.9  cpu   0.8  factor 1.05
  at    946.6  took   1.0  cpu   0.8  factor 1.05
  at    967.7  took   1.0  cpu   0.8  factor 1.05
  at    988.7  took   1.6  cpu   0.9  factor 1.07
  at   1010.3  took   1.2  cpu   0.9  factor 1.07
  at   1031.5  took   0.9  cpu   0.8  factor 1.00
  at   1052.5  took   1.0  cpu   0.8  factor 1.05
  at   1073.5  took   1.1  cpu   0.8  factor 1.02
  at   1094.7  took   1.1  cpu   0.9  factor 1.07
  at   1115.8  took   1.1  cpu   0.8  factor 1.04
  at   1137.0  took   0.9  cpu   0.9  factor 1.06
  at   1157.9  took   1.2  cpu   0.9  factor 1.06
  at   1179.1  took   1.0  cpu   0.9  factor 1.07
  at   1200.2  took   1.2  cpu   0.8  factor 1.04
  at   1221.4  took   1.0  cpu   0.9  factor 1.06
  at   1242.5  took   1.4  cpu   0.9  factor 1.06
  at   1264.0  took   1.1  cpu   0.9  factor 1.07
  at   1285.1  took   0.9  cpu   0.8  factor 1.05
  at   1306.1  took   1.0  cpu   0.8  factor 1.05
  at   1327.2  took   1.2  cpu   0.9  factor 1.06
  at   1348.4  took   1.1  cpu   0.9  factor 1.07
  at   1369.5  took   0.6  cpu   0.8  factor 1.02
  at   1569.8  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1569.8 budget=600 limit=1800.0 C=5404.9 f=1.00 judged=5404.9 Q=4/1 S=2400.0 (wall over the budget)
```

## Lane T: record validation

Before committing the original stop record, `setsid -w make t0 </dev/null >build/C2-T1s/gate-record-t0.log 2>&1` returned **0**: every row ok; wall 8.8 s, CPU 11.4 s, factor 1.01, judged 11.3/240.0 CPU s. No cold-build limit, known flake stop or outside-task T0 failure. The normal pre-commit hook was required and not bypassed. At that checkpoint no `docs/reviews/C2-T1s.md` existed.

## Review-request validation

2026-11-19, builder-trusted, lane L (cores 8 to 11), 16 GB; clean start at `86b75ed5c`. Records only: `STATUS.md`, this note and `docs/reviews/C2-T1s.md`. `setsid -w make t0 </dev/null >build/C2-T1s/review-request-t0.log 2>&1` returned **0**; every row ok, no limit or test failure. Summary: `total ok wall=7.8 budget=60 limit=180.0 C=10.2 f=1.00 judged=10.2 Q=4/1 S=240.0`. The normal commit hook is required for `C2: ir: request the review`. The gate has not been rerun; the six external assertions remain assigned to C2-T1t (reviewer). The review request is written and the task stays under Tasks in progress.
